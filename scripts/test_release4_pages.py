"""Bounded offline regressions for publication-off v0.4 Pages qualification."""
from contextlib import ExitStack
from copy import deepcopy
import io
import json
from pathlib import Path
import tarfile
import tempfile
from threading import Thread
import unittest
from unittest.mock import patch
from urllib.error import HTTPError
from urllib.request import urlopen
import zipfile

import release4_pages as r4
import release4_pages_preview as preview


SHA = "a" * 40
H = "b" * 64
ORIGIN = r4.links.GITHUB_PAGES


def anchor(href):
    return f'<a href="{href}">Open</a>'.encode()


def write(root, rows):
    for rel, raw in rows.items():
        file = root / rel
        file.parent.mkdir(parents=True, exist_ok=True)
        file.write_bytes(raw)


class FixtureLinks(r4.FourMountLinks):
    def navigation(self):
        self.check_selectors()
        return {"fixture": True}

    def checked_advisories(self):
        assert not self.advisories
        return {}


class RehearsalTests(unittest.TestCase):
    def test_native_digest_binds_doc_manifest_outside_raw_tree(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            write(root / "doc", {rel: b"content" for rel in r4.pages.RAW_EXTRAS | {"Demo.html"}})
            write(root, {"doc-manifest.json": b'["doc/Demo.html"]'})
            with patch.object(r4.validate_release, "DOCBUILD_OUTPUT", root), patch.object(
                    r4.validate_release, "load_public_manifest", return_value={"supported_modules": ["Demo"]}):
                att = {"relevant_output_sha256": r4.validate_release.api_doc_relevant_digest()}
                r4.verify_relevant_output(att)
                write(root, {"doc-manifest.json": b'[ "doc/Demo.html" ]'})
                with self.assertRaisesRegex(ValueError, "native API-doc"):
                    r4.verify_relevant_output(att)

    def test_historical_dependency_identities_not_just_counts(self):
        old = {"modules": {"Mathlib.D": {"url": "./Mathlib/D.html", "importedBy": ["Mathlib.E"]},
                           "Mathlib.E": {"url": "./Mathlib/E.html", "importedBy": []},
                           "LeanInfoTheory": {"url": "./LeanInfoTheory.html", "importedBy": []}},
               "declarations": {"D": {"kind": "instance", "docLink": "./Mathlib/D.html#D"},
                                "PMF.project": {"kind": "theorem", "docLink": "./LeanInfoTheory.html#PMF.project"}},
               "instances": {"class": ["D"]}, "instancesFor": {"type": ["D"]}}
        new = deepcopy(old)
        new["modules"]["Mathlib.D"]["importedBy"].append("LeanInfoTheory.New")
        new["declarations"]["PMF.project"]["kind"] = "def"
        r4.compare_dependency_search(old, new)
        for path, value in ((("declarations", "D", "kind"), "def"),
                            (("declarations", "D", "docLink"), "./Mathlib/E.html#D"),
                            (("modules", "Mathlib.D", "importedBy"), ["LeanInfoTheory"]),
                            (("instances", "class"), ["PMF.project"]),
                            (("instancesFor", "type"), ["PMF.project"])):
            with self.subTest(path=path):
                broken = deepcopy(new)
                parent = broken
                for key in path[:-1]:
                    parent = parent[key]
                parent[path[-1]] = value
                with self.assertRaisesRegex(ValueError, "dependency search"):
                    r4.compare_dependency_search(old, broken)

    def test_promotion_identity_excludes_only_exact_control_paths(self):
        for host, marker in ((r4.MAIN, r4.stage.ROOT_MARKER), (r4.API, r4.VERSION + r4.stage.VERSION_STAGE_METADATA)):
            names = ("index.html", marker, r4.stage.PREVIEW_MARKER, "docs/v0.1.0/" + r4.stage.VERSION_STAGE_METADATA)
            rows = {name: {"bytes": 1, "sha256": H} for name in names}
            before = r4.content_identity(host, rows)
            self.assertEqual(set(before["excluded"]), {marker, r4.stage.PREVIEW_MARKER})
            for name in names:
                changed = {**rows, name: {"bytes": 3, "sha256": "c" * 64}}
                self.assertEqual(before == r4.content_identity(host, changed), name in before["excluded"])

    def test_attestation_rejects_file_mode_previous_source_stale_surface_one_pass(self):
        cfg = dict(source_mode="github", source_identity=SHA, api_identity={"current_manifest_sha256": H})
        att = dict(schema=r4.stage.api_doc_identity.ATTESTATION_SCHEMA, configuration=cfg, validated_passes=2,
                   doc_tree_sha256=H, relevant_output_sha256=H, doc_files=4, doc_html_files=2, doc_bytes=80)
        r4.verify_evidence(att, cfg, SHA, H)
        for alter in ({"source_mode": "file"}, {"source_identity": "d" * 40},
                      {"api_identity": {"current_manifest_sha256": "c" * 64}}):
            config = {**cfg, **alter}
            with self.assertRaisesRegex(ValueError, "two-pass"):
                r4.verify_evidence({**att, "configuration": config}, config, SHA, H)
        for value in (True, 1, 2.0):
            with self.assertRaisesRegex(ValueError, "two-pass"):
                r4.verify_evidence({**att, "validated_passes": value}, cfg, SHA, H)

    def test_promoted_receipt_and_double_pinned_zip(self):
        with self.assertRaisesRegex(ValueError, "pinned promoted"):
            r4.history.promoted_receipt(b'{"purpose":"candidate"}')
        tar = io.BytesIO()
        with tarfile.open(fileobj=tar, mode="w") as container:
            info = tarfile.TarInfo("./v0.3.0/index.html")
            info.size = 5
            container.addfile(info, io.BytesIO(b"three"))
        bundle = io.BytesIO()
        with zipfile.ZipFile(bundle, "w") as container:
            container.writestr("artifact.tar", tar.getvalue())
        pins = dict(zip_sha256=r4.previous.digest(bundle.getvalue()), tar_sha256=r4.previous.digest(tar.getvalue()))
        with tempfile.TemporaryDirectory() as root:
            root = Path(root)
            for key in pins:
                with self.assertRaisesRegex(ValueError, "wrong promoted"):
                    r4.history.unpack_api(bundle, root, {**pins, key: H})
                self.assertFalse(list(root.iterdir()))
            r4.history.unpack_api(bundle, root, pins)
            self.assertEqual((root / "v0.3.0/index.html").read_bytes(), b"three")

    def test_current_main_blob_links_and_frozen_entries(self):
        photo = b"<binary>\xff"
        paper = b"https://arxiv.org/abs/1234.56789"
        source = r4.links.SOURCE_URL.encode()
        entry = "docs/v0.4.0/index.html"
        fixture = {entry: source + b"v0.4.0/Example.lean " + source + b"v0.1.0/Paper.lean " + paper,
                   ".nojekyll": b"", "docs/current/index.html": b"previous", "photo.png": photo}
        with patch.object(r4.previous, "main_files", side_effect=lambda *_: fixture.items()):
            actual = dict(r4.main_files(SHA))
            self.assertEqual(actual[entry], fixture[entry].replace(b"v0.4.0/", SHA.encode() + b"/"))
            self.assertEqual(actual["photo.png"], photo)
            self.assertEqual(actual["docs/current/index.html"], r4.entry_page())
            fixture["docs/v0.3.0/index.html"] = b"not the old bytes"
            with self.assertRaisesRegex(ValueError, "frozen"):
                dict(r4.main_files(SHA))

    def test_four_mount_build_check_preview_and_archive(self):
        with tempfile.TemporaryDirectory() as tmp, ExitStack() as mocks:
            root = Path(tmp)
            old, dest = root / "historical", root / "sites"
            snapshots = r4.FourMountLinks.snapshots_for(SHA)
            nav = anchor("/LeanInfoTheory/") + anchor("/LeanInfoTheory/docs/")
            histories = []
            entries = {}
            for snap in snapshots[:-1]:
                host, version = snap.mount.split("/", 1)
                prefix = version if host == r4.MAIN else ""
                subdir = "" if prefix else version
                files = {subdir + "index.html": snap.version.encode(), subdir + "navbar.html": nav}
                if host == r4.MAIN:
                    files["navbar.html"] += anchor("/LeanInfoTheory/docs/third-party.html")
                else:
                    files["index.html"] = anchor("/" + snap.mount)
                    entries["docs/" + snap.version + "/index.html"] = anchor(ORIGIN + snap.mount)
                src = old / host / prefix
                write(src, files)
                histories.append((host, prefix, src, r4.stage.tree_digest(src)[0]))
            new_url = ORIGIN + r4.MOUNT
            entries["docs/v0.4.0/index.html"] = anchor(new_url) + anchor(new_url + "Demo.html#meaning")
            entries.update({"index.html": anchor("docs/"), "docs/third-party.html": b"Licenses",
                            "docs/current/index.html": r4.entry_page(), "docs/index.html":
                                b"".join(anchor(s.version + "/") for s in snapshots), ".nojekyll": b""})
            api = root / "raw/doc"
            files = {p: b"" for p in r4.pages.RAW_EXTRAS}
            files.update({"Demo.html": b'<div id="meaning"><a href="style.css">CSS</a></div>',
                          "navbar.html": b'<nav class="nav"></nav>',
                          "index.html": b"<h1>Welcome to the documentation page </h1>",
                          "declaration-data.js": b"${SITE_ROOT}/declarations/",
                          "find/find.js": b"window.location.replace(result.link);"})
            write(api, files)
            write(api.parent, {"doc-manifest.json": b'["doc/Demo.html"]'})
            keys = ("doc_tree_sha256", "doc_files", "doc_html_files", "doc_bytes")
            att = dict(zip(keys, r4.stage.tree_digest(api)), configuration={"lean_revision": SHA})
            manifest = {"supported_modules": ["Demo"], "declarations": ["meaning"]}
            mocks.enter_context(patch.object(r4, "verified_inputs", return_value=(att, H, manifest)))
            mocks.enter_context(patch.object(r4.previous, "git", return_value=SHA.encode()))
            mocks.enter_context(patch.object(r4, "main_files", side_effect=lambda _: entries.items()))
            mocks.enter_context(patch.object(r4.history, "historical_inputs", return_value=histories))
            mocks.enter_context(patch.object(r4.stage, "DOC_SOURCE", api))
            mocks.enter_context(patch.object(r4.stage, "run", return_value=SHA))
            mocks.enter_context(patch.object(r4.stage, "require_clean_checkout"))
            mocks.enter_context(patch.object(r4.stage, "stage_licenses",
                                            side_effect=lambda dest, *a, **kw: write(dest, {"LICENSE.txt": b"license"})))
            mocks.enter_context(patch.object(r4, "FourMountLinks", FixtureLinks))
            receipt = r4.package(SHA, old, old, dest, check=False)
            self.assertIs(receipt["publishable"], False)
            self.assertEqual(set(receipt["sites"]), set(r4.SITES))
            for name in ("index.html", "navbar.html"):
                html = (dest / r4.MOUNT / name).read_text(encoding="utf-8")
                self.assertIn(r4.TAG, html)
                for forbidden in ("unpublished", "not_for_publication", "candidate", "not for publication", "do not deploy"):
                    self.assertNotIn(forbidden, html.lower())
            self.assertEqual(r4.package(SHA, old, old, dest, check=True), receipt)
            output = root / "archives"
            receipt_sha = r4.previous.digest(r4.split.encoded(receipt))
            for commit, digest in ((SHA, H), ("c" * 40, receipt_sha), ("main", receipt_sha)):
                with self.assertRaises(ValueError):
                    r4.archive(dest, output, commit, digest)
                self.assertFalse(output.exists())
            provenance = dest / r4.MOUNT / r4.stage.VERSION_STAGE_METADATA
            actual = provenance.read_bytes()
            provenance.write_bytes(actual.replace(b'"rehearsal"', b'"candidate"'))
            with self.assertRaisesRegex(ValueError, "archive provenance"):
                r4.archive(dest, output, SHA, receipt_sha)
            self.assertFalse(output.exists())
            provenance.write_bytes(actual)
            r4.archive(dest, output, SHA, receipt_sha)
            self.assertEqual(json.loads((output / "receipt.json").read_bytes()), receipt)
            for sub, host in (("main", r4.MAIN), ("api", r4.API)):
                data = json.loads((output / (sub + "-files.json")).read_bytes())
                self.assertEqual(data["tree_sha256"], receipt["sites"][host]["sha256"])
                with tarfile.open(output / sub / "artifact.tar") as tar:
                    self.assertEqual(tar.extractfile("./" + r4.stage.PREVIEW_MARKER).read(), r4.OFF)
            with preview.server(dest, r4.SITES, 0) as http:
                worker = Thread(target=http.serve_forever)
                worker.start()
                try:
                    base = f"http://127.0.0.1:{http.server_port}/"
                    with urlopen(base + "LeanInfoTheory/docs/v0.4.0/") as response:
                        self.assertIn(anchor("/" + r4.MOUNT + "Demo.html#meaning"), response.read())
                    with urlopen(base + r4.MOUNT + "Demo.html") as response:
                        self.assertEqual((dest / r4.MOUNT / "Demo.html").read_bytes(), response.read())
                    with self.assertRaises(HTTPError):
                        urlopen(base + "receipt.json")
                finally:
                    http.shutdown()
                    worker.join()
            self.assertEqual((dest / "LeanInfoTheory/docs/v0.4.0/index.html").read_bytes(),
                             entries["docs/v0.4.0/index.html"])
            target = dest / r4.MOUNT / "Demo.html"
            target.write_bytes(b"corrupt")
            with self.assertRaisesRegex(ValueError, "staged files differ"):
                r4.package(SHA, old, old, dest, check=True)
            with self.assertRaisesRegex(ValueError, "differs"):
                r4.archive(dest, root / "bad-archives", SHA, receipt_sha)
            self.assertFalse((root / "bad-archives").exists())
            entries["docs/v0.4.0/index.html"] += anchor(new_url + "Demo.html#missing")
            with self.assertRaisesRegex(ValueError, "missing fragment"):
                r4.package(SHA, old, old, root / "bad-site", check=False)
            self.assertFalse((root / "bad-site").exists())


if __name__ == "__main__":
    unittest.main()
