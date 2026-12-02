import json
import os
from http.server import BaseHTTPRequestHandler, HTTPServer

VERSION = os.environ.get("APP_VERSION", "dev")
MESSAGE = "Hello from GitOps CI/CD - this is a broken build"


def payload():
    return {"message": MESSAGE, "version": VERSION}


class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path == "/healthz":
            code, body, ctype = 200, b"ok", "text/plain"
        elif self.path == "/":
            code, body, ctype = 200, json.dumps(payload()).encode(), "application/json"
        else:
            code, body, ctype = 404, b"not found", "text/plain"
        self.send_response(code)
        self.send_header("Content-Type", ctype)
        self.end_headers()
        self.wfile.write(body)


if __name__ == "__main__":
    HTTPServer(("", 8080), Handler).serve_forever()
