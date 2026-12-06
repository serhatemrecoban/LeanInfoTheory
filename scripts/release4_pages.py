"""Build, verify and inspect a local four-mount v0.4.0 rehearsal. No deployment.

After the final *clean candidate* passes the two-pass GitHub doc-gen gate:
  restore-history --output HISTORY
  build --expected-commit SHA --history HISTORY --output SITES
  check --expected-commit SHA --history HISTORY --output SITES --print-receipt-sha256
  serve --package SITES
  archive --expected-commit SHA --receipt-sha256 CHECK_RESULT --package SITES --output ARCHIVES

With existing historical inputs, use check-history/build/check --history
../r3-preparation/.lake/r3-step6-date26/sites --v03-sites
../r3-preparation/.lake/r3-hosted-ui-date26/sites instead of restore-history.
All outputs must be fresh except for check and serve. Use ignored paths or
runner temp. After an independently authorized annotated tag exists, verify
its peeled commit and tree against the independently pinned receipt, the public
tag installation and live routes separately. A separate promotion tool may
remove the two rehearsal sentinels and replace the two provenance records
listed in content_identity. Compare *every other path and byte* to the
receipt/manifests before and after composition. No tag, DOI or deployment is
asserted here; no release-page rewrite or change to the source tag is needed.
"""
from __future__ import annotations

import argparse
import json
from pathlib import Path
import re
import tempfile

import archive_release_pages as archives
import check_release_pages as links
import package_release_pages as pages
import release3_pages as previous
import release4_pages_history as history
import release4_state as release
import split_website as split
import stage_website as stage
import validate_release

ROOT = stage.ROOT
TAG = release.TAG
API = "LeanInfoTheory-API-v0.4.0"
MAIN = previous.MAIN
SITES = (*previous.SITES, API)
VERSION = TAG + "/"
MOUNT = API + "/" + VERSION
SCHEMA = "lean-info-theory.release4-pages.v1"
OFF = b"NOT_FOR_PUBLICATION. Local v0.4.0 qualification only. Do not deploy.\n"
V03_ENTRY = "4bbdc952f669c87e84296cab6ddefb4bebd0439520ad99e4494b8e2954c6f0d0"
SURFACE = (987, 90, 92, 94)


def entry_page() -> bytes:
    return (f'<!doctype html><html lang="en"><meta charset="utf-8"><title>{TAG} API</title>'
            f'<main><h1>LeanInfoTheory {TAG} API</h1><a href="/{MOUNT}">Open the API reference</a>'
            f'<p><a href="/{MAIN}/docs/">Project documentation and versions</a></p></main></html>\n').encode()


def release_html(raw: bytes, rel: str) -> bytes:
    if rel == "index.html":
        source = pages.exact_replace(raw.decode(), "LeanInfoTheory current API \u2014 unpublished",
                                     f"LeanInfoTheory {TAG} API reference")
        source = pages.exact_replace(source, "This local candidate is NOT_FOR_PUBLICATION; "
                                     "the stable release remains v0.1.0.",
                                     "Imported dependency pages are included for signatures, navigation and search.")
    elif rel == "navbar.html":
        source = pages.exact_replace(split.normalized_nav(raw).decode(), "LeanInfoTheory current \u2014 unpublished",
                                     f"LeanInfoTheory {TAG} API")
        source = pages.exact_replace(source, "Local candidate \u2014 not for publication", "API reference")
    else:
        raise ValueError("unexpected documentation asset: " + rel)
    return source.encode()


