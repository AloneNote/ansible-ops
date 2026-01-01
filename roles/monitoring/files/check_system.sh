#!/bin/bash
HOSTNAME=$(hostname)
ALERT_EMAIL="2498808462@qq.com"

# 磁盘检查
DISK_USAGE=$(df / | awk 'NR==2{print $5}' | tr -d '%')
if [ $DISK_USAGE -gt 90 ]; then
  echo "ALERT on $HOSTNAME: Disk usage is ${DISK_USAGE}%" | mail -s "DISK CRITICAL" $ALERT_EMAIL
fi

# 内存检查
MEM_FREE=$(free | awk 'NR==2{printf "%.0f", $7/$2 * 100}')
if [ $MEM_FREE -lt 10 ]; then
  echo "ALERT on $HOSTNAME: Memory free is ${MEM_FREE}%" | mail -s "MEMORY CRITICAL" $ALERT_EMAIL
fi
