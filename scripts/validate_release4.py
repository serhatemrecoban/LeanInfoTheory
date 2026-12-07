#!/usr/bin/env python3
"""Capture the exact clean v0.4.0 candidate; never approve or publish a release."""
from __future__ import annotations

import argparse
import json
from pathlib import Path
import re
import sys

import check_development_api_compatibility as dev
import release4_state as state

ROOT = state.ROOT
legacy = dev.legacy


def require_checkpoint(point: dict, expected_commit: str) -> None:
    if (re.fullmatch("[0-9a-f]{40}", expected_commit) is None
            or point.get("kind") != "git" or point.get("clean") is not True
            or point.get("head") != expected_commit or not re.fullmatch("[0-9a-f]{40}", point["tree"])):
        raise ValueError("capture requires the specified exact clean Git commit")


def capture(expected_commit: str, output: Path, evidence: legacy.RunEvidence) -> dict:
    before = dev.exact.checkpoint(evidence, "candidate-start")
    require_checkpoint(before, expected_commit)
    state.check_historical_tag(ROOT)
    dev.exact.release_state.require_candidate_content(ROOT)
    dest = dev.exact.capture_destination(output, evidence)
    current, retention = dev.derive(evidence, deterministic=True)
    surface = retention["v0.4.0_surface_sha256"]
    after = dev.exact.checkpoint(evidence, "candidate-end")
    if current["checkpoint"] != before or before != after:
        raise ValueError("candidate commit, tree or cleanliness changed during capture")
    raw = legacy.encode(current)
    with dest.open("xb") as handle:
        handle.write(raw)
    return {"schema": "lean-info-theory.release-4-capture.v1", "outcome": "CAPTURED_UNAPPROVED",
            "checkpoint": before, "surface_sha256": surface, "artifact_sha256": legacy.sha256(raw),
            "artifact": str(dest), "retention": retention, "evidence_directory": str(evidence.path)}


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    actions = parser.add_subparsers(dest="action", required=True)
    cap = actions.add_parser("capture", help="build/export and compare all 987 declarations and boundaries")
    cap.add_argument("--expected-commit", required=True, help="full immutable 40-character Git commit")
    cap.add_argument("--output", type=Path, required=True, help="new ignored tmp/ or .lit-review/ JSON path")
    args = parser.parse_args()
    if state.publication(ROOT)["phase"] == "published-maintenance":
        parser.exit(2, "v0.4.0 is published: use validate_published.py or replay capture in the immutable tagged checkout.\n")
    evidence = legacy.RunEvidence()
    try:
        result = capture(args.expected_commit, args.output, evidence)
    except (OSError, ValueError, KeyError, TypeError, RecursionError) as error:
        evidence.write("failure.json", {"outcome": "FAIL", "diagnostic": str(error), "commands": evidence.commands})
        parser.exit(1, f"v0.4.0 candidate capture failed: {error}\n")
    evidence.write("result.json", {**result, "commands": evidence.commands})
    print(json.dumps(result, sort_keys=True))


if __name__ == "__main__":
    main()
