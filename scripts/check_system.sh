#!/bin/bash

# 执行hostname命令,返回主机名(如web01, db01),赋值给变量HOSTNAME
HOSTNAME=$(hostname) 
# 接受告警的邮箱,标识哪台机器出了问题
ALERT_EMAIL="2498808462@qq.com"

# 磁盘检查，当磁盘使用率 > 90% 时，触发告警
DISK_USAGE=$(df / | awk 'NR==2{print $5}' | tr -d '%')
if [ $DISK_USAGE -gt 90 ]; then
  echo "ALERT on $HOSTNAME: Disk usage is ${DISK_USAGE}%" | mail -s "DISK CRITICAL" $ALERT_EMAIL
fi

# 内存检查，当内存空闲率 < 10% 时，触发告警。
MEM_FREE=$(free | awk 'NR==2{printf "%.0f", $7/$2 * 100}')
if [ $MEM_FREE -lt 10 ]; then
  echo "ALERT on $HOSTNAME: Memory free is ${MEM_FREE}%" | mail -s "MEMORY CRITICAL" $ALERT_EMAIL
fi
