"""Prepares what selftest.sh's LAYERS and SODIUM modes install: 3D Skin Layers and Sodium for one loader and game version,
checked against Modrinth's hash, and a resource pack whose player skins have a full second layer (the game's own have little of one).
GitHub issue 13: a body's bent arms and legs looked broken with 3D Skin Layers. Sodium draws a
model's boxes its own way, and gave those arms and legs the skin of the head.

The skin: blue limbs under a layer that is red on the upper half of each limb and yellow on the lower half, with holes.

Usage: python selftest-layers.py <fabric|neoforge|forge> <game version> <cache folder> <3dskinlayers|sodium>...
Prints "mod <file>" and "pack <file>", as selftest-emf.py does.
"""
import hashlib
import json
import struct
import sys
import urllib.request
import zipfile
import zlib
from pathlib import Path

UA = {'User-Agent': 'ragdoll-deaths-selftest'}
SKINS = ('alex', 'ari', 'efe', 'kai', 'makena', 'noor', 'steve', 'sunny', 'zuri')
BLUE, SKIN, RED, YELLOW, GREEN = (40, 70, 220, 255), (220, 170, 130, 255), (210, 30, 30, 255), (240, 210, 30, 255), (30, 160, 60, 255)


def png():
    pixels = [[(0, 0, 0, 0)] * 64 for _ in range(64)]

    def box(u, v, w, h, d, top, bottom, holes):
        """One box's faces in the skin: its ends in the first d rows, its sides below them."""
        for y in range(v, v + d + h):
            for x in range(u, u + 2 * (w + d)):
                if y < v + d and not u + d <= x < u + d + 2 * w:
                    continue
                if holes and y >= v + d and (x + y) % 4 == 0:
                    continue
                end_below = y < v + d and x >= u + d + w
                pixels[y][x] = bottom if end_below or y >= v + d + h // 2 else top

    box(0, 0, 8, 8, 8, SKIN, SKIN, False)
    box(32, 0, 8, 8, 8, GREEN, GREEN, True)
    box(16, 16, 8, 12, 4, BLUE, BLUE, False)
    box(16, 32, 8, 12, 4, GREEN, GREEN, True)
    for u, v in ((0, 16), (16, 48), (40, 16), (32, 48)):
        box(u, v, 4, 12, 4, BLUE, BLUE, False)
    for u, v in ((0, 32), (0, 48), (40, 32), (48, 48)):
        box(u, v, 4, 12, 4, RED, YELLOW, True)
    raw = b''.join(b'\0' + b''.join(bytes(p) for p in row) for row in pixels)

    def chunk(kind, data):
        return struct.pack('>I', len(data)) + kind + data + struct.pack('>I', zlib.crc32(kind + data))

    return b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', 64, 64, 8, 6, 0, 0, 0)) + chunk(b'IDAT', zlib.compress(raw)) + chunk(b'IEND', b'')


def mod(slug, loader, game, folder):
    try:
        url = f'https://api.modrinth.com/v2/project/{slug}/version'
        versions = json.load(urllib.request.urlopen(urllib.request.Request(url, headers=UA)))
    except OSError as e:
        # A moment without the network must not fail the test: the newest jar cached for this game version is used.
        pattern = f'skinlayers3d-{loader}-*-mc{game}.jar' if slug == '3dskinlayers' else f'{slug}-{loader}-*+mc{game}.jar'
        found = sorted(folder.glob(pattern), key=lambda f: f.stat().st_mtime)
        if not found:
            raise SystemExit(f'Modrinth not reachable ({e}) and no cached {slug} for {loader} {game}')
        return found[-1].name
    match = [v for v in versions if loader in v['loaders'] and game in v['game_versions'] and v['version_type'] == 'release']
    if not match:
        raise SystemExit(f'no {slug} for {loader} {game}')
    f = next((x for x in match[0]['files'] if x['primary']), match[0]['files'][0])
    target = folder / f['filename']
    if not target.exists():
        with urllib.request.urlopen(urllib.request.Request(f['url'], headers=UA)) as r:
            data = r.read()
        if hashlib.sha512(data).hexdigest() != f['hashes']['sha512']:
            raise SystemExit(f'{f["filename"]}: the download does not match its hash')
        target.write_bytes(data)
    return target.name


def main():
    loader, game, cache = sys.argv[1], sys.argv[2], Path(sys.argv[3])
    for name in ('mods', 'packs'):
        (cache / name).mkdir(parents=True, exist_ok=True)
    for slug in sys.argv[4:]:
        print('mod', mod(slug, loader, game, cache / 'mods'))
    skin, pack = png(), 'selftest-layered-skins.zip'
    with zipfile.ZipFile(cache / 'packs' / pack, 'w') as z:
        z.writestr('pack.mcmeta', json.dumps({'pack': {'description': 'Skins with a full second layer', 'pack_format': 34,
                                                       'supported_formats': [34, 999], 'min_format': 34, 'max_format': 999}}))
        for arms in ('wide', 'slim'):
            for name in SKINS:
                z.writestr(f'assets/minecraft/textures/entity/player/{arms}/{name}.png', skin)
    print('pack', pack)


if __name__ == '__main__':
    main()
