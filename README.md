# CSC 4726 Final Project: Mini Office Server

## Student Information
Name: Abdul Wasay
Registration Number: 2312183
Section: D
N: 183

## Project Overview
This project creates a mini office server using Ubuntu WSL2. 
This includes two teams, Sales and HR, with separate users, shared folders, access permissions and automated nightly backups.

## Scripts

### setup.sh
This script creates the Sales and HR groups, users, team folders, and backup directory. It also configures folder permissions.

Run command:
sudo ./setup.sh 183

### backup.sh
This script creates a compressed backup of the selected team's folder and saves it in /srv/backups with the current date.

Run commands:
sudo ./backup.sh sales183
sudo ./backup.sh hr183

## Cron Jobs
The following jobs are configured in root's crontab:

30 2 * * * /bin/bash /home/wasay/csc4726-final-2312183/backup.sh sales183
30 2 * * * /bin/bash /home/wasay/csc4726-final-2312183/backup.sh hr183

These jobs automatically back up both team folders every day at 2:30 AM.

## Real Office Server Improvements
I would keep an additional backup copy on an offsite server.
I would follow the 3-2-1 backup rule.
I would use secure SSH access and stronger authentication.
I would regularly test backups and monitor server activity.
