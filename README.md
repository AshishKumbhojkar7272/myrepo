# Simple Jenkins CI/CD Demo Repo

This repository contains a minimal web app and Jenkins pipeline files to demonstrate a basic CI/CD flow on an Ubuntu EC2 instance running Jenkins.

## Contents
- `index.html` — Simple static web page.
- `Jenkinsfile` — Declarative pipeline (checkout → test → deploy).
- `deploy.sh` — Shell script for Freestyle job deployments.
- `test.sh` — Simple test script.
- `.gitignore` — Ignore typical junk.

## Quick setup (on your Ubuntu EC2 where Jenkins is installed)

1. Ensure Jenkins user can run sudo for deployment commands OR adjust `Jenkinsfile`/`deploy.sh` to copy files using a different method (e.g., SSH to the web server).
2. Install Apache (if not present):
   ```
   sudo apt update
   sudo apt install -y apache2
   sudo systemctl enable --now apache2
   ```
3. (Optional) Make Jenkins owner of webroot if you prefer Jenkins to copy files without sudo:
   ```
   sudo chown -R jenkins:jenkins /var/www/html
   ```
4. Create a new Pipeline job in Jenkins, point it to this repo, and run the pipeline. Or create a Freestyle job and call `deploy.sh`.

## Notes
- `Jenkinsfile` references the repo URL — change `'https://github.com/yourname/my-webapp.git'` to your actual GitHub repository URL.
- If Jenkins runs on a different server than Apache, consider using SSH-based deployment or a copied artifact mechanism.
