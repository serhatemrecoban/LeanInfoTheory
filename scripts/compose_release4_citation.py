"""Apply the verified v0.4.0 citation to the immutable main Pages archive, not its API hosts."""
from __future__ import annotations

import argparse
import hashlib
import io
import json
from pathlib import Path
import subprocess
import tarfile

SOURCE = "332af552890b7795bfcd7b88a6998f238c8330ab"
CITATION_SOURCE = "1f52d2067d9b63282ab5f389faf75f2d6b5c6da9"
DOI = "10.5281/zenodo.24926961"
BASE = "194b2ca814140a8c9a998abaae388edd5a27ec06db33c3a7d8571149b74e429f"
ROOT = Path(__file__).resolve().parents[1]
CITATION_PAGES = ("index.html", "license.html")
BLUEPRINT_SOURCE = "5a46d3d8ea4885c53370a1f7b311657a6f2f3505"
HOMEPAGE_SOURCE = "c7f9ce4f1c3df119ef407387dc76f3550e624442"
PAGES = (*CITATION_PAGES, "blueprint/index.html", "blueprint/dep_graph_document.html",
         "concept-note.html", "development.html", "docs/api-index.html", "docs/index.html",
         "module-guide.html", "prior-art.html", "roadmap.html", "theorems.html")


def digest(raw):
    return hashlib.sha256(raw).hexdigest()


def sha(path):
    with path.open("rb") as file:
        return hashlib.file_digest(file, "sha256").hexdigest()


def require(ok, message):
    if not ok:
        raise ValueError(message)


def render(commit, path):
    raw = subprocess.check_output(["git", "show", commit + ":home_page/" + path], cwd=ROOT)
    prefix = b"github.com/serhatemrecoban/LeanInfoTheory/blob/"
    for ref in (b"master", b"v0.4.0"):
        raw = raw.replace(prefix + ref + b"/", prefix + SOURCE.encode() + b"/")
    return raw


def compose(base, output):
    require(sha(base) == BASE and not output.exists(), "unexpected input archive or non-fresh output")
    subprocess.run(["git", "merge-base", "--is-ancestor", CITATION_SOURCE, "HEAD"], cwd=ROOT, check=True)
    subprocess.run(["git", "merge-base", "--is-ancestor", BLUEPRINT_SOURCE, "HEAD"], cwd=ROOT, check=True)
    subprocess.run(["git", "merge-base", "--is-ancestor", HOMEPAGE_SOURCE, "HEAD"], cwd=ROOT, check=True)
    blueprint_pages = {p: render(BLUEPRINT_SOURCE, p) for p in PAGES}
    pages = {**blueprint_pages, "index.html": render(HOMEPAGE_SOURCE, "index.html")}
    for p, data in pages.items():
        require(render("HEAD", p) == data, "presentation source changed: " + p)
        if p in CITATION_PAGES:
            require(b'https://doi.org/' + DOI.encode() in data and
                    data.count(b'<meta name="citation_doi" content="' + DOI.encode() + b'">') == 1,
                    "citation changed: " + p)
    changed, seen, hashes, dirs = set(), set(), {}, set()
    with tarfile.open(base, "r:") as src, tarfile.open(output, "x:", format=tarfile.GNU_FORMAT) as dst:
        for item in src:
            name = item.name.removeprefix("./")
            require(name not in seen and name != "NOT_FOR_PUBLICATION.txt", "duplicate member or rehearsal input")
            seen.add(name)
            if item.isdir():
                dirs.add(name)
                dst.addfile(item)
                continue
            require(item.isfile(), "expected regular file")
            raw = src.extractfile(item).read()
            if name in PAGES:
                require(raw == render(SOURCE, name), "archived page differs from release: " + name)
                raw = pages[name]
                changed.add(name)
            elif name == "website-stage.json":
                provenance = json.loads(raw)
                require(provenance["source"] == SOURCE and provenance["publishable"] is True
                        and provenance["purpose"] == "release", "wrong main-site provenance")
                provenance["citation"] = {"source": CITATION_SOURCE, "doi": DOI, "base_tar_sha256": BASE,
                                          "pages": {p: digest(render(CITATION_SOURCE, p)) for p in CITATION_PAGES}}
                provenance["blueprint"] = {"source": BLUEPRINT_SOURCE,
                                          "pages": {p: digest(data) for p, data in blueprint_pages.items()}}
                provenance["homepage"] = {"source": HOMEPAGE_SOURCE, "pages": {"index.html": digest(pages["index.html"])}}
                raw = (json.dumps(provenance, sort_keys=True, indent=2) + "\n").encode()
                changed.add(name)
            item.size = len(raw)
            hashes[name] = digest(raw)
            dst.addfile(item, io.BytesIO(raw))
    require(changed == {*PAGES, "website-stage.json"} and len(hashes) == 5566, "incorrect overlay scope")
    with tarfile.open(output, "r:") as check:
        found, folders = {}, set()
        for item in check:
            name = item.name.removeprefix("./")
            if item.isdir():
                require(name not in folders, "duplicate output directory")
                folders.add(name)
            else:
                require(item.isfile() and name not in found, "unexpected output member")
                found[name] = hashlib.file_digest(check.extractfile(item), "sha256").hexdigest()
        require(found == hashes and folders == dirs, "restored Pages content differs")
    return {"source": SOURCE, "citation_source": CITATION_SOURCE, "files": len(hashes), "output_sha256": sha(output),
            "changed": {name: hashes[name] for name in sorted(changed)}, "doi": DOI}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("base", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    print(json.dumps(compose(args.base, args.output), indent=2))
