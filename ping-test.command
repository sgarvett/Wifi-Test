#!/bin/bash

LOGFILE=~/Desktop/DisconnectedLog.txt
touch "$LOGFILE"

echo "Starting ping test..."
ping apple.com | while read line; do
    echo "$line"   # show ping output in Terminal
    if [[ "$line" == *"Request timeout"* ]]; then
        echo "Disconnected Time: $(date)" >> "$LOGFILE"
        echo "Logged timeout at $(date)"
    fi
done

# Prevent Terminal from closing immediately
read -p "Press Enter to close..."
