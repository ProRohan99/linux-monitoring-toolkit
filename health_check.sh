#!/bin/bash
LOG="/var/log/health_check.log"
DATE=$(date)
echo "=== Health Check: $DATE ===" >> $LOG
uptime >> $LOG
free -h >> $LOG
df -h / >> $LOG
echo "Done" >> $LOG
