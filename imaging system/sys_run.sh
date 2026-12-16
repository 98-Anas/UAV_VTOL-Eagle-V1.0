#!/bin/bash
# Starts GPS logging and the video recorder. Stops the GPS logger on exit.
cd "$(dirname "$0")" || exit 1

clear
echo "Running vtol mission 2 system"
sleep 2

echo "Starting GPS..."
./start_gps.sh &
GPS_PID=$!
trap 'kill "$GPS_PID" 2>/dev/null; pkill -P "$GPS_PID" 2>/dev/null' EXIT

sleep 2
echo "system initialization..."
sleep 2

# Use the uv environment from "uv sync" when it exists
PYTHON=python3
[ -x .venv/bin/python ] && PYTHON=.venv/bin/python
"$PYTHON" vid_gps.py/main.py
