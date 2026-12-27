# Lab 1: GitHub, VS Code, and Your First ROS 2 Package
 
**ROBO 3232** | Due date: see Canvas
 
## Goal
 
Learn to work in VS Code, write a small Python program, build your first ROS 2 package, and submit both with Git.
 
## Get your Lab 1 repository
 
You do your work in your own private repository. **Do not create it yourself.** GitHub makes it when you accept the assignment.
 
1. Accept the emailed invitation to the course organization, if you have not already.
2. Open the **Lab 1 link in Canvas** and sign in with your GitHub account.
3. Accept the assignment, then open your new repository. Its name ends with your GitHub username.
 
| Item in your repository | What to do with it |
|---|---|
| `src/` | Create your ROS 2 package here in Part B |
| `ANSWERS.md` | Fill in during Part C |

 
Keep this page open in your browser while you work.

## Part A: VS Code and your first commit
 
You will do everything in this lab inside VS Code: editing, running commands, and submitting.
 
### A1. Open VS Code and sign in to GitHub
 
1. Open **VS Code** from the applications menu, or type `code` in a terminal.
   - *At home on Windows:* click the blue or green button in the bottom-left corner and choose **Connect to WSL** first.
2. Click the **Accounts** icon (a person) near the bottom left.
3. If you see an option to sign in with **GitHub**, choose it. Your browser opens. Sign in, approve VS Code, and return to VS Code. If there is no such option, continue. VS Code will ask you in A2.
4. Check that Git is installed. Press `` Ctrl+` `` (the key above Tab) to open a terminal in VS Code, then run:
 
   ```bash
   git --version
   ```
 
   You should see a version number, such as `git version 2.43.0`. If you see `command not found`:
   - *On a lab computer:* tell your instructor or TA.
   - *On your own computer:* run `sudo apt update`, then `sudo apt install -y git`. Restart VS Code.
 
### A2. Clone your repository
 
Cloning downloads your Lab 1 repository to the computer.
 
1. On GitHub, open **your Lab 1 repository** (its name ends with your username). Click the green **Code** button, choose **HTTPS**, and copy the address.
2. In VS Code, press `Ctrl+Shift+P` to open the **Command Palette**. This is a search box for every VS Code command.
3. Type `Git: Clone` and press Enter. Paste your address and press Enter again.
4. Choose your **home folder** as the location.
5. If VS Code asks you to sign in to GitHub, allow it.
6. When asked, click **Open**. If asked whether you trust the authors, click **Yes**.
 
**Checkpoint:** you should see `README.md` and `src` in the panel on the left.
 
### A3. Find your way around
 
| Part of VS Code | Where | What it is for |
|---|---|---|
| **Explorer** | Top icon on the left | Your files and folders |
| **Source Control** | Branch icon on the left | Saving and submitting with Git |
| **Extensions** | Blocks icon on the left | Adding features |
| **Editor** | Center | Where you write code |
| **Terminal** | Bottom | Where you type Linux commands |
 
Try these now:
 
- Click `README.md`, then press `Ctrl+Shift+V` to read it as a formatted page.
- Press `` Ctrl+` `` (the key above Tab) to open the **Terminal**. It starts in your repository folder.
- Click the **+** in the terminal panel to open a second terminal. You will need this often with ROS 2.
 
### A4. Install the Python extension
 
1. Open **Extensions** and search for `Python`.
2. Install the one published by **Microsoft**. If it says **Uninstall**, it is already installed.
 
### A5. Write and run a program
 
1. In the **Explorer**, click the **New File** icon and name the file `hello.py`.
2. Write a program that prints exactly this:
 
   ```
   Hello, robot!
   ```
 
3. Save it with `Ctrl+S`. A dot on the file's tab means it is not saved yet.
4. Run it in the VS Code terminal:
 
   ```bash
   python3 hello.py
   ```
 
### A6. Submit with Git commands
 
Run these in the VS Code terminal.
 
