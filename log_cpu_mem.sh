#!/bin/bash

#로그 저장 디렉토리
LOG_DIR="/Users/dev_joon/work/crontab/sysmon_logs"
mkdir -p "$LOG_DIR"

#현재 시간(YYYY-MM-DD_hh-mm-ss)
NOW=$(date +"%Y-%m-%d_%H-%M-%S")

#CPU/메모리 SNAPSHOT
echo "==== CPU/Memory Snapshot ($NOW) ====" >> "$LOG_DIR/cpu_$NOW.log"
ps -A -o %cpu,%mem,comm | sort -nr | head -10 >> "$LOG_DIR/cpu_$NOW.log"
echo "" >> "$LOG_DIR/cpu_$NOW.log"
