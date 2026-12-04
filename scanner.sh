#!/bin/bash

if [ "$#" -ne 3 ]; then
    echo "Usage: ./scanner.sh <host> <start_port> <end_port>"
    exit 1
fi

HOST="$1"
START="$2"
END="$3"

echo "Scanning $HOST (ports $START-$END)..."
echo "-----------------------------------"

for PORT in $(seq "$START" "$END"); do
    (timeout 1 bash -c "echo > /dev/tcp/$HOST/$PORT" 2>/dev/null && echo "[+] Port $PORT: OPEN") &
done

wait
echo "-----------------------------------"
echo "Scan complete."

