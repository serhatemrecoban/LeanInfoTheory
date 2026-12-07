#!/usr/bin/env python3
"""Generate the static module-level blueprint page from Lean imports.

This is intentionally modest: it parses local `import` lines, computes the
current LeanInfoTheory module dependency map, and emits website artifacts. It
does not try to generate theorem-level dependencies or declaration
documentation.
"""

from __future__ import annotations

import argparse
import html
import json
from dataclasses import dataclass
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
LEAN_ROOT = ROOT / "LeanInfoTheory"
ROOT_MODULE_FILE = ROOT / "LeanInfoTheory.lean"
OUTPUT_DIR = ROOT / "home_page" / "blueprint"
HTML_OUTPUT = OUTPUT_DIR / "dep_graph_document.html"
JSON_OUTPUT = OUTPUT_DIR / "module_graph.json"


MODULE_SUMMARIES = {
    "LeanInfoTheory": "Lightweight public root import for finite PMF and Shannon APIs.",
    "LeanInfoTheory.Basic": "Non-stable development anchor for project metadata and roadmap vocabulary.",
    "LeanInfoTheory.Probability.Finite": "Finite PMF real-mass, finite-bind, support, and pointwise PMF.map bridge lemmas.",
    "LeanInfoTheory.Probability.FiniteChannel": "Type-generic PMF channel constructions and their elementary laws.",
    "LeanInfoTheory.Probability.FiniteMixture": "Binary PMF mixtures with NNReal weights and exact endpoint laws; general finite selectors use PMF.bind.",
    "LeanInfoTheory.Probability.Coupling": "Generic coupling interface, coordinate transport and lifting through supported channel couplings, finite coupling inequality and an actual common-mass PMF attaining total variation.",
    "LeanInfoTheory.Probability.TotalVariation": "Half-L1 total variation of finite PMFs, core laws, attained events, overlap and residual masses, disjoint support, sharp bounded tests, and map/common-channel contraction.",
    "LeanInfoTheory.Shannon.BinaryEntropy": "Boolean-PMF entropy bridge to mathlib's Real.binEntropy.",
    "LeanInfoTheory.Shannon.ChannelCode": "Deterministic block channel codes, actual uniform-message sampling laws and average error, with collisions and singleton/zero-length boundaries.",
    "LeanInfoTheory.Shannon.ChannelCoding": "Actual-law Markov data processing and finite Fano-capacity converses, with positive-length rate and error forms in nats.",
    "LeanInfoTheory.Shannon.ChannelCodingAsymptotic": "Vanishing-error rate caps and real limsup bounds with derived boundedness; eventual quantitative positive-error obstructions and infinitely-often fixed-gap nonvanishing for arbitrary rates.",
    "LeanInfoTheory.Shannon.Continuity": "Exact and upper-budget total-variation entropy continuity in nats, with a capped monotone scalar bound and derived conditional-entropy and mutual-information bounds using each whole-alphabet size.",
    "LeanInfoTheory.Shannon.Entropy": "Finite Shannon entropy, entropy of finite-valued random variables, and first entropy invariance theorems.",
    "LeanInfoTheory.Shannon.EntropyBounds": "Sharp alphabet/support entropy bounds and their uniform-law equality cases.",
    "LeanInfoTheory.Shannon.EntropyConcavity": "Finite-selector entropy concavity and its binary interior-weight equality characterization, proved directly by Jensen.",
    "LeanInfoTheory.Shannon.Fano": "Deterministic decoding error, exact and weak finite Fano inequalities, and converse-facing corollaries.",
    "LeanInfoTheory.Shannon.FiniteFamily": "Dependent finite-family laws, finite marginals, family entropy/MI/CMI algebra, pair/triple bridges, and binary/ordered entropy, MI, and conditional-MI chain rules.",
    "LeanInfoTheory.Shannon.InfoMeasures": "Marginals, conditional entropy, mutual information, conditional mutual information, orientation lemmas, and the auxiliary-variable information decomposition.",
    "LeanInfoTheory.Shannon.LogSum": "Zero-safe finite EReal log-sum inequality and equality with guarded Real corollaries.",
    "LeanInfoTheory.Shannon.Units": "Opt-in scalar conversion from canonical nats to arbitrary valid logarithm bases and bits.",
    "LeanInfoTheory.Shannon": "Import-only umbrella for the complete supported finite information-theory stack.",
    "LeanInfoTheory.Shannon.SemanticBridge": "Import-only aggregate for finite semantic, KL, convexity, conditional-KL, independence, Pinsker, quantitative independence, Markov, sufficiency, data-processing, recovery, and finite-family bridges.",
    "LeanInfoTheory.Shannon.SemanticBridge.Entropy": "Expected-self-information semantics for finite entropy.",
    "LeanInfoTheory.Shannon.SemanticBridge.Product": "Independent-product PMFs, product-measure semantics, support formulas, and absolute-continuity facts.",
    "LeanInfoTheory.Shannon.SemanticBridge.FiniteSums": "Finite real-sum rewrites and mutual-information log-ratio formulas.",
    "LeanInfoTheory.Shannon.SemanticBridge.Conditional": "Finite conditional-law API and expected conditional entropy / conditional mutual-information formulas.",
    "LeanInfoTheory.Shannon.SemanticBridge.ConditionalKL": "Common-base channel conditional KL, finite weighted semantics, joint KL chain rule, and support-guarded Real forms.",
    "LeanInfoTheory.Shannon.SemanticBridge.Convexity": "Finite-selector KL joint convexity, binary KL equality, and mutual-information input-law concavity and channel convexity.",
    "LeanInfoTheory.Shannon.SemanticBridge.FiniteFamily": "Finite-family Shannon inequalities, including submodularity and n-way subadditivity.",
    "LeanInfoTheory.Shannon.SemanticBridge.FiniteFamilyIndependence": "Dependent-family mutual independence, restriction and pair laws, and n-way entropy-additivity equality characterizations.",
    "LeanInfoTheory.Shannon.SemanticBridge.KL": "PMF support/KL finiteness and equality, uniform-reference identities, and MI/CMI KL bridges.",
    "LeanInfoTheory.Shannon.SemanticBridge.Pinsker": "Finite-PMF Pinsker in nats: canonical ENNReal KL, guarded Real forms, and quantitative independence from mutual information.",
    "LeanInfoTheory.Shannon.SemanticBridge.Independence": "PMF-first ordinary/conditional independence, arbitrary-type deterministic postprocessing, zero MI/CMI, and entropy equality cases.",
    "LeanInfoTheory.Shannon.SemanticBridge.Markov": "Finite Markov characterizations, channel factorization, information loss, and mutual-information data processing.",
    "LeanInfoTheory.Shannon.SemanticBridge.Gluing": "A Markov triple with both prescribed pair marginals, using a common middle law and only a finite final alphabet; witness selection remains private.",
    "LeanInfoTheory.Shannon.SemanticBridge.Sufficiency": "Fixed-prior and model-family sufficiency, common recovery, and full-support/all-prior characterizations.",
    "LeanInfoTheory.Shannon.SemanticBridge.DataProcessing": "Finite channel posteriors, supported sufficiency, KL data processing and equality, and entropy-growth consequences.",
    "LeanInfoTheory.Shannon.SemanticBridge.Sufficiency.KL": "Pairwise KL preservation and guarded equality characterizations through common exact recovery.",
    "LeanInfoTheory.Shannon.SemanticBridge.Theorems": "User-facing semantic nonnegativity, chain rules, deterministic processing, and information inequalities.",
    "LeanInfoTheory.InformationMeasures": "Convenience re-export for the finite information-measure API.",
    "LeanInfoTheory.Examples": "Non-stable aggregate for maintained conditional-KL, convexity, coupling, finite-family, independence-processing, information-decomposition, support-sensitive, total-variation, Markov, channel, sufficiency, Fano, and units regression consumers.",
    "LeanInfoTheory.Examples.CommonCause": "Noisy binary common-cause example for conditional independence and Markov factorization.",
    "LeanInfoTheory.Examples.ChannelCode": "Private focused-import channel-code consumers for actual marginals and error, unequal encoder fibers and singleton/zero/one-length boundaries.",
    "LeanInfoTheory.Examples.ChannelCoding": "Private finite channel-coding consumers for colliding correlated inputs and boundaries, plus actual one-letter noiseless, input-independent, BSC and BEC errors consuming the public bound and standard capacities.",
    "LeanInfoTheory.Examples.ChannelCodingAsymptotic": "Private same-family sampling, error, information, finite-bound and limit composition for nonconvergent lossless rates, retaining positive-capacity obstructions and unbounded intermittent spikes without an eventual error floor.",
    "LeanInfoTheory.Examples.ConditionalKL": "Private maintained regressions for common-base conditional KL across null, active, finite, infinite, and guarded Real cases.",
    "LeanInfoTheory.Examples.Continuity": "Private focused-import continuity consumers for exact distances, capped budgets, sparse joint laws, changing marginals and mixed thresholds, degeneracy, swapped conditioning and arbitrary-source finite-valued RVs.",
    "LeanInfoTheory.Examples.Convexity": "Private maintained regressions for finite log-sum, mixtures, entropy concavity, KL convexity, and mutual-information input-law concavity and channel convexity.",
    "LeanInfoTheory.Examples.Coupling": "Private focused-import consumers for elementary couplings, the coupling inequality, actual constructor marginals and exact disagreement, including attained optimality, swapped, equal, disjoint, sparse, asymmetric and degenerate laws, plus strict fair-Boolean comparison.",
    "LeanInfoTheory.Examples.CouplingFano": "Private consumers applying existing Fano to the actual maximal coupling and its coordinate swap with exact TV error, ordered marginals and equal/subsingleton endpoints, plus independent-product rectangle and measure interoperability.",
    "LeanInfoTheory.Examples.CouplingTransport": "Private consumers for heterogeneous coordinate transport, unsupported channel rows and weighted maximal-coupling contraction, with guarded real event values and degenerate cases.",
    "LeanInfoTheory.Examples.CouplingGluing": "Private consumers retaining both pair laws and endpoints of the public gluing witness, varying conditional rows, whole-law null-fiber invariance and failure of endpoint maximality.",
    "LeanInfoTheory.Examples.Fano": "Perfect-decoder, singleton-source, and nonzero-error examples for the finite Fano API.",
    "LeanInfoTheory.Examples.FiniteFamily": "Homogeneous and dependent-alphabet finite-family examples covering conditional-MI chains, product laws, and pairwise-but-not-mutual independence.",
    "LeanInfoTheory.Examples.IndependenceProcessing": "Private arbitrary-PMF consumers for non-injective and constant independence postprocessing, infinite types, symmetry, and finite zero mutual information.",
    "LeanInfoTheory.Examples.InformationDecomposition": "Private lightweight consumers for the auxiliary-variable MI decomposition, algebraic zero terms, singleton variables, and sparse joint laws.",
    "LeanInfoTheory.Examples.KLTop": "Disjoint-support PMF example exposing the infinite-KL toReal zero trap.",
    "LeanInfoTheory.Examples.Pinsker": "Private Pinsker consumers for Boolean boundaries, positive tied-event reduction, sparse finite KL, event budgets and singular counterexamples.",
    "LeanInfoTheory.Examples.QuantitativeIndependence": "Private mutual-information budget, event, unit-interval and signed-test bounds, arbitrary source-law pushforwards, and exact sparse-joint consumers.",
    "LeanInfoTheory.Examples.SufficientStatistics": "Finite sufficient-statistics examples covering noninjective sufficiency, constant-statistic failure, and recovery/posterior/KL boundaries.",
    "LeanInfoTheory.Examples.SupportSensitive": "Support-aware entropy, conditional-fiber, functional-dependence, and recovery examples.",
    "LeanInfoTheory.Examples.TotalVariation": "Private finite-TV consumers connecting a parameterized Boolean family, exact maximizing-event binary reduction, overlap and sharp tests, with normalization and degenerate-alphabet cases.",
    "LeanInfoTheory.Examples.TotalVariationChannels": "Private finite-TV processing consumers for noninjective maps, constant collapse, relabeling, Boolean noise, channel composition, and joint-law projections.",
    "LeanInfoTheory.Examples.Units": "Private maintained regressions for arbitrary-base, bits, entropy, MI, CMI, and guarded real-KL conversion.",
    "LeanInfoTheory.Examples.StochasticChannels": "Finite stochastic-channel examples for KL contraction, cascade support, and entropy growth.",
    "LeanInfoTheory.MathlibFragments": "Non-stable reference checklist of heavier mathlib information-theory and coding anchors.",
}


