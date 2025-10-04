#!/bin/bash
mkdir ${BACKUP_DIR}
chmod 777 ${BACKUP_DIR}
echo "[INFO] $(date) Cron schedule: ${CRON_SCHEDULE}"
printenv > /etc/environment
echo "$CRON_SCHEDULE . /etc/environment; /backup.sh >> /proc/1/fd/1 2>&1" > /etc/cron.d/mongo-backup
chmod 0644 /etc/cron.d/mongo-backup
crontab /etc/cron.d/mongo-backup
cron -f