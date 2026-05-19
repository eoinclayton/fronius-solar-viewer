# Fronius Solar Dashboard

![Python 3](https://img.shields.io/badge/python-3-blue.svg)
![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)

A minimal browser dashboard that displays real-time solar output and load from a Fronius inverter as a live line graph.

![Dashboard screenshot](screenshot.png)

## Features

- Live line graph updating every 3 seconds
- Tracks solar output (W) and house load (W) simultaneously
- Zero dependencies beyond Python 3 stdlib
- CORS proxy server — no browser extension or config required
- Works on macOS, Linux, and Windows (WSL)

## Compatibility

Tested with the **Fronius Primo 6.0-1** via the Fronius Solar API v1. Should work with any Fronius inverter that exposes the `/solar_api/v1/GetPowerFlowRealtimeData.fcgi` endpoint.

## Installation

```bash
curl -fsSL https://raw.githubusercontent.com/eoinclayton/fronius-solar-viewer/main/install.sh | bash
```

## Usage

```bash
cd fronius && ./start.sh
```

Then open [http://localhost:8080](http://localhost:8080) in your browser.

## How it works

- `server.py` — Python HTTP server (port 8080) that serves the dashboard and proxies requests to the Fronius inverter API, working around browser CORS restrictions
- `index.html` — Full-screen Chart.js line graph that polls the proxy every 3 seconds
- `start.sh` — Prompts for the inverter IP (default: `192.168.0.113`) and starts the server

## Requirements

- Python 3
- The inverter must be reachable on your local network

## License

MIT