LAYER_ORDER = [
    "Root import",
    "Shared foundation",
    "Finite Shannon layer",
    "Semantic bridge layer",
    "Non-stable anchors",
]


@dataclass(frozen=True)
class ModuleInfo:
    name: str
    path: str
    local_imports: tuple[str, ...]
    external_imports: tuple[str, ...]
    layer: str
    root_reachable: bool
    summary: str


def module_name_from_path(path: Path) -> str:
    if path == ROOT_MODULE_FILE:
        return "LeanInfoTheory"
    rel = path.relative_to(ROOT).with_suffix("")
    return ".".join(rel.parts)


def lean_files() -> list[Path]:
    files = [ROOT_MODULE_FILE]
    files.extend(sorted(LEAN_ROOT.rglob("*.lean")))
    return files


def parse_imports(path: Path) -> list[str]:
    imports: list[str] = []
    for line in path.read_text(encoding="utf-8").splitlines():
        stripped = line.strip()
        if stripped.startswith("import "):
            imports.append(stripped.removeprefix("import ").strip())
    return imports


def classify_module(name: str) -> str:
    if name == "LeanInfoTheory":
        return "Root import"
    if name.startswith("LeanInfoTheory.Probability."):
        return "Shared foundation"
    if (
        name == "LeanInfoTheory.Basic"
        or name == "LeanInfoTheory.MathlibFragments"
        or name.startswith("LeanInfoTheory.Examples")
    ):
        return "Non-stable anchors"
    if name.startswith("LeanInfoTheory.Shannon.SemanticBridge"):
        return "Semantic bridge layer"
    if name.startswith("LeanInfoTheory.Shannon") or name == "LeanInfoTheory.InformationMeasures":
        return "Finite Shannon layer"
    raise ValueError(f"Unclassified LeanInfoTheory module: {name}")


