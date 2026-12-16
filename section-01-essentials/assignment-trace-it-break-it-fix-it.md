# Assignment: Trace It, Break It, Fix It

Essentials: How the Internet Delivers Your App

## What You Are Building

A short document that shows how a request reaches your server, and two incident reports for faults you create and repair yourself.

**Before you start:** you have finished the Start Here section and the Essentials lectures. You need `my-first-server` with Nginx and your page.

Create a folder called `section-01-essentials` with a file called `README.md`.

## Step 1 — Trace it

Start your server and answer these questions in your README, with the command you used for each one:

1. What is the private IP address of your laptop?
2. What are the public and private IP addresses of your server?
3. Which programs are listening on your server, and on which ports?
4. Which status code do you get for your home page, and for a page that does not exist?
5. Which DNS servers are responsible for a domain you use every day? (`dig +short NS <domain>`)

Do not publish your own home's public IP address. Write `<my public IP>` instead.

Verify: every answer has a command next to it.

## Step 2 — Draw it

Draw the road from your browser to your page: client, home router, internet, security group, port, Nginx. Paper and a photo are fine.

Verify: your drawing shows the public address, the port number and the security group.

## Step 3 — Break it: the program

On the server:

```bash
sudo systemctl stop nginx
```

Find the fault with the five steps from the **Troubleshoot Like an Engineer** lecture, and repair it.

## Step 4 — Break it: the door

Delete the HTTP rule from the security group. Find the fault with the same five steps, and repair it. Do not delete the SSH rule.

## Step 5 — Write two incident reports

Use this form for each fault:

```text
What the user saw:
The exact error:
What I tested, and what each test showed:
The reason:
The fix:
How I proved the fix:
```

Verify: somebody who was not there can understand what happened.

## Step 6 — Read a project

Open the `frontend` folder of the [Book Review App](https://github.com/pravinmishraaws/book-review-app) and answer the five questions from **The Tech Stack You Will Deploy in This Course**, using its README.

Verify: you can name the setting that tells the frontend where the backend is.

## Step 7 — Stop the server

Check that the HTTP rule is back and your page opens. Then stop the instance.

Verify: the instance state is **Stopped**.

## What We Covered

IP addresses, ports, DNS, status codes, security groups, app architecture, reading a README, and a troubleshooting method you can repeat.

## Troubleshooting

| Symptom | Check |
|---|---|
| SSH times out | The public IP is new after each start. Set the SSH rule to **My IP** again |
| `dig: command not found` in Ubuntu | `sudo apt update`, then `sudo apt install -y bind9-dnsutils` |
| The page still opens after `stop nginx` | Your browser shows a saved copy. Test with `curl` |
| "Connection refused" after you add the HTTP rule | Nginx is still stopped. `sudo systemctl start nginx` |
