#!/bin/bash
[ -d fronius ] && echo "Warning: fronius/ already exists, files will be overwritten."
mkdir -p fronius
curl -fsSL https://raw.githubusercontent.com/eoinclayton/fronius-solar-viewer/main/index.html -o fronius/index.html
curl -fsSL https://raw.githubusercontent.com/eoinclayton/fronius-solar-viewer/main/server.py -o fronius/server.py
curl -fsSL https://raw.githubusercontent.com/eoinclayton/fronius-solar-viewer/main/start.sh -o fronius/start.sh
chmod +x fronius/start.sh
echo "Installed. Run: cd fronius && ./start.sh"
