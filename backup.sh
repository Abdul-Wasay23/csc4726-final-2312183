#!/bin/bash

if [ -z "$1" ]; then
    echo "Usage: sudo ./backup.sh team"
    exit 1
fi

TEAM="$1"
TEAM_DIR="/srv/$TEAM"

if [ ! -d "$TEAM_DIR" ]; then
    echo "$TEAM_DIR does not exist"
    exit 1
fi

mkdir -p /srv/backups

DATE=$(date +%F)
BACKUP_FILE="/srv/backups/${TEAM}_${DATE}.tar.gz"

tar -czf "$BACKUP_FILE" -C / "srv/$TEAM"

echo "Backup saved in this $BACKUP_FILE"
