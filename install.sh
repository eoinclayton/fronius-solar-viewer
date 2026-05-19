#!/bin/bash
mkdir -p fronius
curl -fsSL https://raw.githubusercontent.com/eoinclayton/fronius/main/index.html -o fronius/index.html
curl -fsSL https://raw.githubusercontent.com/eoinclayton/fronius/main/server.py -o fronius/server.py
curl -fsSL https://raw.githubusercontent.com/eoinclayton/fronius/main/start.sh -o fronius/start.sh
chmod +x fronius/start.sh
echo "Installed. Run: cd fronius && ./start.sh"
