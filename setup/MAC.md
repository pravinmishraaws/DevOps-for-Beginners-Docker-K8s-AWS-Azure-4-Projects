# Mac setup

By the end, you have Git, VS Code and the course files ready. This guide follows the **Mac Setup** lecture in Section 0.

## 1. Open the Terminal

Press **Command + Space**, type **Terminal** and press Enter. Right-click its icon in the Dock and choose **Keep in Dock**.

## 2. Install Git

```bash
git --version
```

If you see a version number, Git is installed. If not, macOS offers to install the **command line developer tools** — click **Install** and wait, then run `git --version` again.

If no pop-up appears, run `xcode-select --install`.

## 3. Install Visual Studio Code

1. Download the Mac version from [code.visualstudio.com](https://code.visualstudio.com).
2. Drag **Visual Studio Code** into your **Applications** folder. If it stays in Downloads, updates can fail later.
3. Open VS Code, press **Command + Shift + P**, type **shell command**, and choose **Shell Command: Install 'code' command in PATH**.
4. Close the Terminal, open a new one, and check:

```bash
code --version
```

## 4. Download the course files

```bash
cd ~
git clone https://github.com/pravinmishraaws/DevOps-for-Beginners-Docker-K8s-AWS-Azure-4-Projects.git
cd DevOps-for-Beginners-Docker-K8s-AWS-Azure-4-Projects
code .
```

VS Code opens with the course files. Press **Control + backtick** to open a terminal inside VS Code.

## 5. Check everything works

```bash
git --version
code --version
ls
```

You should see the versions of Git and VS Code, and the course files. If something fails, see [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

> Some Linux commands behave slightly differently on macOS. That does not matter much: from Section 0 onwards you run them on a real Linux server in the cloud.
