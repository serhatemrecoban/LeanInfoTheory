"""Lightweight regressions for candidate selection, exact surface and clean evidence."""
from __future__ import annotations

import copy
import hashlib
import shutil
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from check_public_api_compatibility import encode
import release4_state as r4
import release_state
import validate_release4 as gate


class CandidateTests(unittest.TestCase):
    def test_live_identity_and_historical_tag(self):
        ident = release_state.effective_contract_identity(r4.ROOT)
        self.assertEqual(ident["schema"], r4.IDENTITY_SCHEMA)
        self.assertIs(ident["publishable"], False)
        self.assertEqual(ident["phase"], "published-maintenance")
        self.assertEqual(r4.check_historical_tag(r4.ROOT)["phase"], "published-maintenance")
        self.assertEqual(r4.load_state()["stage3"]["surface_sha256"],
                         "fe087f6f6cc1949eceae7a68d2375c2ab2f5cfe05600d2c3de828ba79636d994")
        with self.assertRaises(ValueError):
            r4.identity_projection({**ident, "publishable": True})

    def test_no_fallback_or_unreviewed_metadata_edits(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            for name in (r4.STATE_PATH, r4.PUBLICATION, *r4.PINS, "scripts/validate_release4.py"):
                path = root / name
                path.parent.mkdir(parents=True, exist_ok=True)
                shutil.copyfile(r4.ROOT / name, path)
            r4.check_metadata(root)
            for name, before, after in (
                ("CITATION.cff", b"authors:", b'doi: "10.5281/zenodo.24563089"\nauthors:'),
                ("CITATION.cff", b"2026-12-07", b"2026-12-08"),
                ("lakefile.toml", b'0.4.0', b'0.3.0'),
                ("lake-manifest.json", b'0df444a3', b'0df444a4'),
                (r4.STATE_PATH, b'"candidate"', b'"published-maintenance"'),
                (r4.STATE_PATH, b"fe087f6f", b"fe087f6e"),
                (r4.STATE_PATH, b"API-v0.4.0", b"API-v0.3.0"),
                (r4.r3.STATE_PATH, b"24563089", b"24563088"),
            ):
                path = root / name
                original = path.read_bytes()
                self.assertIn(before, original)
                path.write_bytes(original.replace(before, after))
                with self.subTest(name=name, before=before), self.assertRaises(ValueError):
                    release_state.effective_contract_identity(root)
                path.write_bytes(original)
            (root / r4.STATE_PATH).unlink()
            self.assertTrue(r4.selected(root))
            with self.assertRaises((OSError, ValueError)):
                release_state.effective_contract_identity(root)

    def test_new_release_declaration_must_survive_reviewed_growth(self):
        from check_development_api_compatibility import compare_retained
        frozen = r4.released_contract(r4.ROOT)
        rows = frozen["declarations"]
        name = "LeanInfoTheory.Shannon.meanDistortion"
        self.assertIn(name, {r["name"] for r in rows})
        without = [r for r in rows if r["name"] != name]
        extra = {**rows[-1], "name": "Example.approvedGrowth"}
        with self.assertRaisesRegex(ValueError, "V04_RETAINED: declarations lost"):
            compare_retained(frozen, {**frozen, "declarations": without + [extra]}, "V04_RETAINED")
        self.assertEqual(compare_retained(frozen, {**frozen, "declarations": rows + [extra]}, "V04_RETAINED"),
                         [extra["name"]])

    def test_equal_counts_do_not_establish_the_surface(self):
        sample = {"manifest": {"supported_modules": ["A"]}, "manifest_sha256": "b" * 64,
                  "declaration_count": 1, "declarations": [{"name": "A.x", "type": "Nat"}],
                  "expected_boundaries": {"direct_imports": {"A": []}},
                  "boundaries": {"supported_modules": ["A"], "root_exports": ["A.x"], "simp": ["A.x"]}}
        reference = {"declarations": 1, "modules": 1, "root_exports": 1, "simp": 1,
                     "surface_sha256": hashlib.sha256(encode(sample)).hexdigest()}
        self.assertEqual(r4.verify_surface(sample, reference), reference["surface_sha256"])
        for field, replacement in (
            ("manifest", {"supported_modules": ["B"]}), ("manifest_sha256", "c" * 64),
            ("declarations", [{"name": "A.x", "type": "Int"}]),
            ("expected_boundaries", {"direct_imports": {"A": ["B"]}}),
            ("boundaries", {**sample["boundaries"], "root_exports": ["A.y"]}),
            ("boundaries", {**sample["boundaries"], "simp": ["A.y"]}),
        ):
            with self.subTest(field=field), self.assertRaisesRegex(ValueError, "surface differs"):
                r4.verify_surface({**sample, field: replacement}, reference)

    def test_capture_refuses_wrong_commit_or_dirty_git_state(self):
        commit = "a" * 40
        point = {"kind": "git", "head": commit, "tree": "b" * 40, "clean": True}
        gate.require_checkpoint(point, commit)
        for expected, changes in (("HEAD", {}), ("a" * 7, {}), ("b" * 40, {}), (commit, {"clean": False}),
                                  (commit, {"kind": "isolated-copy"})):
            with self.subTest(changes=changes, expected=expected), self.assertRaises(ValueError):
                gate.require_checkpoint({**point, **changes}, expected)

    def test_historical_fixture_does_not_start_in_candidate(self):
        import validate_release as release
        with tempfile.TemporaryDirectory() as temp, patch.object(release, "ROOT", Path(temp)), \
                patch.dict(sys.modules, {"release4_state": None}):
            self.assertIsNone(release.fourth_release())
        result = subprocess.run([sys.executable, "-B", "scripts/compatibility/run_post_v03_fixtures.py",
                                 "prepare", "invalid-replay-directory"], cwd=r4.ROOT, capture_output=True)
        self.assertEqual(result.returncode, 2)
        self.assertIn(b"replay from the historical v0.3 development checkout", result.stderr)

    def test_capture_refuses_drift_before_writing(self):
        head = "e" * 40
        start = {"head": head, "tree": "f" * 40, "kind": "git", "clean": True}
        current = {"checkpoint": copy.copy(start)}
        with tempfile.TemporaryDirectory() as temp:
            dest = Path(temp) / "capture.json"
            with patch.object(gate.dev.exact, "checkpoint", side_effect=[start, {**start, "clean": False}]), \
                    patch.object(r4, "check_historical_tag"), \
                    patch.object(release_state, "require_candidate_content"), \
                    patch.object(gate.dev.exact, "capture_destination", return_value=dest), \
                    patch.object(gate.dev, "derive", return_value=(current, {"v0.4.0_surface_sha256": "0"*64})), \
                    self.assertRaisesRegex(ValueError, "changed during capture"):
                gate.capture(head, dest, None)
            self.assertFalse(dest.exists())


if __name__ == "__main__":
    unittest.main()
