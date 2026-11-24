"""Sample Android SurfaceFlinger presentation intervals during repeated drawer gestures."""
import math
import re
import shlex
import subprocess
import sys
import time

def shell(*args):
    return subprocess.check_output(
        ["adb", "-s", sys.argv[1], "shell", shlex.join(map(str, args))], text=True
    )

width, height = map(int, re.findall(r"(\d+)x(\d+)", shell("wm", "size"))[-1])
layers = shell("dumpsys", "SurfaceFlinger", "--list")
layer = next(re.search(r"([^\s{]+ SurfaceView\[com\.sukoon\.launcher/.*?\(BLAST\)#\d+)", line)[1]
             for line in layers.splitlines() if "SurfaceView[com.sukoon.launcher/" in line
             and "(BLAST)#" in line)
intervals = []
for _ in range(3):
    for x1, y1, x2, y2, duration in [(85,50,15,50,250), (45,80,45,25,100),
                                    (45,25,45,80,500), (15,50,85,50,250)]:
        shell("dumpsys", "SurfaceFlinger", "--latency-clear", layer)
        shell("input", "swipe", width*x1//100, height*y1//100,
              width*x2//100, height*y2//100, duration)
        time.sleep(0.25)
        rows = shell("dumpsys", "SurfaceFlinger", "--latency", layer).splitlines()
        actual = [int(r.split()[1]) for r in rows[1:] if len(r.split()) == 3]
        actual = sorted({t for t in actual if 0 < t < 2**63-1})
        intervals.extend((b-a)/1e6 for a,b in zip(actual,actual[1:]))
        time.sleep(0.25)
if not intervals:
    sys.exit("No presentation timestamps for the selected Flutter surface")
intervals.sort()
print("intervals", len(intervals))
for q in [0.50, 0.95, 0.99]:
    print(q, round(intervals[math.ceil(len(intervals)*q)-1], 2), "ms")
