# LeanInfoTheory Agent Instructions

LeanInfoTheory is a Lean 4/mathlib library for finite discrete information
theory. Certificate representation, checking, and import belong to downstream
applications rather than the LeanInfoTheory release surface. This file contains
stable operating rules. Use
[`docs/lean-info-theory-living-summary.md`](docs/lean-info-theory-living-summary.md)
for canonical project context, coverage, architecture, and current status.

## Required startup context

Before substantial planning or implementation:

1. Read this `AGENTS.md`.
2. Read Section 0, **AI Assistant Quick Start**, in the living summary.
3. Read only the living-summary sections relevant to the task.
4. Read the active chunk plan when one exists.
5. Search for relevant `docs/project-log.md` entries instead of reading the
   entire chronological log indiscriminately.
6. Inspect the actual Lean declarations, imports, and relevant builds before
   relying on documentation.

Small, direct tasks may use a proportionate subset, but no assistant should
guess current declarations or project status.

## Authority and conflict handling

Use the following source order:

1. Local Lean source and successful builds determine current implementation
   facts.
2. Approved plans and the living summary determine current project intent and
   status.
3. Exact relevant textbook sections determine intended mathematical source
   statements, subject to the project's documented conventions.
4. Git history and targeted project-log entries explain historical rationale.
5. GitHub and the public website determine relevant remote, CI, and publication
   state.

Report conflicts explicitly. Do not silently choose the most convenient
source, treat historical prose as current implementation, or promote a proposal
to an approved plan.

## Local workspace hygiene

- Do not create folders directly on the Desktop without the lead's explicit
  permission. Keep auxiliary validation checkouts under the repository's
  ignored `.worktrees/` directory unless another location is approved; reuse
  suitable existing checkouts where possible.
- Limit folder changes to Lean-project-related folders within the authorized
  task scope. Do not move, rename, delete, or otherwise modify unrelated
  folders.
- Relocate registered validation worktrees with `git worktree move`, preserving
  their registration and contents. Keep original paths in historical validation
  evidence; record relocations separately and recheck path-dependent evidence
  before reusing it.

## Stable mathematical conventions

- Use mathlib `PMF` for finite probability laws.
- Canonical entropy and information measures are `Real`-valued and use nats.
  Keep change-of-base results in the opt-in `Shannon.Units` layer.
- Define random-variable quantities through pushforward laws with `PMF.map`.
  Lean product types are right-associated.
- Keep conditional entropy, mutual information, and conditional mutual
  information algebraic in the lightweight layer; prove conditional-law and KL
  interpretations in semantic modules.
- Use actual PMF support in support-sensitive statements. Do not replace
  support-aware injectivity or recovery with unnecessarily global hypotheses.
- Treat null conditional fibers explicitly. Total conditional channels may use
  a documented fallback, but no theorem may assign that fallback probabilistic
  meaning on a null fiber.
- Use mathlib `InformationTheory.klDiv` in `ENNReal` as the canonical
  unconditional KL divergence. Real-valued KL results need hypotheses that
  exclude the `ENNReal.top` case.
- Represent finite channels as functions `alpha -> PMF beta`, with output
  `p.bind W`; do not introduce a second bundled channel abstraction without an
  approved need.
- Prefer `[Fintype alpha]` when exposing finite sums or enumeration and
  `[Finite alpha]` when finiteness is only internal.

## Architecture and API rules

- Put finite Shannon definitions and theorems in
  `LeanInfoTheory.Shannon`. Put reusable PMF constructions and facts in `PMF`
  when that ownership is mathematically natural. Examples use descriptive
  example namespaces. Keep certificate DSLs, validators, adapters, and demos
  downstream.
- Keep `LeanInfoTheory.lean` lightweight and mathematical. Its supported direct
  imports are `Probability.Finite` and `InformationMeasures`.
- `LeanInfoTheory.Shannon` is the import-only umbrella for the complete
  supported mathematical stack. Keep focused modules separately importable.