class FourMountLinks(links.ThreeHostLinks):
    @staticmethod
    def snapshots_for(commit):
        return (*links.release_snapshots(history.pins()["release_commit"]),
                links.Snapshot(TAG, MOUNT, commit, *SURFACE[:2], None, None))

    def check_selectors(self):
        entries = [links.HUB + snap.version + "/" for snap in self.snapshots]
        self.require_destinations(links.HUB + "index.html", *((e, s.mount) for e, s in zip(entries, self.snapshots)))
        self.require_destinations(links.MAIN + "index.html", (links.HUB,))
        self.require_destinations(links.HUB + "current/index.html", (MOUNT,))
        for entry, snap in zip(entries[1:], self.snapshots[1:]):
            self.require_destinations(entry + "index.html", (snap.mount,))
        for snap in self.snapshots:
            self.require_destinations(snap.mount + "navbar.html", (links.MAIN,), (links.HUB,))
        self.require_destinations(entries[0] + "navbar.html", (links.HUB + "third-party.html",))
        self.require_destinations(API + "/index.html", (MOUNT,))

    def check_search(self, snap, manifest, data):
        if snap.version != TAG:
            return super().check_search(snap, manifest, data)
        # The raw index bytes are attested. Independently require the complete
        # module/asset manifest, dependency search, and all supported destinations.
        if set(data) != {"declarations", "modules", "instances", "instancesFor"}:
            raise ValueError("unexpected v0.4 search schema")
        old = self.site_root / self.snapshots[-2].mount / "declarations/declaration-data.bmp"
        compare_dependency_search(json.loads(old.read_bytes()), data)
        expected = links.check_api_docs.load_generated_manifest()
        if expected != {"doc/" + module["url"].removeprefix("./") for module in data["modules"].values()}:
            raise ValueError("v0.4 search modules differ from the doc-gen manifest")
        self.check_search_destinations(snap, manifest, data)


def compare_dependency_search(historical: dict, current: dict) -> None:
    """Compare pinned library rows by owning module, not declaration namespace."""
    deps = {name for name in historical["modules"] if name != "LeanInfoTheory"
            and not name.startswith("LeanInfoTheory.")}
    urls = {historical["modules"][name]["url"] for name in deps}
    for name in deps:
        old = historical["modules"][name]
        new = current["modules"].get(name)
        if (not new or old["url"] != new["url"]
                or deps.intersection(old["importedBy"]) != deps.intersection(new["importedBy"])):
            raise ValueError("dependency search module or reverse imports changed: " + name)

    def owned(index):
        return {name for name, row in index["declarations"].items() if row["docLink"].partition("#")[0] in urls}

    names = owned(historical)
    if names != owned(current):
        raise ValueError("dependency search declaration owners or names changed")
    for name in names:
        if current["declarations"][name] != historical["declarations"][name]:
            raise ValueError("dependency search declaration identity changed: " + name)
    for key in ("instances", "instancesFor"):
        def entries(index):
            # New project instances/new dependency modules may add rows. All
            # relationships of instances owned by historical library modules stay exact.
            return {k: sorted(members) for k, rows in index[key].items()
                    if (members := [name for name in rows if name in names])}
        if entries(historical) != entries(current):
            raise ValueError("dependency search membership changed: " + key)


def verified_inputs(commit: str):
    if not re.fullmatch("[0-9a-f]{40}", commit) or stage.exact_commit(ROOT) != commit:
        raise ValueError("expected the full final candidate HEAD commit")
    stage.require_clean_checkout(ROOT, label="v0.4.0 Pages rehearsal")
    contract = release.contract_identity(ROOT)
    for path in (stage.DOC_CONFIG, stage.DOC_ATTESTATION, stage.DOC_SOURCE.parent / "doc-manifest.json"):
        stage.require_unredirected_components(path, label="candidate doc-gen input")
    config = stage.strict_object(stage.DOC_CONFIG)
    att = stage.strict_object(stage.DOC_ATTESTATION)
    manifest_path = ROOT / "docs/current-public-api.json"
    manifest = stage.strict_object(manifest_path)
    if (len(manifest["declarations"]), len(manifest["supported_modules"]), len(manifest["root_exports"]),
            sum("simp" in row["attributes"] for row in manifest["declarations"])) != SURFACE:
        raise ValueError("unexpected v0.4 supported surface")
    verify_evidence(att, config, commit, previous.digest(manifest_path.read_bytes()))
    if (config["api_identity"].get("release_contract") != contract or contract["publishable"] is not False
            or contract["api_url"] != links.GITHUB_PAGES + MOUNT
            or contract["entry_route"] != "/" + links.HUB + VERSION):
        raise ValueError("documentation evidence differs from the publication-off v0.4.0 metadata or routes")
    stage.api_doc_identity.verify_configuration(config)
    stage.require_unredirected_tree(stage.DOC_SOURCE, label="candidate doc-gen tree")
    verify_relevant_output(att)
    return att, previous.digest(stage.DOC_ATTESTATION.read_bytes()), manifest


