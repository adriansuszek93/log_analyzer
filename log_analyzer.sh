#!/bin/bash
#Above shebang line

LOG_FILE="app.log"
SUCCESS_ALERT=$(grep -c 'SUCCESS' $LOG_FILE)
WARNING_ALERT=$(grep -c 'WARNING' $LOG_FILE)
CRITICAL_ALERT=$(grep -c 'CRITICAL' $LOG_FILE)



echo -e "\n====================="
echo "Analysing $LOG_FILE file"
echo "====================="

echo "Success alerts count: $SUCCESS_ALERT"
echo "Warning alerts count: $WARNING_ALERT"
echo "Critical alerts count: $CRITICAL_ALERT"


