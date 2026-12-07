"""Bind the published v0.4.0 archive and compiled reference to their immutable source."""
from __future__ import annotations

from hashlib import sha256
from pathlib import Path
import subprocess

import release3_state as r3
from release_state import require_file, strict_json

ROOT = Path(__file__).resolve().parents[1]
TAG = "v0.4.0"
STATE_PATH = "docs/compatibility/v0.4.0-candidate-state.json"
STATE_SHA256 = "fd49003996eb18611f2442ed8a0ce8a2c8c1df972cafff3a5b908a7a359b484f"
IDENTITY_SCHEMA = "lean-info-theory.release-4-metadata-identity.v1"
PUBLICATION = "docs/compatibility/v0.4.0-publication.json"
PUBLICATION_SHA256 = "b911498a909d9cdc25b2abb51e0c762e77baa02279fa61f9e2afbfc98b209e64"
CONTRACT = "docs/compatibility/v0.4.0-compiled-contract.json"
CITATION_SHA256 = "5328f26a4ee72c8cc13eb5183b568485af58e42a908f58cddaf0f5bb82ec555c"
SURFACE_FIELDS = ("manifest", "manifest_sha256", "declarations", "declaration_count",
                  "boundaries", "expected_boundaries")
VALIDATION_INPUTS = (STATE_PATH, "scripts/release4_state.py", "scripts/validate_release4.py",
                     "scripts/test_release4_state.py", "scripts/check_development_api_compatibility.py")
PINS = {
    "lakefile.toml": "b36f2b2be09bdfccd7038f0044b616567587e915f9086fbb5a0491ff2a5580b9",
    "CITATION.cff": "6b42989e44716b30ec76446e88d48701d175436b9cf64a3f1e9574490b5da3ef",
    "lean-toolchain": "3aac669c7a910ec2389f4e4f921b605adf6ebf2d1e0c9b9cd0be4d33f3f5db71",
    "lake-manifest.json": "392f0f382a11ec1ce0e71cf39eaef062c5a6446e02520a890e68ba6987e1ace9",
    "docs/current-public-api.json": "c7ce717bfb378180f8e9f0a8ac5578e129905b2bda8f49332fa73b5a98c1e713",
    "docs/compatibility/current-api-policy.json": "9a120c51342601108a55b464e0d54216bb4dda3dbfca199b56cf65f811611c8c",
    r3.STATE_PATH: "fba89f4e195c442d428fb597297bfbd9d3a6ea6ae23a2ca626a93f213d2c8aa0",
    "docs/compatibility/v0.3.0-promotion.json": "099c686a50d3cfe1671328427917c6733dc4491ecf1eb37ac99c4ee014dbd12c",
    **r3.V02_REFERENCE,
}


def selected(root: Path) -> bool:
    # An incomplete candidate must not silently select the published v0.3 path.
    return any((root / name).exists() or (root / name).is_symlink()
               for name in (STATE_PATH, "scripts/validate_release4.py"))


def load_state(root: Path = ROOT) -> dict:
    raw = require_file(root, STATE_PATH).read_bytes()
    if sha256(raw).hexdigest() != STATE_SHA256:
        raise ValueError("v0.4.0 candidate state differs from the dated Stage 3 reference")
    return strict_json(raw)


def check_metadata(root: Path = ROOT) -> dict:
    state = load_state(root)
    published = publication(root)
    for name, digest in PINS.items():
        # Growth is checked against the compiled release and the reviewed current
        # policy; do not freeze those two development files at their tag bytes.
        if name in ("docs/current-public-api.json", "docs/compatibility/current-api-policy.json"):
            continue
        if name == "CITATION.cff":
            digest = CITATION_SHA256
        if sha256(require_file(root, name).read_bytes()).hexdigest() != digest:
            raise ValueError(f"v0.4.0 candidate input differs: {name}")
    if any((root / name).exists() or (root / name).is_symlink()
           for name in ("lakefile.lean", ".zenodo.json", "NOTICE")):
        raise ValueError("unexpected alternate package or publication metadata")
    return {**state, "phase": "published-maintenance", "version_doi": published["doi"]}


def publication(root: Path) -> dict:
    raw = require_file(root, PUBLICATION).read_bytes()
    if sha256(raw).hexdigest() != PUBLICATION_SHA256:
        raise ValueError("v0.4.0 publication record differs")
    return strict_json(raw)


def released_contract(root: Path) -> dict:
    from compatibility.candidate_contract import validate_contract
    record = publication(root)
    raw = require_file(root, CONTRACT).read_bytes()
    if sha256(raw).hexdigest() != record["compiled_contract_sha256"]:
        raise ValueError("v0.4.0 compiled reference differs from the two qualified captures")
    contract = validate_contract(strict_json(raw))
    if contract["checkpoint"] != {"kind": "git", "clean": True, "head": record["source"], "tree": record["tree"]}:
        raise ValueError("v0.4.0 capture is not the released Git tree")
    verify_surface(contract, load_state(root)["stage3"])
    return contract