def verify_relevant_output(att: dict) -> None:
    # Includes doc-manifest.json, a sibling of the raw doc tree. Neither the
    # tree digest nor a syntactically well-formed attestation covers it alone.
    if validate_release.api_doc_relevant_digest() != att["relevant_output_sha256"]:
        raise ValueError("native API-doc relevant-output digest differs from the two-pass attestation")


def verify_evidence(att: dict, config: dict, commit: str, manifest_sha: str) -> None:
    identity = stage.api_doc_identity
    if (set(att) != {"schema", "configuration", "validated_passes", "doc_tree_sha256",
                     "relevant_output_sha256", "doc_files", "doc_html_files", "doc_bytes"}
            or att["schema"] != identity.ATTESTATION_SCHEMA or identity.encode(att["configuration"]) != identity.encode(config)
            or type(att["validated_passes"]) is not int or att["validated_passes"] != 2
            or not re.fullmatch("[0-9a-f]{64}", str(att["relevant_output_sha256"]))
            or config.get("source_mode") != "github" or config.get("source_identity") != commit
            or config["api_identity"]["current_manifest_sha256"] != manifest_sha):
        raise ValueError("expected exact-candidate two-pass GitHub doc-gen evidence")


def main_files(commit: str):
    seen = set()
    for rel, raw in previous.main_files(ROOT, commit, False, {}):
        if rel.startswith("docs/v0.3.0/") and (rel != "docs/v0.3.0/index.html" or previous.digest(raw) != V03_ENTRY):
            raise ValueError("changed frozen v0.3.0 entry")
        if rel.startswith("docs/v0.4.0/") and rel != "docs/v0.4.0/index.html":
            raise ValueError("the full v0.4.0 API belongs on its dedicated host")
        if rel == "docs/current/index.html":
            raw = entry_page()
        elif rel.endswith((".html", ".json")):
            # Historical citations keep their version. The proposed tag must
            # never stand in for a verified source revision in a blob link.
            raw = re.sub(rb"(https://github\.com/serhatemrecoban/LeanInfoTheory/blob/)(?:v0\.4\.0|master|main|HEAD)/",
                         lambda m: m[1] + commit.encode() + b"/", raw)
        seen.add(rel)
        yield rel, raw
    if "docs/v0.4.0/index.html" not in seen or ".nojekyll" not in seen:
        raise ValueError("missing tracked v0.4.0 entry or .nojekyll")


def content_identity(host: str, files: dict) -> dict:
    """Byte-preservation contract for a separately authorized promotion."""
    controls = {
        MAIN: [stage.PREVIEW_MARKER, stage.ROOT_MARKER],
        API: [stage.PREVIEW_MARKER, VERSION + stage.VERSION_STAGE_METADATA],
    }.get(host, [])
    if not set(controls) <= files.keys():
        raise ValueError("missing rehearsal controls on " + host)
    public = {name: row for name, row in files.items() if name not in controls}
    return {"excluded": sorted(controls), "files": len(public),
            "inventory_sha256": previous.digest(split.encoded(public))}


