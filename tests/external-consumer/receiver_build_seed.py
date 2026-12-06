"""Independent byte copies of the caller-qualified third-party Lake build trees."""
import hashlib
import json
import os
from pathlib import Path
import shutil
import stat

from run import require


def plain(path):
    info = path.lstat()
    require(not stat.S_ISLNK(info.st_mode) and not (getattr(info, "st_file_attributes", 0) & 0x400),
            f"redirected seed path: {path}")
    require(stat.S_ISDIR(info.st_mode) or (stat.S_ISREG(info.st_mode) and info.st_nlink == 1),
            f"special or hard-linked seed path: {path}")
    return info


def plain_directory(path):
    require(path.absolute() == path.resolve(strict=True), f"redirected directory: {path}")
    for p in (*reversed(path.parents), path):
        require(stat.S_ISDIR(plain(p).st_mode), f"expected plain directory: {p}")


def stamp(info):
    return info.st_mode, info.st_dev, info.st_ino, info.st_size, info.st_mtime_ns


def matches_handle(info, before):
    observed = stamp(info)
    mode = before[0]
    # Windows stat infers .exe execute bits from its name; fstat has no name.
    mask = ~0o111 if os.name == "nt" else -1
    return (info.st_nlink == 1 and observed[0] & mask == mode & mask
            and observed[1:] == before[1:])


def inventory(root):
    plain_directory(root)
    items = {}

    def walk(parent):
        for path in sorted(parent.iterdir(), key=lambda p: p.name):
            name = path.name.casefold()
            require("leaninfotheory" not in name and "tworeceivers" not in name and name != ".git",
                    f"project or repository metadata in third-party build: {path}")
            info = plain(path)
            items[path.relative_to(root)] = stamp(info)
            if stat.S_ISDIR(info.st_mode):
                walk(path)

    walk(root)
    require(any(stat.S_ISREG(row[0]) for row in items.values()), f"empty dependency build: {root}")
    return items


def copy_builds(donor, packages, names):
    """Preflight every tree, then verify the donor bytes against independent destination files."""
    plain_directory(donor)
    plain_directory(packages)
    require(not (donor == packages or donor in packages.parents or packages in donor.parents),
            "donor and consumer package trees overlap")
    plans = {}
    needed = 0
    for name in names:
        require(name.isascii() and name.isalnum() and name.casefold() not in {"leaninfotheory", "tworeceivers"},
                f"not a third-party package: {name}")
        dest = packages / name
        plain_directory(dest)
        lake = dest / ".lake"
        if os.path.lexists(lake):
            plain_directory(lake)
        require(not os.path.lexists(lake / "build"), f"expected fresh dependency build destination: {dest}")
        items = inventory(donor / name / ".lake/build")
        plans[name] = items
        needed += sum(((row[3] + 4095) // 4096) * 4096 for row in items.values() if stat.S_ISREG(row[0]))
    free = shutil.disk_usage(packages).free
    require(free >= needed, f"insufficient space for dependency builds: need {needed} bytes, {free} free")

    summary = {}
    for name, items in plans.items():
        src = donor / name / ".lake/build"
        dst = packages / name / ".lake/build"
        dst.mkdir(parents=True, exist_ok=False)
        tree = hashlib.sha256()
        count = size = 0
        for rel, before in items.items():
            a, b = src / rel, dst / rel
            require(stamp(plain(a)) == before, f"seed changed after preflight: {a}")
            if stat.S_ISDIR(before[0]):
                b.mkdir()
                continue
            h = hashlib.sha256()
            with a.open("rb") as inp, b.open("xb") as out:
                require(matches_handle(os.fstat(inp.fileno()), before), f"seed changed at open: {a}")
                while block := inp.read(1024 * 1024):
                    h.update(block)
                    out.write(block)
                require(matches_handle(os.fstat(inp.fileno()), before), f"seed changed while copying: {a}")
            with b.open("rb") as copy:
                require(hashlib.file_digest(copy, "sha256").digest() == h.digest(), f"copy differs: {b}")
            require(plain(b).st_size == before[3] and not a.samefile(b), f"not an independent copy: {b}")
            b.chmod(stat.S_IMODE(before[0]))
            os.utime(b, ns=(before[4], before[4]))
            tree.update(json.dumps([rel.as_posix(), h.hexdigest()], separators=(",", ":")).encode() + b"\n")
            count += 1
            size += before[3]
        require(inventory(src) == items, f"donor build inventory changed: {src}")
        summary[name] = {"files": count, "bytes": size, "path_content_sha256": tree.hexdigest()}
    return summary
