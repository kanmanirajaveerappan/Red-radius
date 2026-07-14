#!/usr/bin/env python3
"""
Red Radius - Simple HTTP Server
Runs on all network interfaces on port 8000
"""

import http.server
import socketserver
import os
import sys
from pathlib import Path

PORT = 8000
DIRECTORY = os.path.dirname(os.path.abspath(__file__))

class MyHTTPRequestHandler(http.server.SimpleHTTPRequestHandler):
    def __init__(self, *args, **kwargs):
        super().__init__(*args, directory=DIRECTORY, **kwargs)
    
    def do_GET(self):
        # Handle root path
        if self.path == '/':
            self.path = '/index.html'
        
        # Default to index.html if path is directory
        if self.path.endswith('/'):
            self.path += 'index.html'
        
        return super().do_GET()
    
    def end_headers(self):
        # Add headers to prevent caching issues
        self.send_header('Cache-Control', 'no-store, no-cache, must-revalidate, max-age=0')
        self.send_header('Pragma', 'no-cache')
        self.send_header('Expires', '0')
        return super().end_headers()

if __name__ == '__main__':
    os.chdir(DIRECTORY)
    
    # Get IP addresses
    import socket
    hostname = socket.gethostname()
    ip_address = socket.gethostbyname(hostname)
    
    print("\n" + "="*50)
    print("  RED RADIUS - BLOOD CONNECT SERVER")
    print("="*50)
    print(f"\nServer running on port {PORT}")
    print(f"\nAccess locally:")
    print(f"  http://localhost:{PORT}")
    print(f"  http://127.0.0.1:{PORT}")
    print(f"\nShare with others on your network:")
    print(f"  http://{ip_address}:{PORT}")
    print(f"  http://{ip_address}:{PORT}/share.html")
    print(f"\nPress Ctrl+C to stop server\n")
    
    try:
        with socketserver.TCPServer(("", PORT), MyHTTPRequestHandler) as httpd:
            print(f"Server ready. Waiting for connections...")
            httpd.serve_forever()
    except KeyboardInterrupt:
        print("\nServer stopped")
        sys.exit(0)
    except Exception as e:
        print(f"Error: {e}")
        sys.exit(1)
