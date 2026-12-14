# Windows setup

By the end, you have a real Ubuntu Linux terminal inside Windows, VS Code connected to it, and the course files on your computer. This guide follows the **Windows Setup** lecture in Section 0.

## 1. Check your Windows version

Press the Windows key, type `winver` and press Enter.

You need **Windows 10 version 2004 or later (build 19041 or higher)**, or **Windows 11**. If your version is older, run Windows Update first.

## 2. Install Visual Studio Code

1. Download the Windows installer from [code.visualstudio.com](https://code.visualstudio.com).
2. Run it and accept the defaults. On **Select Additional Tasks**, make sure **Add to PATH** is ticked.
3. Open VS Code once to check it starts, then close it.

## 3. Install WSL and Ubuntu

Open the Start menu, type **PowerShell**, right-click **Windows PowerShell** and choose **Run as administrator**. Then run:

```powershell
wsl --install
```

This turns on the features Windows needs and installs **Ubuntu**, the default Linux distribution.

**Restart your computer** when it finishes. After the restart, Ubuntu opens and asks for a **username** and **password**. Nothing appears on screen while you type the password — that is normal in Linux. You need this password every time you use `sudo`.

If Ubuntu does not open on its own, open the Start menu, type **Ubuntu** and open it.

## 4. Update Ubuntu and check Git

In the Ubuntu terminal:

```bash
sudo apt update && sudo apt upgrade -y
git --version
```

If `git --version` says "command not found", install Git:

```bash
sudo apt install -y git
```

## 5. Connect VS Code to Ubuntu

1. Open VS Code, go to **Extensions**, search for **WSL**, and install the extension published by **Microsoft**.
2. In the Ubuntu terminal, run `code .`

The bottom-left corner of VS Code now shows **WSL: Ubuntu**. A terminal opened in VS Code with **Ctrl + backtick** is now your Ubuntu terminal.

## 6. Download the course files

```bash
cd ~
git clone https://github.com/pravinmishraaws/DevOps-for-Beginners-Docker-K8s-AWS-Azure-4-Projects.git
```

> **Keep your course work inside your Linux home folder** (`~`), not on the Windows `C:` drive. Linux file permissions do not work properly on Windows folders, and you need them for your server key in Section 0.

## 7. Check everything works

```bash
git --version
code --version
ls
```

You should see the versions of Git and VS Code, and the course repository folder. If something fails, see [TROUBLESHOOTING.md](TROUBLESHOOTING.md).
