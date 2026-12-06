#!/usr/bin/env python3
"""Build the pinned TwoReceivers proof in a fresh exact-SHA Lake consumer (Python 3.11+)."""
import argparse
import json
import os
from pathlib import Path
import re
import sys

from receiver_build_seed import copy_builds, plain_directory
from run import (Commands, PINNED_TOOLCHAIN, check_manifest, check_origin, child_of,
                 clean_environment, manifest_packages, require, sha256)

HERE = Path(__file__).resolve().parent
PROJECT = "LeanInfoTheory"
MODULE = PROJECT + ".Shannon.LossySourceCoding"
PROOF = "TwoReceivers.lean"
FIXTURE_HASH = "0941803192b9e7d9d4bd1e642e88452e96565cf5501ca40f4768c37424a0441c"
LOCK_HASH = "392f0f382a11ec1ce0e71cf39eaef062c5a6446e02520a890e68ba6987e1ace9"
PUBLIC = "https://github.com/serhatemrecoban/LeanInfoTheory"
COMPILER = "819816b2e0a3bf405af45ae5c7af2491d8f5bee6"
# Direct mathlib imports of the focused owner via FiniteChannel -> Finite.
CACHE_ROOTS = ("Mathlib.Data.ENNReal.BigOperators", "Mathlib.Data.ENNReal.Real",
               "Mathlib.Probability.ProbabilityMassFunction.Basic",
               "Mathlib.Probability.ProbabilityMassFunction.Constructions")
THEOREM = "TwoReceivers.receiver_means"
PROBE = """import Lean
import TwoReceivers

#print axioms TwoReceivers.receiver_means
#eval do
  let sp ← Lean.getSrcSearchPath
  for mod in [`LeanInfoTheory.Shannon.LossySourceCoding, `TwoReceivers] do
    let s ← Lean.findLean sp mod
    let o ← Lean.findOLean mod
    IO.println s!"ORIGIN\\t{mod}\\t{← IO.FS.realPath s}\\t{← IO.FS.realPath o}"
"""


def configuration(url, sha):
    return (f'name = "ReceiverCheck"\nversion = "0.0.0"\nfixedToolchain = true\n'
            f'defaultTargets = ["TwoReceivers"]\n\n[leanOptions]\nrelaxedAutoImplicit = false\nwarningAsError = true\n'
            f'\n[[require]]\nname = "{PROJECT}"\n'
            f'git = {json.dumps(url)}\nrev = {json.dumps(sha)}\n\n'
            '[[lean_lib]]\nname = "TwoReceivers"\n')


def environment(work, public):
    env, _ = clean_environment(dict(os.environ))
    # Do not let a user-level URL rewrite, package override or project artifact cache
    # turn a fresh public installation into a local one. Keep normal tool discovery.
    env = {k: v for k, v in env.items() if not k.upper().startswith(("GIT_", "LAKE_", "LEAN_"))}
    env.update(GIT_CONFIG_GLOBAL=os.devnull, GIT_CONFIG_NOSYSTEM="1", GIT_TERMINAL_PROMPT="0",
               GIT_CEILING_DIRECTORIES=str(work.parent), GIT_ALLOW_PROTOCOL="https" if public else "file:https",
               LAKE_ARTIFACT_CACHE="false", MATHLIB_NO_CACHE_ON_UPDATE="1")
    env.update(GIT_CONFIG_COUNT="2", GIT_CONFIG_KEY_0="core.longpaths", GIT_CONFIG_VALUE_0="true",
               GIT_CONFIG_KEY_1="core.autocrlf", GIT_CONFIG_VALUE_1="false")
    return env


def destinations(workspace, run_id):
    workspace = workspace.resolve(strict=True)
    require((workspace / ".git").is_dir() and (workspace / "LeanInfoTheory.lean").is_file(),
            "expected the primary LeanInfoTheory checkout")
    require(re.fullmatch(r"[a-zA-Z0-9][a-zA-Z0-9_-]{0,45}", run_id), "invalid run ID")
    paths = [workspace / parent / run_id for parent in (".worktrees", ".lit-review")]
    for p in paths:
        require(p.resolve() == p and not os.path.lexists(p), f"expected fresh unredirected path: {p}")
    return paths


def locked(raw):
    require(sha256(raw) == LOCK_HASH, "expected the exact Stage 3 nine-package dependency lock")
    return manifest_packages(json.loads(raw))


def check_checkout(cmd, path, sha, url):
    require(Path(cmd.git(path, "rev-parse", "--show-toplevel").decode().strip()).resolve() == path,
            f"wrong repository root: {path}")
    cmd.clean(path, sha)
    origin = cmd.git(path, "remote", "get-url", "origin").decode().strip()
    require(origin.removesuffix(".git") == url.removesuffix(".git"), f"wrong origin for {path.name}: {origin}")


