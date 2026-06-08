#!/bin/bash
#Above shebang line

#./generator.sh

LOG_DIR="logs"
LOG_FILES=$(find ./$LOG_DIR -name *log)

for LOG_FILE in $LOG_FILES; do
echo "$LOG_FILE"
done

STATUS_PATTERNS=("SUCCESS" "WARNING" "CRITICAL")
SUCCESS_ALERT=$(grep -c "${STATUS_PATTERNS[0]}" $LOG_FILE)
WARNING_ALERT=$(grep -c "${STATUS_PATTERNS[1]}" $LOG_FILE)
CRITICAL_ALERT=$(grep -c "${STATUS_PATTERNS[2]}" $LOG_FILE)


echo -e "\n====================="
echo "Analysing $LOG_DIR/$LOG_FILE file"
echo "====================="

echo "Success alerts count: $SUCCESS_ALERT"
echo "Warning alerts count: $WARNING_ALERT"
echo "Critical alerts count: $CRITICAL_ALERT"