# Assignment: My First Live Server

Section 0 — Start Here

## What You Are Building

Your own Ubuntu server on AWS, serving a web page with your name on it — the server from the **Your First Server** lecture.

**Before you start:** your computer is set up (Windows or Mac setup), your AWS account is secured with MFA and a budget alert, and you have launched your first server.

## Step 1 — Start your server

Start `my-first-server` in the EC2 console and copy its new public IPv4 address.

Verify: the instance state is **Running**.

## Step 2 — Connect and check Nginx

```bash
ssh -i ~/my-first-server.pem ubuntu@<PUBLIC_IP>
systemctl status nginx
```

Verify: Nginx shows **active (running)**.

## Step 3 — Improve your page

Change `/var/www/html/index.html` so it shows your name, today's date and one sentence on why you are learning DevOps.

Verify: `http://<PUBLIC_IP>` in your browser shows the new page.

## Step 4 — Collect your proof

Save in a folder called `section-00-first-server`:

1. A screenshot of the page, with the address bar visible.
2. A `README.md` with: what you built (two or three lines), the steps you followed, one problem you hit and how you solved it (or one thing that confused you), and what you learned.

You will push this folder to GitHub as your first portfolio commit in the Git section.

## Step 5 — Stop the server

Stop the instance in the EC2 console. Do not terminate it — Sections 1 and 2 use it again.

Verify: the instance state is **Stopped**.

## What We Covered

Launching an EC2 instance, security group rules for SSH and HTTP, connecting with an SSH key, installing and checking Nginx, deploying a page, and stopping resources to control cost.

## Troubleshooting

| Symptom | Check |
|---|---|
| Browser times out | Use `http://`, not `https://`; security group allows HTTP from anywhere |
| SSH times out | Your IP changed — edit the SSH rule to **My IP** again; you are using the new public IP |
| `Permission denied (publickey)` | User is `ubuntu`; correct `.pem` file; file permissions are `400` |
| `UNPROTECTED PRIVATE KEY FILE` | Run `chmod 400 ~/my-first-server.pem` (on Windows, keep the key in your Linux home folder, not on `C:`) |
