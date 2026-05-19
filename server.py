#!/usr/bin/env python3
import sys
from http.server import HTTPServer, SimpleHTTPRequestHandler
from urllib.request import urlopen

IP = sys.argv[1] if len(sys.argv) > 1 else '192.168.0.113'
INVERTER = f'http://{IP}/solar_api/v1/GetPowerFlowRealtimeData.fcgi'

class Handler(SimpleHTTPRequestHandler):
    def do_GET(self):
        if self.path.startswith('/api'):
            data = urlopen(INVERTER).read()
            self.send_response(200)
            self.send_header('Content-Type', 'application/json')
            self.send_header('Access-Control-Allow-Origin', '*')
            self.end_headers()
            self.wfile.write(data)
        else:
            super().do_GET()

HTTPServer(('', 8080), Handler).serve_forever()
