# Week 2 Lab: Exploring a running ROS 2 system

You won't write ROS code this week. You'll run turtlesim, look inside it with the ROS 2
command-line tools, and drive the turtle with a single command.

**Finish with:** a screenshot of `check_week02.py` showing all checks passed, submitted on Canvas.

| Part | What you do | Time |
| --- | --- | --- |
| 0 | Get this week's files | 5 min |
| 1 | Run turtlesim, drive it, take an `rqt_graph` screenshot | 25 min |
| 2 | Answer six questions about the running system | 45 min |
| 3 | Drive a circle with one command | 25 min |
| 4 | Check and submit | 20 min |

---

## Part 0: Get this week's files

```
$ cd ~/ros2_ws/src/robo3232-course
$ git pull
$ mkdir -p ~/robo3232-<your-username>/week02
$ cp labs/week02/starter/* ~/robo3232-<your-username>/week02/
$ cd ~/robo3232-<your-username>/week02
$ ls
```
You'll fill in `answers.txt` and `circle.sh` in this folder.

---

## Part 1: Run turtlesim

```
Terminal 1:  $ ros2 run turtlesim turtlesim_node
Terminal 2:  $ ros2 run turtlesim turtle_teleop_key      # arrow keys drive the turtle
Terminal 3:  $ ros2 run rqt_graph rqt_graph
```
In `rqt_graph`, choose **Nodes/Topics (all)** and click refresh. Take a screenshot of the
window (**Shift+PrtSc**, then select the window) and save it as `rqt_graph.png` in your
`week02` folder.

---

## Part 2: Look inside

Use these commands in a new terminal to answer the questions in `answers.txt`:
```
$ ros2 node list
$ ros2 topic list
$ ros2 topic info /turtle1/cmd_vel
$ ros2 topic echo /turtle1/pose          # Ctrl+C to stop
$ ros2 topic hz /turtle1/pose            # wait a few seconds, Ctrl+C
$ ros2 interface show <a message type>
$ ros2 service list
```

| Key in answers.txt | Question |
| --- | --- |
| `turtlesim_node_name` | What is the name of the turtlesim node? |
| `cmd_vel_type` | What message type does `/turtle1/cmd_vel` use? |
| `pose_type` | What message type does `/turtle1/pose` use? |
| `pose_field_count` | How many fields does that pose message have? |
| `pose_rate_hz` | How often is `/turtle1/pose` published, in Hz? |
| `clear_service` | Which service erases the turtle's drawing? |

Try the clear service once: `ros2 service call /<your answer> std_srvs/srv/Empty`

Commit what you have so far:
```
$ cd ~/robo3232-<your-username>
$ git add week02
$ git commit -m "Week 2 answers"
$ git push
```

---

## Part 3: Drive a circle

Edit `circle.sh` so it contains one `ros2 topic pub` command that makes turtle1 drive in a
circle. Test it with `bash circle.sh` while turtlesim runs (Ctrl+C to stop). Hints:
```
$ ros2 topic pub --help
$ ros2 interface show geometry_msgs/msg/Twist
```

---

## Part 4: Check and submit

```
$ history > ~/robo3232-<your-username>/week02/commands.txt
$ cd ~/robo3232-<your-username>
$ git add week02
$ git commit -m "Week 2 lab"
$ git push
$ python3 ~/ros2_ws/src/robo3232-course/labs/week02/check_week02.py ~/robo3232-<your-username>
```
Fix anything marked FAIL and run it again. When every check passes, submit the **Week 2**
assignment on Canvas with a screenshot of the checker output and a short video (10–20 s)
of your turtle driving the circle.

**Done early?** Start a second turtlesim with `--ros-args -r __node:=turtlesim2` and drive both.