def historical_tag_inputs(root: Path) -> tuple[bytes, bytes]:
    """Project verified v0.4 bytes back to the DOI-free v0.3 tag, not a live v0.3 CFF."""
    check_metadata(root)
    citation = require_file(root, "CITATION.cff").read_bytes()
    record = publication(root)
    def git(*args):
        return subprocess.check_output(["git", *args], cwd=root)
    ref = "refs/tags/" + TAG
    for kind, field in (("tag", "annotated_tag"), ("commit", "source"), ("tree", "tree")):
        if git("rev-parse", ref + "^{" + kind + "}").decode().strip() != record[field]:
            raise ValueError("v0.4.0 tag does not match its verified archive")
    git("merge-base", "--is-ancestor", record["source"], "HEAD")
    tagged = git("show", ref + ":CITATION.cff")
    added = ('doi: "' + record["doi"] + '"\n').encode()
    if sha256(tagged).hexdigest() != PINS["CITATION.cff"] or citation != tagged.replace(b"authors:\n", added + b"authors:\n"):
        raise ValueError("maintained citation differs from the DOI-only change to the tag")
    citation = tagged
    package = require_file(root, "lakefile.toml").read_bytes()
    return (citation.replace(b'version: "0.4.0"', b'version: "0.3.0"')
            .replace(b"date-released: 2026-12-07", b"date-released: 2026-11-26"),
            package.replace(b'version = "0.4.0"', b'version = "0.3.0"'))


def check_historical_tag(root: Path) -> dict:
    citation, package = historical_tag_inputs(root)
    historical = r3.load_state(root)
    archive = historical["archive"]
    r3.check_tag(root, historical["release_date"], archive["tag_object"], archive["source_commit"],
                 citation, package, tree=archive["git_tree"])
    return historical


def identity_projection(identity: dict) -> dict:
    expected = {"schema": IDENTITY_SCHEMA, "phase": "candidate", "target_version": TAG[1:],
                "package_version": TAG[1:], "release_date": "2026-12-07", "publishable": False,
                "api_url": "https://serhatemrecoban.github.io/LeanInfoTheory-API-v0.4.0/v0.4.0/",
                "entry_route": "/LeanInfoTheory/docs/v0.4.0/", "state_sha256": STATE_SHA256,
                "citation_sha256": PINS["CITATION.cff"], "lakefile_sha256": PINS["lakefile.toml"],
                "lock_sha256": PINS["lake-manifest.json"]}
    if identity.get("phase") == "published-maintenance":
        expected.update(phase="published-maintenance", state_sha256=PUBLICATION_SHA256, citation_sha256=CITATION_SHA256)
    if identity != expected or identity.get("publishable") is not False:
        raise ValueError("v0.4.0 candidate producer metadata differs")
    return expected


def contract_identity(root: Path) -> dict:
    state = check_metadata(root)
    return identity_projection({
        **{k: state[k] for k in ("phase", "target_version", "release_date", "api_url",
                                 "entry_route", "publishable")},
        "schema": IDENTITY_SCHEMA, "package_version": state["target_version"],
        "state_sha256": PUBLICATION_SHA256, "citation_sha256": CITATION_SHA256,
        "lakefile_sha256": PINS["lakefile.toml"], "lock_sha256": PINS["lake-manifest.json"],
    })


def verify_current(root: Path, compiled: dict, retention: dict) -> str:
    """Check the Stage 3 canonical surface of the freshly exported native contract."""
    from check_public_api_compatibility import encode

    reference = load_state(root)["stage3"]
    if compiled["release_identity"] != contract_identity(root):
        raise ValueError("compiled capture has the wrong release metadata")
    if ([retention[f"v0.{n}.0_retained"] for n in (1, 2, 3)] != reference["historical_retention"]
            or retention["outcome"] != "PASS"):
        raise ValueError("v0.4.0 requires independent retention of all three historical contracts")
    producer = compiled["producer"]
    lock = strict_json(require_file(root, "lake-manifest.json").read_bytes())
    pins = {p["name"]: p["rev"] for p in lock["packages"]}
    if len(pins) != 9 or producer["dependencies"] != pins:
        raise ValueError("effective dependencies differ from the nine Stage 3 pins")
    surface_digest = verify_surface(compiled, reference)
    sources = {p: h for p, h in producer["files"].items()
               if (p == "LeanInfoTheory.lean" or p.startswith("LeanInfoTheory/")) and p.endswith(".lean")}
    if sha256(encode(sources)).hexdigest() != reference["project_lean_sources_sha256"]:
        raise ValueError("project Lean sources differ from Stage 3")
    return surface_digest


def verify_surface(compiled: dict, reference: dict) -> str:
    from check_public_api_compatibility import encode

    bounds = compiled["boundaries"]
    counts = (compiled["declaration_count"], len(bounds["supported_modules"]),
              len(bounds["root_exports"]), len(bounds["simp"]))
    if counts != tuple(reference[k] for k in ("declarations", "modules", "root_exports", "simp")):
        raise ValueError("v0.4.0 candidate surface counts differ")
    surface = {k: compiled[k] for k in SURFACE_FIELDS}
    digest = sha256(encode(surface)).hexdigest()
    if digest != reference["surface_sha256"]:
        raise ValueError(f"fresh compiled surface differs from Stage 3: {digest}")
    return digest