def seed_dependencies(cmd, donor, packages, rows):
    # Clone only Git source objects, never a working tree, junction, .lake output
    # or the project under test. The optional build-copy step is separate.
    for name, row in rows.items():
        require(name.casefold() != PROJECT.casefold() and re.fullmatch(r"[A-Za-z0-9_-]+", name),
                "invalid third-party seed name")
        source = donor / name
        require(source.resolve(strict=True) == source, f"redirected seed package: {name}")
        check_checkout(cmd, source, row["rev"], row["url"])
        dest = packages / name
        cmd.run(["git", "clone", "--no-local", "--no-checkout", "--", str(source), str(dest)], packages)
        cmd.git(dest, "remote", "set-url", "origin", row["url"])
        cmd.git(dest, "checkout", "--quiet", "--detach", row["rev"])
        check_checkout(cmd, dest, row["rev"], row["url"])


def verify_probe(output, own, work, source_bytes):
    rows = [line.split("\t") for line in output.decode().splitlines() if line.startswith("ORIGIN\t")]
    require(len(rows) == 2 and all(len(row) == 4 for row in rows)
            and {row[1] for row in rows} == {MODULE, "TwoReceivers"}, "missing/duplicate import origins")
    origins = {}
    for _, name, s, o in rows:
        source, olean = Path(s), Path(o)
        check_origin(name, source, olean, own if name == MODULE else work)
        data = source.read_bytes()
        require(data == source_bytes[name], f"{name}: physical source differs from expected bytes")
        origins[name] = dict(source=s, olean=o, source_sha256=sha256(data), olean_sha256=sha256(olean.read_bytes()))
    matches = re.findall(r"^'TwoReceivers\.receiver_means' depends on axioms: \[([^\]]*)\]$",
                         output.decode(), flags=re.M)
    require(len(matches) == 1, "missing/ambiguous receiver theorem axiom report")
    axioms = sorted(x.strip() for x in matches[0].split(","))
    require(axioms == sorted(["propext", "Classical.choice", "Quot.sound"]), "unexpected receiver axioms")
    return origins, axioms


def qualify(cmd, report, work, repo, sha, seed, seed_builds=False):
    require(not seed_builds or (repo and seed), "--seed-builds requires local --repository and --seed-packages")
    url = PUBLIC if repo is None else repo.as_uri()
    proof = (HERE / PROOF).read_bytes()
    require(sha256(proof) == FIXTURE_HASH, "permanent proof differs from the qualified Stage 3 fixture")
    expected_files = {PROOF: proof, "lean-toolchain": (PINNED_TOOLCHAIN + "\n").encode(),
                      "lakefile.toml": configuration(url, sha).encode()}
    for name, raw in expected_files.items():
        (work / name).write_bytes(raw)
    report.update(source_url=url, fixture_sha256=FIXTURE_HASH,
                  runner_sha256=sha256(Path(__file__).read_bytes()), helper_sha256=sha256((HERE / "run.py").read_bytes()))
    packages = work / ".lake/packages"
    packages.mkdir(parents=True)
    report["build_seed_helper_sha256"] = sha256((HERE / "receiver_build_seed.py").read_bytes())
    if repo:
        lock = cmd.git(repo, "show", sha + ":lake-manifest.json")
        expected = locked(lock)
        if seed:
            seed_dependencies(cmd, seed, packages, expected)
            if seed_builds:
                report["dependency_build_copies"] = copy_builds(seed, packages, expected)
                for name, row in expected.items():
                    check_checkout(cmd, seed / name, row["rev"], row["url"])
    own = packages / PROJECT
    require(not os.path.lexists(own), "project must be acquired by Lake")
    cmd.run(["lake", "update"], work)
    raw = (work / "lake-manifest.json").read_bytes()
    manifest = json.loads(raw)
    require(manifest["packagesDir"] == ".lake/packages" and packages.resolve() == packages,
            "unexpected consumer package directory")
    require(own.resolve() == own and (own / ".git").is_dir()
            and not (own / ".git/objects/info/alternates").exists(), "expected independent project clone")
    check_checkout(cmd, own, sha, url)
    expected = locked(cmd.git(own, "show", sha + ":lake-manifest.json"))
    pins = check_manifest(expected, manifest, sha, url)
    cmd.evidence.joinpath("resolved-lake-manifest.json").write_bytes(raw)

    def verify_packages():
        for name, row in pins.items():
            pkg = packages / name
            require(pkg.resolve() == pkg, f"redirected package: {pkg}")
            check_checkout(cmd, pkg, row["rev"], row["url"])

    verify_packages()
    require(cmd.git(own, "show", sha + ":lean-toolchain") == expected_files["lean-toolchain"], "toolchain drift")
    source = cmd.git(own, "show", sha + ":" + MODULE.replace(".", "/") + ".lean")
    fixture_path = "tests/external-consumer/" + PROOF
    included = bool(cmd.git(own, "ls-tree", sha, "--", fixture_path))
    if included:
        require(cmd.git(own, "show", sha + ":" + fixture_path) == proof, "committed fixture differs")
    report.update(tree=cmd.git(own, "rev-parse", "HEAD^{tree}").decode().strip(),
                  target_contains_fixture=included, resolved_manifest_sha256=sha256(raw),
                  packages={k: {"revision": v["rev"], "url": v["url"]} for k, v in pins.items()})
    version = cmd.run(["lake", "env", "lean", "--version"], work).decode().strip()
    require(version.startswith("Lean (version 4.33.1, ") and version.endswith(f"commit {COMPILER}, Release)"),
            f"unexpected compiler: {version}")
    headers = json.loads(cmd.run(["lake", "env", "lean", "--deps-json", PROOF], work))["imports"]
    require(len(headers) == 1 and not headers[0]["errors"], "invalid receiver import header")
    imports = [i["module"] for i in headers[0]["result"]["imports"] if i["module"] != "Init"]
    require(imports == [MODULE], f"unexpected receiver imports: {imports}")
    report["direct_imports"] = imports
    for root in (work, own):
        require(not any((root / ".lake/build").rglob("*.olean")), f"unexpected prebuilt modules: {root}")
    report["mathlib_cache_roots"] = [] if seed_builds else list(CACHE_ROOTS)
    if not seed_builds:
        cmd.run(["lake", "exe", "cache", "get", *CACHE_ROOTS], work)
        require(not any((own / ".lake/build").rglob("*.olean")) and not any((work / ".lake/build").rglob("*.olean")),
                "cache fetch supplied project or consumer oleans")
    cmd.run(["lake", "--wfail", "build", "TwoReceivers"], work)
    probe = PROBE.encode()
    (cmd.evidence / "proof-probe.lean").write_bytes(probe)
    result = cmd.run(["lake", "env", "lean", "-DwarningAsError=true", "--stdin"], work, stdin=probe)
    origins, axioms = verify_probe(result.replace(b"\r\n", b"\n"), own, work, {MODULE: source, "TwoReceivers": proof})
    verify_packages()
    for name, data in {**expected_files, "lake-manifest.json": raw}.items():
        require((work / name).read_bytes() == data, f"consumer input changed: {name}")
    report.update(compiler=version, physical_origins=origins, theorem=THEOREM, axioms=axioms,
                  public_github_installation_verified=repo is None)


