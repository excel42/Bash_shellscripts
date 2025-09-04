#!/bin/bash

#로그 저장 디렉토리
LOG_DIR="/Users/dev_joon/work/crontab/disk_logs"
mkdir -p "$LOG_DIR"

#현재 시간
NOW=$(date +"%Y-%m-%d_%H-%M-%S")

#df 실행 결과 저장
echo "==== Disk Usage ($NOW) ====" >> "$LOG_DIR/disk$NOW.log"
df -h >> "$LOG_DIR/disk$NOW.log"
echo "" >> "$LOG_DIR/disk$NOW.log"
