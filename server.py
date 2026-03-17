#!/usr/bin/env python3
import http.server
import socketserver
import os

# Change to the blog directory
os.chdir('/home/arizmuajianisan/.picoclaw/workspace/tech-blog')

# Set up the server
PORT = 8080
Handler = http.server.SimpleHTTPRequestHandler

# Suppress logging
class QuietHandler(Handler):
    def log_message(self, format, *args):
        pass

with socketserver.TCPServer(("", PORT), QuietHandler) as httpd:
    print(f"Server running at http://localhost:{PORT}")
    httpd.serve_forever()