def root_reachable_modules(import_graph: dict[str, list[str]]) -> set[str]:
    seen: set[str] = set()
    stack = ["LeanInfoTheory"]
    while stack:
        current = stack.pop()
        if current in seen:
            continue
        seen.add(current)
        stack.extend(import_graph.get(current, []))
    return seen


def build_module_infos() -> list[ModuleInfo]:
    files = lean_files()
    local_modules = {module_name_from_path(path) for path in files}
    raw_imports = {module_name_from_path(path): parse_imports(path) for path in files}
    local_graph = {
        module: sorted(imp for imp in imports if imp in local_modules)
        for module, imports in raw_imports.items()
    }
    reachable = root_reachable_modules(local_graph)

    infos = []
    for path in files:
        name = module_name_from_path(path)
        imports = raw_imports[name]
        local_imports = tuple(sorted(imp for imp in imports if imp in local_modules))
        external_imports = tuple(sorted(imp for imp in imports if imp not in local_modules))
        infos.append(
            ModuleInfo(
                name=name,
                path=str(path.relative_to(ROOT)).replace("\\", "/"),
                local_imports=local_imports,
                external_imports=external_imports,
                layer=classify_module(name),
                root_reachable=name in reachable,
                summary=MODULE_SUMMARIES.get(name, "Local LeanInfoTheory module."),
            )
        )
    return sorted(infos, key=lambda info: (LAYER_ORDER.index(info.layer), info.name))


