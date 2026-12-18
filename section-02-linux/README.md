# Section 2: Linux for DevOps

## Break-Fix Drill

`break.sh` is the script for the lecture **Break-Fix Drill: Five Things Are Broken on Your Server**.

Please do not read the script before you have done the drill.

Use it only on your own practice server with the Mini Finance website.

1. Send it to your server from your own computer:
   ```bash
   cd ~/DevOps-for-Beginners-Docker-K8s-AWS-Azure-4-Projects/section-02-linux
   scp break.sh my-first-server:~/
   ```
2. On the server, break one thing: `bash break.sh 1` (a number from 1 to 5).
3. Find the reason and repair it. Then watch the lecture to compare.
4. Completely stuck? `bash break.sh fix` puts everything back.
