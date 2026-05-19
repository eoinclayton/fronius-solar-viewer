#!/bin/bash
read -rp "Inverter IP [192.168.0.113]: " IP
IP="${IP:-192.168.0.113}"
trap 'kill $(jobs -p)' EXIT
python3 "$(dirname "$0")/server.py" "$IP" &
echo "Open http://localhost:8080"
wait