1. Check that you are in your repository folder:
 
   ```bash
   git status
   ```
 
   You should see `On branch main` and `hello.py` listed under "Untracked files." If you see `not a git repository`, choose **File → Open Folder**, select your repository folder, and open a new terminal.
 
2. Tell Git who you are. You only do this once for each repository:
 
   ```bash
   git config user.name "Your Name"
   git config user.email "your-email@example.com"
   ```
 
3. Check that Git saved your details. This should print your name:
 
   ```bash
   git config user.name
   ```
 
4. Submit your file:
 
   ```bash
   git add hello.py
   git commit -m "Add hello program"
   git push
   ```
 
   | Command | What it does |
   |---|---|
   | `git status` | Shows what changed |
   | `git add` | Chooses what to include |
   | `git commit` | Saves a snapshot on this computer |
   | `git push` | Sends your snapshots to GitHub |
 
**Checkpoint:** refresh your repository's page on GitHub. You should see `hello.py`.
 
### A7. Submit again, using VS Code buttons
 
The buttons do the same thing as the commands.
 
1. In `hello.py`, add a second line that prints your name. Save and run it.
2. Open **Source Control**. Click `hello.py` in the list to see exactly what changed.
3. Point to `hello.py` and click **+** to stage it. This is `git add`.
4. Type a message, such as `Print my name`, and click **Commit**.
5. Click **Sync Changes** to push. If asked to confirm, click **OK**.
 
**Checkpoint:** on GitHub, click the commit count near the top of your file list. You should see both of your commits.
 
## Part B: Your first ROS 2 package
 
1. In the VS Code terminal, create a package:
 
   ```bash
   source /opt/ros/jazzy/setup.bash
   cd src
   ros2 pkg create --build-type ament_python --node-name hello_node my_first_package
   cd ..
   ```
 
2. Build it, load it, and run it:
 
   ```bash
   colcon build
   source install/setup.bash
   ros2 run my_first_package hello_node
   ```
 
3. Open `src/my_first_package/my_first_package/hello_node.py` in VS Code. Change the message so it includes your name.
4. Build and run it again. Take a screenshot of the new message.
5. Submit your work:
 
   ```bash
   git add src
   git commit -m "Add first ROS 2 package"
   git push
   ```
 
**Checkpoint:** you should see `src/my_first_package` on GitHub, but no `build`, `install`, or `log` folders.
 
## Part C: Finish up
 
Fill in `ANSWERS.md`. Submit them with the **Source Control** buttons, or with these commands:
 
```bash
git add ANSWERS.md 
git commit -m "Complete answers"
git push
```
   ```

## What to submit

| Item | Where |
|---|---|
| `hello.py` and `src/my_first_package` | Your GitHub repository |
| Screenshot of `hello_node` running | Canvas ||

## Self-check 
 
- [ ] My code appears on GitHub
- [ ] My workspace builds without errors
- [ ] I can explain what `git add`, `git commit`, and `git push` each do
- [ ] I can explain why we `source` a ROS 2 workspace

## Grading (10 points)
 
| Item | Points |
|---|---|
| `hello.py` runs and prints the correct message | 3 |
| ROS 2 package builds and prints my own message | 3 |
| At least three commits with clear messages | 1 |
| `ANSWERS.md` is complete and in my own words | 3 |


## Common problems

| Problem | Try this |
|---|---|
| `ros2: command not found` | Run `source /opt/ros/jazzy/setup.bash`. Each new terminal needs this. |
| `Package 'my_first_package' not found` | From your repository folder, run `source install/setup.bash`. |
| `colcon build` finds 0 packages | Make sure you are in your repository folder, not inside `src`. |
| `git push` asks for a password | GitHub does not accept your account password here. Sign in to GitHub through VS Code, then try again. |
| `Repository not found` | Check that you accepted the assignment and signed in with the right GitHub account. |


## Getting help

1. Check the table above.
2. Ask the TA/instructor or post in the Canvas discussion. Include the command you ran and the full error message.
3. Come to office hours (times are in Canvas).
   