def status_label(info: ModuleInfo) -> str:
    if info.name == "LeanInfoTheory":
        return "root"
    if info.root_reachable:
        return "root reachable"
    if info.layer == "Non-stable anchors":
        return "non-stable"
    return "separate import"


def status_class(info: ModuleInfo) -> str:
    if info.root_reachable:
        return "proved"
    return "separate"


def code_list(items: tuple[str, ...]) -> str:
    if not items:
        return "<span class=\"muted\">none</span>"
    return "<br>".join(f"<code>{html.escape(item)}</code>" for item in items)


def module_to_dict(info: ModuleInfo) -> dict[str, object]:
    return {
        "name": info.name,
        "path": info.path,
        "layer": info.layer,
        "root_reachable": info.root_reachable,
        "local_imports": list(info.local_imports),
        "external_imports": list(info.external_imports),
        "summary": info.summary,
    }


def generated_json(infos: list[ModuleInfo]) -> str:
    local_edge_count = sum(len(info.local_imports) for info in infos)
    data = {
        "schema": "lean-info-theory.module-graph.v1",
        "root": "LeanInfoTheory",
        "module_count": len(infos),
        "local_edge_count": local_edge_count,
        "root_reachable_count": sum(1 for info in infos if info.root_reachable),
        "separate_import_count": sum(1 for info in infos if not info.root_reachable),
        "layers": LAYER_ORDER,
        "modules": [module_to_dict(info) for info in infos],
    }
    return json.dumps(data, indent=2, sort_keys=True) + "\n"


