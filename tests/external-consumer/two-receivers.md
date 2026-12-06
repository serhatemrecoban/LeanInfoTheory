# Exact-commit two-receiver consumer

This fixture checks `TwoReceivers.receiver_means` in a new Lake project. For any
positive blocklength and any Boolean word law, copying and bitwise flipping
have mean Hamming losses zero and one respectively. The only direct library
import is `LeanInfoTheory.Shannon.LossySourceCoding`. This runner is separate
from the historical `run.py` consumer and does not modify its fixtures.

## Local Git

Use Python 3.11+, Git, Elan/Lake and the pinned Lean toolchain. From the candidate
checkout, this PowerShell example exercises the **pre-metadata** Stage 2 commit:

```powershell
$primary = 'C:/Users/coban/Desktop/Lean Info Theory'
$candidate = "$primary/.worktrees/r4rc"
$runner = "$candidate/tests/external-consumer/run_two_receivers.py"
$sha = '6ca0419802ecd20fd8701505a1c8f829ecad1b4d'
python -B $runner --workspace $primary --repository $candidate --candidate-sha $sha --run-id r4rx1
```

For final-source qualification, pass the independently selected final **commit**
instead, with a fresh short run ID. The source checkout may have pending
edits: only its Git objects at the requested SHA are acquired. The caller is
the separately pinned Stage 3 proof. If the target already tracks the proof,
its blob must be identical; otherwise the receipt records
`target_contains_fixture: false`. A pre-metadata run is not a final-source run.

To use the already-qualified third-party builds from the independent `r4s4c`
workspace, run with a new ID:

```powershell
python -B $runner --workspace $primary --repository $candidate --candidate-sha $sha --run-id r4rxb1 `
  --seed-packages "$primary/.worktrees/r4s4c/.lake/packages" --seed-builds
```

Both flags are local-only. The source option clones the nine locked third-party
Git packages without borrowing Git objects from the donor. Adding `--seed-builds`
requires an already-qualified, idle donor for the same platform and toolchain.
The runner checks clean revisions and origins, preflights plain directories,
file identities and available copy space, and copies only each dependency’s
`.lake/build`. It refuses redirects, hard-linked files, project artifacts and
non-fresh build destinations. It verifies the copied bytes and records each
package’s file count, byte count and path/content digest in `result.json`.
A clean source checkout alone does not establish that its ignored binaries are
trustworthy; that is why the caller must select a qualified donor.

Seeded-build mode disables the automatic mathlib cache fetch at update and
issues no explicit cache request. It needs room for the independent copies,
Git clones and consumer build. LeanInfoTheory is always acquired by Lake and
built in the consumer. Without `--seed-builds`, the runner fetches only the
four direct mathlib modules needed by the focused import and their transitive
dependencies, not the full mathlib cache.

## Public GitHub

After the selected commit is publicly fetchable, use **`--github` instead of
`--repository`**, omit the seed flag, and use a fresh run ID:

```powershell
python -B $runner --workspace $primary --github --candidate-sha $sha --run-id r4rx-public
```

This checks installation by exact Git commit, not by a version tag. It does
not create or verify a tag, release, API deployment or DOI. The work directory
and receipt are retained at `<workspace>/.worktrees/<run-id>` and
`<workspace>/.lit-review/<run-id>/result.json`. Neither is overwritten.

A PASS requires the ten resolved package revisions and origins, the pinned
compiler and proof, a warning-as-error consumer build and a fresh Lean import
of the named theorem. The probe records its axioms and the physical source and
olean paths and hashes for both the focused import and the caller. The evidence
directory also contains the resolved manifest, probe and command logs. Public
installation is marked verified only after a successful GitHub-mode run.

For the fast, mocked command-boundary regressions (no network or Lean build):
`python -B tests/external-consumer/test_two_receivers.py`.
