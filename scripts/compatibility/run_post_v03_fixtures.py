#!/usr/bin/env python3
"""Exercise additive development and exact publication against the same v0.3 fixtures."""

from __future__ import annotations

import argparse
from pathlib import Path
import re
import sys

import run_development_fixtures as fixtures
import release3_state as r3
import candidate_contract as candidate

growth = fixtures.growth
check = fixtures.check
ROOT = fixtures.ROOT
FROZEN = (*fixtures.FROZEN, r3.CONTRACT_PATH, r3.APPROVAL_PATH)
TOOLING = ("scripts/validate_published.py", "scripts/validate_development.py",
           "scripts/check_development_api_compatibility.py", "scripts/compatibility/run_development_fixtures.py",
           "scripts/compatibility/run_post_v03_fixtures.py")
OWNER = "LeanInfoTheory/Shannon/TypeClassProbability.lean"
TARGET = "iid_toOuterMeasure_typeClass_eq_zero_of_not_support_subset"
QUALIFIED = "LeanInfoTheory.Shannon." + TARGET
PUBLISHED = [sys.executable, "-B", "scripts/validate_published.py"]


def release_commit(source: Path) -> str:
    archive = r3.load_state(source)["archive"]
    for ref, key in ((r3.TAG, "tag_object"), (r3.TAG + "^{commit}", "source_commit")):
        check.require(fixtures.git(source, "rev-parse", ref).decode().strip() == archive[key],
                      "published v0.3.0 tag or source mismatch")
    return archive["source_commit"]


def split_theorem(text: str) -> tuple[str, str, str]:
    start = text.index("omit [MeasurableSpace A] [MeasurableSingletonClass A] in\n"
                       "/-- A type class has zero iid probability")
    end = text.index("\nend LeanInfoTheory.Shannon", start)
    theorem = text[start:end]
    check.require(theorem.count("theorem ") == 1 and "theorem " + TARGET + "\n" in theorem,
                  "v0.3.0 mutation anchor changed")
    return text[:start], theorem, text[end:]


def signature(source: Path, out: Path) -> None:
    path = source / OWNER
    original = path.read_bytes()
    before, theorem, after = split_theorem(original.decode("utf-8"))
    renamed, count = re.subn(r"\bh\b", "hOutside", theorem)
    check.require(count == 2, "expected the public binder and exactly one proof use")
    path.write_bytes((before + renamed + after).encode("utf-8"))
    try:
        fixtures.run(["lake", "--wfail", "build", "LeanInfoTheory.Examples.TypeClassProbability",
                      "LeanInfoTheory.Examples.TypeClassProbabilityInterface", "LeanInfoTheory.Shannon"],
                     source, out, "mutated-consumers")
        result = fixtures.run_gate(source, out, "mutation-918", fixtures.DEV, 1)
        reason = result["diagnostic"]
        check.require(reason.startswith("V03_RETAINED: CANDIDATE_TYPE: " + QUALIFIED + " at type") and
                      '"h"' in reason and '"hOutside"' in reason, "wrong signature refusal: " + reason)
        evidence = Path(result["evidence_directory"])
        exported = (evidence / "candidate-types.stdout").read_bytes()
        manifest = check.strict_json((evidence / "current-manifest.json").read_bytes())
        records = candidate.validate_export(exported, manifest)
        # Each independent type comparison below takes precisely the bytes from the failing run.
        by_name = {entry["name"]: entry for entry in records}
        fixtures.mutation.unchanged_historical(records)
        v02, _, _ = candidate.load_approved_snapshot(source)
        candidate.compare_declarations(v02["declarations"], [by_name[e["name"]] for e in v02["declarations"]])
        v03, _, _ = candidate.load_release3_snapshot(source)
        changed = [entry["name"] for entry in v03["declarations"] if by_name[entry["name"]] != entry]
        check.require((len(v02["declarations"]), len(records), changed) == (811, 918, [QUALIFIED]),
                      "signature fixture must change only one released record")
        fixtures.write(out / "signature.json", {"retained_type_pass": [601, 811], "rejected": 918,
                       "declaration": QUALIFIED, "diagnostic": reason,
                       "evidence": str(evidence), "export_sha256": check.sha256(exported)})
    finally:
        path.write_bytes(original)


def boundary_refusals(source: Path, out: Path) -> None:
    for case, relative in (("deleted", OWNER), ("retained_simp_added", growth.OWNER),
                           ("extra_root_alias", "LeanInfoTheory/InformationMeasures.lean")):
        path = source / relative
        original = path.read_bytes()
        manifest = source / growth.GENERATED[0]
        original_manifest = manifest.read_bytes()
        try:
            if case == "deleted":
                before, _, after = split_theorem(original.decode("utf-8"))
                path.write_bytes((before + after).encode("utf-8"))
                fixtures.run([sys.executable, "-B", growth.GENERATORS[0]], source, out, "deletion-manifest")
                expected = QUALIFIED
            else:
                _, expected = growth.previous.mutate(case, source)
            result = fixtures.run_gate(source, out, case, fixtures.DEV, 1)
            diagnostic = result["diagnostic"]
            check.require(expected in diagnostic and
                          (case != "deleted" or ("V03_RETAINED" in diagnostic and "lost" in diagnostic)),
                          "incorrect " + case + " refusal: " + diagnostic)
            if case != "deleted":
                check.require(growth.previous.DIAGNOSTIC_SUBJECTS[case] in diagnostic,
                              "incorrect " + case + " subject: " + diagnostic)
        finally:
            path.write_bytes(original)
            manifest.write_bytes(original_manifest)