- `Basic`, `Examples`, and `MathlibFragments` are non-stable development,
  regression, and reference anchors; neither public mathematical umbrella
  imports them.
  Do not pull heavy Jensen, measure, KL, kernel, example, or coding imports into
  the root casually.
- Keep elementary algebraic information measures separate from the semantic
  bridge. Place each new declaration in the lightest existing module justified
  by its statement and proof dependencies.
- Reuse mathlib and existing project declarations before creating local
  alternatives. Search the pinned mathlib version when upstream ownership is
  plausible.
- Design the API for predictable discovery through consistent theorem
  families, stable vocabulary, focused ownership, generated documentation,
  and standard Lean search. Before adding or reproving a result, search
  proportionately in the source, generated index/API docs, likely focused or
  umbrella modules, pinned mathlib, and available tools such as `#check`,
  `#print`, `exact?`, `apply?`, `#loogle`, or `#search`. Verify candidates with
  a check, print, or small compiling probe; do not add a production dependency
  or custom search system merely to obtain theorem search.
- Treat the [`v0.1.x` public API contract](docs/v0.1-public-api.md) and its
  frozen manifest as the historical compatibility baseline. Use
  `docs/current-public-api.json` for exact current coverage and
  `docs/compatibility/current-api-policy.json` for separately reviewed growth
  approvals; generated inventory never supplies approval. A `0.1.x` patch must
  not remove or rename supported declarations or silently change their
  signatures, assumptions, semantics, root exports, reviewed attributes, or
  import boundaries. Compatible additions are allowed; a necessary breaking
  change requires an explicit migration decision and a later minor release.
  Compare proposals with the manifest and review naming, assumptions,
  ownership, imports, documentation, and downstream effect.
- Keep one-off proof machinery private or local. Promote helpers, aliases,
  symmetric variants, structures, and abstractions only after real production
  or consumer pressure.
- Preserve the released naming vocabulary where applicable: PMF-facing versus
  random-variable-facing `...`/`...Of`, `fst`/`snd` rather than
  `first`/`second`, established `cond`, `mutualInfo`, and `condMutualInfo`
  abbreviations, conventional `_eq_`, `_iff_`, `_le_`, `_nonneg`, and
  `_chain_rule` forms, and explicit map or argument orientation where symmetry
  would be ambiguous. Preserve supported names during active theorem work.
  Future Work Note 14 remains the theorem-development naming/alias watchlist;
  record newly added awkward names there and deduplicated downstream search
  friction in
  [`docs/downstream-api-feedback.md`](docs/downstream-api-feedback.md). Add
  aliases only after evidence-based review.
- Keep chain rules, symmetry, and representation-changing identities explicit
  unless a reviewed, terminating `[simp]` policy justifies an attribute.
- Do not add certificate representations, parsers, checking DSLs, adapters, or
  application-specific demonstrations merely for a downstream project.
  General information-theory results needed by such projects may remain or be
  added upstream when they satisfy the ordinary ownership and API rules.

## Proof integrity

- Do not introduce `sorry`, `admit`, an unapproved `axiom`, `opaque`,
  `undefined`, or an equivalent proof placeholder.
- Do not silently weaken a theorem, add stronger assumptions merely to make a
  proof compile, or change an approved theorem statement or architecture.
- Do not present an invented or remembered declaration name as verified.
  Search the current source or generated declaration index.
- State and review assumptions and edge cases, especially support inclusion,
  `ENNReal.top`, null fibers, empty or singleton alphabets, coordinate
  orientation, and `Fintype` versus `Finite`.
- After each coherent Lean change, build the touched module and important
  downstream aggregates. Audit new public declarations, imports, simp
  attributes, and root reachability before reporting completion.

## Chunk workflow

