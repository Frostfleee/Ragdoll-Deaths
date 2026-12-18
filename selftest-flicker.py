"""Looks for flicker in the frames test-screen-capture.ps1 took of the second monitor (GitHub issue 7: bodies flickered
with VulkanMod). A flicker is a frame unlike both its neighbours while they are alike (A B A): the camera turning and
bodies settling change the picture gradually, never back and forth.

Prints one line per burst and a last line: FLICKER <worst score>, STEADY <worst score>, or NO STILL FRAMES (a fail). The score is the share of
pixels (percent) that changed in the middle frame and changed back. Fails (exit 1) over the limit given.

Usage: python selftest-flicker.py <folder of frames> [limit percent]
"""
import sys
from collections import defaultdict
from pathlib import Path

import numpy as np
from PIL import Image

# A pixel counts as changed when a colour channel moved by more than this (screen capture noise stays far below it).
CHANGED = 24
# A view is still when the frames either side of one differ in at most this percent of the screen.
STILL = 1.0


def load(path):
    return np.asarray(Image.open(path).convert('RGB'), dtype=np.int16)


def main():
    folder = Path(sys.argv[1])
    limit = float(sys.argv[2]) if len(sys.argv) > 2 else None
    bursts = defaultdict(list)
    for f in sorted(folder.glob('burst*_frame*.png')):
        bursts[f.name.split('_')[0]].append(f)
    if not bursts:
        print('NO FRAMES')
        sys.exit(1)
    worst = 0.0
    still = 0
    for name, files in sorted(bursts.items()):
        frames = [load(f) for f in files]
        scores = []
        for i in range(1, len(frames) - 1):
            before, now, after = frames[i - 1], frames[i], frames[i + 1]
            went = (np.abs(now - before).max(axis=2) > CHANGED)
            back = (np.abs(now - after).max(axis=2) > CHANGED)
            same = (np.abs(after - before).max(axis=2) <= CHANGED)
            # Only a still view counts: when the frames either side differ in more than STILL percent of the screen, the
            # camera (or the whole scene) moved, which is not a flicker.
            if 100.0 * np.mean(~same) > STILL:
                continue
            scores.append(100.0 * np.mean(went & back & same))
        moving = [100.0 * np.mean(np.abs(frames[i] - frames[i - 1]).max(axis=2) > CHANGED) for i in range(1, len(frames))]
        still += len(scores)
        burst_worst = max(scores) if scores else 0.0
        worst = max(worst, burst_worst)
        print(f'{name}: {len(frames)} frames, {len(scores)} still, flicker {burst_worst:.3f}%, '
              f'changing between frames up to {max(moving):.2f}%')
    if still == 0:
        # Nothing to judge: never a pass.
        print('NO STILL FRAMES')
        sys.exit(1)
    print(f'{"FLICKER" if limit is not None and worst > limit else "STEADY"} {worst:.3f} over {still} still frames')
    sys.exit(1 if limit is not None and worst > limit else 0)


if __name__ == '__main__':
    main()
