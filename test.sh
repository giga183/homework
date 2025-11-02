#!/bin/bash

PROCESS_NAME="test"
LOG_FILE="/var/log/monitoring.log"
API="https://test/com/monitoring/test/api"
PID_FILE="/var/run/test.pid"

PID=$(pidof "test")

if [[ -n "$PID ]]
then
	if [[ -f "$PID_FILE" ]]
	then
		PAST_PID=$(cat "$PID_FILE")
		if [[ "$PAST_PID" != "$PID" ]]
		then
			echo "$(date +"%F %T") - Process $PROCESS_NAME Restarted" >> "$LOG_FILE"
		fi
	fi
	
	echo "$PID" > "$PID_FILE"

	curl -s --connect-timeout 15 "$API" > /dev/null
	
	if [[ $? != 0 ]]
	then
		echo "Request timed out, Cant access: $API" >> "$LOG_FILE"
	fi
else
	exit 0
fi