def package(commit: str, old: Path, hosted: Path, output: Path, *, check: bool):
    att, att_hash, manifest = verified_inputs(commit)
    tree = previous.git(ROOT, "rev-parse", "HEAD^{tree}").decode().strip()
    dest = previous.filesystem_path(output)
    if dest.exists() != check:
        raise ValueError("build requires a fresh directory and check requires its existing output")
    if any(dest.is_relative_to(previous.filesystem_path(p)) for p in (old, hosted, stage.DOC_SOURCE, stage.SITE_SOURCE)):
        raise ValueError("output overlaps protected inputs")
    dest.parent.mkdir(parents=True, exist_ok=True)
    mark = dict(schema=SCHEMA, source=commit, source_tree=tree, purpose="rehearsal", publishable=False)
    with tempfile.TemporaryDirectory(dir=dest.parent) as temporary:
        scratch = Path(temporary)
        site = dest if check else scratch / "sites"
        files = {name: {} for name in SITES}

        def put(host, rel, raw):
            if rel in files[host]:
                raise ValueError(f"duplicate input {host}/{rel}")
            files[host][rel] = {"bytes": len(raw), "sha256": previous.digest(raw)}
            if not check:
                target = site / host / rel
                target.parent.mkdir(parents=True, exist_ok=True)
                with target.open("xb") as out:
                    out.write(raw)

        for rel, raw in main_files(commit):
            put(MAIN, rel, raw)
        frozen = {}
        for host, prefix, src, sha in history.historical_inputs(old, hosted):
            for rel, raw in previous.historical_files(src, sha):
                put(host, prefix + rel, raw)
            frozen[host + "/" + prefix] = sha
        api_url = links.GITHUB_PAGES + MOUNT
        put(MAIN, stage.ROOT_MARKER, split.encoded({**mark, "current_api_url": api_url, "historical": frozen}))
        for host in (MAIN, API):
            put(host, stage.PREVIEW_MARKER, OFF)
        put(API, "index.html", entry_page())
        put(API, ".nojekyll", b"")
        api_stage = split.encoded({**mark, "version": TAG, "source_mode": "github", "source_identity": commit,
                                   "validated_passes": 2, "api_attestation_sha256": att_hash,
                                   "raw_tree_sha256": att["doc_tree_sha256"], "supported_modules": SURFACE[1],
                                   "supported_declarations": SURFACE[0]})
        put(API, VERSION + stage.VERSION_STAGE_METADATA, api_stage)
        for rel, raw in pages.api_snapshot(previous.filesystem_path(stage.DOC_SOURCE), att, manifest, commit, release_html):
            put(API, VERSION + rel, raw)
        licenses = scratch / "licenses"
        config = att["configuration"]
        if stage.run(["lean", "--githash"], cwd=ROOT) != config["lean_revision"]:
            raise ValueError("Lean license toolchain mismatch")
        prefix = Path(stage.run(["lean", "--print-prefix"], cwd=ROOT))
        stage.stage_licenses(licenses, config, root=ROOT, prefix=prefix)
        for rel in split.inventory(licenses):
            raw = (licenses / rel).read_bytes()
            if rel == "index.html":
                raw = previous.publication.release_api_html(raw, "licenses/index.html")
            put(API, VERSION + "licenses/" + rel, raw)
        sites = {}
        for host, expected in files.items():
            size = split.check_capacity(expected)
            if split.inventory(site / host) != expected:
                raise ValueError(f"staged files differ on {host}")
            sites[host] = dict(bytes=size, files=len(expected), sha256=stage.tree_digest(site / host)[0])
        validator = FourMountLinks(site, files, commit, ROOT)
        navigation = validator.navigation()
        validator.validate_links()
        if validator.errors:
            raise ValueError("failed mounted link crawl:\n" + "\n".join(validator.errors[:30]))
        receipt = {**mark, "sites": sites, "historical": frozen, "current_api_url": api_url,
                   "content_identity": {host: content_identity(host, rows) for host, rows in files.items()},
                   "api_attestation_sha256": att_hash, "api_raw_sha256": att["doc_tree_sha256"],
                   "api_stage_sha256": previous.digest(api_stage), "navigation": {
                       "snapshots": navigation, "html_pages": validator.html_count, "links": validator.link_count,
                       "reviewed_dependency_advisories": validator.checked_advisories()}}
        if (att, att_hash, manifest) != verified_inputs(commit):
            raise ValueError("candidate or attestation changed while packaging")
        if check:
            stage.require_unredirected_components(site / "receipt.json", label="rehearsal receipt")
            if ({p.name for p in site.iterdir()} != {*SITES, "receipt.json"}
                    or (site / "receipt.json").read_bytes() != split.encoded(receipt)):
                raise ValueError("unexpected rehearsal receipt or package roots")
        else:
            (site / "receipt.json").write_bytes(split.encoded(receipt))
            site.rename(dest)
    return receipt


def checked_receipt(package: Path, receipt_sha: str | None = None) -> dict:
    path = stage.require_unredirected_components(package / "receipt.json", label="rehearsal receipt")
    raw = path.read_bytes()
    if receipt_sha is not None and previous.digest(raw) != receipt_sha:
        raise ValueError("package receipt differs from the independently rechecked receipt SHA-256")
    receipt = stage.strict_json(raw)
    if (receipt.get("schema") != SCHEMA or receipt.get("publishable") is not False
            or receipt.get("purpose") != "rehearsal" or set(receipt["sites"]) != set(SITES)):
        raise ValueError("expected the publication-off four-site rehearsal receipt")
    for host in (MAIN, API):
        marker = stage.require_unredirected_components(package / host / stage.PREVIEW_MARKER, label="rehearsal marker")
        if marker.read_bytes() != OFF:
            raise ValueError("missing nonpublication marker")
    return receipt


