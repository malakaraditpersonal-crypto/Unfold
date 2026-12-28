from http.server import ThreadingHTTPServer, SimpleHTTPRequestHandler
from pathlib import Path
import os, webbrowser
os.chdir(Path(__file__).resolve().parent)
server=ThreadingHTTPServer(('127.0.0.1', 8765), SimpleHTTPRequestHandler)
print('Unfold is running at http://localhost:8765/  (Ctrl+C to stop)')
webbrowser.open('http://localhost:8765/')
try:
    server.serve_forever()
except KeyboardInterrupt:
    pass
finally:
    server.server_close()
