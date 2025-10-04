#!/bin/bash
export $(xargs < /proc/1/environ | tr '\000' '\n' | grep -E '^(MONGO_|BACKUP_|RETENTION_)' | xargs)
DATE=$(date +%Y-%m-%d_%H-%M-%S)
BACKUP_NAME="mongo_backup_$DATE.gz"

echo "[INFO]  $(date) MongoDB backup starting: $DATE"

mongodump --host ${MONGO_HOST} --port ${MONGO_PORT} -u ${MONGO_USER} -p ${MONGO_PASS} --authenticationDatabase admin --archive=${BACKUP_DIR}/${BACKUP_NAME} --gzip

if [ $? -eq 0 ]; then
    echo "[INFO]  $(date) Backup successfully created: $BACKUP_NAME"
else
    echo "[ERROR]  $(date) Backup failed!"
    exit 1
fi

find ${BACKUP_DIR} -type f -name "mongo_backup_*.gz" -mtime +${RETENTION_DAYS} -exec rm {} \;

echo "[INFO]  $(date) Old backups cleaned."