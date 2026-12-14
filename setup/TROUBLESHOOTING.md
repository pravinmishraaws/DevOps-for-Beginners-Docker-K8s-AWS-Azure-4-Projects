# Troubleshooting

The most common setup problems, and what to check. If your problem is not here, ask in the course Q&A using the [question template](../QA-GUIDELINES.md), with the exact error copied as text.

## Windows and WSL

| Problem | What to do |
|---|---|
| `wsl --install` fails with an access or permission error | Open PowerShell with **Run as administrator** and run it again. |
| `wsl --install` only prints help text | WSL is already installed. Run `wsl --list --online`, then `wsl --install -d Ubuntu`. |
| Ubuntu fails to start with an error about virtualization or a required feature | Virtualization is switched off on your computer. Turn it on in your computer's BIOS/UEFI settings (search your laptop model + "enable virtualization"), then restart. |
| You did not restart after `wsl --install` | Restart now. Ubuntu finishes installing after the restart. |
| You forgot your Ubuntu password | In PowerShell: `wsl -u root`, then `passwd <your-username>`, then `exit`. |
| Nothing appears when you type your password | That is normal in Linux. Type it and press Enter. |
| `code: command not found` in Ubuntu | Reinstall VS Code with **Add to PATH** ticked, close all terminals, and open Ubuntu again. |
| VS Code does not show **WSL: Ubuntu** | Install the **WSL** extension published by Microsoft, then run `code .` from the Ubuntu terminal, not from PowerShell. |
| Permission errors on your course files or `.pem` key | Your files are on the Windows drive (`/mnt/c/...`). Keep them in your Linux home folder: `cd ~`. |

## Mac

| Problem | What to do |
|---|---|
| `git --version` shows no pop-up and no version | Run `xcode-select --install`. |
| `code: command not found` | In VS Code, **Command + Shift + P** → **Shell Command: Install 'code' command in PATH**. Then open a new Terminal window. |
| VS Code updates fail | Move **Visual Studio Code** from Downloads into **Applications**. |

## Git and the course repository

| Problem | What to do |
|---|---|
| `git clone` says "repository not found" | Check the address for typos. Copy it from the repository page: **Code** → **HTTPS**. |
| `fatal: destination path ... already exists` | You already cloned it. Run `cd ~` and `ls` to find the folder. |
| `ls` does not show the course folder | You are in a different folder. Run `cd ~`, then `ls`. |

## Your first server (AWS)

| Problem | What to do |
|---|---|
| SSH times out | The instance is **Running**; you use its **current** public IP (it changes after a stop and start); the security group allows SSH from **My IP** — and your IP may have changed. |
| `Permission denied (publickey)` | The user is `ubuntu`; you use the right `.pem` file; its permissions are `400`. |
| `UNPROTECTED PRIVATE KEY FILE` | Run `chmod 400 ~/my-first-server.pem`. On Windows, keep the key in your Linux home folder, not on `C:`. |
| The browser times out on your server's address | Use `http://`, not `https://`, and check the security group allows HTTP (port 80). |
| An AWS budget alert email arrived | Open the console, find what is running, and stop or delete it. |
