#!/bin/bash

# 로그 저장 디렉토리
LOG_DIR="/Users/dev_joon/work/crontab/top_logs"
mkdir -p "$LOG_DIR"

# 현재 시간(년-월-일-시-분-초)
NOW=$(date +"%Y-%m-%d_%H-%M-%S")

#top의 실행 결과 저장
top -l 1 > "$LOG_DIR/top_$NOW.log"
