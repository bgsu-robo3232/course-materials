#!/usr/bin/env bash
# ROBO 3232 Week 1 lab checker. Run it when you think you are done:
#   bash ~/ros2_ws/src/robo3232-course/labs/week01/check_week01.sh ~/robo3232-<your-github-username>
# Take a screenshot of the result for Canvas.
LAB_DIR=$(cd "$(dirname "$0")" && pwd)
REPO=${1:-$(ls -d ~/robo3232-* 2>/dev/null | head -1)}
MISSION=${MISSION:-$HOME/week01_mission}
pass=0; fail=0
ok()  { echo "  [PASS] $1"; pass=$((pass+1)); }
bad() { echo "  [FAIL] $1"; echo "         hint: $2"; fail=$((fail+1)); }
sha() { printf '%s' "$1" | sha256sum | cut -c1-16; }
answer() { grep -i "^$1=" "$REPO/week01/answers.txt" 2>/dev/null | head -1 | cut -d= -f2- | tr -d ' \r' | tr 'A-Z' 'a-z'; }

echo "== ROBO 3232 Week 1 check for $USER =="

echo "-- Part 1: Linux mission"
[ -x "$MISSION/robot_files/scripts/start_robot.sh" ] && ok "start_robot.sh is executable" \
  || bad "start_robot.sh is not executable (or mission not in $MISSION)" "chmod +x scripts/start_robot.sh"
[ -d "$MISSION/backup" ] && [ -f "$MISSION/backup/robot.yaml" ] && ok "backup/robot.yaml exists" \
  || bad "backup/robot.yaml missing" "mkdir backup, then cp the config file into it"
grep -qs "ROBOT_NAME" ~/.bashrc && ok "ROBOT_NAME set in ~/.bashrc" \
  || bad "ROBOT_NAME not in ~/.bashrc" "echo 'export ROBOT_NAME=<name>' >> ~/.bashrc"
[ "$(sha "$(answer error_count)")" = "7902699be42c8a8e" ] && ok "error_count" \
  || bad "error_count wrong or missing" "grep -r ERROR ... | wc -l"
[ "$(sha "$(answer fault_code)")" = "b16cbd7f55efcee9" ] && ok "fault_code" \
  || bad "fault_code wrong or missing" "one log line is more serious than ERROR"
[ "$(sha "$(answer calibration_id)")" = "845ee7317ade6c43" ] && ok "calibration_id" \
  || bad "calibration_id wrong or missing" "some files are hidden: ls -a"
[ "$(sha "$(answer nickname)")" = "8b8b7218078d6dc3" ] && ok "nickname" \
  || bad "nickname wrong or missing" "find . -name notes.txt"

echo "-- Part 2: Python"
PYFILE="$REPO/week01/analyze_log.py"
if [ -f "$PYFILE" ]; then
  python3 -B - "$PYFILE" "$LAB_DIR/python/robot_log.csv" <<'EOF'
import csv, importlib.util, math, sys
spec = importlib.util.spec_from_file_location('student', sys.argv[1])
s = importlib.util.module_from_spec(spec); spec.loader.exec_module(s)
truth = [{k: float(v) for k, v in r.items()} for r in csv.DictReader(open(sys.argv[2]))]
def t(name, fn, want, tol=1e-6):
    try:
        got = fn()
        good = (abs(got - want) <= tol) if not isinstance(want, tuple) else \
               all(abs(a - b) <= tol for a, b in zip(got, want))
    except Exception as e:
        got, good = f'error: {e}', False
    print(f'  [{"PASS" if good else "FAIL"}] {name}' + ('' if good else f'  (got {got})'))
    return good
rows = []
try: rows = s.load_log(sys.argv[2])
except Exception as e: print('  [FAIL] load_log raised', e)
ok = [len(rows) == len(truth) and abs(rows[5]['battery_v'] - truth[5]['battery_v']) < 1e-9 if rows else False]
print(f'  [{"PASS" if ok[0] else "FAIL"}] load_log returns {len(truth)} rows of floats')
b = [r['battery_v'] for r in truth]
ok.append(t('average_battery', lambda: s.average_battery(truth), sum(b) / len(b)))
ok.append(t('min_battery', lambda: s.min_battery(truth), min(b)))
ok.append(t('max_abs_joint1', lambda: s.max_abs_joint1(truth), max(abs(r['joint1_deg']) for r in truth)))
ok.append(t('count_hot', lambda: s.count_hot(truth), sum(r['temp_c'] > 60 for r in truth)))
q1, q2 = math.radians(30), math.radians(45)
ok.append(t('end_effector(30, 45)', lambda: s.end_effector(30, 45),
            (0.2*math.cos(q1) + 0.15*math.cos(q1+q2), 0.2*math.sin(q1) + 0.15*math.sin(q1+q2))))
sys.exit(0 if all(ok) else 1)
EOF
  [ $? -eq 0 ] && pass=$((pass+1)) || { fail=$((fail+1)); echo "         hint: run python3 analyze_log.py and compare with the handout"; }
else
  bad "analyze_log.py not in $REPO/week01/" "copy it from labs/week01/python into your repo's week01 folder"
fi

echo "-- Part 3: Git and GitHub"
[ -n "$(git config --global user.name)" ] && [ -n "$(git config --global user.email)" ] \
  && ok "git name and email set" || bad "git name/email not set" "git config --global user.name / user.email"
if [ -d "$REPO/.git" ]; then
  cd "$REPO"
  git remote get-url origin 2>/dev/null | grep -q github.com && ok "repo is linked to GitHub" \
    || bad "no GitHub remote" "clone your repo with gh repo clone"
  n=$(git rev-list --count HEAD 2>/dev/null || echo 0)
  [ "$n" -ge 3 ] && ok "$n commits" || bad "only $n commit(s), need 3+" "commit after each part"
  git fetch -q origin 2>/dev/null
  ahead=$(git rev-list --count @{u}..HEAD 2>/dev/null || echo 1)
  [ "$ahead" = "0" ] && [ -z "$(git status --porcelain -uno week01)" ] && [ $(git ls-files week01/answers.txt week01/analyze_log.py | wc -l) -eq 2 ] && ok "everything pushed" \
    || bad "unpushed or uncommitted work" "git add, git commit, git push"
else
  bad "personal repo not found ($REPO)" "pass its path: bash check_week01.sh ~/robo3232-<username>"
fi

echo "-- Part 4: ROS 2"
[ -z "$ROS_DISTRO" ] && for d in jazzy humble; do
  [ -f /opt/ros/$d/setup.bash ] && source /opt/ros/$d/setup.bash && break; done
grep -qs "/opt/ros/" ~/.bashrc && ok "ROS 2 sourced in ~/.bashrc" \
  || bad "ROS 2 not in ~/.bashrc" "echo 'source /opt/ros/$ROS_DISTRO/setup.bash' >> ~/.bashrc"
if command -v ros2 >/dev/null; then
  timeout 6 ros2 run demo_nodes_cpp talker >/dev/null 2>&1 &
  msg=$(timeout 5 ros2 topic echo --once /chatter 2>/dev/null); wait
  echo "$msg" | grep -q "Hello World" && ok "talker publishes on /chatter" \
    || bad "talker test failed" "ros2 run demo_nodes_cpp talker"
else
  bad "ros2 command not found" "source /opt/ros/jazzy/setup.bash"
fi

echo "== $pass passed, $fail failed =="
[ $fail -eq 0 ] && echo "Week 1 complete. Screenshot this and post it on Canvas."
exit $fail
