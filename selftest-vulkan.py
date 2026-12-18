"""Downloads what selftest.sh's VULKAN mode installs: VulkanMod (Fabric only) for one game version, into a cache folder,
checked against Modrinth's hash. Prints the jar's file name. GitHub issue 7: bodies flickered with VulkanMod.

Usage: python selftest-vulkan.py <game version> <cache folder>
"""
import hashlib
import json
import sys
import urllib.request
from pathlib import Path

UA = {'User-Agent': 'ragdoll-deaths-selftest'}


def main():
    game, cache = sys.argv[1], Path(sys.argv[2])
    cache.mkdir(parents=True, exist_ok=True)
    try:
        url = 'https://api.modrinth.com/v2/project/vulkanmod/version'
        versions = json.load(urllib.request.urlopen(urllib.request.Request(url, headers=UA)))
    except OSError as e:
        # A moment without the network must not fail the test: the newest jar cached for this game version is used.
        found = sorted(cache.glob(f'VulkanMod*{game}*.jar'), key=lambda f: f.stat().st_mtime)
        if not found:
            raise SystemExit(f'Modrinth not reachable ({e}) and no cached VulkanMod for {game}')
        print(found[-1].name)
        return
    match = [v for v in versions if 'fabric' in v['loaders'] and game in v['game_versions']]
    if not match:
        raise SystemExit(f'no VulkanMod for {game}')
    f = next((x for x in match[0]['files'] if x['primary']), match[0]['files'][0])
    target = cache / f['filename']
    if not target.exists():
        with urllib.request.urlopen(urllib.request.Request(f['url'], headers=UA)) as r:
            data = r.read()
        if hashlib.sha512(data).hexdigest() != f['hashes']['sha512']:
            raise SystemExit(f'{f["filename"]}: the download does not match its hash')
        target.write_bytes(data)
    print(target.name)


if __name__ == '__main__':
    main()
