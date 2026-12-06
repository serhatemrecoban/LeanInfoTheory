"""Offline tests: no Lean build, network request or Git commit."""
import contextlib
import io
import json
import os
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

import receiver_build_seed as builds
import run_two_receivers as r

SHA = "1" * 40
LOCK = (r.HERE.parents[1] / "lake-manifest.json").read_bytes()


class FakeCommands:
    """Model the acquisition and compiler boundary; keep all receipt checks real."""
    def __init__(self, evidence, work, repo, *, cached=False, fail_build=False):
        self.evidence, self.work, self.repo = evidence, work, repo
        self.records = []
        self.url = repo.as_uri() if repo else r.PUBLIC
        self.pkgs = work / ".lake/packages"
        self.own = self.pkgs / r.PROJECT
        self.pins = {**r.locked(LOCK), r.PROJECT: dict(rev=SHA, url=self.url)}
        self.cached, self.fail_build = cached, fail_build

    def git(self, path, *args):
        if args == ("rev-parse", "--show-toplevel"):
            return os.fsencode(path)
        if args == ("remote", "get-url", "origin"):
            return self.pins[path.name]["url"].encode()
        if args == ("rev-parse", "HEAD^{tree}"):
            return b"a" * 40
        if args[0] == "ls-tree":
            return b""  # The Stage 2 revision predates the permanent consumer.
        if args[0] == "show":
            name = args[1].split(":", 1)[1]
            return {"lake-manifest.json": LOCK, "lean-toolchain": (r.PINNED_TOOLCHAIN + "\n").encode(),
                    r.MODULE.replace(".", "/") + ".lean": b"owner source"}[name]
        raise AssertionError(args)

    def clean(self, path, revision):
        assert path.is_dir() and self.pins[path.name]["rev"] == revision

    def run(self, args, cwd, *, stdin=None):
        self.records.append(args)
        if args == ["lake", "update"]:
            assert not self.own.exists()
            for name in self.pins:
                (self.pkgs / name / ".git").mkdir(parents=True, exist_ok=True)
            lock = json.loads(LOCK)
            lock["packages"].append(dict(name=r.PROJECT, type="git", rev=SHA, url=self.url))
            (cwd / "lake-manifest.json").write_text(json.dumps(lock))
        elif args[-1] == "--version":
            return f"Lean (version 4.33.1, test, commit {r.COMPILER}, Release)\n".encode()
        elif "--deps-json" in args:
            return json.dumps({"imports": [{"errors": [], "result": {
                "imports": [{"module": "Init"}, {"module": r.MODULE}]}}]}).encode()
        elif args == ["lake", "exe", "cache", "get", *r.CACHE_ROOTS]:
            if self.cached:
                target = self.own / ".lake/build/lib/lean/stale.olean"
                target.parent.mkdir(parents=True)
                target.touch()
        elif args == ["lake", "--wfail", "build", "TwoReceivers"]:
            if self.fail_build:
                raise ValueError("failed build")
            src = self.own / (r.MODULE.replace(".", "/") + ".lean")
            src.parent.mkdir(parents=True)
            src.write_bytes(b"owner source")
            for mod, root in ((r.MODULE, self.own), ("TwoReceivers", self.work)):
                f = root / ".lake/build/lib/lean" / (mod.replace(".", "/") + ".olean")
                f.parent.mkdir(parents=True, exist_ok=True)
                f.write_bytes(b"compiled")
        elif args[-1] == "--stdin":
            assert stdin == r.PROBE.encode()
            out = [f"'{r.THEOREM}' depends on axioms: [propext, Classical.choice, Quot.sound]"]
            for name, root in ((r.MODULE, self.own), ("TwoReceivers", self.work)):
                stem = name.replace(".", "/")
                out.append(f"ORIGIN\t{name}\t{root / (stem+'.lean')}\t{root / '.lake/build/lib/lean' / (stem+'.olean')}")
            return "\n".join(out).encode()
        else:
            raise AssertionError(args)
        return b""


