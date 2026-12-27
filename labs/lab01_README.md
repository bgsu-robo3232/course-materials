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

### Part A: GitHub and VS Code

1. On your repository's page, click **Code** and copy the HTTPS address.
2. In a terminal, download your repository. Replace the address and folder name with yours:

   ```bash
   cd ~
   git clone https://github.com/ORGANIZATION/YOUR-REPO.git
   cd YOUR-REPO
   code .
   ```

3. Tell Git who you are. Run this inside your repository:

   ```bash
   git config user.name "Your Name"
   git config user.email "your-email@example.com"
   ```

4. Create a file named `hello.py`:

   ```python
   print("Hello, robot!")
   ```

5. Run it:

   ```bash
   python3 hello.py
   ```

6. Submit it:

   ```bash
   git add hello.py
   git commit -m "Add hello program"
   git push
   ```

7. Refresh your repository's page on GitHub. If you see `hello.py`, it worked.

### Part B: Build your ROS 2 workspace

Your repository is also your ROS 2 workspace. Packages go in its `src` folder.

1. From your repository folder, create a package:

   ```bash
   source /opt/ros/jazzy/setup.bash
   cd src
   ros2 pkg create --build-type ament_python --node-name hello_node my_first_package
   cd ..
   ```

2. Build it and load the result:

   ```bash
   colcon build
   source install/setup.bash
   ```

3. Run it:

   ```bash
   ros2 run my_first_package hello_node
   ```

   You should see `Hi from my_first_package.`

4. Submit it:

   ```bash
   git add src
   git commit -m "Add first ROS 2 package"
   git push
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
   
