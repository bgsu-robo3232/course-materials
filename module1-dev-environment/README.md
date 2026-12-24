
**ROBO 3232: Robot Modeling and Simulation** 
# Module 1: Development Environment

In this module you set up the tools you will use all semester: Linux, VS Code, Git and GitHub, Python, and a ROS 2 workspace. By the end, you will be able to write code, run it on a lab computer, and submit it through GitHub.
No Linux, Git, or ROS experience is expected.

## Learning goals

After this module, you can:

- Explain why robot modeling and simulation matter, and where ROS 2 fits in
- Move around Linux and manage files from the terminal
- Edit and run Python programs in VS Code
- Save and submit your work with Git and GitHub
- Create and build a ROS 2 workspace

## Before the first lab

- [ ] Create a [GitHub account](https://github.com/signup) and turn on two-factor authentication
- [ ] Submit your GitHub username in the Canvas survey
- [ ] Accept the emailed invitation to the course organization
- [ ] Read this page

You do not need to install anything on your own computer. All labs can be done on the lab computers. If you would also like to work at home, see the [setup guides](../setup/README.md).

## Schedule

| Week | Topics | Activity | Due |
|---|---|---|---|
| 1 | Course overview, why we simulate robots, history of ROS, from ROS 1 to ROS 2 | **Lab 1, Part A:** GitHub and VS Code | See Canvas |
| 2 | Linux terminal, Python review, ROS 2 workspaces | **Lab 1, Part B:** Build your workspace | See Canvas |

## Lab computers

| Item | Version |
|---|---|
| Computer | NVIDIA Jetson Orin NX |
| ROS 2 | Jazzy |
| Editor | VS Code |

Check that ROS 2 is ready by opening a terminal and running:

## Lab 1

Open the Lab 1 link in Canvas and accept the assignment. You will get your own private repository with the starter files.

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

| Item ----------------------------------|---------------- Where |
| `hello.py` and `src/my_first_package`  | Your GitHub repository |
| Completed `AI_USE.md` | Your GitHub repository |
| Screenshot of `hello_node` running | Canvas |

## Using AI

You may use AI tools to explain errors and commands or to help you write code. You must understand what you submit and be ready to explain it. Record in `AI_USE.md` what you asked, what you used, and how you checked it.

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
   
