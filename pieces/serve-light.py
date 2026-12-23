#!/usr/bin/env python3
"""serve-light.py PORT [ARG...]: tableaud serve ARG... on 127.0.0.1:PORT, in tableaud's own light scheme.

Tudeo asks every page for its dark scheme, and tableaud honours the request. The commercial series draws dark on light,
so this proxy passes each page on unchanged but for the rules that offer the dark scheme. The browser then shows the
light scheme, as a reader on a light desktop sees it.
"""
import http.client, http.server, signal, socket, subprocess, sys, time

port, args = int(sys.argv[1]), sys.argv[2:]
with socket.socket() as s:
    s.bind(("127.0.0.1", 0))
    inner = s.getsockname()[1]
child = subprocess.Popen(["tableaud", "serve", "--addr", f"127.0.0.1:{inner}", *args])
signal.signal(signal.SIGTERM, lambda *_: sys.exit(0))

LIGHT = [(b"(prefers-color-scheme: dark)", b"not all"), (b"color-scheme: light dark", b"color-scheme: only light"),
         (b'content="light dark"', b'content="only light"')]


class Proxy(http.server.BaseHTTPRequestHandler):
    def do_GET(self):
        up = http.client.HTTPConnection("127.0.0.1", inner)
        up.request("GET", self.path, headers={"Host": f"127.0.0.1:{inner}"})
        r = up.getresponse()
        body = r.read()
        for dark, light in LIGHT:
            body = body.replace(dark, light)
        self.send_response(r.status)
        for k, v in r.getheaders():
            if k.lower() not in ("content-length", "transfer-encoding", "connection", "etag"):
                self.send_header(k, v)
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)

    def log_message(self, *_):
        pass


try:
    for _ in range(100):
        try:
            socket.create_connection(("127.0.0.1", inner), 1).close()
            break
        except OSError:
            if child.poll() is not None:
                sys.exit("serve-light.py: tableaud stopped before it served")
            time.sleep(0.05)
    http.server.ThreadingHTTPServer(("127.0.0.1", port), Proxy).serve_forever()
finally:
    child.terminate()
