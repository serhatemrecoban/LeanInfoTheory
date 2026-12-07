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
PAGES = ("index.html", "license.html")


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
    return raw.replace(b"github.com/serhatemrecoban/LeanInfoTheory/blob/v0.4.0/",
                       b"github.com/serhatemrecoban/LeanInfoTheory/blob/" + SOURCE.encode() + b"/")


def compose(base, output):
    require(sha(base) == BASE and not output.exists(), "unexpected input archive or non-fresh output")
    subprocess.run(["git", "merge-base", "--is-ancestor", CITATION_SOURCE, "HEAD"], cwd=ROOT, check=True)
    pages = {p:render(CITATION_SOURCE, p) for p in PAGES}
    for p, data in pages.items():
        require(render("HEAD", p) == data and b'https://doi.org/' + DOI.encode() in data
                and data.count(b'<meta name="citation_doi" content="' + DOI.encode() + b'">') == 1,
                "citation source changed: " + p)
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
                                          "pages": {p:digest(data) for p,data in pages.items()}}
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
