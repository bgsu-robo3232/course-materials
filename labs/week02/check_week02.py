#!/usr/bin/env python3
"""ROBO 3232 Week 2 lab checker. Run it when you think you are done:

    python3 ~/ros2_ws/src/robo3232-course/labs/week02/check_week02.py ~/robo3232-<your-username>

Screenshot the result for Canvas. Answers are compared as hashes, so this file
doesn't give them away.
"""
import hashlib
import pathlib
import re
import subprocess
import sys

results = []


def check(name, ok, hint=''):
    results.append(ok)
    print(f'  [{"PASS" if ok else "FAIL"}] {name}' + ('' if ok else f'\n         hint: {hint}'))


def h(text):
    return hashlib.sha256(text.encode()).hexdigest()[:16]


repo = pathlib.Path(sys.argv[1] if len(sys.argv) > 1 else
                    next(iter(sorted(pathlib.Path.home().glob('robo3232-*'))), '.')).expanduser()
work = repo / 'week02'
print(f'== ROBO 3232 Week 2 check: {work} ==')
if not work.is_dir():
    print(f'  [FAIL] {work} not found\n         hint: copy the starter files into a week02 folder in your repo')
    sys.exit(1)

# Part 2: answers
print('-- Part 2: answers.txt')
answers = {}
if (work / 'answers.txt').exists():
    for line in (work / 'answers.txt').read_text().splitlines():
        if '=' in line:
            k, v = line.split('=', 1)
            answers[k.strip().lower()] = v.strip().lower().lstrip('/')
expected = {
    'turtlesim_node_name': ('b67a469132ca3d40', 'ros2 node list'),
    'cmd_vel_type': ('ee54de8f7a2683fe', 'ros2 topic info /turtle1/cmd_vel'),
    'pose_type': ('2e5ef796ac63387e', 'ros2 topic info /turtle1/pose'),
    'pose_field_count': ('ef2d127de37b942b', 'ros2 interface show <the pose type>'),
    'clear_service': ('913a4cb91be20332', 'ros2 service list'),
}
for key, (digest, hint) in expected.items():
    check(key, h(answers.get(key, '')) == digest, hint)
try:
    rate = float(answers.get('pose_rate_hz', '').replace('hz', '').strip())
except ValueError:
    rate = 0.0
check('pose_rate_hz', 50 <= rate <= 75, 'ros2 topic hz /turtle1/pose, wait a few seconds')

# Part 3: circle.sh
print('-- Part 3: circle.sh')
cmd = ''
if (work / 'circle.sh').exists():
    cmd = next((l for l in (work / 'circle.sh').read_text().splitlines()
                if 'ros2 topic pub' in l and not l.strip().startswith('#')), '')


def num(group, axis):
    m = re.search(group + r'\s*:\s*\{[^}]*\b' + axis + r'\s*:\s*(-?\d+(?:\.\d+)?)', cmd)
    return float(m.group(1)) if m else 0.0


check('uses the right topic and message type',
      '/turtle1/cmd_vel' in cmd and 'geometry_msgs/msg/Twist' in cmd,
      'publish to turtle1\'s velocity topic with the type it expects')
check('keeps publishing (--rate)', bool(re.search(r'(--rate|-r)\s+\d', cmd)), 'ros2 topic pub --help')
check('drives in a circle', num('linear', 'x') != 0 and num('angular', 'z') != 0,
      'set both linear x and angular z to non-zero values')

# Part 4: evidence
print('-- Part 4: evidence')
log = work / 'commands.txt'
needed = ['ros2 node list', 'ros2 topic list', 'ros2 topic echo', 'ros2 topic hz',
          'ros2 interface show', 'ros2 service list']
missing = [c for c in needed if not log.exists() or c not in log.read_text()]
check('commands.txt has your exploration commands', not missing,
      'history > week02/commands.txt' + (f'  (missing: {", ".join(missing)})' if missing else ''))
png = work / 'rqt_graph.png'
check('rqt_graph.png screenshot', png.exists() and png.read_bytes()[:4] == b'\x89PNG'
      and png.stat().st_size > 5000, 'save the rqt_graph screenshot as week02/rqt_graph.png')

# Pushed
print('-- Git')
def git(*args):
    return subprocess.run(['git', '-C', str(repo), *args], capture_output=True, text=True).stdout.strip()
git('fetch', '-q')
tracked = git('ls-files', 'week02')
dirty = git('status', '--porcelain', '-uno', 'week02')
ahead = git('rev-list', '--count', '@{u}..HEAD')
check('week02 committed and pushed', bool(tracked) and not dirty and ahead == '0',
      'git add week02, git commit, git push')

passed = sum(results)
print(f'== {passed} passed, {len(results) - passed} failed ==')
if passed == len(results):
    print('Week 2 complete. Screenshot this and submit it on Canvas.')
sys.exit(0 if passed == len(results) else 1)