For roadmap 4, consult [parallel chunk operations](docs/parallel-chunks.md) and the [dual-ID schedule](docs/plans/post-v0.3-chunk-map.md#schedule-and-identity) before allocating or planning a chunk. Parallel chats do not share approvals; only checked, integrated work unblocks another track.

- A new chunk requires an approved plan before production implementation.
- Each implementation prompt addresses one approved step. Complete and validate
  that step, report its result, and stop.
- Do not begin a later step automatically.
- If discoveries affect later steps, review plan health. Resolve justified
  in-scope proof or advisory-plan adjustments with evidence and updated notes;
  ask the lead before changing mathematical meaning, required scope, important
  public contracts, acceptance policy, or dependency pins.
- Record deferred ideas and proof-pressure triggers without pulling them into
  the active step.
- Chunk completion requires an independent validation pass against its approved
  completion criteria, including builds, architecture, API, documentation, and
  repository hygiene as applicable.
- For explicit **with review** or plan-review requests, follow
  [`docs/review-protocol.md`](docs/review-protocol.md) and
  [`docs/review-operations.md`](docs/review-operations.md). The implementation
  task uses native tools and its own persistent chunk reviewer; ordinary
  discussion, inspection, and reviewer work do not recursively invoke it.
  For an authorized review, choose inline or verified-file delivery without
  asking the lead. Follow the recorder procedure; neither method changes scope,
  reviewer, evidence requirements, or authority to start a step.
  Private `.lit-review/` records are durable state, not cleanup scratch. One
  eligible message selects one approved step; reserve the final step for
  cumulative closeout and a maintained next-chunk handoff before final capture.

## Canonical-document ownership

- `docs/lean-info-theory-living-summary.md` is shared canonical context. Any
  project thread may edit it when that thread's work materially changes
  canonical project context; separate authorization from the General Assistant
  is not required. The project lead remains the decision authority.
- A thread editing the living summary must reconcile the affected sections
  against source, builds, approved plans, relevant project-log entries, and Git
  history rather than merely copying its own progress report.
- Threads that materially change canonical context but do not update the
  living summary directly should write structured handoff reports under the
  ignored `tmp/codex-handoffs/` directory. Verify that the temporary path is
  ignored before writing.
- The General Assistant performs periodic cross-thread reconciliation but is
  neither the exclusive editor nor an approval gate for living-summary changes.
- Update `docs/project-log.md` at meaningful theorem steps, decisions,
  reviews, and milestones, not after every trivial helper lemma.
- Change `AGENTS.md` only when a stable operating rule, convention, or
  ownership boundary changes.

## Targeted source reading

- Begin with the living-summary quick start and the active plan.
- Inspect the relevant Lean dependency closure: owning module, direct imports,
  reused declarations, and important downstream consumers.
- Search targeted project-log entries and Future Work Notes.
- Read the exact relevant textbook sections for the theorem family and
  convention at issue.
- Consult targeted Git history when provenance, rejected alternatives, or
  rationale matters.
- Apart from pinned dependencies such as mathlib, do not consult or reuse
  external information-theory formalization repositories unless the project
  lead explicitly requests it. If external implementation code is consulted
  or reused, record its source and any required attribution.
- Use GitHub and the deployed website only for relevant remote, CI, issue, or
  public-documentation questions.
- Avoid loading unrelated repository files, textbook chapters, log history, or
  website content merely for completeness.

## Validation

On published maintenance, run `python scripts/validate_published.py` for the
exact compiled release contract, citation and promotion checks. Use the tagged
validator when replaying the original tagged snapshot.

On development after v0.4.0, CI uses `scripts/validate_development.py`. Use
`static` for source and policy checks, `compatibility` for compiled retention
of the 601, 811, 918 and 987 released declarations with reviewed growth, and
`trust` for the independent historical comparison, current boundaries and
the axiom audit. See the [compatibility guide](docs/compatibility/README.md)
for the release controls and matched growth fixtures. Run focused Lake targets through the shared
release validator:

```powershell
python scripts/validate_release.py focused LeanInfoTheory.Shannon.FiniteFamily
```

During an intentionally dirty implementation pass, use focused and static
checks. Once the candidate or checkpoint changes are committed into a clean
tree, run the complete maintained suite and repeat it after any amendment:

```powershell
python scripts/validate_development.py
```

The default development command and `python scripts/validate_release.py hygiene`
require no staged, unstaged, or unignored untracked paths. The root `.gitattributes`
fixes tracked text to LF so Lake manifests remain byte-stable in ordinary Windows
checkouts.
The default command runs non-mutating generated-artifact checks, the default
Lake build, the eight-target warning-as-error build, independently compiles all
marked README Lean examples and all maintained website-guide examples with
warnings as errors, checks exact direct-import
closures for all current supported modules, rebuilds and compares retained
signatures/imports/root exports against all four released contracts, audits exact current
inventory/owners and reviewed `simp` sets, runs the full project axiom audit, checks exact
package/preliminary legal and release-documentation metadata, checks the
website, and performs final repository hygiene. It is the routine suite and
deliberately does not run the full signature-bearing API-documentation build.
Use `python scripts/validate_release.py targets` to display the maintained
target list. Use `python scripts/validate_release.py documentation` to check the
release-facing documentation contract and compile the README examples without
rerunning the complete suite. The trust gate permits only `propext`,
`Classical.choice`, and `Quot.sound`; the source gate also rejects `sorry`,
`admit`, project `axiom`,
`opaque`, `undefined`, unsafe or partial declarations, external implementation
hooks, native-decision shortcuts, and run tactics.

At a release-candidate or API-documentation milestone, run the separate gate:

```powershell
python scripts/validate_release.py api-docs
```

It builds the pinned, isolated doc-gen4 project twice and validates the
signature-bearing output. On Windows it requires the exact reviewed Zig 0.16.0
`zig.exe` through `LEANINFOTHEORY_ZIG`; Linux uses a system `cc`. The default
`file` source-link mode is for local inspection only. Use `DOCGEN_SRC=github`
only from a clean exact-commit checkout. Ordinary push and pull-request CI do
not run this expensive gate; it is a separate conditional `workflow_dispatch`
job after the routine gates.

Inspect current file-mode API-doc output directly in
`docbuild/.lake/build/doc/`. Its v2 configuration and two-pass attestation include
the exact current manifest/contract and source-content fingerprint; signature,
body and docstring edits invalidate old evidence even when names/counts do not
change. Source-content changes preserve incremental caches; link-mode changes
invalidate mode-sensitive output. Current output is refused before copying to the
historical `v0.1.0` route. Only an exact release checkout's historical file-mode
output can use this local website preview procedure:

```powershell
python scripts/stage_website.py preview
python scripts/check_website.py --site-root .lake/website-stage/LeanInfoTheory --mode preview
```

Serve `.lake/website-stage` and inspect `/LeanInfoTheory/` so local testing uses
the GitHub Pages project subpath. Preview staging requires the two-pass API-doc
attestation, removes machine-local source links, and writes
`NOT_FOR_PUBLICATION.txt`. `stage_website.py release` is reserved for the clean
immutable `v0.1.0` checkout and does not deploy. Post-release publication uses
`stage_website.py maintenance`: it combines the current tracked `home_page/`
with the separately rebuilt and validated `v0.1.0` route, records current-site
and frozen-API commit identities independently, and pins unversioned Lean
source links to the current site commit. The Pages workflow is manual-only,
and its `publish` input must remain false unless the user has explicitly
approved publication.

After approved public declarations or imports change, deliberately regenerate
the current public-API manifest and source-derived website artifacts, then
run the non-mutating static gate before the complete suite:

```powershell
python scripts/generate_current_public_api.py
python scripts/generate_v0_1_public_api.py --check
python scripts/generate_website_blueprint.py
python scripts/generate_website_api_index.py
python scripts/validate_development.py static
```

The two website generators and the current public-API generator support `--check`
without modifying an intentionally dirty tree. The validator checks each
generated artifact twice, preserves permanent mathematical examples as the
primary consumers, and uses generated Lean environment probes only for
architecture and trust regression. Delete disposable proof spikes before a
milestone report. The generated module graph is module-level, the declaration
index is not full Lean doc-gen. Preserve the frozen `v0.1` manifest; its old
generator entry point now verifies historical identity without writing in either
mode. C9.01 retains historical types in a separate
[compatibility artifact](docs/compatibility/README.md). The standalone
`compatibility` command rebuilds its own input; `trust` and the default suite
include it and retain exact current environment/import/attribute and all-project
axiom checks. `static` checks current source inventory and reviewed policy without
claiming compiled compatibility. The source index labels its links as current
development; maintenance staging pins unversioned source links to its site commit.
The separate generated API pages render the
current elaborated types and validate declaration coverage, but do not by
themselves freeze those types. Do not overclaim any of these artifacts.

The pre-release publication-safety landing permanently removed the automatic
tag/release workflow. That workflow must remain absent. Pages must remain
manual-only, with a boolean `publish` input that defaults to false and a
separately guarded deploy job. A post-release Pages deployment from `master`
is acceptable only when the workflow rebuilds `/docs/v0.1.0/` from exact
release commit `0bef5ef5124d7c33afc1aaed8d4f34a1c3a5ce8f`, validates that
frozen artifact independently, and composes it with the current tracked site
without rebinding versioned project links. The staged root metadata must record
the current-site and frozen-API identities separately, and the publishable
checker must verify the frozen route digest and source-link boundary.

## Local references

- Local textbooks and reference files may be consulted for mathematical
  planning and verification.
- Read only the sections relevant to the current theorem or convention.
- Do not commit local copyrighted references, reproduce substantial textbook
  text, or copy textbook proofs into project documentation.
- Identify the relevant textbook and section when a mathematical claim or
  formalization contract depends on it.

## Legal metadata and provenance

- LeanInfoTheory is an EPFL research software project from the Mathematics of
  Information Laboratory. École polytechnique fédérale de Lausanne (EPFL) is
  the rights holder; Serhat Emre Coban is the author, software creator, and
  project lead. Use `Coban` in repository and release metadata unless an
  official field explicitly requires another spelling.
- Omit copyright-holder statements from the public website's main landing
  page. Keep its contributor invitation and EPFL/MIL affiliation.
- Every new project-authored Lean source file must use the exact EPFL/MIL
  header recorded in Section 7 of `docs/v0.1-release-contract.md`.
- Never overwrite mathlib, upstream, vendored, dependency, or other
  third-party notices. Update generated notices through their generator or
  template. Add a `NOTICE` file only for a concrete attribution or
  redistribution requirement.
- Keep Apache-2.0 as the project licence and preserve the canonical licence
  text in `LICENSE`. Do not claim approval by EPFL, MIL, or EPFL TTO.
- AI-assistance disclosure belongs in release-facing documentation, not source
  copyright headers. AI systems and their providers are not project authors or
  software creators.
- `CITATION.cff` is the canonical release metadata source and uses the
  affiliation `EPFL, Mathematics of Information Laboratory`. Under the
  approved automatic post-release GitHub--Zenodo route, the immutable tagged
  CFF remains DOI-free and no `.zenodo.json` is added. Update the default-branch
  citation after verifying the new Zenodo version record and archive. The
  v0.4.0 version DOI is `10.5281/zenodo.24926961` (2026-12-07); v0.3.0 is
  `10.5281/zenodo.24563089` (2026-11-26). The
  v0.2.0 version DOI is `10.5281/zenodo.23973538` (2026-11-05).
  The historical v0.1.0 DOI is `10.5281/zenodo.22229599` (2026-09-01).
  The all-versions DOI is `10.5281/zenodo.22229598`.
- Do not create, register, link, or configure a Zenodo account for the project
  lead. When a signed-in account is required for the integration preflight, ask
  the project lead to create or connect it, then inspect it read-only unless a
  separate instruction explicitly authorizes a setting change.
