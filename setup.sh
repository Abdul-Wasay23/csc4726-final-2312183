#!/bin/bash

if [ -z "$1" ]; then
echo "Usage: sudo ./setup.sh N"
    exit 1
fi

N="$1"
SALES_GROUP="sales${N}"
HR_GROUP="hr${N}"

getent group "$SALES_GROUP" >/dev/null || groupadd "$SALES_GROUP"
getent group "$HR_GROUP" >/dev/null || groupadd "$HR_GROUP"
create_user() {
    USERNAME="$1"
    GROUPNAME="$2"

    if id "$USERNAME" >/dev/null 2>&1; then
        usermod -g "$GROUPNAME" "$USERNAME"
    else
        useradd -m -g "$GROUPNAME" "$USERNAME"
    fi
   }

create_user "ali${N}" "$SALES_GROUP"
create_user "sara${N}" "$SALES_GROUP"
create_user "omar${N}" "$HR_GROUP"
create_user "zara${N}" "$HR_GROUP"

mkdir -p "/srv/$SALES_GROUP"
mkdir -p "/srv/$HR_GROUP"
chown root:"$SALES_GROUP" "/srv/$SALES_GROUP"
chmod 2770 "/srv/$SALES_GROUP"
chown root:"$HR_GROUP" "/srv/$HR_GROUP"
chmod 2770 "/srv/$HR_GROUP"
mkdir -p /srv/backups
chown root:root /srv/backups
chmod 700 /srv/backups

echo "Setup successfully completed for N=$N"