def write_json(infos: list[ModuleInfo]) -> None:
    JSON_OUTPUT.write_text(generated_json(infos), encoding="utf-8")


def layer_summary_rows(infos: list[ModuleInfo]) -> str:
    rows = []
    for layer in LAYER_ORDER:
        layer_infos = [info for info in infos if info.layer == layer]
        if not layer_infos:
            continue
        root_count = sum(1 for info in layer_infos if info.root_reachable)
        rows.append(
            "<tr>"
            f"<td>{html.escape(layer)}</td>"
            f"<td>{len(layer_infos)}</td>"
            f"<td>{root_count}</td>"
            f"<td>{len(layer_infos) - root_count}</td>"
            "</tr>"
        )
    return "\n".join(rows)


def module_rows(infos: list[ModuleInfo]) -> str:
    rows = []
    for info in infos:
        rows.append(
            "<tr>"
            f"<td><code>{html.escape(info.name)}</code></td>"
            f"<td>{html.escape(info.layer)}</td>"
            f"<td><span class=\"status-pill {status_class(info)}\">{html.escape(status_label(info))}</span></td>"
            f"<td>{html.escape(info.summary)}</td>"
            f"<td><code>{html.escape(info.path)}</code></td>"
            "</tr>"
        )
    return "\n".join(rows)


def dependency_rows(infos: list[ModuleInfo]) -> str:
    rows = []
    for info in infos:
        rows.append(
            "<tr>"
            f"<td><code>{html.escape(info.name)}</code></td>"
            f"<td>{code_list(info.local_imports)}</td>"
            f"<td>{len(info.external_imports)}</td>"
            "</tr>"
        )
    return "\n".join(rows)


