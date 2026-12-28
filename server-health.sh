#!/usr/bin/env bash
set -euo pipefail
CPU_MAX=80; MEM_MAX=85; DISK_MAX=85
host=$(hostname)
cpu=$(top -bn1 | awk '/Cpu\(s\)/ {print int(100 - $8)}')
mem=$(free | awk '/Mem:/ {printf "%d", $3/$2*100}')
disk=$(df -P / | awk 'NR==2 {gsub("%",""); print $5}')
alert() { echo "[$host] ALERT: $*"; }   # replace with Slack webhook curl in real life
(( cpu  > CPU_MAX  )) && alert "CPU ${cpu}%"
(( mem  > MEM_MAX  )) && alert "Memory ${mem}%"
(( disk > DISK_MAX )) && alert "Disk / ${disk}%"
for svc in nginx docker; do
systemctl is-active --quiet "$svc" || alert "service $svc is down"
done
echo "[$host] cpu=${cpu}% mem=${mem}% disk=${disk}%"
