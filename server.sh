#!/bin/bash

echo "================================"
echo "     HASH GENERATOR SERVER"
echo "================================"
echo "Starting backend server..."

python3 - <<'PY'
from http.server import HTTPServer, SimpleHTTPRequestHandler
import json
import subprocess

class HashServer(SimpleHTTPRequestHandler):

    def do_POST(self):
        if self.path != "/generate":
            self.send_error(404)
            return

        try:
            length = int(self.headers.get("Content-Length", 0))
            data = json.loads(self.rfile.read(length))

            text = data.get("text", "")
            algorithm = data.get("algorithm", "")

            commands = {
                "md5": "md5sum",
                "sha1": "sha1sum",
                "sha256": "sha256sum",
                "sha512": "sha512sum"
            }

            if algorithm not in commands:
                raise ValueError("Invalid algorithm")

            result = subprocess.run(
                [commands[algorithm]],
                input=text.encode(),
                capture_output=True,
                check=True
            )

            hash_value = result.stdout.decode().split()[0]

            response = json.dumps({"hash": hash_value}).encode()

            self.send_response(200)
            self.send_header("Content-Type", "application/json")
            self.send_header("Content-Length", str(len(response)))
            self.send_header("Access-Control-Allow-Origin", "*")
            self.end_headers()
            self.wfile.write(response)

        except Exception:
            response = json.dumps(
                {"error": "Hash generation failed"}
            ).encode()

            self.send_response(400)
            self.send_header("Content-Type", "application/json")
            self.send_header("Content-Length", str(len(response)))
            self.end_headers()
            self.wfile.write(response)

server = HTTPServer(("127.0.0.1", 8000), HashServer)

print("Server running at http://127.0.0.1:8000")
print("Press Ctrl+C to stop the server")

server.serve_forever()
PY
