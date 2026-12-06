"""Read-only, pinned historical inputs to the publication-off v0.4 rehearsal."""
from __future__ import annotations

import hashlib
from pathlib import Path, PurePosixPath
import shutil
import tarfile
import tempfile
from urllib.request import urlopen
import zipfile

import release3_pages as previous
import stage_website as stage


def pins() -> dict:
    return stage.strict_object(stage.ROOT / "docs/compatibility/v0.3.0-promotion.json")


def promoted_receipt(raw: bytes) -> dict:
    pin = pins()
    if previous.digest(raw) != pin["receipt_sha256"]:
        raise ValueError("expected the pinned promoted v0.3.0 receipt, not a local candidate receipt")
    value = stage.strict_json(raw)
    if (value["source"] != pin["release_commit"] or value["schema"] != previous.SCHEMA
            or value["purpose"] != "candidate"):
        raise ValueError("unexpected historical producer or purpose")
    return value


def historical_inputs(history: Path, hosted: Path):
    history = previous.filesystem_path(history)
    hosted = previous.filesystem_path(hosted)
    receipt_path = stage.require_unredirected_components(hosted / "receipt.json", label="promoted receipt")
    receipt = promoted_receipt(receipt_path.read_bytes())
    yield (previous.MAIN, "docs/v0.1.0/", history / previous.MAIN / "docs/v0.1.0",
           previous.publication.HISTORICAL_DIGEST)
    yield previous.V02, "", history / previous.V02, previous.V02_SITE
    yield previous.API, "", hosted / previous.API, receipt["sites"][previous.API]["sha256"]


def verify_history(history: Path, hosted: Path) -> dict:
    result = {}
    for host, prefix, source, sha in historical_inputs(history, hosted):
        files = size = 0
        for _, raw in previous.historical_files(source, sha):
            files += 1
            size += len(raw)
        result[host + "/" + prefix] = dict(sha256=sha, files=files, bytes=size)
    return result


def unpack_api(stream, destination: Path, pin: dict) -> None:
    stream.seek(0)
    if hashlib.file_digest(stream, "sha256").hexdigest() != pin["zip_sha256"]:
        raise ValueError("wrong promoted v0.3.0 API ZIP")
    with zipfile.ZipFile(stream) as bundle:
        if bundle.namelist() != ["artifact.tar"]:
            raise ValueError("unexpected promoted ZIP inventory")
        with bundle.open("artifact.tar") as tar:
            if hashlib.file_digest(tar, "sha256").hexdigest() != pin["tar_sha256"]:
                raise ValueError("wrong promoted v0.3.0 API TAR")
        with bundle.open("artifact.tar") as tar, tarfile.open(fileobj=tar, mode="r|") as entries:
            for member in entries:
                name = member.name.removeprefix("./")
                path = PurePosixPath(name)
                if (not member.isfile() or not path.parts or path.is_absolute() or ".." in path.parts
                        or name != path.as_posix() or "\\" in name or ":" in name):
                    raise ValueError("unexpected promoted archive member: " + member.name)
                target = destination / name
                target.parent.mkdir(parents=True, exist_ok=True)
                with entries.extractfile(member) as src, target.open("xb") as out:
                    shutil.copyfileobj(src, out)


def restore(output: Path) -> None:
    """Acquire immutable ZIPs only. Never read today's site or write to any host."""
    dest = previous.filesystem_path(output)
    if dest.exists():
        raise ValueError("history restoration requires a fresh output directory")
    dest.parent.mkdir(exist_ok=True, parents=True)
    with tempfile.TemporaryDirectory(dir=dest.parent) as temporary:
        scratch = Path(temporary)
        sites = scratch / "sites"
        docs = sites / previous.MAIN / "docs"
        docs.mkdir(parents=True)
        previous.recover_bundle("main", scratch).rename(docs / "v0.1.0")
        previous.recover_bundle("api", scratch).rename(sites / previous.V02)
        pin = pins()
        base = (f"https://raw.githubusercontent.com/{previous.r3.API_REPOSITORY}/"
                f"{pin['bundles_revision']}/packages/v0.3.0")
        with urlopen(base + "/receipt.json", timeout=90) as response:
            receipt = response.read()
        promoted_receipt(receipt)
        (sites / "receipt.json").write_bytes(receipt)
        with tempfile.TemporaryFile(dir=scratch) as stream:
            with urlopen(base + "/api.zip", timeout=90) as response:
                shutil.copyfileobj(response, stream)
            unpack_api(stream, sites / previous.API, pin["archives"]["api"])
        verify_history(sites, sites)
        sites.rename(dest)
