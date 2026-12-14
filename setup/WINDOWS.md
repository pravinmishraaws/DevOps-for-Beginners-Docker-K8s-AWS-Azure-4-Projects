# Windows setup: VS Code, WSL, Ubuntu and the course files

By the end of this guide you have:
- **Ubuntu Linux** running inside Windows (WSL)
- **VS Code** connected to it
- **Git** and the **course files** in your Linux home folder

It follows the **Windows Setup** lecture in Section 0. Do one step at a time, and check the **You should see** line before you move on.

**Time:** about 30 minutes, including one restart.
**You need:** a Windows 10 or 11 computer, an administrator account on it, and an internet connection.

---

## Step 1 — Check your Windows version

1. Press the **Windows key**, type `winver` and press **Enter**.
2. Read the version and build number in the window that opens.

**You should see:** Windows 11, or Windows 10 **version 2004 or later (build 19041 or higher)**.

If your version is older, run **Windows Update** first, then start this guide again.

---

## Step 2 — Install Visual Studio Code

1. Open [code.visualstudio.com](https://code.visualstudio.com) and download the **Windows** installer.
2. Run the installer and accept the defaults.
3. On the **Select Additional Tasks** screen, make sure **Add to PATH** is ticked.
4. Finish the installer, open VS Code once to check it starts, then close it.

**You should see:** VS Code opens with its Welcome page.

> **Why Add to PATH?** It lets you open VS Code from the Linux terminal with `code`. You use it in Step 5.

---

## Step 3 — Install WSL and Ubuntu

1. Open the **Start** menu and type **PowerShell**.
2. Right-click **Windows PowerShell** and choose **Run as administrator**. Choose **Yes** when Windows asks.
3. Run:

   ```powershell
   wsl --install
   ```

   This turns on the Windows features WSL needs and installs **Ubuntu**, the default Linux distribution.
4. When it finishes, **restart your computer**. Do not skip the restart.

**You should see:** the install finishes and asks you to restart.

> **Only help text appeared?** WSL is already installed. Run `wsl --list --online`, then `wsl --install -d Ubuntu`.

---

## Step 4 — Create your Linux user

After the restart, an **Ubuntu** window opens and finishes installing. If it does not open, open the **Start** menu, type **Ubuntu** and open it.

1. Type a **username**: lowercase, no spaces (for example `alex`). Press **Enter**.
2. Type a **password** and press **Enter**. Type it again to confirm.

> **Nothing appears while you type the password.** No dots, no stars. That is normal in Linux.

This is your Linux password. You need it every time you run a command with `sudo`, so choose one you will remember.

**You should see:** a prompt like `alex@YOUR-PC:~$`.

**Optional check.** In PowerShell (not as administrator), run `wsl -l -v`. You should see **Ubuntu** with **VERSION 2**.

---

## Step 5 — Update Ubuntu and check Git

In the Ubuntu terminal:

```bash
sudo apt update && sudo apt upgrade -y
```

- `sudo` runs the command as administrator, so it asks for your Linux password.
- `apt update` downloads the latest list of software; `apt upgrade -y` installs the newer versions.

Then check Git:

```bash
git --version
```

**You should see:** `git version 2.` followed by more numbers.

If you see `command not found` instead, install Git and check again:

```bash
sudo apt install -y git
```

---

## Step 6 — Connect VS Code to Ubuntu

1. Open VS Code. Go to **Extensions** (or press **Ctrl + Shift + X**).
2. Search for **WSL** and install the extension published by **Microsoft**.
3. Go back to the **Ubuntu** terminal and run:

   ```bash
   code .
   ```

   The first time, VS Code installs a small server inside Ubuntu. This takes a moment.

**You should see:** VS Code opens, and the **bottom-left corner shows WSL: Ubuntu**.

Now press **Ctrl + backtick** (the `` ` `` key — on a US keyboard, left of 1) in VS Code. The terminal that opens is your Ubuntu terminal.

---

## Step 7 — Download the course files

In the Ubuntu terminal (or the VS Code terminal from Step 6):

```bash
cd ~
git clone https://github.com/pravinmishraaws/DevOps-for-Beginners-Docker-K8s-AWS-Azure-4-Projects.git
```

- `cd ~` moves you to your Linux home folder.
- `git clone` downloads a full copy of the repository. You learn how it works in the Git section.

**You should see:** `Cloning into 'DevOps-for-Beginners-Docker-K8s-AWS-Azure-4-Projects'...` and then the prompt again.

> **Keep your course work in your Linux home folder** (`~`), not on the Windows `C:` drive (`/mnt/c/...`). Linux file permissions do not work properly on Windows folders, and you need them for your server key in Section 0.

---

## Step 8 — Check everything works

```bash
git --version
code --version
ls
```

**You should see:**
- a Git version
- a VS Code version number (with more lines under it)
- `DevOps-for-Beginners-Docker-K8s-AWS-Azure-4-Projects` in the list

If all three work, your Windows setup is complete.

---

## Something did not work?

1. Read the error message to the end.
2. Check [TROUBLESHOOTING.md](TROUBLESHOOTING.md#windows-and-wsl).
3. Still stuck? Ask in the course Q&A with the [question template](../QA-GUIDELINES.md).

Found a step that is wrong or out of date? Fix it with a pull request — see the main [README](../README.md#found-something-out-of-date).