def run_checks(out: Path, group: str) -> None:
    source = out / "s"
    prepared = check.strict_json((out / "prepared.json").read_bytes())
    release = release_commit(source)
    check.require(source.resolve() == source and str(source) == prepared["source"] and
                  prepared["release"] == release and
                  Path(fixtures.git(source, "rev-parse", "--show-toplevel").decode().strip()).resolve() == source
                  and fixtures.git(source, "rev-parse", "HEAD").decode().strip() == prepared["head"] and
                  (source / ".lake/packages").resolve() == Path(prepared["shared_packages"]),
                  "fixture checkout, tag or dependency location changed")
    with (out / "checks-started").open("x"):
        pass
    fixtures.check_release_bytes(source, release=release, frozen=FROZEN)
    for rel in TOOLING:
        path = ROOT / rel
        check.require(path.resolve() == path and path.is_file(), "redirected or missing tooling: " + rel)
        (source / rel).write_bytes(path.read_bytes())
    tools = growth.hashes(source, TOOLING)
    fixtures.write(out / "tools.json", tools)
    baseline_commit = fixtures.commit(source, "Local fixture: released v0.3.0 surface and validation",
                                      allow_empty=True)
    frozen = growth.hashes(source, FROZEN)
    if group in ("all", "retention"):
        signature(source, out)
        boundary_refusals(source, out)
        fixtures.check_release_bytes(source, release=release, frozen=FROZEN)
        check.require(not fixtures.git(source, "status", "--porcelain") and
                      tools == growth.hashes(ROOT, TOOLING), "retention fixture or tooling changed")
        fixtures.write(out / "retention.json", {"outcome": "PASS", "release": release,
                       "baseline": baseline_commit, "frozen": frozen, "tooling": tools})
    if group == "retention":
        return
    baseline = check.strict_json((source / growth.GENERATED[0]).read_bytes())
    old_policy = check.strict_json((source / growth.POLICY).read_bytes())
    reason = growth.add_module(source, approved=True)
    growth.generate_twice(source, out)
    growth.check_growth_inventory(source, baseline, "approved_module")
    positive = fixtures.commit(source, "Local fixture: documented and approved addition after v0.3.0")
    result = fixtures.run_gate(source, out, "approved-growth", fixtures.DEV, 0)
    check.require((result["v0.1.0_retained"], result["v0.2.0_retained"], result["v0.3.0_retained"],
                   result["current_declarations"], result["added_names_since_v0.3.0"]) ==
                  (601, 811, 918, 919, [growth.NEW_NAME]) and result["checkpoint"]["head"] == positive and
                  result["checkpoint"]["clean"], "wrong counts, addition, or clean checkpoint")
    fixtures.consumers(source, out)
    fixtures.check_approval_omissions(source, out, old_policy, reason)
    check.require(not fixtures.git(source, "status", "--porcelain"), "approval fixtures not restored")
    fixtures.run(PUBLISHED, source, out, "published-growth", expected=1)
    text = growth.output_text(out, "published-growth")
    check.require("CANDIDATE_INVENTORY: retained names/order changed" in text,
                  "publication must reject the actual extra compiled declaration")
    fixtures.run([sys.executable, "-B", "scripts/validate_development.py"], source, out, "development-growth")
    check.require(not fixtures.git(source, "status", "--porcelain") and
                  fixtures.git(source, "rev-parse", "HEAD").decode().strip() == positive and
                  growth.hashes(source, FROZEN) == frozen and tools == growth.hashes(ROOT, TOOLING),
                  "checkout, frozen artifacts or tested tooling changed")
    fixtures.write(out / "result.json", {"outcome": "PASS", "release": release, "baseline": baseline_commit,
                   "positive": positive, "development_count": 919, "published_refused": growth.NEW_NAME,
                   "frozen": frozen, "tooling": tools})


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=("prepare", "check"))
    parser.add_argument("directory", type=Path, help="ignored tmp/gq-* directory (new for prepare)")
    parser.add_argument("--cache-root", type=Path, default=ROOT,
                        help="checkout with a built library and the same pinned dependencies")
    parser.add_argument("--group", choices=("all", "retention", "growth"), default="all",
                        help="check one group in a separately prepared private checkout")
    args = parser.parse_args()
    if (ROOT / "scripts/validate_release4.py").exists() or (ROOT / "docs/compatibility/v0.4.0-candidate-state.json").exists():
        parser.error("replay from the historical v0.3 development checkout, not the v0.4 candidate; "
                     "see docs/compatibility/v0.4.0-candidate.md#historical-growth-fixture")
    out = fixtures.fixture_directory(args.directory)
    if args.action == "prepare":
        fixtures.prepare(out, release=release_commit(ROOT), cache_root=args.cache_root.resolve())
    else:
        run_checks(out, args.group)


if __name__ == "__main__":
    main()