class ReceiverTests(unittest.TestCase):
    def test_local_and_public_contract(self):
        for public in (False, True):
            with self.subTest(public=public), tempfile.TemporaryDirectory() as temp:
                root = Path(temp).resolve()
                work = root / "work"
                work.mkdir()
                repo = None if public else root
                cmd = FakeCommands(root, work, repo)
                report = {}
                r.qualify(cmd, report, work, repo, SHA, None)
                self.assertIs(report["public_github_installation_verified"], public)
                self.assertFalse(report["target_contains_fixture"])
                self.assertEqual(set(report["physical_origins"]), {r.MODULE, "TwoReceivers"})
                self.assertEqual(report["theorem"], r.THEOREM)
                self.assertEqual(report["mathlib_cache_roots"], list(r.CACHE_ROOTS))
                self.assertIn(["lake", "exe", "cache", "get", *r.CACHE_ROOTS], cmd.records)
                self.assertIn(SHA, (work / "lakefile.toml").read_text())
                self.assertEqual(report["resolved_manifest_sha256"], r.sha256((root / "resolved-lake-manifest.json").read_bytes()))

    def test_invalid_inputs_do_not_pass(self):
        for case, error in (("cache", "supplied project"), ("build", "failed build"),
                            ("origin", "wrong origin"), ("proof", "permanent proof")):
            with self.subTest(case=case), tempfile.TemporaryDirectory() as temp, contextlib.ExitStack() as ctx:
                root = Path(temp).resolve()
                work = root / "work"
                work.mkdir()
                cmd = FakeCommands(root, work, root, cached=case == "cache", fail_build=case == "build")
                if case == "origin":
                    cmd.pins[r.PROJECT]["url"] = "wrong"
                if case == "proof":
                    ctx.enter_context(patch.object(r, "FIXTURE_HASH", "0" * 64))
                report = {}
                with self.assertRaisesRegex(ValueError, error):
                    r.qualify(cmd, report, work, root, SHA, None)
                self.assertNotIn("theorem", report)

    def test_probe_rejects_missing_or_foreign_origins(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp).resolve()
            for source in (b"", f"ORIGIN\t{r.MODULE}\t{root}/wrong\t{root}/wrong\n"
                           f"ORIGIN\tTwoReceivers\t{root}/wrong\t{root}/wrong\n".encode()):
                with self.assertRaises(ValueError):
                    r.verify_probe(source, root / "own", root / "work", {})

    def test_seed_boundary_and_environment(self):
        with self.assertRaisesRegex(ValueError, "third-party seed"):
            r.seed_dependencies(None, Path("."), Path("."), {r.PROJECT: {}})
        with self.assertRaisesRegex(ValueError, "dependency lock"):
            r.locked(LOCK + b" ")
        with patch.dict(os.environ, {"GIT_CONFIG_PARAMETERS": "rewritten", "LEAN_PATH": "elsewhere",
                                     "LAKE_PACKAGES_DIR": "wrong", "LAKE_ARTIFACT_CACHE": "true"}):
            env = r.environment(Path.cwd(), True)
        self.assertTrue({"GIT_CONFIG_PARAMETERS", "LEAN_PATH", "LAKE_PACKAGES_DIR"}.isdisjoint(env))
        self.assertEqual(env["GIT_ALLOW_PROTOCOL"], "https")
        self.assertEqual(env["LAKE_ARTIFACT_CACHE"], "false")

    def test_local_seed_builds_are_independent_and_no_cache_runs(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp).resolve()
            work, donor = root / "work", root / "donor"
            work.mkdir()
            rows = r.locked(LOCK)
            for name in rows:
                lib = donor / name / ".lake/build/lib/lean"
                lib.mkdir(parents=True)
                (lib / (name + ".olean")).write_bytes(name.encode())
            (donor / r.PROJECT).mkdir()  # Not a permitted build input.
            cmd = FakeCommands(root, work, root)

            def clone_sources(_cmd, _donor, packages, expected):
                for name in expected:
                    (packages / name / ".git").mkdir(parents=True)

            report = {}
            with patch.object(r, "seed_dependencies", side_effect=clone_sources):
                r.qualify(cmd, report, work, root, SHA, donor, seed_builds=True)
            self.assertFalse(any(a[:4] == ["lake", "exe", "cache", "get"] for a in cmd.records))
            self.assertEqual(report["mathlib_cache_roots"], [])
            self.assertEqual(set(report["dependency_build_copies"]), set(rows))
            for name, record in report["dependency_build_copies"].items():
                self.assertEqual((record["files"], record["bytes"]), (1, len(name)))
                rel = Path(name) / ".lake/build/lib/lean" / (name + ".olean")
                copied, original = cmd.pkgs / rel, donor / rel
                self.assertFalse(copied.samefile(original))
                copied.write_bytes(b"changed consumer copy")
                self.assertEqual(original.read_bytes(), name.encode())
            self.assertNotIn(r.PROJECT, report["dependency_build_copies"])
            self.assertFalse(report["public_github_installation_verified"])

    def test_build_preflight_refuses_foreign_shared_or_redirected_files(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp).resolve()
            src, packages = root / "donor", root / "packages"
            tree = src / "Cli/.lake/build"
            tree.mkdir(parents=True)
            (packages / "Cli").mkdir(parents=True)
            file = tree / "Cli.olean"
            file.write_bytes(b"compiled")
            for name in ("LeanInfoTheory.olean", "libLeanInfoTheory.a", "TwoReceivers.olean"):
                bad = tree / name
                bad.touch()
                with self.assertRaisesRegex(ValueError, "project or repository"):
                    builds.copy_builds(src, packages, ["Cli"])
                self.assertFalse((packages / "Cli/.lake/build").exists())
                bad.unlink()
            alias = root / "shared-file"
            os.link(file, alias)
            with self.assertRaisesRegex(ValueError, "hard-linked"):
                builds.copy_builds(src, packages, ["Cli"])
            alias.unlink()
            try:
                (tree / "outside").symlink_to(root, target_is_directory=True)
            except OSError:
                # Windows may deny creating a symlink; still exercise the junction/reparse guard.
                with patch.object(Path, "lstat", return_value=type("Reparse", (), {
                        "st_mode": 0o40755, "st_file_attributes": 0x400})()):
                    with self.assertRaisesRegex(ValueError, "redirected"):
                        builds.plain(tree)
            else:
                with self.assertRaisesRegex(ValueError, "redirected"):
                    builds.copy_builds(src, packages, ["Cli"])
                (tree / "outside").unlink()
            self.assertFalse((packages / "Cli/.lake/build").exists())

    def test_executable_name_and_open_handle_identify_the_same_seed(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp).resolve()
            source = root / "donor/Cli/.lake/build/bin/cache.exe"
            source.parent.mkdir(parents=True)
            source.write_bytes(b"copy test only")
            packages = root / "packages"
            (packages / "Cli").mkdir(parents=True)
            builds.copy_builds(root / "donor", packages, ["Cli"])
            copy = packages / "Cli/.lake/build/bin/cache.exe"
            self.assertEqual(copy.read_bytes(), source.read_bytes())
            self.assertFalse(copy.samefile(source))

    def test_seed_builds_requires_local_seed_and_fresh_destination(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp).resolve()
            base = ["--workspace", str(root), "--candidate-sha", SHA, "--run-id", "demo", "--seed-builds"]
            for mode in (["--github"], ["--github", "--seed-packages", str(root)], ["--repository", str(root)]):
                with self.assertRaisesRegex(ValueError, "--seed-builds requires"):
                    r.main(base + mode)
            donor, packages = root / "donor", root / "packages"
            for folder in (donor, packages):
                (folder / "Cli/.lake/build").mkdir(parents=True)
            with self.assertRaisesRegex(ValueError, "expected fresh"):
                builds.copy_builds(donor, packages, ["Cli"])

    def test_cache_targets_follow_the_focused_import_chain(self):
        repo = r.HERE.parents[1]
        def imports(name):
            lines = (repo / (name.replace(".", "/") + ".lean")).read_text(encoding="utf-8").splitlines()
            return [line.removeprefix("import ") for line in lines if line.startswith("import ")]
        self.assertEqual(imports(r.MODULE), ["LeanInfoTheory.Probability.FiniteChannel"])
        self.assertEqual(imports("LeanInfoTheory.Probability.FiniteChannel"), ["LeanInfoTheory.Probability.Finite"])
        self.assertEqual(imports("LeanInfoTheory.Probability.Finite"), list(r.CACHE_ROOTS))

    def test_seed_clones_only_locked_source(self):
        from unittest.mock import Mock
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp).resolve()
            donor, packages = root / "donor", root / "packages"
            source = donor / "Cli"
            source.mkdir(parents=True)
            (donor / r.PROJECT).mkdir()
            packages.mkdir()
            row = r.locked(LOCK)["Cli"]
            cmd = Mock()
            with patch.object(r, "check_checkout") as check:
                r.seed_dependencies(cmd, donor, packages, {"Cli": row})
            self.assertEqual(check.call_count, 2)
            check.assert_any_call(cmd, source, row["rev"], row["url"])
            check.assert_any_call(cmd, packages / "Cli", row["rev"], row["url"])
            cmd.run.assert_called_once_with(["git", "clone", "--no-local", "--no-checkout", "--",
                                            str(source), str(packages / "Cli")], packages)
            cmd.git.assert_any_call(packages / "Cli", "checkout", "--quiet", "--detach", row["rev"])
            cmd.git.assert_any_call(packages / "Cli", "remote", "set-url", "origin", row["url"])
            self.assertFalse((packages / r.PROJECT).exists())

    def test_failure_receipt_and_no_reuse(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp).resolve()
            (root / ".git").mkdir()
            (root / "LeanInfoTheory.lean").touch()
            args = ["--github", "--workspace", str(root), "--candidate-sha", SHA, "--run-id", "r4-test"]
            with patch.object(r.Commands, "git", return_value=b""), \
                 patch.object(r, "qualify", side_effect=ValueError("failure")), contextlib.redirect_stdout(io.StringIO()):
                self.assertEqual(r.main(args), 1)
            receipt = json.loads((root / ".lit-review/r4-test/result.json").read_bytes())
            self.assertEqual(receipt["status"], "FAIL")
            self.assertFalse(receipt["public_github_installation_verified"])
            with self.assertRaisesRegex(ValueError, "fresh"):
                r.main(args)
            with self.assertRaisesRegex(ValueError, "cannot use"):
                r.main(args + ["--seed-packages", str(root)])
            with self.assertRaisesRegex(ValueError, "run ID"):
                r.destinations(root, "../outside")


if __name__ == "__main__":
    unittest.main()
