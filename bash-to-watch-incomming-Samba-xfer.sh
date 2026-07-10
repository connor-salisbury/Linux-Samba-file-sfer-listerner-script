#!/bin/bash
# ================= Configuration =================
BASE_DIR="$HOME"
WATCH_DIRS=("Documents" "Pictures" "Desktop")
INACTIVITY_DELAY=15
# =================================================
WATCH_PATHS=()
for dir in "${WATCH_DIRS[@]}"; do
WATCH_PATHS+=("$BASE_DIR/$dir")
done
echo "================================================="
echo "Initializing file monitor for: ${WATCH_PATHS[*]}"
echo "Will report inactivity after $INACTIVITY_DELAY seconds."
echo "Press [CTRL+C] to stop."
echo "================================================="
# Track the last time a file was received
LAST_ACTIVITY=$(date +%s)
# Start a background timer process to monitor inactivity
(
while true; do
sleep 5
CURRENT_TIME=$(date +%s)
ELAPSED=$((CURRENT_TIME - LAST_ACTIVITY))
if [ $ELAPSED -ge $INACTIVITY_DELAY ]; then
echo "[$(date '+%Y-%m-%d %H:%M:%S')] - No new transfers

(idle)"

# Reset timer so it only alerts periodically, not every

5 seconds

LAST_ACTIVITY=$CURRENT_TIME
fi
done
) &
TIMER_PID=$!
# Ensure the background timer dies when you close the script
trap "kill $TIMER_PID 2>/dev/null; exit" EXIT INT TERM
# Main event loop - this will now run indefinitely
inotifywait -m -r --format '%w%f' -e close_write
"${WATCH_PATHS[@]}" 2>/dev/null | while read -r filepath; do
# Update the activity timestamp for the background timer
LAST_ACTIVITY=$(date +%s)
# Print the transferred file
echo "[$(date '+%Y-%m-%d %H:%M:%S')] - Transfer Complete:
$filepath"