def archive(package: Path, output: Path, commit: str, receipt_sha: str):
    package, output = map(previous.filesystem_path, (package, output))
    if output.exists() or output.is_relative_to(package):
        raise ValueError("expected a fresh archive directory outside the staged package")
    if not re.fullmatch("[0-9a-f]{40}", commit) or not re.fullmatch("[0-9a-f]{64}", receipt_sha):
        raise ValueError("archive requires a full expected commit and rechecked receipt SHA-256")
    stage.require_clean_checkout(ROOT, label="v0.4.0 archive")
    receipt = checked_receipt(package, receipt_sha)
    if (stage.exact_commit(ROOT) != commit or receipt["source"] != commit
            or previous.git(ROOT, "rev-parse", "HEAD^{tree}").decode().strip() != receipt["source_tree"]
            or previous.digest(split.encoded(receipt)) != receipt_sha):
        raise ValueError("receipt and exact candidate source differ")
    for host, rel in ((MAIN, stage.ROOT_MARKER), (API, VERSION + stage.VERSION_STAGE_METADATA)):
        path = stage.require_unredirected_components(package / host / rel, label="provenance")
        raw = path.read_bytes()
        marker = stage.strict_json(raw)
        if (marker.get("publishable") is not False
                or any(marker.get(k) != receipt[k] for k in ("schema", "source", "source_tree", "purpose"))):
            raise ValueError("archive provenance differs from the candidate rehearsal")
        if host == API and (previous.digest(raw) != receipt["api_stage_sha256"]
                            or marker["source_identity"] != commit or marker["version"] != TAG):
            raise ValueError("archive API provenance differs from the rechecked receipt")
    output.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=output.parent) as tmp:
        dest = Path(tmp) / "archives"
        for kind, name in (("main", MAIN), ("api", API)):
            file_manifest = dest / f"{kind}-files.json"
            archives.archive_site(package / name, name, receipt, dest / kind / "artifact.tar", file_manifest)
            if content_identity(name, stage.strict_object(file_manifest)["files"]) != receipt["content_identity"][name]:
                raise ValueError(f"archived public content differs from the qualification receipt: {name}")
        (dest / "receipt.json").write_bytes(split.encoded(receipt))
        dest.rename(output)


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    actions = parser.add_subparsers(dest="action", required=True)
    for verb in ("restore-history", "check-history", "build", "check", "serve", "archive"):
        cmd = actions.add_parser(verb)
        if verb in {"build", "check", "check-history"}:
            cmd.add_argument("--history", type=Path, required=True)
            cmd.add_argument("--v03-sites", type=Path, help="separate authenticated v0.3 host and promoted receipt")
        if verb in {"build", "check", "archive"}:
            cmd.add_argument("--expected-commit", required=True)
        if verb == "archive":
            cmd.add_argument("--receipt-sha256", required=True)
        if verb == "check":
            cmd.add_argument("--print-receipt-sha256", action="store_true",
                             help="output only the digest of the exact, rechecked receipt")
        if verb in {"restore-history", "build", "check", "archive"}:
            cmd.add_argument("--output", type=Path, required=True)
        if verb in {"serve", "archive"}:
            cmd.add_argument("--package", type=Path, required=True)
        if verb == "serve":
            cmd.add_argument("--port", type=int, default=8000)
    args = parser.parse_args()
    if args.action == "restore-history":
        history.restore(args.output)
    elif args.action == "check-history":
        print(json.dumps(history.verify_history(args.history, args.v03_sites or args.history), indent=2))
    elif args.action == "archive":
        archive(args.package, args.output, args.expected_commit, args.receipt_sha256)
    elif args.action == "serve":
        from release4_pages_preview import serve
        checked_receipt(args.package)
        serve(previous.filesystem_path(args.package), SITES, args.port)
    else:
        receipt = package(args.expected_commit, args.history, args.v03_sites or args.history, args.output,
                          check=args.action == "check")
        print(previous.digest(split.encoded(receipt)) if getattr(args, "print_receipt_sha256", False)
              else json.dumps(receipt, indent=2))


if __name__ == "__main__":
    main()