def generated_html(infos: list[ModuleInfo]) -> str:
    module_count = len(infos)
    edge_count = sum(len(info.local_imports) for info in infos)
    root_count = sum(1 for info in infos if info.root_reachable)
    separate_count = module_count - root_count
    return f"""<!doctype html>
<html lang="en-US">
  <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Generated module dependency map | LeanInfoTheory</title>
    <link rel="stylesheet" href="../styles.css">
  </head>
  <body>
    <header class="page-header" role="banner">
      <h1 class="project-name">Generated Module Dependency Map</h1>
      <h2 class="project-tagline">Module-level graph generated from Lean import lines.</h2>
      <nav class="project-links" aria-label="Project links">
        <a href="../" class="btn">Home</a>
        <a href="../docs/" class="btn">Docs</a>
        <a href="../theorems.html" class="btn">Theorems</a>
        <a href="https://serhatemrecoban.github.io/LeanInfoTheory-Blueprint/" class="btn">Blueprint</a>
        <a href="https://github.com/serhatemrecoban/LeanInfoTheory" class="btn">GitHub</a>
      </nav>
    </header>
    <main class="main-content" role="main">
      <section class="status-strip" aria-label="Generation status">
        <p>
          Generated by <code>scripts/generate_website_blueprint.py</code> from
          local Lean <code>import</code> lines. This remains a module-level map,
          not a theorem-level leanblueprint graph. The separate
          <a href="../docs/v0.1.0/">v0.1.0 API route</a> is populated from
          signature-bearing doc-gen output during website assembly.
        </p>
      </section>

      <section aria-labelledby="metrics-heading">
        <h2 id="metrics-heading">Current Graph</h2>
        <div class="metric-grid">
          <div class="metric-card"><strong>{module_count}</strong><span>local modules</span></div>
          <div class="metric-card"><strong>{edge_count}</strong><span>local import edges</span></div>
          <div class="metric-card"><strong>{root_count}</strong><span>root-reachable modules</span></div>
          <div class="metric-card"><strong>{separate_count}</strong><span>separate-import modules</span></div>
        </div>
      </section>

      <section aria-labelledby="layers-heading">
        <h2 id="layers-heading">Layer Summary</h2>
        <table class="status-table">
          <thead>
            <tr>
              <th scope="col">Layer</th>
              <th scope="col">Modules</th>
              <th scope="col">Root reachable</th>
              <th scope="col">Separate import</th>
            </tr>
          </thead>
          <tbody>
{layer_summary_rows(infos)}
          </tbody>
        </table>
      </section>

      <section aria-labelledby="modules-heading">
        <h2 id="modules-heading">Module Inventory</h2>
        <table class="status-table">
          <thead>
            <tr>
              <th scope="col">Module</th>
              <th scope="col">Layer</th>
              <th scope="col">Import surface</th>
              <th scope="col">Summary</th>
              <th scope="col">Source file</th>
            </tr>
          </thead>
          <tbody>
{module_rows(infos)}
          </tbody>
        </table>
      </section>

      <section aria-labelledby="deps-heading">
        <h2 id="deps-heading">Local Import Edges</h2>
        <table class="status-table">
          <thead>
            <tr>
              <th scope="col">Module</th>
              <th scope="col">Local imports</th>
              <th scope="col">External imports</th>
            </tr>
          </thead>
          <tbody>
{dependency_rows(infos)}
          </tbody>
        </table>
        <p>
          The machine-readable graph is available as
          <a href="module_graph.json"><code>module_graph.json</code></a>.
        </p>
      </section>
    </main>
  </body>
</html>
"""


def write_html(infos: list[ModuleInfo]) -> None:
    HTML_OUTPUT.write_text(generated_html(infos), encoding="utf-8")


def check_output(path: Path, expected: str) -> bool:
    if not path.exists():
        print(f"missing generated artifact: {path.relative_to(ROOT)}")
        return False
    if path.read_text(encoding="utf-8") != expected:
        print(
            f"stale generated artifact: {path.relative_to(ROOT)}; run "
            "python scripts/generate_website_blueprint.py"
        )
        return False
    return True


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--check",
        action="store_true",
        help="fail unless both checked-in artifacts match the current imports",
    )
    args = parser.parse_args()

    infos = build_module_infos()
    rendered_json = generated_json(infos)
    rendered_html = generated_html(infos)

    if args.check:
        ok = check_output(JSON_OUTPUT, rendered_json)
        ok = check_output(HTML_OUTPUT, rendered_html) and ok
        if ok:
            print("website blueprint artifacts are current")
            return 0
        return 1

    OUTPUT_DIR.mkdir(parents=True, exist_ok=True)
    write_json(infos)
    write_html(infos)
    print(f"wrote {HTML_OUTPUT.relative_to(ROOT)}")
    print(f"wrote {JSON_OUTPUT.relative_to(ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
