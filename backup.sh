#!/bin/bash

BACKUP_DIR="/home/rohan/backups"
SOURCE="/home/rohan"
DATE=$(date '+%Y-%m-%d_%H-%M')
LOG="/var/log/backup.log"

mkdir -p $BACKUP_DIR

FILENAME="backup_$DATE.tar.gz"
tar -czf $BACKUP_DIR/$FILENAME $SOURCE 2>/dev/null

if [ $? -eq 0 ]; then
    echo "$DATE - Backup successful: $FILENAME" >> $LOG
else
    echo "$DATE - Backup FAILED" >> $LOG
fi

find $BACKUP_DIR -name "*.tar.gz" -mtime +7 -delete
echo "$DATE - Old backups cleaned " >> $LOG
