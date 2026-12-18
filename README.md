# DevOps for Beginners: Docker, K8s, AWS & Azure + 4 Projects

The course repository for the Udemy course **DevOps for Beginners: Docker, K8s, AWS & Azure + 4 Projects** by Pravin Mishra.

Here you find everything you need for the labs and assignments: setup guides, one folder per section with the assignment briefs, a troubleshooting guide, and the place to share your own work.

## Start here

1. Set up your computer. Follow the guide for your system:
   - [Windows setup](setup/WINDOWS.md) — WSL, Ubuntu and VS Code
   - [Mac setup](setup/MAC.md) — Terminal, Git and VS Code
2. Download this repository:
   ```bash
   cd ~
   git clone https://github.com/pravinmishraaws/DevOps-for-Beginners-Docker-K8s-AWS-Azure-4-Projects.git
   ```
3. Something does not work? Open [setup/TROUBLESHOOTING.md](setup/TROUBLESHOOTING.md).
4. Still stuck? Ask in the course Q&A, using the [question template](QA-GUIDELINES.md).

## What is in this repository

| Folder | What it holds |
|---|---|
| [`setup/`](setup/) | Setup guides for Windows and Mac, troubleshooting, and the optional free AI route |
| [`section-00-start-here/`](section-00-start-here/) | Section 0 assignment: **My First Live Server** |
| [`section-01-essentials/`](section-01-essentials/) | Essentials assignment: **Trace It, Break It, Fix It** |
| [`section-02-linux/`](section-02-linux/) | `break.sh` for the Linux **Break-Fix Drill** |
| [`community_contributions/`](community_contributions/) | Your own work, shared with other learners as a pull request |
| `Linux for DevOps Engineers/`, `Git & GitHub for DevOps/` | Lab notes for the Linux and Git sections. They are being updated to the new course structure. |

More section folders are added as the course is updated.

## Found something out of date?

Cloud consoles and tools change. If a command no longer works, a screen looks different, or a step is not clear, fix it with a **pull request** to this repository. You learn how in the **Git & GitHub** section.

1. **Fork** this repository and make your change in your fork.
2. Open a pull request with a clear title, for example `Fix: AWS budget step — new button name`.
3. In the description, say what changed, where you saw it, and the date you checked.

Never include secrets in a pull request: no keys, passwords, tokens or account IDs.

To share your own project work instead, see [`community_contributions/`](community_contributions/).

## The projects

You deploy these applications during the course. Each one has its own repository:

| Project | What it is |
|---|---|
| [Book Review App](https://github.com/pravinmishraaws/book-review-app) | A three-tier app: Next.js frontend, Node.js backend, MySQL database |
| [Mini Finance](https://github.com/pravinmishraaws/mini_finance) | A static finance dashboard: HTML, CSS and JavaScript |
| [React App](https://github.com/pravinmishraaws/my-react-app) | A React frontend that is built before it is served |
| [EpicBook](https://github.com/pravinmishraaws/theepicbook) | An online bookshop on Node.js with a MySQL database |
| [Portfolio website](https://github.com/pravinmishraaws/Pravin-Mishra-Portfolio) | A static personal website |

## How every section works

**Learn** the idea, do the **lab**, complete the **assignment**, push it to **GitHub** with a README, and **practise** until you can do it without the video.

## Cost

You use AWS and Azure in this course. Set a budget alert before you create anything (Section 0 shows you how), and stop or delete what you create at the end of every hands-on lecture. Cloud prices and free-tier rules change, so always check the latest details on the AWS and Azure websites.
