# Setup Guide

**ROBO 3232: Robot Modeling and Simulation**

This course uses **Ubuntu 24.04** and **ROS 2 Jazzy**. The lab computers are the main course environment, so **setting up your own computer is optional**.

| I want to... | Go to |
|---|---|
| Work on a lab computer | [Lab computers](#lab-computers) |
| Work at home on Windows | [Windows](#windows), then [Install the course software](#install-the-course-software) |
| Work at home on a Mac | [Mac](#mac), then [Install the course software](#install-the-course-software) |
| Work at home on Linux (Ubuntu 24.04) | [Install the course software](#install-the-course-software) |

## Lab computers

ROS 2, VS Code, and Git are already installed. Please do not upgrade the system or install a different ROS version.

Open a terminal and run:

```bash
source /opt/ros/jazzy/setup.bash
echo $ROS_DISTRO
```

If you see `jazzy`, you are ready for [Module 1](../module1-dev-environment/README.md). If not, tell your instructor or TA which computer you are using.

## Home setup

You need about 40 GB of free disk space, a good internet connection, and 1–2 hours. Back up important files first.

### Windows

You will run Ubuntu inside Windows using WSL. This needs Windows 11, or Windows 10 version 2004 or later.

1. Right-click the Start button and open **Terminal (Admin)** or **PowerShell (Admin)**.
2. Run:

   ```powershell
   wsl --install -d Ubuntu-24.04
   ```

3. Restart your computer.
4. Open **Ubuntu 24.04** from the Start menu. Create a Linux username and password when asked. Nothing appears while you type the password, which is normal.
5. Install [VS Code](https://code.visualstudio.com/) **in Windows**, not in Ubuntu.
6. In VS Code, open **Extensions** and install **WSL** by Microsoft.

#### Opening an Ubuntu terminal
 
You will often need two or more Ubuntu terminals at once. Use any of these:
 
- **New tab (easiest):** in Windows Terminal, click the **down arrow** next to the **+** tab button and choose **Ubuntu-24.04**.
- **From PowerShell or Command Prompt, in the same tab:**
 
  ```powershell
  wsl -d Ubuntu-24.04 --cd ~
  ```
 
  Type `exit` to go back to PowerShell.

Continue to [Install the course software](#install-the-course-software). Run those commands in the **Ubuntu** window, not PowerShell.

> Keep course files in your Ubuntu home folder (`~`), not under `/mnt/c`. Builds are much faster there.

### Mac

You will run Ubuntu in a virtual machine using the free app UTM. We suggest a Mac with at least 16 GB of memory. With less, use the lab computers.

1. Install [UTM](https://mac.getutm.app/).
2. Download an Ubuntu **24.04** installer from [ubuntu.com](https://ubuntu.com/download):
   - **Apple Silicon (M1 or later):** Ubuntu Server for **ARM**
   - **Intel:** Ubuntu Desktop
3. In UTM, click **+**, then **Virtualize**, then **Linux**, and select the file you downloaded.
4. Give it 8 GB of memory, 4 CPU cores, and 40 GB of storage.
5. Start it and follow the Ubuntu installer. If the screen goes black at the final restart, quit the virtual machine, remove the installer file from its CD/DVD drive, and start it again.
6. If you installed Ubuntu Server, add the desktop:

   ```bash
   sudo apt update
   sudo apt install ubuntu-desktop
   sudo reboot
   ```

For help, see the [UTM Ubuntu guide](https://docs.getutm.app/guides/ubuntu/). Then continue below, inside the virtual machine.

> 3D simulation can be slow in a virtual machine. Use the lab computers for simulation work if yours struggles.

## Install the course software

Run these steps in an Ubuntu terminal.

### 1. Check your Ubuntu version

```bash
lsb_release -rs
```

You need `24.04`. ROS 2 Jazzy will not install this way on other versions.

### 2. Set the locale
 
ROS 2 needs a language setting (locale) that supports UTF-8 text. Check yours:
 
```bash
locale
```
 
If the `LANG` line ends in `UTF-8`, go to step 3. If not, run:
 
```bash
sudo apt update
sudo apt install -y locales
sudo locale-gen en_US en_US.UTF-8
sudo update-locale LC_ALL=en_US.UTF-8 LANG=en_US.UTF-8
export LANG=en_US.UTF-8
```
 
Run `locale` again to check that `LANG` now shows `en_US.UTF-8`.
 
### 3. Add the ROS 2 software source

```bash
sudo apt update
sudo apt install -y software-properties-common curl git
sudo add-apt-repository -y universe
```

Copy and run this block all at once:

```bash
export ROS_APT_SOURCE_VERSION=$(curl -s https://api.github.com/repos/ros-infrastructure/ros-apt-source/releases/latest | grep -F "tag_name" | awk -F\" '{print $4}')
curl -L -o /tmp/ros2-apt-source.deb "https://github.com/ros-infrastructure/ros-apt-source/releases/download/${ROS_APT_SOURCE_VERSION}/ros2-apt-source_${ROS_APT_SOURCE_VERSION}.$(. /etc/os-release && echo $VERSION_CODENAME)_all.deb"
sudo dpkg -i /tmp/ros2-apt-source.deb
```

### 4. Install ROS 2 Jazzy

```bash
sudo apt update
sudo apt upgrade -y
sudo apt install -y ros-jazzy-desktop ros-dev-tools
```

This is a large download and may take a while.

### 5. Load ROS 2 automatically

Run this **once**. It loads ROS 2 in every new terminal:

```bash
echo "source /opt/ros/jazzy/setup.bash" >> ~/.bashrc
source ~/.bashrc
```

### 6. Install VS Code (Mac and Ubuntu only)

Windows users already did this.

1. Inside Ubuntu, download the `.deb` file from the [VS Code download page](https://code.visualstudio.com/Download). Choose **Arm64** on an Apple Silicon Mac, or **x64** on other computers.
2. Install it:

   ```bash
   cd ~/Downloads
   sudo apt install ./code_*.deb
   ```

## Test your setup

**ROS 2:** open two terminals. In the first, run:

```bash
ros2 run demo_nodes_cpp talker
```

In the second, run:

```bash
ros2 run demo_nodes_py listener
```

The second terminal should show `I heard: [Hello World: ...]`. Press `Ctrl+C` in each to stop.

**Graphics:** run `rviz2`. A window with a 3D grid should open.

**Tools:** each of these should print a version or help text, not an error:

```bash
git --version
code --version
colcon --help
```

### Checklist

- [ ] `lsb_release -rs` shows `24.04`
- [ ] `echo $ROS_DISTRO` shows `jazzy`
- [ ] The listener receives messages from the talker
- [ ] `rviz2` opens
- [ ] Git, VS Code, and colcon all respond

All done? Go to [Module 1](../module1-dev-environment/README.md).

## Common problems

| Problem | Try this |
|---|---|
| `ros2: command not found` | Run `source /opt/ros/jazzy/setup.bash`, then repeat step 4. |
| `Unable to locate package ros-jazzy-desktop` | Check that you have Ubuntu 24.04, repeat step 2, then run `sudo apt update`. |
| `Ubuntu-24.04` is not found by WSL | Run `wsl --list --online` and use the name shown there. |
| WSL install stops at 0.0% | Run `wsl --install --web-download -d Ubuntu-24.04`. |
| WSL says virtualization is not enabled | Turn on virtualization in your computer's BIOS/UEFI. Search for your model's instructions, or ask for help. |
| `code: command not found` in WSL | Open VS Code in Windows once, check that the WSL extension is installed, then open a new Ubuntu window. |
| `rviz2` does not open in WSL | In PowerShell, run `wsl --update`, then `wsl --shutdown`. Open Ubuntu and try again. |

## Getting help

Do not spend more than an hour stuck on home setup. You can always use the lab computers. When you ask for help, include:

1. Your computer type (Windows, Mac, or Linux)
2. The step you were on
3. The command you ran and the full error message

Official instructions: [ROS 2 Jazzy on Ubuntu](https://docs.ros.org/en/jazzy/Installation/Ubuntu-Install-Debs.html)