def main(argv=None):
    p = argparse.ArgumentParser(description=__doc__)
    g = p.add_mutually_exclusive_group(required=True)
    g.add_argument("--repository", type=Path, help="local Git source; only committed objects are used")
    g.add_argument("--github", action="store_true", help="fresh acquisition from the canonical public repository")
    p.add_argument("--candidate-sha", required=True)
    p.add_argument("--workspace", type=Path, required=True, help="primary LeanInfoTheory checkout")
    p.add_argument("--run-id", required=True, help="fresh basename under .worktrees and .lit-review")
    p.add_argument("--seed-packages", type=Path, help="local mode only: clone nine verified third-party Git sources")
    p.add_argument("--seed-builds", action="store_true",
                   help="local --seed-packages only: copy independent third-party build trees; skip cache get")
    args = p.parse_args(argv)
    require(not args.seed_builds or (args.repository and args.seed_packages),
            "--seed-builds requires local --repository and --seed-packages")
    require(re.fullmatch("[0-9a-f]{40}", args.candidate_sha), "expected full lowercase candidate commit SHA")
    require(not (args.github and args.seed_packages), "public installation cannot use local seeds")
    repo = args.repository.resolve(strict=True) if args.repository else None
    work, evidence = destinations(args.workspace, args.run_id)
    if repo:
        require(not child_of(work, repo) or repo == args.workspace.resolve(), "consumer inside candidate checkout")
    seed = args.seed_packages.absolute() if args.seed_packages else None
    if seed:
        plain_directory(seed)
    evidence.mkdir(parents=True, exist_ok=False)
    cmd = Commands(evidence, environment(work, args.github))
    report = dict(schema="lean-info-theory.two-receivers-consumer.v1", status="FAIL",
                  candidate_sha=args.candidate_sha, acquisition="github" if args.github else "local-git",
                  work_dir=str(work), seed_packages=str(seed) if seed else None,
                  seed_builds=args.seed_builds, public_github_installation_verified=False)
    try:
        for path in (work, evidence):
            cmd.git(args.workspace.resolve(), "check-ignore", "--quiet", "--", str(path))
        work.mkdir(parents=True, exist_ok=False)
        qualify(cmd, report, work, repo, args.candidate_sha, seed, args.seed_builds)
        report["status"] = "PASS"
    except (OSError, ValueError, KeyError, TypeError) as exc:
        report["error"] = str(exc)
    finally:
        report["commands"] = cmd.records
        (evidence / "result.json").write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(f'{report["status"]}: {evidence / "result.json"}', flush=True)
    return int(report["status"] != "PASS")


if __name__ == "__main__":
    try:
        sys.exit(main())
    except (OSError, ValueError) as error:
        sys.exit(str(error))
