"""Compose reviewed main-site pages and assets onto the qualified release tree."""
from __future__ import annotations

import argparse
import hashlib
import json
from pathlib import Path
import re
import subprocess
from urllib.request import urlopen

import release3_state as release
from release_state import strict_json
from stage_website import ROOT_MARKER, require_unredirected_components, tree_digest


CITATION_PAGES = ("index.html", "license.html")
PAGES = (*CITATION_PAGES, "docs/research-projects.html", "blueprint/index.html", "roadmap.html")
FIGURE = "docs/figures/reuse-layers.svg"
ASSETS = ("styles.css", FIGURE)
MAINTAINED_FILES = (*PAGES, *ASSETS)
PINS = "docs/compatibility/v0.3.0-promotion.json"
MAINTENANCE_SCHEMA = "lean-info-theory.release3-citation-maintenance.v1"


def read_published(name: str) -> bytes:
    url = release.MAIN_URL + name
    with urlopen(url, timeout=30) as response:
        if response.status != 200 or response.url != url:
            raise ValueError("expected a directly served file at " + url)
        return response.read()


def compose(site: Path, decision: dict, source: str, archive: dict, pins: dict,
            pages: dict[str, bytes], homepage_base: str = "") -> dict:
    """Validate every input before writing to the freshly extracted, disposable site."""
    if not re.fullmatch(r"[0-9a-f]{40}", source) or set(pages) != set(MAINTAINED_FILES):
        raise ValueError("expected an exact maintenance revision and the reviewed set of pages and assets")
    site = require_unredirected_components(site, label="qualified main site")
    base_tree = decision["site_tree_sha256"]
    if tree_digest(site)[0] != base_tree:
        raise ValueError("main site differs from the qualified archive before composition")
    path = site / ROOT_MARKER
    marker = strict_json(path.read_bytes())
    if (marker["schema"] != "lean-info-theory.release3-pages.v1" or marker["purpose"] != "candidate"
            or marker["current_api_url"] != release.API_URL or marker["rehearsal_overlays"]
            or marker["source_identity"] != marker["site_source_identity"]
            or marker["source_identity"] != archive["source_commit"] or marker["source_tree"] != archive["git_tree"]
            or pins["release_commit"] != archive["source_commit"] or pins["annotated_tag"] != archive["tag_object"]):
        raise ValueError("qualified main site, promotion pins, and verified archive identify different releases")
    doi = archive["version_doi"]
    for name in MAINTAINED_FILES:
        if not isinstance(pages[name], bytes) or not pages[name]:
            raise ValueError(f"expected nonempty tracked file content for {name}")
    for name in CITATION_PAGES:
        if ("https://doi.org/" + doi).encode() not in pages[name]:
            raise ValueError(f"expected the verified version DOI in {name}")
    if homepage_base:
        live = strict_json(read_published(ROOT_MARKER))
        if (live.get("schema") != MAINTENANCE_SCHEMA or live.get("purpose") != "published-maintenance"
                or live.get("qualified_site_tree_sha256") != base_tree
                or live.get("current_api_url") != release.API_URL
                or live.get("source_identity") != archive["source_commit"]
                or live.get("source_tree") != archive["git_tree"]
                or live.get("history") != marker["history"] or live.get("version_doi") != doi
                or live.get("maintained_pages") != list(PAGES) or live.get("maintained_assets") != list(ASSETS)
                or live.get("non_homepage_source_identity", live.get("site_source_identity")) != homepage_base):
            raise ValueError("published site differs from the expected homepage base or qualified release")
        for name in MAINTAINED_FILES:
            if name != "index.html" and read_published(name) != pages[name]:
                raise ValueError("preserved file differs from the live site: " + name)
        marker["non_homepage_source_identity"] = homepage_base
    for name in (*MAINTAINED_FILES, ROOT_MARKER):
        target = site / name
        if name == FIGURE and not target.exists():
            if target.parent.exists() and not target.parent.is_dir():
                raise ValueError(f"expected a directory for {target.parent.name}")
            continue
        if not target.is_file() or target.stat().st_nlink != 1:
            raise ValueError(f"expected an independent regular file at {name}")
    marker.update({
        "schema": MAINTENANCE_SCHEMA,
        "purpose": "published-maintenance",
        "site_source_identity": source,
        "qualified_site_tree_sha256": base_tree,
        "maintained_pages": list(PAGES),
        "maintained_assets": list(ASSETS),
        "version_doi": doi,
    })
    marker_bytes = (json.dumps(marker, sort_keys=True, indent=2) + "\n").encode()
    (site / FIGURE).parent.mkdir(exist_ok=True)
    for name in MAINTAINED_FILES:
        (site / name).write_bytes(pages[name])
    path.write_bytes(marker_bytes)
    return {
        "site_tree_sha256": tree_digest(site)[0],
        "qualified_site_tree_sha256": base_tree,
        "release_commit": archive["source_commit"],
        "maintenance_commit": source,
        "version_doi": doi,
        "maintained_sha256": {name: hashlib.sha256((site / name).read_bytes()).hexdigest()
                              for name in (*MAINTAINED_FILES, ROOT_MARKER)},
    }


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--site", required=True, type=Path)
    parser.add_argument("--decision", required=True, type=Path)
    parser.add_argument("--commit", required=True)
    parser.add_argument("--homepage-base", default="",
                        help="Preserve published non-homepage files from this Git commit")
    args = parser.parse_args()

    def git(*arguments: str) -> bytes:
        return subprocess.check_output(["git", *arguments])

    if git("rev-parse", "HEAD").decode().strip() != args.commit:
        raise ValueError("maintenance source differs from the dispatch commit")
    if args.homepage_base:
        if (not re.fullmatch(r"[0-9a-f]{40}", args.homepage_base)
                or git("cat-file", "-t", args.homepage_base).strip() != b"commit"):
            raise ValueError("expected a full homepage base commit ID")
        git("merge-base", "--is-ancestor", args.homepage_base, args.commit)

    def tracked(path: str, revision: str = args.commit) -> bytes:
        listing = git("ls-tree", revision, "--", path)
        if not listing.startswith(b"100644 blob ") or not listing.endswith(("\t" + path + "\n").encode()):
            raise ValueError("expected a tracked regular file: " + path)
        blob = git("show", revision + ":" + path)
        if revision == args.commit and Path(path).read_bytes() != blob:
            raise ValueError("checkout differs from reviewed source: " + path)
        return blob

    state = release.validate_state(strict_json(tracked(release.STATE_PATH)))
    if state["phase"] != "published-maintenance":
        raise ValueError("verified published-maintenance archive metadata is required")
    pins = strict_json(tracked(PINS))
    base = args.homepage_base or args.commit
    pages = {name: tracked("home_page/" + name, args.commit if name == "index.html" else base)
             for name in MAINTAINED_FILES}
    print(json.dumps(compose(args.site, strict_json(args.decision.read_bytes()), args.commit,
                             state["archive"], pins, pages, args.homepage_base), sort_keys=True))


if __name__ == "__main__":
    main()
