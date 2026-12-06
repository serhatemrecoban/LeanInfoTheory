"""Loopback-only view of permanent Pages paths; never change packaged bytes."""
from __future__ import annotations

from functools import partial
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
import mimetypes
from pathlib import Path, PurePosixPath
import re
import shutil
from urllib.parse import unquote, urlsplit

import stage_website as stage


class PreviewHandler(BaseHTTPRequestHandler):
    def __init__(self, *args, package: Path, hosts: tuple, **kwargs):
        self.package = package
        self.hosts = hosts
        super().__init__(*args, **kwargs)

    def do_GET(self):
        self.respond(True)

    def do_HEAD(self):
        self.respond(False)

    def respond(self, body: bool):
        url = urlsplit(self.path)
        name = unquote(url.path)
        parts = PurePosixPath(name).parts
        if (url.netloc or url.scheme or len(parts) < 2 or parts[0] != "/" or parts[1] not in self.hosts
                or ".." in parts or any(c in name for c in ("\\", ":", "\x00"))):
            self.send_error(404)
            return
        file = stage.require_unredirected_components(self.package.joinpath(*parts[1:]), label="preview file")
        if file.is_dir():
            if not url.path.endswith("/"):
                self.send_response(301)
                self.send_header("Location", url.path + "/" + ("?" + url.query if url.query else ""))
                self.end_headers()
                return
            file = stage.require_unredirected_components(file / "index.html", label="preview index")
        if not file.is_file():
            self.send_error(404)
            return
        rendered = None
        is_html = file.suffix.lower() == ".html"
        if is_html and parts[1] != self.hosts[-1]:
            # Localize only this project's Pages mounts. GitHub source, arXiv,
            # DOIs and other sites retain their actual destination.
            hosts = b"|".join(re.escape(h.encode()) for h in self.hosts)
            rendered = re.sub(rb"https://serhatemrecoban\.github\.io/(?=(?:" + hosts + rb")/)",
                              b"/", file.read_bytes())
        self.send_response(200)
        self.send_header("Content-Type", "text/html; charset=utf-8" if is_html
                         else mimetypes.guess_type(file.name)[0] or "application/octet-stream")
        self.send_header("Content-Length", str(len(rendered) if rendered is not None else file.stat().st_size))
        self.end_headers()
        if body and rendered is not None:
            self.wfile.write(rendered)
        elif body:
            with file.open("rb") as stream:
                shutil.copyfileobj(stream, self.wfile)


def server(package, hosts, port):
    return ThreadingHTTPServer(("127.0.0.1", port), partial(PreviewHandler, package=package, hosts=hosts))


def serve(package, hosts, port):
    with server(package, hosts, port) as http:
        print(f"Local only: http://127.0.0.1:{http.server_port}/{hosts[0]}/", flush=True)
        http.serve_forever()
