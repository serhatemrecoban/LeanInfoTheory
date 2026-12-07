"""Compare the actual v0.3/v0.4 HTML entries, review marks, index and PDF text."""
from html.parser import HTMLParser
from pathlib import Path
import argparse
import json
import re
import subprocess

from theorem_blueprint_data import ROOT, tagged_json


class Entries(HTMLParser):
    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.rows = {}
        self.entry = None
        self.field = ""

    def handle_starttag(self, tag, attrs):
        attrs = dict(attrs)
        classes = attrs.get("class", "").split()
        if tag == "article" and "entry" in classes:
            self.entry = attrs["id"]
            if self.entry in self.rows:
                raise ValueError("Duplicate entry: " + self.entry)
            self.rows[self.entry] = {"meaning": "", "new-mark": ""}
        if self.entry and tag in ("p", "span"):
            self.field = next((key for key in self.rows[self.entry] if key in classes), "")

    def handle_data(self, text):
        if self.entry and self.field:
            self.rows[self.entry][self.field] += text

    def handle_endtag(self, tag):
        if tag in ("p", "span"):
            self.field = ""
        if tag == "article":
            self.entry = None


def inspect(site, version):
    man = tagged_json(version, "docs/current-public-api.json")
    rows = {}
    for name in man["supported_modules"]:
        page = Entries()
        page.feed((site / version / "modules" / (name + ".html")).read_text("utf-8"))
        page.close()
        expected = {d["name"] for d in man["declarations"] if d["module"] == name}
        if page.rows.keys() != expected:
            raise ValueError("Wrong coverage: " + name)
        rows.update(page.rows)
    return rows


def check(site):
    old, new = (inspect(site, v) for v in ("v0.3.0", "v0.4.0"))
    added = new.keys() - old.keys()
    config = json.loads((ROOT / "blueprint/versions/v0.4.0/review.json").read_bytes())
    marks = added if config["show_new_markers"] else set()
    label = "* New in v0.4.0"
    assert len(old) == 918 and len(added) == 69
    assert all(new[n]["meaning"] == row["meaning"] for n, row in old.items())
    assert all(data["new-mark"] == (label if n in marks else "") for n, data in new.items())
    index = (site / "v0.4.0/whats-new.html").read_text("utf-8")
    assert set(re.findall(r'href="modules/[^"#]+\.html#([^"]+)"', index)) == added
    search = (site / "v0.4.0/search-index.js").read_text("utf-8")
    rows = json.loads(search.removeprefix("window.blueprintSearchIndex=").strip().removesuffix(";"))
    assert {r[0]: r[4] for r in rows if r[2] != "Module"} == {n: r["meaning"] for n, r in new.items()}
    pdf = subprocess.check_output(["pdftotext", "-enc", "UTF-8", "-layout",
                                   str(site / "v0.4.0/blueprint.pdf"), "-"]).decode("utf-8")
    assert pdf.count(label) == len(marks) + bool(marks)  # One legend plus the marked entries.
    assert "987 public declarations" in pdf and "two reconstructions" in pdf
    print(f"Matched {len(old)} inherited statements, {len(added)} additions, {len(marks)} marks, HTML, search and PDF.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("site", type=Path)
    check(parser.parse_args().site)
