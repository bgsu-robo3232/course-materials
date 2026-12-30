# Week 1 Lab: Your robot development environment

You will set up GitHub on your Jetson, complete a Linux "mission", write a small Python
program that reads a robot log, and run your first ROS 2 nodes. Everything happens directly
on your Jetson mini computer (monitor and keyboard; no remote login).

**Before class:** create a GitHub account (use your BGSU email) and send your username on Canvas.
**Bring:** your GitHub password or phone for two-factor login.
**Finish with:** a screenshot of `check_week01.sh` showing all checks passed, submitted on Canvas.

**How every lab works in this course:** you get each week's files from the course repo
(`git pull`), do the work in your own repo, push it to GitHub, and submit screenshots or a
video on Canvas.

| Part | What you do | Time |
| --- | --- | --- |
| 1 | GitHub: log in, get the course files, clone your own repo | 30 min |
| 2 | Linux mission: find four clues on the robot's file system | 40 min |
| 3 | Python: analyze a robot log | 40 min |
| 4 | ROS 2: run your first nodes | 20 min |
| 5 | Check and submit | 15 min |

Open a terminal with **Ctrl+Alt+T**. Lines starting with `$` are commands; type them without the `$`.

---

## Part 1: GitHub (30 min)

**1.1 Tell git who you are** (use your real name and BGSU email):
```
$ git config --global user.name "First Last"
$ git config --global user.email you@bgsu.edu
```

**1.2 Log in to GitHub from the Jetson.** Choose *GitHub.com → HTTPS → Login with a web browser*,
then enter the one-time code it shows in the browser window that opens.
```
$ gh auth login
$ gh auth status
```

**1.3 Get the course files** (the instructor's repo, read-only for you):
```
$ mkdir -p ~/ros2_ws/src
$ cd ~/ros2_ws/src
$ gh repo clone <course-account>/robo3232-course
```

**1.4 Create your own repo.** You keep all your work for the whole course in one private repo.
```
$ cd ~
$ gh repo create robo3232-<your-username> --private --add-readme --clone
$ cd robo3232-<your-username>
```

**1.5 First commit:**
```
$ mkdir week01
$ echo "# ROBO 3232 - <Your Name>" > README.md
$ git add README.md
$ git commit -m "Add README"
$ git push
```
Refresh your repo page on GitHub: your README should be there. **That is commit 1.**

---

## Part 2: Linux mission (40 min)

A robot's computer has crashed. Its files are a mess. Find four clues and write them in
`~/robo3232-<your-username>/week01/answers.txt` exactly like this:
```
error_count=
fault_code=
calibration_id=
nickname=
```

**2.1 Copy the robot's files to your home folder and look around:**
```
$ mkdir -p ~/week01_mission
$ cp -r ~/ros2_ws/src/robo3232-course/labs/week01/robot_files ~/week01_mission/
$ cd ~/week01_mission/robot_files
$ pwd
$ ls
$ ls -l logs
```

Commands you will need: `cd`, `ls`, `ls -a`, `cat`, `less` (press `q` to quit), `head`, `tail`,
`grep`, `grep -r`, `wc -l`, `find`, `mkdir`, `cp`, `chmod`. Use `man <command>` or `<command> --help`
when stuck. Press **Tab** to auto-complete file names.

**Clue 1, error_count:** how many lines in all the logs contain `ERROR`?
Hint: `grep -r` searches a whole folder; `| wc -l` counts lines.

**Clue 2, fault_code:** one log line is more serious than an ERROR. Find its fault code.
Hint: what word do engineers use for worse than an error?

**Clue 3, calibration_id:** it is in the `config` folder, but `ls` won't show it.

**Clue 4, nickname:** a file called `notes.txt` is buried somewhere in `archive`.
Hint: `find . -name ...`

**2.2 Make the start script work.** Try `./scripts/start_robot.sh`. Read the error, then:
1. Make the script executable (`chmod`).
2. Give your robot a name for this terminal: `export ROBOT_NAME=<a name>`, then run it again.
3. Make the name permanent: `echo 'export ROBOT_NAME=<a name>' >> ~/.bashrc`
   Open a new terminal and check: `echo $ROBOT_NAME`

**2.3 Make a backup.** Create `~/week01_mission/backup/` and copy `config/robot.yaml` into it.

**2.4 Commit your answers** (commit 2):
```
$ cd ~/robo3232-<your-username>
$ git add week01/answers.txt
$ git commit -m "Week 1 Linux mission answers"
$ git push
```

---

## Part 3: Python (40 min)

**3.1 Copy the starter code and data into your repo:**
```
$ cp ~/ros2_ws/src/robo3232-course/labs/week01/python/* ~/robo3232-<your-username>/week01/
$ cd ~/robo3232-<your-username>/week01
$ code .
```
(`code .` opens VS Code in this folder. You can also use `nano analyze_log.py`.)

**3.2 Run it before changing anything:** `python3 analyze_log.py`. Everything prints zero.

**3.3 Complete TODO 1 to 6** in `analyze_log.py`. Run the program after each TODO.
When you are done, your output should look like this (numbers will match exactly):
```
Rows loaded:        300
Average battery:    11.702 V
Lowest battery:     10.808 V
Max |joint1|:       60.30 deg
Rows above 60 C:    47
Final end effector: x=0.259 m, y=-0.213 m
```
TODO 6 is the forward kinematics of a 2-link arm, the same math from your kinematics course.
Check it yourself: `end_effector(0, 0)` must return `(0.35, 0.0)`.

**3.4 Commit** (commit 3): add `analyze_log.py` and `robot_log.csv`, commit, push.

---

## Part 4: ROS 2 (20 min)

**4.1 Load ROS 2 automatically in every terminal:**
```
$ echo "source /opt/ros/jazzy/setup.bash" >> ~/.bashrc
$ source ~/.bashrc
$ echo $ROS_DISTRO
```

**4.2 Run two nodes that talk to each other.** Open two terminals:
```
Terminal 1:  $ ros2 run demo_nodes_cpp talker
Terminal 2:  $ ros2 run demo_nodes_py listener
```
One is written in C++, the other in Python, and they still understand each other. In a
third terminal, try `ros2 node list` and `ros2 topic list`. Stop the nodes with **Ctrl+C**.

---

## Part 5: Check and submit (15 min)

```
$ bash ~/ros2_ws/src/robo3232-course/labs/week01/check_week01.sh ~/robo3232-<your-username>
```
Fix anything marked FAIL (each one prints a hint) and run it again.
When every check passes, take a screenshot of the checker output and submit it on Canvas
as the **Week 1** assignment.

**Done early?** Try these: `history | tail -20` (what did you type today?), `tree ~/week01_mission`
(install with `sudo apt install tree` if allowed), or add a function to `analyze_log.py` that finds
the time when the battery first drops below 11.5 V.
