#/bin/bash
HOST="8.8.8.8"
LOG_DIR="/Users/dev_joon/work/crontab/network_logs"
mkdir -p "$LOG_DIR"

NOW=$(date +"%Y-%m-%d_%H-%M-%S")

if ping -c 2 $HOST > /dev/null
then
  echo "$NOW: Network OK to $HOST" >> "$LOG_DIR/ping$NOW.log"
else
  echo "$NOW: Network DOWN to $HOST" >> "$LOG_DIR/ping#NOW.log"
fi
