# LeanInfoTheory Living Project Summary

This is the canonical living project-memory document for LeanInfoTheory. It is
an orientation and reconciliation layer, not a replacement for Lean source,
`AGENTS.md`, the project log, or focused mathematical plans.

Status labels used below:

- **[Current]** verified against the validated Lean/source baseline in Section 1;
- **[Decision]** an active design rule with historical rationale;
- **[History]** useful context that does not itself describe current status;
- **[Superseded]** an earlier plan or status replaced by later work;
- **[Uncertain]** a question that must be rechecked before implementation.

## Table of Contents

- [0. AI Assistant Quick Start](#0-ai-assistant-quick-start)
- [1. Document Status](#1-document-status)
- [2. Project Mission and Scope](#2-project-mission-and-scope)
- [3. Stable Mathematical Conventions](#3-stable-mathematical-conventions)
- [4. Source-of-Truth Hierarchy](#4-source-of-truth-hierarchy)
- [5. Current Mathematical Coverage](#5-current-mathematical-coverage)
- [6. Cover-Thomas Chapter 2 Coverage Matrix](#6-cover-thomas-chapter-2-coverage-matrix)
- [7. Current Lean Module and API Architecture](#7-current-lean-module-and-api-architecture)
- [8. Development History by Phase](#8-development-history-by-phase)
- [9. Stable Design Decisions and Rationale](#9-stable-design-decisions-and-rationale)
- [10. Rejected and Superseded Approaches](#10-rejected-and-superseded-approaches)
- [11. Known Limitations and Open Questions](#11-known-limitations-and-open-questions)
- [12. Active Work](#12-active-work)
- [13. Future-Work Register](#13-future-work-register)
- [14. Completed, Superseded, or Obsolete Future Work](#14-completed-superseded-or-obsolete-future-work)
- [15. Textbook and Reference Coverage](#15-textbook-and-reference-coverage)
- [16. Validation State](#16-validation-state)
- [17. Guidance for Different Assistant Roles](#17-guidance-for-different-assistant-roles)
- [18. Pointers to Detailed Historical Records](#18-pointers-to-detailed-historical-records)

## 0. AI Assistant Quick Start

**[Current] v0.4.0 published (7 December 2026).** [Release](https://github.com/serhatemrecoban/LeanInfoTheory/releases/tag/v0.4.0) · [version DOI](https://doi.org/10.5281/zenodo.24926961) · [API](https://serhatemrecoban.github.io/LeanInfoTheory-API-v0.4.0/v0.4.0/) · [Roadmap 4 handoff](handoffs/v0.4.0-roadmap4.md). The immutable ISIT dependency is `332af552890b7795bfcd7b88a6998f238c8330ab`. Both pilots are integrated. The maintenance citation includes the issued DOI; the tag does not. For C43/C54 use the coordinator's checked maintenance baseline, not the ISIT pin. No new chunk is started by this release. The candidate and pilot notes below are historical.

**[History] Interim v0.4.0 candidate.** The first clean integration containing both pilots, `6ca0419802ecd20fd8701505a1c8f829ecad1b4d`, passed the complete development suite and standalone hygiene. Two independent pre-metadata captures agreed on 987 supported declarations in 90 modules, 92 lightweight-root exports, and 94 reviewed simp declarations. A separate Lake consumer checked [two receivers with different reconstruction losses](../tests/external-consumer/TwoReceivers.lean). These results qualify the integration source, not a tag or a deployed website. The [v0.4.0 notes](releases/v0.4.0.md) describe the additional 46 post-v0.3.0 declarations and the 12 [C42](handoffs/chunk-42.md) and 11 [C53](handoffs/chunk-53.md) pilot declarations. Roadmap 4 stays open: C43 and C54 resume only by separate instruction after release, under the [dual-ID schedule](plans/post-v0.3-chunk-map.md#schedule-and-identity) and [parallel operations](parallel-chunks.md).

**[Chunk 4.2.1 (C53) development branch] Fixed-level binary testing.** For any two finite laws and positive length, the randomized minimum type-II error at fixed size cap `0 < α < 1` is attained. For equal laws it is `1 − α`. Under `P.support ⊆ Q.support`, the coordinate log-likelihood sum in nats equals the block log ratio on null support. Every admissible test has miss at least `exp(−t) · (1 − α − Pⁿ[Lₙ > t])`. The explicit test accepts supported ties, rejects outside null support and has size `Pⁿ[Lₙ < t]`. Its miss bound `exp(−t)` transfers to the optimum when that size is at most α. [Focused API](../LeanInfoTheory/Probability/IidBinaryTesting.lean) · [Permanent examples](../LeanInfoTheory/Examples/IidBinaryTesting.lean)

The C53 [handoff](handoffs/chunk-53.md) gives the two-threshold caller, a strictly positive converse bound and C54's finite-KL and singular cases. The [cumulative review](plans/post-v0.3-chunk-53.md#c53-06) itself deferred the two clean checks; the integration result above discharges that obligation. It does not establish Stein's lemma or authorize C54.

**[Current] LeanInfoTheory v0.3.0.** Published on 26 November 2026. Six packages add 107 declarations to v0.2.0, for 918 declarations in 77 supported modules. The tagged commit passed its own compatibility, trust, integration and external-installation checks. The C40 handoff explains what the preceding programme qualification covered and which historical clean checks remain open. [Release](https://github.com/serhatemrecoban/LeanInfoTheory/releases/tag/v0.3.0) · [Versioned API](https://serhatemrecoban.github.io/LeanInfoTheory-API-v0.3.0/v0.3.0/) · [C40 handoff](handoffs/chunk-40.md) · [Six-package ledger](plans/release-3-chunk-40-ledger.md) · [v0.3.0 on Zenodo](https://doi.org/10.5281/zenodo.24563089)

**[Development after v0.3.0] Rate–distortion interfaces.** C41 established the input-first channel joint and its mutual information in nats. On the Chunk 4.1.1 (C42) pilot, a two-alphabet block code pairs each sampled word with its reconstruction. Mean loss and strict excess probability use that same joint and cost. For a channel joint the mean expands into prior-weighted row losses. A bound on the loss over the support controls the mean through strict excess. A fair-bit code meets a mean budget of one half and exceeds it with probability one half. At positive length the mean Hamming loss after decoding is the expected symbol-error fraction. On a deterministic code, Hamming excess at zero is whole-word error for any source-word law. The C42 branch adds twelve names to the common base of 964, giving 976 in 89 supported modules. The coordinator records the combined surface at integration. [C41 attribution and probability contracts](handoffs/chunk-41.md) · [C42 public interface and C43 handoff](handoffs/chunk-42.md) · [Finite examples](../LeanInfoTheory/Examples/LossySourceCoding.lean)

**[Development after v0.3.0] Shannon 1948 upstream checkpoint.** Seven mathematical packages add 46 public declarations across source–channel transmission, fixed-length source coding, channel optimization and fair-bit fidelity. The research guide works through equivocation in bits, prefix overhead for a dependent block, and the two-class AEP. The cumulative handoff records the focused imports, source provenance, external callers and validation procedure. The private Step 8 completion record governs final acceptance. [Programme handoff](handoffs/shannon-1948-upstream.md) · [Research-project guide](../home_page/docs/research-projects.html#shannon-1948)

**[Development after v0.3.0] Attainable equivocation.** For a finite iid source with entropy `H` and a finite memoryless channel with capacity `C`, one deterministic encoder family attains limiting channel-output equivocation `max 0 (H - C)` nats per source symbol with one channel use per symbol. At zero capacity every encoder leaves exactly the full source entropy at every length. Sending the first of two independent fair bits over a noiseless one-bit channel leaves the second bit uncertain. [Optimal rate](../LeanInfoTheory/Shannon/SourceChannelEquivocation.lean) · [Zero-capacity identity](../LeanInfoTheory/Shannon/SourceChannelConverse.lean) · [Examples](../LeanInfoTheory/Examples/SourceChannelEquivocation.lean)

**[Development after v0.3.0] Capacity-achieving inputs.** For a finite channel, a candidate prior attains capacity exactly when every row has KL divergence against its induced output at most the candidate's mutual information. At an optimum this includes unused rows, implies domination of every row and gives equality on every active row. The compensation identity holds for every reference output law in extended nonnegative reals, including singular comparisons. [Channel KL identity](../LeanInfoTheory/Shannon/SemanticBridge/ChannelKL.lean) · [Optimality criterion](../LeanInfoTheory/Shannon/ChannelCapacityOptimality.lean) · [Examples](../LeanInfoTheory/Examples/ChannelCapacityOptimality.lean)

**[Development after v0.3.0] Symbol-error converse.** A finite iid source admits vanishing expected symbol-error fraction over one use of a finite memoryless channel per source symbol exactly when `entropy p ≤ channelCapacity W`. At every positive length the channel-output equivocation per source symbol is bounded above by q-ary entropy at the expected symbol-error fraction. Combined with the undivided lower bound `n * (H - C)`, this gives one positive error floor for every code above capacity. [Equivocation lower bound](../LeanInfoTheory/Shannon/SourceChannelConverse.lean) · [Symbol-error converse](../LeanInfoTheory/Shannon/SourceChannelSymbolConverse.lean) · [Examples](../LeanInfoTheory/Examples/SourceChannelSymbolConverse.lean)

**[Development after v0.3.0] Fair-bit fidelity.** Fixing the mismatch probability at `d` gives an attained minimum of `log 2 - Real.binEntropy d` nats over all binary reconstruction channels. The binary symmetric channel of crossover `d` attains it. With an upper bound on mismatch, the minimum is already zero at one half and stays zero for larger budgets. Both statements concern a single source symbol. [Focused theorems](../LeanInfoTheory/Shannon/FairBitFidelity.lean) · [Examples in bits](../LeanInfoTheory/Examples/FairBitFidelity.lean)

**[Development after v0.3.0] Equal-row-entropy channels.** For any finite prior and channel, output-given-input entropy is the input-weighted average of the row entropies. If every row has entropy `h` and a prior induces uniform output, capacity is `log |Y| - h` in nats. A prior attains it exactly when its output is uniform. Shannon's Figure 12a has both a uniform and a sparse maximizing input. [Conditional row entropy](../LeanInfoTheory/Shannon/SemanticBridge/Convexity.lean) · [Capacity and optimizers](../LeanInfoTheory/Shannon/StandardChannelCapacity.lean) · [Figure 12a](../LeanInfoTheory/Examples/Figure12aCapacity.lean)

**[Development after v0.3.0] Minimum covers and message budgets.** A deterministic fixed-length code can reach a success probability of at least `q` exactly when its budget is at least `PMF.minCoverCard p q`, for `0 < q ≤ 1`. This minimum is attained by taking atoms in any nonincreasing mass order. At full mass it counts the support. For finite iid sources and fixed `0 < q < 1`, the normalized logarithm of the minimum converges to entropy in nats. [Finite covers](../LeanInfoTheory/Probability/FiniteCover.lean) · [One-shot code budgets](../LeanInfoTheory/Shannon/SourceCodingCover.lean) · [Iid cover rate](../LeanInfoTheory/Shannon/IidSourceCodingCover.lean)

**[Development after v0.3.0] Symbol-error achievability.** When a finite iid source has entropy at or below the capacity of a finite memoryless channel, a single deterministic family with one channel use per source symbol has vanishing expected normalized Hamming error. The shared prefix theorem recovers the first `⌊ρ n⌋` symbols with vanishing prefix block error when `0 < ρ < 1` and `ρ H < C`. Both families use all natural block lengths. [Prefix theorem](../LeanInfoTheory/Shannon/SourceChannelPrefix.lean) · [Equality and weak-inequality endpoints](../LeanInfoTheory/Shannon/SourceChannelSymbolError.lean) · [Examples](../LeanInfoTheory/Examples/SourceChannelSymbolError.lean)

**[Current] General-prior iid type probabilities.** At positive length, support inclusion gives the mass of each word and the whole class in nats, together with both KL bounds. An observed symbol with zero prior mass gives an impossible class and infinite canonical KL. The four permanent numerical checks include a sparse prior with finite divergence. The cumulative review and final-source records govern closure. [C40 handoff](handoffs/chunk-39.md) · [Step notes](plans/release-3-chunk-39-notes.md)

C38.06's supported completion receipt was inspected: closure `eb8e38e499788244176aaf1451e804cfc605ff1a2e496cb7dd5acf223b61943c`, F `c6c395812b68152ebd2563d7eeab06aa10816e4224360ef7d47caae3c3de7511`. This resolves its pre-final public wording through the actual private record. C36, C37 and C38 mathematics remains closed; each complete clean-checkpoint suite/hygiene qualification remains separately outstanding. C39 planning carries the documented iid-equation ownership correction forward.


**[Current] C38.06 — Cumulative review reconciled; final records govern closure.**
C38 implements exact multinomial counting and both positive-length entropy
bounds on C37's original class, plus the independent own-law iid seed and
permanent binary, biased, pure, sparse, boundary and public-interface consumers.
The [C39 handoff](handoffs/chunk-38.md) records the five exact public signatures,
focused imports, source/consumer locations, source adaptations and all seventeen
criteria. C38.05 is closed by receipt
`48ac467748bb373002fdbba4b9b534fd86caa6f06e271c550f9dc01640284045`.
C38.06 admission/exact-F applicability: verified C38.05 F `ccd27dc6b07fac07d9647beb9fd6bfb6e1d91391f058772238558d62f8326e42` with no source difference, then admitted only C38.06; original records in `.lit-review/setup/c38-06-20261118/`.
The initial cumulative compatibility check failed on duplicate generated
iid-equation ownership in AEP/Bounds. Seven C38-only proof-body sites now use
definitional finiteProduct conversion; mathematics, public contracts, imports
and acceptance policy remain unchanged. Fresh corrected focused, compatibility, trust and documentation gates pass;
the validation index binds their actual receipts and source applicability. The baseline remains 913 declarations in 76 modules,
94 simp names and root direct/reachable/export counts 2/5/92.
Cumulative validation: `.lake/compatibility/c38-06-validation-20261118/index.json` (original commands, outputs, actors and source maps; the generated/static records are sealed before review capture). Fresh independent cumulative review (`c38c67f0b6c044aff0a5c5630554d31dc033d7fce7353d68af1a2f19ff7e0db3`) marks the four selected
criteria and all seventeen chunk criteria SATISFIED, without material findings; the
parent agrees in `b95f53aa4c31515e03695a491b0d2712d2657629a66dfbc2fa2abeb722ad930a`. Final applicability is governed by
`.lit-review/setup/c38-06-20261118/final-checks.json`; actual closure is governed by
`.lit-review/setup/c38-06-20261118/completion.json`, not earlier step reviews.
General-prior probabilities and KL remain C39 work. C36/C37 mathematics stays
closed; their complete clean-checkpoint suite/hygiene qualifications and C38's
own clean qualification remain separate outstanding obligations.
[Evidence and limits](plans/release-3-chunk-38-notes.md#c3806--cumulative-qualification-and-c39-handoff)

**[History] C38.05 — Permanent type-class consumer candidate.**
The selected work adds private numerical and public-interface consumers in
[Examples.TypeClass](../LeanInfoTheory/Examples/TypeClass.lean): the binary
`(2,1)` class of three words, a positive-length pure class, the sparse
`(2,2,0)` class on `Fin 3`, retained empty/singleton boundaries, and arbitrary
count/denominator-witness callers. The biased length-four comparison distinguishes
larger class size from greater probability under one fixed law. The generic caller
recovers the ENNReal own-law event identity with explicit finite-mass conversion.
Focused/static and fresh compiled checks pass. Independent review satisfies all
five selected criteria without material findings; parent reconciliation agrees.
Final source qualification/private receipt govern closure.
The unchanged compiled surface is 913 declarations in 76 modules, simp 94 and
root direct/reachable/export counts 2/5/92; no public growth is introduced.
C38.06 is not started and retains cumulative qualification and the C39 handoff.
General-prior/KL work remains C39. C36/C37 clean-checkpoint qualifications remain
outstanding separately, without reopening their mathematics.
[Evidence and limits](plans/release-3-chunk-38-notes.md#c3805--permanent-type-class-consumers-18-november-2026)

**[History] C38.04 — Type-class entropy lower-bound candidate.**
The [TypeClassBounds owner](../LeanInfoTheory/Shannon/TypeClassBounds.lean) now
proves `exp (n H(q))/(n+1)^k ≤ card T(q)` at positive length, completing the
implemented pair of entropy estimates on C37's original class. The approved
division-free factorial argument proves a mode of count-vector probability
under the fixed empirical law, with exact weight sum `n^n`. A private real
iid-event bridge and an explicit zero ENNReal event handle sparse competitors;
the polynomial retains the full ambient alphabet. A generic permanent caller
pairs both inequalities. The natural machinery includes length zero, while
empirical laws still require positive length.
C38.03 closure and exact final source were verified before conditional selection.
The production focused build and fresh compiled retention/boundary checks pass:
913 declarations in 76 modules, all 912 incoming rows retained, root 2/5/92 and
simp 94 unchanged. Focused/static checks pass, and independent review satisfies
both selected criteria without material findings; parent reconciliation agrees.
Final validation and the private receipt govern closure. Detailed fixtures remain C38.05; cumulative validation,
fresh review and the maintained C39 handoff remain C38.06. General-prior/KL work
remains C39. C36/C37 mathematics is closed; their clean-checkpoint suite/hygiene
qualifications remain outstanding separately.
[Evidence and limits](plans/release-3-chunk-38-notes.md#c3804--count-vector-mode-and-entropy-lower-bound-18-november-2026)

**[History] C38.03 — Type-class entropy upper-bound candidate.**
The [TypeClassBounds owner](../LeanInfoTheory/Shannon/TypeClassBounds.lean) proves
`card T(q) ≤ exp (n H(q))` at positive length for every admissible count index.
The proof uses C38.02's own-law class identity, probability at most one and
positive exponential cancellation. Zero-count symbols remain in the alphabet;
no full-support or positive-entropy assumption is added. A private generic
caller covers both a supplied index and `wordType x`.
Focused/static and compiled retention/boundary checks pass. Independent review
satisfies C38.03-UPPER without material findings, and parent reconciliation agrees.
Final validation and the private receipt establish closure. The inventory is 912 declarations in 76 modules,
with all 911 incoming signatures unchanged, root exports 92 and simp names 94.
C38.02 closure and exact final source were verified before conditional selection.
At that checkpoint the lower bound remained C38.04, detailed fixtures C38.05
and cumulative closeout/C39 handoff C38.06. C36/C37 clean-checkpoint qualifications remain outstanding.
[Evidence and limits](plans/release-3-chunk-38-notes.md#c3803--entropy-upper-bound-18-november-2026)

**[Current] C37.07 — Symbol counts, type classes and empirical laws.**
For a word `x : Fin n → A`, `symbolCount x a` counts the positions carrying
`a`. On a finite alphabet the counts sum to `n`. The index `wordType x` has
these counts as its underlying function. At length zero the only admissible
count vector is zero, including on the empty alphabet. Every admissible
vector is realized by a word. Its `typeClass` is the finset of words with
that vector, and every word belongs to exactly one such class. Reordering
positions preserves membership in every class. For an alphabet of size
`k`, the number of distinct types is at most `(n + 1) ^ k`.
At positive length, `empiricalPMF hn t` assigns each label its count divided
by `n`. Its actual support contains exactly the labels with positive counts.
An equivalence converts counts to laws with an exact denominator witness
and back. Both round trips recover the supplied object; empirical-law
equality characterizes membership in the same type class.
Permanent binary, sparse and boundary consumers now exercise the interface,
including an impossible denominator and weighted partition over all classes.
Cumulative primary validation and the maintained C38 handoff cover the entire
interface. Actual review and closure are established by
`.lit-review/setup/c37-07-20261117/completion.json` and its linked records.
C37 has no clean checkpoint; its complete clean suite and hygiene
remain outstanding, separately from C36.
[Final contracts, cumulative criteria and C38 handoff](handoffs/chunk-37.md)
[Permanent consumers](../LeanInfoTheory/Examples/WordType.lean)
[Focused owner](../LeanInfoTheory/Shannon/WordType.lean) · [Step notes](plans/release-3-chunk-37-notes.md)

**[History] C36.06 — Finite binary variable-length source coding.**
For a finite PMF, a prefix encoder on its positive support attains the least
mean length. Every prefix encoder has mean at least the entropy in bits,
and the rounded Shannon encoder has mean strictly below that entropy plus
one. For a positive iid block length `n`, the attained optimum per symbol
lies in `[natsToBits (entropy p), natsToBits (entropy p) + 1/n)`. The
private C36.06 receipt records supervised closure. The C36 candidate's
complete clean-checkpoint suite and hygiene gate remain outstanding.
[Contracts and C40 endpoint ledger](handoffs/chunk-36.md#c40-endpoint-ledger) ·
[Qualification and review identities](handoffs/chunk-36.md#qualification-and-review-identities)

**[History] C36.05 — Binary prefix-length examples.**
A dyadic law attains its entropy of `3/2` bits and a Boolean point mass
attains zero with the empty word. For the biased Boolean law with masses
`(3/4, 1/4)`, the rounded Shannon code averages `5/4` bits and the optimum
is one. A joint code for two iid draws averages `27/16` bits per pair,
strictly improving on the two bits used by concatenated one-symbol codes.
[Word assignments and exact comparisons](plans/release-3-chunk-36-notes.md#c3605--permanent-examples)

**[History] C36.04 — Optimal prefix length per iid source symbol.**
For every positive block length `n`, a prefix encoder on the positive
support of the whole iid block attains the block optimum. Dividing its
mean length by `n` gives at least the one-symbol entropy in bits and
strictly less than that entropy plus `1/n` bits per symbol.
[Iid block theorem and focused caller](plans/release-3-chunk-36-notes.md#c3604--per-symbol-bounds-for-iid-blocks)

**[History] C36.03 — An attained minimum for binary prefix coding.**
For every finite source, some prefix encoder on its positive support
attains `optimalPrefixLength p`. This least expected length lies in
`[natsToBits (entropy p), natsToBits (entropy p) + 1)`.
[Scalar optimum and caller](plans/release-3-chunk-36-notes.md#c3603--an-attained-scalar-optimum)

**[History] C36.02 — A prefix code with Shannon lengths.**
On each positive atom of mass `m`, one binary prefix encoder assigns a
word of length `⌈−log₂ m⌉`. Its mean length is strictly below
`natsToBits (entropy p) + 1`. At mass one the prescribed word is empty.
[Shannon witness and its focused caller](plans/release-3-chunk-36-notes.md#c3602--a-prefix-code-with-shannon-lengths)

**[History] C36.01 — Entropy lower bound for every binary prefix code.**
The mean codeword length sums over the finite PMF's positive support.
C35 Kraft necessity gives a lower bound of `natsToBits (entropy p)` for
every prefix encoder on those labels, including a singleton encoded by
the empty word. [Contracts and step evidence](plans/release-3-chunk-36-notes.md)

**[History] C35.04 — Binary Kraft theorem and C36 handoff.**
For binary words indexed by a finite alphabet, the prefix condition implies
the real Kraft bound. Conversely, the bound on prescribed natural lengths
gives a prefix assignment with the requested length at every original label.
C36 can take the alphabet to be the positive support of its finite PMF. A
point mass then needs only the empty word at a known symbol count.
[C35 contracts, consumers and cumulative evidence](handoffs/chunk-35.md)

**[History] C35.03 — Binary prefix-code examples (14 November 2026).**
The permanent examples exercise both Kraft directions on three named labels,
including repeated lengths, strict slack and an impossible budget. A Boolean
point mass uses the empty word on its one supported label. The singleton
example checks separately what happens when the symbol count is known and
when it must be recovered from the bits. [Examples and step evidence](plans/release-3-chunk-35-notes.md#c3503--permanent-prefix-code-consumers)

**[History] C35.02 — Prescribed binary codeword lengths (14 November 2026).**
A finite alphabet's Kraft budget now gives a binary prefix code on the
original labels. Each label receives its prescribed length, including when
several labels request the same depth. Independent review assessed both
step criteria as satisfied. [Realization contract and proof](plans/release-3-chunk-35-notes.md#c3502--realization-of-prescribed-lengths)

**[History] C35.01 — Binary prefix codes and Kraft necessity (14 November 2026).**
The focused prefix-code owner proves the labeled Kraft inequality. An
empty codeword contributes exactly one on its singleton label type.
Realization of prescribed lengths is the next separately selected step.
[C35.01 evidence](plans/release-3-chunk-35-notes.md)

**[History] C34.04 — Separation package and C35 handoff (14 November 2026).**
C33 constructs one all-length family below capacity. C34 rules out vanishing
reconstruction error above capacity for every deterministic word encoder and
decoder, using the same error in both directions. Equality and a strong
converse remain outside the contract. The independent prefix-code package is
next in the release map. [Public contracts, examples and qualification](handoffs/chunk-34.md)

**[History] C34.03 — Examples for both separation directions (14 November 2026).**
The examples exercise a two-bit collision, a biased source on a constant-output
channel, and singleton and empty words. A separate two-import caller passes a
family constructed by C33 directly into the C34 converse and rules out any
vanishing-error pair above capacity. [Step notes](plans/release-3-chunk-34-notes.md)

**[History] C34.02 — Vanishing reconstruction error (14 November 2026).**
For every family of total encoders and reconstruction decoders, vanishing C33
block error implies `entropy p ≤ channelCapacity W`. Dividing the finite bound
on the positive-length tail makes the Fano overhead vanish. Combined with C33,
this gives achievability strictly below capacity and rules out vanishing error
strictly above it. These results leave equality and a strong converse undecided.
[Step notes](plans/release-3-chunk-34-notes.md)

**[History] C34.01 — Finite source–channel converse (14 November 2026).**
For any total encoder and reconstruction decoder, iid block entropy is at most
blocklength times channel capacity plus the weak Fano correction in C33's actual
block error. The proof uses the induced input distribution even when its coordinates
are dependent. The bound holds at length zero.
[Step notes](plans/release-3-chunk-34-notes.md)

**[History] C33.06 — Direct separation and the C34 handoff (14 November 2026).**
C33 supplies the arbitrary-map block error, the finite composition bound at the
source-induced prior, and one all-length family below capacity. The maintained
handoff identifies the joint law for Fano, its input/output projection for block
capacity and the comparison C34 still needs. It indexes all fifteen C33 criteria,
their consumers, and the cumulative checkpoint and review records.
[C34 handoff](handoffs/chunk-33.md) · [Step evidence](plans/release-3-chunk-33-notes.md)

**[History] C33.05 — Biased-source erasure example (14 November 2026).**
For a Boolean source with true mass 3/4 and a binary erasure channel with
erasure probability 1/8, capacity exceeds entropy by exactly
`(3/8) * Real.log (9/8)` nats. The example takes one pair of word maps from
the direct theorem and uses it for every positive error tolerance.
[Example and step evidence](plans/release-3-chunk-33-notes.md)

**[History] C33.04 — Direct lossless source–channel separation (14 November 2026).**
For a finite iid source and a finite memoryless channel with one use per
symbol, a strict entropy–capacity gap gives deterministic word encoders and
decoders whose reconstruction error tends to zero. The component budgets fit
eventually. The construction supplies total maps at all remaining lengths.
[Theorem and step evidence](plans/release-3-chunk-33-notes.md)

**[History] C33.03 — Collision and repair examples (14 November 2026).**
The two length-one examples exercise the finite composition bound on C32's
original four-label code. Concentrating the source on the never-decoded label
gives reconstruction error 1 and uniform channel error 1/4. For a many-to-one
compressor, a wrong channel decision repairs a source error with probability
3/8. The full reconstruction error is 1/8.
[Finite examples and step notes](plans/release-3-chunk-33-notes.md)

**[History] C33.02 — Finite composition error (14 November 2026).**
For source and channel codes at a common message budget, the new theorem
bounds reconstruction error by the source error plus channel error averaged
under the source encoder's image law. A restricted channel code also admits
the sharper maximum over its embedded original rows.
[Implementation and review](plans/release-3-chunk-33-notes.md)

**[History] C33.01 — Block reconstruction error (14 November 2026).**
The lead approved C33 revision 2 and selected the shared finite experiment.
For arbitrary total word encoder `E` and decoder `D`, the source word has
iid law `q`. Conditional on word `s`, the channel output has the memoryless
row at `E s`. The error event is `D y ≠ s`. Projecting the same pair to
`(E s, y)` gives the input/output joint at prior `q.map E`, including
when source words collide. This identity is a development consumer for C34.
See the [C33.01 notes](plans/release-3-chunk-33-notes.md) for validation and
review status. [Approved plan](plans/release-3-chunk-33.md)

**[History] C32.06 — Cumulative qualification and C33 handoff (13 November 2026).**
C32.05's supported closure, original report/reconciliation and exact final
source, Git state and installed environment were verified before only Step 6
was admitted. All C32 mathematical endpoints are delivered: index-specific
row error and actual priors; total retained-label restriction; ceiling-half
selection and exact positive budgets; positive-length `log 2/n` rate loss;
and one full retained family with vanishing maximal error and the original
eventual rate floors. One exact-budget family is fixed before every sequence
of priors in the permanent C33-facing caller. Its rate guarantee stays on L.
The [maintained C33 handoff](handoffs/chunk-32.md) gives all sixteen public
names, focused imports, exact statements, collision/fallback and boundary
calculations, source adaptations, earlier finding dispositions and the full
fifteen-criterion matrix. C33 owns eventual budget fitting, exceptional short
lengths, the actual joint reconstruction inequality and biased-source test.
The supported surface is 873 names / 66 modules; all 857 C31 manifest records
remain, root 2/5/92 and reviewed simp 94 are unchanged. C32.06 adds no Lean
declaration, import, attribute, growth policy or pin. A targeted operational
proof rewrite removes an unused compiler-generated congruence-helper collision;
the theorem statement and mathematical argument are unchanged. Fresh cumulative gate
records, named compiled retention, exact separately authorized clean-checkpoint
qualification, original independent review, parent reconciliation and final
source applicability are bound by
`.lit-review/setup/c32-06-20261113/completion.json`. Source and checks are
validation ready; the supported private record alone establishes closure.
The main Desktop checkout and unrelated work are preserved. No release,
publication, or C33 plan/implementation is started by this closeout.
[Approved plan](plans/release-3-chunk-32.md)

**[History] C32.05 — Collision, boundary and C33 consumers (13 November 2026).**
C32.04's supported closure, original report/reconciliation and exact final
source, Git state and environment were checked before only Step 5 was admitted.
The permanent four-index collision consumer has uniform error 1/4 but error
one under the never-decoded index's point mass. The returned three-index
embedding has range {0,1,2}; its restricted code has maximal error zero.
The permuted odd-five fixture checks range {1,3,4} and count three, independent
of enumeration. Zero mean, singleton codes at any length and empty words are
covered, including the zero-length M=2 threshold tie. A length-one M=4,K=1
calculation rules out extending the half-budget rate guarantee to arbitrary K.
The C33-facing consumer opens one C31 witness, keeps its full retained
family and rate floors, and selects an exact-budget restricted family for
each fitting positive budget sequence before all priors. Its actual errors
are bounded by the full family's vanishing maxima for every prior sequence,
including pushforward laws and point masses on the same code at each length.
The rate guarantee remains on the full retained count L. C33 owns eventual
budget fitting, exceptional lengths and the joint reconstruction bound.
No public declaration or supported import changes: 873 names / 66 modules,
root 2/5/92, reviewed simp 94, policies and pins retained. The finite consumer
adds only CodingRate for the required rate counterexample. Strict focused,
static and fresh all-project axiom checks passed. The original independent
report satisfies all three criteria with no findings; parent reconciliation
accepts those assessments. Historical compiled compatibility retains its
C32.01 attribution. Only three Markdown review records change after R; all
Lean and generated source, policies and pins remain byte-identical. Final
static and exact R-to-F checks govern applicability. Scoped closure follows
`.lit-review/setup/c32-05-20261113/completion.json`. C32.06 retains cumulative
qualification and the maintained C33 handoff and is unselected.
[Approved plan](plans/release-3-chunk-32.md)

**[History] C32.04 — Rate loss and one expurgated family (13 November 2026).**
C32.03's actual closure, original clean report/reconciliation and exact final
source, Git state and environment were verified before only Step 4 was admitted.
The scalar rate lemma in `CodingRate` bounds the loss by `log 2/n` nats per
use for `n>0` and `M≤2L`, with positive retained budget derived from `M≥1`.
The new focused `OperationalExpurgation` owner takes one supplied family
and its error limit/rate-floor components. It selects full good-set codes
at every length, returns their exact range and restriction identities,
bounds each maximum by twice the original uniform error, and proves those
maxima vanish. One retained family serves every eventual rate tolerance.
The rate estimate applies at positive lengths to that full retained count;
the finite identities and error bound also hold at zero length.
The consumer opens one actual C31 witness and specializes two positive
tolerances on the same returned family. The owner imports only finite
expurgation and CodingRate; only the consumer adds OperationalCapacity.
The source inventory has grown from 871 to 873 names and 65 to 66 supported
modules. All 871 prior records are retained; root 2/5/92, reviewed simp 94,
all retained imports and pins are preserved. The new owner and full-umbrella
import follow the reviewed growth approval. Strict focused builds, static and
owner-only compiled signatures/targeted axioms passed. The bound independent
report satisfies both criteria without findings; parent reconciliation accepts
both assessments. Full historical compiled and whole-project axiom results
retain their C32.01 attribution, and cumulative clean qualification remains
C32.06. Actual evidence and scoped closure follow
`.lit-review/setup/c32-04-20261113/completion.json` when established.
C32.05 retains the numerical boundary fixtures and exact-budget/prior-sequence
caller and awaits selection. [Approved plan](plans/release-3-chunk-32.md)

**[History] C32.03 — Good-index counts and exact budgets (13 November 2026).**
C32.02's closure, original review/reconciliation and exact final source,
Git state and environment were verified before only Step 3 was admitted.
The finite owner counts the entire set of indices with row error at most
`2e`, obtaining `(M+1)/2` as a lower bound. At zero mean every row error
vanishes and all indices are good; ties at the threshold remain.
The exact-budget theorem returns an embedding whose range is precisely
that good set. For every fitting positive requested budget it selects one
restriction of the original code, then bounds its maximal error and its
actual error under every prior by `2e`. Consumers exercise arbitrary
budgets, the full retained count, budget one, point masses, odd counts and
zero mean. No positive-length hypothesis is used in these finite results.
The source inventory has grown from 869 to 871 supported names in the same
65 modules, with all 869 incoming source records retained. Root 2/5/92,
reviewed simp 94, imports and pins are unchanged. Focused builds, static,
compiled signatures and targeted axiom checks passed. The bound independent
report satisfies both criteria with no findings, and the parent accepts both
assessments after reconciliation. Complete historical compiled and whole-project
axiom results retain their C32.01 attribution; cumulative clean qualification
remains C32.06. Actual evidence and scoped closure follow
`.lit-review/setup/c32-03-20261113/completion.json` when established.
C32.04 retains the rate estimate and lengthwise transfer and awaits selection.
[Approved plan](plans/release-3-chunk-32.md)

**[History] C32.02 — Message restriction and total decoder transport (13 November 2026).**
C32.01's supported closure, original review/reconciliation and exact final
source were verified before the conditional instruction admitted only Step 2.
The focused owner now restricts along an embedding of retained indices and
takes an explicit retained fallback. Every formerly correct decision for a
retained index remains correct on every output, and each retained row error
can only decrease.
The consumer compares arbitrary-prior error with the old error under
`π.map i` and applies restriction twice. On the four-index collision code,
retaining old labels 0 and 3 gives uniform error 1/2 with new fallback 0
(old label 0) and zero with new fallback 1 (old label 3). The old four-label
uniform mean is 1/4. The supported surface is 869 names in the same 65
modules, with all 866 incoming source records retained.
The existing imports, root 2/5/92, reviewed simp 94 and pins are preserved.
Focused, static and new-signature/axiom checks passed. The independent report
satisfied both criteria; its sole fallback-index wording finding is resolved.
Full historical compiled and whole-project axiom checks retain their C32.01
attribution. Actual evidence, reconciliation and scoped closure follow
`.lit-review/setup/c32-02-20261113/completion.json` when established.
C32.03 retains counting and expurgation and awaits selection.
[Approved plan](plans/release-3-chunk-32.md)

**[History] C32.01 — Sent-index, arbitrary-prior and maximal error (13 November 2026).**
The lead approved revision 2 and selected only Step 1 with review. The focused
`Shannon.ChannelCodeExpurgation` owner defines each sent-index error using
its actual memoryless row and total decoder. Its arithmetic mean equals the
released uniform error. The arbitrary-prior quantity is the actual joint-law
Fano error, with weighted-sum, uniform and point-mass identities. A finite
maximum characterizes common row bounds and controls every prior on the
same code. The focused consumers cover generic probability ranges, repeated
codewords with unequal row errors, sparse priors and empty zero-length words.
The supported surface is 866 names in 65 modules, retaining all 857 C31 names. Root
2/5/92, reviewed simp 94 and dependency pins retain their C31 values.
Actual validation, original independent review, reconciliation and scoped
closure follow `.lit-review/setup/c32-01-20261113/completion.json` when
established. C32.02–06 retain decoder transport, expurgation, rates and C33
handoff. [Approved plan](plans/release-3-chunk-32.md)

**[History] C31.05 — Cumulative qualification and C32 handoff (12 November 2026).**
C31.04's closure, original clean review and exact final source were verified
before only the final C31 step was admitted. The five supported declarations
supply the one-family predicate, singleton zero witness, strict-subcapacity
direct theorem, same-family converse and least-upper-bound characterization.
The permanent conditional C32 caller retains one witness before any proposed
budget and tolerance, then transfers its rate floor under a log 2/n loss using
delta/2. It constructs no retained code or error guarantee. The
[maintained handoff](handoffs/chunk-31.md) and
[thirteen-criterion matrix](plans/release-3-chunk-31-notes.md#complete-cumulative-criterion-matrix)
record exact interfaces, consumers, source adaptations and C32 responsibilities.
The supported surface stays 857 declarations / 64 modules, with root 2/5/92,
reviewed simp 94 and pins preserved. Actual fresh cumulative validation,
separately authorized matched clean-checkpoint qualification, original review,
reconciliation, helper restoration and exact-source closure follow
`.lit-review/setup/c31-05-20261112/completion.json` when established. Readiness
alone establishes no closure. C32 remains unstarted. [Approved plan](plans/release-3-chunk-31.md)

**[History] C31.04 — Positive and zero-capacity channel consumers (12 November 2026).**
C31.03's closure, reconciled review and exact final source were verified before
only Step 4 was admitted. The permanent OperationalCapacity consumer now uses
the half-erasure binary channel at capacity log 2 / 2 nats per use. It proves
the positive rate log 2 / 4 achievable and specializes the least-upper-bound
statement to the computed value. For any constant output row on nonempty finite
input and finite output, it proves the achievable-rate set exactly {0}. The
singleton theorem supplies zero when strict subcapacity has no nonnegative target.
Only the development consumer adds StandardChannelCapacity as a direct import.
The supported surface remains 857 declarations in 64 modules, with producer,
root and simp boundaries preserved. Actual validation, original independent
review, reconciliation and scoped closure follow
`.lit-review/setup/c31-04-20261112/completion.json` when established.
C31.05 retains cumulative qualification and the maintained C32 handoff and has
not started. [Approved plan](plans/release-3-chunk-31.md) ·
[Step notes](plans/release-3-chunk-31-notes.md)

**[History] C31.03 — Operational capacity is the least upper bound (12 November 2026).**
C31.02's closure and exact final source were verified before admission.
The new converse applies C23 to the same positive-budget family witnessing
IsAchievableRate and intersects its rate cap with the witness's lower tail.
The least-upper-bound theorem combines this converse, strict-subcapacity
achievability and the zero-rate family. Every other upper bound is nonnegative,
and a smaller one would have an achievable midpoint above it. The same
operational predicate serves both directions, including zero-capacity leastness.
Focused consumers exercise arbitrary families and both IsLUB projections,
also specialized at capacity zero. The supported surface is 857 declarations
in 64 modules, with the root/import/simp boundaries preserved.
Actual validation, original independent review, reconciliation and closure
follow `.lit-review/setup/c31-03-20261112/completion.json` when established.
C31.04–05 retain the concrete channel tests and cumulative C32 handoff.
[Approved plan](plans/release-3-chunk-31.md) ·
[Step notes](plans/release-3-chunk-31-notes.md)



**[History] C31.02 — One subcapacity code family (12 November 2026).**
C31.01's closure and exact final source were verified before this step.
The strict-subcapacity theorem fixes one attaining input law, one intermediate
slope, and one rounded-budget code per natural length. C28 controls the literal
miss; the ceiling bounds the competing term by exp(-n*(s-R)). Both vanish.
The same selected family has the released lower rate bound for every positive
length and hence every positive operational tolerance. A focused generic
consumer extracts that family and both obligations. Expected supported growth
is 854 to 855 names in 64 modules, with root and simp boundaries preserved.
Actual checks, original independent review, reconciliation and scoped closure
follow `.lit-review/setup/c31-02-20261112/completion.json` when established.
C31.03 owns the converse and least-upper-bound theorem.
[Approved plan](plans/release-3-chunk-31.md) ·
[Step notes](plans/release-3-chunk-31-notes.md)



**[History] C31.01 — Operational rate predicate and zero witness (12 November 2026).**
The approved revision 2 selects only Step 1. The focused
`Shannon.OperationalCapacity` owner defines `IsAchievableRate` with one positive
budget and deterministic code family before both the error limit and every rate
tolerance. Uniform-message average error and rates use the released definitions.
The singleton theorem covers every length with only nonempty input and finite
output. A focused consumer specializes two tolerances on one witness; C23's
existing alternating noiseless family witnesses zero while the positive target
`log 2 / 2` has arbitrarily late failing even lengths at tolerance `log 2 / 4`.
The supported surface has 854 declarations in 64 modules, with the
lightweight root and 94-name reviewed simp boundary preserved. Actual validation, original independent review, reconciliation and
scoped closure follow `.lit-review/setup/c31-01-20261112/completion.json` when
established. Subcapacity achievability and the operational converse/LUB remain
C31.02–03. [Approved plan](plans/release-3-chunk-31.md) ·
[Step notes](plans/release-3-chunk-31-notes.md)


**[History] C30.06 — One-shot qualification and C31 handoff (11 November 2026).**
C30.05's supported closure and exact382-entry source/environment/Git check
admitted only the final C30 step. Four theorems bound ensemble error, select a
supported book, return a code at the caller's original n/M with released error,
and specialize C27's literal strict threshold. Arbitrary word laws and dependent
competitors sharing one output retain their meaning. Five permanent consumers
cover sparse selection at mean 5/16, boundary codes and C31's identical finite
miss, binary bounds 5/8 and 19/24, and ternary bounds 11/32 and 2/5 on one supported
code per example. At log(8/3), positive-mass ties fail: miss 3/4, independent
pass 1/16. Every constant decoder at two uniform messages has error 1/2.
Selected-code numbers remain upper bounds.
The [maintained C31 handoff](handoffs/chunk-30.md) and fourteen-criterion matrix
link exact headers/imports and the compiling finite caller. Registered source
adaptations and package 2 effort are reconciled. The supported API stays 852
declarations in 63 modules; no new attribute, root import or pin is added.
Actual fresh checks, exact clean-checkpoint authority/full-suite results,
original cumulative review, reconciliation and closure follow
`.lit-review/setup/c30-06-20261111/completion.json` when established. Earlier
passes and source readiness alone do not establish final qualification.
C31 owns one code family, the rate-margin limits and operational capacity;
it is not started.
[Approved plan](plans/release-3-chunk-30.md) · [Cumulative matrix](plans/release-3-chunk-30-notes.md#complete-cumulative-criterion-matrix)

**[History] C30.05 — Ternary one-shot improvement and threshold ties (11 November 2026).**
After C30.04's supported closure and exact 381-entry source/environment/Git
verification, the selected ternary fixture uses the noiseless `Fin 3` channel
at n=1, M=2 with prior masses 3/8, 3/8, 1/4. At log(5/2), the global strict
event is symbol equality: true miss zero and independent false match 11/32.
One supported code with its acceptance decoder has released error at most
11/32 and at most 2/5. A separate caller uses the public threshold theorem.
Both bounds are strictly below the exact error 1/2 of every constant decoder
with two uniform messages, regardless of encoder or chosen label.
At log(8/3), the first two positive-mass diagonal atoms tie and fail, leaving
joint miss 3/4 and independent pass probability 1/16. The numerical guarantees
are upper bounds, not asserted exact errors of the selected code.
All new helpers remain private in the development Examples aggregate. The
supported API stays at 852 declarations in 63 modules. Actual focused/static,
fresh all-project axioms, matched earlier compiled API evidence, original
review/reconciliation and scoped closure follow
`.lit-review/setup/c30-05-20261111/completion.json` when established.
C30.06 owns cumulative qualification and the maintained C31 handoff; C31 owns
asymptotic achievability and operational capacity.
[Approved plan](plans/release-3-chunk-30.md) · [Step notes](plans/release-3-chunk-30-notes.md)

**[History] C30.04 — Noisy binary one-shot bounds (11 November 2026).**
The conditional request admitted C30.04 after C30.03's supported closure,
original review/reconciliation and exact 380-entry source, environment and Git
verification. The new development binary fixture uses the released BSC with
crossover 1/8 at n=1, M=2 and threshold log(3/2). Its strict event is matching
bits; the true miss is 1/8, the independent false match 1/2, and the exponential
relaxation 2/3. One supported code with its acceptance decoder has released
error at most 5/8 and at most 19/24. These are bounds, not exact code errors.
A separate consumer also instantiates the public threshold theorem.
The supported API stays at 852 declarations in 63 modules; the additional
private fixture belongs only to the development Examples aggregate.
Actual fresh checks, matched earlier API evidence, original review/reconciliation
and scoped closure follow `.lit-review/setup/c30-04-20261111/completion.json`
when established. C30.05 owns the ternary bounds/tie/comparison, C30.06 the
cumulative qualification and handoff, and C31 asymptotic achievability/capacity.
[Approved plan](plans/release-3-chunk-30.md) · [Step notes](plans/release-3-chunk-30-notes.md)

**[History] C30.03 — Supported codes and strict-threshold error (11 November 2026).**
After C30.02's interrupted closeout was safely finished and its exact final source
verified, the lead's sequential instruction admitted C30.03. The acceptance-event
theorem now returns an actual `BlockChannelCode X Y n M` in the sampling support,
with its decoder identified and its released `errorProbability W hM` bounded.
A private fixed-book identity carries C30.02's same witness into this result.
The threshold theorem keeps that code and the literal C27 miss, replacing the
false-match probability by exp(-t) for every real t. The finite C31-style consumer
uses iid words, the exact rounded message budget, and C28's identical miss event;
its limit and budget imports remain consumer-side. Singleton and zero-length
empty-alphabet cases, ties and negative-threshold null atoms are covered.
The source inventory contains 852 declarations in 63 supported modules.
Actual checks, original review/reconciliation and scoped completion follow
`.lit-review/setup/c30-03-20261111/completion.json` when established.
Numerical examples remain C30.04–05, cumulative qualification/handoff C30.06,
and asymptotic achievability and operational capacity C31.
[Approved plan](plans/release-3-chunk-30.md) · [Step notes](plans/release-3-chunk-30-notes.md)

**[History] C30.02 — Supported raw-channel book extraction (11 November 2026).**
The conditional request selected Step 2 after C30.01's supported closure,
original review/reconciliation and exact final source matched the checkout.
`exists_mem_support_codebook_error_le` returns a book in the actual iid
sampling support with its explicit uniform row-error mean bounded by the
sent miss plus competing passes. A private finite-support minimum attains
error at most the weighted mean first. The sparse repeated-bit regression
uses that selector's witness at mean 5/16 to force distinct supported words
and zero error. The weaker event bound is 5/8. The general caller keeps the
focused import, and the separate sparse development example reuses C29's
private fixture arithmetic. The source inventory contains 850 declarations
in 63 supported modules. Actual validation, original independent review,
reconciliation and scoped closure follow
`.lit-review/setup/c30-02-20261111/completion.json` when established.
The released-error code and strict threshold are C30.03. C31 owns asymptotic
achievability and operational capacity.
[Approved plan](plans/release-3-chunk-30.md) · [Step notes](plans/release-3-chunk-30-notes.md)

**[History] C30.01 — One-shot ensemble error bound (11 November 2026).**
The lead accepted C30 revision 2 and selected only Step 1 with review.
The new `Shannon.ChannelCodingOneShot` owner proves
`mean_codebookOutputLaw_error_le` for arbitrary word laws and raw block
channels, with an arbitrary output alphabet. Expected uniform-message error
is at most the sent miss plus `M - 1` competing passes under the same output
law. The focused examples check arbitrary/Nat outputs, coincident rivals,
strict event containment and singleton budgets. The generated source inventory contains
849 declarations in 63 supported modules. All 848 incoming records, released
601/811 contracts, root 2/5/92 and reviewed simp 94 remain validation controls.
Actual validation, original independent review and reconciliation are retained
under `.lit-review/setup/c30-01-20261111/`. Supported scoped completion
follows its `completion.json` when established. Supported-book extraction,
released-error code existence and strict-threshold specialization remain
later C30 steps. C31 owns asymptotic achievability and operational capacity.
[Approved plan](plans/release-3-chunk-30.md) · [Step notes](plans/release-3-chunk-30-notes.md)

**[History] C29.05 — Cumulative qualification and the C30 handoff (10 November 2026).**
The conditional request selected only Step 5 after C29.04's supported closure,
original review/reconciliation and all 369 final source entries, environment,
protected Git state and nine installed dependency pins matched the main checkout.
All six approved mathematical declarations are implemented, with arbitrary word
laws, whole-experiment sent/competing projections, the total first-match decoder,
and equality with the released average error at the caller's original n and M.
The [maintained C30 handoff](handoffs/chunk-29.md) gives exact headers/imports,
the compiling literal-event caller, fixed-book and weighted examples, first-match
semantics, and the C30/C31 boundaries. The
[fourteen-criterion matrix](plans/release-3-chunk-29-notes.md#complete-cumulative-criterion-matrix)
maps every execution criterion to its source, permanent consumer and checks.

The surface remains 848 declarations in 62 supported modules. Both released
601/811 contracts, C28's 842 records, all 848 incoming C29 records, root 2/5/92
and reviewed simp 94 remain exact controls. Main focused/static/documentation
checks, the separately authorized clean-candidate suite, cumulative independent
review and final applicability have distinct records under
`.lit-review/setup/c29-05-20261110/`. Their preparation grants no passing credit.
Actual scoped completion follows that directory's `completion.json` when
established. C30's event inclusion, union bound and supported-book extraction,
and C31's achievability, require their own chunk selection. API-doc generation
and publication are separate milestones.

**[History] C29.04 — Ensemble error and released code error (10 November 2026).**
C29.03's supported closure, original review/reconciliation and all 369 final
source entries, environment and protected Git state were verified before
the conditional request admitted only Step 4. The new equality averages
the actual sampled-book decoder-error event uniformly over transmitted
indices and identifies it with the book-mass-weighted mean of the realized
code's released `errorProbability W hM`, at the original n and M. The word
law q remains arbitrary. The focused owner adds TotalVariation for its
existing finite real event-mass formula; the lightweight root stays fixed.
The permanent literal strict-event caller accepts any real per-message bound.
Singleton/empty-length checks and the asymmetric 13/32 and correlated-word
5/16 examples exercise the averaging law. The surface is 848 declarations
in 62 supported modules. All incoming 847 records, C28's 842, both released
baselines and root/simp boundaries remain validation controls. Actual checks,
original independent review, reconciliation and final applicability are
retained under `.lit-review/setup/c29-04-20261110/`. Supported scoped closure
follows its `completion.json` when established. Cumulative validation and
the maintained C30 handoff remain Step 5.
[Approved plan](plans/release-3-chunk-29.md) · [Step notes](plans/release-3-chunk-29-notes.md)

**[History] C29.03 — A total acceptance-event decoder (10 November 2026).**
C29.02's supported closure, original review/reconciliation and exact final
source, environment and protected Git state were verified before the
conditional request admitted only Step 3. The realized book is the encoder
at its original n and M. The total decoder returns the least passing message
index, or index zero when none passes. Both alphabets are arbitrary and equal
words retain their distinct indices. The public unique-pass implication and
focused caller use C27's literal strict threshold event without C26 or C28
premises. Private examples check the duplicate book (0,1,1), empty passing
set with a nonzero transmitted index, and every singleton-message decoder.
The surface is 847 declarations in 62 supported modules. All incoming 845
records, C28's 842, both released baselines and root/simp boundaries remain
validation controls. Actual validation, original independent review,
reconciliation and final applicability are retained under
`.lit-review/setup/c29-03-20261110/`. Supported scoped closure follows its
`completion.json` when established. The error averaging identity remains Step 4.
[Approved plan](plans/release-3-chunk-29.md) · [Step notes](plans/release-3-chunk-29-notes.md)

**[History] C29.02 — Competing pairs in the ensemble (10 November 2026).**
C29.01's actual closure and exact final source, environment and protected Git
state were verified before the conditional request admitted only Step 2.
The new competing-word/output pushforward uses the same retained book/output
experiment and gives `indepProd q (q.bind K)` for each index distinct from
the transmitted index. Its output alphabet is arbitrary. The generic event
caller and Nat specialization preserve that generality. The permanent uniform
binary check contrasts a fixed book's pure pair with the ensemble's four
equiprobable pairs. The asymmetric one-letter fixture computes output masses
7/8 and 1/8 and the sent/competing masses 0 and 3/32 at (0,1).
The surface is 845 names in 62 supported modules, with all incoming 844 records
and both released baselines retained as separate validation obligations.
Actual validation, independent review, reconciliation and final applicability
are recorded under `.lit-review/setup/c29-02-20261110/`.
Supported scoped closure follows its `completion.json` when established.
[Approved plan](plans/release-3-chunk-29.md) · [Step notes](plans/release-3-chunk-29-notes.md)

**[History] C29.01 — Random books and the sent pair (10 November 2026).**
The lead accepted C29 revision 2 and selected only its first step with review.
The focused `Shannon.RandomCodebook` owner samples M whole words independently
from arbitrary q and keeps the book together with the raw channel output at
the sent index. Its sent-pair pushforward is `PMF.channelJoint q K`.
The permanent focused consumer transports every sent-pair event with arbitrary
output alphabet and blocklength. The two additions give 844 supported names
in 62 modules, retaining C28's incoming 842 records, both released contracts
and the root 2/5/92 and simp 94 boundaries.
Fresh validation, independent review, reconciliation and final applicability
are recorded separately under `.lit-review/setup/c29-01-20261110/`.
Actual scoped closure follows its `completion.json` when established.
[Approved plan](plans/release-3-chunk-29.md) · [Step notes](plans/release-3-chunk-29-notes.md)

**[History] C28.05 — Cumulative validation, review and handoff (10 November 2026).**
C28.01–C28.04 have supported closure records. Step 4's exact final source,
environment and Git state were verified before this conditional admission.
The three public iid-density results and permanent sparse/tie consumers are
implemented. The [maintained handoff](handoffs/chunk-28.md) gives exact signatures,
domains and C31's literal n*s miss interface. The
[complete matrix](plans/release-3-chunk-28-notes.md#complete-cumulative-criterion-matrix)
maps all thirteen approved criteria. Fresh main checks, the separately authorized
clean byte-and-pin-matched candidate and its full suite, fresh independent
cumulative review, reconciliation and final applicability are separate records.
Actual closure follows `.lit-review/setup/c28-05-20261110/completion.json` when
established. That record establishes C28.05 closure. C29's entry above gives the current selection.

**[History] C28.04 — Sparse identity-channel and tie consumers (10 November 2026).**
The lead selected only Step 4 after C28.03's closure and exact final source,
environment and protected Git state were verified. The private focused examples
check uniform Boolean identity-channel diagonal support, MI = log 2, supported
block density n*log 2, zero strict miss below MI at positive lengths and miss
one at equality. The impossible 00/01 pair has block density zero, coordinate
sum log 2 and independent mass 1/16; the strict event rejects it at -1.
For the 3/4,1/4 identity input at s = log(4/3), the length-two closed miss is
9/16 entirely at equality, while the open sublevel has joint probability zero.
The same law and threshold consume C28.03's vanishing-miss limit.
No public mathematical declaration or supported import changes. The [step notes](plans/release-3-chunk-28-notes.md)
record the source adaptation and evidence. Actual validation, independent review,
reconciliation and scoped closure follow
`.lit-review/setup/c28-04-20261110/completion.json` when established.
All three independent criteria were SATISFIED and reconciled; one optional overview wording finding was corrected.
Fresh focused/static/current 842-export and maintained environment/root/axiom
checks passed; earlier released/focused-import evidence has explicit source
applicability. Final source qualification and actual private closure remain separate.
The cumulative clean suite and handoff remain C28.05, awaiting separate selection.

**[History] C28.03 — Exact iid strict-threshold miss (9 November 2026).**
After verifying C28.02's supported closure and exact final source, environment
and protected Git state, the lead's new conditional request selected only C28.03.
The focused owner derives the all-natural-index literal strict-event complement
limit at threshold `(n : ℝ) * s` for every fixed real `s < mutualInfo J`.
It reuses the closed C27 miss and the positive-length C28.02 deviation with the
full gap `mutualInfo J - s`; equality remains a miss. The focused caller composes
this exact term with an arbitrary vanishing sequence. The empty-word check gives
miss probability one for every real s. No normalization occurs at zero, and no
vanishing miss is claimed at s = MI. The [step notes](plans/release-3-chunk-28-notes.md)
give source adaptation and attributed evidence. Actual validation, independent
review, reconciliation and scoped closure follow
`.lit-review/setup/c28-03-20261109/completion.json` when established.
All three independent criteria received SATISFIED assessments with no findings
and were reconciled. Fresh focused/static/full trust checks passed, retaining
all 841 predecessor records, C27's 839 and both released baselines. Final-source
applicability and actual private closure remain separate records.
C28.04 and C28.05 await separate selection.

**[History] C28.02 — Positive-length information-density concentration (9 November 2026).**
The lead conditionally selected only Step 2 of the approved C28 revision 2 after
C28.01's supported closure and exact final-source/environment/Git correspondence
were verified. The focused owner proves a closed two-sided deviation limit on
the actual pair of iid-input/memoryless-channel word spaces at lengths `k + 1`.
Three C19 AEP limits, existing joint/marginal transports and a private union bound
give the single-letter mutual-information center in nats, allowing sparse laws
and dependence between input and output. The permanent focused caller exposes
the positive denominator. The [step notes](plans/release-3-chunk-28-notes.md) give
source adaptation and attributed evidence. Validation, review and actual scoped
closure follow `.lit-review/setup/c28-02-20261109/completion.json` when established.
Both step criteria received SATISFIED independent assessments with no findings
and were reconciled. Focused/static and the full development trust checks passed,
retaining all 840 predecessor declarations and both released baselines. The
source-qualified review and final validation records remain separate from the
actual private closure pointer.
Later steps await their own selection; skipped requests do not revive.

**[History] C28.01 — Supported iid information density (9 November 2026).**
The lead approved [C28 revision 2](plans/release-3-chunk-28.md) and selected
only its first step with review. The focused `Shannon.IidInformationDensity`
owner proves coordinate additivity on the actual joint support of iid input
and memoryless channel words, including length zero. A private supported
self-information decomposition and existing C19/product transports supply
the proof. The permanent focused consumer checks word-pair orientation and
the empty sum. The [step notes](plans/release-3-chunk-28-notes.md) record
source, validation and review applicability. Supported closure follows
`.lit-review/setup/c28-01-20261109/completion.json` when established.
The replacement independent review assessed both step criteria as SATISFIED
with no findings, and both assessments were reconciled. Fresh focused/static
checks passed. Exact correspondence of all 151 mathematical inputs and the
environment establishes applicability of the earlier compiled retention and
axiom checks, including all 839 incoming C27 declarations and both released
contracts. The step notes preserve the superseded first request and the
approved recorder recovery separately from the accepted replacement review.


**[History] C27.06 — Cumulative qualification and C28 handoff (8 November 2026).**
C27.05 closure `c714fdd975bd5956da50733b1363761b357dd21dd824b9bde7a83cbca054d90d`
and exact final source were verified before this conditional admission.
The seven planned public declarations and permanent focused consumers are
implemented. The [maintained handoff](handoffs/chunk-27.md) and
[complete criterion matrix](plans/release-3-chunk-27-notes.md#complete-criterion-to-source-and-evidence-matrix)
identify the exact laws, imports, sparse/tie cases and C28–C30 consumers.
Fresh cumulative results, the expressly authorized clean candidate and
main correspondence, original independent report, reconciliation and scoped
closure belong to `.lit-review/setup/c27-06-20261108/completion.json` when
established. That record now establishes C27.06 closure. The C28 entry above gives the current selection.

**[History] C27.05 — Permanent event-test consumers (8 November 2026).**
C27.04 closure `b57136f444371dd3062aff18f87a74bb9d03cf585e484d0da2ad5c523765df74`
and exact final source were verified before this conditional admission.
Private focused examples cover uniform noiseless Boolean input and an
input-independent channel, using C25's event-test API with Q null and J
alternative. They check impossible pairs at a negative threshold, strictness
at zero and common-null atoms. Only C27.05 is selected. Public declarations,
mathematical imports and compatibility policy are unchanged. The
[step notes](plans/release-3-chunk-27-notes.md) distinguish fresh focused,
static and all-project axiom checks from source-qualified prior compiled
compatibility evidence. The independent reviewer assessed both criteria as
SATISFIED with no findings, and both assessments were reconciled. Final
validation and supported closure follow
`.lit-review/setup/c27-05-20261108/completion.json` when established.

**[History] C27.04 — Independent-law tail (8 November 2026).**
C27.03 closure `62d449e6aafe30fac1cc59ea83607a37fc97fd6eeccbc73a6017c8d1300ae09c`
and exact final source were verified before this conditional admission.
The new finite theorem bounds the strict event under the independent law
by `exp (-t)` at every real threshold. It exposes `Finite` assumptions and
uses the existing finite-event sum through the approved TotalVariation
import. The private weighted word caller combines it with the closed joint
miss for arbitrary `n`, `k`, input-word law and block channel. Only C27.04
is selected. Focused/static, compiled compatibility and a fresh all-project
axiom component passed. All 838 preceding compiler records and both released
contracts were retained. The independent reviewer assessed both criteria as
SATISFIED with no findings, and the assessments were reconciled. Its fresh
Lean checks include zero length and zero competitors separately and together.
The [step notes](plans/release-3-chunk-27-notes.md) record the exact import
growth and attributed checks. Supported closure follows
`.lit-review/setup/c27-04-20261108/completion.json` when established.

**[History] C27.03 — Strict threshold and closed joint miss (8 November 2026).**
C27.02 closure `dcf7eb64cf6890ddbfb2e8865b8dad16d739d7fffec3fe9aa8b2720732c18d98`
and exact final source were verified before the conditional Step 3 admission.
The global event compares real masses, the supported iff uses the signed
log ratio, and the complementary J-probability equals the weak density
sublevel, including equality. The three additions need no new owner import
and no finiteness assumption. Private focused callers provide the safe
global guard, zero-joint exclusion and word-level miss specialization.
Focused/static, compiled compatibility and a fresh all-project axiom
component passed. All 835 preceding compiler records were retained. The
negative tie fixture proves J closed miss 1/8 and open miss zero at
`log (1/4)`. The independent reviewer assessed all three criteria as
SATISFIED with no findings, and the assessments were reconciled. The
[step notes](plans/release-3-chunk-27-notes.md) record the exact fixture and
validation limits. Only C27.03 is selected; supported closure follows
`.lit-review/setup/c27-03-20261108/completion.json` when established.

**[History] C27.02 — Joint mean (8 November 2026).**
After verifying C27.01 closure `45e4aa99cc3f0dc0f365a1bcbdc2c03dcdd94c9ef27ad71216983f9b14433abc`
and exact final source, the conditional request selected C27.02.
The focused mean theorem reuses `mutualInfo_eq_sum_log_ratio`, channel
marginals and the existing independent-product atom formula.
Its source inventory is 835 declarations in 60 supported modules.
Focused/static and compatibility validation passed; a fresh all-project
axiom component also passed. All 834 preceding compiler records and both
released contracts were retained. The independent reviewer assessed
C27.02-MEAN as SATISFIED with no findings, and the assessment was reconciled.
The [step notes](plans/release-3-chunk-27-notes.md) distinguish those checks
from the full clean suite reserved for C27.06. Only C27.02 is selected.
Its supported closure follows
`.lit-review/setup/c27-02-20261108/completion.json` when established.

**[History] C27.01 — Information density and joint support (8 November 2026).**
The [approved C27 plan](plans/release-3-chunk-27.md) selects the signed real
density in nats for a raw channel. Its [step notes](plans/release-3-chunk-27-notes.md)
record the support theorem, focused callers and pre-edit verification.
C26 closed all six steps at its supported final record `963c196f79dd96c19b2015ca318e2bec083b500b13e4313a10870a3b393512a5`.
Its clean checkpoint was `b882bb00572b8831783f34979c25ba7af5c44e81`.
Both C27.01 criteria received satisfactory independent assessments with no
findings. The focused/static and trust gates passed, with all 832 prior
compiler records retained. The reconciled [step notes](plans/release-3-chunk-27-notes.md)
distinguish the auxiliary historical line-ending check from criterion evidence.
Only C27.01 is selected. Its supported closure follows
`.lit-review/setup/c27-01-20261108/completion.json` when established.

**[History] C26.06 cumulative qualification and handoff preparation (7 November 2026).**
The new conditional instruction selects the final C26 step after actual
C26.05 supported closure, both satisfactory original assessments and exact
final source/environment/Git correspondence were verified. The
[maintained handoff](handoffs/chunk-26.md) and the twelve-criterion
[source/evidence matrix](plans/release-3-chunk-26-notes.md#complete-criterion-to-source-and-evidence-matrix)
describe the delivered finite Neyman–Pearson package and cumulative duties.
The exact clean checkpoint requires separate authorization. Actual candidate,
checks, source applicability, fresh cumulative independent review,
reconciliation and supported completion follow
.lit-review/setup/c26-06-20261107/completion.json when established; this
status predicts no result. Existing local work is preserved. C27 remains
unselected. Earlier dated selection/status paragraphs retain their
source-specific chronology; the current selection is the one stated here.

**[Current] C26.05 permanent consumers are closed.** The ordinary replacement
review assessed both complete criteria as SATISFIED with no findings.
Its independent Lean checks, substantive parent reconciliation and exact
final-source validation precede supported closure
2792951a32092ba7e4f19eb47284528958f421247c7a31170324bfdd2b763eb7.
The completion pointer is .lit-review/setup/c26-05-20261107/completion.json;
originals and final details are in .lit-review/setup/c26-05-r2-20261107/.
Private focused examples prove optimal power3/8 at size1/4 for the Boolean
pair, where every feasible event has power zero. Disjoint point masses on
Fin3 have optimal power1 at size0, explicitly distinguishing alternative-only
rejection from common-null randomization. All public contracts/imports and
attributes remain at 832 declarations in 59 modules. The first stopped
dispatch, uncertain receipt and authorized three-file recovery remain
durable history with no mathematical credit; the replacement STEP review
provides that credit. The earlier skipped Step6 request does not revive.

**[Current] C26.04 prescribed-level attainment (7 November 2026).**
The new conditional request selected only C26.04 after C26.03's supported
closure and exact final source were verified. The focused NeymanPearson owner
now supplies the approved threshold-and-common-tie-weight existence theorem:
one test has exactly the requested closed-unit-interval size and dominates
every randomized competitor under that cap. Private focused callers derive
attained minimum type-II error and exercise levels zero and one, including
alternative-only rejection at zero. The two four-atom calibration rows are
checked in retained private development evidence. Current inventory growth
is one theorem, to 832 declarations in 59 modules; imports, root exports and
simp attributes are unchanged. The [approved plan](plans/release-3-chunk-26.md)
and [notes](plans/release-3-chunk-26-notes.md#c2604--exact-level-and-finite-neymanpearson)
record the adaptation. Source-bound validation, independent review and
supported completion follow .lit-review/setup/c26-04-20261107/completion.json
when established. Both complete criteria received satisfactory independent
assessments with no new findings. Fresh focused/static, retained 601/811/831
compiler comparisons, affected imports, supported environment, root and
all-project axiom checks passed. Unaffected focused imports reuse explicitly
applicable prior evidence. Final source applicability and static validation
cover the subsequent documentation-only reconciliation. The cumulative clean suite remains C26.06. The two permanent
consumers were assigned to C26.05, which was unselected at that checkpoint.

**[Current] C26.03 private calibration foundations (7 November 2026).**
After C26.02's supported closure and final source were verified, the new
conditional request selected only C26.03. The focused NeymanPearson owner
proves the private threshold-size identity and a realized nonnegative crossing
with positive boundary mass for every closed-unit-interval level. It uses the
existing PMF.supportFinset with a private real-positivity bridge; null atoms
contribute zero size before any ratio comparison. The [approved plan](plans/release-3-chunk-26.md)
and [notes](plans/release-3-chunk-26-notes.md#c2603--threshold-size-and-finite-crossing)
record actual source adaptation and validation. Both full criteria received
satisfactory independent assessments. The optional canonical-support reuse
finding was applied without public API or import changes, and the corrected
private proofs receive fresh final validation. Original evidence and supported
closure follow .lit-review/setup/c26-03-20261107/completion.json when established.
The full clean cumulative suite remains C26.06. Calibration and public
attainment were assigned to C26.04; no later step was selected at that checkpoint.

**[Current] C26.02 supplied-threshold comparison (7 November 2026).**
The lead's new sequential instruction selected C26.02 after C26.01's successful
supported closure was verified. The focused NeymanPearson module now proves
power dominance for every supplied nonnegative threshold, common tie weight
and randomized competitor under that test's own size cap. It handles ties,
zero threshold and singular atoms without division. Two private focused callers
supply parameters and size bounds. The [approved plan](plans/release-3-chunk-26.md)
and [notes](plans/release-3-chunk-26-notes.md#c2602--supplied-threshold-power-comparison)
record the proof and actual validation. Fresh focused/aggregate and static
checks passed, as did exact compiler comparisons to 601/811 released records
and all 830 preceding records, affected import probes, the full supported
environment, root boundary and all-project axiom audit. The unaffected import
checks reuse verified applicable C26.01 evidence. The bound reviewer independently
assessed the complete criterion as satisfied with no findings. Its original
report and parent reconciliation remain under .lit-review/setup/c26-02-20261107/.
Completion requires the supported closure and completion.json there. The clean
cumulative suite remains C26.06; prescribed-level calibration and attainment
were assigned to C26.03–C26.04. At that checkpoint no later step was selected.

**[Current] C26.01 threshold construction (7 November 2026).**
The lead accepted the [C26 revision 2 plan](plans/release-3-chunk-26.md) and
selected only C26.01 with its review process. The focused NeymanPearson owner
adds the likelihood-threshold constructor and application equation on the
existing BinaryTest representation, with private branch/null-atom consumers.
The full Shannon umbrella exposes it. C25 focused imports and the lightweight
root retain their existing boundaries. The [step notes](plans/release-3-chunk-26-notes.md)
record source adaptation, preceding 828-declaration evidence and current
validation/review boundaries. Completion is determined by the supported private
record and .lit-review/setup/c26-01-20261107/completion.json when established.
Fresh focused and aggregate builds, static checks and the full development
trust gate passed. All 601/811 released contracts and the 828 preceding compiler
records are retained. The bound reviewer assessed both complete step criteria
as satisfied. Its optional policy consumer note was applied, and the original
report and substantive reconciliation remain in the private step records.
The power comparison was assigned to C26.02; prescribed-level attainment remains later work.

**[Current] C25.06 cumulative qualification (6 November 2026).**
A new conditional request selected only C25.06 after C25.05's supported closure,
successful fresh review and exact final source were verified. The
[C25 handoff](handoffs/chunk-25.md) records all 17 public contracts, their focused
import, permanent consumers, C26's symbolic size/power interface and C27's event
convention. Fresh dirty-checkout focused/default builds, whole-project trust
(including independent 601/811 retained comparisons, current imports/simp/root
checks and all-project axioms) and documentation examples passed. The
[step notes](plans/release-3-chunk-25-notes.md) distinguish these new checks from
earlier reports. The lead approved the exact isolated checkpoint and bounded
six-document status/review amendments. Clean-run records, when produced, are
retained under
`.lit-review/setup/c25-06-20261106/approved-checkpoint/`. C25.06 status is
determined by supported private closure: its `completion.json` under
`.lit-review/setup/c25-06-20261106/` must identify the final source, original
cumulative report, substantive reconciliation, applicable clean candidate/result
and final applicability evidence. Until that supported source-matching record
exists, completion is not established. Every candidate amendment, including
post-review prose, requires the full clean suite again. At that checkpoint C26
remained unselected.

**[Current] C25.05 permanent testing examples (6 November 2026).**
The lead selected only C25.05 after C25.04's supported closure, successful
review and exact final source were verified. Private focused examples cover
equal, disjoint and partially overlapping laws, randomized tie behavior and a
symbolic two-point caller for C26. Focused builds, static checks, the umbrella
consumer and all 25 new private-declaration axiom checks passed. The 601/811
released baselines and all 828 preceding public records are retained; public
contracts and imports are unchanged. After a separately approved narrow workflow
repair passed independent qualification, the same reviewer freshly assessed both
complete criteria as satisfied with no findings. Its build, static and private
axiom checks passed; reused compiler evidence was independently checked for
applicability. See the [step notes](plans/release-3-chunk-25-notes.md) for the
retained interrupted attempt, separate evidence and reconciliation. Completion
remains subject to the supported private record and
`.lit-review/setup/c25-05-20261106/completion.json`. The later renewed request
selected C25.06 as recorded above.

**[Current] C25.04 strict optimizer and equal-prior error (6 November 2026).**
The lead selected only C25.04 after the supported C25.03 closure and final
source were verified. The focused BinaryTesting owner supplies the strict test
and attained minima over all randomized tests: error sum `1 - TV` and equal-prior
average `(1 - TV) / 2`. The same strict test attains both; ties accept the null.
Focused and full-umbrella consumers, static checks, five new-declaration axiom
checks and compiled retention of both released baselines passed. All 823 preceding
compiler records are retained. Current coverage is 828 declarations in 58 modules
with 92 unchanged root exports. The independent reviewer assessed both complete
step criteria as satisfied with no findings; reconciliation is recorded in the
[step notes](plans/release-3-chunk-25-notes.md). Completion remains subject to the
supported private record and `.lit-review/setup/c25-04-20261106/completion.json`.
C25.05 was subsequently selected as recorded above.

**[Current] C25.03 randomized-test lower bound (6 November 2026).**
The lead selected only C25.03 after the supported C25.02 closure and final
source were verified. The focused BinaryTesting owner defines the unweighted
error sum and proves its TV lower bound for every randomized test. Focused and
full-umbrella consumers, static checks and compiled retention of both released
baselines and all 821 preceding declarations passed. Coverage at C25.03 was
823 declarations in 58 supported modules with 92 unchanged root exports. The
independent reviewer assessed the complete step criterion as satisfied with no
findings; reconciliation is recorded in the
[step notes](plans/release-3-chunk-25-notes.md). Completion remains subject to the
supported private record and `.lit-review/setup/c25-03-20261106/completion.json`.
C25.04 was subsequently selected as recorded above.

**[Current] C25.02 deterministic event tests (6 November 2026).**
The lead selected only C25.02 after the supported C25.01 closure and final
source were verified. The event constructor and evaluation identities passed
focused and full-umbrella consumers, static checks and compiled retention of
both released baselines and all 817 preceding declarations. Coverage at C25.02
was 821 declarations in 58 supported modules with 92 unchanged root exports. The
independent reviewer assessed the complete step criterion as satisfied with no
findings; reconciliation is recorded in the
[step notes](plans/release-3-chunk-25-notes.md). Completion remains subject to the
supported private record and `.lit-review/setup/c25-02-20261106/completion.json`.
C25.03 was subsequently selected as recorded above.

**[Current] C25 prerequisites qualified locally (6 November 2026).** The
C25–C40 review adapter and C25's own persistent reviewer are established.
The development route now uses `scripts/validate_development.py` to retain
all 811 released v0.2.0 declarations alongside the independent historical
601 comparison. The approved-addition fixture passed the complete local
CI sequence, including focused imports, root exports, simp and axioms.
Each missing import approval was refused. A compiling post-v0.1 signature
mutation passed the old comparison and failed the 811 comparison by name.
The original checker passed separately on the exact clean v0.2.0 tag.
The primary development checkout passed static and compiled compatibility
checks. Independent examination and original evidence are retained in
`.lit-review/setup/r3-growth-qualification-20261106/completion.json`.
Hosted Ubuntu Actions and optional API-doc qualification remain separate.
The lead approved C25 revision 2 and selected C25.01 with review on
6 November 2026. Its bounded-test/evaluation API has passed parent and
independent checks: 817 declarations at C25.01, both released baselines retained,
and 92 unchanged root exports. The reviewer found both step criteria satisfied
with no new findings; reconciliation is recorded in the
[step notes](plans/release-3-chunk-25-notes.md). Closure is determined by the
supported private workflow record and
`.lit-review/setup/c25-01-20261106/completion.json`. C25.02 was subsequently
selected as recorded above.
See the [plan](plans/release-3-chunk-25.md) and
[validation commands](compatibility/README.md#development-after-v020).

**[Decision] Release 3 direction (5 November 2026).** Use the
[C25--C40 planning reference](plans/release-3-chunk-map.md) when preparing
future chunk plans. Six mathematical packages are selected; boundaries, proof
routes and the default ordering are revisable. The detailed C25 revision 2 is approved. C25.01 through C25.05 are complete;
C25.06 is the last selected step; its completion status follows the record
identified above. C26 remains unselected.
The review and growth-validation prerequisites have been qualified.

**[Current] Published v0.2.0 and citation maintenance (5 November 2026).**

The stable release is [v0.2.0](https://github.com/serhatemrecoban/LeanInfoTheory/releases/tag/v0.2.0), published on 5 November 2026 from `953b785fbdbcc9bffe22834124d5e1cbd14a4835`. It has 811 supported declarations in 57 modules. The [main website](https://serhatemrecoban.github.io/LeanInfoTheory/) presents the release and PFR case study. The [v0.2.0 API reference](https://serhatemrecoban.github.io/LeanInfoTheory-API/v0.2.0/) and the original [v0.1.0 reference](https://serhatemrecoban.github.io/LeanInfoTheory/docs/v0.1.0/) have separate permanent routes.

The version DOI is [10.5281/zenodo.23973538](https://doi.org/10.5281/zenodo.23973538). The default-branch citation file includes it. The tagged citation file records the release as published. Post-publication checks compare the mathematical source and its retained-API validation inputs with the immutable tag.

**[History] v0.2.0 default branch and public citation updated (5 November 2026).**

The default branch now contains the published v0.2.0 source and citation maintenance at `bc351576d517d78581213cf26eed4bd708291ca6`. Its [README](https://github.com/serhatemrecoban/LeanInfoTheory#citation), downloadable citation file, and [website citation page](https://serhatemrecoban.github.io/LeanInfoTheory/license.html) identify version DOI [10.5281/zenodo.23973538](https://doi.org/10.5281/zenodo.23973538). The homepage and README use the current deployment badge. All 129 retained-API producer inputs match the tagged release. The [hosted checks](https://github.com/serhatemrecoban/LeanInfoTheory/actions/runs/42001659539) passed. Only the homepage, citation page, and deployment record changed in the [main-site publication](https://github.com/serhatemrecoban/LeanInfoTheory/actions/runs/42003500608); all 5,534 frozen v0.1.0 files matched. The versioned v0.2.0 API site continues to serve its qualified archive.

**[History] v0.2.0 published, both websites live, archive verified (5 November 2026).**

The author published [v0.2.0](https://github.com/serhatemrecoban/LeanInfoTheory/releases/tag/v0.2.0) at `953b785fbdbcc9bffe22834124d5e1cbd14a4835` on 5 November 2026.
The [complete API reference](https://serhatemrecoban.github.io/LeanInfoTheory-API/v0.2.0/) was deployed and verified before updating the [main website](https://serhatemrecoban.github.io/LeanInfoTheory/). Its homepage now presents the 811 declarations in 57 modules, the PFR case study and the EPFL talk. It retains the historical v0.1.0 route. Live desktop and phone tests exercised search, declaration anchors, dependency navigation, source links and both documentation versions.

All 11,130 files in the two archives submitted to Pages were compared against the qualified archives. A fresh public tag checkout resolved to the qualified source and all seven consumer examples compiled using its previously verified dependency cache. The [default-branch build](https://github.com/serhatemrecoban/LeanInfoTheory/actions/runs/41994404736) verified the pinned manual deployment workflow. The homepage deployment badge still targets the legacy Pages workflow; its target belongs in the next website maintenance pass.

The [Zenodo v0.2.0 record](https://doi.org/10.5281/zenodo.23973538) belongs to concept DOI `10.5281/zenodo.22229598`. The downloaded archive's 335 files matched the tagged Git objects. The author, affiliation, EPFL rights holder, licence and date were verified. The default-branch release and citation update, including propagation of the issued version DOI, is a separate maintenance decision.

**[History] v0.2.0 GitHub draft handoff (5 November 2026).**

The [GitHub draft](https://github.com/serhatemrecoban/LeanInfoTheory/releases/tag/untagged-c436591f17df323f0a03) is ready for the author's final review and
manual **Publish release** action. Annotated tag `v0.2.0` points to
`953b785fbdbcc9bffe22834124d5e1cbd14a4835`. The full clean suite, both retained comparisons,
all seven local and public-Git consumer examples, [remote CI](https://github.com/serhatemrecoban/LeanInfoTheory/actions/runs/41973495251)
and the [two-pass API and publication-off site checks](https://github.com/serhatemrecoban/LeanInfoTheory/actions/runs/41974986145)
passed. The independently verified main/API archives contain 661,629,499 and
662,452,623 bytes respectively. Browser review exercised the EPFL talk, PFR
case study, search, source links, cross-site navigation and mobile homepage.
GitHub still lists v0.1.0 as the latest published release. API-site deployment
and live verification, the main-site update, and Zenodo archive/DOI verification
follow the author's publication and the applicable deployment approval.

<!-- v02-release-date:start -->
**[Decision] Second-release target date revised to 2026-11-05.**

The user explicitly approved 5 November 2026 after confirming that the remaining
qualification and publication gates could not reasonably finish before midnight.
Primary state/CFF, current citation tags and release prose now use the revised
date. Historical dates and prior evidence remain unchanged. The clean
02b06aa run tested its committed November 4 metadata; its results cannot
qualify a successor containing the date revision. Include the new date with the
remaining publication changes, then run the required exact-SHA checks. No date-
affected file is an invariant capture producer input; no recapture is inferred
solely from this edit. The user retains the final Publish release action.
<!-- v02-release-date:end -->

<!-- v02-binding-qualification:start -->
**[Current] Second-release local suite and external consumer passed - 2026-11-05.**

The user approved the exact eight-path binding and local qualification. The clean
containing checkpoint was `12a046b59a9d46d3e1dcc38c51a8aa9d46a98907`, tree
`e85785c2c57ed870e6e0000ab480cfd856154ce0`, above the examined export checkpoint.
Its artifact/envelope match the approved proposal. The primary staged identity
and unrelated bytes, including the shared log history, were preserved.

The first full-suite attempt stopped in the static documentation gate: the updated
contract omitted its historical C24.07 reference. The one-line correction restores
explicit C24.07/C24.09 attribution; it changes no capture, producer or acceptance
rule and passes the fresh static suite. Independent correction review passed, and
the user approved its exact corrective commit. The clean corrected candidate is
`02b06aaed8a3318c208df7827cd4a25e44c83bf2`, tree
`404de53511a81a13acda6e9fef6d133e3d0d30f9`. Its fresh complete routine suite passed
in 5,615.869 seconds with a clean final checkout, including both normal retained
comparisons, all nine examples, 57 direct imports and the project trust audit.
The first consumer attempt stopped during dependency extraction. A fresh run at a
shorter Windows path passed the unchanged recipe: seven external examples compiled
against the candidate from local Git. Independent review of this local result is complete; no mandatory finding remains.
Remote installation, final public API artifacts and the production host remain unqualified.
The user still performs the final GitHub Publish release action.
<!-- v02-binding-qualification:end -->

<!-- v02-capture:start -->
**[Current] Second-release Step 4 retained binding approved; qualification pending - 2026-11-04.**

The approved 39-path source checkpoint is
`7fcc2e0a419e4497281dc2b1863def9833d60e47`, tree
`eefaa2d649af6564504e5550f9b75a2055248a62`, on local branch
`codex/v0.2-release-candidate` in the existing validation checkout. It is clean
and follows qualified candidate `41b22576caa5df716ecde529e2e8b02f95a9f1cf`.
Static checks and the 18 state/28 candidate-contract tests passed. The fresh
compiled capture completed as CAPTURED_UNAPPROVED, with digest
`740c5b4f165fe1b0b35b75d94f8900103dfa85fbf94732b2a300c4e4f2766921`.
Both complete exports agree; 811 declaration records and the historical 601 types
are unchanged. Compiled boundaries retain 57 modules, 92 root exports and 94
reviewed simp entries. Independent artifact examination passed all six criteria
with no mandatory finding. The source-only provenance difference was examined;
the old normal comparison correctly refuses it without a waiver.

The user approved retaining this exact examined capture and envelope and
creating the containing checkpoint. The prior canonical files remain in
Git history and private evidence. Full clean qualification, both normal
retained comparisons and exact-SHA external-consumer checks remain pending;
binding alone supplies none of those results. No new clean/API/remote qualification
is claimed. The exact eight-path proposal updates the baseline/envelope and
retention/context documents only; it changes no invariant producer input.

The main checkout/index and unrelated changes were preserved when creating the
checkpoint. Original generated artifacts were privately archived and matched
their C24 digests. The only Lean source change is the reviewed Shannon docstring.

**[Decision] Manual GitHub publication handoff.** The user will click
**Publish release** themselves. Prepare a reviewed draft only under the relevant
future approval; do not publish through the UI, API or CLI. Verify the user's
published release before separately approved API deployment/live checks and the
main-site stable switch. No remote action has occurred.
<!-- v02-capture:end -->

<!-- v02-publication-copy:start -->
**[Current] Second-release publication copy prepared - 2026-11-04.**

Step 3's final README/site copy is implemented locally, together with the
approved `LeanInfoTheory-API` destination and 2026-11-04 metadata. Step 3 is complete
locally after independent review and correction verification. Public pages describe mathematical coverage,
retain the exact masthead and approved PFR paragraph, and distinguish historical
v0.1.0 reuse from independent candidate compatibility evidence. Installation and
stable API links are prepared for v0.2.0; nothing has been published or deployed.

The review producer uses exact tracked website source, pins project Lean source
links to the checked SHA, preserves recovered historical bytes and retains
visible unpublished notices. It refuses ignored/untracked site files. The old
maintenance deployment path now refuses release-ready state. Static checks pass
with 78 website/split/publication tests and 18 separate release-state tests;
all nine maintained Lean examples are
unchanged. Browser checks cover the publication copy and small API entry only.

The reviewer identified inherited v0.1.0 citation-date metadata in the two current
pages. Both now use the approved v0.2.0 date, with an exact state-aware regression
and historical citation prose separately scoped. The correction was independently
verified; no mandatory source/fixture finding remains.

The next gate is the exact checkpoint/checkout proposal and explicitly approved
fresh retained capture, followed by full clean exact-SHA qualification. Real
two-site deployment packaging, GitHub source-mode API regeneration, production
host checks and separate public-action approvals remain later gates. The older
dated preparation blocks below describe intermediate states; their outstanding
copy/date/name statements are superseded by this block and the approved plan.
<!-- v02-publication-copy:end -->

<!-- v02-address-date:start -->
**[Decision] Approved API repository and date - 2026-11-04.**

The user selected `serhatemrecoban/LeanInfoTheory-API` and release date
2026-11-04. Local state and canonical CFF now use release-ready metadata with
that date and no DOI. Publication remains pending; metadata supplies no new
baseline approval or qualification. The reusable API entry page will be
`/LeanInfoTheory-API/`, with the complete preserved snapshot at
`/LeanInfoTheory-API/v0.2.0/`. Later snapshots may be linked from separate hosts
when aggregate capacity requires it. A version folder has no separate size quota.
The original split preview and evidence keep their earlier address and identity.

This supersedes earlier pending-date/name and candidate-CFF statements below.
Routing/state changes still require the recorded final recapture, exact-SHA and
API qualification gates. No repository creation, Git mutation or publication
is authorized or performed by recording these choices.

Static validation and the independent address/date review passed. The review
confirmed the nested routes and whole-site guard; the retained-capture privacy
guard now also covers release-ready metadata. Fresh successor/API/host checks
remain required.
<!-- v02-address-date:end -->

<!-- v02-metadata-preparation:start -->
**[History] Second-release metadata/staging foundation - 2026-11-04.**

Step 3 is active: the version-neutral Shannon umbrella docstring, inactive
release-ready metadata support, ignored metadata proposals and guarded two-site
review staging are implemented. Actual package/CFF state remains an unpublished
candidate; no release date or new DOI has been selected. The proposed API
repository/address and issue date have been put to the user for approval.

Source/checker changes invalidate the earlier retained producer and API bindings.
The existing canonical captures/evidence remain unchanged as history; fresh
source-bound capture approval, clean exact-SHA qualification and GitHub-mode API
checks are still required. Static checks pass, including 76 website/split/review
staging tests. The focused Shannon build passed (3,089 build jobs; changed umbrella
compiled in 426 seconds). Independent review found and verified the corrected
licence-page provenance link; no mandatory source/fixture finding remains.

The new review stage requires exact recovered live v0.1.0 bytes, GitHub source
links at the clean candidate SHA and retained producer binding. It preserves the
complete API/dependency/search tree and fixes return/licence/provenance links for
the separate host. Output remains NOT_FOR_PUBLICATION and is not accepted by the
old deployment workflow. The public GitHub release-text draft contains the exact
approved PFR paragraph and mathematical topic descriptions without internal labels.

The [release plan](plans/v0.2-release-preparation.md) explicitly records the order:
approved GitHub release, then API deployment and live verification, then main-site
update/stable links, then archive/DOI verification. Final public README/site copy
and metadata activation must be settled before the final Step 4 source checkpoint;
reviewed manual deployment packaging and host checks precede publication. Step 3
is not represented as complete while those source-copy duties remain outstanding.
No commit, push, tag, remote creation, publication or deployment has occurred.
<!-- v02-metadata-preparation:end -->

<!-- v02-web-preparation:start -->
**[History] Local second-release website preview preparation - 2026-11-04.**

The user selected continued implementation of the approved release plan, retaining
its separate checkpoint, push and publication gates. The local work combines the
two-site preview with current public prose: mathematical coverage descriptions,
the exact approved PFR account, and first-person authorship. Public coverage must
not use internal chunk/step numbers. Older dated decision/status blocks below
remain history and do not rescind this implementation instruction.

The new preview tool preserves the complete API/dependency/search tree, enforces
the original per-site size guard, and records any working website overlay as
unqualified. The proposed API repository is `LeanInfoTheory-API-v0.2.0`; it has
not been created. The main site's address and exact masthead remain unchanged.
The full static checks and 65 website/split regression tests passed. These are
local implementation checks, not a successor's clean/API qualification.

The deployed historical route and later rebuilt route have distinct digests.
Read-only recovery obtained all 5,534 deployed files (660,408,008 bytes) and
matched their exact recorded whole-route digest. The recovered live artifact and
later rebuild remain separate; final composition must preserve the live bytes. The original candidate, retained captures and
formal C24 records remain unchanged. The [release plan](plans/v0.2-release-preparation.md)
records preview boundaries and remaining metadata/baseline/host duties. No
commits, remote creation, pushes, tags, publication or deployment have occurred.


A bounded independent release-preparation review found and verified corrections
to Windows redirected-output guards and the preview-serving instructions. It also
checked the accepted arbitrary-input versus independent-input wording. The final
static suite passes with 65 website/split tests. This source/fixture review is not
a formal C24 closure or production-host qualification.

Final local split validation passed: main site 661,575,985 bytes; separate API
655,316,062 bytes. The input checker covered 11,066 HTML files and 6,061,004
links/assets, retaining its bounded dependency advisories; corrected assembly
then verified every output against its inputs and transformations. Browser checks
passed search/declaration, dependency, reverse-import, instance and return links.
The PFR section passed desktop and phone-width inspection. Both outputs remain
NOT_FOR_PUBLICATION; no new API generation or successor clean qualification is
claimed. Temporary preview servers are stopped.

README and draft release notes now reflect actual completed local qualification
and approved PFR wording; an independent addendum found no further issues. The
final static suite passed with 65 website/split tests. Source/metadata lifecycle,
Shannon wording, reviewed retained recapture, exact checkpoint approval and fresh
qualification remain the next preparation duties. GitHub and deployment gates
remain unchanged.

<!-- v02-web-preparation:end -->

<!-- v02-separate-pages-decision:start -->
**[Decision] Separate GitHub Pages API hosting selected - 2026-11-04.**

The main website will stay at its existing LeanInfoTheory address and receive the
completed programme, second-release and PFR case-study updates. A separate public
GitHub Pages site will hold the complete v0.2.0 API snapshot, with its dependencies
and search data. The frozen v0.1.0 release and historical documentation remain
preserved. This supersedes the earlier proposed R2/custom-domain arrangement.

The fresh inventory divides the existing C24 stage into 661,580,449 bytes for
the main site including frozen v0.1.0, and 655,321,297 bytes for the current API.
Each fits under 1 GB independently; final source-link, navigation, artifact and
host qualification remain required. The exact API repository/address will be
recorded before remote creation. Keep complete portable packages so future
oversized releases can use another host without moving older documentation.

The [release-preparation plan](plans/v0.2-release-preparation.md) records this
approved design for Step 2. Implementation and qualification are pending; this
record does not authorize remote creation, commits, pushes, tags or publication.
The final issue date and baseline binding remain later duties. Earlier dated
hosting proposals below are historical.
<!-- v02-separate-pages-decision:end -->

<!-- v02-release-step1:start -->
**[Current] Second-release preparation: Step 1 selected - 2026-11-04.**

C24.09 is complete on candidate
`41b22576caa5df716ecde529e2e8b02f95a9f1cf`, tree
`d799f0edfd76c7be0d460e35708943f84c3b45fa`, as established by the actual
completion record and linked evidence. The older pre-closure wording below is
historical; it does not leave C24 open. Stable remains v0.1.0.

The [release-preparation sequence](plans/v0.2-release-preparation.md) is approved,
with only Step 1 selected. The [PFR summary and links](qualification/c24-pfr-case-study-draft.md)
are approved with the requested final disclaimer clause removed. Preserve the
exact LeanInfoTheory masthead and authorial voice. Historical PFR use of v0.1.0
remains distinct from C24 candidate compatibility; channel-coding achievability
is outside this release.

The complete composed preview is 1,316,901,746 bytes. Separate hosting for full
newer API snapshots is the proposed durable size solution, pending host/URL
approval. The existing route contract is unchanged. Release date, final baseline
binding, source-link/host qualification and publication remain later duties.
Step 1 records documentation decisions only; it does not qualify a successor
candidate or authorize later implementation, Git actions or publication.
Earlier source-bound C24 records remain intact. No automatic monitoring is selected.
<!-- v02-release-step1:end -->

<!-- c24-09-current:start -->
**[Current] C24.09 cumulative qualification and handoff — 2026-10-28.**

C24.01–C24.08 and their independent reviews are closed. Step 7 qualified
`72a129a4fdff67c7f811fba89787c6dfb1d03976`; Step 8 qualified
`ad6cf61f52738b8c381cd3179beedf52a963db0b` (tree `d5fcbfbb0cecd2bc970805626079148649bba032`).
Their closures are `7ca757d91e835400584fae1759560d1d83e0dbe269c42f73cbde377caffa6225` and
`0a8cb9718db8a34debb56af451c40a7ee31eeef48f790f67354c51bbb461554e` respectively. Step 9 was separately admitted
at B `41aae06401a77b67c36d5766f85b4170c573b6d8e0838ce78da9bdd0f7b6df67` and owns the final documentation candidate,
complete clean suite, both retained comparisons, fresh exact-SHA external use,
API/artifact applicability and cumulative independent review.

The maintained C24 handoff and programme ledger identify all 27 C24 criteria,
216 programme rows and 276 mapped requirements. The resulting final commit/tree,
validation, original review, reconciliation, F and closure are authoritative only
through actual `.lit-review/setup/c24-09-completion-20261028.json` and its linked records when present.
This source-bound preparation does not predict those outcomes.

The candidate remains unpublished; stable remains v0.1.0. The Step 8 local site
is 1,316,901,390 bytes and exceeds the 1 GB publication guard. Raw navbar paths
still require host qualification, and the obsolete Shannon umbrella version
sentence is explicitly deferred to final release/baseline binding. PFR wording
and links still await approval. Earlier dated status blocks below are history.
<!-- c24-09-current:end -->

<!-- c24-07-current:start -->
**[History] C24.07 retained candidate baseline; successor qualification pending — 2026-10-27.**

C24.06 is closed by `13b6f258d65ef6819b9bf3610600c6e7f934bacda5971da79a607d70eb39dbb7` on final source `0e5822dddee9a5e63fe650917e872602bc83617f035cb2b33366ec3a91178a39`.
Its local external consumer remains attributed to commit `05f9bec97d73329877d4f52a6c52f20e7fad4c92` and tree
`d13ecc992bf94ce05b8a9198aed8778aa289c3d5`; the original run, fresh reviewer checks and preserved failures keep
their distinct evidence. Step 7 was separately admitted at B `b86ae9f4105e96b57ced20007697e0ce5ef977a2ee78283bc44c18edd83b87bf`.

The complete 811-declaration/57-module capture from clean checkpoint 05f9bec
has received an actual independent artifact examination and root decision
`RETAIN_EXACT_CAPTURE`. Exact canonical artifact and approval bytes are now
retained; lifecycle retention is `established`. The
[retention account](qualification/c24-candidate-retention.md) records actual hashes and the examination boundary.
This establishes a retained comparison input, not Step 7 acceptance.

The containing successor still needs exact checkpoint approval and creation,
the complete clean suite including normal candidate comparison, fresh external
compilation at its actual SHA, and source-bound formal Step 7 review/reconciliation
and closure. The capture's pending-state observation and export checkpoint 05f9bec identity are
unchanged; no containing SHA is predicted. Steps 8–9, candidate API publication,
release/tag/DOI and PFR wording/link approval remain separate.
<!-- c24-07-current:end -->

<!-- c24-06-current:start -->
**[History] C24.06 external-package build and review requalification — 2026-10-27.**

The [consumer contract](qualification/c24-external-consumer.md) and [portable fixtures](../tests/external-consumer/README.md)
record the coverage and reproduction boundary.

The separately approved local candidate is
`05f9bec97d73329877d4f52a6c52f20e7fad4c92`, tree
`d13ecc992bf94ce05b8a9198aed8778aa289c3d5`. Its separate Lake consumer
completed all 64 recorded commands; `lake --wfail build Consumer` passed
3098 jobs in 1033.258 seconds. Seven independent import fixtures cover
retained/root use, coupling/continuity, arbitrary/correlated product MI,
same-family source coding, attained/standard capacity, same-code weak converse
and full-umbrella use. All ten dependency clones and nine transitive pins were
checked; source/olean origins point into the independent dependency clone.
The existing caches and absent inherited override variables are disclosed;
the full recipe took 2745.221 seconds. Local resolution is not remote installation.

An interrupted review request contained transcribed inventory hashes and produced
an empty native result. No canonical receipt or substantive report was accepted.
The lead approved a bounded, independently examined recorder repair: preserve
all originals, supersede only that unaccepted request, and require fresh
validation, self-review, reassessment and independent all-three-criterion review.
The compiled candidate, mathematical/API inputs, primary HEAD/index and protected
local work remain unchanged. Review tooling has separate qualification; the old
compiler evidence retains its original candidate/source attribution.

Only actual `.lit-review/setup/c24-06-completion-20261026.json` and its linked
original review, reconciliation and final applicability establish Step 6 closure
when present. The lead explicitly authorized Step 7 after that successful closure;
its complete retained baseline, clean candidate and full suite remain separate.
Step 8/API-artifact qualification, Step 9 and publication are not selected here.
PFR case-study wording/link approval remains pending.
<!-- c24-06-current:end -->

<!-- c24-05-current:start -->
**[History] C24.05 candidate documentation and metadata prepared — 2026-10-26.**

The fresh conditional request selected only Step 5 after successful exact C24.04
closure `1afd1aed15236bda5d5db846d9b08236834e91d448c17796d7cf1c5d3d3ca5a7`,
all three original criteria, reconciliation and final-source verification.
The [candidate notes](releases/v0.2.0.md), README and existing site separate
current811/57 coverage from released601/31, retain canonical nats/assumptions,
and distinguish source coding from the channel weak-converse scope.
Package/CFF are now explicitly unpublished0.2.0 with no issued date/DOI;
candidate retention remains pending C24.07 and stable stays v0.1.0.

The [metadata/handoff matrix](qualification/c24-metadata-and-handoff.md)
preserves final-candidate requalification duties. Verified public PFR references
support the [approval-pending case-study draft](qualification/c24-pfr-case-study-draft.md)
about its historical v0.1.0 dependency, not candidate use or private disclosure.
The recorder accounts only for the already approved exact package version line;
normal configuration, options, pins and all review acceptance guards remain.

Actual documentation/example/generated/site/metadata/visual checks, read-only
self-review, separate reassessment, neutral original review, substantive
reconciliation and final checks precede supported closure. Only actual
`.lit-review/setup/c24-05-completion-20261026.json` and linked originals establish
acceptance when present. Mathematical/API/import/attribute sources, dependencies,
protected local bytes and historical log bytes are preserved. No clean/API
milestone, external package, primary Git action, publication or Step 6 is selected.
<!-- c24-05-current:end -->

<!-- c24-04-current:start -->
**[History] C24.04 candidate contract and routing prepared — 2026-10-26.**

The fresh conditional request selected only Step 4 after exact C24.03 closure,
all three original criteria/all 47 rows, reconciliation and final-source checks.
The [candidate contract](v0.2-release-contract.md) defines an unpublished v0.2.0 target, exact
metadata transitions and complete-surface retention separate from the immutable
601-declaration v0.1.0 baseline. Preparation keeps actual package/CFF at v0.1.0;
canonical candidate retention is pending C24.07, never implicitly established.
The isolated staging path distinguishes current, frozen stable v0.1.0 and the
reserved v0.2.0 route, including clean detached local checks without fake CI.
Publication remains disabled. The future private-file content proposal preserves
local bytes and requires later exact Git-content approval.

Fresh mechanism checks, read-only self-review, separate reassessment, neutral
native original review, critical reconciliation, final checks and closure are
required. Only actual `.lit-review/setup/c24-04-completion-20261026.json` and
linked originals establish acceptance when present. Source/API/import/attribute
and dependency identities are preserved. No clean/API milestone, primary commit,
package/CFF bump, publication or Step 5 is selected.
<!-- c24-04-current:end -->

<!-- c24-03-current:start -->
**[History] C24.03 capacity/converse and programme audit prepared — 2026-10-26.**

The conditional request selected only C24.03 after exact successful C24.02 closure,
review and final-source verification. The [ledger](qualification/c24-programme.md) enriches 43 channel rows
and requires original assessment of those plus four preserved integration rows.
All six same-object connections are included. The 148 earlier row objects remain
exact; 25 historical/process rows remain unassessed for C24.09. The 62-type channel
audit completes 214 audited names: all 210 additions plus four retained interfaces.

Actual finite-PMF capacity attainment, arbitrary-input product bounds, four standard
channels and same-code finite/asymptotic weak converses retain their hypotheses.
The 17-consumer strict build, eight scoped compiled-import checks and exact export
passed with existing incremental caches. Earlier full trust is attributed and
reused only on unchanged actual maintained inputs. The substantive comparison
records 601 to 811 declarations (+34.94%), without claiming rough doubling.

Independent acceptance, final checks and supported closure are determined only by
actual `.lit-review/setup/c24-03-completion-20261026.json` and linked originals
when present. Mathematical/API source, imports, attributes, pins and release
metadata are unchanged. C24.04 onward and separate milestones remain unselected.
Earlier preparation blocks below retain their dated historical scope.
<!-- c24-03-current:end -->

<!-- c24-02-current:start -->
**[History] C24.02 products/AEP/source-coding audit prepared — 2026-10-26.**

The conditional request selected only C24.02 after exact current-source and
successful C24.01 closure/review verification. The [programme ledger](qualification/c24-programme.md)
prepares 86 C16–C21/X-02–04 row assessments; the prior 62 rows are preserved and
68 later rows remain unassessed. The exact type audit covers 80 additions and
two retained producer interfaces. Actual product/family laws, supported iid AEP,
strict typical-set/code/error/rate composition, source strong/general converses
and the one-family `IsGLB` threshold retain their hypotheses and edge consumers.

The 16-consumer strict build, two separate probability-only probes and five
scoped compiled import checks passed with existing incremental caches. Earlier
trust evidence is attributed and reused only with exact input applicability.
Independent acceptance, final checks and supported closure are determined only by
actual `.lit-review/setup/c24-02-completion-20261026.json` and linked originals
when present. Mathematical/API source, imports, attributes, pins and release
metadata are unchanged. C24.03 onward and separate milestones remain unselected.
Earlier C24.01 preparation snapshots below retain their dated historical scope.
<!-- c24-02-current:end -->

<!-- c24-01-current:start -->
**[History] C24.01 quantitative audit and evidence prepared — 2026-10-26.**

The lead accepted [C24 revision 2](plans/post-release-chunk-24.md) and requested
only Step 1 with review. Fresh admission checks established C23's actual supported
completion at `b577679892f4db40cfad480e0f487184ed91d4d5`: the original all-21
review/reconciliation, all 292 original source/environment entries and 33 linked
hash/byte records match. The two C24 planning files were intentional additions;
the older captured pending-status wording below is historical.

The [programme ledger](qualification/c24-programme.md) maps all 260 C9–C23
execution criteria plus 16 named C9 contracts/context items to 216 stable rows.
C24.01 prepares substantive acceptance evidence for 62 rows covering C9–C15 and
the actual maximal-coupling–Fano–continuity connection; the other 154 rows remain
unassessed. Its 70-name exact compiled-type snapshot covers every one of the
68 C9–C15 public additions plus two retained producer interfaces.

Fresh strict builds of 14 permanent consumer modules, the maintained trust gate
(601 retained types, 57 focused import boundaries, all 811 current declarations,
92 root exports/94 simp names and all 4,064 local constants in 106 modules), both
separate topology instance probes and the exact type export passed. The bounded
growth-fixture correction now passes 22 tests while preserving existing approval
evidence and exact negative/refusal/restoration behavior. Earlier failed fixture
and private harness attempts remain separate in the [C24 notes](plans/post-release-chunk-24-notes.md).

Independent acceptance, current final static/applicability checks and supported
closure are established only by actual
`.lit-review/setup/c24-01-completion-20261026.json` and its linked original records
when present. These are warm/incremental local checks, not the later clean-candidate
or actual API-documentation milestone. Mathematical declarations, imports,
attributes and pins are unchanged. C24.02 onward and publication remain unselected.
<!-- c24-01-current:end -->

**[History] C23.06 initial milestones passed; cumulative review/final qualification pending — 2026-10-25.**

The separately approved initial scoped checkpoint `beb99362718489c17dfe150e5c8be0281ab34aa3` passed the complete maintained clean routine. The current local two-pass API build/check gate passed, and the parent substantively inspected all 36 new rendered signatures, hypotheses, result types, docstrings, owners and source links.

The exact local C23-only checkpoint, necessary bounded amendments/full clean reruns, reuse of the existing registered validation checkout and separate local API milestone were approved by the actual reply “yes, i approve”. Push, release, publication, C24 and external-project upgrades remain unapproved.

Every bounded amendment, including these documentation updates, requires the entire clean rerun and renewed API applicability before R; rerun the API gate if invalidated. Fresh original review of all 21 criteria, substantive all-criterion reconciliation and final qualification/applicability/capture remain pending. Only actual `.lit-review/setup/c23-06-completion-20261025.json` and its linked genuine original records determine completion; no cumulative SAT assessment or future result is predicted.

The [handoff](handoffs/chunk-23.md) and notes Section 23 retain actual paths/hashes. Inventory remains 811 declarations in 57 owners, 92 root exports and 94 reviewed simp names. Other dated admission/preparation snapshots below are historical at their recorded inputs.

**[History] C23.05 qualification wording before supported closure — 2026-10-25.**

Only C23.05 with review is selected under accepted
[C23 revision 2](plans/post-release-chunk-23.md). C23.04 is closed by
`.lit-review/setup/c23-04-completion-20261025.json`, actual closure
`7284109da2b6bfc1b3aec2fc76524ce211312d99ec0d0943b677cb110c15a2d1`.
The parent verified all 291 predecessor final-source/environment entries before
admission; earlier conditional C23.04 snapshots below are historical.

No production endpoint or owner is added. Private one-letter consumers apply the
existing finite coding bound with noiseless, input-independent-output, BSC and
BEC capacities. Actual errors are respectively zero, one half for uniform
independent output, crossover probability for identity BSC decoding, and half the
erasure probability for a total BEC decoder. Zero/full noise and quarter-noise
values are retained. The existing alternating lossless family now composes its
actual sampling/input/error, Markov/DPI, Fano, finite/normalized/pointwise and
tolerance/real-limsup interfaces while its rates do not converge. Earlier unequal-
fiber, correlated-collision, singleton, zero/one-length, positive-capacity and
unbounded intermittent fixtures remain private.

Finite consumer03, composition02 and the maintained eight-target build passed
with warnings as errors. Focused/full-Shannon compiled probes passed for all 36
C23 contracts, actual owners and allowed axioms, with legacy rate/unit names only
where imported and absent from lighter ChannelCode. All four generation commands,
static validation and all five README/four guide examples passed. Inventory remains
811 declarations in 57 supported owners, 92 root exports and 94 reviewed simp names.
Full maintained trust passed all 601 retained types, 57 direct imports, the
811-declaration/94-simp environment, 92 root exports/689 exclusions and 4064 local
constants in 106 modules using only the three allowed axioms. The actual original
independent report is valid at capture
`bded7be29b38c550be9efd7df5e93f5817957497649130ca7615987411356fbc`: all three
criteria are satisfied with no findings, and substantive parent reconciliation
is complete. Its ten passing observations and separate unused JSON-shape diagnostic
are distinguished. Fresh final static validation, applicability and final capture
are still required; supported closure is authoritative only through actual
`.lit-review/setup/c23-05-completion-20261025.json` when present. C23.06, C24, clean
checkpoints, the expensive API-doc gate and publication are unselected.

**[History] C23.04 qualification wording before supported closure — 2026-10-25.**

Only C23.04 with review is selected under accepted
[C23 revision 2](plans/post-release-chunk-23.md). C23.03 is closed by
`.lit-review/setup/c23-03-completion-20261025.json`, actual closure
`b69457637d0a7fde431adde3b0d97e5a86b1ae1ea7b6d4c94cbcf4743669eb13`.
The parent freshly verified all 291 predecessor final-source/environment entries
before admission; prior conditional C23.03 blocks below are historical.

The existing `Shannon.ChannelCodingAsymptotic` adds four public theorems. An
eventual rate lower bound `R>C(W)` gives eventual error
`Pe_n ≥ 1-C(W)/R-log 2/(n*R)`, the explicit positive eventual floor
`(1-C(W)/R)/2`, and failure of vanishing error. Positivity of `R` is derived.
A fixed positive rate gap occurring infinitely often also prevents vanishing
error for arbitrary unbounded rates, but does not assert an eventual error
floor or use an unguarded real-limsup convention. No strong converse is added.

Actual constant-decoder families distinguish the premises. The noiseless Boolean
channel has capacity `log 2`; budgets `4^n` have positive-length rate `2*log 2`
and error `1-1/4^n`. The public pointwise bound gives `Pe_n ≥ 1/2-1/(2*n)`;
at `n=2`, `M=16`, actual error is `15/16` and the public lower bound is `1/4`.
A zero-capacity family uses singleton budgets on even lengths and `2^(n*n)` on
odd lengths, with unbounded rate spikes and infinitely many zero-error lengths;
there is no eventual positive error floor. Standard capacities are imported
only by the private consumer.

Corrected producer/consumer and maintained aggregate builds, all four new
focused/full-Shannon signature/allowed-axiom/owner probes, legacy rate/unit owners,
generators and static validation passed. All five README and four guide examples
passed with warnings as errors. Inventory is 811 declarations in 57 supported
owners, with 92 root exports and 94 reviewed simp names. Full maintained trust
passed all 601 retained types, 57 direct imports, the 811-declaration/94-simp
environment, 92 root exports/689 exclusions and 4028 constants in 106 modules
using only the three allowed axioms. The accepted original independent report
satisfied all three criteria with no findings; substantive reconciliation is
complete. Fresh final static/applicability checks are still required before
final capture. Supported closure is authoritative only through the actual
`.lit-review/setup/c23-04-completion-20261025.json` when it exists. [C23 notes](plans/post-release-chunk-23-notes.md) retain actual outcomes
and corrected failed attempts. C23.05–C23.06 and C24 remain unselected; C24 remains
proposed. No clean checkpoint, expensive API-doc gate or publication is selected.

**[History] C23.03 qualification wording before supported closure — 2026-10-25.**

Only C23.03 with review is selected under accepted
[C23 revision 2](plans/post-release-chunk-23.md). C23.02 is closed by
`.lit-review/setup/c23-02-completion-20261024.json`, actual closure
`5e0f0b0341c7b519e135c85b92c4d5b42ab2341ba04f57cfd9c8d2e7ebbce045`.
The parent verified all 289 predecessor final-source/environment entries before
admitting Step 3; earlier conditional C23.02 wording below is historical.

`Shannon.ChannelCodingAsymptotic` adds two public endpoints for the same supplied
positive-budget code family whose average error vanishes: every positive-tolerance
eventual rate cap by capacity, and the real limsup bound. A private Fano-based
helper first derives eventual `r_n ≤ 2*(C(W)+log 2)`. The proof then controls
error times that fixed bound; rate nonnegativity supplies the real-limsup lower/
coboundedness condition. No bounded/convergent-rate premise, global positive-length
premise or limit of error times the unbounded actual rate is assumed.

Private focused consumers apply both endpoints to actual singleton-message
families and a lossless noiseless family alternating singleton and all-binary-word
budgets. Errors are zero while even/odd rates are `0`/`log 2`, with no real limit;
zero/one-length members are checked. The extra prefix-mutation fixture remains
optional and deferred because no proof-pressure trigger arose.

Maintained producer/consumer and Shannon/Examples aggregate builds passed with
warnings as errors. Both public signature/allowed-axiom probes passed through
focused and full Shannon imports, and new plus legacy rate/unit ownership checks
passed. Generated/static validation passed at 807 declarations in 57 supported
owners, 92 root exports and 94 reviewed simp names. All five README and four
website-guide examples passed. Full maintained trust passed all 601 retained
signatures, 57 direct imports, 807 declarations/94 simp names, 92 root exports/
685 opt-in exclusions, and all 3969 compiled local constants in 106 modules
using only the three allowed axioms. The accepted original independent report
assessed all four criteria as satisfied with no findings; substantive parent
reconciliation is complete. A final fresh static check and documentation/source
applicability assessment are still required before final capture. Supported
closure is established only by the actual
`.lit-review/setup/c23-03-completion-20261025.json` when it exists. [C23 notes](plans/post-release-chunk-23-notes.md)
retain actual checks and corrected failed attempts. C23.04–C23.06 and C24 remain
unselected; C24's plan remains proposed.

**[History] C23.02 qualification wording before supported closure — 2026-10-24.**

Only C23.02 with review is selected under accepted
[C23 revision 2](plans/post-release-chunk-23.md). C23.01 is closed by
`.lit-review/setup/c23-01-completion-20261024.json`, actual closure
`ef8bd0ac9d8e3d8fd9e4c0b8f352c2959f125821dca53f5074f9a29d4674e52c`.
The parent verified all 287 predecessor final-source/environment entries before
admitting C23.02; its earlier conditional status below is historical.

`Shannon.ChannelCoding` adds seven source contracts: the two actual-law Markov
chains, decoding and encoded-input DPI, and finite, normalized and pointwise
error converses. Reverse the actual message→input→output chain before DPI to
bound message/output information by input/output information. Uniform-message
Fano then gives `(1-Pe)*log M ≤ n*C(W)+log 2` in nats for every natural length
and positive message budget, including `Pe=1`. Normalization requires `n>0`;
the pointwise error form additionally needs `R>0` and `R≤codeRate n M`, without
`C(W)<R`. No theorem divides by `1-Pe` or assumes an injective encoder/iid input.

The sole-focused-import `Examples.ChannelCoding` exercises the complete chain
on a colliding `Fin 4` repeated-bit code with correlated two-letter input and
actual error `1/2`, plus singleton/zero/one lengths and complete decoding failure
with `Pe=1`. Maintained producer/consumer and Shannon/Examples aggregate builds
passed with warnings as errors. All seven signature/axiom probes passed through
both focused and full Shannon imports, with the intended assumptions and only
allowed axioms. Static/generated checks and all five README/four website-guide
examples passed. Full maintained trust completed successfully: 601 retained
signatures, all 56 direct imports, the 805-declaration environment, 94 simp names,
92 root exports and all 3935 compiled local constants in 104 modules passed.
The accepted original independent report assessed all four criteria as satisfied
with no findings, and the parent completed substantive reconciliation. Final
documentation applicability and supported closure remain conditional on
`.lit-review/setup/c23-02-completion-20261024.json` and its actual linked records.
[Detailed notes](plans/post-release-chunk-23-notes.md) retain actual evidence.
C23.03–C23.06 and C24 remain unselected; C24's plan remains proposed.

**[History] C23.01 qualification wording before supported closure — 2026-10-24.**

The lead accepted [C23 revision 2](plans/post-release-chunk-23.md) and selected
only C23.01 with its review process. `Shannon.ChannelCode` now contains the
transparent block-code pair, actual uniform-message/output and
message/input/output laws, all required marginals, and the existing Fano error's
finite average, event and range interfaces. Input and output alphabets have
independent universes; raw laws need only finite output and an explicit positive
message budget. Codeword collisions preserve message identity.

The source includes singleton-message zero error, zero-length error `1-1/M`,
and one-letter reductions. Private `Examples.ChannelCode` source exercises these
interfaces, unequal encoder fibers with input masses `2/3,1/3` and error `1/3`,
and empty-base zero-length words. Initial maintained producer/consumer and both
aggregate builds passed with warnings as errors. Static/generated, documentation
and all 23 focused/umbrella signature/axiom probes passed; the compiled
compatibility audit preserves all 601 retained types and current owner/import
boundaries. At the initial review capture, the broader maintained trust sequence
is still running. Its final outcome, original independent review, reconciliation
and scoped closure are established only by
`.lit-review/setup/c23-01-completion-20261024.json` and linked actual records. [C23 notes](plans/post-release-chunk-23-notes.md) retain
actual evidence and adjustments. Capacity/Fano-converse endpoints remain C23.02.

The completed maintained trust suite passed all 55 direct-import probes, the
retained/current API checks, root boundaries and the 3888-constant axiom audit.
The original independent report assessed all four C23.01 criteria as satisfied,
with one optional pre-existing map-status finding. The parent reconciled the
report and corrects that status before final capture; actual scoped completion
remains determined by the private completion record.

C22 is complete by `.lit-review/setup/c22-08-completion-20261024.json`, with actual
closure `6f5fe53fa9ade90f399d37a6c8d72bcd79152650e896d51bc0e509c2a03add3f`
and checkpoint `b6ae0084b2ba24cb0130f64acdbfc7f46767581d`. Its conditional
milestone wording below is historical and does not reopen C22. No C22 clean/API
authorization transfers to C23; later steps and publication remain unselected.

**[History] C22.08 milestone wording before supported closure — 2026-10-24.**

C22.01–C22.07 and their reviews are closed by actual source-bound records.
Only C22.08 is selected. The maintained [C22 handoff](handoffs/chunk-22.md) records the
26 public additions, four owners, permanent consumers, source adaptations and
C23's two arbitrary-input bounds. Inventory remains 775 declarations in 54
owners, with 92 root exports and 94 reviewed simp names.

The lead separately approved the exact 26-path local checkpoint, bounded
review/evidence amendments, reuse of the inspected validation checkout and
the current two-pass API-documentation milestone. The full maintained clean
routine passed on the initial scoped checkpoint. The actual API gate completed
both build/check passes with reviewed Zig 0.16.0 and local file links; all 26
rendered signatures, hypotheses, docstrings, owners and source links were read.
Private C22.08 records retain actual commands, outputs, source/configuration/
dependency identities and any failed attempts separately. These are cached
local validations, not cold builds or publication.

The checkpoint excludes unrelated intake files and the pre-C22 relocation-log
entry, preserving their working bytes. Every necessary amendment requires the
entire clean routine again and renewed API applicability. The cumulative review
request must bind the current qualified candidate, not merely these earlier
milestone results. The raw consumer's synopsis correction changes no proof,
declaration or import; the current checks cover its changed file bytes.

Qualification and readiness evidence is prepared on the recorded inputs.
Actual source-bound independent review of all 26 criteria, substantive
reconciliation of every report and finding, final applicability and closure
are established only by `.lit-review/setup/c22-08-completion-20261024.json`
and its linked actual evidence. This wording asserts no future review result
or closure. Every amended checkpoint requires the full clean rerun and renewed
API applicability before qualification. C23 has not started, operational
capacity equality is outside C22, and release qualification remains after C24.
No push or publication is authorized.

**[History] C22.07 bits and C23 interface; subsequently closed, 2026-10-24.**

C22.01–C22.06 and their reviews are closed. Only C22.07 with review was
admitted after verifying Step 6's actual closure, its three satisfied criteria,
all 282 final source/environment entries and HEAD/index. Four public `_bits`
equations now convert the existing standard-channel capacities with natsToBits:
log base 2 of the alphabet size for noiseless channels, zero for constant
channels, one minus converted binary entropy for BSC, and one minus epsilon
for BEC. Canonical information measures and channelCapacity remain in nats.

StandardChannelCapacity adds only the existing Units direct import, bringing
its production imports to five. The standard-capacity consumer additionally
imports ProductChannelCapacity for private product/repeated bits identities,
actual attaining laws and arbitrary-input/block bounds. The product-capacity
consumer retains its sole focused import. It applies the generic bounds to
arbitrary p and q and to a concrete noninjective encoder from Bool × Bool:
the encoder repeats the first coordinate, and its two-letter pushforward is
correlated. Zero- and one-letter cases are retained. No iid or injectivity
premise, channel-code abstraction or operational coding theorem is introduced.

C22.07's focused producer/consumer and aggregate build, all 26 public
signature/axiom probes through focused imports and the full Shannon umbrella,
documentation-example checks, static/generated checks and the full compiled
compatibility/trust audit passed on the repaired recorded inputs. The fresh
original independent review assessed all three criteria as satisfied with no
findings on that repaired source; the parent
reconciled those assessments against source and evidence. Current inventory
is 775 declarations in 54 owners, with 92 root exports and 94 reviewed simp
names preserved. Failed implementation attempts remain separate from the
corrected source checks and successful maintained builds.
This is validation-ready status. Final source applicability and scoped closure
are established only by `.lit-review/setup/c22-07-completion-20261024.json`
when present, including fresh final static/scope checks and exact R-to-F
comparison. C22.08 has not started and retains the cumulative clean routine
and separately authorized current two-pass API-documentation qualification
and maintained handoff. C23 has not started. See C22 notes sections 21–22.

**[History] C22.06 binary erasure channel; subsequently closed, 2026-10-24.**

C22.01–C22.05 and their reviews are closed. Only C22.06 with review was
admitted after verifying Step 5's actual closure, its three satisfied criteria,
all 282 final source/environment entries and HEAD/index. The BEC constructor
uses binaryMixture with erasure weight epsilon on none and transmission weight
one minus epsilon on some input. Its information objective is exactly
(1-epsilon) times input entropy for every Boolean law, and capacity is
(1-epsilon) times log 2 in nats, throughout the closed interval [0,1].

The focused consumer derives the actual uniform witness from the public
objective and capacity formulas with uniform entropy. Raw and information
consumers retain zero/full erasure, absent-symbol zeros, pure input and every-input
zero attainment at full erasure. The existing biased input at erasure 1/3
has output masses 1/3 at none, 1/6 at some true and 1/2 at some false;
its public objective gives (2/3) times input entropy. No probability division,
null-fiber assertion, positivity premise or optimizer uniqueness is introduced.

C22.06's six-target producer/consumer and aggregate build, focused and
umbrella public signatures/axioms, all nine documentation examples, static/generated
checks and the full compiled compatibility/trust audit passed on recorded inputs.
The original independent review assessed all three criteria as satisfied with
no findings; the parent reconciled those assessments against source and evidence.
Current inventory is 771 declarations in 54 owners, with 92 root exports and
94 reviewed simp names preserved. Failed and inconclusive implementation attempts
remain separate from the corrected source checks and successful final builds.
This is validation-ready status. Final source applicability and scoped closure
are established only by `.lit-review/setup/c22-06-completion-20261024.json`
when present, including fresh final static/scope checks and exact R-to-F
comparison. C22.07 onward has not started. C22.08 retains cumulative clean and
current two-pass API-documentation qualification. See C22 notes sections 19–20.

**[History] C22.05 binary symmetric channel; subsequently closed, 2026-10-24.**

C22.01–C22.04 and their reviews are closed. Only C22.05 with review was
admitted after checking Step 4's actual closure, all three satisfied criteria,
all 280 final source/environment entries and HEAD/index. The BSC constructor
uses binaryMixture with crossover weight epsilon on the complemented bit.
The information owner proves the objective for every input, its universal bound,
capacity log 2 minus binary entropy, and direct uniform-input attainment.
The full closed parameter interval is retained, including crossover above one half.

Probability-only consumers check row masses and deterministic endpoints.
Focused information consumers exercise the public formulas at zero, one half
and one, an interior pure input, every-input zero attainment at one half, and
the biased input with true-mass 1/4 at crossover 3/4, whose output true-mass
is 5/8. No optimizer-uniqueness assertion or positive-mass premise is introduced.

C22.05's six-target producer/consumer and aggregate build, focused and
umbrella public signatures/axioms, all nine documentation examples, static/generated
checks and the full compiled compatibility/trust audit passed on recorded inputs.
The original independent review assessed all three criteria as satisfied with
no findings; the parent reconciled those assessments against source and evidence.
Current inventory is 768 declarations in 54 owners, with 92 root exports and
94 reviewed simp names preserved. Failed and stalled implementation probes
remain separate from the corrected source checks and successful final builds.
This is validation-ready status. Final source applicability and scoped closure
are established only by `.lit-review/setup/c22-05-completion-20261024.json`
when present, including fresh final static/scope checks and exact R-to-F
comparison. C22.06 onward has not started. C22.08 retains cumulative clean and
current two-pass API-documentation qualification. See C22 notes sections 17–18.

**[History] C22.04 noiseless and input-independent capacity; subsequently closed, 2026-10-24.**

C22.01–C22.03 and their reviews are closed. Only C22.04 with review was
admitted after verifying Step 3's actual closure, all four satisfied criteria,
and all 278 final source/environment entries plus HEAD/index. The selected
standard-channel owner supplies noiseless capacity log(card A) and zero capacity
for an input-independent channel. Existing diagonal entropy and independent-joint
laws give the objectives for every input; the uniform noiseless law and every
constant-channel input attain the respective capacities.

The new owner imports only ChannelCapacity and joins the full Shannon umbrella.
Its private focused consumer joins Examples and checks actual uniform/pure
inputs, non-pure constant output, a sparse ternary input and singleton alphabets.
Input nonemptiness remains explicit where capacity is formed; a supplied output
law needs no additional output-nonempty hypothesis. No new channel wrapper is needed.

C22.04's final four-target producer/consumer and aggregate build, focused and
umbrella signature/axiom probes, all nine documentation examples, static/generated
checks and the full compiled compatibility/trust audit passed on their recorded
inputs. Independent review assessed all three selected criteria as satisfied with
no findings; the parent reconciled those assessments against source and evidence.
Current inventory is 764 declarations in 53 owners. The compiled audit confirms
the preserved 92 root exports and 94 reviewed simp names. The failed consumer
invocation, corrected probe and subsequent source builds remain separate records;
the parent proof refinement retains its own passing build evidence.
This is validation-ready status. Final source applicability and scoped closure
are established only by `.lit-review/setup/c22-04-completion-20261024.json`
when present, including fresh final static/scope checks and exact R-to-F
comparison. C22.05 onward has not started. C22.08 retains the separate cumulative
clean and current API-documentation milestone. See C22 notes sections 15–16.

**[History] C22.03 product capacity; subsequently closed, 2026-10-24.**

C22.01 and C22.02 are closed. Only C22.03 with review was admitted after
the parent verified Step 2's actual closure, its three satisfied criteria and all
276 captured source/environment entries plus HEAD/index. The selected work adds
product-capacity additivity, repeated-channel capacity and the arbitrary-block-input
nC bound, using the existing C18 actual-marginal inequality and independent-input
identity. Coordinate maximizing PMFs supply the lower witness. Index, input and
output universes remain independent; empty products and zero blocklength remain
within the contract.

The new focused owner imports ChannelCapacity and SemanticBridge.ProductChannel.
It joins only the full Shannon umbrella. Its private consumer joins Examples
and covers heterogeneous channels, supplied product/iid achievers, a genuinely
correlated duplicated-bit input with a strict capacity gap, singleton/empty
products, n=0/n=1 and the vacuous empty-base zero-word channel.

C22.03's four-target producer/consumer and aggregate build, early focused and
umbrella signature/axiom probes, all nine documentation examples, static/generated
checks and the full compiled compatibility/trust audit passed on their recorded
inputs. Independent review assessed all four selected criteria as satisfied with
no findings; the parent reconciled those assessments against source and evidence.
Current inventory is 762 declarations in 52 owners. The compiled audit confirms
the preserved 92 root exports and 94 reviewed simp names. Earlier failed attempts
and successful corrections remain separate records.
This is validation-ready status. Final source applicability and scoped closure
are established only by `.lit-review/setup/c22-03-completion-20261024.json`
when present, including fresh final static/scope checks and exact R-to-F
comparison. C22.04 onward has not started. C22.08 retains the separate cumulative
clean and current API-documentation milestone. See C22 notes sections 13–14.

**[History] C22.02 relabeling and postprocessing; subsequently closed, 2026-10-24.**

C22.01 is closed. Only C22.02 with review was admitted after the parent matched
its actual predecessor closure and all 276 captured source/environment entries.
The three new exports prove simultaneous equivalence invariance and stochastic
and deterministic output-processing bounds. Four independent relabeling universes
and locally transported input nonemptiness are confirmed by actual signatures.
Markov supplies DPI; Convexity remains confined to the private consumers.
The permanent consumers check a distinct-mass/row Fin 3 cycle, joint-law transport,
unchanged output and MI, wrong-inverse masses, one-sided relabeling, stochastic
processing, noninjective collapse and mixtures of achieving inputs including 0/1.

C22.02's corrected four-target build, focused and umbrella signature/axiom
probes, all nine documentation examples, static/generated checks and the full
compiled compatibility/trust audit passed on their recorded inputs. Independent
review assessed all three selected criteria as satisfied with no findings; the
parent reconciled those assessments against the source and evidence.
Current inventory is 759 declarations in 51 owners. The compiled audit confirms
the preserved 92 root exports and 94 reviewed simp names. Earlier producer and
consumer failures remain separate records from their successful corrections.
This is validation-ready status. Final source applicability and scoped closure
are established only by `.lit-review/setup/c22-02-completion-20261024.json`
when present, including fresh final static/scope checks and exact R-to-F
comparison. C22.03 onward has not started. C22.08 retains the separate cumulative
clean and current API-documentation milestone. See C22 notes sections 11–12.

**[History] C22.01 capacity-core snapshot; subsequently closed, 2026-10-24.**

The lead approved [C22 revision 2](plans/post-release-chunk-22.md) and selected
only C22.01 with review. C21 is closed by its original source-bound completion
chain and [maintained handoff](handoffs/chunk-21.md); the snapshots below are
historical and do not reopen it.

`Shannon.ChannelCapacity` now contains the seven selected declarations for
finite-channel information capacity in nats: the actual-objective supremum,
objective/order bounds, an attaining input PMF, nonnegativity and both alphabet
bounds. Nonempty input is explicit; output nonemptiness is derived from a row.
Private focused consumers reuse one maximizing input and cover pure ternary,
singleton and empty-domain cases. Direct imports are Topology, EntropyBounds
and SemanticBridge.Theorems; Markov is unnecessary for this step.

C22.01's corrected producer/consumer and aggregate builds, focused and umbrella
signature probes, all nine documentation examples, static/generated checks and
the full compiled compatibility/trust audit passed on their recorded inputs.
Independent review assessed all four selected criteria as satisfied with no
findings; the parent reconciled each assessment against the source and evidence.
Current inventory is 756 declarations in 51 owners; the compiled audit confirms
the unchanged 92 root exports and 94 reviewed simp names. The initial style
warning and the successful `let` correction remain separate retained results.
This is validation-ready status. Final source applicability and scoped closure
are established only by `.lit-review/setup/c22-01-completion-20261024.json`
when present, including fresh final static/scope checks and the exact R-to-F
comparison. The clean cumulative routine and current API-documentation milestone
remain C22.08; no later step is selected.
See [C22 notes](plans/post-release-chunk-22-notes.md), sections 8–10.

**[History] C21.05 cumulative qualification snapshot; closed by its original completion chain, 2026-10-23.**

C21.01--C21.04 and their review processes are closed by their source-bound
completion records. Before Step 5 admission, the actual Step 4 four-criterion
closure `e22cd90cec76a7b22aa4bd3f92fbdfdeb39a3a86ec1834a01aa2f835a4538e57` and exact final-source/environment
applicability were verified. The original report was accepted and reconciled;
earlier candidate snapshots below are historical, not open predecessor work.

The conditional human request selects only C21.05 with review under approved
revision 2. Authority/admission: `.lit-review/setup/c21-05-session-input-20261023.json` and `c21-05-admission-result-20261023.json`.

The delivered `Shannon.SourceCodingAsymptotic` package contains above-entropy
almost-lossless achievability, the below-entropy strong converse, the general
necessary-rate converse without rate regularity, and the operational `IsGLB`
entropy threshold. Actual positive natural budgets and total deterministic
decoders use nats. Each achieved upper rate uses one budget/code family for
every positive tolerance; no membership-at-entropy assertion is made.
Permanent private consumers include the positive-entropy unbounded oscillation,
intermittent low-rate obstruction, complete same-source package, biased sparse
compression below support-size rate, pure/singleton and changed-prefix cases.

Step 5 adds no mathematical endpoint. Inventory remains 749 declarations in
50 supported owners, 92 root exports and 94 reviewed simp names. The separately authorized initial checkpoint `463021c1493dd2b28e0730dc64fbace3fd29a67a` passed the complete maintained clean routine. Both actual local API build/check passes and the parent inspection of all four new elaborated declarations passed on their recorded inputs. That initial candidate is validation-ready. Final candidate qualification, readiness, cumulative acceptance and closure are established only by `.lit-review/setup/c21-05-completion-20261023.json` and its linked actual current-candidate validation/API applicability, genuine original independent report, complete seventeen-criterion matrix, substantive parent reconciliation and final-source qualification. This wording asserts no future PASS or closure. Every amended checkpoint, including the evidence updates here, requires the complete clean rerun and renewed API applicability before qualification; these initial results do not qualify later writes automatically. The final checkpoint identity belongs in that actual evidence chain, not in a prediction of a commit containing this text.
The actual C21 evidence below and in notes section 13 establishes this initial
qualification; Step 4 checks and historical C20 HTML retain their original limits.

The [maintained C21 handoff](handoffs/chunk-21.md) records delivered mathematics,
same-family quantifiers, adaptations, ownership, evidence limits and remaining
C22/C23/C24 work. Final qualification and closure have exactly the conditional
completion-record meaning stated above; no future review verdict is asserted.
The approved local checkpoint does not authorize push/publication, a naming
migration or later-chunk execution.
See the [C21 notes](plans/post-release-chunk-21-notes.md) section 13 and actual private records.

**[History] C21.04 final candidate snapshot; subsequently completed by its private record, 2026-10-23.**

C21.03 is complete by `.lit-review/setup/c21-03-completion-20261023.json` and
its linked source-bound closure. Its three criteria, original independent report
and reconciliation were checked; all 285 final-source entries and nine clean
dependency pins matched before Step 4 admission.

The conditional human request selects only C21.04 with review under the approved
revision-2 plan. Authority/admission: `.lit-review/setup/c21-04-session-input-20261023.json` and `c21-04-admission-result-20261023.json`.

`Shannon.SourceCodingAsymptotic` adds `sourceCoding_threshold`: entropy is the
greatest lower bound of asymptotic upper rates achieved by actual
positive-budget finite-iid families with vanishing error. At each rate one
budget/code family works for every positive upper-rate tolerance. The set stays
inline; this `IsGLB` statement asserts neither membership at entropy nor a
universal exact-rate code family there.

Permanent integration and boundary consumer status: Compiled private consumers assemble all four endpoints for one source, prove biased sparse compression with support cardinality two and 0<H<R<log 2 using one actual family, and cover explicit pure/singleton codes plus a genuinely changed finite prefix with scalar limit and eventual-cap preservation.

Generated inventory is 749 declarations in 50 owners, with 92 root exports and
94 reviewed simp names. Validation: C21.04 producer and four-target consumer/aggregate builds, all nine documentation examples, static/scope checks and compiled compatibility/trust qualification passed on their recorded inputs. The candidate is validation ready; final-source qualification and applicability require their actual evidence. Review:
The original independent C21.04 report is accepted and reconciled, with all four criteria satisfied. Closure remains subject to the actual private completion record and its linked source-bound certificate.

No C21.04 closure is claimed here; it requires its actual private completion
record. C21.05 and publication remain unselected. Full clean/current API
qualification and cumulative review remain C21.05.

See the [C21 notes](plans/post-release-chunk-21-notes.md) for actual evidence.

**[History] C21.03 final candidate snapshot; subsequently completed by its private record, 2026-10-23.**

C21.02 is complete by `.lit-review/setup/c21-02-completion-20261023.json`
and its linked source-bound closure; all three criteria and the original
independent report were accepted and reconciled. Before Step 3 admission,
all 285 final-source entries and nine clean dependency pins matched.
The conditional human request selects only C21.03 with review under the
approved revision-2 plan. Authority/admission: `.lit-review/setup/c21-03-session-input-20261023.json` and `c21-03-admission-result-20261023.json`.

`Shannon.SourceCodingAsymptotic` adds
`eventually_entropy_sub_le_codeRate_of_tendsto_errorProbability_zero`: every
positive-budget finite-iid code family with vanishing error has, for every
δ>0, an eventual rate lower bound H(p)-δ. Rates use nats. The theorem assumes
no rate bound, convergence or monotonicity; its pointwise argument excludes
arbitrarily large low-rate indices even when other rates are unbounded.
Permanent consumer status: Compiled private fair-source families cover exact recovery with zero error and unbounded oscillating rates plus a persistent bounded branch, and intermittent low rates with one fixed positive gap, no eventual below-entropy cap and nonvanishing error derived through the public general converse.

Generated inventory is 748 declarations in 50 owners, with 92 root exports
and 94 reviewed simp names. Validation: C21.03 producer and four-target consumer/aggregate builds, all nine documentation examples, static/scope checks and compiled compatibility/trust qualification passed on their recorded inputs. The candidate is validation ready; final-source qualification and applicability require their actual evidence.
Review: The original independent C21.03 report is accepted and reconciled, with all three criteria satisfied. Closure remains subject to the actual private completion record and its linked source-bound certificate. No C21.03 closure is claimed here; it requires
its actual private completion record. C21.04--C21.05 and publication remain
unselected. Full clean/current API qualification remains C21.05.
See the [C21 notes](plans/post-release-chunk-21-notes.md) for actual evidence.

**[History] C21.02 final candidate snapshot; subsequently completed by its private record, 2026-10-23.**

C21.01 is complete by `.lit-review/setup/c21-01-completion-20261023.json`
and its linked source-bound closure. The fresh request, "Do Step 2 with its
review process", selects only C21.02 under the approved revision-2 plan. The
earlier consumed conditional intake remains separately recorded and was not
re-armed. Authority/admission evidence: `.lit-review/setup/c21-02-fresh-session-input-20261023.json` and `c21-02-fresh-admission-result-20261023.json`.

The existing `Shannon.SourceCodingAsymptotic` owner adds
`tendsto_errorProbability_iid_one_of_eventually_codeRate_le`: every positive-budget
finite-iid code family eventually capped at R below entropy has error tending
to one. The private pointwise typical-set estimate retains explicit n>0 and
M>=1 guards and remains usable at isolated low-rate indices. Rates use nats;
no full-support, positive-entropy, rate-convergence, global-cap or nonnegative-R
hypothesis is added to the public theorem.

Generated inventory is 747 declarations in 50 owners, with 92 root exports and
94 reviewed simp names. Validation: Initial focused builds, static checks, all nine documentation examples and compiled compatibility/trust checks passed on their recorded inputs. The candidate is validation ready; final-source qualification and applicability require their actual evidence.
Review: The original independent report is accepted and reconciled, with all three C21.02 criteria satisfied. Closure remains subject to the private completion record and its linked source-bound certificate. No C21.02 closure is claimed here.
C21.03--C21.05 and publication remain unselected; full clean/current API-documentation
qualification remains C21.05. The [C21 notes](plans/post-release-chunk-21-notes.md)
retain actual commands, failures, review and applicability evidence.

**[History] C21.01 final candidate snapshot; subsequently closed, 2026-10-23.**

The lead accepted the [C21 revision-2 plan](plans/post-release-chunk-21.md)
and selected **only C21.01 with review**. This is execution authority, not a
formal revision-2 PLAN review. C20 is closed by
`.lit-review/setup/c20-05-completion-20261023.json` and its linked certificate;
fresh prerequisite inspection confirmed that closure, the preserved C20 source
and dependency pins at checkpoint `dee3cc9848389d27d41b21ecc6e39f3c4761ea97`.
Historical provisional snapshots below do not reopen C20.

The new `Shannon.SourceCodingAsymptotic` source contains
`exists_blockSourceCode_tendsto_errorProbability_zero`: for every finite PMF
and target rate above entropy, one positive-budget dependent code family has
error tending to zero and an eventual rate cap. Rates use nats. Private producer
lemmas retain rounding, recovery and zero-blocklength checks; private public-API
consumers use the same witness for error and rate, including pure and biased
sparse sources. No converse or entropy-threshold endpoint is delivered by Step 1.

Source generation and the frozen-manifest check passed: 746 documented public
declarations in 50 supported owners, 92 root exports and 94 reviewed simp names.
Initial focused compilation with warnings as errors, static/documentation
checks and compiled compatibility/trust passed on the recorded source. Independent
review is reconciled and the candidate is validation ready; closure is subject to
the private completion record and its linked source-bound certificate. C20's rendered API evidence does not validate the new owner.
The full clean and current API-documentation milestone remains C21.05, subject
to its later eligible request. C21.02--C21.05 and publication are unselected.
See the [C21 notes](plans/post-release-chunk-21-notes.md) for actual evidence.

**[History] C20.05 provisional qualification and handoff snapshot, 2026-10-23.**

C20.01--C20.04 and their reviews are complete by their private source-bound
records. Step 5 was admitted after verifying Step 4's three satisfied criteria,
accepted and reconciled original report, passing final evidence and exact final
source applicability. C20.05 adds no mathematical endpoint.

The finite package contains 24 additions: the generic Fano event bridge, twelve
SourceCoding declarations and eleven CodingRate declarations. Inventory is 745
in 49 supported owners; root exports remain 92 and reviewed simp names 94.
The maintained [C20 handoff](handoffs/chunk-20.md) records the actual interfaces,
three permanent consumer owners, source adaptations and C21/C23 boundaries.

The separately authorized local API-documentation milestone passed both actual
build/check passes with reviewed Zig 0.16.0 and local file source links. All 24
new declarations' elaborated signatures, hypotheses, docstrings, owners and
source links were inspected against source. This is warm/incremental output,
not a cold build or publication. Exact identities, any failures and applicability
are retained in the [C20 notes](plans/post-release-chunk-20-notes.md#15-c2005-cumulative-qualification-and-handoff).

The lead approved the prepared 24-path local checkpoint, necessary same-scope
C20.05 amendments and reuse of the existing detached validation checkout.
Initial checkpoint `940e5e76a1f35e3f67bf131b004b3b056f9024ea` passed the complete
maintained routine. API evidence remains applicable, with only the maintained
frozen-manifest CRLF/LF correspondence between checkouts. Each amended candidate
requires a complete clean rerun and fresh applicability checks, retained privately.
C20.05 is validation-ready; cumulative review, reconciliation and final closure
are established only by their actual source-bound records. Closure is established only by
`.lit-review/setup/c20-05-completion-20261023.json`, when present, and its linked
source-bound certificate. C21 and publication remain unselected.

**[History] C20.04 operational and C19 integration consumers, 2026-10-23.**

C20.01--C20.03 and their reviews are complete by their private source-bound
records. The conditional Step 4 request was admitted after verifying Step 3's
closure, accepted and reconciled review, all four criteria and exact final-source
applicability. Only C20.04 is selected.

Permanent SourceCoding consumers now exercise a constructed fair-source witness
with exact error, pure and singleton sources, arbitrary zero-length codes and
explicit zero-message impossibility. The separate private
`Examples.SourceCodingTypicalSet` composes public C19 and C20 interfaces. One
dependent rounded-budget family retains typical-word recovery and the complement
error bound at every length, positive-length rate bounds and explicit empty-word
initialization. Its arbitrary-code rate converse accepts any real target. The
existing typical-probability limit supplies complement convergence beside these
finite statements; no coding-error limit or entropy threshold is proved.

Public inventory remains 745 declarations in 49 owners, with 92 root exports and
94 reviewed simp names. The new consumer joins only Examples; coding producers
retain their independent import boundaries. The [C20 notes](plans/post-release-chunk-20-notes.md#14-c2004-operational-and-c19-integration-consumers)
record proof choices and qualification. Closure is subject to
`.lit-review/setup/c20-04-completion-20261023.json` and its linked certificate.
Cumulative qualification and the maintained handoff remain C20.05 duties.

**[History] C20.03 rates, integer ceilings and binary representation, 2026-10-23.**

C20.01 and C20.02 and their reviews are complete by their private source-bound
records. The conditional Step 3 request was admitted after verifying Step 2's
closure, reconciled report, satisfied criteria and exact final-source identity.
Only C20.03 is selected. The persistent reviewer and its disclosed historical
context limitations are retained.

The new focused `Shannon.CodingRate` owner supplies eleven scalar declarations:
rate in nats, positive-length budget equivalence and exponential recovery,
ceiling-exponential budgets, the nonnegative-target rate sandwich, and fixed
binary-length conversion. Private `Examples.CodingRate` exercises actual bit
padding with total decoding, exact recovered outputs and error, minimal-length
rate overhead and degenerate/negative boundaries. SourceCoding and CodingRate
remain independent focused owners; only the private consumer imports both.
The inventory is 745 declarations in 49 owners, with root exports 92 and
reviewed simp names 94 unchanged.

The [C20 notes](plans/post-release-chunk-20-notes.md#13-c2003-implementation-and-qualification)
retain implementation, qualification and limits. Only
`.lit-review/setup/c20-03-completion-20261023.json` and its linked source-bound
record, when present, establish Step 3 closure. C19 coding integration and
cumulative C20 qualification remain later steps.

**[History] C20.02 arbitrary-law one-shot bounds, 2026-10-22.**

C20.01 and its review are complete by
`.lit-review/setup/c20-01-completion-20261022.json`; the conditional Step 2
request was admitted after checking that closure, all four criteria, its
reconciled original report and exact final-source applicability. Only C20.02
is selected. The same persistent reviewer remains bound, with its recorded
context limitations and a narrower-context-reading follow-up retained.

The finite SourceCoding owner adds law-free recovery on a selected set,
law-based recovery plus the complement error bound for the same code, and the
arbitrary-law success converse with a nonnegative atom cap. Public inventory
is 734 declarations in 48 owners; root exports remain 92 and reviewed simp
names 94. Imports and dependency pins are unchanged. Permanent consumers use
the public endpoints for empty sets, exact/spare budgets, selected zero-mass
words and an explicitly correlated two-letter law.

The [C20 notes](plans/post-release-chunk-20-notes.md#12-c2002-implementation-and-qualification)
record implementation and qualification. Only
`.lit-review/setup/c20-02-completion-20261022.json` and its linked source-bound
record, when present, establish C20.02 closure. Rates, C19 coding integration
and cumulative C20 qualification remain later steps.

**[History] C20.01 implementation and qualification, 2026-10-22.**

C19 is complete by its private closure and maintained handoff, verified during
C20 initialization. The lead approved C20 revision 2 and selected only Step 1
with review. The new focused `Shannon.SourceCoding` owner exposes transparent
core/block code pairs, encoder/decoder/error accessors, a finite success set,
its exact membership, cardinality bound and success/error complement. Fano adds
a type-generic failure-event identity without new imports or public assumptions.
Private consumers check a colliding fair-binary code, a connected selected-set
construction with empty-set fallbacks, infinite source types and zero-length
boundaries. Public one-shot coding bounds and rates remain later steps.

The generated inventory is 731 declarations in 48 owners, with 92 root exports
and 94 reviewed simp names. The lightweight root, semantic umbrella, dependency
pins and frozen release contract are unchanged. Validation and review are recorded
in the [C20 notes](plans/post-release-chunk-20-notes.md#11-c2001-implementation-and-qualification).
Completion is established only by `.lit-review/setup/c20-01-completion-20261022.json`
and its linked source-bound record, when present. Earlier review-context exposure
is retained explicitly; no clean revision-1 plan-review gate is claimed.

**[History] C19.05 initial qualification and maintained handoff, 2026-10-20.**

C19.01--C19.04 and their reviews are complete by actual private records. C19.05
was admitted after exact predecessor closure/source verification and adds no
mathematical endpoint. Its maintained C20/C21 handoff records all eight public
declarations, permanent consumers and the sixteen approved criteria. Inventory
remains 721 declarations in 47 owners, with 92 root exports and 94 reviewed simp names.

The lead approved the exact 23-path local checkpoint, necessary C19.05-only
amendments, reuse of the existing detached validation checkout, and the separate
actual two-pass local API-documentation milestone.

Initial checkpoint `66b65b9e14af0d10cd127b66ad1f3d16f8cea3fd` passed the complete
`python scripts/validate_release.py` routine in the clean validation checkout.
API01 remains **FAIL**: its first build completed (6361 jobs), but the semantic
check found the new AEP and TypicalSet HTML pages missing after cached final
HTML replay. The parent preserved and moved only the final HTML marker and its
`.trace`/`.hash` companions; source, pins, checkers and Git identity were unchanged.
This bounded generated-cache recovery is not passing API evidence.

The parent reran `python scripts/validate_release.py api-docs` as API02 in the
primary checkout in file mode, using reviewed Zig 0.16.0. Both actual build/check
passes of API02 succeeded. The parent inspected all eight new declarations' actual
signatures, hypotheses, docstrings, owners and local source links, and verified
API-source correspondence to that clean checkpoint. These are warm/incremental
executions and local output, with no cold-build or publication claim.
Clean correspondence is byte-identical for 109/110 API inputs and 102/103 validation
inputs. The sole `docs/v0.1-public-api.json` difference is the existing maintained
LF/CRLF two-hash allowance: uniform CRLF-to-LF bytes and parsed values agree, and
the clean file equals the requested Git blob. Primary API02 inputs are unchanged.
Later applicability checks retain that explicit correspondence, configuration, dependencies and
the two owner pages; whole-tree validity is reused from completed API02 and its
original wrapper check, without claiming a fresh whole-tree rehash.

These are initial qualification facts. Any amended checkpoint requires the complete
clean rerun and exact API-evidence applicability assessment. The fresh all-sixteen-
criterion review, original-report reconciliation, final validation and F capture
are established only by their actual source-bound records. Final closure depends on
`.lit-review/setup/c19-05-completion-20261020.json`, when present, and its linked completion chain;
this prose asserts no future gate, review result or closure. C20--C24 and publication
remain unselected.

See the [C19 handoff](handoffs/chunk-19.md) for contracts and evidence limits.

**[History] C19.04 typical-set cardinalities independently reviewed, 2026-10-20.**
C19.01--C19.03 and their reviews are complete by actual private records.
Step 4 was admitted after checking C19.03's closure, four satisfied criteria,
reconciled report and all 265 exact final-source entries/environment/Git identity.
The finite `Shannon.TypicalSet` owner adds `card_weakTypicalSet_le` and
`prob_mul_exp_le_card_weakTypicalSet`. Both apply to every natural length and
real width, without full-support or positive-entropy assumptions. The lower
bound retains the actual real outer-measure probability of the same strict
supported typical set. Zero-length and nonpositive-width cases remain empty.
Finite consumers instantiate the bounds at those boundaries and at pure laws
and binary strict bands; the positive-width empty example also disproves the
lower bound with its probability factor omitted.
One private `Examples.AEP.typical_inputs` consumer assembles complement
convergence, atom/cardinality upper bounds and the natural message-budget
conversion for the same set and real probability representation. Exponential
positivity derives `1 <= M`, and `Fintype.card (Fin M) = M` is explicit.
Another private consumer derives the eventual lower bound for independent
positive epsilon and delta, with no delta-below-one hypothesis.
Inventory is 721 declarations in 47 owners; root exports remain 92 and reviewed
simp names remain 94. Imports and the normative plan are unchanged.
Focused producer/consumer/aggregate, documentation and full compiled trust
checks passed. The persistent independent STEP review reported no findings and
assessed all three criteria SATISFIED; its original report is explicitly reconciled.
Final qualification checks factual prose and exact applicability of the unchanged
compiled inputs. Completion is established only by
`.lit-review/setup/c19-04-completion-20261020.json` when present.
See the [C19 notes](plans/post-release-chunk-19-notes.md#14-c1904-cardinality-bounds-and-downstream-inputs--2026-10-20)
for evidence and limits. C19.05 clean/API-documentation qualification and the
maintained handoff remain unselected; no coding or integer-rounding result is added.

**[History] C18.06 cumulative qualification and handoff, 2026-10-18.**
C18.01--C18.05 and their reviews are complete by actual private records.
The C18.05 closure and all 258 captured entries/environment/Git state matched
before the conditional C18.06 request was admitted on 2026-10-18. Only C18.06
is selected; its fifteen mathematical theorems are unchanged from Step 5.
The maintained handoff records the C16--C18 producer/consumer chains. Inventory
is 713 declarations in 45 owners, with 92 root exports and 94 reviewed simp names.

The lead approved the exact 28-path local checkpoint, necessary C18.06-only
review/evidence amendments within that scope and reuse of the inspected detached
validation checkout. Initial checkpoint `8b30dc96e89a9b4e0224b059faed48e19a4e5f1e`
passed the complete maintained clean routine. The primary checkout preserves
the three excluded files and the older unrelated project-log entry.
Fresh actual two-pass current file-mode API documentation passed separately;
all fifteen signatures, hypotheses, docstrings, owners and source links were
inspected. The initial missing-page failure and bounded three-marker recovery
remain recorded with their evidence limits.

This is captured qualification prose. Review readiness, fresh all-twenty-criterion
independent review, explicit reconciliation and exact final validation/source
applicability require their actual source-bound records. Supported closure is
established only by those records and
`.lit-review/setup/c18-06-completion-20261018.json` when present;
this account does not certify those later events. Every amendment requires the
complete maintained clean rerun and exact API applicability.
C19--C24, push, tag, release, publication and dependency changes remain unselected.
See the [C18 handoff](handoffs/chunk-18.md) for contracts, evidence limits and
separate C19/C22/C23 responsibilities.

**[History] C18.06 review-record remediation, 2026-10-18.** The amended
`b5e77c741caca836ea8d0a769d140bd1771cb34a` checkpoint passed clean qualification,
and the cumulative reviewer assessed all twenty criteria SATISFIED. A FAIL
disclosure was erroneously cited as passing evidence in the first report. Its
reviewer-authored correction retained all substantive content, but the installed
delivery-hash rule classified it as a conflicting duplicate. Both original
classifications remain retained; no report acceptance or closure resulted.
The lead explicitly approved bounded workflow remediation, its independent
review and fresh source qualification beyond the original 28 paths. The exact
authority and resulting evidence are under
`.lit-review/setup/c18-06-remediation-20261018/`. The repair's resolution alone
does not accept a report: fresh initial validation, self-review, reassessment
and source-bound cumulative review remain required. Completion still requires
the private completion record above. Mathematical contracts and C19 selection
are unchanged. See [notes Section 21](plans/post-release-chunk-18-notes.md#21-authorized-report-format-recovery-and-requalification-2026-10-18).

**[History] C18.05 independent sources, 2026-10-18.**
C18.01--C18.04 and their reviews are complete by verified private records.
Only C18.05 of the approved plan is selected. Semantic FiniteFamily now provides
`condEntropyOf_pi_le_sum`; semantic FiniteFamilyIndependence provides
`sum_mutualInfoOf_le_mutualInfoOf_pi`. Both retain arbitrary source carriers,
dependent finite coordinate alphabets and an independently-universed finite
observation. Conditional tuple subadditivity assumes no conditional independence;
the MI lower bound assumes only unconditioned full source-family independence.
The same observation occurs in every summand. Private S1 consumers exercise
XOR strictness, heterogeneous/separate-universe inputs and empty/singleton families.
The internal tuple/universe checkpoint and standalone/focused/aggregate,
static/generated, documentation and compiled compatibility/trust qualification
passed. Actual proof routes, corrections, actors and limits are in the C18 notes.
Independent C18.05 STEP review reports no findings and all three criteria SATISFIED; the original report is explicitly reconciled. Final validation, final source capture and source-bound closure remain pending.
Generated inventory is 713 supported declarations in 45 owners;
root exports remain 92 and reviewed simp names 94. Actual completion is
established only by `.lit-review/setup/c18-05-completion-20261018.json` when present. C18.06, commit/push and release
work remain unselected. See the [C18 notes](plans/post-release-chunk-18-notes.md).

**[History] C18.04 channel MI implementation, 2026-10-17.**
C18.01--C18.03 and their reviews are complete by verified private records.
Only C18.04 of the approved plan is selected. The semantic FiniteProduct owner
adds the general independent-pair MI equality, with positive within-pair dependence
allowed and separate universes. ProductChannel adds the arbitrary-input bound,
product-input and iid equalities, exact entropy gap and output-mutual-independence
iff. All six endpoints retain the approved assumptions and existing focused imports.
Private E2/C2/C3/H1 consumers cover positive and heterogeneous pairs, noisy and
strict correlated channels, constant/singleton equality, iid boundaries, parity
outputs and noninjectively encoded input laws with coordinate-objective caps.
Standalone/focused/aggregate compilation, static/generated checks, documentation
examples and compiled compatibility/trust qualification passed. Earlier failures
and their local corrections remain recorded with original output and snapshots.
C18.04 and its review are complete by the actual private completion record, freshly verified at C18.05 intake.
Generated inventory is 711 supported declarations in 45 owners; root exports
remain 92 and reviewed simp names 94. Actual completion is established only by
`.lit-review/setup/c18-04-completion-20261017.json` when present. C18.05--C18.06,
commit/push and release work remain unselected. See the [C18 notes](plans/post-release-chunk-18-notes.md).

**[History] C18.03 conditional-output entropy review reconciliation, 2026-10-17.**
C18.01 and C18.02 and their reviews are complete by verified private records.
The lead's conditional request selects only C18.03 after exact predecessor
closure/source verification. One new endpoint in semantic ProductChannel proves
conditional output entropy additivity for arbitrary correlated finite inputs,
with actual coordinate marginals and swapped joints. Private C1 consumers check
noisy correlated inputs, absent-coordinate row invariance, supported recovery
and the unchanged null fallback. The owner has three approved direct imports;
the consumer separately imports Markov for its semantic checks.
Standalone and focused producer/consumer compilation, aggregate builds,
static/generated checks, documentation examples and compiled compatibility/trust
qualification passed. Earlier failures and local corrections remain in the notes.
Contextual self-review and separate reassessment are complete; the original
independent report is explicitly reconciled.
C18.03 and its review are complete by the actual private completion record, freshly verified at C18.04 intake.
Generated source inventory is 705 declarations in 45 owners; root exports remain
92 and the simp set 94. See the [C18 notes](plans/post-release-chunk-18-notes.md).
Actual closure will be established by
`.lit-review/setup/c18-03-completion-20261017.json` when present.
C18.04--C18.06 and release work remain unselected.

**[History] C18.02 finite-product KL implementation, 2026-10-17.**
C18.01 and its review are complete by their actual private record. The lead's
conditional request was admitted only after exact predecessor source,
environment and Git verification. The separate ProductKL owner now supplies
four product/iid KL endpoints: unconditional ENNReal formulas and support-guarded
Real forms. Binary infinite-value additivity and dependent splitting/induction
passed the early checkpoint; all four endpoints pass focused compilation.
Private consumers cover sparse heterogeneous products, actual support,
incomparable overlapping supports and failure of unguarded Real summation,
plus empty/singleton and iid length boundaries. Focused producer/consumer and
aggregate builds, standalone checks, static/generated checks, documentation
examples and compiled compatibility/trust qualification passed. Independent
STEP review reports no findings and all four criteria SATISFIED; its original
report is explicitly reconciled. Final validation and closure are established
by the actual private completion record.
Current source inventory is 704 declarations in 44 owners; root exports remain
92 and the simp set 94. See the [C18 notes](plans/post-release-chunk-18-notes.md).
Actual closure will be established by
`.lit-review/setup/c18-02-completion-20261017.json` when present.
C18.03--C18.06 and release work remain unselected.

**[History] C18.01 product/iid entropy implementation, 2026-10-16.**
The lead accepted [C18 revision 2](plans/post-release-chunk-18.md) and selected
only C18.01 with its review process. C17 is complete by the actual predecessor
record at HEAD `dacb55f97c1f942db929c59e99ea0fb9b8ac7cdd`; its captured provisional
wording below is historical. The current implementation adds `entropy_finiteProduct` and
`entropy_iid` in the existing semantic FiniteProduct owner, reusing full-family
independence. Private consumers exercise a heterogeneous sparse non-iid family,
positive sparse iid entropy, zero/one lengths, singleton alphabets and a genuinely
empty product. Focused and standalone compilation, static/generated checks,
documentation examples and compiled compatibility/trust qualification passed.
The independent STEP report found no findings and satisfied all three
criteria; the parent explicitly reconciled it. Source inventory is 700
declarations in 43 owners; the root
still exports 92 names and the reviewed simp set remains 94 names.
The [C18 notes](plans/post-release-chunk-18-notes.md) retain exact evidence and
limitations. Final validation and closure are established only by
`.lit-review/setup/c18-01-completion-20261016.json`; this is a pre-capture status.
C18.02--C18.06, commits, release work and publication remain unselected.

**[History] C17.05 authorized cumulative qualification, 2026-10-16.**
C17.01--C17.04 and their reviews are complete by actual private records.
The lead authorized the exact nineteen-path local C17 checkpoint, necessary
C17.05-only amendments within those paths, and reuse of the inspected clean
detached validation checkout. Initial checkpoint `06c9610be44e8f0d5ecfc6f850a011137db341bc`
passed the complete maintained clean routine in 3584.820 seconds. The primary
checkout preserves three excluded files and the unrelated project-log entry.

Fresh actual two-pass current file-mode API documentation passed separately;
all twelve ProductChannel declaration signatures/docstrings and source links
were inspected. The [maintained handoff](handoffs/chunk-17.md) records delivered
APIs, imports, permanent consumers, source adaptations, finite/empty/support/null
conventions, source applicability and separate C18/C23 interfaces.

Final amended-candidate validation, fresh all-fifteen-criterion review, explicit
reconciliation and exact closure are established only by their actual records,
including `.lit-review/setup/c17-05-completion-20261016.json` when present.
This captured account is provisional and does not itself assert C17 completion.
Every amendment needs the required clean rerun and exact API applicability.
No push, tag, release, publication, dependency change or later chunk is authorized.

**[History] C17.04 validated and independently reviewed, 2026-10-15.**
C17.01--C17.03 are complete by their actual private records. The fresh Step 4
request selected only three joint-law theorems and private elementary/semantic
consumers: arbitrary-input coordinate/block joints, independent-input exact joint
factorization, sparse and zero/one cases, correlated noisy output, noninjective
source maps and supported reconstruction with unchanged null fallback. Required
focused, standalone, static, documentation and compiled trust/compatibility gates
passed. The original independent STEP report satisfies all three criteria with
no findings and is explicitly reconciled. The [C17 notes](plans/post-release-chunk-17-notes.md)
distinguish exact evidence, earlier failures, parent and reviewer checks, and
C18/C23 interfaces. Current inventory is 698 declarations in 43 owners, with
94 reviewed simp names and 92 root exports. Final applicability and actual closure
depend on `.lit-review/setup/c17-04-completion-20261015.json`, when present.
Toolchain, pins, root and unrelated work are preserved. C17.05 cumulative
qualification, fresh review and maintained handoff remain unselected; no commit,
release or next-chunk work is authorized.

**[History] C17.03 validated and independently reviewed, 2026-10-15.** C17.01 and
C17.02 are complete by their actual private records. The fresh conditional
Step 3 request was admitted after exact predecessor closure/source verification.
Only `PMF.memorylessChannel` and private finite-block/boundary consumers are
selected. The thin specialization requires finite outputs and imposes no
input-law independence. Consumers check nonconstant-input covariance, ordered
block splitting/reconstruction and both marginals, zero/one lengths, singleton
outputs and empty/vacuous boundaries through existing product APIs. Focused,
standalone, static, documentation and compiled trust/compatibility gates passed.
The original independent STEP report satisfies all three criteria with no
findings and has been explicitly reconciled; fresh reviewer compilation and
static checks also passed. Inventory is 695 declarations in 43 owners, with
94 reviewed simp names and 92 root exports. Final applicability and actual
completion are established only by
`.lit-review/setup/c17-03-completion-20261015.json`, when present. See
[C17 notes](plans/post-release-chunk-17-notes.md) for evidence and limits.
C17.04--C17.05, commits and release work remain unselected. Toolchain, pins,
root imports and unrelated work are preserved; cumulative clean-suite and
API-documentation qualification remain with C17.05.

**[History] C17.02 validated and independently reviewed, 2026-10-15.**
C17.01 is complete by `.lit-review/setup/c17-01-completion-20261015.json`.
A fresh conditional Step 2 request was admitted after its closure and exact
source were verified. The same `Probability.ProductChannel` owner gains the
three approved independent-processing, composition and deterministic-reduction
laws; P3 uses heterogeneous sparse inputs, order-sensitive noisy stages and
existing deterministic channel algebra. Composition requires no finite original
input alphabet or input-law independence. Focused, standalone, static,
documentation and compiled trust/compatibility gates passed. The original STEP
report satisfies all three criteria with no findings and has been explicitly
reconciled; fresh reviewer compilation also passed. Inventory is 694 declarations
in 43 owners, with 94 reviewed simp names and 92 root exports. Final applicability
and actual completion are established only by
`.lit-review/setup/c17-02-completion-20261015.json`, when present.
See [C17 notes](plans/post-release-chunk-17-notes.md).
C17.03--C17.05, release work and commits remain unselected;
pins, the root and unrelated pending files are preserved.

**[History] C17.01 validated and independently reviewed, 2026-10-15.** C9--C16 are complete; C16's
actual completion record is `.lit-review/setup/c16-05-completion-20261014.json`
at `fffd0968640bb4b2cbdf07d9bdcdc573950f0bb1`. The lead accepted
[C17 revision 2](plans/post-release-chunk-17.md) and selected only its first step
with review. The focused `Probability.ProductChannel` owner contains five
raw-channel row and restriction declarations, reusing C16 products with finite outputs and arbitrary
inputs. Private consumers exercise heterogeneous sparse input-dependent rows,
finite selection/reindexing, infinite inputs and empty/vacuous boundaries.
The root, pins and simp policy are unchanged. [C17 notes](plans/post-release-chunk-17-notes.md)
track earlier failed bounded attempts, subsequent slow completion with unchanged
pins, and corrected private consumer compilation. Required focused, static,
documentation and compiled trust/compatibility gates passed. The original STEP
report satisfies all three criteria with no findings and has been explicitly
reconciled. Current inventory is 691 declarations in 43 owners, with the existing
94 reviewed simp names and 92 root exports. Final applicability and actual step
completion are established by `.lit-review/setup/c17-01-completion-20261015.json`,
when present. Later steps remain unselected.
Earlier qualification passages below retain their original chronology and do
not reopen completed chunks or certify the current candidate.

**[History] C16.05 initial qualification, 2026-10-14.** C9--C15 and
C16.01--C16.04 are complete by private records. Step 4's 248 source entries
matched before Step 5 admission. The lead authorized the exact 24-file local
checkpoint, necessary C16.05-only amendments and inspected-checkout reuse.
Initial checkpoint `d9a3f32d396cbad91c10c7778b00d0cae50361e3` passed the complete
maintained clean routine suite; the runner recorded 3293.619 seconds.
The separate actual two-pass API-doc gate and all-three-owner inspection passed
on their recorded primary source/configuration. The [handoff](handoffs/chunk-16.md)
and [notes](plans/post-release-chunk-16-notes.md) retain scope, exclusions,
failure/recovery history and evidence limits. Each amendment requires complete
clean routine revalidation and exact API applicability. Readiness, fresh review
of all 15 criteria, reconciliation and final-source closure remain required.
Only `.lit-review/setup/c16-05-completion-20261014.json`, when present, establishes actual
final completion. Earlier dated passages retain history; C17--C24 remain unselected.

**[Current] What this project is.** LeanInfoTheory is a Lean 4/mathlib library
for reusable finite discrete information theory over mathlib `PMF`s, including
semantic bridges to measures, KL divergence, channels, Markov structure, data
processing, and sufficient statistics. Certificate representation, checking,
import, and application demonstrations belong to downstream projects and are
not part of the LeanInfoTheory `v0.1.0` surface.

**[Current] Mathematical phase.** Project B is active. Cover--Thomas Chapter 2
Chunks 1-8 are checkpointed, with Chunk 8 complete through `C8.24` at source
checkpoint `1eef2289c3475ff978569f285329bdc78e060594`. The frozen
18-declaration surface adds four lightweight conditional-family CMI chain
rules, common-base channel conditional KL with finite `ENNReal` weighted and
joint chain rules plus guarded Real forms, and finite-family mutual
independence with the n-way entropy-additivity equality case. All new heavy
owners remain opt-in, and the root and certificate trust boundary are
unchanged. Generated/public references and the independent build, consumer,
trust, website, and hygiene gates all pass. The checkpoint is pushed, and its
exact-SHA Lean build/placeholder and Pages deployment workflows both pass.
Post-release mathematical planning is authorized: the proposed
[C9--C24 chunk map, revision 2](plans/post-release-chunk-map.md) awaits review.
Its accepted second-review clarifications are recorded under C18/C23 and
Section 8. The separately authorized review-workflow installation is documented
in [the protocol](review-protocol.md) and [operations](review-operations.md).
C9 is complete through C9.07 by its actual private completion record at source
checkpoint `8ee0337b20c320c384d5637de852da7f4ee09728`. The
[maintained C9 handoff](handoffs/chunk-9.md) preserves delivered APIs, evidence
and remaining-work dispositions; its captured pre-closure wording does not reopen
that completed chunk.

C10 is complete through C10.07 at source checkpoint
`37b4ba90d1ab321645f80cacef475f10a3a6ba43`, by its actual private completion
record. The [C10 handoff](handoffs/chunk-10.md) preserves its delivered 25-declaration
TV API and evidence; its provisional chronology does not reopen the completed chunk.

The approved [C11 plan, revision 2](plans/post-release-chunk-11.md) is complete
through C11.06 by its private closure at `bbead98`. The following paragraphs
retain its checkpoint and validation history.
C11.01--C11.05 and their reviews are complete by their private records, most
recently `.lit-review/setup/c11-05-completion-20260926.json`. The completed
predecessor and its exact source were verified before selecting C11.06 with review.
The cumulative candidate retains the ten public coupling declarations and both
private consumer owners, including the actual maximal witness and its swap in
Fano with exact TV error and independent-product measure interoperability.
The C11 cumulative candidate recorded 638 documented declarations in
33 owners, with 94 reviewed simp declarations and 92 facade aliases. Its baseline inventory
recorded 52 modules, 110 local edges, 5 root-reachable and 47 separate-import
modules, with 753 indexed declarations (752 documented and one example-only instance).
The lead explicitly authorized the exact local checkpoint and necessary
C11.06-only amendments. Initial checkpoint
`2147dd3449af620f41d9bed8d37c5be8252f20e8` passed the clean complete routine
suite and real two-pass current file-mode API-doc gate; the
[maintained C11 handoff](handoffs/chunk-11.md) identifies original results and the
actual Coupling-page inspection. Any amended candidate requires renewed complete
routine validation and exact API-doc applicability. C11.06's source-bound private
records establish the fresh all-17-criterion review, original-report
reconciliation, final validation and review applicability, final capture and
closure. This maintained chronology does not itself certify completion.
C12 is complete through C12.04 at `492cd6e60c5d6b42a22ef2dcbb45d21067b6d378`,
by `.lit-review/setup/c12-04-completion-20261003.json`. Its captured provisional
wording is historical; the [C12 handoff](handoffs/chunk-12.md) preserves
contracts, validation and remaining-work owners. The lead accepted the
[C13 revision-2 plan](plans/post-release-chunk-13.md). C13.01--C13.03 and their
reviews are complete, most recently by
`.lit-review/setup/c13-03-completion-20261003.json`. C13.03's exact final source
was verified before the lead's conditional C13.04 request was accepted.
C13.04 selected cumulative qualification and the [C13 handoff](handoffs/chunk-13.md).
The lead authorized the 25-file checkpoint, separate clean validation checkout
and C13.04-only amendments. Initial checkpoint
`17fb736a00448ecdd0aa824fd1928713bf716f01` passed the full routine suite in
1975.056 seconds. The [C13 notes](plans/post-release-chunk-13-notes.md)
retain the initial-checkpoint evidence and limits; subsequent validation,
review and closure are established by C13.04's source-bound completion record.
C13.04 is now verified complete at `ebe48eaea4282b1e4f245f8f45440bc930b8df73`
by `.lit-review/setup/c13-04-completion-20261003.json`; the paragraphs above
retain captured pre-closure history. The lead accepted the
[C14 revision-2 plan](plans/post-release-chunk-14.md). C14.01--C14.03 and their
reviews are complete, most recently by
`.lit-review/setup/c14-03-completion-20261007.json`. All 219 captured entries
matched Step 3's final source before the conditional C14.04 request was accepted
on 2026-10-08. The focused `Shannon.Continuity` owner contains the six planned
declarations: exact entropy, the capped scalar bound and monotonicity, and
entropy/conditional-entropy/MI budget bounds. Private consumers exercise sparse
joint laws, changing marginals, mixed thresholds, degeneracy, swap orientation
and arbitrary-source RVs. The [C14 handoff](handoffs/chunk-14.md) records delivered
contracts and remaining-work boundaries; the [notes](plans/post-release-chunk-14-notes.md)
retain original evidence and the historical revision-1 review limitation.
C14.04 is selected. The lead authorized the prepared 23-file local checkpoint,
necessary C14.04-only amendments and clean-checkout reuse. Initial checkpoint
`ca079e2` passed the complete routine suite; current two-pass API-documentation
qualification and inspection also passed. Final-candidate qualification,
cumulative all-12-criterion review, reconciliation and closure remain subject
to source-bound private records. C15--C24 remain unselected.

**[History] C15.01 qualification, 2026-10-13.** C14 completed through C14.04 at
`e982ba7cb0ac0460c90777820659482eed4e2b0e`, by
`.lit-review/setup/c14-04-completion-20261008.json`; the preceding C14
qualification paragraphs are retained history. The lead accepted
[C15 revision 2](plans/post-release-chunk-15.md) and explicitly selected only
C15.01 with review. Its new `Probability.FiniteTopology` owner forwards the PMF
product/subtype topology, supplies the real-standard-simplex homeomorphism and
finite compactness, and characterizes arbitrary-filter convergence by real atom
masses. Both zero masses and empty alphabets are included. Validation and review
status are maintained in Sections 12 and 16; closure requires the private record.
C15.02--C15.05 and C16--C24 remain unselected. No formal PLAN report is claimed.

**[History] C15.02, 2026-10-13.** C15.01 completed successfully by
`.lit-review/setup/c15-01-completion-20261013.json`; the preceding qualification
paragraph retains its pre-closure chronology. The lead conditionally selected
C15.02 with review, and its exact predecessor source matched at intake.
`Probability.TotalVariationTopology` adds joint continuity of existing finite TV
and the TV-to-zero convergence iff. Its focused consumers compose both
coordinate/TV equivalences and approach a pure law through the specified Boolean
family, with exact masses and TV. Required validation passed and the independent
review satisfied all three criteria without findings. Sections 12/16 retain the
evidence limits; the supported private record establishes final closure.
C15.03--C15.05 and C16--C24 remain unselected.

**[History] C15.03, 2026-10-13.** C15.02 completed successfully by
`.lit-review/setup/c15-02-completion-20261013.json`; its exact final source
matched before the lead's conditional Step 3 request was accepted. The existing
`Probability.FiniteTopology` owner now adds fixed map/bind continuity with only
finite input and arbitrary output, and joint-law continuity for arbitrary
alphabets. Permanent consumers check those signatures, compact channel images,
a noninjective deterministic map and the connected stochastic boundary family.
Required validation passed, and the independent reviewer assessed all three
criteria satisfied with no findings. Sections 12/16 retain the evidence and
limits; final applicability and supported private closure establish completion.
C15.04--C15.05 and C16--C24 remain unselected.

**[History] C15.04, 2026-10-13.** C15.03 completed successfully by
`.lit-review/setup/c15-03-completion-20261013.json`, with all three criteria
satisfied and no findings. All 230 captured entries matched its final source
before the lead's conditional Step 4 request was accepted. The new focused
`Shannon.Topology` owner adds finite entropy, conditional-entropy, MI and actual
fixed-channel input MI continuity. The permanent `Examples.ChannelOptimization`
consumer obtains an actual maximizing input and checks connected boundary limits
and empty/singleton cases. Required validation passed and the independent
review assessed all four criteria satisfied with no findings. Sections 12/16
retain the evidence and limits; supported private closure determines completion.
C15.05 and C16--C24 remain unselected.

**[History] C15.05, 2026-10-13.** C15.01--C15.04 and their reviews are
complete by their private records. Step 4 closure is recorded in
`.lit-review/setup/c15-04-completion-20261013.json`; all 232 final source entries
matched before conditional Step 5 intake. The [C15 handoff](handoffs/chunk-15.md)
records the 16 delivered public declarations, focused imports, actual maximizing
input consumer and boundary/degeneracy policy. The lead authorized the prepared
20-file local checkpoint, C15.05-only amendments within those paths and reuse
of the relocated validation checkout. Initial checkpoint `000aae22bf2db249e0286183b6cd3ebf4e910aba` passed the complete maintained routine suite in 3435.257 seconds.
Actual two-pass API-doc qualification and rendered inspection passed separately.
Amended-candidate qualification, fresh all-17-criterion review, reconciliation
and supported closure depend on their exact source-bound records. C16 and later
chunks remain unselected.

**[Current] `v0.1.0` release and maintenance.** The fulfilled release contract
is recorded in [`docs/v0.1-release-contract.md`](v0.1-release-contract.md). It
selects a certificate-free finite-information-theory library surface, canonical
nats with opt-in scalar conversion, Lean/mathlib `v4.33.1`, and versioned
signature-bearing API documentation. Certificate representation and checking
belong downstream; reusable finite-family, entropy, channel, KL, Markov,
independence, data-processing, and sufficiency mathematics remains upstream.
`ShannonCert` has not been accessed or modified.

The release was published on 2026-09-01 from exact commit
`0bef5ef5124d7c33afc1aaed8d4f34a1c3a5ce8f`. Annotated tag object
`bcd9090ea2720fe14b0a3e168c76ebeef1dafd47` peels to that commit; the GitHub
Release is immutable, and the tag-triggered routine gates and exact-commit
Pages deployment passed. The standalone Step 15 safety commit
`81ffef37402909481c5dea51a42973dee9a79ae6` permanently removed the automatic
tag/Release workflow and nothing else; the later
`f0d06dfab4f411ced312294e63e96bb67bba859b` reconciliation remains an
intermediate history point. The Pages workflow remains manual-only, requires a
`publish` boolean that defaults to `false`, and guards deployment separately.
Its post-release maintenance path takes unversioned project-status pages from
current `master` and rebuilds `/docs/v0.1.0/` from the exact release checkout.
Separate current-site/frozen-API identities, a full route digest, and
path-scoped link checks prevent the versioned API from being rebound.

The release surface has a five-module lightweight root, a 31-module full
Shannon umbrella, 601 documented supported declarations, 92 root exports, and
94 reviewed `simp` declarations. All 13 development/example/reference anchors
remain non-stable. The complete source-derived inventory is 44 modules, 90
local edges, five root-reachable modules, 39 separate-import modules, and 716
declarations (715 documented plus one example-only instance). The validator
enforces builds, trust and placeholder policy, frozen API/import boundaries,
proof dependencies, generated references, final release-documentation markers,
five independently compiled README examples, website integrity, workflow
safety, metadata, and repository hygiene.

École polytechnique fédérale de Lausanne (EPFL) is the rights holder; Serhat
Emre Coban is the sole software creator with affiliation `EPFL, Mathematics of
Information Laboratory`; Apache-2.0 remains the licence. `CITATION.cff` is
canonical, `.zenodo.json` and a redundant `NOTICE` remain absent, and the
tagged CFF is DOI-free. The evolving default-branch CFF records version DOI
`10.5281/zenodo.22229599`; the all-versions DOI is
`10.5281/zenodo.22229598`. Zenodo record `22229599` and DataCite carry the
structured institutional `RightsHolder`, and the 897,807-byte archive matches
all 110 files in the immutable tag byte-for-byte. The fixed Europe/Zurich
publication date is `2026-09-01`. Post-release DOI propagation changes no Lean
source, public API, toolchain, dependency, licence, tagged file, or release
asset.

**[Decision] Architectural rules that must be preserved.**

1. Use mathlib `PMF`, measure, kernel, KL, binary-entropy, and q-ary-entropy
   APIs. Do not create a toy or parallel probability theory.
2. Keep `LeanInfoTheory.lean` lightweight and mathematical. Use
   `LeanInfoTheory.Shannon` for the complete supported mathematical stack and
   focused imports when dependency weight matters. `Basic`, examples, and
   reference anchors remain explicitly non-stable and outside both umbrellas.
3. Keep canonical finite information measures in `Real` and in nats.
   Base conversion is theorem-level, opt-in infrastructure.
4. Keep lightweight algebraic definitions separate from heavier semantic
   PMF/measure/KL theorems.
5. Do not introduce `sorry`, `admit`, project axioms, `opaque`, or
   `undefined`.
6. Preserve support guards, `ENNReal.top`, and null-fiber conventions. They
   are mathematical contracts, not implementation noise.
7. During active theorem work, do not rename correct public declarations.
   Record awkward names in Future Work Note 14 and review aliases at a planned
   API checkpoint.
8. Add helpers, aliases, bundled structures, and symmetric theorem variants
   only after concrete proof or consumer pressure.
9. Treat predictable API discovery as a design objective. Before reproving a
   result, follow the source/index/API-doc/module/mathlib/Lean-search process in
   [`docs/downstream-api-feedback.md`](downstream-api-feedback.md), verify any
   candidate with a compiling probe, and retain only deduplicated actionable
   downstream friction upstream.
10. For Lean changes, run focused builds while iterating and the maintained
   milestone suite before a checkpoint.

**Source order.** Read current source first, then current checked-in plans and
documentation, then the exact relevant textbook statements, then history and
temporary handoffs. See Section 4 for the conflict protocol.

**What to read next by task type.**

| Task | Read next |
| --- | --- |
| Post-release mathematics | Read the [approved C21 plan](plans/post-release-chunk-21.md), [notes](plans/post-release-chunk-21-notes.md), [C21 handoff](handoffs/chunk-21.md), reference register and actual producers/consumers. C21.01--C21.04 are closed; only C21.05 with review is selected. Section 0 records actual qualification/review evidence and the closure boundary. |
| Chunk 8 review or later-phase intake | The completed Chunk 8 plan; Sections 3, 6-9, 11-14, and 16; the three Chunk 8 mathematical owners, two maintained example owners, semantic/examples aggregates, and current Future Work Notes 9, 14-18, and 24 |
| Review of an existing Lean theorem | Sections 3, 7, 9, and 16; the owning source module and its direct imports |
| API or module review | Sections 7, 9, 10, 11, and Future Work Notes 2-4, 14-16, 18, and 26 |
| Downstream certificate compatibility | Sections 2, 5, 7, 11, and 13; preserve general mathematical APIs without adding checker-specific ownership upstream |
| Documentation or website work | Sections 1, 4, 5, 7, 11, and 16; `AGENTS.md` website rules |
| Grant or project-description work | Sections 2, 5, 6, 8, 11, and 13; distinguish implemented work from plans |
| General Assistant maintenance | Read the whole summary, then reconcile the project log, roadmap, and current Git state |

## 1. Document Status

**[History] C24 closeout snapshot:** See the [C24 handoff](handoffs/chunk-24.md) and
Section 0 for the selected final qualification step. Earlier dated rows retain
their original source-bound evidence. Standing naming, import, simp, trust and
source-adaptation duties remain active; optional theorem, alias and blueprint
work is not made complete by cumulative qualification. The actual
`.lit-review/setup/c24-09-completion-20261028.json` alone establishes final C24 acceptance when present.

| Field | Value |
| --- | --- |
| Last updated | 2026-11-19 |
| C38.06 review reconciled | C38.01–05 are closed by their actual receipts; the five public contracts and permanent consumers are implemented. Only cumulative validation, fresh all17 review, reconciliation and the maintained C39 handoff are selected. The initial iid-equation ownership FAIL led to seven C38-only proof-body corrections; mathematical contracts, imports and acceptance remain unchanged. Corrected maintained results pass with their own source-bound receipts. Evidence: `.lake/compatibility/c38-06-validation-20261118/index.json` (original commands, outputs, actors and source maps; the generated/static records are sealed before review capture); `c38c67f0b6c044aff0a5c5630554d31dc033d7fce7353d68af1a2f19ff7e0db3` marks four selected criteria and all seventeen cumulative criteria SATISFIED with no material findings; parent agreement is `b95f53aa4c31515e03695a491b0d2712d2657629a66dfbc2fa2abeb722ad930a`. Final applicability and actual closure are governed by `.lit-review/setup/c38-06-20261118/final-checks.json` and `.lit-review/setup/c38-06-20261118/completion.json`. [Handoff](handoffs/chunk-38.md) |
| Current Release 3 method-of-types interface | C37 supplies type indices and empirical laws, C38 bounds their class cardinalities, and C39.01–04 give the general-prior word and class formulas, finite-KL bounds and singular zero-event theorem. The generic interface checks exact agreement of the finite and infinite branches. [C39 notes](plans/release-3-chunk-39-notes.md) |
| Release 3 prefix-code package | C35 gives both Kraft directions on original labels. C36 gives the universal converse, a Shannon code and an attained least mean on positive support. For a positive-length iid block, the optimum has less than one bit of overhead per block, hence less than `1/n` bits per symbol. At C36 closeout the supported surface had 888 declarations in 72 modules. [C35 handoff](handoffs/chunk-35.md) · [C36 endpoint ledger](handoffs/chunk-36.md#c40-endpoint-ledger) |
| Release 3 separation package | C33 gives achievability below capacity. C34 gives the undivided finite bound for arbitrary joint codes and rules out vanishing error above capacity. [Handoff and qualification](handoffs/chunk-34.md) |
| Completed Release 3 C32 phase | All six steps closed under `.lit-review/setup/c32-06-20261113/completion.json`. The [C32 handoff](handoffs/chunk-32.md) identifies sixteen public additions, the permanent consumers and fifteen cumulative criteria. The baseline has 873 names in 66 modules, two direct root imports, five root-reachable modules, 92 root exports and 94 reviewed simp names. |
| C29 cumulative qualification | Only C29.05 is selected under approved revision 2 after C29.04 closure and exact-source verification. All six endpoints are implemented; the maintained C30 handoff and fourteen-criterion matrix cover both projections, the total decoder and the released-error identity. The surface remains 848 declarations in 62 modules. Both released contracts, C28 842, incoming 848 and root/simp boundaries remain controls. Clean-candidate authority, complete validation, cumulative review and final applicability retain their own records; actual closure follows the C29.05 pointer above. |
| Recorded pre-C9 mathematical checkpoint | Chunk 8 source commit `1eef2289c3475ff978569f285329bdc78e060594`; the released `v0.1.0` source is exact commit `0bef5ef5124d7c33afc1aaed8d4f34a1c3a5ce8f` |
| Repository transition state | `v0.1.0` is published from immutable tag object `bcd9090ea2720fe14b0a3e168c76ebeef1dafd47` and archived as Zenodo record `22229599`. The evolving default branch carries the current project pages and DOI metadata, while maintenance staging preserves `/docs/v0.1.0/` from exact release commit `0bef5ef5124d7c33afc1aaed8d4f34a1c3a5ce8f`; the tag, Release, archive, released Lean source, and frozen public API remain unchanged |
| Lean baseline | `v0.1.0` uses Lean `v4.33.1`, commit `819816b2e0a3bf405af45ae5c7af2491d8f5bee6` |
| mathlib baseline | `v0.1.0` uses input revision `v4.33.1`, manifest commit `0df444a360eaa60ab8c11dca51a86af692955474` |
| Historical C22 source-snapshot phase | Post-release `v0.1.x`; C21 and C22.01–C22.07 are closed. Only C22.08 with review is selected. Its maintained handoff and authorized clean/API milestone checks are prepared; the actual private completion record and linked evidence determine cumulative acceptance, final applicability and closure. Current inventory is 775/54 with 92 root exports. See Sections 0 and 16 and the C22 handoff. |
| Historical C23.01 source-snapshot phase | C22 is complete by its actual private completion chain at checkpoint `b6ae0084b2ba24cb0130f64acdbfc7f46767581d`. Only C23.01 with review is selected under accepted revision 2; initial focused/static/documentation/signature and compiled compatibility checks passed. The source-generated inventory is 798 declarations in 55 supported owners, with 92 root exports and 94 reviewed simp names. Full trust, independent review and scoped closure are determined by the actual C23.01 private completion chain, not this status text. See Sections 0 and 16. |
| Historical C23.02 source-snapshot phase | C22 and C23.01 are closed by their actual private completion chains. Only C23.02 with review is admitted under accepted C23 revision 2. Maintained producer/consumer and Shannon/Examples aggregate builds, all seven focused/umbrella signature/axiom probes, static/generated checks and all five README/four guide examples passed. Full maintained trust, the accepted independent four-criterion review and substantive parent reconciliation passed, with no findings. Final documentation applicability and supported C23.02 closure remain conditional on the actual private completion record. Source inventory is 805/56, with 92 root exports and 94 reviewed simp names. C24 remains proposed. See Sections 0 and 16. |
| Historical C23.03 source-snapshot phase | C22 and C23.01–C23.02 are closed by actual completion chains. Only C23.03 with review is selected under accepted C23 revision 2. Maintained producer/consumer/aggregate builds, both focused/full-umbrella signature/axiom probes, new/legacy rate/unit ownership checks, generated/static validation and all five README/four guide examples passed. Full maintained trust, the accepted original four-criterion independent review and substantive parent reconciliation passed, with no findings. Final fresh static validation and documentation/source applicability are still required before final capture; supported closure depends only on the actual C23.03 completion record when it exists. Inventory is 807/57, with 92 root exports and 94 reviewed simp names. C24 remains proposed. See Sections 0 and 16. |
| Historical C23.04 source-snapshot phase | C22 and C23.01–C23.03 are closed by actual completion chains. Only C23.04 with review is selected. Corrected producer/consumer and aggregate builds, four focused/umbrella signature/axiom/owner probes, legacy rate/unit owners, generation/static checks and all nine documentation examples passed. Full maintained trust, the accepted original three-criterion independent review and substantive parent reconciliation passed, with no findings. Fresh final static/applicability checks and supported closure remain required; the actual C23.04 completion record, when present, is authoritative. Inventory is 811/57, root exports 92 and reviewed simp names 94; C24 remains proposed. See Sections 0 and 16. |
| Historical C23.05 source-snapshot phase | C22 and C23.01–C23.04 are closed by actual completion chains. Only C23.05 with review is selected. Private standard-channel and same-family consumers reconcile the unchanged 36 C23 declarations across three owners. Initial builds, all focused/full contract probes, generation/static checks, all nine documentation examples and full maintained trust passed. The accepted original three-criterion independent review passed without findings and is substantively reconciled. Fresh final static/applicability checks and final capture remain required; supported closure depends only on the actual C23.05 completion record when present. Inventory remains 811/57, root exports 92 and reviewed simp names 94. C23.06 and C24 remain unselected. See Sections 0 and 16. |
| Historical C23.06 source-snapshot phase | C22 and C23.01–C23.05 are closed by actual records. Only C23.06 is admitted after fresh Step 5 closure/three-criterion/all-291-entry checks. The C23 handoff and exact 21-criterion matrix are prepared; cumulative qualification is pending. Exact clean-checkpoint/reuse/amendment actions and the current two-pass API gate require separate approval and have not run; all 36 rendered inspections and the fresh 21-criterion cumulative review remain pending. Inventory is 811/57, root exports 92 and reviewed simp names 94; C24 remains proposed. See Sections 0 and 16. |
| Historical C24.01 audit phase | C23 actual closure/original reconciliation and source applicability are verified. C24 revision 2 is accepted and only C24.01 is selected with review. The complete 260-criterion programme crosswalk and 62 in-scope quantitative/process/connection rows are prepared with fresh compiled evidence; later mathematics remains unassessed. Original independent acceptance and supported closure depend on the actual C24.01 private completion record when present. Inventory remains 811/57, root exports 92 and simp names 94. See the [ledger](qualification/c24-programme.md) and [C24 notes](plans/post-release-chunk-24-notes.md). |
| Document ownership | Shared across project threads, with the project lead as decision authority |

**Purpose.** This file gives future assistants one maintained entry point for
project state, mathematical coverage, architecture, rationale, open questions,
and navigation. It should be detailed enough for planning and review but should
link to the project log instead of reproducing its chronology.

**Relationship to other documents.**

- [`AGENTS.md`](../AGENTS.md) is the operational instruction file. If an
  instruction here conflicts with `AGENTS.md`, follow `AGENTS.md` and repair
  this summary.
- [`docs/project-log.md`](project-log.md) is the detailed chronological record
  and currently owns the numbered Future Work Notes.
- [`docs/current-lean-state.md`](current-lean-state.md) is the long Lean status
  and completed-step record.
- [`docs/roadmap.md`](roadmap.md) is the public milestone roadmap.
- This living summary is the canonical cross-thread orientation and
  reconciliation layer among those sources.

**Update policy.**

1. Any project thread may edit this file when its work materially changes
   canonical project context. Separate authorization from the General
   Assistant is not required; the editing thread must reconcile affected
   sections against the governing source, builds, approved plans, project-log
   entries, and Git history.
2. Advance the validated Lean/source baseline after a coherent Lean checkpoint
   or source-changing merge. Documentation-only checkpoints do not redefine it.
3. Update Sections 0, 5, 6, 8, 12, 13, and 16 after each major mathematical
   chunk.
4. Update Sections 3, 7, 9, and 10 only when a convention, module boundary, or
   design decision actually changes.
5. Preserve completed rationale in Sections 8, 10, and 14 rather than silently
   deleting it.
6. Mark unresolved claims as **[Uncertain]**. Do not convert a conversation
   proposal into an approved plan without repository or user confirmation.
7. Verify every public declaration and module path named here against current
   source or the generated declaration index.
8. Keep this file readable as an onboarding document. Detailed step logs stay
   in `docs/project-log.md`.

## 2. Project Mission and Scope

### Mathematical goal

**[Current]** Build a rigorous, reusable finite-discrete information-theory
library that follows standard textbook mathematics while exposing theorem
statements useful for later coding, statistics, network information theory,
and converse arguments.

The present mathematical spine is Cover and Thomas, Chapter 2. Other local
references are used to refine theorem boundaries and later compatibility:
Yeung for entropy identities and certificate-facing algebra, El Gamal-Kim for
network-information-theory conventions, Polyanskiy-Wu for kernels,
sufficiency, tensorization, and estimation viewpoints, and Csiszar-Korner for
finite channels and divergence.

### Formalization goal

**[Current]** Connect a lightweight finite-PMF information-measure layer to
reusable semantic PMF, measure, kernel, KL, channel, Markov, data-processing,
and sufficiency theorems without conflating their import costs. Downstream
applications may use this mathematics for certificate checking or converse
proofs, but their representations and validators are not upstream library
responsibilities.

### Relationship to mathlib

**[Decision]** The project is mathlib-based and complementary to existing
formalization:

- reuse `PMF`, `PMF.map`, `PMF.bind`, `PMF.pure`, `PMF.toMeasure`, measures,
  kernels, and coding foundations;
- reuse `Real.negMulLog`, `Real.binEntropy`, and `Real.qaryEntropy`;
- reuse `InformationTheory.klDiv` and mathlib KL chain rules;
- add finite PMF-facing definitions and bridge theorems that are absent or
  inconvenient at the pinned version;
- upstream small generic lemmas only after assumptions and names stabilize;
- keep application-specific certificate syntax, checking, and import machinery
  downstream unless a genuinely reusable abstraction earns separate review.

### Intended users

- information theorists who want finite PMF and random-variable APIs;
- Lean/mathlib contributors interested in reusable finite probability or KL
  lemmas;
- researchers building checked entropy-inequality or converse automation;
- students and contributors working on bounded formalization tasks;
- documentation, grant, and project-description authors who need an honest
  implementation map.

### Current exclusions

**[Current]** The following are not part of the completed implementation:

- channel achievability, operational channel-capacity equality and strong
  converses; finite source coding, information capacity, standard capacities and
  weak channel-code converses are delivered. Current C23 qualification is recorded
  in Sections 0 and 16;
- entropy rates or a stochastic-process hierarchy. C38.01 supplies exact
  multinomial cardinality, C38.02 own-law iid atom/class identities, and
  C38.03–04 both type-class entropy estimates; current candidate qualification
  and review/closure qualification are recorded in Sections 0 and 16. C37.05 supplies
  positive-length empirical laws, support, exact-denominator conversion
  and empirical membership in the original class. Finite-iid AEP
  and weak typicality have separate owners;
- general measurable-space entropy and sufficient-statistics theory;
- certificate representations, checking, search, primitive recognition, or
  PSITIP/oXitip import;
- canonical or minimal sufficient statistics;
- constrained or infinite-alphabet capacity and general minimax; the selected
  finite fixed-channel supremum and attainment core is implemented by C22.01;
- theorem-level leanblueprint data, a blueprint PDF, and optional
  equation-expanded API-documentation pages.

Chunk 5 is also explicitly bounded away from a full coding theorem.

## 3. Stable Mathematical Conventions

### Finite probability and entropy

- **[Decision]** A finite distribution is a mathlib `PMF alpha`.
- `Shannon.entropy` requires `[Fintype alpha]` because its definition is the
  explicit finite sum
  `sum a, Real.negMulLog (p a).toReal`.
- Entropy values are `Real`.
- Canonical units are nats because the underlying logarithm is `Real.log`.
- `Shannon.Units` converts a real-valued quantity measured in nats to base `b`
  with `natsToBase b x = x / Real.log b`; `natsToBits` selects base `2`, and
  there is no duplicate hierarchy of base-indexed definitions.
- Zero-mass atoms contribute zero through `Real.negMulLog 0 = 0`.
- `selfInfo p a` also uses a zero branch at a zero-mass atom; only weighted
  statements assign it semantic significance there.

### Random variables and products

- A random-variable quantity is defined through the pushforward law
  `p.map X`. The source type need not be finite when only the value alphabet
  needs a finite sum.
- Joint entropy is entropy of a product-valued pushforward.
- Pair and triple marginals are `PMF.map` abbreviations.
- Lean products are right-associated. In ASCII notation, a triple law has type
  `Prod alpha (Prod beta gamma)`.
- Coordinate maps, swaps, and reassociations are explicit implementation
  devices. Public aliases should prefer mathematical left/right terminology
  only when it improves discovery without hiding a substantive orientation.

### Algebraic and semantic definitions

- `condEntropy`, `mutualInfo`, and `condMutualInfo` are defined in the
  lightweight layer by entropy identities.
- The semantic bridge proves the expected-conditional-law and KL forms.
- These are equivalent mathematical views; keeping the algebraic forms
  definitional also makes the lightweight API convenient for downstream
  symbolic consumers.
- Entropy and conditional-entropy chain rules are explicit rewrite theorems,
  not general `[simp]` normalizations.
- Finite-family mutual independence means pointwise factorization of every
  selected finite joint atom into its singleton masses. It is stronger than
  pairwise independence and is not a global indexed-family or measurable-
  independence predicate.

### Support and null fibers

- PMF support is the set of nonzero atoms; `PMF.supportFinset` is the canonical
  finite view when a `Fintype` is available.
- Support-aware statements use the law's actual support. For example,
  deterministic entropy preservation is characterized by injectivity on the
  mapped law's support, not global injectivity.
- `condFstGivenSnd` is defined only for a positive conditioning fiber.
  Numeric fiber entropy/CMI wrappers contribute zero on a null fiber.
- `condFstGivenSndChannel` and `channelPosterior` are total channels. On null
  fibers they use a documented fallback solely for totality. Weighted,
  support-restricted, or almost-everywhere theorems must make that choice
  irrelevant.
- No theorem should attribute conditional-probability meaning to a total
  posterior on a null fiber.

### Channels, Markov structure, and KL

- A finite channel is the raw function type `alpha -> PMF beta`; there is no
  bundled project channel structure.
- Output remains `p.bind W`; identity remains `PMF.pure`.
- `IsMarkovChainOf p X Y Z` means that `X` and `Z` are conditionally
  independent given `Y`.
- `IsCondIndependent` is defined by the null-fiber-safe cross-product identity;
  positive-fiber conditional-law statements are equivalences.
- Mathlib `InformationTheory.klDiv` is the canonical KL divergence and has
  codomain `ENNReal`.
- Unconditional KL contraction is stated in `ENNReal`. Real-valued KL theorems
  require support or finiteness hypotheses because `ENNReal.toReal top = 0`.
- `conditionalKlDiv r W V` compares `PMF.channelJoint r W` with
  `PMF.channelJoint r V`: both channels use the same base law `r`. Its
  definition is `ENNReal`-valued, and the finite weighted identity is
  unconditional; Real forms use explicit active-support guards to exclude
  infinite fibers.
- For finite PMFs, support inclusion is the operative absolute-continuity and
  KL-finiteness condition.

### Sufficiency

- `IsSufficientStatisticOf` is a fixed-law or fixed-prior predicate expressed
  by the reverse Markov chain `Theta -> T(X) -> X`.
- `IsSufficientChannel model W` is prior-free and family-level. Its quantifier
  order is `exists R, forall t`: one recovery channel is shared by the family.
- Family sufficiency requires exact recovery of the complete output-input
  joint law, not merely recovery of the input marginal.
- `IsSufficientStatistic` is exactly the deterministic-channel specialization
  of `IsSufficientChannel`.
- Pairwise KL equality for a larger model family does not automatically supply
  one coherent common recovery witness.

### Lean assumptions

- Prefer `[Fintype alpha]` when a statement exposes a finite sum or canonical
  enumeration.
- Prefer `[Finite alpha]` when finiteness is only used internally.
- Local measurable-space and measurable-singleton assumptions belong in
  measure/KL bridges, not in the elementary PMF vocabulary.
- Some current finite theorems intentionally carry stronger assumptions than
  the most general mathematics; Section 11 records the known cases.

### Downstream certificate boundary

- Certificate expressions, primitive tags, raw/checked structures, validators,
  adapters, and demonstrations are not LeanInfoTheory APIs.
- General finite-family inequalities and semantic results remain upstream and
  may be consumed by downstream certificate applications.
- No downstream extraction decision authorizes modifying `ShannonCert` during
  this release-preparation task.

## 4. Source-of-Truth Hierarchy

Use this order when claims disagree:

| Priority | Source | Use |
| --- | --- | --- |
| 1 | Current Lean source and successful builds | Declaration existence, theorem statement, assumptions, proof status, imports, and current behavior |
| 2 | Current checked-in instructions and approved plans | Operational policy, active phase, intended module boundaries, and approved next work |
| 3 | Exact relevant textbook statements | Mathematical intent, terminology, conventional orientation, and scope |
| 4 | Git history and targeted project-log entries | Why a design was chosen, what was tried, and when a boundary changed |
| 5 | Historical handoff reports | Conversation rationale not recoverable elsewhere; never authoritative for current names or status |
| 6 | Remote GitHub and deployed website | Public synchronization, CI, and presentation consistency |

### Conflict protocol

1. Verify the declaration or import in current source.
2. Verify the current branch, baseline commit, and build result.
3. Check `AGENTS.md`, the active project-log plan, and the roadmap.
4. Consult the exact textbook section only for mathematical intent, not for
   Lean ownership.
5. Use history to explain the discrepancy.
6. Record the conflict and its practical consequence. Do not silently select
   the most convenient source.

### Known source discrepancies at this baseline

- **[Superseded planning]** The original eight-chunk topic boundaries were
  revised by implementation. Conditional independence moved into Chunk 2;
  channels, DPI, and one-step doubly stochastic entropy growth moved into
  Chunk 3; sufficiency became Chunk 4. Use current source and Note 29, not the
  original labels, to assign ownership.

## 5. Current Mathematical Coverage

**[Current] Method of types.** C39 measures C37’s count-indexed class under an arbitrary iid prior. On the finite branch, each member has mass `exp(-n(H(q)+D(q‖p)))`. Summing the members and applying C38’s cardinality bounds leaves `exp(-nD(q‖p))` as the upper endpoint and divides it by `(n+1)^card A` for the lower endpoint. The complementary branch gives an actual ENNReal zero event and infinite canonical KL. [Statements and permanent examples](handoffs/chunk-39.md)

**[Current] Expected binary prefix length.** The source alphabet for the
encoder is `↥p.supportFinset`. A minimum-cost encoder exists for every finite
PMF. For masses `(3/4, 1/4)` its mean is one bit, while the prescribed Shannon
lengths average `5/4`. A point mass has minimum zero under known-count
coding. On iid blocks the strict additive overhead is `1/n` per symbol.
[Permanent callers and source interpretation](handoffs/chunk-36.md#permanent-consumers-and-source-interpretation)

**[Current] Binary prefix codes.** For any finite source alphabet and binary prefix assignment, the real sum of `(1 / 2) ^ length` over the labels is at most one. Conversely, any prescribed natural lengths with Kraft sum at most one are realized pointwise on the original labels. Both statements cover an empty alphabet and a single label assigned the empty word. [Focused theorems and assumptions](../LeanInfoTheory/Shannon/PrefixCode.lean)

**[Current] Source–channel reconstruction.** The selected finite interface
uses one channel use per iid source symbol, and compares two entire words
at the same blocklength. At length zero all reconstructions agree with the
unique empty word. On a singleton source alphabet the same holds at every
length. The finite composition inequality uses the actual source-encoder prior. The direct theorem in `Shannon.SourceChannelSeparation` constructs one family with vanishing block error whenever source entropy is strictly below channel capacity. For arbitrary joint word maps the undivided C34.01 converse bounds source block entropy by block capacity plus the weak Fano correction. C34.02 passes to the limit for the same encoder and decoder families when their reconstruction error tends to zero.
[C33 plan](plans/release-3-chunk-33.md)

**[Current] Random codebook laws, decoder and released-error average.** `Shannon.RandomCodebook`
retains the sampled book while the channel uses its sent word. Its sent-pair
pushforward is channelJoint q K. For each distinct competing index, the
competitor/output pushforward is indepProd q (q.bind K). The word prior is
arbitrary and encoder values may collide. Both statements and their focused
event transports allow arbitrary Y and every natural n. The private endpoint
calculation keeps (competitor, sent, output) in that order.
`BlockChannelCode.ofAcceptanceEvent` uses the realized book as its encoder at
the original n and M. Its total decoder returns the least passing index or zero
when none passes. The two alphabets need no finiteness instances. The public
unique-pass theorem is consumed with C27's literal strict event. Duplicate,
empty-pass and singleton examples retain message identities. The real uniform
ensemble decoder-error average equals the book-mass-weighted mean of this actual
code's released `errorProbability W hM`. The original n/M/W and arbitrary word
law are retained. A literal strict-event caller transports any real common
per-message bound; asymmetric one-letter and correlated two-letter consumers
check the weights and original blocklength. When the sent index passes and
every earlier index fails, the first-match decoder returns it even if later
indices pass.
The simpler public unique-pass theorem remains the sufficient condition C30
needs. A possible earlier-competitor refinement is documented as a later decision,
not an extra C29 theorem.
[Focused owner](../LeanInfoTheory/Shannon/RandomCodebook.lean) · [C30 handoff](handoffs/chunk-29.md)

**[Current] Iid block information density.** On the actual iid-input/memoryless-
channel joint support, block density is the coordinate-pair sum, including zero
length. Its normalized closed deviation around single-letter MI vanishes on
successor lengths and varying word spaces. For every fixed real s below MI, the
literal complement of C27's strict event at n*s has probability tending to zero
over all natural n. Ties are misses; the empty miss is one. Uniform equality and
the biased length-two 9/16 tie exclude stronger endpoint or finite-zero claims.
[Focused owner](../LeanInfoTheory/Shannon/IidInformationDensity.lean) · [C28 handoff](handoffs/chunk-28.md)

**[Current] Channel information density.** The signed `infoDensity p W z` is
the logarithm of the real joint mass divided by the real independent-pair
mass. Every supported joint pair has both coordinates in marginal support.
The value at zero joint mass is zero by convention. Its finite J-mean equals
mutual information. The global strict event compares real masses; its log
interpretation needs joint support, while its complementary J-probability
equals the closed density sublevel. For finite alphabets, the independent-law
probability of the event is at most `exp (-t)` for every real threshold.
[Focused owner](../LeanInfoTheory/Shannon/InformationDensity.lean) · [C27 handoff](handoffs/chunk-27.md)

**[Current] C26.05 numerical threshold consumers.** The focused private examples
prove power 3/8 is optimal at size 1/4 for the fair-versus-biased Boolean pair,
where every feasible event has power zero. Disjoint point masses on Fin 3 give
power one at size zero, with an explicit common-null tie weight and a separate
application of the public exact-level existence theorem. These consumers add
no public API and preserve the existing test representation and conventions.

**[Current] C26.04 finite prescribed-level testing.** The focused
Probability.NeymanPearson owner exposes one likelihood-threshold test at every
level in [0,1], with exact null size and power dominating every randomized
competitor under the cap. It permits ties, threshold zero, arbitrary supports
and alternative mass on null atoms. The boundary randomization is common to
all tied atoms. Private focused callers derive an attained minimum of existing
typeIIError and exercise both endpoints. C26.05 supplies the two permanent numerical consumers. Cumulative
qualification follows the [maintained C26 handoff](handoffs/chunk-26.md). See the
[implementation notes](plans/release-3-chunk-26-notes.md#c2604--exact-level-and-finite-neymanpearson).

**C23.06 cumulative reconciliation; no new mathematical endpoint.** The delivered
channel-code sampling/error laws, finite Fano-capacity converses, vanishing-error
rate/real-limsup bounds and eventual/frequent error obstructions remain unchanged.
The [handoff](handoffs/chunk-23.md) records their exact owners, guards and permanent
consumers. Cumulative clean/API qualification and all-criterion review are pending.

**Historical C23.05 qualified integration snapshot; subsequently closed.** Existing public finite bounds are
specialized to all four delivered standard capacities using actual one-letter
codes and errors. BSC identity decoding gives error `ε`; BEC erasure fallback
gives `ε/2`, including endpoints and `ε=1/4`. The same existing lossless alternating
family supplies the complete sampling/error/information/rate/limit chain with
vanishing error and nonconvergent rates. No public theorem family is added.
Finite and same-family consumers, focused/aggregate builds, compiled contract
probes, generation/static checks and all nine documentation examples passed.
Full maintained trust passed; the accepted original three-criterion review is
satisfied without findings and substantively reconciled. Fresh final static/
applicability checks, final capture and supported closure remain required.

**Historical C23.04 qualified snapshot; subsequently closed by its actual record.** An eventual lower rate
strictly above capacity forces the quantitative eventual error bound, explicit
positive floor and nonvanishing error. A fixed positive gap infinitely often
prevents vanishing error without bounded/convergent rates or an eventual-floor
conclusion. The latter implication uses the positive-tolerance theorem under a
hypothetical vanishing-error assumption, rather than real limsup on an unbounded
sequence. Actual positive-capacity and zero-capacity intermittent families
consume these results and prove their different error-floor consequences.
Initial checks and full maintained trust passed. The accepted original
independent report satisfied all three criteria without findings, and parent
substantive reconciliation is complete. Fresh final static/applicability and
supported closure remain required.

**Historical C23.03 qualified source snapshot; subsequently closed.** Vanishing average error for one actual
family with positive natural budgets implies every positive-tolerance eventual
rate cap and a real limsup no greater than information capacity. Eventual rate
boundedness is derived privately from finite Fano, before using the conditionally
complete real limsup API; nonnegative rates provide explicit lower control.
The family is indexed by all naturals, allowing arbitrary finite prefixes and
nonconvergent rates. Singleton and alternating lossless consumers use actual
code data; above-capacity obstructions remain C23.04. Section 0 distinguishes
completed qualification, accepted independent review and substantive
reconciliation from the remaining final static/applicability and closure duties.

**Historical C23.02 qualified source snapshot; subsequently closed.** `Shannon.ChannelCoding` connects the
actual code law to Markov/DPI, then the existing uniform-source Fano and
arbitrary-input memoryless capacity bound. The finite converse in nats is
`(1-Pe)*log M ≤ n*C(W)+log 2`, for all natural lengths and positive budgets,
including singleton messages and complete error. Only normalized rate/error
forms need positive length; the pointwise bound needs a positive lower rate,
not an above-capacity premise. Asymptotic conclusions remain C23.03–C23.04.
Maintained producer/consumer and aggregate builds, focused/umbrella signatures,
static/generated, documentation and full trust checks passed. The accepted
independent review satisfied all four criteria with no findings; substantive
reconciliation is complete. Final documentation applicability and supported
closure remain conditional as recorded in Section 0.

**Historical C23.01 source snapshot; subsequently closed.** `Shannon.ChannelCode` implements
uniform-message deterministic block encoders and total decoders, actual PMF
sampling and marginal identities, and average error through the existing Fano
API. Noninjective encoding need not induce a uniform law on distinct codewords
or independent coordinates. The zero-length identity is `Pe=1-1/M`; `M=1`
has zero error at every length. Finite capacity converses and asymptotic rate
results remain later C23 steps. See Section 0 for current validation limits.

C20.01 supplies deterministic code representation, exact event semantics and
success counting. C20.02 adds public selected-set recovery and its same-witness
error bound, together with the arbitrary-law atom-cap converse. All three
remain in the finite SourceCoding owner, independent of iid/AEP imports.
C20.03 adds the separate scalar CodingRate owner, with exact positive-length
rate/budget equivalence, ceiling budgets and fixed binary-length conversion.
Its private consumer transports actual codes through binary strings and proves
error preservation and finite padding overhead.
C20.04 adds private operational boundary consumers and a separate C19 integration
owner assembling one actual dependent rounded family and arbitrary-code finite
converses. Its complement limit is derived from public C19.
C21.01--C21.04 and their reviews are closed in
`Shannon.SourceCodingAsymptotic`. The package includes the
operational entropy threshold as `IsGLB` of asymptotic upper rates witnessed by
actual vanishing-error families. Each witness family works for every positive
rate tolerance. This asserts neither membership at entropy nor a universal
exact-rate family at that boundary. Section 0 records actual integration,
sparse-compression and finite-prefix consumer qualification. Cumulative
clean/API qualification and full-chunk review remain C21.05.

### Finite PMF comparison

C10.01 delivers `PMF.totalVariation` and its six core laws in
`Probability.TotalVariation`. The half-L1 definition requires only `[Fintype alpha]`
and two PMFs; it adds no support, inhabitedness or measurability hypothesis.
C10.02 source adds finite real event sums, the sharp event bound, the positive-part
formula, an explicit maximizing set, and signed/absolute `IsGreatest` contracts.
C10.03 adds five overlap/residual and disjoint-support theorems. Private consumers
check generic ENNReal normalization premises without constructing a normalized
law, equal/disjoint endpoints and sparse three-point laws with TV and all three
component totals equal to one half. C10.04 adds the interval-width and signed-
radius bounds, explicit indicator/sign attainment, and greatest absolute test
values. Private generic consumers recover both signed textbook forms from the
public API. C10.05 adds common-channel and arbitrary-map contraction and exact
equivalence invariance. A separate consumer uses raw channel composition laws
and verifies the Boolean noise channel reduces TV from one to one half. C10.06
connects all of these interfaces through private integrated consumers, including
the exact generic maximizing-event Boolean reduction, a shared parameter family,
subsingleton and empty alphabets, and joint projections. It adds no public API.

### PMF couplings

C11.01 source provides `PMF.IsCoupling joint p q`, defined by the two exact
coordinate pushforwards. Independent existence reuses constant `channelJoint`;
diagonal coupling and coordinate swap reuse `PMF.map`. The types and universes
may differ, and no finiteness, nonemptiness or measurability premise is added.
`Examples.Coupling` uses only the focused owner and checks both marginals,
heterogeneous existence, diagonal laws, swap orientation, swapping twice and
empty alphabets. C11.02 adds `PMF.IsCoupling.totalVariation_le`: every common-
alphabet finite coupling bounds TV by its Real disagreement probability. The
proof uses the attaining event and finite indicator sums. Consumers check both
coordinate orders, diagonal/subsingleton equality, disjoint and pure endpoints,
and asymmetric and strict fair-Boolean cases.

C11.03 source defines the actual `PMF.maximalCoupling` law and proves its two
marginals through `PMF.isCoupling_maximalCoupling`. The positive-TV branch uses
`PMF.ofFintype` on the common diagonal mass plus the product of the two residual
masses divided by TV. Private row/column proofs establish normalization and
marginals without a strict upper bound on TV. Private endpoint identities give
the diagonal law at TV=0 and the independent law at TV=1; private ternary checks
verify the common and residual atoms. C11.04 source adds the exact ENNReal
disagreement formula `PMF.maximalCoupling_toOuterMeasure_ne` and its Real
corollary `PMF.maximalCoupling_toOuterMeasure_ne_toReal`. Private proofs identify
the common diagonal mass, take a guarded event complement and handle the
diagonal and disjoint-independent endpoints explicitly. The example owner uses
only the public constructor, marginal theorem and event formulas to combine
exact disagreement with the universal coupling inequality, establishing attained
optimality. Equal, disjoint, pure, sparse ternary, asymmetric and degenerate cases
are covered; C11.01--C11.04 are complete by their private records.

The completed C11.05 consumer `Examples.CouplingFano` applies existing Fano to
this actual witness and its coordinate swap, using their four ordered marginal
equalities and exact identity-decoder error TV. It includes equal/subsingleton
endpoints and connects constant `channelJoint` to `Shannon.indepProd`, measurable
rectangles and product measures. Its helpers remain private. C11.01--C11.05
and their reviews are complete for their captured source; the
[C11 handoff](handoffs/chunk-11.md) preserves the contracts and evidence limits.
C11.06 owns cumulative qualification; its handoff records the initial successful
gates, while source-bound private records establish final validation, fresh
review, reconciliation and closure.

C12.01 adds coordinate-map transport and supplied-channel lifting through
`PMF.IsCoupling.map` and `PMF.IsCoupling.bind`, without finite or measurable
assumptions. Lifting uses the joint support, which may be smaller than the
product of marginal supports. Its private minimal-import consumer checks this
distinction with a swapped pure row whose two marginals are wrong at an unused
pair, while the lifted joint remains the same fair diagonal law.

C12.02 adds type-generic whole-extension equality exactly when channels agree
on the second marginal's support. The separate semantic Gluing owner extends
two pair laws with a common middle marginal into a Markov triple with both
exact pair laws, requiring only `[Finite gamma]`. Its private consumer obtains
the endpoint coupling from that same witness and tests distinct positive rows
and whole-triple invariance under changing a null fallback.

C12.03's private consumers lift actual maximal input and row couplings, identify
the lifted disagreement with a weighted sum of row TV distances, and prove the
stochastic contraction chain with guarded ENNReal-to-Real conversions. The
fair/pure/fair gluing regression proves both adjacent couplings maximal, then
computes independent endpoints of that same Markov triple. Its disagreement is
one half, strictly above both endpoint TV and diagonal-coupling disagreement.

### Finite Shannon layer

**[Current]** Implemented over finite PMFs and finite-valued pushforwards:

- entropy, random-variable entropy, and joint entropy;
- entropy nonnegativity and exact zero-entropy characterizations;
- invariance under equivalences, injective relabelings, swaps, and product
  reassociation;
- pair and triple marginals with pointwise mass and support infrastructure;
- algebraic conditional entropy, mutual information, and conditional mutual
  information;
- pair/triple chain rules, symmetry, self-information identities, standard
  entropy-difference forms, and the auxiliary-variable entropy/MI decomposition;
- dependent finite-family laws with finite `Finset` atoms, PMF/source entropy,
  conditional entropy, MI, CMI, pair/triple compatibility, and binary plus
  duplicate-tolerant ordered entropy, MI, and conditional-MI chain rules;
- deterministic entropy and mutual-information processing with support-aware
  equality/recovery cases;
- pair and triple inequality bands;
- finite-family monotonicity, submodularity, MI bounds, conditioning
  reduction, binary subadditivity, n-way singleton subadditivity, and equality
  exactly under finite-atom mutual independence;
- alphabet- and support-cardinality entropy bounds with exact uniformity
  equality cases;
- opt-in logarithm-base conversion.

Representative owners are `Shannon.Entropy`, `Shannon.InfoMeasures`,
`Shannon.FiniteFamily`, `Shannon.EntropyBounds`, `Shannon.Units`,
`Shannon.SemanticBridge.Theorems`, and
`Shannon.SemanticBridge.FiniteFamily`.

### Semantic PMF, conditional-law, and KL layer

**[Current]** The semantic bridge supplies:

- expected self-information;
- independent-product PMFs and product-measure semantics;
- finite conditional PMFs and expected fiber entropy;
- MI as a finite log-ratio sum and as KL to the product of marginals;
- CMI as averaged fiber MI and averaged fiber KL;
- PMF support characterizations of absolute continuity, finite/infinite KL,
  KL zero, and uniform-reference KL;
- common-base channel conditional KL, its finite weighted-fiber semantics,
  joint KL chain rule, and support-guarded Real forms;
- ordinary and conditional independence, including bridges to mathlib
  `ProbabilityTheory.IndepFun`, and deterministic right postprocessing for
  arbitrary PMF source/observed types (left processing follows by symmetry);
- dependent finite-family mutual independence, restriction and pair
  compatibility, and n-way entropy equality;
- zero MI/CMI and entropy equality cases.

The primary modules are `SemanticBridge.Product`, `FiniteSums`, `Conditional`,
`KL`, `Theorems`, `Independence`, `ConditionalKL`, and
`FiniteFamilyIndependence`.

For the finite discrete laws formalized here, pointwise factorization of every
selected joint atom is the probability-mass-function form of the textbook
finite-intersection or event-factorization definition of mutual independence.
The project does not add measurable-space assumptions or a public `iIndepFun`
conversion merely to restate that finite equivalence.

### Channels, Markov chains, and data processing

**[Current]** The channel layer includes:

- `PMF.deterministicChannel`, `PMF.channelComp`, `PMF.channelJoint`, and
  `PMF.channelExtension`;
- atom, projection, composition, deterministic, and support laws;
- finite dependent `PMF.productChannel`, repeated `memorylessChannel`, exact
  arbitrary-input joint projections and independent-input joint factorization;
  conditional independence does not require independence of inputs or unconditional outputs;
- total conditional channels and posterior reconstruction;
- PMF and random-variable Markov predicates;
- cross-product, positive-fiber, zero-CMI, reversal, canonical-factorization,
  and existential-factorization characterizations;
- the exact Markov information-loss identity;
- MI data processing, deterministic and stochastic one-sided/two-sided forms,
  channel cascades, and equality through the reverse Markov chain;
- a PMF-channel to mathlib-kernel bridge;
- exact posterior KL decomposition;
- unconditional `ENNReal` and support-guarded real KL data processing;
- invariant-reference contraction and one-step entropy growth under
  uniform-preserving or finite doubly stochastic channels.

The owners are `Probability.FiniteChannel`, `Probability.ProductChannel`,
`SemanticBridge.Markov`, and `SemanticBridge.DataProcessing`.

### Sufficient statistics and KL equality

**[Current]** The finite sufficiency layer includes:

- fixed-prior sufficiency and its reverse-Markov, zero-CMI, MI-preservation,
  conditional-entropy-preservation, and exact-recovery characterizations;
- family-level sufficient channels with one common recovery witness;
- deterministic sufficient statistics as a specialization;
- supported common-posterior characterization;
- every-prior consequences and full-support/all-priors converses;
- a finite Fisher-Neyman factorization iff;
- posterior equality criteria for equality in KL data processing;
- common-recovery KL preservation and guarded converses;
- pairwise KL preservation for sufficient families and a guarded Boolean
  two-law converse.

The core owner is `SemanticBridge.Sufficiency`, whose only direct project
import is `SemanticBridge.Markov`. Posterior/kernel equality and recovery/KL
integration remain downstream in `SemanticBridge.DataProcessing` and
`SemanticBridge.Sufficiency.KL`. Generic `SemanticBridge.KL` is nevertheless
already in the core's transitive dependency closure through `Markov`,
`Independence`, and `Theorems`.

### Finite Fano and estimation error

**[Current]** The opt-in finite Fano layer includes:

- `entropy_bool`, identifying project entropy on `PMF Bool` with mathlib
  `Real.binEntropy`;
- type-generic deterministic decoding-error indicator and probability
  definitions on joint PMFs and random variables;
- a finite-sum error formula, probability range bounds, and entropy identities
  for the Boolean error indicator;
- exact expanded and `Real.qaryEntropy` Fano inequalities on PMF and
  random-variable surfaces;
- the conventional weak finite-alphabet inequality;
- generic decoding-error lower bounds; and
- mutual-information and normalized-error lower bounds under a uniform source
  law.

The exact and weak entropy forms include singleton source alphabets. The
cardinality hypothesis `2 <= Fintype.card alpha` appears only in the
corollaries that divide by `log |alpha|`. The owners are
`Shannon.BinaryEntropy` and `Shannon.Fano`; both remain outside the lightweight
root and semantic-bridge aggregate.

C11.05's separate private `Examples.CouplingFano` consumer specializes
`condEntropy_fano` to the actual maximal coupling and its coordinate swap.
Identity decoding has error exactly TV in both orientations; equal and
subsingleton inputs have zero error. This consumes the existing nats-valued
bounds without changing Fano's assumptions or adding an entropy-continuity
result. C11.05 is complete by its private record. The C11.06 initial gates cover
the complete chunk; final applicability and the required fresh all-criterion
review are established by its source-bound private records.

C14.01 adds `abs_entropy_sub_le_binEntropy_add_totalVariation_mul_log` in
`Shannon.Continuity`. For any two laws on a finite alphabet it bounds the
absolute entropy difference by `h(TV) + TV * log(card - 1)` in nats, with Nat
subtraction before casting. It needs no full support, cardinal lower bound or
extra nonemptiness assumption. Its four coupling/Fano helpers remain private;
the focused owner directly imports only Coupling and Fano. Permanent private
consumers establish zero/maximal TV, empty/singleton behavior, the pure/fair
Boolean gap and the pure/uniform `Fin 3` threshold equality. A bound at an
upper TV estimate uses C14.02's `entropyContinuityBound`: zero for cardinality
at most one, the raw expression up to and including `1 - 1/m`, then `log m`.
`entropyContinuityBound_mono` holds on all nonnegative real budgets, and
`abs_entropy_sub_le_entropyContinuityBound` needs only `TV(p,q) <= epsilon`,
deriving budget nonnegativity and local nonemptiness internally. No upper bound
on epsilon or full-support premise is imposed. The q-ary bridge and scalar
endpoint/range proofs remain private. Consumers explicitly cross the ternary
threshold and apply TV contraction through a noninjective map using output
cardinality. C14.03 adds `abs_condEntropy_sub_le_entropyContinuityBound` and
`abs_mutualInfo_sub_le_entropyContinuityBound`. For joint laws on A x B, they
bound conditional-entropy change by `B_(m*n) + B_n` and MI change by
`B_m + B_n + B_(m*n)` at the same TV upper budget. Coordinate universes are
independent; each term uses its own ambient alphabet and threshold. The proofs
use existing entropy identities and projection contractions without new helpers
or imports. Sparse D/I/P consumers establish changing marginal values, mixed
branches, singleton reductions and arbitrary-source RV applications; no
pointwise continuity of conditional PMFs at null fibers is claimed.

### Downstream certificate consumers

**[Current]** LeanInfoTheory owns the reusable mathematics needed by downstream
consumers, including finite-family monotonicity, submodularity,
subadditivity, KL, independence, Markov, data processing, and sufficiency. It
does not own an entropy-expression language, primitive-tag vocabulary,
raw/checked certificate structures, validators, adapters, or certificate-only
demonstrations.

### Examples and public documentation

**[Current]** Separately importable examples exercise:

- support-sensitive entropy, functional dependence, and side information;
- the `KL = top` versus `toReal KL = 0` trap;
- a noisy common-cause Markov model;
- genuinely stochastic contraction and strict entropy growth;
- noninjective sufficient statistics, non-sufficiency, and the failure of
  marginal-only recovery;
- a perfect decoder, a singleton source alphabet, and a fair Boolean source
  with a concrete nonzero decoding-error probability exercising the finite
  Fano API;
- the C11.05 maximal-coupling Fano consumer in both coordinate orders, with
  exact TV error, equal/subsingleton endpoints and independent-product measure
  interoperability;
- homogeneous Boolean and heterogeneous Boolean/ternary finite families,
  ordered chains, overlapping entropy atoms, empty-family entropy, product and
  pairwise-but-not-mutually-independent laws;
- common-base conditional KL across null, active, finite, and infinite fibers,
  together with guarded Real and joint-chain formulas.

The website has a hand-written module guide, theorem highlights, generated
module dependency map, and source-derived declaration index. Its Steps 4--5
certificate-free/import-architecture reconciliation is local. Step 11 produced
separate signature-bearing doc-gen output, and Step 12 now stages that output at
`/docs/v0.1.0/` inside a Pages-shaped local preview. Preview staging suppresses
machine-local source links, connects generated and hand-written navigation,
records provenance, and remains explicitly unpublishable. The site still has
no theorem-level leanblueprint output.

## 6. Cover-Thomas Chapter 2 Coverage Matrix

Status terms refer to the project's finite-discrete scope. "Complete" does not
claim a general measure-theoretic formalization of the whole subject.

| Topic | Status and provenance | Representative declarations | Owner and layer | Limitations, downstream use, and remaining work |
| --- | --- | --- | --- | --- |
| **2.1 Entropy** | **Substantially complete.** Core predates the eight-chunk programme; zero/equality and units were strengthened in Chunk 1; the maintained Boolean bridge is Chunk 5; release Step 6 names scalar arbitrary-base and bits conversion. | `entropy`, `entropyOf`, `entropy_nonneg`, `entropy_eq_zero_iff`, `entropyOf_eq_zero_iff`, `entropy_eq_integral_selfInfo`, `natsToBase`, `natsToBits`, `entropy_div_log`, `entropy_bool` | `Shannon.Entropy` is lightweight; semantic expectation, units, and `Shannon.BinaryEntropy` are opt-in. | Nats are canonical. The Boolean bridge reuses mathlib `Real.binEntropy`; no parallel base-indexed information-measure hierarchy is maintained. |
| **2.2 Joint and conditional entropy** | **Substantially complete for pairs, triples, and finite subfamilies.** Core and expected-fiber semantics predate the programme; functional dependence is Chunk 1; pair equality cases use Chunk 2 independence; finite-family atoms are Chunk 6; n-way equality is Chunk 8. Chain-rule work is catalogued under 2.5. | `jointEntropyOf`, `condEntropy`, `familyEntropy`, `familyEntropyOf`, `familyCondEntropy`, `condEntropy_eq_sum_sndMarginal_mul_condEntropyFstGivenSnd`, `familyEntropy_eq_sum_singletons_iff_isMutuallyIndependentFamily` | Pair/triple algebra in lightweight `InfoMeasures`; dependent finite-atom algebra in opt-in `Shannon.FiniteFamily`; conditional PMFs and equality consequences in semantic modules. | `Var` may be infinite, alphabets may depend on the variable, and entropy is applied only after finite restriction. Null fibers use explicit zero or totality conventions. C18.05 adds `condEntropyOf_pi_le_sum` for arbitrary source carriers and an independently-universed finite observation. Mutual independence is selected-atom pointwise factorization, not a global process predicate. |
| **2.3 Relative entropy and mutual information** | **Substantially complete at finite PMF level.** MI/KL bridges predate the programme; support/finiteness, equality, and uniform-reference results are Chunk 2; channel KL is Chunks 3-4; finite joint convexity is Chunk 7; common-base channel conditional KL is Chunk 8. | `mutualInfo`, `mutualInfo_eq_toReal_klDiv_joint_prod_marginals`, `toMeasure_absolutelyContinuous_iff_support_subset`, `klDiv_pmf_ne_top_iff_support_subset`, `klDiv_pmf_eq_zero_iff`, `klDiv_bind_le_sum`, `conditionalKlDiv`, `conditionalKlDiv_eq_sum` | `InfoMeasures` plus heavy `SemanticBridge.KL`, `DataProcessing`, `SemanticBridge.Convexity`, and `SemanticBridge.ConditionalKL`; KL itself is mathlib's `InformationTheory.klDiv`. | Real KL requires support/finiteness guards. The local conditional object compares two PMF channels over one common base; no arbitrary-joint or two-base conditional-KL definition is introduced. |
| **2.4 Entropy/MI relationships** | **Complete for the finite pair and finite-atom algebraic surfaces.** Symmetry predates the programme; the pair identity family is Chunk 1; overlapping-atom family identities are Chunk 6. | `mutualInfoOf_eq_entropyOf_sub_condEntropyOf`, `mutualInfoOf_swap`, `mutualInfoOf_self`, `familyMutualInfo_eq_entropy_sub_condEntropy`, `familyCondMutualInfo_eq_condEntropy_sub_condEntropy` | Lightweight `Shannon.InfoMeasures` plus opt-in lightweight `Shannon.FiniteFamily`. | Rewrites remain explicit. Reverse-oriented aliases and exhaustive PMF/source mirrors are intentionally not generated without proof pressure. |
| **2.5 Chain rules** | **Substantially complete for the finite algebraic scope.** Pair/triple rules predate or belong to Chunk 1; Chunk 6 adds binary-union and duplicate-tolerant ordered finite-family entropy/MI rules; Chunk 8 adds the corresponding law/source conditional-MI rules and finite common-base relative-entropy chain rules. | `entropy_chain_rule_left`, `familyEntropy_eq_entropyChain`, `familyMutualInfo_eq_mutualInfoChain`, `familyCondMutualInfo_union_chain_rule`, `familyCondMutualInfo_chain_rule`, `conditionalKlDiv_eq_sum`, `klDiv_channelJoint_eq_add_conditionalKlDiv` | Lightweight pair/triple and finite-family algebra plus opt-in `SemanticBridge.ConditionalKL`. | Ordered family rules permit repeated names, overlaps, and initial conditioning; no automatic permutation, reverse-orientation, or exhaustive source-wrapper families are generated. Conditional KL uses one common numerator base and canonical `ENNReal` values. |
| **2.6 Jensen and consequences** | **Substantially complete for currently used finite consequences.** Initial alphabet bounds predate the programme; sharp support/equality and pair independence endpoints are Chunks 1-2; finite-family monotonicity, submodularity, conditioning reduction, MI bounds, and n-way subadditivity are Chunk 6; the n-way equality case and finite-family mutual-independence API are Chunk 8. | `entropy_le_log_card`, `entropy_eq_log_card_iff_eq_uniformOfFintype`, `familyEntropy_mono`, `familyEntropy_submodular`, `familyEntropy_le_sum_singletons`, `IsMutuallyIndependentFamily`, `familyEntropy_eq_sum_singletons_iff_isMutuallyIndependentFamily` | Jensen-heavy `EntropyBounds` is opt-in; family inequalities live in `SemanticBridge.FiniteFamily`; equality and factorization live downstream in `SemanticBridge.FiniteFamilyIndependence`. | The project reuses mathlib Jensen/strict concavity rather than formalizing a local general Jensen theorem. C18.05 adds conditional tuple subadditivity and `sum_mutualInfoOf_le_mutualInfoOf_pi` for one common finite observation. The predicate is finite-atom pointwise factorization; no global indexed-family or public measurable-independence bridge is added. |
| **2.7 Log-sum and convexity applications** | **Implemented, independently validated, and checkpointed for finite PMFs in Chunk 7.** The scalar, mixture, entropy, KL, and MI theorem layers are complete through `C7.22` in checkpoint `5e616d8`. | `logSum_inequality`, `logSum_eq_iff_exists_constant_ratio`, `real_logSum_inequality_of_support`, `sum_mul_entropy_le_entropy_bind`, `binaryMixture_entropy_eq_iff`, `klDiv_bind_le_sum`, `klDiv_binaryMixture_eq_iff`, `sum_mul_mutualInfo_channelJoint_le`, `mutualInfo_channelMixture_le_sum` | Scalar `Shannon.LogSum`; PMF construction in `Probability.FiniteMixture`; Jensen entropy layer in `Shannon.EntropyConcavity`; KL/MI results in heavy `SemanticBridge.Convexity`. All remain opt-in. | Canonical KL statements are `ENNReal`-valued; Real forms have active support guards. General-selector equality classifications, MI/channel equality cases and finite-family wrappers remain deferred. C15.01 supplies the PMF topology/simplex/compactness foundation; C15.04 adds qualitative finite information continuity and a private actual-attainment consumer. |
| **2.8 Data processing** | **Substantially complete for finite PMFs and finite-valued random variables.** Deterministic processing is Chunk 1; Markov and stochastic MI/KL DPI are Chunk 3; KL equality/recovery is Chunk 4. | `IsMarkovChainOf`, `mutualInfoOf_markov_chain_rule`, `mutualInfoOf_dataProcessing`, `mutualInfoOf_dataProcessing_eq_iff`, `klDiv_channel_le`, `toReal_klDiv_channel_le` | `SemanticBridge.Markov` and `DataProcessing` are opt-in; the raw channel core is lighter but still outside root. | No general measurable stochastic-variable coupling API. Strict-loss variants and some symmetric forms remain proof-pressure deferred. |
| **2.9 Second law / stochastic entropy growth** | **Partial.** One-step finite consequences are Chunk 3. | `klDiv_channel_invariant_le`, `toReal_klDiv_channel_invariant_le`, `entropy_le_entropy_bind_of_uniform_invariant`, `entropy_le_entropy_bind_of_doublyStochastic` | Heavy `SemanticBridge.DataProcessing`; examples in `Examples.StochasticChannels`. | No iterated channel powers, stationary-process object, entropy rate, matrix bridge, or Birkhoff/majorization theory. A matrix-facing bridge is deferred by Note 38. |
| **2.10 Sufficient statistics** | **Substantially complete for finite fixed-prior and finite family recovery.** Chunk 4. | `IsSufficientStatisticOf`, `IsSufficientChannel`, `IsSufficientStatistic`, `isSufficientStatisticOf_iff_exists_recovery`, `isSufficientChannel_iff_exists_common_posterior`, `isSufficientStatistic_iff_exists_fisherNeymanFactorization`, `klDiv_channel_eq_iff_exists_common_recovery` | Lightweight `Sufficiency`; posterior/KL statements in downstream heavy modules. | Canonical/minimal statistics, iid count-statistic infrastructure, and general measurable sufficiency are deferred. Larger-family pairwise KL equality does not yield a global witness. |
| **2.11 Fano's inequality** | **Substantially complete for finite deterministic decoding.** Chunk 5 through `C5.20`. | `decodingErrorIndicator`, `decodingErrorProbability`, `entropy_decodingErrorIndicator`, `condEntropy_fano`, `condEntropy_fano_qary`, `condEntropyOf_fano`, `condEntropy_fano_weak`, `decodingErrorProbability_fano_lower_bound`, `mutualInfo_fano_lower_bound_of_uniform_source` and their `...Of` companions | Opt-in `Shannon.BinaryEntropy` and `Shannon.Fano`; permanent consumers in `Examples.Fano`. | Exact and weak entropy forms include singleton alphabets; normalized error bounds require `2 <= |alpha|`. Equality/sharpness, randomized estimators and list decoding remain later work; delivered source/channel coding reuses this finite Fano API. |

## 7. Current Lean Module and API Architecture

**[Current] Type-class probabilities.** Five theorems belong to `Shannon.TypeClassProbability`, which imports `Shannon.TypeClassBounds` and `Shannon.SemanticBridge.KL`. The full Shannon umbrella exports the focused owner. Two private example modules exercise the numerical results and general public interfaces. [Focused declarations](../LeanInfoTheory/Shannon/TypeClassProbability.lean)

**[Current] Own-law masses and both entropy bounds.** `Shannon.TypeClassBounds`
retains its imports of TypeClassCardinality, EmpiricalPMF, Probability.Iid and
Shannon.Entropy. Its four public theorems are the two own-law identities and
the two cardinality inequalities. Private factorial/weight/mode/normalization
machinery and the fixed-target iid-event bridge prove the lower bound, including
an explicit zero ENNReal event for target-zero symbols. No public helper,
alias or simp attribute is added. Shannon exports the owner; the root remains
unchanged. Examples.TypeClass imports the focused Bounds owner and remains
excluded from both supported umbrellas.
[Bounds owner](../LeanInfoTheory/Shannon/TypeClassBounds.lean)

**[Current] Exact type-class counting.** `Shannon.TypeClassCardinality` imports
WordType and the pinned multinomial, permutation-stabilizer and orbit–stabilizer
owners. Its one theorem counts the original class at all lengths; its three
helpers are private. It is exported by Shannon, while Examples.TypeClass remains
outside both supported umbrellas. No project probability or entropy module is
in this focused owner's dependency closure.
[Cardinality owner](../LeanInfoTheory/Shannon/TypeClassCardinality.lean)

**[Current] Word types.** `Shannon.WordType` uses the pinned finite-fiber
cardinality and `Finset.piAntidiag` APIs. The owner realizes every admissible
index and exposes its finite fiber through `typeClass`. It is independently importable and
exported by `LeanInfoTheory.Shannon`. Its two direct imports are from mathlib.
[WordType](../LeanInfoTheory/Shannon/WordType.lean)

**[Current] Empirical laws.** `Shannon.EmpiricalPMF` imports `Shannon.WordType`
and `Probability.Finite`. Its normalization, atom and support interface,
exact-denominator equivalence and empirical class-membership theorem are
exported by the full Shannon umbrella.
[EmpiricalPMF](../LeanInfoTheory/Shannon/EmpiricalPMF.lean)

**[Current] Prefix-length owners.** `Shannon.PrefixCodeLength` imports
`Shannon.PrefixCode` and `Shannon.Units`. Its six declarations cover the
supported mean, converse, constructive witness, optimum, leastness and scalar
bounds. `Shannon.PrefixCodeLengthIid` imports that owner and
`Shannon.SemanticBridge.FiniteProduct` for the per-symbol theorem. Both
are exported by the full Shannon umbrella. The example module needs only
the focused iid import. [Exact contracts and imports](handoffs/chunk-36.md#contracts-and-focused-imports)

**[Current] Prefix-code owner.** The full Shannon umbrella exports `Shannon.PrefixCode`. The owner imports `Mathlib.InformationTheory.Coding.KraftMcMillan` for necessity and `Mathlib.Data.Finset.Max` for maximum-length induction in realization. The finite-image decoding proof and leaf-counting helpers are private. [Focused consumer](../LeanInfoTheory/Examples/PrefixCode.lean)

**[Current] C34 converse owner.** `Shannon.SourceChannelConverse` imports the C33 error owner and product-channel capacity. It exports the finite Fano bound for unrestricted word maps and the consequence for every family with vanishing error. [Exact signatures and consumers](handoffs/chunk-34.md)

**[Current] C33 finite owner.** `Shannon.SourceChannelCode` owns
`sourceChannelErrorProbability` with direct imports `Shannon.SourceCoding`
and `Shannon.ChannelCodeExpurgation`. Its arbitrary input alphabet needs
neither enumeration nor a chosen element. The development consumer checks
the source/output joint for Fano and its projection to the input/output
joint for block capacity. The same owner proves `sourceChannelErrorProbability_comp_le`
for the composition of two codes at a common budget. The separate owner `Shannon.SourceChannelSeparation` combines this finite interface with the source and channel families to prove the direct theorem. [Owners and C34 interfaces](handoffs/chunk-33.md)

**[History] C29 focused owner and complete surface.** `Shannon.RandomCodebook`
directly imports `Probability.TotalVariation` and `Shannon.ChannelCode`.
It owns the six approved experiment/decoder/error declarations. Both raw
projections allow arbitrary Y; the constructor needs neither alphabet finite;
the averaging identity enumerates books and outputs with Fintype X/Y. The
full Shannon umbrella exposes all six. The focused development example alone
adds `Shannon.InformationDensity` for C27's literal event. No C26 or C28 import
enters the mathematical owner. Current coverage is 848 public declarations in
62 supported modules. Its focused view is 419 records in an 18-module closure;
the extra TotalVariation import contributes 25 pre-existing names. The root
retains two direct imports, five-module closure and 92 exports, with all 94
reviewed simp names unchanged. Public helpers and aliases are not added at
closeout. [C29 handoff](handoffs/chunk-29.md)

**[History] C27 focused-owner checkpoint.** `Shannon.InformationDensity` directly
imports `Probability.FiniteChannel`, `Probability.TotalVariation`,
`Shannon.SemanticBridge.FiniteSums` and `Shannon.SemanticBridge.Product`.
The full Shannon umbrella exports the density, support inclusion, finite
joint mean, strict event, supported threshold iff, joint miss equality and
finite independent-law tail. The source inventory has 839 declarations in
60 supported modules. The
lightweight root retains its two direct imports, five-module closure and
92 exports. Private focused callers belong to the development Examples aggregate.

**[History] C26 testing API at closure.** Probability.NeymanPearson has the sole direct
import Probability.BinaryTesting and four public PMF.BinaryTest declarations:
likelihoodThresholdTest, its application equation, supplied-threshold power
comparison and prescribed-level existence. The full Shannon umbrella exposes
them. Private Examples.NeymanPearson imports the focused owner only. The current
inventory is 832 declarations in 59 supported owners. No root import/export or
simp attribute is added: the root keeps two direct imports, a five-module
closure and 92 exports. Both released baselines and preceding C25 contracts
remain the retention targets; step evidence and cumulative qualification have
the separate scopes recorded in the current quick start.

**Historical C23.05 qualified API snapshot; subsequently closed.** The three production owners retain
23/7/6 public declarations, their existing direct imports and no declaration
attributes. Root exports remain 92 and reviewed simp names 94; the source inventory
is 811 declarations in 57 supported owners. Helpers remain private. Standard
capacities are dependencies only of the private consumers, which specialize the
finite bound and compose the old alternating family rather than introduce a
generic sequence abstraction. Existing policy approval strings remain prefixes;
the new notes record consumer scope without predicting validation. The manual
website selection is labeled v0.1.0 and links the current source-derived index;
the frozen release route and tagged source links are preserved. Focused/full
compiled probes passed all 36 C23 contracts, owners, allowed axioms and intended
focused exclusions. The corrected probe verifies legacy rate/unit names only
where imported, without changing the lighter ChannelCode dependency contract.

**Historical C23.04 qualified architecture snapshot; subsequently closed.** Four public
above-capacity error theorems extend the existing
`Shannon.ChannelCodingAsymptotic` owner and `BlockChannelCode` namespace, alongside
the two closed C23.03 rate-cap endpoints. Its three direct imports remain
`Shannon.ChannelCoding`, `Mathlib.Analysis.SpecificLimits.Basic` and
`Mathlib.Order.LiminfLimsup`. No new production module, helper export, attribute
or root import is added. The private `Examples.ChannelCodingAsymptotic` now
imports `StandardChannelCapacity` in addition to its focused owner for actual
capacity specializations; production does not acquire that dependency. The
source/static inventory is 811 declarations in 57 supported owners, with 92 root
exports and 94 reviewed simp names. Full compiled trust qualified all 57 direct
imports and the exact current environment, including 689 exclusions from the
lightweight root. Fresh final document/source applicability and supported
closure remain required.

**Historical C23.03 qualified architecture snapshot; subsequently closed.** The focused
`Shannon.ChannelCodingAsymptotic` imports only project owner `Shannon.ChannelCoding`
and focused mathlib owners `Analysis.SpecificLimits.Basic` and `Order.LiminfLimsup`.
Its two public endpoints, `eventually_codeRate_le_channelCapacity_add` and
`limsup_codeRate_le_channelCapacity`, live in
`LeanInfoTheory.Shannon.BlockChannelCode`; the derived bound stays private.
`Examples.ChannelCodingAsymptotic` imports only the focused owner. Both umbrellas
add their respective owners, leaving the lightweight root, semantic aggregate
and simp policy intact. The generated/static inventory is 807 declarations in
57 supported owners, with 92 root exports and 94 reviewed simp names. Full
compiled trust qualified these boundaries, including all 57 direct-import probes
and 685 opt-in exclusions from the lightweight root. Final static/applicability
and supported closure remain pending.

**Historical C23.02 qualified architecture snapshot; subsequently closed.** The new focused
`Shannon.ChannelCoding` directly imports `Shannon.ChannelCode`,
`Shannon.ProductChannelCapacity` and `Shannon.CodingRate`; the capacity closure
already supplies Markov. Its seven contracts live in
`LeanInfoTheory.Shannon.BlockChannelCode`; the private `Examples.ChannelCoding`
imports only this focused owner. The full Shannon and Examples aggregates add
the corresponding owners, with no root/semantic import or simp-policy change.
The source inventory is 805 documented declarations in 56 supported owners,
with 92 root exports and 94 reviewed simp names. Counts describe actual source;
compiled trust checked these boundaries, including all 56 direct-import probes
and 683 exclusions of opt-in declarations from the lightweight root. Final
documentation applicability and private closure remain conditional.

**Historical C23.01 architecture snapshot; subsequently closed.** The new focused
`Shannon.ChannelCode` directly imports only `Shannon.Fano` and
`Probability.ProductChannel`. Its operations live in
`LeanInfoTheory.Shannon.BlockChannelCode`; the private
`Examples.ChannelCode` imports only this focused owner. The full Shannon and
Examples aggregates add their respective imports. The lightweight root and
semantic aggregate retain their existing imports; no new simp rule is proposed.
The regenerated source inventory lists 798 documented declarations in 55
supported owners, including 23 ChannelCode additions; root exports remain 92
and reviewed simp names 94. These are source counts, not an API quota or compiled
review result. Older architecture snapshots below retain their historical identity.

### Root and lightweight finite layer

| Module | Responsibility | Root-visible? |
| --- | --- | --- |
| `LeanInfoTheory.Basic` | Non-stable project metadata and roadmap vocabulary | No |
| `LeanInfoTheory.Probability.Finite` | Reusable PMF real-mass, finite-bind, map, support, and pure-law helpers | Yes |
| `LeanInfoTheory.Probability.TotalVariation` | Half-L1 finite-PMF total variation, core laws, attained events, overlap/residual identities, disjoint support, sharp bounded tests and map/channel contraction, in `PMF` | No |
| `LeanInfoTheory.Probability.BinaryTesting` | Randomized-test size, power and miss, deterministic events and the attained TV error-sum problem | No |
| `LeanInfoTheory.Probability.NeymanPearson` | Likelihood-threshold construction, supplied-parameter comparison and exact-level finite Neyman–Pearson attainment | No |
| `LeanInfoTheory.Probability.Coupling` | Generic coupling interface, support-aware map/channel transport, finite coupling inequality and actual maximal constructor, in `PMF` | No |
| `LeanInfoTheory.Shannon.Entropy` | Entropy, entropy of pushforwards, joint entropy, zero and relabeling facts | Yes, through `InformationMeasures` |
| `LeanInfoTheory.Shannon.InfoMeasures` | Marginals, conditional entropy, MI, CMI, random-variable forms, core rewrites and auxiliary-variable decomposition | Yes, through `InformationMeasures` |
| `LeanInfoTheory.InformationMeasures` | Explicit convenience re-export from `Shannon` into `LeanInfoTheory` | Yes |
| `LeanInfoTheory` | Lightweight public aggregate only | Root |
| `LeanInfoTheory.Shannon` | Import-only complete supported mathematical umbrella | No; subsumes the root |

The earlier recorded source-generated snapshot listed 92 local modules, including
50 supported owners and 42 non-stable modules. The lightweight root retains its
five-module closure and directly imports exactly `Probability.Finite` and
`InformationMeasures`. Source generation does not establish compilation or review.

`Probability.TotalVariation` imports only `Probability.Finite` and
`Mathlib.Tactic.Linarith`. The full Shannon umbrella retains this import and
its other released imports and adds the focused coupling owner. `Examples.TotalVariation` imports only the focused owner
and privately checks the core laws, events, Finset coercions and Boolean
pushforwards, followed by generic overlap/residual normalization premises,
equal/disjoint endpoints and sparse three-point overlap. Bounded-test consumers
also check generic signed greatest values, sharp Boolean witnesses and degenerate
interval/radius cases. The separate private `Examples.TotalVariationChannels`
imports the TV and raw `Probability.FiniteChannel` owners to exercise deterministic
and stochastic processing, exact Boolean contraction, channel composition and
joint-law projection. The focused TV consumer additionally connects its shared
Boolean family and exact generic event reduction, with degenerate-alphabet cases.
All 25 public TV declarations are exercised without promoting example helpers.
The non-stable Examples aggregate imports both consumers. Neither adds an import
to the TV owner or either mathematical umbrella. The lightweight root retains
its five-module closure; the frozen release retains 601 declarations in 31 modules.

`Probability.Coupling` directly imports only `Probability.FiniteChannel` and
`Probability.TotalVariation`. Its twelve declarations add no aliases, instances
or simp attributes. The constructor machinery, agreement/complement proofs,
endpoint identities and sparse atom checks remain private. `Examples.Coupling`
imports only that owner and consumes its public constructor, marginals and
exact-event formulas without unfolding it. The separate private
`Examples.CouplingFano` imports `Probability.Coupling`, `Shannon.Fano` and
`Shannon.SemanticBridge.Product`, and joins only the non-stable Examples
aggregate. It consumes both marginal orientations, Fano and measure-product
semantics. The root retains its five-module closure.

The recorded C21 supported closure contains 749
documented public declarations in 50 owners. C22.01 adds seven
public declarations and one supported owner, with checked C22.01 inventory 756/51.
`Examples.ChannelCapacity` is private and non-stable. C22.02 adds three properties
in the same owner; generated inventory is 759/51. The current producer imports
Topology, EntropyBounds and SemanticBridge.Markov, without production Convexity.
The full C22.02 compiled audit confirms the preserved root five-module closure,
92 exports and 94 reviewed simp names on its recorded inputs.

C22.03 adds the focused ProductChannelCapacity owner with three prescribed
exports. It imports ChannelCapacity and SemanticBridge.ProductChannel, joins
only the full Shannon umbrella, and is consumed by private focused product
capacity examples. Selected-step validation and independent review passed; Sections 0
and 16 distinguish this evidence from actual scoped closure.

C21.01--C21.04 add the four planned public endpoints in
`Shannon.SourceCodingAsymptotic`, whose three direct imports remain
SourceCoding, CodingRate and SemanticBridge.AEP. The full Shannon umbrella
imports it; the lightweight root and semantic aggregate do not.
`Examples.SourceCodingAsymptotic` imports only the focused owner, exposes no
public declaration and joins only Examples. C21.04 adds no public
achievable-rate predicate, helper, bundle, import edge or simp rule.
C21 is closed by its original source-bound chain. The maintained C21 handoff
records the delivered contracts and remaining-work dispositions; Sections 0 and
16 distinguish closed C22.01–C22.07 from current C22.08 qualification.

At the closed C22.04 checkpoint, StandardChannelCapacity needed only the core
ChannelCapacity import. C22.05 adds the probability-only StandardChannels owner
and imports it, BinaryEntropy and SemanticBridge.Convexity in the information
owner for the BSC constructor, Boolean entropy and weighted-row MI formula.
The two C22.04 capacity values remain unchanged; C22.05 adds the BSC objective,
capacity and direct uniform-attainment formulas. Private helpers and focused
consumers identify the attaining laws explicitly. The full Shannon umbrella
includes these owners; root and semantic aggregate do not. Sections 0 and 16
distinguish closed C22.01–C22.07 from C22.08 qualification. Closed C22.06
extended the same raw/information owners with the BEC constructor, all-input
entropy objective and capacity, retaining its direct imports. Its uniform
witness is derived from public formulas. C22.07 adds four scalar bits equations
and the Units import to StandardChannelCapacity. Its private consumer additionally
imports ProductChannelCapacity for bits product/repeated identities, specified
attaining laws and arbitrary-input/block bounds. The product-capacity consumer
keeps its sole focused import for the C23-facing generic and encoded-word bounds.

C20.01 adds the type-generic Fano failure-event identity and the focused
SourceCoding core described in Section 0. C20.02 exposes the three approved
one-shot endpoints while keeping embedding/extension machinery inside proofs.
The real finite-event sum bridge is local, with no new event API or import.
C20.03 adds eleven scalar declarations in CodingRate; natural-ceiling and
logarithm arguments reuse pinned mathlib and the existing Units conversions.
C20.04 adds no public declaration or producer import. Its private
SourceCodingTypicalSet owner imports CodingRate, SourceCoding and SemanticBridge.AEP
and joins only Examples. Arbitrary-law and scalar producers remain independent
of iid/typical-set/AEP imports; no private example is imported for proof reuse.
C19 adds supported block self-information, numerical finite-iid AEP and typical-probability convergence in the semantic owner. The finite TypicalSet owner provides supported strict membership, exponential atom bounds and all-length/all-width cardinality bounds; moments, concentration bounds and probability bridges remain private. Compilation and review status are recorded in Section 0. C15.01 adds seven
declarations in `Probability.FiniteTopology`: the subtype-topology forwarder,
real-coordinate continuity, real-simplex homeomorphism and its two coordinate
equations, arbitrary-filter convergence iff and finite compactness instance.
C15.02 adds joint TV continuity and the arbitrary-filter TV-to-zero convergence
iff in `Probability.TotalVariationTopology`. C15.03 adds fixed map/bind and
joint-law continuity in the existing `Probability.FiniteTopology` owner, with
finite input only where needed and no output finiteness requirement. C15.04
adds four qualitative finite information-continuity theorems in the focused
`Shannon.Topology` owner. Its private `Examples.ChannelOptimization` consumer
uses compactness and objective continuity to obtain a maximizing input and
proves both boundary information limits. C13.01 adds the
canonical Pinsker theorem; C13.02 adds its support-guarded Real and square-root
forms, and C13.03 adds two mutual-information bounds on TV to the joint law's
own marginal product, all in the same focused semantic owner. C14.01 adds the
exact-TV entropy theorem in the separate `Shannon.Continuity` owner; C14.02
adds its capped scalar definition, monotonicity and entropy-budget theorem, and
C14.03 adds conditional-entropy and MI budget bounds. The current manifest
includes C9's two approved helpers, C10.01's seven declarations and
C10.02's six event theorems, C10.03's five overlap/residual theorems and
C10.04's four bounded-test theorems, C10.05's three processing theorems and
C11.01's coupling predicate and four elementary theorems, C11.02's coupling
inequality, C11.03's constructor and exact-marginal theorem, and C11.04's two
exact-disagreement theorems. C12 adds two coupling-transport theorems, the
whole-extension support iff and one semantic gluing existence theorem.
`Examples.CouplingTransport` imports only Coupling; `Examples.CouplingGluing`
imports Coupling and Gluing. Both stay outside the mathematical umbrellas.
The [growth approval policy](compatibility/current-api-policy.json) records the
TV, Coupling, Gluing, Pinsker, Continuity, FiniteTopology, TotalVariationTopology
and Shannon.Topology owners' direct imports and approved aggregate
additions against the lead's approved plan and step request. Generation does not supply approval.
The historical [contract](v0.1-public-api.md), [frozen manifest](v0.1-public-api.json)
and [structural type artifact](compatibility/README.md) remain unchanged.

### Opt-in finite and semantic layers

| Module | Responsibility |
| --- | --- |
| `LeanInfoTheory.Probability.FiniteTopology` | Existing PMF subtype topology, real-standard-simplex homeomorphism, real-coordinate convergence and finite compactness; no metric instance |
| `LeanInfoTheory.Probability.TotalVariationTopology` | Joint continuity of finite TV and equivalence of PMF and TV-to-zero convergence; imports only the existing TV and finite-topology owners |
| `LeanInfoTheory.Shannon.Topology` | Qualitative continuity of finite entropy, conditional entropy, MI and actual fixed-channel input MI; imports only InfoMeasures and FiniteTopology |
| `LeanInfoTheory.Shannon.EntropyBounds` | Jensen-based alphabet/support bounds and exact uniform equality |
| `LeanInfoTheory.Shannon.Units` | Scalar conversion from canonical nats to arbitrary valid logarithm bases and bits |
| `LeanInfoTheory.Shannon.BinaryEntropy` | Boolean-PMF entropy bridge to mathlib `Real.binEntropy` |
| `LeanInfoTheory.Shannon.Fano` | Type-generic decoding error and exact failure-event identity; finite exact/weak Fano inequalities and corollaries |
| `LeanInfoTheory.Shannon.ChannelCode` | Closed C23.01: deterministic block codes, actual uniform-message laws and average error; imports only Fano and Probability.ProductChannel |
| `LeanInfoTheory.Shannon.ChannelCodeExpurgation` | C32.01–03: sent-index, actual-prior and finite maximal error; total fallback restriction and retained-row monotonicity; ceiling-half good-index counting and exact-budget expurgation with one code before all priors. Directly imports ChannelCode. C32.04 supplies rate and lengthwise transfer; C32.05 exercises numerical/boundary consumers. |
| `LeanInfoTheory.Shannon.OperationalExpurgation` | C32.04: one full good-set family from a supplied positive-budget witness, exact retained-code identities, vanishing maximal error and every eventual rate floor. Imports only ChannelCodeExpurgation and CodingRate. |
| `LeanInfoTheory.Shannon.ChannelCoding` | Closed C23.02: actual-law Markov/DPI, finite Fano-capacity and positive-length rate/error converses; imports ChannelCode, ProductChannelCapacity and CodingRate |
| `LeanInfoTheory.Shannon.ChannelCodingAsymptotic` | Closed C23.03–C23.04: tolerance/real-limsup bounds, eventual quantitative/floor/nonvanishing and frequent-gap obstructions. Three production imports unchanged; C23.05 privately composes the same actual family without adding a public endpoint |
| `LeanInfoTheory.Shannon.SourceCoding` | Transparent total deterministic core/block codes, exact error, finite success sets and law-free success counting; independent of iid, typical sets and AEP |
| `LeanInfoTheory.Shannon.CodingRate` | Rate in nats, ceiling-exponential budgets and binary-length conversion; independent of SourceCoding, iid and AEP |
| `LeanInfoTheory.Shannon.SourceCodingAsymptotic` | Achievability, strong and general converses, operational entropy threshold; C21 closed by its original source-bound chain |
| `LeanInfoTheory.Shannon.ChannelCapacity` | Closed C22.01 core; C22.02 relabeling/processing additions passed selected-step validation and independent review. Imports Topology, EntropyBounds and SemanticBridge.Markov; no production Convexity |
| `LeanInfoTheory.Shannon.ProductChannelCapacity` | C22.03 product capacity and arbitrary-input repeated bound; selected-step validation and independent review passed. Imports ChannelCapacity and SemanticBridge.ProductChannel |
| `LeanInfoTheory.Shannon.StandardChannelCapacity` | C22.04–C22.06 noiseless, input-independent, BSC and BEC results are closed. C22.07 adds four explicit scalar bits equations; selected-step validation and independent review passed, with closure tied to the actual completion record. Imports ChannelCapacity, Probability.StandardChannels, BinaryEntropy, SemanticBridge.Convexity and Units |
| `LeanInfoTheory.Probability.StandardChannels` | C22.05 BSC and C22.06 BEC transparent constructors; imports only Probability.FiniteMixture, below Shannon |
| `LeanInfoTheory.Shannon.Continuity` | Exact-TV entropy difference through maximal coupling/Fano; capped scalar modulus, monotonicity on nonnegative budgets and entropy/conditional-entropy/MI bounds from an upper TV estimate |
| `LeanInfoTheory.Shannon.FiniteFamily` | Dependent finite-family laws, finite-atom entropy/MI/CMI algebra, pair/triple compatibility, and binary/ordered entropy, MI, and conditional-MI chain rules |
| `LeanInfoTheory.Probability.FiniteMixture` | Binary PMF mixtures with `NNReal` weights and exact endpoint laws; general selectors use `PMF.bind` |
| `LeanInfoTheory.Shannon.LogSum` | Zero-safe `EReal` finite log-sum inequality/equality and guarded Real corollaries |
| `LeanInfoTheory.Shannon.EntropyConcavity` | General-selector entropy concavity and binary strict equality, proved directly by Jensen |
| `LeanInfoTheory.Probability.FiniteChannel` | Raw PMF channel constructions and elementary laws, with no Shannon/KL dependency |
| `LeanInfoTheory.Probability.ProductChannel` | Finite dependent product and repeated channels; row/restriction, composition, deterministic and exact joint laws; imports only `Probability.Iid` |
| `LeanInfoTheory.Shannon.SemanticBridge.Entropy` | Self-information and finite entropy as expected self-information |
| `LeanInfoTheory.Shannon.SemanticBridge.AEP` | Supported iid self-information, numerical finite-iid AEP and typical-probability convergence; private moment, concentration and event bridges |
| `LeanInfoTheory.Shannon.TypicalSet` | Supported strict weak typicality, exact membership, exponential atom bounds and probability-weighted cardinality bounds; finite owner independent of AEP |
| `LeanInfoTheory.Shannon.SemanticBridge.Product` | Independent product PMFs and product-measure bridges |
| `LeanInfoTheory.Shannon.SemanticBridge.FiniteSums` | Finite real-mass and log-ratio expansions |
| `LeanInfoTheory.Shannon.SemanticBridge.Conditional` | Positive conditional PMFs and expected fiber formulas |
| `LeanInfoTheory.Shannon.SemanticBridge.KL` | PMF KL support/equality/uniform-reference results and MI/CMI KL bridges |
| `LeanInfoTheory.Shannon.SemanticBridge.Theorems` | Nonnegativity, chain rules, processing, functional dependence, and inequality consequences |
| `LeanInfoTheory.Shannon.SemanticBridge.FiniteFamily` | Finite-family Shannon inequalities and conditional tuple subadditivity for arbitrary source carriers and a separate finite observation |
| `LeanInfoTheory.Shannon.SemanticBridge.ConditionalKL` | Common-base channel conditional KL, finite weighted semantics, joint KL chain rule, and guarded Real forms |
| `LeanInfoTheory.Shannon.SemanticBridge.ProductKL` | Finite-product and iid KL additivity, including singular ENNReal values, with actual-support-guarded Real forms |
| `LeanInfoTheory.Shannon.SemanticBridge.ProductChannel` | Arbitrary-input conditional-output entropy and MI bound, exact output entropy gap and full output independence equality criterion, product-input and iid MI equalities |
| `LeanInfoTheory.Shannon.SemanticBridge.FiniteFamilyIndependence` | Dependent-family mutual independence, restriction/pair laws, n-way entropy equality and the independent-source MI lower bound for one general finite observation |
| `LeanInfoTheory.Shannon.SemanticBridge.Independence` | PMF-first ordinary/conditional independence, arbitrary-type deterministic postprocessing, zero MI/CMI, and entropy equality cases |
| `LeanInfoTheory.Shannon.SemanticBridge.Markov` | Markov predicates, total conditional channel, factorization, MI DPI |
| `LeanInfoTheory.Shannon.SemanticBridge.Gluing` | Existence of a Markov triple with prescribed pair marginals; only the final alphabet finite; imports Markov |
| `LeanInfoTheory.Shannon.SemanticBridge.Sufficiency` | Fixed-prior and family sufficiency core, directly importing `Markov` |
| `LeanInfoTheory.Shannon.SemanticBridge.DataProcessing` | PMF-kernel bridge, posterior KL decomposition, KL DPI, entropy growth |
| `LeanInfoTheory.Shannon.SemanticBridge.Pinsker` | Canonical finite-PMF Pinsker in nats, including infinite KL; support-guarded Real and square-root forms; mutual-information bounds on TV to the joint law's marginal product; private analytic and finite-KL machinery |
| `LeanInfoTheory.Shannon.SemanticBridge.Sufficiency.KL` | Downstream exact-recovery and KL equality integration |
| `LeanInfoTheory.Shannon.SemanticBridge.Convexity` | Finite-selector and binary KL joint convexity/equality plus MI input/channel convexity |
| `LeanInfoTheory.Shannon.SemanticBridge` | Import-only semantic aggregate |

**[Decision] Dependency direction.**

```text
InfoMeasures -> Product / FiniteSums / Conditional
Product + FiniteSums + Conditional -> KL -> Theorems -> Independence
FiniteChannel + Independence -> Markov -> Sufficiency
Markov + Sufficiency + focused mathlib KL/kernel
    -> DataProcessing -> Sufficiency.KL
Entropy + mathlib binary entropy -> BinaryEntropy
BinaryEntropy + EntropyBounds + Theorems -> Fano
InfoMeasures + finite dependent-Pi support -> FiniteFamily
FiniteFamily + Theorems -> SemanticBridge.FiniteFamily
DataProcessing + KL -> SemanticBridge.ConditionalKL
SemanticBridge.FiniteFamily + Independence
    -> SemanticBridge.FiniteFamilyIndependence
Probability.Finite -> Probability.FiniteMixture
FiniteMixture + Entropy + finite Jensen -> EntropyConcavity
finite EReal/ENNReal log arithmetic + Jensen -> LogSum
FiniteMixture + EntropyConcavity + LogSum + KL/Product
    -> SemanticBridge.Convexity
```

The exact file graph is generated in
[`home_page/blueprint/module_graph.json`](../home_page/blueprint/module_graph.json).
New work should use the lightest owner whose statement and proof dependencies
justify it.

### Examples and anchors

- `Basic`, every `Examples` module, and `MathlibFragments` are non-stable
  development, regression, or reference anchors. Neither mathematical umbrella
  imports them.
- `Examples.SupportSensitive`, `KLTop`, `CommonCause`,
  `StochasticChannels`, `SufficientStatistics`, `Fano`, `FiniteFamily`, and
  `Convexity`, `ConditionalKL`, and `Units` are separately importable.
  `Examples.Convexity`, `Examples.ConditionalKL`, and `Examples.Units` contain
  only private maintained regression consumers.
  `Examples.IndependenceProcessing` and `Examples.InformationDecomposition`
  likewise contain only private C9 consumers, using their focused owners.
- `Examples.FiniteFamilyInformation` contains only private C18.05 source-tensorization
  consumers, including XOR strictness and heterogeneous/separate-universe interfaces.
- `Examples` aggregates the maintained mathematical examples.
- `MathlibFragments` is an opt-in import checklist for binary/q-ary entropy,
  KL, KL chain rules, PMF constructions, and Kraft-McMillan. It intentionally
  declares no replacement API.

### Namespaces and public API

- `LeanInfoTheory.Shannon` is the canonical namespace for finite information
  measures and semantic theorems; the module of the same name is the complete
  import-only mathematical umbrella.
- `LeanInfoTheory.InformationMeasures` exports selected names into
  `LeanInfoTheory` for root users.
- PMF-specific reusable constructions and facts extend the `PMF` namespace.
- Certificate declarations and checker-specific demo namespaces are downstream
  concerns and are not part of the LeanInfoTheory API.
- Existing descriptive theorem names are stable. Compatibility aliases are
  additive and review-driven.
- The exact released names, owners, kinds, reviewed attributes, module paths,
  and 92 root exports are frozen in
  [`v0.1-public-api.json`](v0.1-public-api.json).
- Predictable API discovery is a stable design objective. The canonical
  post-release intake and triage process is
  [`downstream-api-feedback.md`](downstream-api-feedback.md); Future Work Note
  14 remains the theorem-development naming watchlist, historical decision
  record, and source of standing alias-review criteria rather than serving as
  a second downstream feedback log.

### Generated documentation and website pipeline

The scripts:

```text
scripts/validate_release.py
scripts/check_api_docs.py
scripts/generate_website_blueprint.py
scripts/generate_website_api_index.py
scripts/generate_v0_1_public_api.py
scripts/generate_current_public_api.py
scripts/compatibility/export_retained_api.py
scripts/check_website.py
```

provide the canonical release gate and produce or validate:

- a module-level graph derived from local import lines;
- a source-derived public declaration index;
- HTML views of those artifacts;
- internal website links and JSON structure.

The isolated `docbuild/` environment additionally pins `doc-gen4` `v4.33.1` at
commit `e2af49a7b7e5e1a9224008c1f15e7aa4f58a4015` without adding documentation
tooling to the downstream runtime graph. Historically, Step 11's checker required 31
supported module pages and 601 declarations with rendered signatures, 92
canonical export targets, 13 non-stable exclusions, and zero equation rows in
the approved `DISABLE_EQUATIONS=1` mode. Disabling equations omits only optional
equation pages; signatures, docstrings, attributes, and sorry markers remain.
The C9.01 retained artifact now records exact-release structural types separately
from the untouched historical manifest. It preserves complete binders and universe
parameters. C9.02 adds the standalone current compatibility checker; its focused
qualification passed all 17 expected fixture outcomes. C9.03 completed current
trust/API-doc integration; C9.04 completed cumulative gate qualification and
independent review/reconciliation and durable closure. Current source contains
both selected C9 helpers; current checks derive complete coverage separately
from the historical 601-declaration baseline. The
public manifest and canonical targets jointly record
the 92 root aliases. Type equality does not establish unchanged bodies or semantics.

The historically validated local file-linked output is unpublished and contains 5,521 files
totalling 624.6 MiB. Its configuration stamp keys generation mode, source
identity, and equation policy; targeted invalidation preserves compiled
dependencies. A first pass after cleaning the documentation build also removed
shared package outputs in the existing working tree and took 17,547.3 seconds
(4h52m27.3s), so it is not clean-checkout or cold-reproduction evidence. The
immediate incremental pass took 154.8 seconds. An earlier fully warm pair took
5.5 seconds per pass. The final post-review gate took 31.8 seconds and 11.9
seconds and reproduced digest
`fa46bbc0de9359ea1e14e79d9e3bce9ac425f33cb2e9efb54086a4e28d6730fe`.
Full generation is therefore outside ordinary push/pull-request CI and runs
only as a conditional `workflow_dispatch` `api_docs` release gate with a
360-minute maximum; exact-candidate remote capacity is recorded by the Step 16
validation report, while routine CI keeps static pin and configuration checks.
Those historical output counts and digests do not validate the C9.06 source.
That source was subsequently qualified in C9.07. C10 source changes need their
own documentation evidence at the C10.07 milestone.

For the completed Chunk 6 checkpoint, the tracked regenerated references
report:

- module graph input: 43 modules, 75 local edges, 11 root-reachable, 32 opt-in;
- reviewed declaration surface: 834 public declarations, all documented.

`C6.23` corrected nested ordinary block-comment handling, removed the false
`Certificate.FiniteFamily.to` candidate, and regenerated both reference sets
twice with byte-identical second passes. All declaration links, anchors,
module summaries, JSON structure, and website links pass their checks.

For the validated Chunk 7 working tree, the regenerated references report 48
modules, 90 local edges, 11 root-reachable modules, 37 opt-in modules, and 862
documented source declarations. The 28-declaration increase is four
finite-mixture, nine log-sum, three entropy-concavity, eleven semantic
convexity, and one lightweight finite-bind declaration. Both generators are
byte-stable on a second pass, and the source-line, anchor, module-summary, JSON,
and website checks pass.

For checkpointed Chunk 8 source, the regenerated references report 51 modules,
100 local edges, 11 root-reachable modules, 40
opt-in modules, and 880 documented source declarations. The delta from the
Chunk 7 checkpoint is exactly three opt-in modules and 18 public declarations.
Both generators are byte-stable on a second pass; source paths and lines,
unique anchors, module summaries, aggregate imports, root reachability, and
website checks pass.

The source-derived declaration index and module graph are not the Step 11
doc-gen output and are not theorem-level dependency data.

### C16.01--C16.04 focused products, blocks and semantics

`Probability.FiniteProduct` owns the normalized constructor, atom/support,
coordinate, empty and pure laws, now followed by `finiteProduct_map_restrict`,
`finiteProduct_map_reindex`, `finiteProduct_map_sum` and
`finiteProduct_map_pair`. Its only direct local import is `Probability.FiniteChannel`;
no project Shannon or topology owner is reached. Range, predicate/complement
and coordinate splitting helpers remain private. Public maps use exact dependent
target alphabets and explicit injectivity or distinctness where needed.
The full Shannon umbrella and Examples aggregate retain the owner and its
private consumer. `Probability.Iid` now adds the thin constant-family definition,
the two general non-iid Fin append/split laws and iid permutation invariance.
Its only direct project import is `Probability.FiniteProduct`; the separate
private `Examples.Iid` consumer imports only this block owner. Both are included
in their approved aggregates. The focused semantic owner now supplies selected-marginal, mutual-independence
and distinct-coordinate independence bridges through the existing predicates.
The older private family constructor reuses `finiteProduct` while preserving
the public interfaces. The semantic aggregate and a separate private semantic
consumer provide opt-in access. At C16 closure, coverage was 686 declarations in
42 supported owners. Root imports, five-module root closure, 92 exports and
94 reviewed simp declarations remain unchanged.

The C16 surface has two definitions and 15 theorems: ten general-product
contracts, two general Fin-block transports, a thin iid definition, its
permutation convenience theorem and three semantic adapters. This is measured
growth, not 17 independent deep results or a target count. No additional helper,
alias, instance or simp attribute is exported. The [handoff](handoffs/chunk-16.md)
records exact names and consumers; Notes 14/29 retain consumer-driven reopening
triggers. Reassess the C16--C18 package after C18 without padding this API.

### C17 product channels and private semantic consumers

The focused `Probability.ProductChannel` owner adds two definitions and ten
theorems in `PMF`, reusing C16 products and existing raw channel algebra. It
imports only `Probability.Iid`, with no Shannon, information or topology
dependency. The full Shannon umbrella imports it; the root remains unchanged.
`Examples.ProductChannel` imports only this owner, while the separate private
`Examples.ProductChannelSemantics` imports it and the existing finite-product
and Markov bridges. Both consumers join only Examples. No new alias, instance
or simp attribute is exported. At C17 closure, totals were 698 declarations in 43
supported owners, 94 reviewed simp names and 92 root exports.

The [handoff](handoffs/chunk-17.md) records exact names and typeclass boundaries:
finite index/output fibers, arbitrary input fibers except independent-product
factorization, separate universes, zero masses, finite selections without
ambient finiteness, empty/vacuous channels and zero/one blocks. Joint laws use
the actual input distribution. Generic supported recovery uses the swapped
joint; null fibers retain the output-marginal fallback without conditional
meaning. C18 information identities were not delivered by C17; C23 coding
endpoints remain separate later work.

### C18 product and iid information

C18.01's implementation extends the existing semantic FiniteProduct owner
with `entropy_finiteProduct` and `entropy_iid`. Product entropy follows from
the existing mutual-independence entropy characterization; the full-word
restriction bridge stays local. The iid theorem is a constant-family
specialization. The owner adds the approved direct Probability.Iid import,
and no new supported owner, public helper or simp rule.
Examples.FiniteProductSemantics connects the same heterogeneous, sparse,
genuinely non-iid triple to both word and family entropy. The new private
Examples.IidInformation owner imports only semantic FiniteProduct and covers
positive sparse iid entropy and degenerate type/length boundaries. Focused
and standalone compilation, static/generated, documentation and compiled
compatibility/trust checks passed. Independent review reports no findings and
all three criteria satisfied; its reconciliation is recorded in the C18 notes.
C18.01 is closed by its actual private completion record.

C18.02 adds the separate semantic ProductKL owner with exactly four product/iid
KL endpoints. The ENNReal identities include singular values; Real forms retain
actual support inclusion. Private equivalence and Option splitting proofs feed
finite-index induction, using the existing joint chain rule and product laws.
Only Probability.Iid and ConditionalKL are directly imported; the semantic
aggregate exposes the owner without changing the lightweight root. No public
helper or simp rule is added. Focused producer/consumer and aggregate builds,
standalone checks, static/generated checks, documentation examples and compiled
compatibility/trust qualification passed. Independent review satisfies all
four criteria with no findings, and its original report is explicitly reconciled.
The private ProductKL examples exercise heterogeneous sparse supported laws,
incomparable overlapping supports, and the failure of unguarded Real summation.
C18.02 is complete by its actual private record.

C18.03's semantic ProductChannel owner adds only
`condEntropy_channelJoint_productChannel`. It uses arbitrary finite input laws,
actual coordinate marginals and swapped input-output joints, with no stronger
independence, support or nonempty assumption. Its three direct imports are
Probability.ProductChannel, SemanticBridge.FiniteProduct and SemanticBridge.Convexity.
Private row-entropy and finite-expectation helpers stay local. The private
Examples.ProductChannelInformation imports this owner and explicitly
imports SemanticBridge.Markov for supported reconstruction and null-fallback
checks. C1 includes genuinely noisy correlated input, absent-coordinate row
changes preserving joints/information, a null fallback differing from the raw
row, and empty/singleton indices. Standalone and focused producer/consumer
compilation, aggregate builds, static/generated checks, documentation examples
and compiled compatibility/trust qualification passed. Local simplification and
Pi Fintype specialization corrections changed no public assumptions; initial
failures remain recorded. Contextual self-review and separate reassessment are complete.
C18.03 and its review are complete by the actual private completion record, freshly verified at C18.04 intake.
Root exports and simp policy are unchanged. C18.04 implements channel MI bounds/equalities;
C18.05 implements general-observation independent-source tensorization in the family owners.

C18.04 adds one independent-pair MI theorem to semantic FiniteProduct and five
channel-facing MI endpoints to ProductChannel, retaining all direct imports.
Full-family factorization and finite sum/product marginal transport stay private.
The exact gap cancels C18.03 conditional entropies; the bound and iff reuse the
existing output-family entropy inequality and full-independence characterization.
The independent-input theorem consumes C17's exact tuple-of-pairs joint transport;
iid is its constant-family specialization. E2 retains positive MI within independent
pairs and a separate heterogeneous/nonidentical family. C2/C3/H1 provide strictness,
constant/singleton equality, parity and encoded-law objective interfaces.
The optional gap and iff are both selected; no total-correlation definition,
public helper, alias, simp rule, new import or probability/root dependency is added.

C18.05 adds conditional tuple subadditivity in semantic FiniteFamily and the
independent-source MI lower bound in semantic FiniteFamilyIndependence. Both
retain arbitrary source carriers and separate coordinate/observation universes.
Unconditioned mutual independence supplies entropy additivity; conditioning may
create dependence, as the private XOR consumer demonstrates. No new probability,
channel, capacity or coding abstraction is introduced. S1 remains private in
Examples.FiniteFamilyInformation. The source-bound status is recorded in Section 12.

### C16--C18 package assessment at C18.06

The 17 C16, 12 C17 and 15 C18 public additions form four maintained chains:
finite-product laws feed entropy and support-aware KL; product rows feed
conditional-output entropy; exact joint transports feed general independent-pair
and channel MI equalities/bounds; encoded pushforwards feed the same bound even
with noninjective encoders and correlated codewords. These usable chains, rather
than the roadmap's estimates, justify the package size. No new abstraction,
alias, root export or simp rule is needed at closeout.

The [C18 handoff](handoffs/chunk-18.md) separates C19's supported self-information,
square-integrability/variance and AEP work, C22's actual channel-objective
optimization using C15 attainment, and C23's encoded-law/DPI/Fano application
using C22 caps. Repeated private full-word entropy transport is a future focused
family-API question; duplicate KL equivalence transport now has two production
uses but needs a dependency-order assessment before promotion. Supported-row
recovery is reconsidered only for a concrete C23 consumer. Tiny private fixtures
preserve focused imports and do not themselves justify public aliases.

Both optional channel gap and output-mutual-independence iff were delivered,
with the parity counterexample required by the iff. The advisory coordinate-swap
example remains deferred until downstream boundary misuse or convenient fixture
reuse warrants it. Notes 14/31 remain standing naming/minimal-API guardrails.

## 8. Development History by Phase

### Pre-roadmap foundation

**[History]** The phase from `6623632` through `7855d0d` established both
branches and the repository's working discipline:

| Commit | Durable result |
| --- | --- |
| `6623632` | Project, CI, website, initial expression/certificate skeleton |
| `a356010` | Finite PMF Shannon definitions, marginals, helpers, first semantic layout |
| `6f6cd82` | Strict placeholder policy, empty entropy, `ShannonEntropyVal` |
| `cfd850d` | Primitive inequalities, checked certificates, validator, submodularity |
| `9b92b72` | Relabeling helpers, Jensen entropy bound, expected self-information |
| `e197db2` | Product, conditional-law, finite-sum, KL, and semantic theorem bridge |
| `098892c` | Symmetry, chain rules, conditioning, and more certificate demos |
| `7855d0d` | Three-way certificate pressure test and explicit Project B transition |

The pre-roadmap API remained in place. Later chunks were overwhelmingly
additive and preserved inherited public names.

### Formal Chapter 2 programme

| Chunk | Checkpoint | Purpose | Actual result |
| --- | --- | --- | --- |
| 1 | `7ab3aa0` | Complete finite pair/triple Shannon identities before channels | Zero/equality cases, functional dependence, chain rules, deterministic entropy/MI processing, inequality bands, units |
| 2 | `e5e9825` | Finite KL support semantics and independence | Support/finiteness/top KL, KL zero, uniform reference, sharp entropy equality, ordinary and conditional independence, zero MI/CMI |
| 3 | `a5cc9e9` | Channels, Markov chains, and data processing | Raw PMF channels, total conditional channel, Markov factorization, MI DPI, PMF-kernel bridge, KL DPI, invariant contraction, entropy growth |
| 4 | `f990f2e` | Finite sufficient statistics and equality in data processing | Fixed-prior/family sufficiency, exact recovery, common posteriors, all-prior and Fisher-Neyman results, guarded KL equality |
| 5 | `ec78829` | Finite Fano and estimation error | Boolean entropy bridge, type-generic deterministic error, exact/q-ary/weak Fano, error and uniform-source corollaries, permanent examples, API freeze |
| 6 | `7b5f0db` | Finite families and concrete entropy valuations | Complete and independently validated: dependent finite-atom entropy/MI/CMI, binary and ordered chain rules, Shannon inequalities, concrete valuation, certificate adapter, permanent examples, generated references, and full milestone closeout |
| 7 | `5e616d8` | Finite log-sum and convexity | Complete and independently validated through `C7.22`: zero-safe scalar LS3, finite mixtures, entropy concavity/equality, KL joint convexity/equality, MI input/channel convexity, private maintained examples, generated references, and full milestone closeout |
| 8 | `1eef228` | Finite conditional KL, conditional CMI, and mutual independence | Complete, checkpointed, and remotely validated through `C8.24`: four conditional-family CMI chain rules, common-base conditional KL and joint chain rules, n-way mutual-independence equality, maintained examples, frozen API/imports, generated references, and complete build/boundary/trust/website/hygiene closeout |

Cleanup checkpoints `e72e68c`, `7de8ff5`, and `11e071c` reconciled
post-chunk documentation and prepared the Chunk 5 handoff. Commits `cb8eb6b`
and `2413cb1` consolidated project memory, approved the detailed Chunk 5 plan,
and adopted shared living-summary ownership without changing Lean source.

### Checkpointed Chunk 5 implementation

**[Current]** The approved plan has completed `C5.01` through `C5.20`.
`Shannon.BinaryEntropy`, `Shannon.Fano`, and `Examples.Fano` now exist in the
checkpointed source, with 25 core public declarations and six example
declarations.
`C5.17` froze their names, simp policy, and import boundaries without adding an
alias. C5.19 regenerated and checked the source-derived references and
reconciled the hand-written finite-Fano status prose. C5.20 then passed the
focused and complete milestone builds, guarded boundary consumers, axiom and
placeholder audits, repeated generated-reference checks, website checker, and
final repository hygiene. Commit `ec78829` is the coherent Chunk 5 checkpoint.

### Checkpointed Chunk 6 implementation

**[Current]** The approved 24-step plan has completed `C6.01` through
`C6.24`. `Shannon.FiniteFamily` provides the 68-declaration lightweight
dependent-family core. `Shannon.SemanticBridge.FiniteFamily` adds 30
declarations covering the Shannon inequality band and concrete
`ShannonEntropyVal` constructors. `Certificate.FiniteFamily` adds one checked-
soundness adapter, and `Examples.FiniteFamily` adds 18 explicit declarations
that exercise homogeneous and dependent alphabets plus checked and raw
certificate paths.

`C6.21` froze names, simp policy, helper visibility, and import boundaries.
`C6.22` reconciled canonical project memory, `C6.23` regenerated and checked
the public references, and `C6.24` passed the focused, ten-target, default-
build, consumer, axiom, placeholder, website, and hygiene gates. Commit
`7b5f0db` is the coherent Chunk 6 Lean/source checkpoint.

### Checkpointed Chunk 7 implementation

**[Current]** The approved 22-step plan has completed `C7.01` through
`C7.22`. `Probability.FiniteMixture`, `Shannon.LogSum`,
`Shannon.EntropyConcavity`, `Shannon.SemanticBridge.Convexity`, and
`Examples.Convexity` now exist in checkpointed source. They add 27
public declarations, while the independently pressured
`PMF.bind_toReal_apply` bridge adds the twenty-eighth declaration in the
existing lightweight `Probability.Finite` owner.

Both proof-complete feasibility gates passed. The scalar API handles empty and
singleton finsets, all-zero and `0/0` data, zero-over-positive,
positive-over-zero, mixed finite/`top`, and common-ratio equality at zero,
finite values, and `top`. The binary KL equality API uses interior weights,
component support inclusion, and a division-free pointwise cross-product
condition. Forty-six private maintained examples exercise these contracts,
mixture endpoints and proof irrelevance, inactive infinite KL, and the four MI
input/channel theorem forms.

`C7.19` retained the public names and module boundaries, added only the
evidence-supported finite-bind bridge, marked only the exact binary mixture
endpoint laws `[simp]`, and kept representation-changing pointwise and chain
rules explicit. The focused nine-target build passed with 2,780 jobs, direct
and root-isolation consumers passed, representative axioms were limited to
`propext`, `Classical.choice`, and `Quot.sound`, and placeholder/scratch/
whitespace/diff checks were clean. `C7.21` subsequently regenerated and checked
the public references, and `C7.22` independently passed the direct and complete
milestone builds, boundary and trust audits, website checks, and repository
hygiene. Commit `5e616d8` is the coherent Chunk 7 Lean/source checkpoint.

## 9. Stable Design Decisions and Rationale

| Decision | Rationale to preserve |
| --- | --- |
| Use mathlib `PMF` | Enforces probability laws, integrates with measures/kernels, and avoids a mathematically inadequate rational toy model |
| PMF-first finite API | Makes finite sums, examples, pushforwards, and textbook statements tractable while retaining measure semantics downstream |
| Entropy in `Real`, nats first | Matches `Real.negMulLog`, `Real.log`, and mathlib binary/q-ary entropy; base conversion needs no duplicate hierarchy |
| Type-generic decoding-error definitions | Equality is chosen internally; finiteness belongs only on finite sums and entropy theorems that need enumeration |
| Singleton-inclusive exact Fano | The exact and weak entropy bounds need no artificial `2 <= |alpha|`; that hypothesis appears only when division by `log |alpha|` requires positivity |
| Pushforward definition of random-variable quantities | Keeps laws distributional and makes relabeling/marginals compositional |
| Dependent finite-family law with `Finset` atoms | Supports heterogeneous alphabets and an infinite variable-name type while taking entropy only after finite restriction |
| Finite mixtures through `PMF.bind`, binary weights through `NNReal` | Reuses mathlib probability structure, keeps general selectors reusable, and matches `PMF.bernoulli` without a parallel simplex type |
| Zero-safe scalar log-sum in `EReal` | Represents positive-over-zero by `top`, keeps `0/0` inactive, and supports an exact equality statement without silently strengthening support assumptions |
| Separate direct-Jensen entropy concavity | Avoids an unnecessary dependency from the entropy layer to scalar log-sum while preserving the textbook finite proof |
| Ordered chains over `List Var` | Gives textbook prefix sums, permits repeated names in the stronger theorem, and reserves `Nodup` for presentation corollaries |
| Algebraic core, semantic bridge | Keeps the lightweight identities convenient without losing textbook expected-fiber and KL meanings |
| Lightweight root | Prevents Jensen, KL, kernels, examples, and coding imports from burdening ordinary finite-entropy users |
| Raw channel functions, not a bundled channel | Reuses `PMF.bind` and keeps the elementary construction layer type-generic and cheap |
| Cross-product conditional independence | Gives a proof-independent, null-fiber-safe primary predicate |
| Total conditional channel with documented fallback | Avoids extra nonempty assumptions while ensuring null fibers have no semantic force |
| `ENNReal` as primary unconditional KL codomain | Preserves infinite divergence and avoids the `toReal top = 0` trap |
| Kernel-chain-rule proof of KL DPI | Reuses mathlib's analytic engine and supports later equality/posterior reasoning |
| Fixed-prior and family sufficiency are distinct | Separates a chosen joint law from prior-free recovery for an entire model family |
| Exact full-joint family recovery | Preserves input-output coupling; marginal recovery alone is too weak |
| One shared recovery witness | `exists R, forall t` is the mathematical family-sufficiency contract |
| Sufficiency core before posterior/KL integration | Keeps the fixed-prior and recovery API independent of `DataProcessing` and `Sufficiency.KL`; generic `SemanticBridge.KL` remains transitively reachable through `Markov` |
| Proof-pressure API growth | Avoids speculative aliases, helper families, bundled structures, and symmetric theorem clutter |
| Compatibility aliases instead of active renames | Preserves downstream code while improving discovery only when examples justify it |
| Explicit entropy rewrites | Avoids choosing one arbitrary expanded/unexpanded entropy normal form through `[simp]` |
| Downstream certificate ownership | Keeps checker DSLs, validation, import, and application demonstrations out of the reusable mathematical library |

## 10. Rejected and Superseded Approaches

These should not be retried without new evidence or an explicit architecture
review.

- **Rejected:** `Probability := Rat` or bare rational-valued distributions.
  Entropy is generally real and probability normalization must be structural.
- **Rejected:** a measure-first public core for all finite use. Measures and
  kernels remain essential semantic bridges, not replacements for PMF-facing
  textbook APIs.
- **Rejected:** local redefinitions of binary entropy, q-ary entropy, KL,
  product measures, kernels, or Kraft-McMillan.
- **Rejected:** base-indexed copies of entropy, conditional entropy, MI, and
  CMI. Use `Shannon.Units`.
- **Rejected:** expected conditional formulas as the primary definitions.
  Algebraic entropy identities remain definitional; semantic equivalences are
  theorems.
- **Rejected:** assigning a canonical conditional distribution meaning to a
  null fiber. Total fallbacks are technical only.
- **Rejected for Chunk 3:** a project-local direct log-sum proof of KL DPI.
  The mathlib kernel chain rule was selected.
- **Rejected:** a second bundled channel representation or a public
  statistical-experiment object before repeated consumers require one.
- **Rejected:** marginal-only recovery as the definition or characterization
  of sufficiency.
- **Rejected:** inferring one family-wide recovery channel from unrelated
  pairwise KL-equality witnesses.
- **Rejected:** broad `[simp]` use for chain rules, symmetry, or entropy
  difference identities.
- **Assigned downstream:** primitive recognition, certificate DSLs, validation,
  and external certificate import.
- **Deferred rather than rejected:** splitting `InfoMeasures` or
  `Independence`, adding a product-channel constructor, general injective MI
  relabeling, generic posterior wrappers, and matrix channels.
- **[Superseded]** The original eight-chunk map bundled log-sum/DPI,
  sufficiency, doubly stochastic channels, and Fano differently. Actual chunk
  ownership in Section 8 is authoritative.

## 11. Known Limitations and Open Questions

### Mathematical gaps

- Equality conditions and sharpness for finite Fano, randomized-estimator and
  list-decoding variants, and coding-theorem applications of the completed
  deterministic-decoder inequality.
- Global indexed-family or measurable mutual-independence bridges, and
  broader pairwise-versus-mutual-independence theory beyond the maintained
  finite counterexample.
- General-selector equality classifications for log-sum-derived entropy/KL
  results, MI input/channel equality cases, and finite-family wrappers for the
  completed PMF-first convexity API remain intentionally deferred.
- Continuity and optimization beyond C15.04's selected finite information
  objectives and actual fixed-channel attainment consumer. Global KL likely needs a
  lower-semicontinuity or support-stratified treatment rather than an
  unqualified continuity theorem.
- C18 cumulative closure and source applicability were verified during C19
  initialization. C19.04 supplies typical-set cardinality bounds and assembled downstream mathematical inputs; C22 capacity and
  C23 coding retain their separate later requirements. See Section 12.
- Matrix-facing doubly stochastic/majorization/Birkhoff theory.
- Canonical and minimal sufficient statistics.
- General measurable sufficiency and larger iid/count-statistic examples.
- A direct bridge from the local finite conditional PMF to mathlib
  `ProbabilityTheory.condDistrib`.

### API gaps and unsettled contracts

- **[Decision]** The approved Chunk 6 finite-family representation uses an
  arbitrary decidable variable-name type `Var`, dependent pointwise-finite
  alphabets `alpha : Var -> Type`, a full joint `PMF` on
  `forall i, alpha i`, and finite atoms `Finset Var`. It does not assume
  `[Fintype Var]` and applies entropy only to finite marginals. The production
  core and semantic declarations are implemented and API-frozen through
  `C6.21`.
- Whether `Shannon.InfoMeasures` should eventually split; it is currently
  large but coherent.
- Whether injective MI relabeling should be global or support-aware.
- Whether a general real-KL zero iff under an explicit `klDiv != top`
  hypothesis has enough consumers.
- Whether uniform-reference KL should support an infinite ambient type with a
  finite reference support.
- Whether posterior APIs need `[Finite]` wrappers or a public weighted
  fiber-KL expansion.
- Whether a generic common bind-recovery KL retraction theorem has an
  independent consumer.
- Whether a matrix compatibility bridge belongs in a new opt-in module.

### Lean and mathlib difficulties

- `ENNReal.toReal top = 0` makes unguarded real KL equality statements false or
  uninformative.
- Measure-theoretic theorems require careful local measurable-space,
  measurable-singleton, and kernel instances.
- Pointwise `PMF.map` and marginal formulas often require nontrivial support or
  finite-sum infrastructure.
- Support transport through `map`, `bind`, and channel composition is a
  recurring proof burden.
- Positive and null conditional fibers require separate reasoning.
- Kernel `compProd` rewrites and posterior equalities are sensitive to
  coordinate orientation and explicit intermediate equalities.
- On Windows, fresh Lean/Lake startup can be slow. This is an environment
  issue, not accepted proof debt.

### Assumptions possibly stronger than mathematically necessary

- `channelPosterior` exposes `[Fintype alpha]`.
- The finite Fisher-Neyman theorem assumes `[Finite alpha] [Nonempty alpha]`
  and finite `ENNReal` factor values. The normalization primarily consumes
  finiteness of the parameter-independent factor, but the public contract
  retains both factor-finiteness conditions.
- All-prior converses use a finite nonempty parameter alphabet to construct a
  full-support prior.
- Real KL equality and contraction theorems use support inclusion to exclude
  `top`.
- Fano's exact and weak entropy forms require finite source and observation
  value alphabets but no cardinality lower bound. Error bounds that divide by
  `log |alpha|` require `2 <= Fintype.card alpha`; uniform-source statements
  use the existing `PMF.uniformOfFintype` contract and therefore expose
  `[Nonempty alpha]`.

These are intentional current contracts, not claims of maximal generality.

### Documentation gaps

- Theorem-level dependency data, a blueprint PDF, and optional equation-expanded
  documentation remain absent. Clean exact-commit source-link and remote
  capacity evidence belongs to the external candidate-validation record, not
  content baked into the candidate.
- A minimal contributor guide and beginner issue surface remain absent.

### Automation gaps

C9's structural retained-type checks preserve binders, assumptions and imports;
equal types do not establish unchanged definition bodies or mathematical meaning.
Current documentation fingerprints detect changed inputs, not semantic equivalence.
The [C9 handoff](handoffs/chunk-9.md) separates these permanent limits from required
final cumulative validation and the separately authorized publication route.

- No theorem-level blueprint pipeline. Full doc-gen is a manual release gate;
  remote capacity and exact-commit GitHub-source reproduction are external
  candidate-validation evidence.

Certificate search, coefficient solving, primitive autotagging, and external
certificate parsers are downstream application work, not LeanInfoTheory gaps.

## 12. Active Work

**[Development after v0.3.0] Chunk 4.1.2 (C43) intake.** Once C42 is integrated, C43 can use its single-letter mean on a channel joint. The checked row-sum identity isolates zero-mass inputs and supplies the rowwise lower bound for the least feasible distortion. C43 owns the endpoint calculation, invariance under changes to null channel rows, and attainment of minimum mutual information for a feasible budget. Later chunks retain the coding theorem and the shared concentration work. [C42 handoff](handoffs/chunk-42.md) · [Programme ledger](plans/post-v0.3-chunk-41-ledger.md)

**[Current] Historical checkpoint qualification.** C40 completed. The lead accepted separate C36.06, C37.07, C38.06 and C39.06 source comparisons for release preparation. Each checkpoint’s own complete clean-suite and hygiene run remains open. [Four dispositions](project-log.md#release-3-historical-checkpoint-decisions)

**[History] C40.03 coding through separation.** The one-shot bound, rate family, expurgation and source-induced reconstruction error were exercised together. The archived coding and separation inputs were subsequently recompiled in C40.05 and on the tagged release. [Qualification notes](plans/release-3-chunk-40-notes.md#c4005--clean-candidate-and-external-consumer)

**[History] C40.02 finite testing.** The standalone caller uses four testing and probability modules to check both attained TV losses, exact threshold calibration, shared tie randomization and singular atoms. The same input passed on the C40 candidate and the tagged release. [Finite-testing qualification](plans/release-3-chunk-40-notes.md#c4002--standalone-finite-testing)

**[History] C40.01 coverage and provenance.** The six-package ledger records the new and reused mathematics, its source conventions, focused imports and permanent consumers. The C39 handoff supplies the general-prior type-probability endpoint. [C39 handoff](handoffs/chunk-39.md) · [C40 ledger](plans/release-3-chunk-40-ledger.md)


**[Current] C38.06.** The selected cumulative step covers validation, canonical
reconciliation, remaining-work dispositions, a maintained C39 handoff and fresh
independent review of all seventeen criteria. C38.05's successful receipt is
`48ac467748bb373002fdbba4b9b534fd86caa6f06e271c550f9dc01640284045`;
admission/exact-F verification is verified C38.05 F `ccd27dc6b07fac07d9647beb9fd6bfb6e1d91391f058772238558d62f8326e42` with no source difference, then admitted only C38.06; original records in `.lit-review/setup/c38-06-20261118/`.
All five public contracts and required permanent consumers are already
implemented. A cumulative raw-ownership failure for PMF.iid.eq_1 in AEP/Bounds
required seven C38-only definitional proof-body corrections. Mathematical routes,
statements, public contracts, imports and acceptance policy are unchanged; AEP
and C36/C37 source are untouched. Corrected maintained reruns pass with actual source-bound receipts. Current cumulative evidence: `.lake/compatibility/c38-06-validation-20261118/index.json` (original commands, outputs, actors and source maps; the generated/static records are sealed before review capture). Fresh original review `c38c67f0b6c044aff0a5c5630554d31dc033d7fce7353d68af1a2f19ff7e0db3` marks the four selected criteria and
all seventeen chunk criteria SATISFIED without material findings; parent reconciliation
`b95f53aa4c31515e03695a491b0d2712d2657629a66dfbc2fa2abeb722ad930a` agrees. Final applicability and actual closure are governed by
`.lit-review/setup/c38-06-20261118/final-checks.json` and
`.lit-review/setup/c38-06-20261118/completion.json`. [Handoff](handoffs/chunk-38.md) · [Notes](plans/release-3-chunk-38-notes.md)
General-prior/KL work remains C39. C36/C37 mathematics is closed; C36, C37 and
C38 complete clean-checkpoint suite/hygiene obligations remain separate.

**[History] C38.05 checkpoint.** Admission selects BINARY, PURE, SPARSE, BOUNDARY and
CALLER only. The private consumer candidate covers exact classes/cardinalities,
own-law masses, both entropy bounds, the fixed-target biased and zero-symbol
comparisons, and public-only count/law transport with finite ENNReal recovery.
Focused/static and fresh compiled controls pass. Independent review satisfies
all five criteria without material findings; parent reconciliation agrees. Final
source qualification/private receipt govern scoped closure.
No supported declaration, import, simp or root growth is introduced. C38.06 is
not started: cumulative validation/fresh review, reconciliation, remaining-work
dispositions and the maintained C39 handoff retain that ownership. General-prior
and KL theorems remain C39. C36/C37 clean-checkpoint qualification remains
outstanding separately.
[Notes](plans/release-3-chunk-38-notes.md)

**[History] C37.07 — Cumulative method-of-types qualification.**
The maintained [C38 handoff](handoffs/chunk-37.md) gives all twenty public
signatures, focused imports, original-alphabet boundaries, source adaptations,
permanent callers and the seventeen-criterion matrix. Primary focused, static,
retained-compatibility, trust and documentation checks passed. Independent
cumulative review and final applicability are recorded privately; only the
actual completion receipt establishes closure. At that checkpoint, no clean C37
checkpoint, C38 implementation or publication was authorized. The subsequent
approved C38 plan and separately selected steps govern current C38 work. C36
and C37 clean-checkpoint qualifications remain outstanding separately.

**[History] C37.06 — Permanent word-type consumers.** Binary and sparse
words exercise labeled counts, coordinate orientation, empirical support and
both possible and impossible denominators. Empty and singleton alphabets are
covered. Private generic callers establish membership by counts and partition
arbitrary word weights. Cardinality and iid event mass use the same finset.
C37.07 supplies the cumulative qualification and maintained C38 handoff, with
actual acceptance determined by its private completion record.
[Permanent consumers](../LeanInfoTheory/Examples/WordType.lean) · [Step notes](plans/release-3-chunk-37-notes.md#c3706--permanent-consumers)

**[History] C37.05 — Exact denominator and round trips.** The empirical
conversion is an equivalence between count indices and laws with an exact
natural count witness. Its inverse recovers labeled numerators uniquely,
and both round trips preserve the supplied object. Equality of empirical
laws characterizes membership in the original finite type class.
[Approved criteria](plans/release-3-chunk-37.md#c3705--exact-denominator-and-round-trips)

**[History] C37.04 — Positive-length empirical laws.** A supplied type and
a proof of positive length determine a law on the original alphabet.
Its masses are the counts divided by the length, and its support is exactly
the positive-count symbols. The finite support and word forms follow
through the public interfaces.
[Approved criteria](plans/release-3-chunk-37.md#c3704--the-positive-length-empirical-pmf)

**[History] C37.03 — Permutations and type counts.** In the reordered word,
position `i` reads the symbol at old position `e i`. The counts and bundled
type agree with those of the original word. The type indices embed in `A → Fin (n + 1)`, giving
the polynomial bound on the number of distinct classes.
[Approved criteria](plans/release-3-chunk-37.md#c3703--position-permutations-and-number-of-classes)

**[History] C37.02 — Realization and partition.** A caller starting with a
function of total `n` can obtain a word with those labeled counts.
`mem_typeClass` identifies membership with equality of indices, and
`existsUnique_mem_typeClass` gives unique membership for every word.
[Approved criteria](plans/release-3-chunk-37.md#c3702--realization-and-partition)

**[History] C37.01 — Counts at every length.** The lead approved revision 2 and
selected its first step with review. The focused caller constructs a type
from an arbitrary natural count function and a proof of its total. The
step's private completion record establishes its review and closure status.
[Approved plan](plans/release-3-chunk-37.md#c3701--counts-at-every-length)

**[History] C36.06 — Cumulative candidate and handoff.**
The C36.06 private receipt identifies the final source and supervised closure.
The handoff records the primary-checkout checks and outstanding clean
qualification for this candidate.
[Qualification and review identities](handoffs/chunk-36.md#qualification-and-review-identities) ·
[Handoff to C37](handoffs/chunk-36.md#handoff-to-c37)

**[History] C36.05 — Permanent numerical consumers.**
The development example module uses the focused iid import to verify
the dyadic, biased, point-mass and joint-block code assignments. C36.06
owns cumulative qualification and the C37 handoff.
[Example module](../LeanInfoTheory/Examples/PrefixCodeLength.lean) · [Step notes](plans/release-3-chunk-36-notes.md#c3605--permanent-examples)

**[History] C36.04 — Per-symbol bounds for iid blocks.**
`optimalPrefixLength_iid_div_bounds` applies the scalar interval to
`PMF.iid p n`. Its focused owner imports the scalar optimum and the
finite-product entropy identity. C36.05 owns the permanent numerical
examples. [Approved C36 plan](plans/release-3-chunk-36.md) · [Step notes](plans/release-3-chunk-36-notes.md)

**[History] C36.03 — Scalar minimum and entropy bounds.**
`isLeast_optimalPrefixLength` supplies both an attaining encoder and a
comparison with every admissible mean. `optimalPrefixLength_bounds`
gives the scalar entropy interval for the positive-support source.
[Approved C36 plan](plans/release-3-chunk-36.md) · [Step notes](plans/release-3-chunk-36-notes.md)

**[History] C36.02 — Shannon witness on positive support.**
The scalar owner gives a feasible prefix encoder and certifies its
length at each label together with its strict mean bound. This feasible
cost bounds the search for a minimizing encoder in C36.03.
[Approved C36 plan](plans/release-3-chunk-36.md) · [Step notes](plans/release-3-chunk-36-notes.md)

**[History] C36.01 — Supported mean and converse.**
The scalar owner introduced the expected length and its lower bound for
every prefix encoder.
[Approved C36 plan](plans/release-3-chunk-36.md) · [Step notes](plans/release-3-chunk-36-notes.md)

**[History] C35.04 — Qualification and the variable-length coding handoff.**
The C35 handoff indexes all twelve acceptance criteria, the maintained
examples and the qualified incoming 878-signature baseline. The three
C35 declarations bring the total to 881 in 70 supported modules. C36 owns
expected length, minimum attainment, entropy bounds in bits and the iid
per-symbol result. [C35 handoff](handoffs/chunk-35.md) · [C36 scope](plans/release-3-chunk-map.md#c36-expected-length-and-the-variable-length-source-coding-theorem)

**[History] C35.03 — Permanent callers of the Kraft theorems (14 November 2026).**
The development examples import the focused prefix-code owner and finite PMF
support. They call realization directly on the point mass's support subtype.
The supported mathematical inventory remains 881 declarations in 70 modules.
[Permanent callers](../LeanInfoTheory/Examples/PrefixCode.lean)

**[History] C35.02 — Labeled Kraft realization (14 November 2026).**
The selected step constructs a prefix code on the given finite label type
from the real Kraft bound. The existence theorem exposes a pointwise length
equation. Its proof chooses an available leaf at each insertion into the
finite set of assigned labels. The concrete consumer suite belongs to C35.03.
[Approved step](plans/release-3-chunk-35.md#c3502--realize-admissible-lengths-on-their-original-labels) · [Step evidence](plans/release-3-chunk-35-notes.md#c3502--realization-of-prescribed-lengths)

**[History] C35.01 — Labeled Kraft necessity (14 November 2026).**
Revision 2 is approved. Only C35.01 was selected. The full-umbrella export
includes the labeled predicate and the real sum bound. Realization belongs to
C35.02. [Plan](plans/release-3-chunk-35.md) · [Evidence](plans/release-3-chunk-35-notes.md)

**[History] C34.04 — Separation package and C35 handoff (14 November 2026).**
C33 constructs one all-length family below capacity. C34 rules out vanishing
reconstruction error above capacity for every deterministic word encoder and
decoder, using the same error in both directions. Equality and a strong
converse remain outside the contract. The independent prefix-code package is
next in the release map. [Public contracts, examples and qualification](handoffs/chunk-34.md)

**[History] C34.03 — Examples for both separation directions (14 November 2026).**
The examples exercise a two-bit collision, a biased source on a constant-output
channel, and singleton and empty words. A separate two-import caller passes a
family constructed by C33 directly into the C34 converse and rules out any
vanishing-error pair above capacity. [Step notes](plans/release-3-chunk-34-notes.md)

**[History] C34.02 — Vanishing reconstruction error (14 November 2026).**
For every family of total encoders and reconstruction decoders, vanishing C33
block error implies `entropy p ≤ channelCapacity W`. Dividing the finite bound
on the positive-length tail makes the Fano overhead vanish. Combined with C33,
this gives achievability strictly below capacity and rules out vanishing error
strictly above it. These results leave equality and a strong converse undecided.
[Step notes](plans/release-3-chunk-34-notes.md)

**[History] C34.01 — Finite source–channel converse (14 November 2026).**
For any total encoder and reconstruction decoder, iid block entropy is at most
blocklength times channel capacity plus the weak Fano correction in C33's actual
block error. The proof uses the induced input distribution even when its coordinates
are dependent. The bound holds at length zero.
[Step notes](plans/release-3-chunk-34-notes.md)

**[History] C33.06 — Direct separation and the C34 handoff (14 November 2026).**
C33 supplies the arbitrary-map block error, the finite composition bound at the
source-induced prior, and one all-length family below capacity. The maintained
handoff identifies the joint law for Fano, its input/output projection for block
capacity and the comparison C34 still needs. It indexes all fifteen C33 criteria,
their consumers, and the cumulative checkpoint and review records.
[C34 handoff](handoffs/chunk-33.md) · [Step evidence](plans/release-3-chunk-33-notes.md)

**[History] C33.05 — Biased-source erasure example (14 November 2026).**
For a Boolean source with true mass 3/4 and a binary erasure channel with
erasure probability 1/8, capacity exceeds entropy by exactly
`(3/8) * Real.log (9/8)` nats. The example takes one pair of word maps from
the direct theorem and uses it for every positive error tolerance.
[Example and step evidence](plans/release-3-chunk-33-notes.md)

**[History] C33.04 — Direct lossless source–channel separation (14 November 2026).**
For a finite iid source and a finite memoryless channel with one use per
symbol, a strict entropy–capacity gap gives deterministic word encoders and
decoders whose reconstruction error tends to zero. The component budgets fit
eventually. The construction supplies total maps at all remaining lengths.
[Theorem and step evidence](plans/release-3-chunk-33-notes.md)

**[History] C33.03 — Collision and repair examples (14 November 2026).**
The two length-one examples exercise the finite composition bound on C32's
original four-label code. Concentrating the source on the never-decoded label
gives reconstruction error 1 and uniform channel error 1/4. For a many-to-one
compressor, a wrong channel decision repairs a source error with probability
3/8. The full reconstruction error is 1/8.
[Finite examples and step notes](plans/release-3-chunk-33-notes.md)

**[History] C33.02 — Finite composition error (14 November 2026).**
For source and channel codes at a common message budget, the new theorem
bounds reconstruction error by the source error plus channel error averaged
under the source encoder's image law. A restricted channel code also admits
the sharper maximum over its embedded original rows.
[Implementation and review](plans/release-3-chunk-33-notes.md)

**[History] C33.01 — Block reconstruction error (14 November 2026).**
The common block experiment and its focused law, projection and boundary
checks passed validation and independent review. The finite inequality, collision and repair
calculations, asymptotic family and biased-source caller have separate
steps in the [approved plan](plans/release-3-chunk-33.md).
[Validation and review status](plans/release-3-chunk-33-notes.md)

**[History] C32.06 — Cumulative qualification and C33 handoff (13 November 2026).**
C32.05's supported closure, original report/reconciliation and exact final
source, Git state and installed environment were verified before only Step 6
was admitted. All C32 mathematical endpoints are delivered: index-specific
row error and actual priors; total retained-label restriction; ceiling-half
selection and exact positive budgets; positive-length `log 2/n` rate loss;
and one full retained family with vanishing maximal error and the original
eventual rate floors. One exact-budget family is fixed before every sequence
of priors in the permanent C33-facing caller. Its rate guarantee stays on L.
The [maintained C33 handoff](handoffs/chunk-32.md) gives all sixteen public
names, focused imports, exact statements, collision/fallback and boundary
calculations, source adaptations, earlier finding dispositions and the full
fifteen-criterion matrix. C33 owns eventual budget fitting, exceptional short
lengths, the actual joint reconstruction inequality and biased-source test.
The supported surface is 873 names / 66 modules; all 857 C31 manifest records
remain, root 2/5/92 and reviewed simp 94 are unchanged. C32.06 adds no Lean
declaration, import, attribute, growth policy or pin. A targeted operational
proof rewrite removes an unused compiler-generated congruence-helper collision;
the theorem statement and mathematical argument are unchanged. Fresh cumulative gate
records, named compiled retention, exact separately authorized clean-checkpoint
qualification, original independent review, parent reconciliation and final
source applicability are bound by
`.lit-review/setup/c32-06-20261113/completion.json`. Source and checks are
validation ready; the supported private record alone establishes closure.
The main Desktop checkout and unrelated work are preserved. No release,
publication, or C33 plan/implementation is started by this closeout.
[Approved plan](plans/release-3-chunk-32.md)

**[History] C32.05 — Collision, boundary and C33 consumers (13 November 2026).**
C32.04's supported closure, original report/reconciliation and exact final
source, Git state and environment were checked before only Step 5 was admitted.
The permanent four-index collision consumer has uniform error 1/4 but error
one under the never-decoded index's point mass. The returned three-index
embedding has range {0,1,2}; its restricted code has maximal error zero.
The permuted odd-five fixture checks range {1,3,4} and count three, independent
of enumeration. Zero mean, singleton codes at any length and empty words are
covered, including the zero-length M=2 threshold tie. A length-one M=4,K=1
calculation rules out extending the half-budget rate guarantee to arbitrary K.
The C33-facing consumer opens one C31 witness, keeps its full retained
family and rate floors, and selects an exact-budget restricted family for
each fitting positive budget sequence before all priors. Its actual errors
are bounded by the full family's vanishing maxima for every prior sequence,
including pushforward laws and point masses on the same code at each length.
The rate guarantee remains on the full retained count L. C33 owns eventual
budget fitting, exceptional lengths and the joint reconstruction bound.
No public declaration or supported import changes: 873 names / 66 modules,
root 2/5/92, reviewed simp 94, policies and pins retained. The finite consumer
adds only CodingRate for the required rate counterexample. Strict focused,
static and fresh all-project axiom checks passed. The original independent
report satisfies all three criteria with no findings; parent reconciliation
accepts those assessments. Historical compiled compatibility retains its
C32.01 attribution. Only three Markdown review records change after R; all
Lean and generated source, policies and pins remain byte-identical. Final
static and exact R-to-F checks govern applicability. Scoped closure follows
`.lit-review/setup/c32-05-20261113/completion.json`. C32.06 retains cumulative
qualification and the maintained C33 handoff and is unselected.
[Approved plan](plans/release-3-chunk-32.md)

**[History] C32.04 — Rate loss and one expurgated family (13 November 2026).**
C32.03's actual closure, original clean report/reconciliation and exact final
source, Git state and environment were verified before only Step 4 was admitted.
The scalar rate lemma in `CodingRate` bounds the loss by `log 2/n` nats per
use for `n>0` and `M≤2L`, with positive retained budget derived from `M≥1`.
The new focused `OperationalExpurgation` owner takes one supplied family
and its error limit/rate-floor components. It selects full good-set codes
at every length, returns their exact range and restriction identities,
bounds each maximum by twice the original uniform error, and proves those
maxima vanish. One retained family serves every eventual rate tolerance.
The rate estimate applies at positive lengths to that full retained count;
the finite identities and error bound also hold at zero length.
The consumer opens one actual C31 witness and specializes two positive
tolerances on the same returned family. The owner imports only finite
expurgation and CodingRate; only the consumer adds OperationalCapacity.
The source inventory has grown from 871 to 873 names and 65 to 66 supported
modules. All 871 prior records are retained; root 2/5/92, reviewed simp 94,
all retained imports and pins are preserved. The new owner and full-umbrella
import follow the reviewed growth approval. Strict focused builds, static and
owner-only compiled signatures/targeted axioms passed. The bound independent
report satisfies both criteria without findings; parent reconciliation accepts
both assessments. Full historical compiled and whole-project axiom results
retain their C32.01 attribution, and cumulative clean qualification remains
C32.06. Actual evidence and scoped closure follow
`.lit-review/setup/c32-04-20261113/completion.json` when established.
C32.05 retains the numerical boundary fixtures and exact-budget/prior-sequence
caller and awaits selection. [Approved plan](plans/release-3-chunk-32.md)

**[History] C32.03 — Good-index counts and exact budgets (13 November 2026).**
C32.02's closure, original review/reconciliation and exact final source,
Git state and environment were verified before only Step 3 was admitted.
The finite owner counts the entire set of indices with row error at most
`2e`, obtaining `(M+1)/2` as a lower bound. At zero mean every row error
vanishes and all indices are good; ties at the threshold remain.
The exact-budget theorem returns an embedding whose range is precisely
that good set. For every fitting positive requested budget it selects one
restriction of the original code, then bounds its maximal error and its
actual error under every prior by `2e`. Consumers exercise arbitrary
budgets, the full retained count, budget one, point masses, odd counts and
zero mean. No positive-length hypothesis is used in these finite results.
The source inventory has grown from 869 to 871 supported names in the same
65 modules, with all 869 incoming source records retained. Root 2/5/92,
reviewed simp 94, imports and pins are unchanged. Focused builds, static,
compiled signatures and targeted axiom checks passed. The bound independent
report satisfies both criteria with no findings, and the parent accepts both
assessments after reconciliation. Complete historical compiled and whole-project
axiom results retain their C32.01 attribution; cumulative clean qualification
remains C32.06. Actual evidence and scoped closure follow
`.lit-review/setup/c32-03-20261113/completion.json` when established.
C32.04 retains the rate estimate and lengthwise transfer and awaits selection.
[Approved plan](plans/release-3-chunk-32.md)

**[History] C32.02 — Message restriction and total decoder transport (13 November 2026).**
C32.01's supported closure, original review/reconciliation and exact final
source were verified before the conditional instruction admitted only Step 2.
The focused owner now restricts along an embedding of retained indices and
takes an explicit retained fallback. Every formerly correct decision for a
retained index remains correct on every output, and each retained row error
can only decrease.
The consumer compares arbitrary-prior error with the old error under
`π.map i` and applies restriction twice. On the four-index collision code,
retaining old labels 0 and 3 gives uniform error 1/2 with new fallback 0
(old label 0) and zero with new fallback 1 (old label 3). The old four-label
uniform mean is 1/4. The supported surface is 869 names in the same 65
modules, with all 866 incoming source records retained.
The existing imports, root 2/5/92, reviewed simp 94 and pins are preserved.
Focused, static and new-signature/axiom checks passed. The independent report
satisfied both criteria; its sole fallback-index wording finding is resolved.
Full historical compiled and whole-project axiom checks retain their C32.01
attribution. Actual evidence, reconciliation and scoped closure follow
`.lit-review/setup/c32-02-20261113/completion.json` when established.
C32.03 retains counting and expurgation and awaits selection.
[Approved plan](plans/release-3-chunk-32.md)

**[History] C32.01 — Sent-index, arbitrary-prior and maximal error (13 November 2026).**
The lead approved revision 2 and selected only Step 1 with review. The focused
`Shannon.ChannelCodeExpurgation` owner defines each sent-index error using
its actual memoryless row and total decoder. Its arithmetic mean equals the
released uniform error. The arbitrary-prior quantity is the actual joint-law
Fano error, with weighted-sum, uniform and point-mass identities. A finite
maximum characterizes common row bounds and controls every prior on the
same code. The focused consumers cover generic probability ranges, repeated
codewords with unequal row errors, sparse priors and empty zero-length words.
The supported surface is 866 names in 65 modules, retaining all 857 C31 names. Root
2/5/92, reviewed simp 94 and dependency pins retain their C31 values.
Actual validation, original independent review, reconciliation and scoped
closure follow `.lit-review/setup/c32-01-20261113/completion.json` when
established. C32.02–06 retain decoder transport, expurgation, rates and C33
handoff. [Approved plan](plans/release-3-chunk-32.md)

**[History] C31.05 — Cumulative qualification and C32 handoff (12 November 2026).**
C31.04's closure, original clean review and exact final source were verified
before only the final C31 step was admitted. The five supported declarations
supply the one-family predicate, singleton zero witness, strict-subcapacity
direct theorem, same-family converse and least-upper-bound characterization.
The permanent conditional C32 caller retains one witness before any proposed
budget and tolerance, then transfers its rate floor under a log 2/n loss using
delta/2. It constructs no retained code or error guarantee. The
[maintained handoff](handoffs/chunk-31.md) and
[thirteen-criterion matrix](plans/release-3-chunk-31-notes.md#complete-cumulative-criterion-matrix)
record exact interfaces, consumers, source adaptations and C32 responsibilities.
The supported surface stays 857 declarations / 64 modules, with root 2/5/92,
reviewed simp 94 and pins preserved. Actual fresh cumulative validation,
separately authorized matched clean-checkpoint qualification, original review,
reconciliation, helper restoration and exact-source closure follow
`.lit-review/setup/c31-05-20261112/completion.json` when established. Readiness
alone establishes no closure. C32 remains unstarted. [Approved plan](plans/release-3-chunk-31.md)

**[History] C31.04 — Positive and zero-capacity channel consumers (12 November 2026).**
C31.03's closure, reconciled review and exact final source were verified before
only Step 4 was admitted. The permanent OperationalCapacity consumer now uses
the half-erasure binary channel at capacity log 2 / 2 nats per use. It proves
the positive rate log 2 / 4 achievable and specializes the least-upper-bound
statement to the computed value. For any constant output row on nonempty finite
input and finite output, it proves the achievable-rate set exactly {0}. The
singleton theorem supplies zero when strict subcapacity has no nonnegative target.
Only the development consumer adds StandardChannelCapacity as a direct import.
The supported surface remains 857 declarations in 64 modules, with producer,
root and simp boundaries preserved. Actual validation, original independent
review, reconciliation and scoped closure follow
`.lit-review/setup/c31-04-20261112/completion.json` when established.
C31.05 retains cumulative qualification and the maintained C32 handoff and has
not started. [Approved plan](plans/release-3-chunk-31.md) ·
[Step notes](plans/release-3-chunk-31-notes.md)

**[History] C31.03 — Operational capacity is the least upper bound (12 November 2026).**
C31.02's closure and exact final source were verified before admission.
The new converse applies C23 to the same positive-budget family witnessing
IsAchievableRate and intersects its rate cap with the witness's lower tail.
The least-upper-bound theorem combines this converse, strict-subcapacity
achievability and the zero-rate family. Every other upper bound is nonnegative,
and a smaller one would have an achievable midpoint above it. The same
operational predicate serves both directions, including zero-capacity leastness.
Focused consumers exercise arbitrary families and both IsLUB projections,
also specialized at capacity zero. The supported surface is 857 declarations
in 64 modules, with the root/import/simp boundaries preserved.
Actual validation, original independent review, reconciliation and closure
follow `.lit-review/setup/c31-03-20261112/completion.json` when established.
C31.04–05 retain the concrete channel tests and cumulative C32 handoff.
[Approved plan](plans/release-3-chunk-31.md) ·
[Step notes](plans/release-3-chunk-31-notes.md)



**[History] C31.02 — One subcapacity code family (12 November 2026).**
C31.01's closure and exact final source were verified before this step.
The strict-subcapacity theorem fixes one attaining input law, one intermediate
slope, and one rounded-budget code per natural length. C28 controls the literal
miss; the ceiling bounds the competing term by exp(-n*(s-R)). Both vanish.
The same selected family has the released lower rate bound for every positive
length and hence every positive operational tolerance. A focused generic
consumer extracts that family and both obligations. Expected supported growth
is 854 to 855 names in 64 modules, with root and simp boundaries preserved.
Actual checks, original independent review, reconciliation and scoped closure
follow `.lit-review/setup/c31-02-20261112/completion.json` when established.
C31.03 owns the converse and least-upper-bound theorem.
[Approved plan](plans/release-3-chunk-31.md) ·
[Step notes](plans/release-3-chunk-31-notes.md)



**[History] C31.01 — Operational rate definition and zero witness.**
The lead approved revision 2 and selected its first step. The source and
permanent consumers deliver the planned family quantifiers, singleton witness
and alternating-rate check. The original independent review assesses all three
criteria as satisfied. Its editorial reference-pointer correction and current
status reconciliation are applied before final capture. Passing validation and
the deliberately bounded trust coverage retain their exact actors and sources
in the private records. Completion follows
`.lit-review/setup/c31-01-20261112/completion.json` when established.
C31.02–05 remain unstarted. Their earlier conditional requests were processed
while Step 1 was open and were skipped.
[Approved plan](plans/release-3-chunk-31.md) ·
[Implementation notes](plans/release-3-chunk-31-notes.md)


**[History] Only C29.05 was selected.** The actual C29.04 closure and complete
final source, reconciliation and environment were verified before admission.
The six mathematical endpoints remain unchanged. This step maintains the
[C30 handoff](handoffs/chunk-29.md), reconciles canonical context and the complete
criterion matrix, and qualifies cumulative checks and independent review.
The full development suite needs its separately authorized, clean, byte-and-pin-
matched candidate and repeats after amendments. Preparation does not establish
that gate or a review verdict. The Section 0 private completion record determines
scoped completion. C30's one-shot bound/extraction and C31's channel achievability
remain later selections; no publication or expensive API-doc gate is inferred.

**[History] C24 closeout snapshot:** See the [C24 handoff](handoffs/chunk-24.md) and
Section 0 for the selected final qualification step. Earlier dated rows retain
their original source-bound evidence. Standing naming, import, simp, trust and
source-adaptation duties remain active; optional theorem, alias and blueprint
work is not made complete by cumulative qualification. The actual
`.lit-review/setup/c24-09-completion-20261028.json` alone establishes final C24 acceptance when present.

### Historical C23.06 readiness snapshot — 2026-10-25

Only Step 6 is selected after actual Step 5 closure and all 291 predecessor entries
were checked. The [C23 handoff](handoffs/chunk-23.md), exact 21-criterion matrix
and canonical links are prepared for the checkpoint/API proposal. Separate approval is required
for the exact local checkpoint, bounded amendments/full clean reruns, reuse of the
existing validation checkout and the current two-pass API gate. No such action
has been approved or run. All 36 rendered inspections, contextual self-review/
reassessment and fresh original cumulative review of the complete matrix
remain pending, followed by substantive reconciliation and final applicability/
capture/closure. Earlier findings/dispositions retain their actual source limits.
C24 and publication remain unselected.

### Historical C23.05 qualification wording before supported closure — 2026-10-25

Only Step 5 with review is admitted after actual C23.04 closure and exact checks
of all 291 predecessor entries. The selected three criteria cover standard
capacities, complete same-code/same-channel interfaces and API reconciliation.
Finite consumer03, actual alternating-family composition02, the eight-target
build, focused/full contract probes, generation/static validation and all nine
documentation examples and full maintained trust passed. The original independent
report is valid; all three criteria are satisfied without findings, and parent
core/substantive reconciliation is complete. No production growth or concrete
alias/helper pressure arose. Fresh final static validation, applicability and
capture remain required; supported closure depends only on the actual C23.05
completion record when present.
All earlier adversarial and boundary fixtures remain; the optional extra finite-
prefix fixture stays deferred. C23.06 cumulative clean/API qualification and C24
are unselected. Plan/notes retain the parent-owned detailed workflow evidence.

### Historical C23.04 qualification wording before supported closure — 2026-10-25

C23.01–C23.03 and their review processes are closed by their actual records.
Only C23.04 was admitted after predecessor closure and all 291 final-source/
environment entries were checked. Its four public obstruction theorems and both
actual separating families have passed maintained focused/aggregate builds,
focused/full signatures and allowed axioms/owners, legacy unit/rate ownership,
generation/static checks and all nine documentation examples. Initial index-
inference and consumer simplification/tactic-warning failures were corrected
and retained separately from passing credit. Full maintained trust passed.
The accepted original independent report satisfied all three criteria with no
findings and all ten reviewer evidence records passed. Core and substantive
parent reconciliation is complete; no mathematical/API correction is selected.
Fresh final static/applicability checks are still required before final capture,
and supported closure depends only on the actual completion record when present. C23.05 onward and C24 remain unselected;
clean-checkpoint, API-documentation and publication boundaries remain separate.

### Historical C23.03 qualification wording before supported closure — 2026-10-25

C23.01–C23.02 and their reviews are closed by actual private completion chains.
The lead conditionally requested exactly Step 3 with review; predecessor closure
and all 289 final-source/environment entries were verified before admission.
The two public tolerance/real-limsup endpoints, private derived bound and actual
singleton/alternating-family consumers have passed maintained builds and focused
signature/axiom/owner checks. Both public signatures passed through the full
Shannon umbrella, including new and legacy rate/unit ownership checks.
Static/generated validation and all five README/four guide examples passed.
Full maintained trust passed. The accepted original independent report assessed
all four criteria as satisfied with no findings, and substantive parent
reconciliation is complete. No mathematical correction is selected. Final fresh
static validation and documentation/source applicability are still required
before final capture; supported closure depends on the actual private completion
record when it exists. The optional prefix-mutation
fixture is deferred absent proof pressure. C23.04–C23.06 and C24 remain unselected;
clean-checkpoint and expensive API-doc milestones keep their separate authority.

### Historical C23.02 qualification wording before supported closure — 2026-10-24

C23.01 and its review process are closed by the actual completion record in
Section 0. The lead conditionally requested Step 2 with review; the parent
verified predecessor closure/source applicability before admitting only C23.02.
Its seven finite contracts and correlated/error-boundary consumers have passed
maintained producer/consumer and Shannon/Examples aggregate builds, focused and
umbrella signature/axiom probes, static/generated checks and all five README/four
guide examples. Full maintained trust passed, and the accepted original
independent review assessed all four criteria as satisfied with no findings.
The parent completed substantive reconciliation. Final documentation
applicability and supported C23.02 closure remain conditional on the actual
completion record; this text does not establish closure. C23.03–C23.06 and C24 are unselected. Cumulative clean/API qualification
keeps its separately authorized C23.06 boundary; publication remains separate.

### Historical C23.01 qualification wording before supported closure — 2026-10-24

Only C23.01 is selected under the accepted six-step revision-2 plan. The model,
actual-law and error/boundary source and private consumer have passed initial
focused/aggregate, static/documentation/signature and compiled compatibility
checks. The full trust sequence continues alongside read-only independent review
of the fixed source. The suite subsequently passed, and the original report
assessed all four criteria as satisfied with one optional map-status finding.
The parent corrects that status before final capture; final applicability and
closure use the actual private completion chain. The parent may make
justified in-scope proof/plan adjustments with recorded reasons. C23.02–C23.06
and C24 are unselected; cumulative clean/API qualification remains C23.06 under
its separate action approvals. Section 0 records the actual C22 closure.

### Historical C22.08 milestone wording before supported closure — 2026-10-24

C22.01–C22.07 and their reviews are closed by actual source-bound records.
Only C22.08 is selected. The maintained [C22 handoff](handoffs/chunk-22.md) records the
26 public additions, four owners, permanent consumers, source adaptations and
C23's two arbitrary-input bounds. Inventory remains 775 declarations in 54
owners, with 92 root exports and 94 reviewed simp names.

The lead separately approved the exact 26-path local checkpoint, bounded
review/evidence amendments, reuse of the inspected validation checkout and
the current two-pass API-documentation milestone. The full maintained clean
routine passed on the initial scoped checkpoint. The actual API gate completed
both build/check passes with reviewed Zig 0.16.0 and local file links; all 26
rendered signatures, hypotheses, docstrings, owners and source links were read.
Private C22.08 records retain actual commands, outputs, source/configuration/
dependency identities and any failed attempts separately. These are cached
local validations, not cold builds or publication.

The checkpoint excludes unrelated intake files and the pre-C22 relocation-log
entry, preserving their working bytes. Every necessary amendment requires the
entire clean routine again and renewed API applicability. The cumulative review
request must bind the current qualified candidate, not merely these earlier
milestone results. The raw consumer's synopsis correction changes no proof,
declaration or import; the current checks cover its changed file bytes.

Qualification and readiness evidence is prepared on the recorded inputs.
Actual source-bound independent review of all 26 criteria, substantive
reconciliation of every report and finding, final applicability and closure
are established only by `.lit-review/setup/c22-08-completion-20261024.json`
and its linked actual evidence. This wording asserts no future review result
or closure. Every amended checkpoint requires the full clean rerun and renewed
API applicability before qualification. C23 has not started, operational
capacity equality is outside C22, and release qualification remains after C24.
No push or publication is authorized.

### Historical C22.07 bits and C23 interface; subsequently closed, 2026-10-24

C22.07's focused producer/consumer and aggregate build, all 26 public
signature/axiom probes through focused imports and the full Shannon umbrella,
documentation-example checks, static/generated checks and the full compiled
compatibility/trust audit passed on the repaired recorded inputs. The fresh
original independent review assessed all three criteria as satisfied with no
findings on that repaired source; the parent
reconciled those assessments against source and evidence. Current inventory
is 775 declarations in 54 owners, with 92 root exports and 94 reviewed simp
names preserved. Failed implementation attempts remain separate from the
corrected source checks and successful maintained builds.
This is validation-ready status. Final source applicability and scoped closure
are established only by `.lit-review/setup/c22-07-completion-20261024.json`
when present, including fresh final static/scope checks and exact R-to-F
comparison. C22.08 has not started and retains the cumulative clean routine
and separately authorized current two-pass API-documentation qualification
and maintained handoff. C23 has not started. See C22 notes sections 21–22.

### Historical C22.06 binary erasure channel; subsequently closed, 2026-10-24

C22.06's six-target producer/consumer and aggregate build, focused and
umbrella public signatures/axioms, all nine documentation examples, static/generated
checks and the full compiled compatibility/trust audit passed on recorded inputs.
The original independent review assessed all three criteria as satisfied with
no findings; the parent reconciled those assessments against source and evidence.
Current inventory is 771 declarations in 54 owners, with 92 root exports and
94 reviewed simp names preserved. Failed and inconclusive implementation attempts
remain separate from the corrected source checks and successful final builds.
This is validation-ready status. Final source applicability and scoped closure
are established only by `.lit-review/setup/c22-06-completion-20261024.json`
when present, including fresh final static/scope checks and exact R-to-F
comparison. C22.07 onward has not started. C22.08 retains cumulative clean and
current two-pass API-documentation qualification. See C22 notes sections 19–20.

### Historical C22.05 binary symmetric channel; subsequently closed, 2026-10-24

C22.05's six-target producer/consumer and aggregate build, focused and
umbrella public signatures/axioms, all nine documentation examples, static/generated
checks and the full compiled compatibility/trust audit passed on recorded inputs.
The original independent review assessed all three criteria as satisfied with
no findings; the parent reconciled those assessments against source and evidence.
Current inventory is 768 declarations in 54 owners, with 92 root exports and
94 reviewed simp names preserved. Failed and stalled implementation probes
remain separate from the corrected source checks and successful final builds.
This is validation-ready status. Final source applicability and scoped closure
are established only by `.lit-review/setup/c22-05-completion-20261024.json`
when present, including fresh final static/scope checks and exact R-to-F
comparison. C22.06 onward has not started. C22.08 retains cumulative clean and
current two-pass API-documentation qualification. See C22 notes sections 17–18.

### Historical C22.04 noiseless and input-independent capacity; subsequently closed, 2026-10-24

C22.04's final four-target producer/consumer and aggregate build, focused and
umbrella signature/axiom probes, all nine documentation examples, static/generated
checks and the full compiled compatibility/trust audit passed on their recorded
inputs. Independent review assessed all three selected criteria as satisfied with
no findings; the parent reconciled those assessments against source and evidence.
Current inventory is 764 declarations in 53 owners. The compiled audit confirms
the preserved 92 root exports and 94 reviewed simp names. The failed consumer
invocation, corrected probe and subsequent source builds remain separate records;
the parent proof refinement retains its own passing build evidence.
This is validation-ready status. Final source applicability and scoped closure
are established only by `.lit-review/setup/c22-04-completion-20261024.json`
when present, including fresh final static/scope checks and exact R-to-F
comparison. C22.05 onward has not started. C22.08 retains the separate cumulative
clean and current API-documentation milestone. See C22 notes sections 15–16.

### Historical C22.03 product capacity; subsequently closed, 2026-10-24

C22.03's four-target producer/consumer and aggregate build, early focused and
umbrella signature/axiom probes, all nine documentation examples, static/generated
checks and the full compiled compatibility/trust audit passed on their recorded
inputs. Independent review assessed all four selected criteria as satisfied with
no findings; the parent reconciled those assessments against source and evidence.
Current inventory is 762 declarations in 52 owners. The compiled audit confirms
the preserved 92 root exports and 94 reviewed simp names. Earlier failed attempts
and successful corrections remain separate records.
This is validation-ready status. Final source applicability and scoped closure
are established only by `.lit-review/setup/c22-03-completion-20261024.json`
when present, including fresh final static/scope checks and exact R-to-F
comparison. C22.04 onward has not started. C22.08 retains the separate cumulative
clean and current API-documentation milestone. See C22 notes sections 13–14.

### Historical C22.02 relabeling and postprocessing; subsequently closed, 2026-10-24

Only C22.02 with review is selected. The three exports and permanent consumers
passed selected-step validation and independent review. Actual closure belongs
to the completion record in Section 0; C22 notes sections 11–12 retain evidence. C22.03
onward has not started; C22.08 retains cumulative clean/API qualification.

### Historical C22.01 capacity-core snapshot; subsequently closed, 2026-10-24

Only C22.01 with review is selected under approved revision 2. Its seven public
core declarations and private domain consumers passed selected-step validation and
independent review. Actual closure belongs to the completion record. Sections 0 and
16 and the C22 notes own current status. C21 is closed; later C22 steps are not
selected.

### Historical C21.05 qualification snapshot; closed by its original completion chain, 2026-10-23

C21.01--C21.04 and their reviews are closed. Only C21.05 with review is
selected. The separately authorized initial checkpoint `463021c1493dd2b28e0730dc64fbace3fd29a67a` passed the complete maintained clean routine. Both actual local API build/check passes and the parent inspection of all four new elaborated declarations passed on their recorded inputs. That initial candidate is validation-ready. Final candidate qualification, readiness, cumulative acceptance and closure are established only by `.lit-review/setup/c21-05-completion-20261023.json` and its linked actual current-candidate validation/API applicability, genuine original independent report, complete seventeen-criterion matrix, substantive parent reconciliation and final-source qualification. This wording asserts no future PASS or closure. Every amended checkpoint, including the evidence updates here, requires the complete clean rerun and renewed API applicability before qualification; these initial results do not qualify later writes automatically. The final checkpoint identity belongs in that actual evidence chain, not in a prediction of a commit containing this text.
See Section 0 and the [maintained C21 handoff](handoffs/chunk-21.md).

### Historical C21.04 final candidate snapshot; subsequently completed by its private record, 2026-10-23

C21.01--C21.03 are closed by their source-bound completion records. Only C21.04
with review is selected. The existing owner adds the operational `IsGLB`
threshold; generated inventory is 749 in 50 owners. Validation:
C21.04 producer and four-target consumer/aggregate builds, all nine documentation examples, static/scope checks and compiled compatibility/trust qualification passed on their recorded inputs. The candidate is validation ready; final-source qualification and applicability require their actual evidence. Review: The original independent C21.04 report is accepted and reconciled, with all four criteria satisfied. Closure remains subject to the actual private completion record and its linked source-bound certificate. Consumer status:
Compiled private consumers assemble all four endpoints for one source, prove biased sparse compression with support cardinality two and 0<H<R<log 2 using one actual family, and cover explicit pure/singleton codes plus a genuinely changed finite prefix with scalar limit and eventual-cap preservation.

No C21.04 closure is claimed here; it requires its actual private completion
record. C21.05 and publication remain unselected. Full clean/current API
qualification and cumulative review remain C21.05.

### Historical C21.03 final candidate snapshot; subsequently completed by its private record, 2026-10-23

C21.01--C21.02 are closed by their source-bound completion records. Only C21.03
with review is selected; it adds the arbitrary-rate necessary converse in the
existing owner. Generated inventory is 748 in 50 owners.
Validation: C21.03 producer and four-target consumer/aggregate builds, all nine documentation examples, static/scope checks and compiled compatibility/trust qualification passed on their recorded inputs. The candidate is validation ready; final-source qualification and applicability require their actual evidence. Review: The original independent C21.03 report is accepted and reconciled, with all three criteria satisfied. Closure remains subject to the actual private completion record and its linked source-bound certificate.
Consumer status: Compiled private fair-source families cover exact recovery with zero error and unbounded oscillating rates plus a persistent bounded branch, and intermittent low rates with one fixed positive gap, no eventual below-entropy cap and nonvanishing error derived through the public general converse. Closure requires its private completion
record. C21.04--C21.05 and publication remain unselected.

### Historical C21.02 final candidate snapshot; subsequently completed by its private record, 2026-10-23

C21.01 is closed. The fresh request selects only C21.02 with review. Strong-converse
source is present in the existing owner; generated inventory is 747 in 50 owners.
Validation: Initial focused builds, static checks, all nine documentation examples and compiled compatibility/trust checks passed on their recorded inputs. The candidate is validation ready; final-source qualification and applicability require their actual evidence. Review: The original independent report is accepted and reconciled, with all three C21.02 criteria satisfied. Closure remains subject to the private completion record and its linked source-bound certificate.
Closure requires its actual private completion record. C21.03--C21.05 and
publication remain unselected; Section 0 and the C21 notes retain actual evidence.

### Historical C21.01 final candidate snapshot; subsequently closed, 2026-10-23

Only Step 1 with review is selected under the approved C21 revision-2 plan.
The focused owner, private consumers, umbrella imports and current policy are
present; source generation confirms 746 declarations in 50 owners. Initial
focused, static, documentation and compiled compatibility/trust checks passed.
Independent review is reconciled and the candidate is validation ready; closure
is subject to the private completion record. No formal revised
PLAN review is claimed. Sections 0 and 16 and the [C21 notes](plans/post-release-chunk-21-notes.md)
record authority and actual evidence. Later steps and publication are unselected.

### Historical C20.05 provisional qualification and handoff snapshot, 2026-10-23

C20.01--C20.04 and their reviews are complete by their private source-bound
records. Step 5 was admitted after verifying Step 4's three satisfied criteria,
accepted and reconciled original report, passing final evidence and exact final
source applicability. C20.05 adds no mathematical endpoint.

The finite package contains 24 additions: the generic Fano event bridge, twelve
SourceCoding declarations and eleven CodingRate declarations. Inventory is 745
in 49 supported owners; root exports remain 92 and reviewed simp names 94.
The maintained [C20 handoff](handoffs/chunk-20.md) records the actual interfaces,
three permanent consumer owners, source adaptations and C21/C23 boundaries.

The separately authorized local API-documentation milestone passed both actual
build/check passes with reviewed Zig 0.16.0 and local file source links. All 24
new declarations' elaborated signatures, hypotheses, docstrings, owners and
source links were inspected against source. This is warm/incremental output,
not a cold build or publication. Exact identities, any failures and applicability
are retained in the [C20 notes](plans/post-release-chunk-20-notes.md#15-c2005-cumulative-qualification-and-handoff).

The lead approved the prepared 24-path local checkpoint, necessary same-scope
C20.05 amendments and reuse of the existing detached validation checkout.
Initial checkpoint `940e5e76a1f35e3f67bf131b004b3b056f9024ea` passed the complete
maintained routine. API evidence remains applicable, with only the maintained
frozen-manifest CRLF/LF correspondence between checkouts. Each amended candidate
requires a complete clean rerun and fresh applicability checks, retained privately.
C20.05 is validation-ready; cumulative review, reconciliation and final closure
are established only by their actual source-bound records. Closure is established only by
`.lit-review/setup/c20-05-completion-20261023.json`, when present, and its linked
source-bound certificate. C21 and publication remain unselected.

### Historical C20.04 operational and C19 integration consumers, 2026-10-23.

Only C20.04 is selected after verified Step 3 closure and exact source
applicability. The [approved plan](plans/post-release-chunk-20.md) and
[notes](plans/post-release-chunk-20-notes.md#14-c2004-operational-and-c19-integration-consumers)
record the finite consumers, dependent-family composition and qualification.
Closure belongs to the private Step 4 completion record named in Section 0.
C20.05, C21 and publication remain unselected.

### Historical C20.03 rates and binary representation, 2026-10-23

Only C20.03 is selected after verified Step 2 closure and exact source
applicability. The [approved plan](plans/post-release-chunk-20.md) and
[notes](plans/post-release-chunk-20-notes.md#13-c2003-implementation-and-qualification)
record the scalar endpoints, actual binary transport, private boundary consumers
and qualification limits. Closure belongs to the private Step 3 completion
record named in Section 0. C20.04--C20.05, C21 and publication remain unselected.

### Historical C20.02 arbitrary-law one-shot bounds, 2026-10-22

Only C20.02 is selected. C20.01 closure and exact predecessor applicability
were verified before its conditional admission. The [approved plan](plans/post-release-chunk-20.md)
and [notes](plans/post-release-chunk-20-notes.md#12-c2002-implementation-and-qualification)
record the three public endpoints, permanent consumers, evidence and limits.
Current closure belongs to the private C20.02 completion record named in
Section 0. C20.03--C20.05, C21 and publication are unselected.

### Historical C20.01 deterministic source-code foundations, 2026-10-22

Only C20.01 is selected under the [approved C20 plan](plans/post-release-chunk-20.md).
The focused owner, generic Fano bridge and permanent construction/counting
consumers are described in Section 0 and the [C20 notes](plans/post-release-chunk-20-notes.md).
Review and exact closure remain attributable to the private completion record.
C20.02--C20.05, C21 and publication are not selected.

### C19.05 initial qualification and maintained handoff, 2026-10-20

C19.01--C19.04 and their reviews are complete by actual private records. C19.05
was admitted after exact predecessor closure/source verification and adds no
mathematical endpoint. Its maintained C20/C21 handoff records all eight public
declarations, permanent consumers and the sixteen approved criteria. Inventory
remains 721 declarations in 47 owners, with 92 root exports and 94 reviewed simp names.

The lead approved the exact 23-path local checkpoint, necessary C19.05-only
amendments, reuse of the existing detached validation checkout, and the separate
actual two-pass local API-documentation milestone.

Initial checkpoint `66b65b9e14af0d10cd127b66ad1f3d16f8cea3fd` passed the complete
`python scripts/validate_release.py` routine in the clean validation checkout.
API01 remains **FAIL**: its first build completed (6361 jobs), but the semantic
check found the new AEP and TypicalSet HTML pages missing after cached final
HTML replay. The parent preserved and moved only the final HTML marker and its
`.trace`/`.hash` companions; source, pins, checkers and Git identity were unchanged.
This bounded generated-cache recovery is not passing API evidence.

The parent reran `python scripts/validate_release.py api-docs` as API02 in the
primary checkout in file mode, using reviewed Zig 0.16.0. Both actual build/check
passes of API02 succeeded. The parent inspected all eight new declarations' actual
signatures, hypotheses, docstrings, owners and local source links, and verified
API-source correspondence to that clean checkpoint. These are warm/incremental
executions and local output, with no cold-build or publication claim.
Clean correspondence is byte-identical for 109/110 API inputs and 102/103 validation
inputs. The sole `docs/v0.1-public-api.json` difference is the existing maintained
LF/CRLF two-hash allowance: uniform CRLF-to-LF bytes and parsed values agree, and
the clean file equals the requested Git blob. Primary API02 inputs are unchanged.
Later applicability checks retain that explicit correspondence, configuration, dependencies and
the two owner pages; whole-tree validity is reused from completed API02 and its
original wrapper check, without claiming a fresh whole-tree rehash.

These are initial qualification facts. Any amended checkpoint requires the complete
clean rerun and exact API-evidence applicability assessment. The fresh all-sixteen-
criterion review, original-report reconciliation, final validation and F capture
are established only by their actual source-bound records. Final closure depends on
`.lit-review/setup/c19-05-completion-20261020.json`, when present, and its linked completion chain;
this prose asserts no future gate, review result or closure. C20--C24 and publication
remain unselected.

See the [C19 handoff](handoffs/chunk-19.md) for contracts and evidence limits.

### Historical C19.04 typical-set cardinalities, 2026-10-20

**[History] C19.04 typical-set cardinalities independently reviewed, 2026-10-20.**
C19.01--C19.03 and their reviews are complete by actual private records.
Step 4 was admitted after checking C19.03's closure, four satisfied criteria,
reconciled report and all 265 exact final-source entries/environment/Git identity.
The finite `Shannon.TypicalSet` owner adds `card_weakTypicalSet_le` and
`prob_mul_exp_le_card_weakTypicalSet`. Both apply to every natural length and
real width, without full-support or positive-entropy assumptions. The lower
bound retains the actual real outer-measure probability of the same strict
supported typical set. Zero-length and nonpositive-width cases remain empty.
Finite consumers instantiate the bounds at those boundaries and at pure laws
and binary strict bands; the positive-width empty example also disproves the
lower bound with its probability factor omitted.
One private `Examples.AEP.typical_inputs` consumer assembles complement
convergence, atom/cardinality upper bounds and the natural message-budget
conversion for the same set and real probability representation. Exponential
positivity derives `1 <= M`, and `Fintype.card (Fin M) = M` is explicit.
Another private consumer derives the eventual lower bound for independent
positive epsilon and delta, with no delta-below-one hypothesis.
Inventory is 721 declarations in 47 owners; root exports remain 92 and reviewed
simp names remain 94. Imports and the normative plan are unchanged.
Focused producer/consumer/aggregate, documentation and full compiled trust
checks passed. The persistent independent STEP review reported no findings and
assessed all three criteria SATISFIED; its original report is explicitly reconciled.
Final qualification checks factual prose and exact applicability of the unchanged
compiled inputs. Completion is established only by
`.lit-review/setup/c19-04-completion-20261020.json` when present.
See the [C19 notes](plans/post-release-chunk-19-notes.md#14-c1904-cardinality-bounds-and-downstream-inputs--2026-10-20)
for evidence and limits. C19.05 clean/API-documentation qualification and the
maintained handoff remain unselected; no coding or integer-rounding result is added.

### Historical C19.03 weak typicality, 2026-10-20

**[History] C19.03 weak typicality independently reviewed, 2026-10-20.**
Step 3 was admitted after verifying C19.02's actual closure, satisfied criteria,
reconciled review and all 263 exact final-source entries/environment/Git identity.
The finite `Shannon.TypicalSet` owner supplies `weakTypicalSet`,
`mem_weakTypicalSet` and `weakTypicalSet_mass_bounds`. Membership requires
positive blocklength, actual iid support and strict normalized deviation.
Zero length and nonpositive widths give an empty set; impossible words remain
excluded at any width. The two Real exponential atom bounds use nats and need
neither full support nor positive entropy. The finite owner does not import AEP.
The semantic AEP owner supplies `tendsto_prob_weakTypicalSet`: typical probability
tends to one for every positive width. Its private support-intersection bridge
proves complement/deviation equality in probability at positive lengths.
Examples.AEP derives complement convergence through supported interfaces.
Finite examples cover pure/singleton, sparse supported/impossible, zero/one
lengths and nonpositive widths, including the binary positive-width empty set
and exact probability-2/3 strict-boundary cases. Inventory is 719 declarations
in 47 owners; root exports remain 92 and reviewed simp names remain 94.
Focused producer/consumer/aggregate, documentation and compiled trust checks
passed. The persistent independent STEP review reported no findings and assessed
all four criteria SATISFIED; the original report is explicitly reconciled.
Final qualification reuses the exact unchanged compiled inputs and checks final
factual prose. Completion is established only by
`.lit-review/setup/c19-03-completion-20261020.json` when present.
See the [C19 notes](plans/post-release-chunk-19-notes.md#13-c1903-weak-typicality--2026-10-20)
for the proof route, evidence and limits. Cardinality bounds and later steps
remain unselected; the clean checkpoint and API-documentation milestone belong
to C19.05.

### Historical C19.02 numerical finite-iid AEP, 2026-10-19

**[History] C19.02 numerical AEP independently reviewed, 2026-10-19.**
The fresh Step 2 request followed successful C19.01 closure. Its completion
record and all 263 captured entries were verified before admission; the earlier
skipped request remains historical. The focused `Shannon.SemanticBridge.AEP`
owner now exports `tendsto_selfInfo_iid_deviation` alongside supported block
additivity. For every finite PMF and positive epsilon, the exact real probability
of normalized self-information deviation at least epsilon tends to zero.
The private Chebyshev bound requires positive length and uses the compiled
support/AE, moment and finite-event bridges. No measurable-space or full-support
hypotheses are added to the public endpoint. Permanent consumers use nonuniform
and sparse sources and check exact deterministic zero deviation; the private
producer fixture checks positive second moment and actual block variance at
length two. Inventory is 715 declarations in 46 owners, with 92 root exports
and 94 reviewed simp names unchanged. Focused producer/consumer/aggregate,
documentation and compiled trust qualification passed. The persistent
independent STEP review reported no findings and assessed all three criteria
SATISFIED; its original report is explicitly reconciled. Final qualification
reuses the exact unchanged compiled inputs and checks final factual prose.
Completion is established only by
`.lit-review/setup/c19-02-completion-20261019.json` when present. The
[C19 notes](plans/post-release-chunk-19-notes.md#12-c1902-numerical-finite-iid-aep--2026-10-19)
retain the proof route, actual evidence and limits. Typical sets and later steps
remain unselected; no clean checkpoint, API-doc milestone or publication is selected.

### Historical C19.01 supported information and probability bridge, 2026-10-18

**[History] C19.01 independent review reconciled, 2026-10-19.**
The lead approved [C19 revision 2](plans/post-release-chunk-19.md) and selected
only step 1 with its review process. C18 closure and its captured source were
verified during C19 initialization; its earlier qualification prose below is
historical. The focused `Shannon.SemanticBridge.AEP` owner adds only
`selfInfo_iid_of_mem_support`, with private support/AE, composed-independence,
mean/variance and normalized-event machinery. `Examples.AEP` covers the sparse
additivity counterexample and zero/one, pure, singleton and empty-alphabet
boundaries. Generated source inventory is 714 declarations in 46 owners;
root exports remain 92 and reviewed simp names 94. The focused producer,
permanent consumers and affected aggregates compiled with warnings as errors,
including the private connected checkpoint. Documentation and compiled trust
qualification also passed. The persistent independent STEP review found no
issues and assessed all three criteria SATISFIED; its original report is
explicitly reconciled. Final qualification reuses the unchanged compiled
inputs and checks the final factual documentation. Completion is established
only by `.lit-review/setup/c19-01-completion-20261019.json` when present. The
[C19 notes](plans/post-release-chunk-19-notes.md#11-c1901-authority-and-execution-choices--2026-10-18)
retain authority, proof choices and evidence limits. A conditional C19.02 message
arrived before successful C19.01 closure and was consumed as skipped. No later
step, clean checkpoint, API-doc milestone, commit or publication is selected.

### Historical C18.06 cumulative qualification and handoff, 2026-10-18

C18.01--C18.05 and their reviews are complete by actual private records.
The C18.05 closure and all 258 captured entries/environment/Git state matched
before the conditional C18.06 request was admitted on 2026-10-18. Only C18.06
is selected; its fifteen mathematical theorems are unchanged from Step 5.
The maintained handoff records the C16--C18 producer/consumer chains. Inventory
is 713 declarations in 45 owners, with 92 root exports and 94 reviewed simp names.

The lead approved the exact 28-path local checkpoint, necessary C18.06-only
review/evidence amendments within that scope and reuse of the inspected detached
validation checkout. Initial checkpoint `8b30dc96e89a9b4e0224b059faed48e19a4e5f1e`
passed the complete maintained clean routine. The primary checkout preserves
the three excluded files and the older unrelated project-log entry.
Fresh actual two-pass current file-mode API documentation passed separately;
all fifteen signatures, hypotheses, docstrings, owners and source links were
inspected. The initial missing-page failure and bounded three-marker recovery
remain recorded with their evidence limits.

This is captured qualification prose. Review readiness, fresh all-twenty-criterion
independent review, explicit reconciliation and exact final validation/source
applicability require their actual source-bound records. Supported closure is
established only by those records and
`.lit-review/setup/c18-06-completion-20261018.json` when present;
this account does not certify those later events. Every amendment requires the
complete maintained clean rerun and exact API applicability.
C19--C24, push, tag, release, publication and dependency changes remain unselected.
See the [C18 handoff](handoffs/chunk-18.md) for contracts, evidence limits and
separate C19/C22/C23 responsibilities.

### Historical C18.05 independent sources and general observation, 2026-10-18

C18.01--C18.04 and their reviews are complete by verified private records.
Only C18.05 of the approved plan is selected. Semantic FiniteFamily now provides
`condEntropyOf_pi_le_sum`; semantic FiniteFamilyIndependence provides
`sum_mutualInfoOf_le_mutualInfoOf_pi`. Both retain arbitrary source carriers,
dependent finite coordinate alphabets and an independently-universed finite
observation. Conditional tuple subadditivity assumes no conditional independence;
the MI lower bound assumes only unconditioned full source-family independence.
The same observation occurs in every summand. Private S1 consumers exercise
XOR strictness, heterogeneous/separate-universe inputs and empty/singleton families.
The internal tuple/universe checkpoint and standalone/focused/aggregate,
static/generated, documentation and compiled compatibility/trust qualification
passed. Actual proof routes, corrections, actors and limits are in the C18 notes.
Independent C18.05 STEP review reports no findings and all three criteria SATISFIED; the original report is explicitly reconciled. Final validation, final source capture and source-bound closure remain pending.
Generated inventory is 713 supported declarations in 45 owners;
root exports remain 92 and reviewed simp names 94. Actual completion is
established only by `.lit-review/setup/c18-05-completion-20261018.json` when present. C18.06, commit/push and release
work remain unselected. See the [C18 notes](plans/post-release-chunk-18-notes.md).

### Historical C18.04 channel MI implementation, 2026-10-17

C18.01--C18.03 and their reviews are complete by verified private records.
Only C18.04 of the approved plan is selected. The semantic FiniteProduct owner
adds the general independent-pair MI equality, with positive within-pair dependence
allowed and separate universes. ProductChannel adds the arbitrary-input bound,
product-input and iid equalities, exact entropy gap and output-mutual-independence
iff. All six endpoints retain the approved assumptions and existing focused imports.
Private E2/C2/C3/H1 consumers cover positive and heterogeneous pairs, noisy and
strict correlated channels, constant/singleton equality, iid boundaries, parity
outputs and noninjectively encoded input laws with coordinate-objective caps.
Standalone/focused/aggregate compilation, static/generated checks, documentation
examples and compiled compatibility/trust qualification passed. Earlier failures
and their local corrections remain recorded with original output and snapshots.
C18.04 and its review are complete by the actual private completion record, freshly verified at C18.05 intake.
Generated inventory is 711 supported declarations in 45 owners; root exports
remain 92 and reviewed simp names 94. Actual completion is established only by
`.lit-review/setup/c18-04-completion-20261017.json` when present. C18.05--C18.06,
commit/push and release work remain unselected. See the [C18 notes](plans/post-release-chunk-18-notes.md).

Earlier entries below are historical.

### Historical C18.02 finite-product KL, 2026-10-17

C18.01 and its review are complete by the verified private record. The approved
[C18 plan](plans/post-release-chunk-18.md) now selects only Step 2. Its binary,
dependent splitting and finite-index checkpoint and all four KL endpoints
compile. Focused/standalone, aggregate, static/generated, documentation and
compiled compatibility/trust qualification passed. Independent review reports
all four criteria SATISFIED with no findings, and its report is reconciled.
Final validation and closure are established by the actual private record. The [C18 notes](plans/post-release-chunk-18-notes.md)
retain exact evidence and the eventual private completion path. Later steps
and release work are unselected. The C17 account below is historical.

### Historical C17.05 authorized cumulative qualification, 2026-10-16

C17.01--C17.04 and their reviews are complete by actual private records.
The lead authorized the exact nineteen-path local C17 checkpoint, necessary
C17.05-only amendments within those paths, and reuse of the inspected clean
detached validation checkout. Initial checkpoint `06c9610be44e8f0d5ecfc6f850a011137db341bc`
passed the complete maintained clean routine in 3584.820 seconds. The primary
checkout preserves three excluded files and the unrelated project-log entry.

Fresh actual two-pass current file-mode API documentation passed separately;
all twelve ProductChannel declaration signatures/docstrings and source links
were inspected. The [maintained handoff](handoffs/chunk-17.md) records delivered
APIs, imports, permanent consumers, source adaptations, finite/empty/support/null
conventions, source applicability and separate C18/C23 interfaces.

Final amended-candidate validation, fresh all-fifteen-criterion review, explicit
reconciliation and exact closure are established only by their actual records,
including `.lit-review/setup/c17-05-completion-20261016.json` when present.
This captured account is provisional and does not itself assert C17 completion.
Every amendment needs the required clean rerun and exact API applicability.
No push, tag, release, publication, dependency change or later chunk is authorized.

### Historical C16.05 initial qualification and handoff, 2026-10-14

The first four steps and reviews are complete; Step 5 adds no mathematics.
The [handoff](handoffs/chunk-16.md) records all 17 names, exact imports,
finite-type/support/empty/transport conventions and separate C17/C18/C19 duties.
The lead's scoped approval covers the exact 24-file checkpoint, necessary
C16.05-only amendments and the inspected clean validation checkout; protected
files and the old relocation log entry remain excluded and unchanged.

Initial checkpoint `d9a3f32d396cbad91c10c7778b00d0cae50361e3` passed the complete
maintained clean routine suite; the runner recorded 3293.619 seconds.
The separate API-doc qualification and owner inspection remain tied to their
actual primary inputs and outputs. Every amendment requires complete clean
routine revalidation and exact API applicability. Finish owned edits, contextual
self-review, separate reassessment and earlier-report reconciliation before
fresh cumulative review of all 15 criteria. Reconcile that original report,
qualify final source and use `.lit-review/setup/c16-05-completion-20261014.json` only when
actual supported closure exists. No future chunk or publication is selected.

### Historical C16.03 qualification

### C16.03 finite blocks and iid laws, 2026-10-13

Step 3 was freshly selected after successful Step 2 closure and exact source
verification. The four approved interfaces add a thin iid law, generic Fin
splitting and concatenation, and iid permutation invariance. Private consumers
exercise sparse atoms/support, coordinates, injective selection, a genuine
permutation, nonidentical `1+2` blocks and their inverse transport, iid
specialization, zero/one lengths, both empty sides and singleton alphabets.
They explicitly distinguish a general empty product from a nonexistent base
`PMF Empty`. The [C16 notes](plans/post-release-chunk-16-notes.md) retain proof
choices and observed validation outcomes. Required validation and independent
review passed with all three criteria satisfied and no findings. The parent
separately reconciled the complete original report. Only
`.lit-review/setup/c16-03-completion-20261013.json`,
when present, establishes completion. No later step or checkpoint is selected.

### Historical C16.02 finite-product transport, 2026-10-13

The accepted revision-2 plan selects Step 2 after verified Step 1 closure.
Its four interfaces preserve exact law equalities for injective selection,
dependent reordering, ordered sum blocks and distinct coordinate pairs.
The private consumer extends sparse Boolean/ternary data with a nonidentical
third law; it compares 3-to-2-to-1 selection with direct restriction, retains
inverse reindex/sum transports, covers empty sides and rejects independence
for a duplicated fair coordinate through exact atom masses. Independent index
universes are exercised in generic consumers and the fresh focused import probe.
The C16 notes retain proof/import decisions and actual evidence limits.
Required validation and independent review passed with all three criteria
satisfied and no findings; the original report is separately reconciled. Exact
checks and source applicability are recorded under
`.lit-review/setup/c16-02-20261013/`; only
`.lit-review/setup/c16-02-completion-20261013.json`, when present, establishes
completion. C16.03--C16.05 remain unselected.

### C15.05 cumulative qualification and handoff, 2026-10-13

Step 4's original review, all four satisfied criteria, successful closure and
complete final source were verified before conditional intake. C15.05 adds no
mathematics. The [maintained handoff](handoffs/chunk-15.md) reconciles all 16
public additions, focused consumers, source adaptations, empty/singleton/null
fiber decisions, naming/private-helper dispositions and future owners/triggers.

The lead authorized the exact prepared 20-file local checkpoint, necessary
C15.05-only amendments within those paths and reuse of the relocated clean
validation checkout. The initial checkpoint passed the full clean routine;
current two-pass API-doc qualification and rendered inspection passed separately.
Unrelated hygiene/website work and the historical relocation log entry remain
excluded and preserved. Every amendment needs renewed full routine validation
and exact API-doc/source applicability. Completed edits, retained self-review
and separate reassessment establish review readiness; the fresh all-17-criterion
report, reconciliation and supported closure remain separate later obligations.

Package C13--C15 added 27 supported declarations, including two instances and
two coordinate equations in C15, below the map's rough 40--100 substantive
estimate. Existing mathlib reuse and a small useful API account for the scope
delivered. The handoff reports this calibration without a count quota, new
mathematics or a change to later endpoints; reassess after C18. The total is
669 versus the release's 601. C16 remains separately selectable.

### Historical C15.04 information continuity and actual MI attainment, 2026-10-13

C15.03 closed with all three criteria satisfied and no findings; its entire
final inventory matched before conditional intake. Only C15.04 is selected.
The four public `Shannon.Topology` theorems use continuous `negMulLog`, finite
sums, the existing marginal formulas and delivered channel-joint continuity.
They retain independently universe-polymorphic finite alphabets, zero masses
and the established `H(X | Y)` orientation. The owner imports only
`Shannon.InfoMeasures` and `Probability.FiniteTopology`.

The private `Examples.ChannelOptimization` consumer applies the existing
compact-extremum theorem to the actual channel MI objective on all input PMFs.
It supplies compactness, continuity and an explicit pure-law witness from
nonempty input; no independent output nonemptiness premise is added. The same
private Boolean family and pure/fair channel give explicit MI and conditional-
entropy limits to zero, with a positive-to-null conditioning marginal.
Singleton input/output objectives are zero. Empty input has channel functions
but no optimizer, whereas nonempty input and empty output admit no channel.

Generated coverage is 669 documented declarations in 39 owners, 94 reviewed
simp declarations, 92 root exports and 27 non-stable modules. The graph has
66 modules/143 local edges with five root-reachable modules; the source index
has 784 declarations, 783 documented and one example-only instance. All eight
focused targets, both separate instance probes, static, documentation and full
trust passed; the axiom audit covers 2,198 local constants. Self-review and
separate reassessment found no actionable recommendation. The same bound
independent reviewer assessed all four criteria satisfied with no findings.
Final source applicability and fresh document/static checks precede supported
private closure. The clean suite and current API-doc milestone remain C15.05,
which is unselected.

### Historical C15.03 continuous probability maps, 2026-10-13

C15.02 closed with all three criteria satisfied and no findings. Its complete
final inventory matched at conditional intake. Only C15.03 is selected.
The existing finite-topology owner adds `continuous_bind`, `continuous_map`
and `continuous_channelJoint`. The first two require only `Finite` input and
arbitrary output; the last needs no alphabet finiteness. No imports, instances,
aliases or simp attributes are added.

Private permanent consumers directly check independent universes, `Finite`-only
inputs, `Bool → Nat`, `Bool → PMF Nat` and `Nat → PMF Bool`. Compactness of the
actual bind image follows from delivered compactness and existing image APIs.
A nonconstant noninjective `Fin 3 → Bool` map sends the existing sparse law to
a fair Boolean law. The interval Boolean family passes through the prescribed
distinct-row stochastic channel: joint masses are `1 - t`, `0`, `t/2`, `t/2`,
and the output's true mass is `t/2`. Consumers check both projections, input,
output and joint limits, the unused input row at zero, and the positive-to-null
output mass. The family is private and the focused consumer imports no TV or
Shannon owner.

Generated coverage is 665 documented declarations in 38 owners, 94 reviewed
simp declarations, 92 root exports and 26 non-stable modules. The graph remains
64 modules/138 local edges with five root-reachable modules; the source index
has 780 declarations, 779 documented and one example-only instance. All six
focused targets, both fresh-import instance probes, static and full trust passed;
the axiom audit covers 2,155 local constants. Self-review/reassessment found no
actionable recommendation. The same bound independent reviewer assessed all
three criteria satisfied with no findings. Final prose records the actual
evidence and limits; source applicability and fresh final checks precede the
supported private closure. Later steps remain unselected.

### Historical C15.02 total-variation topology and convergence, 2026-10-13

C15.01 completed with all four criteria satisfied and no findings. Its exact
final source matched at the conditional C15.02 intake. Only C15.02 is selected.
The separate probability bridge supplies the two approved TV continuity/convergence
theorems, reusing the singleton-event bound in the converse. Generic permanent
consumers compose both public equivalences in both directions. The Boolean
family uses `t : Set.Icc (0 : ℝ) 1`, has masses `1 - t` and `t`, exact TV `t`
to its pure endpoint, and converges through the public interfaces. Singleton TV
and impossible empty limits are covered without positivity or `NeBot` premises.

Current generated coverage is 662 documented declarations in 38 supported owners,
94 reviewed simp declarations and 26 non-stable modules. The module graph has
64 modules and 138 local edges; five are root-reachable. The source index has
777 declarations, 776 documented and one example-only instance. These inventory
counts are distinct from compiled qualification. The five-target focused build,
static gate and complete trust audit passed on unchanged source. The original
independent report marks all three criteria satisfied with no findings; the parent
preserved and reconciled it. Final-source applicability and post-documentation
checks must precede supported closure, whose expected record is
`.lit-review/setup/c15-02-completion-20261013.json`. Later steps and
clean-checkpoint/API-doc milestones remain subject to separate selection.

### Historical C15.01 simplex topology and compactness, 2026-10-13

Only C15.01 of the accepted [revision-2 plan](plans/post-release-chunk-15.md)
is selected. The focused `Probability.FiniteTopology` owner adds the seven
planned declarations; `Examples.FiniteTopology` checks sparse coordinates,
both round trips, pure vertices, empty-law impossibility, finite/singleton
compactness, and reconstruction of law convergence from simplex coordinates.
The full Shannon umbrella exposes the owner; the root keeps its two direct
imports, five-module closure and 92 exports. Both new instances forward or
transport existing topology facts; no uniform/metric instance or simp rule is added.

Current generated coverage is 660 documented declarations in 37 supported
owners, 94 reviewed simp declarations and 25 non-stable modules. The module
graph has 62 modules and 133 local edges; five are root-reachable. The source
index has 775 declarations, 774 documented and one example-only instance.
These generated counts describe source inventory; separate compiled qualification
is recorded in Section 16. The original independent STEP report marks all four
criteria satisfied with no findings. The [notes](plans/post-release-chunk-15-notes.md)
retain proof decisions, actual validation, review and reconciliation evidence.
Final-source checks and supported private closure remain the completion authority;
the expected record is `.lit-review/setup/c15-01-completion-20261013.json`.
Later C15 steps, clean checkpoint, publication and C16 require separate
selection/authority.

### Historical C14.04 cumulative qualification and maintained handoff, 2026-10-08

C14 subsequently completed at `e982ba7c` by its actual private completion record.
The following paragraphs retain their original pre-closure chronology.

The [approved C14 plan](plans/post-release-chunk-14.md) separates exact entropy,
capped budgets, derived joint-law bounds and cumulative qualification.
C14.01--C14.03 and their reviews are complete by private records, most recently
`.lit-review/setup/c14-03-completion-20261007.json`. All 219 Step 3 final-source
entries matched before the conditional Step 4 request was accepted. The six
planned public declarations and all permanent private consumers are present.
The [C14 handoff](handoffs/chunk-14.md) preserves exact contracts, import choices,
evidence limits and remaining-work owners; the [notes](plans/post-release-chunk-14-notes.md)
retain the proof decisions and actual validation attempts.

C14.04 has an explicitly authorized 23-file local checkpoint, necessary
C14.04-only amendment authority and clean-checkout reuse. Initial checkpoint
`ca079e2` passed the complete routine suite; the current two-pass API-doc gate
and all-six-declaration inspection also passed. Any amended candidate requires
renewed complete routine validation and exact API-doc applicability. Fresh
cumulative review of all 12 criteria, reconciliation, final-source applicability
and private closure must be established by the source-bound records; this
pre-closure entry does not itself certify completion.
C15--C24 remain unselected. Preserve unrelated website notes, dependency pins,
the lightweight root and Notes 14/29's existing proof-pressure triggers.
Push and publication require separate authority.

Current coverage is 653 documented public declarations in 36 supported owners,
with 94 reviewed simp declarations, 92 root exports and 24 non-stable modules.
The graph has 60 modules, 129 local edges, five root-reachable and 55 separate-import
modules; the index has 768 declarations, 767 documented and one example-only instance.
The C14 parent retains its own persistent reviewer; the historical revision-1
PLAN admission limitation remains distinct from approved revision-2 execution.
The predecessor sections below retain historical qualification chronology.

### Historical C13.04 qualification and maintained handoff

C12 is complete through C12.04 at `492cd6e60c5d6b42a22ef2dcbb45d21067b6d378`,
by its actual private completion record. The [C12 handoff](handoffs/chunk-12.md)
preserves contracts and evidence; its captured provisional wording is historical.
The approved [C13 revision-2 plan](plans/post-release-chunk-13.md) is complete
through C13.04 at `ebe48eaea4282b1e4f245f8f45440bc930b8df73`, by
`.lit-review/setup/c13-04-completion-20261003.json`. The following checkpoint
figures and validation chronology are historical; the [C13 handoff](handoffs/chunk-13.md)
retains their source identities and limits.

C13 delivers five public theorems in `Shannon.SemanticBridge.Pinsker`: canonical
`ENNReal` Pinsker, support-guarded Real and square-root forms, and two bounds on
TV between a joint law and the product of its own marginals. All use nats and
half-L1 TV. The independence forms require only finite alphabets; actual finite
KL is established privately before the MI bridge. Permanent private consumers
cover binary endpoints, a positive three-point tied event, sparse finite KL,
singular counterexamples, MI/event/test budgets, arbitrary-source random variables
and a sparse joint with a null marginal row. Signed tests retain the factor two.

At the C13 checkpoint, coverage was 647 documented declarations in 35 supported owners,
with 94 reviewed simp declarations and 92 root exports. Its generated references contained
58 modules, 124 local edges, five root-reachable and 53 separate-import modules,
and 762 indexed declarations (761 documented and one example-only instance).
The [C13 handoff](handoffs/chunk-13.md) records exact contracts, useful imports,
source adaptations, earlier reviews and remaining-work owners and triggers.

The lead explicitly authorized the 25-file local checkpoint, a separate clean
validation checkout and necessary C13.04-only amendments. Initial checkpoint
`17fb736a00448ecdd0aa824fd1928713bf716f01` passed the complete routine suite in
1975.056 seconds. The two actual API-doc passes and all-five-declaration
inspection also passed. The [C13 handoff](handoffs/chunk-13.md) records evidence
and the primary/clean source-identity distinction.
The source-bound C13.04 records subsequently established final validation,
review, reconciliation and closure at `ebe48eaea4282b1e4f245f8f45440bc930b8df73`;
the initial-checkpoint evidence above is retained as history.
The unrelated website notes remain excluded. C14.04 now owns cumulative
qualification of the continuity family; C15--C24 remain unselected, and
publication is separate.


### C12.04 cumulative qualification history

The following is retained preparation history. C12 subsequently completed at
`492cd6e` by its actual private completion record; pending wording below does
not reopen C12 or override the current C14.04 selection.


C9, C10 and C11 are complete by their actual private records, most recently
C11.06 at `bbead98abfd2ac94f95b615652365a65228e49c5`. Their maintained handoffs
preserve the completed source and review history. C12.01--C12.03 and their
reviews are also complete. The lead's conditional request selected C12.04 after
verification of C12.03's closure and exact final source.

The approved [C12 revision-2 plan](plans/post-release-chunk-12.md) adds four
public theorems: `PMF.IsCoupling.map`, `PMF.IsCoupling.bind`,
`PMF.channelExtension_eq_iff_eq_on_support`, and
`Shannon.exists_isMarkovChain_with_marginals`. Transport is type-generic and
requires channel-row marginals only on the supplied joint law's support.
The extension theorem characterizes equality of whole triple laws by agreement
on the middle support. Gluing retains both prescribed pair laws and Markov
structure, with only the final alphabet finite; witness selection stays private.

The two private consumer owners cover heterogeneous and degenerate alphabets,
genuinely incorrect unsupported channel rows, different positive conditional
rows, arbitrary null-row changes and endpoint marginals of the same public
gluing witness. Quantitative consumers compute the weighted disagreement of
lifted maximal couplings and recover C10 contraction with guarded ENNReal-to-Real
conversion. The fair/point-mass/fair regression proves both adjacent couplings
maximal but their Markov gluing has endpoint disagreement `1/2`, strictly above
endpoint TV and diagonal disagreement, both zero.

The C12 candidate covered 642 documented declarations in 34 supported owners, with
94 reviewed simp declarations and 92 root exports. Generated references record
55 modules, 117 local edges, 5 root-reachable and 50 separate-import modules,
and 757 indexed declarations (756 documented and one example-only instance).
The [C12 handoff](handoffs/chunk-12.md) records exact contracts, imports,
source adaptations, earlier original reviews and remaining-work triggers.

The lead explicitly authorized the exact 35-file local checkpoint, a separate
clean validation checkout and necessary C12.04-only corrections and final-record
amendments. Initial checkpoint `44d300c97d86b1fc0f40e9c70eb33a16bbfe3abe`
passed the complete routine suite in the separate clean checkout. Corrected
focused/static checks and both actual current file-mode API-doc passes with
inspection of all four new declarations also passed. The original checkout
preserves the unrelated website notes outside the checkpoint. The source-bound
C12.04 records must establish final amended-candidate validation, exact API-doc
applicability, fresh all-13-criterion review, reconciliation and closure. This
chronology does not certify those later outcomes. No push, publication, pin change
or C13--C24 work is authorized.
The unrelated website notes remain outside the candidate.

### Completed C11.06 validation and handoff history

C9 is complete through C9.07 by its actual private completion record at source
checkpoint `8ee0337b20c320c384d5637de852da7f4ee09728`. The
[maintained C9 handoff](handoffs/chunk-9.md) preserves delivered APIs, evidence
and remaining-work dispositions; its captured pre-closure wording does not reopen
that completed chunk.

C10 is complete through C10.07 at source checkpoint
`37b4ba90d1ab321645f80cacef475f10a3a6ba43`, by its actual private completion
record. The [C10 handoff](handoffs/chunk-10.md) preserves its delivered 25-declaration
TV API and evidence; its provisional chronology does not reopen the completed chunk.

The approved [C11 plan, revision 2](plans/post-release-chunk-11.md) is complete
through C11.06 by its private closure at `bbead98`. The following paragraphs
retain its checkpoint and validation history.
C11.01--C11.05 and their reviews are complete by their private records, most
recently `.lit-review/setup/c11-05-completion-20260926.json`. The completed
predecessor and its exact source were verified before selecting C11.06 with review.
The cumulative candidate retains the ten public coupling declarations and both
private consumer owners, including the actual maximal witness and its swap in
Fano with exact TV error and independent-product measure interoperability.
The C11 cumulative candidate recorded 638 documented declarations in
33 owners, with 94 reviewed simp declarations and 92 facade aliases. Its baseline inventory
recorded 52 modules, 110 local edges, 5 root-reachable and 47 separate-import
modules, with 753 indexed declarations (752 documented and one example-only instance).
The lead explicitly authorized the exact local checkpoint and necessary
C11.06-only amendments. Initial checkpoint
`2147dd3449af620f41d9bed8d37c5be8252f20e8` passed the clean complete routine
suite and real two-pass current file-mode API-doc gate; the
[maintained C11 handoff](handoffs/chunk-11.md) identifies original results and the
actual Coupling-page inspection. Any amended candidate requires renewed complete
routine validation and exact API-doc applicability. C11.06's source-bound private
records establish the fresh all-17-criterion review, original-report
reconciliation, final validation and review applicability, final capture and
closure. This maintained chronology does not itself certify completion.
C12 is complete through C12.04 at `492cd6e60c5d6b42a22ef2dcbb45d21067b6d378`,
by `.lit-review/setup/c12-04-completion-20261003.json`. Its captured provisional
wording is historical; the [C12 handoff](handoffs/chunk-12.md) preserves
contracts, validation and remaining-work owners. The lead accepted the
[C13 revision-2 plan](plans/post-release-chunk-13.md). C13.01--C13.03 and their
reviews are complete, most recently by
`.lit-review/setup/c13-03-completion-20261003.json`. C13.03's exact final source
was verified before the lead's conditional C13.04 request was accepted.
C13.04 selected cumulative qualification and the [C13 handoff](handoffs/chunk-13.md).
The lead authorized the 25-file checkpoint, separate clean validation checkout
and C13.04-only amendments. Initial checkpoint
`17fb736a00448ecdd0aa824fd1928713bf716f01` passed the full routine suite in
1975.056 seconds. The [C13 notes](plans/post-release-chunk-13-notes.md)
retain the initial-checkpoint evidence and limits; subsequent validation,
review and closure are established by C13.04's source-bound completion record.
C13 subsequently completed at `ebe48eae`; C14.01--C14.03 are complete and
C14.04 is selected. C15--C24 remain unselected.

### Public visibility pass

**[Current, 2026-09-14]** The lead authorized stronger library positioning,
README/website improvements, practical guides, and discovery metadata. GitHub's
description and eight topics are updated. Published work adds five guides, four
Lean examples maintained by the documentation gate, and a nine-page sitemap
with canonical and social metadata. See the [visibility record](website-visibility.md)
for the dated baseline, validation scope, account actions, and announcement draft.
The source checkpoint `7537af70ab644655b678fd428ad038aa6bf83506` passed the
complete local suite and [remote CI](https://github.com/serhatemrecoban/LeanInfoTheory/actions/runs/34863514713).
The approved [Pages deployment](https://github.com/serhatemrecoban/LeanInfoTheory/actions/runs/34863515519)
succeeded, and all nine curated pages and the sitemap were checked live.
The published metadata pins the API to the original `v0.1.0` release commit.
Search Console verification and community outreach remain follow-ups; no ranking or
assistant-recommendation improvement has been measured. This does not select
a mathematical chunk or change the frozen release API.

### Post-release programme planning

**[Proposed, 2026-09-11]** The project lead authorized a long-term map and
reference registration for complementary library work plus five packages:
TV/coupling, quantitative inequalities/continuity, products/block information,
finite-iid fixed-length source coding, and finite-channel capacity/converses.
The [revision 2 map](plans/post-release-chunk-map.md) proposes 16 chunks,
C9--C24, with dependency-aware endpoints and an independent qualification
chunk. It does not approve production statements, new module names, or a
release version. Source coding is to reach a complete operational theorem;
channel achievability remains outside the proposed scope.

Revision 2 reconciles the independent and self-reviews while retaining the
chunk IDs. It clarifies three distinct compatibility obligations, constructor/
semantic import direction, the finite-block AEP and coding contracts, and true
dependencies. Section 6 of the map owns uncertain release-size calibration;
roughly 1,200 supported declarations is a cross-check on the doubling ambition,
not a quota. Section 8 records review dispositions. None of these estimates or
proposed endpoints changes the current mathematical inventory.

The second-review follow-up clarifies C23's arbitrary above-capacity premise
without assuming bounded rates and records C18's exact MI gap/output-independence
criterion as a preferred optional refinement. The 16-chunk structure and
required endpoints are unchanged; these are planning decisions, not new results.

The project lead separately authorized adapting/installing the working PFR-C02
review mechanism on 2026-09-11. `tools/lit_review/` and the
[protocol](review-protocol.md)/[operations](review-operations.md) own that opt-in
workflow; ignored `.lit-review/` stores its private records. The inherited core
is retained, with library-specific source, identity, rubric and validator bindings.
The installation alone granted no mathematical authority. The lead subsequently
approved detailed C9 revision 2 and selected its steps individually; C9 is now
closed through C9.07 with its persistent reviewer and maintained handoff.
C10 is complete at `37b4ba90d1ab321645f80cacef475f10a3a6ba43`, with evidence
in its private completion record and [handoff](handoffs/chunk-10.md). The lead
approved C11 revision 2; C11.01--C11.05 are complete with review. The next
request selected C11.06 after its predecessor closure and source were verified.
The actual C11 task completed its cumulative review and reconciliation through
its own persistent reviewer and private records. C12 completed through its
own reviewer and private records. C13 completed at `ebe48eae` through its own
bound reviewer. C14.01--C14.03 and their reviews are complete; C14.04 is selected
with its own persistent reviewer. Its authorized initial checkpoint passed the
full routine; final-candidate qualification, cumulative review and closure remain
subject to its source-bound private records.
C15--C24 remain unselected. Local review closure establishes
no publication or downstream adoption.
Exact reference versions and selected sections are recorded in
[`references.md`](references.md); detailed chunk assignments are not duplicated
in this summary.

### `v0.1.0` release and maintenance status

**This revision contains the post-release DOI metadata and durable website
composition boundary for the published `v0.1.0` library.** The immutable release
source remains exact commit `0bef5ef5124d7c33afc1aaed8d4f34a1c3a5ce8f`;
the historical DOI/website update changed no Lean source or frozen public surface.
Current C14.04 qualification is described separately above.
Step 14 fixed every legal/provenance
and Zenodo-route decision, and the final `date-released` value is
`2026-09-01`. The fulfilled release contract freezes Lean and mathlib at
`v4.33.1`, keeps nats canonical with opt-in base conversion, assigns certificate
representations and checking to downstream projects, and preserves the
completed legal-attribution and independent-review checkpoints.

Step 6 preserves the Step 5 public import architecture. `LeanInfoTheory` directly imports
only `Probability.Finite` and `InformationMeasures`; the import-only
`LeanInfoTheory.Shannon` umbrella subsumes that root and reaches the complete
31-module supported mathematical stack. `SemanticBridge.Entropy` now owns the
five expected-self-information declarations formerly placed in the aggregate,
with their names, statements, attributes, and proofs unchanged. Both umbrellas
exclude the 13 explicitly non-stable `Basic`, example, and `MathlibFragments`
anchors. `Shannon.Units` retains its lightweight four-module closure and adds
only `natsToBase` and `natsToBits`; `Examples.Units` compiles arbitrary-base,
entropy, MI, CMI, and absolute-continuity-guarded real-KL conversions. The
generated inventory is 44 modules, 90 local edges, 5 root-reachable modules, 39
separate-import modules, and 716 declarations.

Step 7 retains every current public declaration, assumption, name, namespace,
attribute, owner, and import boundary. It freezes the 31-module supported
closure at 601 documented project declarations, split between 557
`LeanInfoTheory.Shannon` declarations and 44 `PMF` extensions, together with 92
explicit lightweight-root exports and 94 reviewed `simp` declarations. The
audit promoted no example declaration and added no speculative compatibility
alias. The human contract and deterministic manifest are
[`docs/v0.1-public-api.md`](v0.1-public-api.md) and
[`docs/v0.1-public-api.json`](v0.1-public-api.json).

Step 4 removed the former entropy-expression/checker modules, finite-family
adapter, checker-only examples, and certificate-facing semantic constructors
from LeanInfoTheory ownership while retaining all general finite-family and
information-theory theorems. `ShannonCert` was not accessed or modified. The
post-separation generators reported 41 modules, 77 local edges, 6 root-reachable
modules, 35 opt-in modules, and 714 declarations; the focused, maintained, and
default builds plus the generator, website, source-removal, boundary, trust,
and hygiene checks pass.

The supplemental checkpoint applied the project lead's exact EPFL/MIL source-
notice decision to all 51 then-tracked project-authored Lean files, restored the root `LICENSE` to
canonical Apache-2.0 text, adds explicit Lake licence metadata and a validated
`CITATION.cff`, and adds the README's long-form AI-assistance disclosure. It
found no vendored Lean source or concrete `NOTICE` requirement. The exact
institutional header intentionally differs from mathlib's style-linter template,
so only that stylistic linter is conditionally disabled; a repository-specific
exact-header scan covers every tracked Lean file instead. The complete audit
inventory is in
[`docs/v0.1-legal-metadata-audit.md`](v0.1-legal-metadata-audit.md).

Step 14 later clarified that École polytechnique fédérale de Lausanne (EPFL)
alone is the rights holder and that the Mathematics of Information Laboratory
is the author affiliation/project laboratory. The exact source header remains
approved and unchanged; its MIL organizational line does not create a second
rights holder.

Step 9 reconciled that dated checkpoint with the then-current 44-file certificate-
free tree. Lake now describes a finite discrete information-theory package,
includes the Reservoir `math` keyword, and declares `fixedToolchain = true` in
both configuration and manifest. The shared static gate parses and checks the
exact package/library/dependency metadata, canonical Apache-2.0 licence,
reviewed CFF fields and sole author, exact release date, README
AI/legal/citation wording, and the reviewed absence of `NOTICE` and
`.zenodo.json`. At Step 9 it also required an absent DOI; the post-release gate
requires the exact issued version DOI. CFF schema validation, provenance,
author spelling, and the then-current 44 exact headers passed. Step 14 later
finalized all corresponding
decisions, initially fixed `date-released` as `2026-08-27`, and extended the
header audit to the 45-file tree including the documentation shim. The project
lead superseded that initial date on 2026-08-28 with `2026-09-01`; no other
Step 14 decision changed.

Step 10 made the release entry points usable without changing Lean source or
the frozen API. The README now gives the exact tag-pinned Lake dependency and
toolchain contract, lightweight/full/focused import guidance, supported scope,
nats and guarded-KL conventions, limitations, `0.1.x` compatibility, and
maintained reproduction commands. The release-candidate pass converted the versioned
[`docs/releases/v0.1.0.md`](releases/v0.1.0.md) and README to timeless final
release prose; while the candidate was frozen, transient commit, CI,
publication, and DOI state belonged only in external validation and release
records. This post-release revision now records the completed publication and
DOI propagation without changing the immutable source snapshot. The release
date is `2026-09-01`, and the immutable tag remains DOI-free. Five marked README examples compile independently
with warnings as errors through the shared local/CI validator; the static gate
also checks release-document markers and local links. No new example module was
needed, so the 44-module/90-edge/716-declaration source inventory and the
31-module/601-declaration supported surface remain unchanged.

Step 11 adds signature-bearing generated documentation without changing the
mathematical library or frozen API. Its isolated build pins `doc-gen4` `v4.33.1`
at commit `e2af49a7b7e5e1a9224008c1f15e7aa4f58a4015` and leaves the package runtime
graph unchanged. The local checker confirms exactly 31 supported pages, all 601
declarations with rendered signatures, 92 canonical export targets, 13 non-
stable exclusions, and zero optional equation rows. The mathematical inventory
remains 44 modules; the project-authored header scan is now 45 Lean files because
it includes the build-only `docbuild/CCShim.lean` shim. No mathematical source,
supported API, root import, or runtime manifest changed. Independent final
review is complete and found no remaining issue after its corrections were
re-reviewed.

The automatic Lean-version tag/release workflow is permanently absent after the
Step 15 safety-only commit. The manual-only Pages workflow has no push trigger
and requires an explicit `publish=true` dispatch before deployment. The
historical release deployment was built entirely at the release commit; current
maintenance deployments instead compose current unversioned project pages with
the exact-release versioned API. The `v0.1.0` tag, immutable GitHub Release,
Zenodo record `22229599`, version DOI `10.5281/zenodo.22229599`, and structured
institutional `RightsHolder` are verified. The current workflow is not used to
publish one-identity artifacts from post-release `master`. Instead, maintenance
staging rebuilds the versioned API in the exact release checkout and composes
it with current unversioned project pages under separate identities and a
checked route digest. `ShannonCert` remains outside this repository. The Step 3
migration required compatibility edits across
22 Lean files, but the independent audit found no public signature,
assumption, namespace, attribute, import, dependency-boundary, or root-import
change; the Step 3 plan-health review then left the 17-step sequence intact.
The later Step 13 checkpoint amended that sequence to 18 steps for a separate
remote-safety landing.

**Project B Chunk 8 is complete through `C8.24`, checkpointed as `1eef228`,
pushed, remotely build-validated, and deployed.** Subsequent C9--C13 and
C14.01--C14.03 work is complete; C14.04 selects cumulative qualification.

Chunks 5--8 are checkpointed as `ec78829`, `7b5f0db`, `5e616d8`, and
`1eef228`. The
approved Chunk 8 execution plan is
[`docs/plans/chapter2-chunk-08.md`](plans/chapter2-chunk-08.md), based on
commit `a27ef8d`; all 24 steps are complete.

### Frozen Chunk 8 implementation

- `Shannon.FiniteFamily` now contains exactly four new law/source binary and
  ordered conditional-family CMI chain rules. They deliberately tolerate
  overlap, duplicates, and initially conditioned variables and remain
  explicit rather than `[simp]`.
- `Shannon.SemanticBridge.ConditionalKL` defines common-base channel
  `conditionalKlDiv`, proves self-divergence, the finite unconditional
  weighted `ENNReal` formula, the two-base joint KL chain rule, and
  active-support-guarded Real forms.
- `Shannon.SemanticBridge.FiniteFamilyIndependence` defines PMF/source
  finite-atom mutual independence by pointwise factorization and proves empty,
  singleton, restriction, pair compatibility, and PMF/source n-way entropy-
  additivity iff mutual-independence results.
- `Examples.ConditionalKL` and the expanded `Examples.FiniteFamily` maintain
  private regression coverage for null and infinite KL fibers, support and
  `toReal` boundaries, duplicate/overlap chains, dependent alphabets, product
  families, and pairwise-but-not-mutual independence.
- The source/API review retained all 18 public names, made only self/empty/
  singleton reducing rules simp, kept proof-engine helpers private, and left
  every new heavy owner outside `LeanInfoTheory.lean`.
- `C8.21` passed the nine-target focused build with 2,783 jobs, direct and
  aggregate consumers, exact guarded boundary checks, the preliminary
  15-theorem axiom manifest, strict placeholder scan, and repository hygiene.
  A narrow follow-up completed the intermediate import matrix and rebuilt the
  affected targets with 2,764 jobs.
- `C8.23` regenerated the source-derived references and reconciled the public
  pages. The resulting inventory is 51 modules, 100 local edges, 11 root-
  reachable modules, 40 opt-in modules, and 880 documented declarations.
- `C8.24` independently passed the 2,783-job owner/downstream build, the
  2,792-job maintained suite, default 2,240-job build, all direct and boundary
  consumers, the complete 15-theorem axiom audit, generators, website checker,
  placeholder scan, and repository hygiene.

### Exact-candidate and publication procedure

For any candidate represented by this source state, record the exact SHA and
qualification evidence externally. An unchanged commit must pass the local,
clean-checkout, external-consumer, remote routine, and nonpublishing API-doc/
Pages gates, then independent Step 17 review. Any source correction creates a
new candidate and repeats exact-candidate qualification. Step 18 publication
always requires separate explicit authorization; this tracked snapshot does not
claim which external gate has completed.

### Next review point

C15.01--C15.04 and their independent reviews are complete by their actual
private records. The authorized initial C15.05 checkpoint passed the complete
clean routine suite; actual two-pass API-doc qualification and rendered inspection
passed separately. Finish and qualify every amended candidate, preserve exact
source/API-doc applicability and retain self-review/reassessment before fresh
independent review of all 17 criteria. Its original report, reconciliation and
supported closure remain source-bound obligations. No later chunk, push or
publication is selected.
The following paragraphs preserve predecessor chronology; C14 is already complete
by its actual C14.04 completion record and is not reopened.

C9 is complete through C9.07 by its actual private completion record at source
checkpoint `8ee0337b20c320c384d5637de852da7f4ee09728`. The
[maintained C9 handoff](handoffs/chunk-9.md) preserves delivered APIs, evidence
and remaining-work dispositions; its captured pre-closure wording does not reopen
that completed chunk.

C10 is complete through C10.07 at source checkpoint
`37b4ba90d1ab321645f80cacef475f10a3a6ba43`, by its actual private completion
record. The [C10 handoff](handoffs/chunk-10.md) preserves its delivered 25-declaration
TV API and evidence; its provisional chronology does not reopen the completed chunk.

The approved [C11 plan, revision 2](plans/post-release-chunk-11.md) is complete
through C11.06 by its private closure at `bbead98`. The following paragraphs
retain its checkpoint and validation history.
C11.01--C11.05 and their reviews are complete by their private records, most
recently `.lit-review/setup/c11-05-completion-20260926.json`. The completed
predecessor and its exact source were verified before selecting C11.06 with review.
The cumulative candidate retains the ten public coupling declarations and both
private consumer owners, including the actual maximal witness and its swap in
Fano with exact TV error and independent-product measure interoperability.
The C11 cumulative candidate recorded 638 documented declarations in
33 owners, with 94 reviewed simp declarations and 92 facade aliases. Its baseline inventory
recorded 52 modules, 110 local edges, 5 root-reachable and 47 separate-import
modules, with 753 indexed declarations (752 documented and one example-only instance).
The lead explicitly authorized the exact local checkpoint and necessary
C11.06-only amendments. Initial checkpoint
`2147dd3449af620f41d9bed8d37c5be8252f20e8` passed the clean complete routine
suite and real two-pass current file-mode API-doc gate; the
[maintained C11 handoff](handoffs/chunk-11.md) identifies original results and the
actual Coupling-page inspection. Any amended candidate requires renewed complete
routine validation and exact API-doc applicability. C11.06's source-bound private
records establish the fresh all-17-criterion review, original-report
reconciliation, final validation and review applicability, final capture and
closure. This maintained chronology does not itself certify completion.
C12 is complete through C12.04 at `492cd6e60c5d6b42a22ef2dcbb45d21067b6d378`,
by `.lit-review/setup/c12-04-completion-20261003.json`. Its captured provisional
wording is historical; the [C12 handoff](handoffs/chunk-12.md) preserves
contracts, validation and remaining-work owners. The lead accepted the
[C13 revision-2 plan](plans/post-release-chunk-13.md). C13.01--C13.03 and their
reviews are complete, most recently by
`.lit-review/setup/c13-03-completion-20261003.json`. C13.03's exact final source
was verified before the lead's conditional C13.04 request was accepted.
C13.04 selected cumulative qualification and the [C13 handoff](handoffs/chunk-13.md).
The lead authorized the 25-file checkpoint, separate clean validation checkout
and C13.04-only amendments. Initial checkpoint
`17fb736a00448ecdd0aa824fd1928713bf716f01` passed the full routine suite in
1975.056 seconds. The [C13 notes](plans/post-release-chunk-13-notes.md)
retain the initial-checkpoint evidence and limits; subsequent validation,
review and closure are established by C13.04's source-bound completion record.
C13 subsequently completed at `ebe48eae`; C14.01--C14.03 are complete and
C14.04 is selected. C15--C24 remain unselected.

## 13. Future-Work Register

**[Current] C26 scope and next decision.** The finite prescribed-level
threshold theorem and both permanent consumers are implemented. Cumulative
qualification follows the [C26 handoff](handoffs/chunk-26.md). Its deferred
table assigns information density to separately planned C27; full ROC theory,
uniqueness, kernel-risk bridges, new aliases and randomized decoders require
their stated consumer/scope triggers. Standing naming/import/trust rules
remain in force; no deferred item is implicitly selected.

**[History] C24 closeout snapshot:** See the [C24 handoff](handoffs/chunk-24.md) and
Section 0 for the selected final qualification step. Earlier dated rows retain
their original source-bound evidence. Standing naming, import, simp, trust and
source-adaptation duties remain active; optional theorem, alias and blueprint
work is not made complete by cumulative qualification. The actual
`.lit-review/setup/c24-09-completion-20261028.json` alone establishes final C24 acceptance when present.

The detailed numbered register is in `docs/project-log.md`. At this baseline it
contains 40 notes: 38 active or standing and two closed historical notes.
"Active" includes guardrails and proof-pressure triggers; it does not mean
"implement immediately." Each numbered note has exactly one primary category
below; relationships between categories are described without listing a note
again.

### Active near-term work

| Note | Work |
| --- | --- |
| Unnumbered | **Chunk 8 is complete through `C8.24` and checkpointed as `1eef228`.** Its 18-declaration API, generated references, complete validation evidence, exact-SHA Lean workflow, and Pages deployment pass; any later theorem phase requires a separate decision. |
| Unnumbered | **Historical C21.05 preparation snapshot:** C20 and C21.01--C21.04 are closed. The [approved plan](plans/post-release-chunk-21.md) and eligible request select only C21.05 with review. The four endpoints and permanent consumers are delivered; initial authorized clean/API qualification has passed on its recorded inputs. Final candidate qualification, readiness, cumulative acceptance and closure are established only by `.lit-review/setup/c21-05-completion-20261023.json` and its linked actual current-candidate validation/API applicability, genuine original independent report, complete seventeen-criterion matrix, substantive parent reconciliation and final-source qualification. This wording asserts no future PASS or closure. See Section 0 and the [C21 handoff](handoffs/chunk-21.md). |
| 29 | **Finite-Fano phase checkpointed.** Commit `ec78829` completes the approved phase; its evidence-based Fano follow-ups remain open and deferred. |

Note 29 also preserves proof-pressure triggers from `C5.08`-`C5.11` and
`C5.13`, together with the `C5.16` pedagogy/sharpness follow-ups. They are
later work, not reasons to expand the frozen Chunk 5 API retroactively.

### Standing architecture and maintenance guardrails

| Notes | Guardrail |
| --- | --- |
| 2-4 | Split large files only when a real dependency boundary appears; keep core imports light; keep `MathlibFragments` opt-in. |
| 6, 8 | Upstream conservatively and re-audit mathlib after upgrades. |
| 14-16 | Preserve names during active work and retain the reviewed conservative simp policy; completed review events do not close these policies. |
| 17-18 | Run milestone checks and preserve completed chunk/module boundaries. |
| 26 | Do not split `SemanticBridge.Independence` solely because of file size. |

Future Work Note 14 remains the theorem-development naming/alias watchlist,
historical decision record, and source of standing review criteria.
Deduplicated post-`v0.1.0` downstream discovery friction is owned by
[`downstream-api-feedback.md`](downstream-api-feedback.md), while raw search
attempts remain in the downstream project that observed them. C9 retains both
approved helper names, adds no aliases or simp rules, and preserves owner/import
boundaries. Notes 9 and 14--18 remain standing; their C9 dispositions, owners and
reopening triggers are consolidated in the [handoff](handoffs/chunk-9.md#remaining-work-and-c10).
Note 25 closes only its deterministic right-processing slice. C10 retains its
25 selected names without aliases or new simp rules. Its [handoff dispositions](handoffs/chunk-10.md#remaining-work-and-next-chunk-boundaries)
preserve Notes 9 and 14--18 with their owners and concrete reopening triggers;
the private normalization and binary-reduction consumers do not create exported
coupling or Pinsker APIs. C11's [remaining-work dispositions](handoffs/chunk-11.md#remaining-work-owners-and-triggers)
carry these standing duties forward together with Notes 26 and 29, the concrete
C12/C14 prerequisites and optional coupling API triggers. C11.06 qualifies the
completed coupling source without closing or renumbering those notes.

### Later Chapter 2 and finite-foundation work

| Note | Work |
| --- | --- |
| 38 | **Partially discharged later milestone.** Permanent stochastic examples exercise the PMF-facing results; add a matrix bridge only when majorization/Birkhoff consumers exist. |
| 39 | Plan canonical/minimal sufficiency, support-aware statistic comparison, and later iid/count-statistic or measurable extensions. |
| Unnumbered | Chunk 7 owns finite log-sum, KL convexity, entropy concavity, and MI input/channel convexity. C13 Pinsker and C14 quantitative continuity are complete. C15.01 supplies the topology/simplex foundation; C15.02 supplies the validated TV convergence bridge; C15.03 adds fixed probability-map continuity. C15.04 added finite information continuity and actual maximizing-input consumers; C15.05 completed its cumulative qualification. C18.01 supplies finite-product and iid entropy identities. C18.02 supplies product/iid KL formulas and is complete by its private record. C18.03 supplies arbitrary-input conditional-output entropy with initial producer/C1 qualification passed; contextual self-review and separate reassessment are complete. C18.03 and its review are complete by the actual private completion record, freshly verified at C18.04 intake. C18.04 implements channel MI and is complete by the verified private record. C18.05 implements conditional tuple subadditivity and general-observation independent-source MI tensorization; its current review/closure status is in Section 12. |

The finite-family phase is complete, independently validated, and checkpointed
as `7b5f0db`. Completed Chunk 8 closed the approved finite conditional-CMI,
conditional-KL chain-rule, and mutual-independence equality gaps without
adding topology or continuity. Completed C13 supplies bounded Pinsker results;
completed C14 supplies the bounded quantitative continuity family. C15.01 adds
the PMF topology/simplex/compactness foundation. C15.02 adds its TV convergence
bridge; C15.03 adds fixed-channel continuity and C15.04 adds finite
information continuity and actual MI attainment. C18.03--C18.04 implement the
selected channel tensorization endpoints; C18.05 implements conditional tuple
subadditivity and independent-source MI tensorization for one general finite
observation, with its review/closure status in Section 12. Global indexed-family
independence and broader conditional-KL variants remain separate future phases
governed by their recorded pressure and approval rules.

### Broader information-theory work

| Note | Work |
| --- | --- |
| 5 | Add Kraft-McMillan and other coding material in a later coding layer. |

**Historical finite-Fano/C21 scope snapshot.** The completed finite-Fano theorem layer excludes channel powers, stationary
processes, entropy rates, capacity, AEP, typicality, method of types,
source/channel coding, and nontrivial network converses. These are outside
Chunks 5-8; finite blocks, finite-iid AEP and one-shot source coding have since
been delivered, and C21.01--C21.04 achievability, both converses and the
operational entropy threshold are closed with their reviews. Actual consumers
and qualification evidence are recorded in Section 0 and the C21 handoff;
selected C21.05 has initial authorized clean/API qualification. Final candidate qualification, readiness, cumulative acceptance and closure are established only by `.lit-review/setup/c21-05-completion-20261023.json` and its linked actual current-candidate validation/API applicability, genuine original independent report, complete seventeen-criterion matrix, substantive parent reconciliation and final-source qualification. This wording asserts no future PASS or closure.
The proposed post-release map selects finite blocks, finite-iid AEP,
fixed-length source coding, information capacity, and a weak channel converse;
stationary processes, entropy rates, types, channel achievability, and network
theorems remain outside it. Note 5's variable-length/Kraft-McMillan work is not
discharged by selecting fixed-length coding.

### Downstream certificate work

| Note | Work |
| --- | --- |
| 7 | **Transferred downstream.** Keep PSITIP/oXitip-style infrastructure outside LeanInfoTheory unless a reusable abstraction receives explicit review. |
| 11 | **Transferred downstream.** Certificate-specific independence, functional-dependence, and Markov constraints. |
| 12 | **Transferred downstream.** Primitive recognition/autotagging. |
| 13 | **Transferred downstream.** External certificate import and untrusted parsing. |

The old notes remain in the chronological project log as historical design
records. Step 4 reassigns their implementation ownership downstream; they are
not pending LeanInfoTheory release work.

### Channel and Markov proof-pressure-deferred API work

| Note | Triggered question |
| --- | --- |
| 21 | Add a coherent injective MI relabeling family only after repeated augmentation proofs. |
| 25 | **Partially discharged by C9.05:** deterministic postprocessing has the approved theorem and private consumers. Additional atom-level, constant/self-independence or public orientation conveniences remain consumer-triggered. |
| 27 | Add conditional-independence symmetry, closure, or representation conveniences only at their recorded consumer triggers. |

### Other proof-pressure-deferred API work

| Note | Triggered question |
| --- | --- |
| 19 | Promote the private deterministic-entropy decomposition only after a genuine second consumer. |
| 22 | Add a general real-KL zero iff under explicit `klDiv != top` only after repeated branch-elimination proofs. |
| 23 | Generalize uniform-reference KL to infinite ambient alphabets only when finite-support consumers need it. |
| 24 | Extract strict-Jensen equality infrastructure only after another extremization proof repeats it. |
| 30 | **Partially discharged.** `PMF.channelJoint_eq_iff_eq_on_support` and C12's `PMF.channelExtension_eq_iff_eq_on_support` handle induced joint and whole triple laws. Broader weighted null-fiber laws and opposite reconstruction orientation still require repeated use. |
| 31 | **Constructor/ownership question discharged by C17.01--C17.04.** The lightweight PMF owner and independent elementary/semantic consumers retain exact old binary-law compatibility. Raw-channel architecture and minimal API remain standing guardrails; further aliases require Note 14 consumer pressure. |
| 32 | Add subtractive or reversed Markov information-loss forms only after quantitative proofs require them. |
| 33 | **Partially discharged.** The conditional-entropy DPI equality branches are complete; strict-loss variants remain consumer-deferred. |
| 34 | Keep stochastic-channel processing PMF-first until a natural random-variable coupling contract appears. |
| 35 | Keep finite KL equivalence relabeling private until a second caller needs it. |
| 36 | Keep bind-support monotonicity private until repeated production use. |
| 37 | Add `[Finite]` posterior wrappers or weighted fiber-KL expansions only after repeated consumers. |
| 40 | Add a generic common-bind-recovery KL retraction theorem only after an independent non-sufficiency consumer. |

### Possible mathlib upstreaming

- Generic PMF map, support, or finite-measure lemmas may be upstream candidates
  after their contracts stabilize.
- Re-run the semantic bridge audit on every mathlib upgrade before extending a
  local helper family.
- Substantial project-facing definitions should remain local until names,
  assumptions, and downstream use are stable.
- Certificate syntax and external import are not current upstream targets.

### Documentation and website work

| Note | Work |
| --- | --- |
| 9 | Maintain current local signature-bearing API docs separately from frozen-route staging; C10.07 requires a real two-pass result bound to its final source. Later add theorem-level leanblueprint data, a blueprint PDF, and optional equation-expanded pages if justified. Also consider a structured source for repeated status fragments and complete verified module-summary metadata. |
| 10 | Add `CONTRIBUTING.md`, beginner tasks, issue labels, and upstream guidance before broad contributor outreach. |
| 28 | Later improve opt-in example pedagogy: the side-information recovery example, `KLTop` absolute-continuity notation, and, only if compact, matched numerical Boolean examples exhibiting strict MI input concavity and channel convexity. Preserve existing declarations and avoid new core helpers solely for pedagogy. |

Routine website redesign is not current work. Existing pages should be kept
accurate and regenerated after public Lean declarations or imports change.
C5.19 completed the Chunk 5 refresh; `C6.23` completed the Chunk 6 refresh;
`C7.21` completed the corresponding Chunk 7 refresh without redesigning the
site.

### Speculative research directions

- topology and continuity questions beyond the selected C15 scope, including
  support-sensitive KL;
- divergence comparisons beyond the approved finite-PMF Pinsker family;
- tensorization and single-letterization;
- constrained entropy/MI extremization;
- canonical/minimal sufficiency and experiment comparison;
- matrix majorization and Birkhoff-von Neumann bridges;
- downstream network-converse applications.

These are not approved theorem tasks until assigned to a focused phase.

## 14. Completed, Superseded, or Obsolete Future Work

- **Note 1 is closed.** Chunk 6 implemented and independently validated the
  accepted dependent finite-family representation, concrete
  `ShannonEntropyVal`, checked-certificate adapter, examples, generated
  references, and milestone closeout. The note remains as representation and
  architecture rationale; it does not authorize a later chunk.
- **Note 20 is closed.** The proposed elementary MI example module was judged
  redundant; theorem pressure and API probes were sufficient.
- Partially discharged active entries and standing policies with completed
  review events remain in their single primary categories in Section 13.
- **[Superseded]** Earlier claims that semantic bridges, certificate
  validation, independence, DPI, or sufficiency were merely planned are
  historical only.
- **[Superseded]** The original eight-chunk boundaries are not current module
  ownership. See Sections 6 and 8.

## 15. Textbook and Reference Coverage

**[Current] Type probabilities.** Cover and Thomas (1991) §12.1, Theorems 12.1.2–12.1.4, supplies the word formula, class-size input and class bounds. Section 2.3 fixes the relative-entropy zero conventions. The formalization uses empirical-to-prior KL in nats and proves the singular branch in ENNReal. [Source register](references.md#source-selection)

**[Current] C26 source adaptation.** PW24 §§14.1–14.2 supply test
conventions; §14.4 Theorem14.11 supplies randomized attainment. The
[handoff](handoffs/chunk-26.md#mathematical-source-adaptation) records the
rejection/acceptance orientation, common-null convention, zero threshold and
existence-only contract. Current preparation re-read printed284/PDF309 as
text at the registered hash; earlier readings keep their original attribution.

C23.05 read-only support freshly matched both registered PDF hashes and read nine
complete text pages: CT91 §8.1 PDF 206–210 and §8.9 PDF 228; PW24 §17.1 PDF
367–368 and the BEC discussion on PDF 405. Six unique complete pages were visually
inspected in memory: CT91 PDF 207, 209, 210, 228 and PW24 PDF 368, 405. Preferred
Poppler reinspection followed initial in-memory pypdfium2 rendering; no extracts
or rendered images were saved. Capacity expressions use canonical nats, and the
finite converse retains its positive-length/rate division guards. PW24 supplies
uniform-message identity and average-error semantics; the selected BEC fallback
is a private code choice. Its displayed missing erasure weight and uniform-only
optimizer wording at complete erasure are not copied into the correct existing
production entropy/capacity statements. This parent support remains distinct from
the accepted independent review: the reviewer freshly hash-verified/text-read nine
book pages and visually inspected seven complete pages, CT91 PDF 207, 209, 210,
228 and PW24 PDF 367, 368, 405. All three review criteria are satisfied without
findings and substantively reconciled. Parent support has nine text/six visual
pages; reviewer visual inspection includes the additional PW24 PDF 367 page.

**Historical C23.04 reference/qualification snapshot; subsequently closed.**

C23.04 read-only support freshly verified the registered CT91/PW24 hashes and
read all six selected text pages: CT91 §8.9 PDF 226–229 and PW24 §17.4 PDF
373–374. Complete CT91 PDF 228/229 and PW24 PDF 373 pages were also visually
inspected in memory; no renders or extraction artifacts were saved. CT91's
fixed-rate quantitative obstruction is adapted to an eventual lower rate and
canonical nats, deriving denominator positivity from nonnegative capacity.
Its fixed-rate/concatenation discussion and subsequent strong-converse context
do not supply an eventual floor under a merely frequent-gap premise. The
frequent fixed-gap theorem is the project's derived consequence of C23.03's
positive-tolerance cap; it is not attributed as an explicit textbook statement.
The existing Fano API avoids PW24's displayed indicator/success-probability
orientation mismatch. [C23 notes](plans/post-release-chunk-23-notes.md) distinguish
source support from independent proof/API qualification. The accepted reviewer
separately verified registered hashes and extracted relevant reference pages.
Its fresh visual inspection is recorded for CT91 PDF 228–229; the report also
inspected the PW24 PDF 373 weak-converse context. These reviewer observations
remain separate from the parent support's six text/three visual pages. The
three-criterion review and substantive reconciliation passed; fresh final
static/applicability checks and supported closure remain required.

C23.03 read-only support freshly verified both registered hashes and read all
12 selected text pages: CT91 §8.9 PDF 226–229; PW24 §17.4 PDF 373–374 and
§19.1/selected start of §19.2 PDF 396–401. Fresh in-memory visual inspection
covered the complete CT91 PDF 228 and PW24 PDF 373, 398 and 401 pages. No renders
or extracted-text artifacts were saved. CT91's fixed-rate argument motivates the
private derived rate bound needed for arbitrary varying budgets. PW24 supplies
block/rate conventions and distinguishes operational optimizers from information
capacity; C23.03 uses the existing single-letter capacity and nats `codeRate`
without adding operational equality or achievability. The support record and
[C23 notes](plans/post-release-chunk-23-notes.md) distinguish reading evidence
from compiled proof/API qualification and independent review. The reviewer
separately verified the registered hashes, reused its earlier weak-converse
reading, freshly read PW24 PDF 396–401 as text, and visually inspected complete
CT91 PDF 228 and PW24 PDF 373, 396, 398, 400 and 401 pages. These six reviewer
visual checks remain distinct from the parent support's 12 text/four visual pages.
The accepted review and substantive reconciliation passed; final fresh static/
applicability and supported closure duties remain outstanding.

C23.02 read-only source support freshly verified the registered hashes and read
CT91 §8.9, printed 204–207 / PDF 226–229, and PW24 §17.4, printed 348–349 /
PDF 373–374, through UTF-8 text extraction. No fresh visual check is claimed.
CT91's bits-valued Fano constant becomes `log 2` in nats, with arbitrary positive
natural message budgets. The undivided form avoids PW24's division by `1-Pe`
at complete error and follows the existing library Fano API. The extracted PW24
indicator definition and following success probabilities have inconsistent
orientation; C23 uses the existing disagreement-based decoding error. Source
reading is parent support, distinct from the accepted original independent
review, which also inspected the relevant textbook material. See
[references](references.md) and [C23 notes](plans/post-release-chunk-23-notes.md).

C23.01 adapts CT91 §8.5, printed 192–194 / PDF 214–216, and PW24 §17.1,
printed 342–343 / PDF 367–368, as inspected during C23 planning at the registered
hashes. Uniformity belongs to message indices, including encoder collisions;
the decoder is total with no reserved erasure index. The code-law/error owner
uses canonical PMF semantics and nats conventions; its empty-word error differs
from lossless recovery of the unique empty source word. This update claims no
new PDF reading or completed channel-converse proof. See the
[reference register](references.md) and [C23 notes](plans/post-release-chunk-23-notes.md).

### Registered post-release sources

The [mathematical reference register](references.md), added on 2026-09-11,
records exact local files, edition dates, hashes, selected sections, and
source-model adaptations. It distinguishes Cover--Thomas 1991 (`CT91`), the
historically used Polyanskiy--Wu 2022 draft (`PW22`), the preferred 2024 planning
draft (`PW24`), Sason's version-pinned maximal-coupling paper (`SA13`), and
Levin--Peres second edition (`LP17`). Relevant sections informed the proposed
post-release map; neither registration nor planning means an entire source has
been read or formalized. The older section-number citations below remain
historical anchors, not references silently transferred to the newer draft.

C10 inspected LP17 Sections 4.1--4.2 and PW24 Section 7.3 in these exact editions.
Its half-L1/event/test normalization and finite-algebra adaptations are recorded
in the [C10 handoff](handoffs/chunk-10.md#mathematical-sources-and-adaptations).
C11.03--C11.04 source supplies the finite common-mass construction, exact
marginals and exact disagreement, following SA13 Section I and LP17 Section 4.2
as recorded in the approved C11 plan. The finite matrix and event proof make
zero/unit-TV branches explicit; the public formulas and universal inequality
express attained optimality. Those steps are complete by their private records.
C11.05 reuses the existing Fano contract: CT91 Section 2.11, Theorem 2.11.1,
printed pages 38--40 / PDF pages 60--62, and PW22 Section 6.3, Theorem 6.3,
printed page 82 / PDF page 103, support its conditional-entropy bound. The
consumer uses deterministic identity decoding, canonical nats and the existing
singleton-inclusive Lean contract. The PW22 theorem number is not transferred
to PW24. C11.05 and its review are complete by the actual private record;
C11.06 owns cumulative qualification, with exact validation, fresh review and
closure established by its private records. The
[C11 handoff](handoffs/chunk-11.md#mathematical-sources-and-adaptations) records
the source adaptations and their limits. The KL side of binary reduction remains
separate.

C16 reuses the registered PW24 Section 6.1 Theorem 6.1/proof and Section 11.2
Proposition 11.6/proof as product notation and downstream context. The planning
notes retain the exact pages, source hash and original visual inspection. Its
finite PMF normalization/transport proofs do not establish those information or
AEP results. The [C16 handoff](handoffs/chunk-16.md#mathematical-sources-and-adaptations)
records the finite-alphabet adaptation and the typicality/support decision
that was still open at C16 closeout. C19's approved plan now fixes strict supported
typicality with an empty zero-length set. The C16 closeout claimed no fresh
textbook reading.

C20 adapts PW24 section 11.1 (August 16, 2024 edition), especially Remark
11.1 and the success-set split in Theorem 11.4. Replacing permitted erasure
outputs by a fixed source value preserves successes; C20 uses total decoding
and all message indices. Its arbitrary-set finite converse is a reusable
generalization, with nats and explicit integer ceilings. The [C20 handoff](handoffs/chunk-20.md)
records exact source anchors and separates this model from PW22 numbering and
CT91 section 3.2 variable-length expected-description-length coding. These are
recorded source adaptations, not a claim of fresh Step 5 textbook extraction.

C19 uses CT91 Section 3.1, Theorems 3.1.1--3.1.2, and PW24 Section 11.2,
Proposition 11.6, for finite-iid AEP and typical-set probability/counting
bounds. Natural logarithms replace bits, and strict supported typicality is
the documented convention. C19.04 retains the actual event probability in
the finite lower cardinality bound and keeps the width and probability
tolerance independent in the eventual consumer. The [C19 notes](plans/post-release-chunk-19-notes.md)
record exact passages, source adaptations and evidence limits; coding and
integer-rounding theorems remain downstream.

C17 uses PW24 Sections 6.1 and 19.1 for finite conditional-product and repeated
channel conventions. The general product allows nonidentical coordinate
channels; `memorylessChannel` denotes the identical-coordinate specialization.
The [C17 handoff](handoffs/chunk-17.md#mathematical-sources-and-adaptations)
records exact pages, source identity and the distinction between conditional
and input independence. No information bound, capacity or coding theorem is
claimed from these source passages.

### Reviewed during this reconciliation

**Cover and Thomas, Elements of Information Theory, Chapter 2**

- Sections 2.1-2.6 were checked for entropy, conditional entropy, relative
  entropy, MI/CMI relationships, chain rules, Jensen consequences, equality
  cases, and alphabet bounds.
- Section 2.7 was checked for finite log-sum, KL joint convexity, entropy
  concavity, mutual-information concavity in the input law, and convexity in
  the channel. Chunk 7 implements this finite PMF scope; topology and
  continuity are explicitly outside it.
- Section 2.8 was checked for the Markov definition, DPI, deterministic
  processing, equality through the reverse chain, and the conditional
  corollary.
- Section 2.9 was checked for KL contraction, invariant distributions,
  doubly stochastic entropy growth, and the distinction between one-step laws
  and process-level claims.
- Section 2.10 was checked for sufficiency as a reverse Markov condition, MI
  preservation, and minimal sufficiency.
- Section 2.11 was checked for the error indicator, binary entropy term,
  conditional-entropy Fano bound, weaker cardinality bound, and error lower
  bound.

The coverage matrix in Section 6 follows this section order. The local project
uses nats rather than the textbook edition's default bits.

**Polyanskiy and Wu, Information Theory: From Coding to Learning**

- Section 3.5 was checked for prior-free recovery-channel sufficiency, the
  every-prior Markov/MI equivalences, Fisher factorization, and the two-law KL
  equality viewpoint.
- Section 6.3 was checked for finite prediction error, binary/q-ary entropy
  notation, Fano's inequality, randomized estimators, and later converse use.

### Historical reference inputs

Project records state that earlier design work also consulted:

- El Gamal and Kim, Chapter 2, for network-information-theory conventions;
- Yeung, Chapter 2, for entropy identities and the algebraic viewpoint used by
  certificates;
- Csiszar and Korner, early finite-alphabet/channel/divergence chapters;
- Rocq `infotheo`, PFR, and current mathlib APIs for formalization comparison.

These historical consultations inform rationale, but this summary does not
claim that every section of those books was reread at the current baseline.
Consult the exact relevant section when a future theorem depends on it.

### Copyright boundary

This document records topics, theorem families, and conventions only. It does
not reproduce textbook prose or proofs.

## 16. Validation State

**[Development after v0.3.0] Chunk 4.1.1 (C42) qualification.** The C42 validation index maps each approved criterion to the focused modules, permanent callers and historical step records. It identifies the exact-source clean-checkpoint and final independent-review receipts used to establish branch qualification. Checked integration has its own coordinator record. [C42 cumulative evidence and handoff](handoffs/chunk-42.md)

**[Development after v0.3.0] C41 cumulative qualification.** The candidate retains the integrated mathematical surface and all three historical API contracts. The C41 validation index distinguishes the focused and compiled checks, exact-source clean qualification and final reviewer disposition. The private completion record identifies the accepted final source. [C41 validation index](handoffs/chunk-41.md#cumulative-validation-and-checkpoint)

**[Current] Development after v0.3.0.** The development compatibility check preserves the 601, 811 and 918 released declarations while allowing reviewed growth. Published maintenance also requires an exact match to the v0.3.0 capture, including its producer. [Validation commands and matched fixtures](compatibility/README.md#development-after-v030) · [Step 0 plan](plans/shannon-1948-upstream.md#0-enable-compatible-growth-after-v030)

**[Current] v0.3.0 validation.** The clean tagged source retained all 601 v0.1.0 declarations and all 811 v0.2.0 declarations. Its checks covered all 77 module boundaries, the 918-declaration release contract, axiom trust and both integration routes. All nine external callers also built from the public tag. [Release contract](compatibility/README.md) · [C40 qualification and historical limits](handoffs/chunk-40.md)

**[Current] C39.06 independent review.** The parent reconciled the original cumulative assessment of all eighteen criteria. The supported private receipt determines scoped closure. [Evidence and qualifications](plans/release-3-chunk-39-notes.md)

**[Current] C39 cumulative validation.** Fresh warning-as-error builds, retained release comparisons, trust and all-project axioms, documentation and a focused-only external caller passed on the dirty primary checkout. The full clean-checkpoint suite and hygiene remain separately due for C36, C37, C38 and C39. See the [cumulative evidence and review status](plans/release-3-chunk-39-notes.md).

**[History] C39.05 validation.** The numerical and public-interface consumers compiled, as did the separate focused-only caller. The fresh compiled audit retained 918 declarations in 77 supported modules, with 92 root exports and 94 reviewed simp names. The parent reconciled the independent assessments of all six criteria. Final source and closure are recorded in `.lit-review/setup/c39-05-20261124/completion.json`. [Step evidence](plans/release-3-chunk-39-notes.md)

**[History] C39.04 validation.** The incoming 917 declarations are qualified from the exact C39.03 final source. C39.04 focused builds, generic callers and maintained compatibility passed with 918 declarations in 77 modules. The independent reviewer found both criteria satisfied, and the parent reconciled the report. The final source and scoped closure are recorded in `.lit-review/setup/c39-04-20261124/completion.json`. C36, C37 and C38 each retain their separate clean-checkpoint qualification. [C39 evidence](plans/release-3-chunk-39-notes.md)

**[Current] C38.06 review reconciled; final records govern closure.** Prior C38.01–05 completion receipts and original
outputs retain their attribution; they do not substitute for this cumulative
pass. Baseline/source qualification, incoming908/released601/811 retention,
owner/consumer/aggregate builds, generated/static, trust/import/axiom and
documentation gates, and the public-only caller are recorded in
`.lake/compatibility/c38-06-validation-20261118/index.json` (original commands, outputs, actors and source maps; the generated/static records are sealed before review capture). Fresh cumulative review `c38c67f0b6c044aff0a5c5630554d31dc033d7fce7353d68af1a2f19ff7e0db3` marks all four selected criteria and all
seventeen chunk criteria SATISFIED, without material findings. Substantive parent
reconciliation `b95f53aa4c31515e03695a491b0d2712d2657629a66dfbc2fa2abeb722ad930a` agrees. Final exact
source/compiled/pin applicability is governed by
`.lit-review/setup/c38-06-20261118/final-checks.json`; actual C38.06 and chunk closure
are governed by `.lit-review/setup/c38-06-20261118/completion.json`. The current mathematical
surface remains913/76, with94 simp names and root2/5/92. The initial maintained
compatibility FAIL and confirmed duplicate PMF.iid.eq_1 ownership are preserved.
Seven C38-only proof-body conversions correct lazy materialization; mathematical
contracts, imports and acceptance remain unchanged. Isolated corrected probes
passed; fresh corrected maintained reruns pass with their original source-bound receipts. C36, C37 and C38 full clean-checkpoint
suite/hygiene qualifications remain separate outstanding duties.
[Cumulative handoff and limits](handoffs/chunk-38.md)

**[History] C38.05 candidate.** The incoming C38.04 913-row export is qualified
by source-bound reuse against all 257 producer fingerprints, 146 source paths
and nine exact installed pin states. This is not a fresh baseline compilation.
The fresh same-913 export, consumer/focused/full/root audits, isolated public-only
caller and production build pass. All incoming full rows are retained, and the
source/compiled consumer deltas are recorded against the sealed baseline.
Independent review satisfies all five criteria without material findings; parent
reconciliation agrees. Final source qualification/private receipt govern closure.
The unchanged
boundaries are 76 modules, simp 94 and root 2/5/92. C38.06 cumulative
qualification and C36/C37 full clean-checkpoint suite/hygiene remain separate.
[Evidence and limits](plans/release-3-chunk-38-notes.md#c3805--permanent-type-class-consumers-18-november-2026)

**[History] C38.04 candidate.** The incoming 912-row export was qualified by
source-bound reuse against all 252 producer fingerprints and nine installed
pins. Fresh compiled export and focused/full/root controls retain all 912 rows
and add exactly the lower bound: 913 declarations in 76 modules, 94 simp names
and root 2/5/92. Its 257 producer inputs include 25 pinned mathlib source files;
before/after inputs and all nine installed pins agree. The production focused
build and static checks pass. Independent review satisfies both selected criteria
without material findings; parent reconciliation agrees. Final validation and the
private receipt govern scoped closure. Generated/static and exact final-applicability evidence
are recorded separately from these compiled checks. Original failed exploratory
inputs/outputs remain distinct from passing runs. C36/C37 full clean-checkpoint
suite/hygiene qualifications remain outstanding separately.
[Bound evidence and limits](plans/release-3-chunk-38-notes.md#c3804--count-vector-mode-and-entropy-lower-bound-18-november-2026)

**[History] C38.03 checkpoint.** The incoming 911-row export was qualified against
all 251 recorded producer fingerprints and nine pins. Fresh compiled export/control
checks retain every incoming row and add exactly the upper-bound theorem, with
unchanged 76 modules, 94 simp names and root 2/5/92. Primary focused/static and
generated checks pass. Independent review satisfies C38.03-UPPER without material
findings; parent reconciliation agrees. Final source qualification and the private
receipt establish closure. The checkpoint's source/compiled/pin evidence is indexed in the [step notes](plans/release-3-chunk-38-notes.md).
C36/C37 complete clean-checkpoint suite/hygiene qualifications remain outstanding.

**[History] C38.02 checkpoint.** The qualified incoming 909-row export matches all
230 producer fingerprints and nine installed pins. Fresh current export/control
checks retain all 909 rows and add exactly two own-law identities; 251 producer
fingerprints and nine pins remain stable. Focused/full/root audits pass with 76
modules, 911 declarations, 94 simp names and root 2/5/92. Primary focused builds
and static/generated checks pass. Both criteria were independently assessed as
satisfied without material findings, with parent reconciliation retained. Final
source qualification and the private receipt establish closure. This does not replace the C36/C37 outstanding complete clean
suite/hygiene qualification. [Validation record](plans/release-3-chunk-38-notes.md)

**[History] C38.01 checkpoint.** The incoming 908-row export is qualified against
226 unchanged source/compiled/configuration inputs and all nine pinned dependency
states. Its original compiler receipt and exact bytes are preserved; this is
qualified reuse, not a fresh pre-growth export. The new exact-count owner,
count-only consumers and aggregates pass warning-as-error builds. Fresh compiled
comparison preserves all 908 incoming signatures and adds exactly one; focused,
full and root import/attribute/axiom controls pass, with 230 stable producer inputs
and all nine pins unchanged. Generated/static checks pass. The independent reviewer
freshly repeated focused/static checks, inspected the complete signature comparison
and compiled an additional public-only probe. All three step criteria were assessed
as satisfied with no material findings; final documentation/source qualification
and the private completion receipt establish closure. C36/C37 clean-checkpoint qualification
remains separately outstanding. [Validation record](plans/release-3-chunk-38-notes.md)

**[Current] C37.07 cumulative qualification.** Fresh primary focused builds
cover both owners, the permanent example, Examples/Shannon and the light root.
Generated/static, released 601/811 compatibility, full trust/import/axiom and
documentation gates passed. A source-bound cumulative export compares all
888 incoming C36 rows with the 908-name current interface and its twenty
additions. The controls retain 74 supported modules, 94 reviewed simp names,
root 2/5/92 and example exclusion from both supported umbrellas. Exact receipts,
source/configuration fingerprints and all nine dependency states are indexed
under `.lake/compatibility/c37-07-validation-20261117/` and the corresponding
private step directory. The independent public caller and compiled audits keep
their own actors and source identities. The fresh cumulative review covers all
seventeen approved criteria; its original, reconciliation, final applicability
and actual closure are determined by the Section 0 completion pointer.
C37 has no authorized clean checkpoint: the complete clean suite and hygiene
remain outstanding. C36's own clean-checkpoint qualification remains outstanding
and is not supplied retroactively. API-doc generation, exact-commit external
consumers and publication are separate. [Maintained handoff](handoffs/chunk-37.md)

**[History] C29.05 cumulative qualification.** The main source remains the
Desktop checkout with prior work preserved. C29.01–C29.04 have supported closures;
Step 4's final doc-only correction has a fresh 848-row export identical to its
review-source export, with the earlier full trust qualified to that final source.
The cumulative matrix covers fourteen execution criteria. Main focused/static/
documentation checks and clean-candidate full-suite runs retain their actual
commands, actors, source bytes and dependency pins. The clean checkpoint requires
separate exact authority; the previous C28 grant does not authorize a C29 commit.
The candidate, every amendment and full rerun, original cumulative review,
reconciliation and final applicability have separate records under
`.lit-review/setup/c29-05-20261110/`. The actual completion pointer in Section 0
establishes closure when present. The released 601/811 and C28 842 comparisons,
all 848 incoming records, all focused imports, root 2/5/92, reviewed simp 94 and
all-project axioms remain cumulative controls. API-doc generation and publication
are separate.

**[History] C28.05 cumulative qualification.** Main focused/trust/documentation
and static results, retained names and candidate correspondence are attributed
under `.lit-review/setup/c28-05-20261110/`. The full suite needs a separately
authorized clean snapshot and repeats after amendment. C28.01–C28.04 results
retain their actors/sources. Candidate checks, cumulative review and closure
supply no credit before their actual records exist. The maintained handoff and
matrix cover all thirteen criteria. API-doc generation and publication are separate.

**[History] C27.06 cumulative qualification.** The actual check results and
source/pin correspondence live under `.lit-review/setup/c27-06-20261108/`.
The complete development suite requires an expressly authorized clean
candidate and repeats after any amendment. Fresh main/candidate runs,
applicable earlier results and independent reviewer checks keep their actors
and source identities. The maintained handoff and matrix describe all
thirteen criteria. Preparing them predicts no clean-suite result, cumulative
verdict or closure; the private completion pointer in Section 0 determines
actual acceptance. Full API-doc generation and publication are separate.

**[History] C27.01 intake.** Before the new public declarations, the main
checkout matched all 352 C26 candidate files, the 147 validation inputs and
nine dependency pins. C27.01 compares its new compiled surface against C26's
832 named records and the two published contracts. The step notes identify
the exact validation, review and closure evidence as it becomes available.

**[History] C26.06 cumulative qualification.** Current commands, raw outputs,
validation inputs/pins, 601/811 retained comparisons and exact C25-828/full
focused visibility checks are retained under .lit-review/setup/c26-06-20261107/.
The full clean suite requires the separately authorized candidate and repeats
after amendments. Fresh runs, applicable earlier evidence and independent
reported checks remain distinct. The actual completion.json and linked
source-matching checks/report/reconciliation alone establish cumulative
closure. The separate full API-doc milestone and publication are not implied.

**[History] C23.06 pre-qualification snapshot — 2026-10-25.**

Step 5 passed its recorded focused/aggregate, interface/static/documentation and
compiled-trust checks, accepted original review and final applicability, and is
closed by its actual supported record. These source-specific results do not
replace Step 6. No exact clean checkpoint or current API-doc milestone is approved
or run yet. Once separately approved, the complete maintained routine must run on
the exact clean committed candidate and again after every amendment; the separate
API command must complete both actual build/check passes and all 36 new rendered
declarations must be inspected. Source/configuration/dependency/output identities
and primary/clean correspondence govern applicability. Readiness, fresh original
review of all 21 criteria, reconciliation, final capture and supported C23.06
closure remain pending. See the [handoff](handoffs/chunk-23.md) and
[API documentation contract](api-documentation.md).

**[History] C23.05 qualification wording before supported closure — 2026-10-25.**

Finite standard-channel consumer03 and same-family composition02 passed with
warnings as errors. Composition02 completed cleanly in 16.640 seconds; the first
composition check elaborated its proofs but failed two style warnings, corrected
without changing the statement or proof meaning. The maintained eight-target
producer/consumer/Shannon/Examples build passed in 45.816 seconds. Three focused
contract probes and the full-Shannon probe passed all 23/7/6 C23 contracts, actual
owners, allowed axioms and intended focused exclusions. Probe01 incorrectly
expected legacy rate/unit names through lighter ChannelCode; corrected02 verifies
their absence there and presence where imported. This was a probe correction,
with no API/dependency change or passing credit from the failed attempt.

All four maintained generation commands passed with return code 0 and empty
stderr: current API, frozen-v0.1.0 nonwriting check, blueprint and website index.
Input hashes were identical during generation and frozen manifest bytes unchanged.
Static01 passed in 15.275 seconds, including both generated-artifact checks,
20 HTML files, 1256 links and all 34 website tests. Documentation01 passed all
five README/four guide examples with warnings as errors in 176.26 seconds. Source
counts remain 811 declarations in 57 supported owners, 92 root exports and 94
reviewed simp names. The generation record preserves its initial no-write tool
timing diagnostic separately; only the corrected actual run supplies passing
credit. Later private proof-local/style changes are covered by fresh actual
generated/static checks rather than assumed applicable automatically.

Full maintained compiled trust, started at `2026-10-25T14:25:17Z` on 124 captured
compiled inputs, passed in 2867.5190156000317 seconds: 601 retained types, 57 direct
imports, the 811-declaration/94-simp environment, 92 root exports/689 exclusions
and 4064 safe local constants across all 106 modules. Only `propext`,
`Classical.choice` and `Quot.sound` occur. Actual result SHA-256:
`3d886d80c878542976d0cd6872f58a63e8c60e17a21b7708b7adea481eda288e`.
The narrow reviewed-source applicability file SHA-256 is
`c77894834c31a803d7f8ddca2d5a6d78e8e66105609ac607347203b85e8f45c6`;
this does not replace the still-required final applicability checks.

The genuine original report for reviewed source
`ea32ab4e026967b3279a127ecf9e6c5549d997afc74f926082a586b31ba5c29b`
is valid at capture
`bded7be29b38c550be9efd7df5e93f5817957497649130ca7615987411356fbc`.
All three original criteria are satisfied with no findings. Core reconciliation
is `1f94393022a594e670cea714c9f12048d0d479413dc64c9222c51270df5d762c`;
the parent separately reconciled the criterion assessments, all eleven observations,
earlier dispositions and stated limits. Ten reviewer observations passed; an
initial JSON-shape diagnostic failed and was not used as passing evidence.

The reviewer independently ran nine stdin checks: all three complete consumer
texts, five focused owners and one full-Shannon probe. These checked 36 C23 plus
17 legacy interfaces, actual owners, the empty C23 simp surface and allowed axioms.
Its own static validation and all nine documentation examples passed. It verified
all 124 compiled trust inputs, nine supplements, nine clean dependency HEADs and
the compiler, and inspected the complete parent trust record. It did not rerun
artifact-producing trust or reconstruct all 291 reviewed-source entries; the
parent separately checked their exact equality. Fresh final static validation,
final applicability and capture are still required. Supported C23.05 closure is
authoritative only through actual
`.lit-review/setup/c23-05-completion-20261025.json` when present. No C23.06 clean
checkpoint/current API-doc gate, C24 or publication is selected.

**[History] C23.04 qualification wording before supported closure — 2026-10-25.**

Corrected producer02 and consumer02 passed with warnings as errors. The
maintained four-target producer/consumer/Shannon/Examples aggregate build passed
in 53.307 seconds. All four new signatures, allowed-axiom dependencies and
actual owners passed through focused and full Shannon imports; the full-umbrella
legacy `codeRate`/`natsToBits` owner checks passed. All four generation commands
passed, including the nonwriting frozen-v0.1 check. Source/static validation
passed at 107 Lean files, 57 owners, 811 declarations, 92 root exports and
94 reviewed simp names; website checks covered 20 HTML files, 1255 links,
two JSON payloads, 28 curated links and all 34 tests with zero advisories.
The three known CRLF notices are retained diagnostics. Documentation01 passed
all five README and four website-guide examples with warnings as errors,
return code 0 and empty stderr in 162.510 seconds.

Initial index-inference and consumer simplification/tactic-warning failures
remain corrected history, not passing evidence. Full maintained trust started
at `2026-10-25T12:09:15.114841Z`, with its 124 compiled-input fingerprint retained;
the actual run subsequently passed with return code 0, empty stderr and
2309.736658500042 seconds elapsed. It preserved 601 retained types, checked all
57 direct imports and the 811-declaration/94-simp environment, retained 92 root
exports with 689 opt-in exclusions, and audited 4028 compiled local constants
in 106 modules using only `propext`, `Classical.choice` and `Quot.sound`. Its
actual result SHA-256 is
`d4f71e9eeaccc40cd4787b81d1c2b06c5c16cf837e34798e22f19ffebd7561b4`.
The recorded reviewed-candidate applicability SHA-256 is
`85bdeebefb6e30e1a1f61ba37eb9d0854dd7f544643b2e1dbd9c0bc27a60f5f2`;
that correspondence check does not replace post-refresh final applicability.

The accepted original report was classified valid at capture
`5d8b8fd4aebc2bc1db62256ed10b5c0aa702c70a539475d39414b87a0d23eb0c`.
All three criteria are satisfied, with no findings and all ten reviewer evidence
records passing. The reviewer's five stdin checks covered producer and consumer
text separately, focused/full-Shannon signatures and allowed axioms for all six
public asymptotic interfaces, and owner/closure checks. Its own static and all
nine documentation checks passed. The reviewer independently verified 124 trust
inputs, nine supplemental files, nine clean pinned dependencies and the compiler.
The parent separately checked all 291 reviewed source/environment entries
unchanged before this final documentation refresh; this is not represented as a
reviewer rehash of the complete inventory. Core and substantive reconciliation
is complete at
`4628f9dfdcbe170c82e4a8e1b03216d3bb80c06c5353f5b981993bde98ff7d81`.
No mathematical/API correction is selected. Fresh final static and
documentation/source applicability checks are still required before final
capture. Supported closure is authoritative only through the actual
`.lit-review/setup/c23-04-completion-20261025.json` when it exists; neither final
qualification nor closure is predicted. Closed C23.03 evidence retains its own
source identity and does not qualify the new C23.04 surface.

**[History] C23.03 qualification wording before supported closure — 2026-10-25.**

Maintained focused producer and consumer builds passed without warnings after
one consumer dependent-transport error was corrected locally and preserved as a
failed attempt. The maintained finite/asymptotic producer/consumer and
Shannon/Examples aggregate build passed. Both actual public signatures,
allowed-axiom dependencies and owners passed focused-import probes. Generated
artifacts and static validation passed at 807 declarations in 57 supported
owners, with 92 root exports and 94 reviewed simp names; the static run checked
107 Lean files, 1251 website links and all 34 website-checker tests.
Both signatures and allowed axioms also passed through the full Shannon
umbrella, with new and legacy rate/unit owner checks. Documentation validation
passed all five README and four website-guide examples. The actual initial
records are `.lit-review/setup/c23-03-focused-all-01.json`,
`.lit-review/setup/c23-03-focused-signatures-01.json`,
`.lit-review/setup/c23-03-umbrella-signatures-01.json`,
`.lit-review/setup/c23-03-static-01.json` and
`.lit-review/setup/c23-03-documentation-01.json`. Full maintained trust passed
in 1975.204 seconds, retaining 601 signatures, all 57 direct imports, the
807-declaration/94-simp environment, 92 root exports and 685 opt-in exclusions.
The whole-project audit covered 3969 compiled local constants in 106 modules,
using only `propext`, `Classical.choice` and `Quot.sound`. The actual result
SHA-256 is `5c41c9e904a7cdf360780bab3db59d222d7be22d93cb5aa098070cf1ba81aa8d`.

The accepted original independent report was classified valid at capture
`0ca859cd8e475c2646cd34521aa8f489e11a4a1baede413d05c2082821b0936e`.
All four criteria are satisfied, with no findings; all 11 reviewer evidence
records passed. Reviewer-owned source, focused/full-interface signature/axiom/
owner probes, static checks and all nine documentation examples passed. The
reviewer independently rehashed 124 trust inputs, six supplemental files and
nine clean pinned dependencies; the separate parent attestation covers the
complete 291-entry source/environment inventory. Textbook inspections/reuse
retain their actors and page scopes in Section 15. Substantive reconciliation
is complete at `516f5cdbadaba3cba790dfdfcf524a8424449a6f34a15f0486f43f0a01e38cc9`.
No mathematical correction is selected. Final fresh static validation and
documentation/source applicability are still required before final capture.
Supported C23.03 closure is authoritative only through the actual
`.lit-review/setup/c23-03-completion-20261025.json` when it exists. No final
static result or completion is predicted; later-step, clean-checkpoint and
expensive API-documentation authority remain separate. Earlier
C23.02 results remain attributed to that closed step and its own source.

**[History] C23.02 qualification wording before supported closure — 2026-10-24.**

Maintained warning-as-error producer/consumer and Shannon/Examples aggregate
builds passed. All seven signature/axiom probes passed through both the focused
owner and full Shannon umbrella, retaining the intended raw-law/DPI assumptions,
finite-converse budget assumptions and positive denominators only for divided
forms; dependencies use only `propext`, `Classical.choice` and `Quot.sound`.
Static/generated validation passed at 805 declarations in 56 supported owners,
with 92 root exports and 94 reviewed simp names. Documentation validation passed
all five README and four website-guide examples. Actual results are retained in
`.lit-review/setup/c23-02-focused-all-01.json`,
`.lit-review/setup/c23-02-focused-signatures-01.json`,
`.lit-review/setup/c23-02-umbrella-signatures-01.json`,
`.lit-review/setup/c23-02-static-01.json` and
`.lit-review/setup/c23-02-documentation-01.json`. The full maintained trust run
completed with return code 0, empty stderr and 1999.4491596000153 seconds elapsed.
It preserved all 601 retained signatures, checked all 56 supported direct imports
and the 805-declaration/94-simp environment, retained 92 root exports with 683
opt-in declaration exclusions, and audited all 3935 compiled local constants in
104 modules using only the three allowed axioms.

The accepted original independent report for
`lit-review:C23:execution:c23-02-r1-20261024` binds R
`2618c9b1562f59c917c6d2aed1b2c278953886a19ec1e7be7824fa5ac496cca5`.
Its original capture
`4348bfbea03b5825f8c180fafe0a40b481b35c98f060c715dce1f6a0e180aab7`
was classified valid: all four criteria are satisfied and there are no findings.
The reviewer independently rechecked 122 trust inputs and nine installed
dependencies, current producer/consumer source, all seven interfaces/axioms/owners,
static/documentation checks and relevant textbook material. The parent completed
substantive reconciliation in
`.lit-review/setup/c23-02-substantive-reconciliation-20261024.json`. Reviewer
checks and the parent's full maintained trust run retain their distinct actors.
Final documentation applicability, final validation and supported C23.02 closure
remain conditional on the actual
`.lit-review/setup/c23-02-completion-20261024.json` and linked evidence; no final
static result or closure is predicted. Clean checkpoint and expensive API-doc
qualification remain the separately authorized C23.06 milestones.
C23.01's completed validation/review remains attributed to its own actual
completion record and source; it does not qualify the new C23.02 declarations.

**[History] C23.01 qualification wording before supported closure — 2026-10-24.**

Initial maintained producer/consumer and Shannon/Examples aggregate builds,
static/generated checks, all five README and four website examples, and all 23
focused/umbrella signature/axiom probes passed. The compiled compatibility audit
preserves all 601 retained types and current ownership/import boundaries.
Inventory is 798 declarations in 55 supported owners, with 92 root exports and
94 reviewed simp names. At initial review capture, the full maintained trust
sequence remains in progress. The actual C23.01 completion record and linked
source-bound review, reconciliation, final validation and applicability determine
the final outcome; this text predicts no closure. The completed trust result
passed all 55 direct-import probes, supported/root boundaries and all 3888
compiled constants. The received original independent report assessed all four
criteria as satisfied; its optional map-status finding is corrected before F.
Historical C22 clean/API checks below keep their original candidates and actors;
they do not qualify changed C23 code. C23.06 retains the separately authorized
clean-checkpoint and expensive API-documentation milestones.

**[History] C22.08 milestone wording before supported closure — 2026-10-24.**

C22.01–C22.07 and their reviews are closed by actual source-bound records.
Only C22.08 is selected. The maintained [C22 handoff](handoffs/chunk-22.md) records the
26 public additions, four owners, permanent consumers, source adaptations and
C23's two arbitrary-input bounds. Inventory remains 775 declarations in 54
owners, with 92 root exports and 94 reviewed simp names.

The lead separately approved the exact 26-path local checkpoint, bounded
review/evidence amendments, reuse of the inspected validation checkout and
the current two-pass API-documentation milestone. The full maintained clean
routine passed on the initial scoped checkpoint. The actual API gate completed
both build/check passes with reviewed Zig 0.16.0 and local file links; all 26
rendered signatures, hypotheses, docstrings, owners and source links were read.
Private C22.08 records retain actual commands, outputs, source/configuration/
dependency identities and any failed attempts separately. These are cached
local validations, not cold builds or publication.

The checkpoint excludes unrelated intake files and the pre-C22 relocation-log
entry, preserving their working bytes. Every necessary amendment requires the
entire clean routine again and renewed API applicability. The cumulative review
request must bind the current qualified candidate, not merely these earlier
milestone results. The raw consumer's synopsis correction changes no proof,
declaration or import; the current checks cover its changed file bytes.

Qualification and readiness evidence is prepared on the recorded inputs.
Actual source-bound independent review of all 26 criteria, substantive
reconciliation of every report and finding, final applicability and closure
are established only by `.lit-review/setup/c22-08-completion-20261024.json`
and its linked actual evidence. This wording asserts no future review result
or closure. Every amended checkpoint requires the full clean rerun and renewed
API applicability before qualification. C23 has not started, operational
capacity equality is outside C22, and release qualification remains after C24.
No push or publication is authorized.

**[History] C22.07 validation and independent review; subsequently closed, 2026-10-24.**

C22.07's focused producer/consumer and aggregate build, all 26 public
signature/axiom probes through focused imports and the full Shannon umbrella,
documentation-example checks, static/generated checks and the full compiled
compatibility/trust audit passed on the repaired recorded inputs. The fresh
original independent review assessed all three criteria as satisfied with no
findings on that repaired source; the parent
reconciled those assessments against source and evidence. Current inventory
is 775 declarations in 54 owners, with 92 root exports and 94 reviewed simp
names preserved. Failed implementation attempts remain separate from the
corrected source checks and successful maintained builds.
This is validation-ready status. Final source applicability and scoped closure
are established only by `.lit-review/setup/c22-07-completion-20261024.json`
when present, including fresh final static/scope checks and exact R-to-F
comparison. C22.08 has not started and retains the cumulative clean routine
and separately authorized current two-pass API-documentation qualification
and maintained handoff. C23 has not started. See C22 notes sections 21–22.

**[History] C22.06 validation and independent review; subsequently closed, 2026-10-24.**

C22.06's six-target producer/consumer and aggregate build, focused and
umbrella public signatures/axioms, all nine documentation examples, static/generated
checks and the full compiled compatibility/trust audit passed on recorded inputs.
The original independent review assessed all three criteria as satisfied with
no findings; the parent reconciled those assessments against source and evidence.
Current inventory is 771 declarations in 54 owners, with 92 root exports and
94 reviewed simp names preserved. Failed and inconclusive implementation attempts
remain separate from the corrected source checks and successful final builds.
This is validation-ready status. Final source applicability and scoped closure
are established only by `.lit-review/setup/c22-06-completion-20261024.json`
when present, including fresh final static/scope checks and exact R-to-F
comparison. C22.07 onward has not started. C22.08 retains cumulative clean and
current two-pass API-documentation qualification. See C22 notes sections 19–20.

**[History] C22.05 validation and independent review; subsequently closed, 2026-10-24.**

C22.05's six-target producer/consumer and aggregate build, focused and
umbrella public signatures/axioms, all nine documentation examples, static/generated
checks and the full compiled compatibility/trust audit passed on recorded inputs.
The original independent review assessed all three criteria as satisfied with
no findings; the parent reconciled those assessments against source and evidence.
Current inventory is 768 declarations in 54 owners, with 92 root exports and
94 reviewed simp names preserved. Failed and stalled implementation probes
remain separate from the corrected source checks and successful final builds.
This is validation-ready status. Final source applicability and scoped closure
are established only by `.lit-review/setup/c22-05-completion-20261024.json`
when present, including fresh final static/scope checks and exact R-to-F
comparison. C22.06 onward has not started. C22.08 retains cumulative clean and
current two-pass API-documentation qualification. See C22 notes sections 17–18.

**[History] C22.04 validation and independent review; subsequently closed, 2026-10-24.**

C22.04's final four-target producer/consumer and aggregate build, focused and
umbrella signature/axiom probes, all nine documentation examples, static/generated
checks and the full compiled compatibility/trust audit passed on their recorded
inputs. Independent review assessed all three selected criteria as satisfied with
no findings; the parent reconciled those assessments against source and evidence.
Current inventory is 764 declarations in 53 owners. The compiled audit confirms
the preserved 92 root exports and 94 reviewed simp names. The failed consumer
invocation, corrected probe and subsequent source builds remain separate records;
the parent proof refinement retains its own passing build evidence.
This is validation-ready status. Final source applicability and scoped closure
are established only by `.lit-review/setup/c22-04-completion-20261024.json`
when present, including fresh final static/scope checks and exact R-to-F
comparison. C22.05 onward has not started. C22.08 retains the separate cumulative
clean and current API-documentation milestone. See C22 notes sections 15–16.

**[History] C22.03 validation and independent review; subsequently closed, 2026-10-24.**

C22.03's four-target producer/consumer and aggregate build, early focused and
umbrella signature/axiom probes, all nine documentation examples, static/generated
checks and the full compiled compatibility/trust audit passed on their recorded
inputs. Independent review assessed all four selected criteria as satisfied with
no findings; the parent reconciled those assessments against source and evidence.
Current inventory is 762 declarations in 52 owners. The compiled audit confirms
the preserved 92 root exports and 94 reviewed simp names. Earlier failed attempts
and successful corrections remain separate records.
This is validation-ready status. Final source applicability and scoped closure
are established only by `.lit-review/setup/c22-03-completion-20261024.json`
when present, including fresh final static/scope checks and exact R-to-F
comparison. C22.04 onward has not started. C22.08 retains the separate cumulative
clean and current API-documentation milestone. See C22 notes sections 13–14.

**[History] C22.02 validation and independent review; subsequently closed, 2026-10-24.**

C22.02's corrected four-target build, focused and umbrella signature/axiom
probes, all nine documentation examples, static/generated checks and the full
compiled compatibility/trust audit passed on their recorded inputs. Independent
review assessed all three selected criteria as satisfied with no findings; the
parent reconciled those assessments against the source and evidence.
Current inventory is 759 declarations in 51 owners. The compiled audit confirms
the preserved 92 root exports and 94 reviewed simp names. Earlier producer and
consumer failures remain separate records from their successful corrections.
This is validation-ready status. Final source applicability and scoped closure
are established only by `.lit-review/setup/c22-02-completion-20261024.json`
when present, including fresh final static/scope checks and exact R-to-F
comparison. C22.03 onward has not started. C22.08 retains the separate cumulative
clean and current API-documentation milestone. See C22 notes sections 11–12.

**[History] C22.01 validation and independent review; subsequently closed, 2026-10-24.**

C22.01's corrected producer/consumer and aggregate builds, focused and umbrella
signature probes, all nine documentation examples, static/generated checks and
the full compiled compatibility/trust audit passed on their recorded inputs.
Independent review assessed all four selected criteria as satisfied with no
findings; the parent reconciled each assessment against the source and evidence.
Current inventory is 756 declarations in 51 owners; the compiled audit confirms
the unchanged 92 root exports and 94 reviewed simp names. The initial style
warning and the successful `let` correction remain separate retained results.
This is validation-ready status. Final source applicability and scoped closure
are established only by `.lit-review/setup/c22-01-completion-20261024.json`
when present, including fresh final static/scope checks and the exact R-to-F
comparison. The clean cumulative routine and current API-documentation milestone
remain C22.08; no later step is selected.
Earlier C21 evidence keeps its original source attribution. See C22 notes sections 9–10.

**[History] C21.05 cumulative qualification snapshot; closed by its original completion chain, 2026-10-23.**

The separately authorized initial checkpoint `463021c1493dd2b28e0730dc64fbace3fd29a67a` passed the complete maintained clean routine. Both actual local API build/check passes and the parent inspection of all four new elaborated declarations passed on their recorded inputs. That initial candidate is validation-ready. Final candidate qualification, readiness, cumulative acceptance and closure are established only by `.lit-review/setup/c21-05-completion-20261023.json` and its linked actual current-candidate validation/API applicability, genuine original independent report, complete seventeen-criterion matrix, substantive parent reconciliation and final-source qualification. This wording asserts no future PASS or closure. Every amended checkpoint, including the evidence updates here, requires the complete clean rerun and renewed API applicability before qualification; these initial results do not qualify later writes automatically. The final checkpoint identity belongs in that actual evidence chain, not in a prediction of a commit containing this text.
Prior source-bound Step 4 checks and closure remain valid predecessor evidence;
they do not substitute for these cumulative gates. See Section 0 and the
[maintained handoff](handoffs/chunk-21.md).

**[History] C21.04 final candidate qualification; subsequently completed by its private record, 2026-10-23.**

Validation: C21.04 producer and four-target consumer/aggregate builds, all nine documentation examples, static/scope checks and compiled compatibility/trust qualification passed on their recorded inputs. The candidate is validation ready; final-source qualification and applicability require their actual evidence. Review: The original independent C21.04 report is accepted and reconciled, with all four criteria satisfied. Closure remains subject to the actual private completion record and its linked source-bound certificate. Actual evidence,
failures and applicability: Parent producer, static/scope, all nine documentation examples and full compiled compatibility/trust gates passed; actual c21-04 records retain commands, actors and complete outputs. The support implementer owns passing four-target `c21-04-focused-02.json`; failed attempt 01 retains its full output and earlier consumer source identity. Trust source/configuration/dependency identities matched before, after and at readiness; passing focused hashes also match current inputs. These are dirty-tree local checks with available caches; independent review is reconciled; final-source applicability remains a separate evidence obligation.

Generated inventory is 749 declarations in 50 owners, 92 root exports and 94
reviewed simp names. Prior Step 3 closure does not qualify the changed
producer/consumer automatically. Step 4 closure requires its private completion
record. Full clean/current API qualification and cumulative review remain
C21.05.

**[History] C21.03 final candidate qualification; subsequently completed by its private record, 2026-10-23.**
Validation: C21.03 producer and four-target consumer/aggregate builds, all nine documentation examples, static/scope checks and compiled compatibility/trust qualification passed on their recorded inputs. The candidate is validation ready; final-source qualification and applicability require their actual evidence. Review: The original independent C21.03 report is accepted and reconciled, with all three criteria satisfied. Closure remains subject to the actual private completion record and its linked source-bound certificate.
Actual evidence, failures and applicability: Parent producer, static/scope, all nine documentation examples and full compiled compatibility/trust gates passed; actual records are `.lit-review/setup/c21-03-producer-initial.json`, `static-qualified.json`, `scope-qualified.json`, `documentation-initial.json` and `trust-initial.json` with the same c21-03 prefix. The support implementer owns the four-target passing `c21-03-focused-03.json`; failed attempts 01 and 02 retain full outputs and their earlier source hashes. Trust source/configuration/dependency identities matched before, after and at readiness. These are dirty-tree local checks with available caches. Independent review is reconciled; final-source applicability remains a separate evidence obligation.
Generated inventory is 748 declarations in 50 owners, 92 root exports and
94 reviewed simp names. Prior Step 2 closure does not qualify the changed
producer/consumer automatically. Step 3 closure requires its private completion
record. Full clean/current API qualification remains C21.05.

**[History] C21.02 final candidate qualification; subsequently completed by its private record, 2026-10-23.**
Validation: Initial focused builds, static checks, all nine documentation examples and compiled compatibility/trust checks passed on their recorded inputs. The candidate is validation ready; final-source qualification and applicability require their actual evidence. Review: The original independent report is accepted and reconciled, with all three C21.02 criteria satisfied. Closure remains subject to the private completion record and its linked source-bound certificate.
Exact evidence and applicability: Actual commands/full outputs are retained in `.lit-review/setup/c21-02-focused-initial.json`, `c21-02-static-readiness.json`, `c21-02-documentation-initial.json`, `c21-02-trust-initial.json` and `c21-02-scope-readiness.json`. Compiled source/configuration/dependency identities matched before and after the trust gate; final-source applicability requires explicit evidence. No Lean compilation failure occurred in this step; the earlier admission refusal remains separately preserved.
Generated inventory is 747 declarations in 50 owners, 92 root exports and
94 reviewed simp names. C21.01 is closed; its prior checks do not automatically
qualify the changed producer/consumer. Step 2 closure requires its private
completion record. Full clean/current API qualification remains C21.05.

**[History] C21.01 final candidate qualification; subsequently closed, 2026-10-23.** Source generation
and the frozen-manifest check passed, yielding 746 declarations in 50 supported
owners, 92 root exports and 94 reviewed simp names. Initial focused compilation
of the producer, consumer, Shannon and Examples passed with warnings as errors;
static/documentation and compiled compatibility/trust checks also passed on their
recorded source. Independent review is reconciled and the candidate is validation
ready. These initial results do not establish final qualification or closure;
final-source validation/applicability is recorded separately, and closure is
subject to the private completion record and its linked source-bound certificate.
Exact review/reconciliation evidence, command results and prior failures are retained in the
[C21 notes](plans/post-release-chunk-21-notes.md). The fresh C20 prerequisite audit rechecked existing
closure, exact preserved source and pins; it was not a new build. Historical C20
API output does not validate the new owner. Full clean and current signature-bearing
API-documentation qualification remain the later C21.05 milestone.

**[History] C20.05 provisional qualification, 2026-10-23.** The actual two-pass local
API-documentation gate and all-24 signature/docstring/owner/source-link inspection
passed. Exact source applicability and original failures remain separate records.
The lead approved the scoped checkpoint and same-scope amendments. Initial
checkpoint `940e5e76a1f35e3f67bf131b004b3b056f9024ea` passed the complete clean
routine in the existing detached validation checkout. Every amended candidate
requires a complete rerun; exact results and current API applicability are retained
privately. Cumulative review, reconciliation and closure remain subject to their
actual source-bound records. See the [handoff](handoffs/chunk-20.md).

**[History] C20.04 qualification, 2026-10-23.** This selected dirty-tree
step requires focused consumer/aggregate builds, static and documentation gates,
and compiled compatibility/trust. Actual commands, results, failures, source
applicability and independent review are retained in the Step 4 records and
C20 notes. Closure remains subject to its private completion record. Full clean
and signature-bearing API-documentation qualification belong to C20.05.

**[History] C20.03 qualification, 2026-10-23.** The selected dirty-tree step
requires focused producer/consumer/aggregate builds, static and documentation
gates, and compiled compatibility/trust. Exact outcomes, original failures,
review and final applicability are retained in its private records and C20
notes. This captured status is subject to the private completion record.
Full clean and separate API-documentation qualification remain C20.05 duties.

**[History] C20.02 qualification, 2026-10-22.** Required dirty-tree checks are
focused producer/consumer/aggregate builds, static and documentation gates,
and compiled compatibility/trust. Their actual outcomes, original failures,
review and final applicability are retained in the C20.02 step records and
notes. This prose does not assert closure before the completion record exists.
The clean routine and separate signature-bearing API-documentation milestone
remain C20.05 obligations; no commit or publication is authorized here.

**[History] C20.01 qualification, 2026-10-22.** The selected dirty-tree step uses
focused producer/consumer/aggregate builds, static/documentation checks and
compiled compatibility/trust auditing. Its actual results, failures and review
limits are retained in the C20 notes and private records. Full clean and separate
API-documentation qualification belong to C20.05; historical C19 results do not
certify the changed C20 source.

**[History] C19.05 initial qualification, 2026-10-20.**

The lead approved the exact 23-path local checkpoint, necessary C19.05-only
amendments, reuse of the existing detached validation checkout, and the separate
actual two-pass local API-documentation milestone.

Initial checkpoint `66b65b9e14af0d10cd127b66ad1f3d16f8cea3fd` passed the complete
`python scripts/validate_release.py` routine in the clean validation checkout.
API01 remains **FAIL**: its first build completed (6361 jobs), but the semantic
check found the new AEP and TypicalSet HTML pages missing after cached final
HTML replay. The parent preserved and moved only the final HTML marker and its
`.trace`/`.hash` companions; source, pins, checkers and Git identity were unchanged.
This bounded generated-cache recovery is not passing API evidence.

The parent reran `python scripts/validate_release.py api-docs` as API02 in the
primary checkout in file mode, using reviewed Zig 0.16.0. Both actual build/check
passes of API02 succeeded. The parent inspected all eight new declarations' actual
signatures, hypotheses, docstrings, owners and local source links, and verified
API-source correspondence to that clean checkpoint. These are warm/incremental
executions and local output, with no cold-build or publication claim.
Clean correspondence is byte-identical for 109/110 API inputs and 102/103 validation
inputs. The sole `docs/v0.1-public-api.json` difference is the existing maintained
LF/CRLF two-hash allowance: uniform CRLF-to-LF bytes and parsed values agree, and
the clean file equals the requested Git blob. Primary API02 inputs are unchanged.
Later applicability checks retain that explicit correspondence, configuration, dependencies and
the two owner pages; whole-tree validity is reused from completed API02 and its
original wrapper check, without claiming a fresh whole-tree rehash.

These are initial qualification facts. Any amended checkpoint requires the complete
clean rerun and exact API-evidence applicability assessment. The fresh all-sixteen-
criterion review, original-report reconciliation, final validation and F capture
are established only by their actual source-bound records. Final closure depends on
`.lit-review/setup/c19-05-completion-20261020.json`, when present, and its linked completion chain;
this prose asserts no future gate, review result or closure. C20--C24 and publication
remain unselected.

**[History] C18.06 cumulative qualification, 2026-10-18.** Step 5 closed successfully and its final source matched intake. The lead approved the exact 28-path local checkpoint, necessary C18.06-only amendments and existing detached validation-checkout reuse. Initial checkpoint `8b30dc96e89a9b4e0224b059faed48e19a4e5f1e` passed the complete maintained clean routine. Actual two-pass file-mode API documentation and all-fifteen-signature/docstring/source-link inspection passed separately. The initial absent-page failure and bounded three-marker recovery remain recorded with actor attribution; the cache recovery changed no source, pins or validator and did not manually edit or delete the docInfo database. This is local qualification, not cold-build or publication evidence. Readiness, fresh all-20 review/reconciliation, exact final applicability and supported closure require their actual source-bound records, including `.lit-review/setup/c18-06-completion-20261018.json` when present. Every amendment requires the complete maintained clean rerun and exact API applicability.

**[History] C18.05 initial qualification, 2026-10-18.** The internal tuple/universe checkpoint, standalone producer/consumer checks, maintained focused builds and Shannon/Examples aggregates, static/generated checks, documentation examples and full compiled compatibility/trust qualification passed. The [C18 notes](plans/post-release-chunk-18-notes.md) retain actual commands, execution actors, results, corrections and source applicability. These are warm/incremental checks; no cold, clean cumulative or actual two-pass API-documentation claim is made. Independent C18.05 STEP review reports no findings and all three criteria SATISFIED; the original report is explicitly reconciled. Final validation, final source capture and source-bound closure remain pending.

**[History] C18.04 initial qualification, 2026-10-17.** Standalone producer/consumer checks, maintained focused builds of both producers/consumers and Shannon/Examples, static/generated checks, five README and four website-guide examples, and full compiled compatibility/trust qualification passed. The [C18 notes](plans/post-release-chunk-18-notes.md) retain actual commands, actors, results, failures and source applicability. These are warm/incremental checks; no cold, clean cumulative or actual API-documentation claim is made. C18.04 and its review are complete by the actual private completion record, freshly verified at C18.05 intake.

**[History] C18.03 initial qualification, 2026-10-17.** Standalone producer compilation
passed on attempt 3 (11.887 seconds); standalone C1 compilation passed on
attempt 2 (12.476 seconds) by the implementation subagent. Parent maintained
focused/aggregate qualification passed 3103 jobs (47.016 seconds). Static/generated
checks passed (10.215 seconds), including 81 Lean files, 705 declarations in
45 owners, 20 HTML files/1149 links and 34 tests. Five README and four website-guide
examples passed (116.609 seconds); compiled retained/current compatibility and the
full project axiom audit passed (1520.130 seconds). Exact original outputs and unchanged
qualification-input hashes remain private evidence. Earlier producer and consumer
failures and local fixes remain in the [C18 notes](plans/post-release-chunk-18-notes.md).
Contextual self-review and separate reassessment are complete; the original
independent report is explicitly reconciled.
C18.03 and its review are complete by the actual private completion record, freshly verified at C18.04 intake.
These local warm/incremental gates do not claim cold reproduction, the clean
cumulative routine or actual two-pass API documentation; the latter duties
remain C18.06.

**[History] C18.02 initial qualification, 2026-10-17.** The early binary/infinite KL,
dependent splitting and induction checkpoint passed standalone compilation with
warnings as errors. All four public endpoints subsequently passed direct and
maintained focused compilation. Standalone consumer compilation and static
checks also passed. Parent focused/aggregate builds, all five README and four
website-guide examples, retained/current compatibility and the full project
axiom audit passed. Initial failures remain preserved. Contextual self-review
and separate reassessment are complete. Independent review reports no findings
and all four criteria SATISFIED; the original report is reconciled. Final static
checks and exact source/configuration/dependency applicability are prerequisites
of the actual private C18.02 completion record.
No clean cumulative or actual two-pass API-documentation claim is made here;
those duties remain C18.06. See the [C18 notes](plans/post-release-chunk-18-notes.md).

**[History] C18.01 qualification and review, 2026-10-17.** Focused producer/consumer and
aggregate builds, both standalone consumers, static/generated checks, five
README and four website-guide examples, retained/current compatibility and
the full project axiom audit passed. The latter covers 76 modules and 2833
local constants; all 601 retained types and the current 700-declaration,
43-owner, 92-root-export and 94-simp boundaries passed. Independent STEP
review reported no findings and all three criteria satisfied; its original
checks and limitations remain separate from the parent-executed evidence.
The report is explicitly reconciled. Final static checks and applicability
to unchanged Lean/API/configuration/dependencies are prerequisites of the
private C18.01 completion record. No cold-build, clean cumulative suite or
actual two-pass API-doc claim is made here; the latter cumulative duties
remain C18.06. See the [C18 notes](plans/post-release-chunk-18-notes.md).

**[History] C17.05 initial clean qualification, 2026-10-16.** The lead authorized the
nineteen-path checkpoint/reuse and necessary C17.05-only amendments. Initial
checkpoint `06c9610be44e8f0d5ecfc6f850a011137db341bc` passed the complete maintained
routine in 3584.820 seconds. The clean checkout matched exact committed blobs
and stayed clean/detached; primary/validation inputs and nine runtime pins stayed
fixed. Three excluded files, the original relocation log entry and four declared
EOL-only differences are distinguished; whole raw-checkout identity is not claimed.
Actual primary two-pass API documentation and twelve-declaration semantic HTML
inspection passed separately. The original missing-page failure, bounded
three-marker recovery and unknown effective reviewer settings remain disclosed.
Final amended-candidate clean validation, original cumulative report and every
reconciliation must be applicable to the exact final capture before supported
closure. Those actual records, not this provisional account, establish completion.

**[History] C16.05 initial clean qualification, 2026-10-14.** The exact 24-file checkpoint,
necessary Step 5 amendments and inspected-checkout reuse were explicitly
authorized, with protected files and the old relocation entry excluded.
Initial checkpoint `d9a3f32d396cbad91c10c7778b00d0cae50361e3` passed the complete
maintained clean routine suite; the runner recorded 3293.619 seconds.
The clean checkout matched exact committed blobs and remained clean/detached;
primary/validation inputs, nine pinned root dependencies and authority inputs
were unchanged. The [handoff](handoffs/chunk-16.md) records cross-checkout byte
differences, original streams and incremental-cache limits. This is initial
candidate evidence. Every amendment requires complete clean revalidation and
exact separate API-doc applicability. Fresh all-15-criterion review,
reconciliation and final-source closure remain required; captured prose does
not establish completion or publication readiness.

**C16.05 actual API-doc qualification.** Two current file-mode build/check
passes and inspection of all 17 declaration blocks/all three owner pages passed.
The initial gate correctly rejected stale aggregate HTML missing the three new
pages; exactly three ignored completion-marker files were preserved and
invalidated before the successful rerun. No source or validation rule changed.
The [notes](plans/post-release-chunk-16-notes.md) and [handoff](handoffs/chunk-16.md)
retain actual commands, source/output/dependency identities and cache limits.
The subsequent authorized initial clean routine is recorded above; it does
not renew this primary-source/configuration API-doc attestation. Each amendment
needs exact applicability and complete clean revalidation. Fresh all-15-criterion
review and final closure remain required. Local output is not publication evidence.

**C16.04 qualification.** Focused warning-as-error builds passed for both
probability owners, both lightweight consumers, old/new semantic owners and
consumers, and root/semantic/full/example aggregates. Independent semantic
consumer compilation and import/universe/generality/axiom probes, static/generated
checks, documentation and full trust/compiled compatibility also passed. All
601 retained signatures match; current coverage is 686 declarations in 42 owners,
with the same 94 simp declarations and 92 root exports. The original independent
report satisfies all three criteria with no findings and is separately reconciled.
Fresh reviewer executions and reused parent evidence remain distinct in the
private record under `.lit-review/setup/c16-04-20261013/`. Final static validation
and complete source applicability follow bounded documentation edits. C16.05
retains cumulative clean routine and actual two-pass API-doc qualification.
This captured chronology does not itself establish closure.

**C16.03 qualification.** Focused warning-as-error builds passed for both
probability owners, both lightweight consumers and root/full/example aggregates.
Standalone consumer compilation, the fresh focused Iid import/universe/axiom
probe, static/generated checks, documentation and full trust/compiled compatibility
also passed. All 601 retained signatures match; current coverage is 683 declarations
in 41 owners, with the same 94 simp declarations and 92 root exports. The original
independent report satisfies all three criteria with no findings and is separately
reconciled. Its fresh executions and any reused parent evidence remain distinct
in the private record. Original failed consumer attempts and the owner wrapper
reporting error remain retained alongside actual passing outcomes under
`.lit-review/setup/c16-03-20261013/`. Final static validation follows bounded
post-review documentation edits; explicit full-source applicability supports reused
compiled checks. Full clean routine and actual two-pass API-doc qualification
remain C16.05 duties. This captured chronology does not itself assert closure.

**C16.02 qualification.** Focused warning-as-error builds passed for the
product owner, permanent consumer and root/full/example aggregates. Standalone
consumer compilation, fresh transport/universe/axiom probes, static/generated
checks, documentation and full trust/compiled compatibility also passed. Current
coverage is 679 declarations in 40 owners; all 601 retained signatures match,
and root exports, reviewed simp sets and the permitted axiom boundary are unchanged.
The independent original report satisfies all three criteria with no findings;
its verification limits and reused evidence are distinguished from fresh checks
in the separate parent reconciliation. Original consumer elaboration failures,
passing results and source applicability remain under
`.lit-review/setup/c16-02-20261013/`. Final static checks follow bounded
post-review documentation edits. Full clean routine and actual two-pass API-doc
qualification remain C16.05 duties; this captured chronology does not assert closure.

**C16.01 qualification.** Focused warning-as-error builds passed for the
product owner, permanent consumer and root/full/example aggregates. Standalone
consumer compilation, a fresh probability-only import probe, current static and
generated checks, documentation and the full trust/compiled compatibility gate
also passed. All 601 retained signatures match and the 2,273-constant project
audit uses only the three permitted axioms. The original independent report
satisfies all three criteria with no findings and has been separately reconciled.
Actual commands, failed attempts, successful evidence, final source applicability
and review records are retained under `.lit-review/setup/c16-01-20261013/`.
Full clean routine and actual two-pass API-doc qualification remain C16.05 duties.
Closure is not asserted by this captured chronology.

### Historical C15.05 qualification

The successful C15.04 closure and all 232 captured source entries matched at
intake. Its retained focused, instance, documentation, static and full trust
checks establish earlier mathematical qualification; they do not substitute
for C15.05's clean cumulative routine suite or fresh actual two-pass API-doc
milestone. The lead authorized the exact 20-file local checkpoint, scoped
C15.05-only amendments and reuse of the relocated clean checkout.
Initial checkpoint `000aae22bf2db249e0286183b6cd3ebf4e910aba` passed the complete maintained routine suite in 3435.257 seconds.
The command was `python -B scripts/validate_release.py`; original results and
checkout comparisons are retained under
`.lit-review/setup/c15-05-20261013/full-checkpoint/`. The clean candidate,
protected primary exclusions and two historical EOL differences are distinguished
in the handoff. Existing pinned dependencies and incremental caches were used.
The actual current two-pass API-doc gate and rendered inspection passed on
source-stable inputs; the retained initial missing-page failure and bounded
generated-marker recovery are recorded in the handoff.
Final evidence must record the exact candidate, dependency/configuration
identity, actual commands and results, rendered inspection, self-review and
separate reassessment, original all-17-criterion report, every reconciliation
and final applicability before supported private closure. Every checkpoint
amendment requires renewed full routine validation and separate exact API-doc
applicability. The actual final qualification/review/closure records and user
report establish eventual success without a post-capture prose rewrite. The
[C15 handoff](handoffs/chunk-15.md) records duties and evidence limits.

The actual current file-mode API-documentation gate passed both build/check
passes on source-stable inputs (528.972 seconds). All 16 new
declaration HTML blocks were checked for exact owner, signature/hypotheses,
useful docstrings and file source links. Browser inspection covered the three
new owner pages and the full Shannon umbrella page. The exact v2 source/configuration,
relevant-output digest and two-pass attestation are retained privately. The
whole-tree digest is attributed to the maintained gate, separately from the
parent's fresh relevant-page inspection. Existing reviewed Zig 0.16.0 and
pinned doc-gen caches were used; this is not a cold rebuild.

The first attempt failed because aggregate HTML generation reused an old
completion marker after extracting the new declarations, leaving all three
C15 owner pages missing. Its source and API inputs remained unchanged. The
parent retained that failure and the original bytes of exactly three ignored
Shannon HTML marker/hash/trace files, invalidated those files and ran both real
passes successfully. No source, dependency or validation rule was changed for
the recovery. Replayed upstream Qq extraction warnings remain in the logs;
the complete semantic checks passed. Current output stays in
`docbuild/.lake/build/doc/` and does not replace the historical release route.

### Historical C15.04 qualification

The predecessor closure and all 230 captured source entries were verified
before conditional intake. All eight required warning-as-error targets passed:
the three topology owners, three focused consumers, Shannon and Examples.
Both separate fresh-import probes passed automatic global topology/compactness,
definitional subtype agreement, `Finite`-only compactness, empty/singleton/Boolean
cases and direct coordinate continuity/convergence. Static passed the generated
references, architecture/policy checks and 34 website-checker tests. Mandatory
documentation passed five README and four website guide examples independently
with warnings as errors. Full trust preserved all 601 retained signatures,
verified 669 supported declarations in 39 owners, 94 simp declarations and
92 root exports, and audited all 66 modules/2,198 local constants using only
`Quot.sound`, `Classical.choice` and `propext`.

The complete before/after inventories agree and match all 232 reviewed entries.
Actual commands, streams and manifests are retained under
`.lit-review/setup/c15-04-20261013/attempt-2/`. Earlier parent failures on a
private limit alias and an English docstring scanner match remain separate;
their corrections changed no approved statement. Helper prototypes are
implementation feasibility evidence, not the independent step review.

The same bound independent reviewer assessed all four C15.04 criteria satisfied
with no material or optional findings. It inspected the information proofs,
actual extremum application, boundary/degeneracy consumers, focused closure,
policy and source adaptations; independently compared 50 supplied/supplemental
hashes before and after; rechecked the registered PW24 file and exact pages;
ran both fresh-import instance probes; re-elaborated the exact owner with
additional generic, empty, pure-boundary and arbitrary-filter applications and
axiom checks; re-elaborated the exact consumer; and passed the maintained static
gate. All its fresh checks passed.

The original report separates these independent checks from parent-run focused,
documentation and full trust results. Its 50-path hash check does not reconstruct
the complete source fingerprint; imported artifacts were reused by its stdin
probes. The parent separately verified all 232 inventory entries and supplied
the completed trust result before the final report. Neither party claims a
clean default suite, current API-doc milestone or retrospective per-olean
attestation. Cooperative review provenance is not OS isolation.

The original native report is preserved, delivery confirmed separately after
the empty immediate response, and all original assessments reconciled. Final
updates are confined to three prose documents; source/configuration/dependency
applicability and fresh static, local document-link and diff checks precede
supported private closure. No clean default suite or current two-pass API-doc
qualification is claimed here. C15.05 and later work remain unselected.

### Historical C15.03 qualification

All six required warning-as-error targets passed: both probability-topology
owners, both permanent topology consumers, Shannon and Examples. The two
separate fresh-import probes passed through Lean stdin, with exact source and
outputs retained: actual global topology/compactness synthesis, definitional
subtype agreement, `Finite`-only compactness, empty/singleton/Boolean cases and
coordinate continuity/convergence interfaces. Parent static passed both
generator checks and all 34 website-checker tests. Full trust preserved all 601
retained signatures and verified 665 current declarations in 38 owners,
94 simp declarations, 92 root exports and all 64 modules/2,155 local constants
using only `Quot.sound`, `Classical.choice` and `propext`. Complete before/after
source inventories agree and match the reviewed source. Original commands,
streams and manifests are retained under
`.lit-review/setup/c15-03-20261013/attempt-3/`.

The initial owner build failed in elaborating the joint-coordinate product;
goal-directed simplification corrected the proof and the owner-only rerun
passed. The first six-target attempt then failed on a private joint-limit
function alias; explicit unfolding corrected it. Later stages of that failed
attempt did not run. Both failures remain separate from successful evidence.

The same bound independent reviewer assessed all three C15.03 criteria satisfied
with no material or optional findings. It inspected the proofs, permanent
consumers, imports, policy and pinned APIs; compared 40 supplied/supplemental
file hashes before and after; independently ran both fresh-import instance and
generality probes; re-elaborated the exact owner and consumer sources through
Lean stdin; and passed the maintained static gate. Its initial plan-excerpt
printing command failed under Windows cp1252; the UTF-8 rerun passed. That
failure did not invoke Lean or modify source and remains separate evidence.

The original report distinguishes parent-run focused/trust results from those
independent checks. Its 40-file comparison does not reconstruct the full source
fingerprint; imported artifacts were reused by its no-output compiler probes.
The parent separately verified all 230 inventory entries and retained the
completed trust result. The trust command's maintained target build is not the
clean default validation suite; no clean-candidate or API-doc milestone is claimed.

The original native report is preserved, delivery confirmed separately after
the empty immediate response, and all original assessments reconciled. Only
three prose documents change after review; exact source/configuration/dependency
applicability and fresh static, document-link and diff checks precede supported
private closure. No README/guide or release-facing contract changed, so the
separate documentation mode is not additionally required here. Clean routine
and current API-doc milestones remain C15.05 duties; no later step is selected.

### Historical C15.02 qualification

The five required warning-as-error targets passed: the TV-topology owner, its
consumer, the existing finite-topology consumer and both aggregates. Parent static
validation passed, including all 34 website-checker tests. The full trust gate
passed all 601 retained signatures, 662 current declarations in 38 owners,
94 reviewed simp declarations and 92 root exports. It audited all 64 modules
and 2,104 local constants using only `Quot.sound`, `Classical.choice` and
`propext`. The complete before/after source inventories are identical and match
the reviewed source. Original commands, streams and manifests are retained under
`.lit-review/setup/c15-02-20261013/attempt-3/`.

The first owner compilation failed on two composition simplification mismatches;
explicit `Function.comp_def` reductions preserve both public statements. The next
five-target attempt compiled the new proofs but failed a strict umbrella
module-doc line-length warning; wrapping that line fixed it. Both failed
commands remain distinct from the successful run.

The independent reviewer inspected the proofs, consumers, imports and pinned
APIs, compared 37 relevant supplied hashes before and after, freshly elaborated
the exact consumer and public-interface probes, and ran the static gate. It
reported all three criteria satisfied with no findings and kept parent build/trust
evidence separate from its own checks. Its first probe wrapper failed to print
Unicode after Lean had succeeded; the corrected UTF-8 rerun passed and both
observations remain in the original report.

Only canonical documentation changes follow that review. Exact applicability of
the unchanged Lean/configuration/dependency/policy inputs and fresh static, local
document-link and diff checks are required before supported private closure.
No README/guide examples or release-facing contracts changed, so the separate
`documentation` mode is not additionally required here. The clean default and
current API-doc milestones remain C15.05 duties.

### Historical C15.01 qualification

The four required focused targets passed warning-as-error compilation, and
both separately compiled focused-owner and full-umbrella instance probes passed.
The complete trust gate passed: all 601 retained signatures, 660 current supported
declarations in 37 owners, 94 reviewed simp declarations and 92 root exports.
Its all-project audit checked 62 modules and 2,082 constants with only
`Quot.sound`, `Classical.choice` and `propext`. Parent static validation passed,
including both generated-artifact checks and all 34 website-checker tests.
Successful compiler/trust runs share an unchanged source inventory. The earlier
failed focused attempt and its two corrected private consumer proofs are retained
separately from the successful rerun. Exact commands, streams, probe sources and
manifests are under `.lit-review/setup/c15-01-20261012/`.

The independent reviewer checked the mathematics, consumers and API boundaries,
ran both fresh-import probes and the static gate, and marked all four C15.01
criteria satisfied with no findings. Its original report distinguishes these
independent checks from the parent-reported builds/trust audit. The parent
received and reconciled that report. Final prose updates require current static
and document/link/diff checks and explicit applicability of unchanged compiled
inputs; those final-source records and private closure govern completion.
Earlier C15 feasibility probes and C14 validation do not certify this candidate.

C15.01 does not change README or maintained website-guide examples or the
release-facing contract. The clean routine and two-pass current API-doc milestone
remain C15.05 duties; the old API-doc attestation does not cover the new owner.

### Historical C14.04 qualification

<!-- c14-04-validation:start -->
Fresh six-target warning-as-error compilation passed (3.836s),
as did the maintained documentation contract with five README and four website
guide examples (157.728s), and static/generated/site validation
(12.218s). Final non-mutating static validation is required after these
result-recording prose edits; its exact result is retained privately.
The actual source-stable current file-mode API-documentation gate passed
(731.686s total; build/check passes 160.9s and 22.0s).
All six rendered declaration signatures, assumptions, useful docstrings, owner
source links and the full Shannon umbrella were inspected. The v2 source,
configuration and two-pass attestation are retained under
`.lit-review/setup/c14-04-api-doc-inspection-20261008.json`; exact post-edit
applicability is required and recorded separately. Existing reviewed Zig 0.16.0,
pinned doc-gen dependencies and incremental caches were used, not a cold rebuild.

The initial missing-Continuity-page failure is retained separately. The parent
preserved and invalidated exactly three ignored Shannon aggregate HTML marker
files after reproducing the stale-marker failure. That initial attempt also
overlapped tracked prose edits and two owned EOL normalizations; its exact API
inputs were unchanged, but it is failed evidence only. The successful rerun
kept the entire candidate unchanged. No source, pin or validator was changed
for the recovery. The two upstream Qq extraction warnings were replayed in
doc-gen logs; both complete maintained semantic checks passed.

The lead authorized the prepared 23-file local checkpoint, necessary C14.04-only
amendments and reuse of the clean validation checkout. Initial checkpoint
`ca079e2d11ecccffbe2b91fe1848be5bad3541f2` passed the complete routine suite in
3256.611 seconds, using existing pinned dependencies and incremental
caches. The [handoff](handoffs/chunk-14.md) records the exact clean/primary
source distinctions and separate API-attestation limits; unrelated website
notes remain untouched and excluded from the checkpoint.

Every amended candidate requires renewed complete routine validation and exact
API-doc applicability. Fresh cumulative review of all twelve criteria,
reconciliation, final-source applicability and closure must be established by
the private source-bound records. This entry records initial-checkpoint
qualification without certifying future gates. The eventual completion record
and user report resolve this pre-closure wording; no post-F edit is required.
C15--C24, push and publication remain unselected.
<!-- c14-04-validation:end -->

### Historical C14.03 qualification

<!-- c14-03-validation:start -->
The strict owner build and final six-target owner/consumer/aggregate check passed.
The exact-contract probe verified the approved independently universe-polymorphic
signatures and permitted axioms. The maintained `trust` gate passed in
1729.329s: all 601 retained types, 653 supported declarations in 36
owners, 94 reviewed simp declarations, 92 root exports, and 2042 project
constants with only `propext`, `Classical.choice` and `Quot.sound`.
Existing incremental caches were used. Original attempts, commands, outputs
and source hashes are retained under `.lit-review/setup/c14-03-*`.
Static validation, original independent review, reconciliation and private closure
subsequently completed by `.lit-review/setup/c14-03-completion-20261007.json`.
The clean routine and current two-pass API-documentation milestone belong to
selected C14.04; its current status is recorded above.
<!-- c14-03-validation:end -->

### Historical C14.02 qualification

The focused owner and six maintained owner/consumer/aggregate targets passed
with warnings treated as errors, and the parent exact-contract/axiom probe
passed. The maintained `trust` gate passed in 2698.175s: all 601 retained
types, 651 supported declarations in 36 owners, 94 reviewed simp declarations,
92 root exports, and 1984 project constants with only `propext`,
`Classical.choice` and `Quot.sound`. Existing incremental caches were used.
Original attempts, failures, source hashes and outputs are retained under
`.lit-review/setup/c14-02-*`. Final static validation, original independent
review, reconciliation and private source-bound closure remain separate gates.
The clean routine and two-pass API-documentation milestone remain C14.04.

### Historical C14.01 qualification

The exact-TV owner, permanent continuity and retained CouplingFano consumers,
full Shannon/Examples aggregates and lightweight root passed focused compilation
with warnings as errors. The exact exported signature and axiom probe passed.
Full `trust` passed in 6916.613s, retaining all 601 historical types,
36 supported import closures, 94 reviewed simp declarations and 92 root exports;
the all-project audit covers 1930 constants with only the three permitted
axioms. The current manifest has 648 supported declarations.
The [C14 notes](plans/post-release-chunk-14-notes.md) retain original checks,
development failures, cache and evidence-script limitations. Final static/review
and closure receipts remain authoritative; this captured candidate prose does
not itself certify completion. Clean routine/API-doc qualification remains
C14.04. C14.01 closed successfully before the exact-source C14.02 intake.

### Historical C13 qualification

C13.01--C13.03 and their reviews are complete. Step 3's focused/static/trust
and strict signature checks passed, including all 601 retained signatures,
35 supported import closures and 1,906 compiled constants in 58 modules with
only the permitted axioms. Its exact final source was checked before selecting
C13.04. The [C13 handoff](handoffs/chunk-13.md) and private Step 4 records track
the separate actual API-doc milestone and clean complete routine suite.
The two API-doc build/check passes passed in 112.2s and 14.6s, with actual
inspection of all five Pinsker signatures/docstrings/owners and current v2
attestation. The reproduced missing-page failure and bounded marker repair
are retained separately. Focused and nine independent documentation examples
also passed. The lead authorized the 25-file checkpoint, separate clean checkout
and C13.04-only amendments. Initial checkpoint
`17fb736a00448ecdd0aa824fd1928713bf716f01` passed the complete routine suite in
1975.056 seconds. API-doc evidence remains bound to the primary checkout's
83 raw source inputs and file-source paths; the [handoff](handoffs/chunk-13.md)
records the clean checkout's historical EOL differences.
The source-bound C13.04 records subsequently established final validation,
review, reconciliation and closure at `ebe48eaea4282b1e4f245f8f45440bc930b8df73`;
the initial-checkpoint evidence above is retained as history.


### `v0.1.0` versions and historical mathematical baseline

- release-candidate source snapshot: Lean `v4.33.1`, commit
  `819816b2e0a3bf405af45ae5c7af2491d8f5bee6`
- release-candidate mathlib input revision: `v4.33.1`
- release-candidate mathlib manifest commit:
  `0df444a360eaa60ab8c11dca51a86af692955474`
- historical pre-release mathematical checkpoint: `1eef228`
- that checkpoint used Lean/mathlib `v4.30.0`, with mathlib
  manifest commit `c5ea00351c28e24afc9f0f84379aa41082b1188f`
- documentation-only handoff commits `72f9f87` and `9aa3bb1` precede the
  Chunk 7 source checkpoint and change no Lean source
- documentation-only handoff commit `0324ee6` follows checkpoint `5e616d8`;
  at the completed handoff gate local and remote master refs agreed there and
  both required workflows succeeded
- documentation-only baseline `a27ef8d` finalized the Chunk 8 handoff context
- source checkpoint `1eef228` contains the complete, independently validated
  Chunk 8 implementation; it was pushed on 2026-08-20 and both required
  exact-SHA workflows succeeded

### Release-preparation validation history

On 2026-09-01, the project lead explicitly authorized publication after two
independent final reviews passed candidate
`0bef5ef5124d7c33afc1aaed8d4f34a1c3a5ce8f`. Immutable GitHub Releases was
enabled, annotated tag object `bcd9090ea2720fe14b0a3e168c76ebeef1dafd47`
was pushed, the GitHub Release was published, the tag-triggered routine gates
passed, and the exact-commit Pages artifact was manually deployed. Zenodo
accepted a redelivered `release.published` event, archived the release as record
`22229599`, and registered version DOI `10.5281/zenodo.22229599` and concept DOI
`10.5281/zenodo.22229598`. The maintainer added the ROR-normalized École
Polytechnique Fédérale de Lausanne contributor with type `RightsHolder`; both
Zenodo and DataCite expose that structured metadata. The archive checksum and
all 110 file contents match the immutable tag. On 2026-09-02, the project lead
authorized version-DOI propagation to the evolving default-branch CFF, README,
and tracked website sources without changing the tag, Release, archive, or Lean
API.

On 2026-08-28, after corrective candidate
`7989d54aefdf1ccaf8172ca9408e01cf0a5d645b` had passed its local, ordinary-
Windows, external-consumer, routine-CI, API-documentation, and nonpublishing
Pages gates, the project lead moved the planned Europe/Zurich publication date
from `2026-08-27` to `2026-09-01`. That choice supersedes the exact candidate,
so it must not be tagged and the SHA-sensitive Step 16 qualification gates must
be repeated on the date-amended candidate. No Lean source, public API,
toolchain, dependency, licence, authorship, rights-holder, Zenodo-route, or DOI
decision changed, and no tag, Release, deployment, Zenodo account, record, or
DOI was created.

On 2026-08-27, independent Step 17 review rejected initial candidate
`6a933d248dc183ddf9bd3c750f16e9cfdf772855` despite successful Lean, API-doc,
website, dependency-graph, metadata, and publication-safety gates. Current-
facing status pages still described Step 16 as pending and the validator
required that stale wording. An ordinary Windows checkout with
`core.autocrlf=true` also changed the raw bytes of `lake-manifest.json` from
CRLF to LF during `lake update`, leaving the tree dirty because no repository
EOL policy existed. The corrective source state adds an exact LF checkout
policy, strict clean-state and exact root-manifest validation, and timeless
status wording. Its exact candidate SHA and qualification evidence remain
external; no Zenodo account or integration action is performed by an agent.

On 2026-08-27, release-preparation Step 15 completed under the user's safety
amendment. The standalone default-branch commit
`81ffef37402909481c5dea51a42973dee9a79ae6` deleted only
`.github/workflows/create-release.yml`; remote verification found no tag,
Release, Pages deployment, Zenodo record, DOI, candidate change, or unintended
deployment. The old Pages workflow was deliberately retained until the user
approved the candidate's manual-only, `publish=false`-by-default replacement,
whose normalized SHA-256 is
`4a7e426f5fdf61ffd428503ac9364efdece71a11b9df7354c00e963643ed407c`.
The safety commit was reconciled without candidate drift at
`f0d06dfab4f411ced312294e63e96bb67bba859b`. At that checkpoint immutable
Releases was deliberately deferred; the contract permits enabling it only after
Step 17 review and explicit Step 18 publication approval.

On 2026-08-27, release-preparation Step 14 finalized every non-date legal and
provenance decision. The project lead confirmed sole copyrightable human
contribution and selected automatic post-release GitHub--Zenodo ingestion with
canonical `CITATION.cff`, no `.zenodo.json`, and no DOI in the immutable GitHub
Release or tagged CFF. École polytechnique fédérale de Lausanne (EPFL) is the
rights holder; Serhat Emre Coban remains sole creator with affiliation
`EPFL, Mathematics of Information Laboratory`; Apache-2.0 remains the licence.
The 45-file exact-header, canonical-licence, contributor, third-party, and
generated-asset audit found no missing attribution or concrete root-`NOTICE`
requirement. The project lead initially fixed the Europe/Zurich publication date
and `date-released` value as `2026-08-27`, completing Step 14; the approved
`2026-09-01` date superseded that initial choice on 2026-08-28. The exact 45-file
header/trust scan, canonical Apache check, focused
metadata and complete static gates, five README examples, and isolated CFF 1.2
schema validation pass. The then-current CFF SHA-256 was
`91e81c920d647899aa49a9621d6849ac0565d74c90cf42f7c0546e640c28057a`.
The refreshed ignored preview passes its complete checker at 5,520 HTML files,
2,951,158 links/assets, two generated JSON files, and 654,016,718 bytes with the
unchanged exact 111-advisory fingerprint. No external publication state changed
and `ShannonCert` was untouched.

On 2026-08-26, release-preparation Step 13 completed the release checkpoint and
plan-health review. A fresh complete routine suite passed the 2,605-job default
build, 3,072-job warning-as-error maintained build, five README examples, all
31 direct-import probes, the exact 601-declaration/94-`simp` full-umbrella and
92-export/480-exclusion root checks, and the 1,382-constant all-project axiom
audit. Only `propext`, `Classical.choice`, and `Quot.sound` are used. Independent
audits reproduced the 44-module/90-edge graph, five-module root, 31-module full
umbrella, certificate-free boundary, nats-first units layer, and fixed
Lean/mathlib `v4.33.1` package graph. No scope, API, or axiom plan-health trigger
fired.

The status-only Step 13 restage also passed the complete preview checker at
5,520 HTML files, 2,951,158 links/assets, two generated JSON files, and
654,016,210 bytes. The 111 imported-dependency advisories retain their exact
reviewed fingerprint; the 654,015,176-byte measurement remains the historical
Step 12 artifact record.

At the Step 13 checkpoint, the overall release verdict was amber but sound
because remote and publication evidence was absent. `origin/master` then
retained both the automatic toolchain-triggered release workflow and the old
push-triggered Pages workflow; the remote licence was `NOASSERTION`, immutable
Releases was disabled, and the Pages environment permitted only `master`. The
release sequence was amended to 18 steps. Step 15 was the separately approved
safety-only remote landing, Step 16 the release-ready metadata and exact
candidate/consumer/capacity gate, Step 17 the read-only independent dry run,
and Step 18 alone may publish. The Pages publication procedure must prove that
its workflow `head_sha` equals the immutable `v0.1.0` tag commit. Branch
protection remains beneficial but is not a `v0.1.0` blocker. The Step 15 record
above supersedes the two workflow-state facts while preserving this historical
checkpoint.

On 2026-08-26, release-preparation Step 11 locally completed the isolated,
signature-bearing documentation implementation. `doc-gen4` `v4.33.1` is pinned
at commit `e2af49a7b7e5e1a9224008c1f15e7aa4f58a4015`; the package runtime graph is
unchanged. The hardened checker verifies 31 supported module pages, all 601
frozen declarations with rendered signatures, 92 canonical export targets, 13
non-stable exclusions, and zero equation rows. `DISABLE_EQUATIONS=1` removes
only optional equation pages and retains signatures, docstrings, attributes,
and sorry markers. The 5,521-file, 624.6-MiB local output uses file-linked
sources and is unpublished.

The first pass after cleaning the documentation build also removed shared
package build outputs in the existing working tree. It took 17,547.3 seconds
(4h52m27.3s) and is not clean-checkout or cold-reproduction evidence. The
immediate incremental run took 154.8 seconds. An earlier fully warm pair took
5.5 seconds per pass. The final post-review gate took 31.8 seconds and 11.9
seconds and reproduced digest
`fa46bbc0de9359ea1e14e79d9e3bce9ac425f33cb2e9efb54086a4e28d6730fe`.
A plan-health review moved full generation out of ordinary push/pull-request CI
into a conditional `workflow_dispatch` `api_docs` release gate with a 360-minute
maximum. Routine static pin checks remain in CI; remote runner capacity is
recorded externally against the exact candidate. The configuration stamp keys generation mode, source identity,
and equation policy, and targeted invalidation preserves compiled dependencies.

The mathematical library remains 44 modules, while the exact header scan now
covers 45 project-authored Lean files because it includes the build-only
`docbuild/CCShim.lean`. No mathematical source, 31-module/601-declaration API,
root import, or runtime manifest changed. Independent final Step 11 review is
complete after correcting the GitHub range predicate, Windows preflight order,
and Step 12 status wording; read-only re-review found no remaining issue. Step
12 subsequently completed the versioned local staging, navigation, provenance,
and served-preview work; Step 16 was assigned clean exact-commit GitHub-source
mode, remote-capacity measurement, and fresh-checkout reproduction. Publication
state is not claimed by this historical record.

On 2026-08-26, release-preparation Step 12 assembled the tracked site and the
5,521-file doc-gen tree into `.lake/website-stage/LeanInfoTheory/`, with the
supported reference at `/docs/v0.1.0/`. Preview mode removed 151,458 local
`file:` source links, repaired 5,496 generated `#top` targets, and added an
unpublishable marker plus structured provenance. Shared navigation connects the
project pages, generated reference, supplementary source inventory, and legal/
third-party pages without changing the established site design.

The complete staged checker covered 5,520 HTML files, 2,951,158 links/assets,
two generated JSON files, and 654,015,176 bytes with no project-owned or runtime
errors. It recorded 111 imported-dependency link advisories outside the
31-module LeanInfoTheory support claim and pins their complete reviewed message
fingerprint. Staging first recomputes a full-tree attestation written only after
both API-doc validation passes. Served browser checks covered the
project subpath, navigation, search, exact declaration and `find` links,
imported-by and instance population, themes, runtime assets, source-link
suppression, return routes, and the 404 page. Thirteen generated assets, four
external runtime resources, exact dependency pins, the project licence, and ten
upstream licence records are inventoried. Pages is manual-only and separates
artifact preparation from an explicit deployment input; neither mode was run
remotely, and nothing was published.

Previously on 2026-08-26, release-preparation Step 10 completed the release-facing README,
five exact compiling examples, and then-draft versioned release notes without
changing Lean source or the frozen public API. The static validator now checks
the tagged dependency and toolchain guidance, import/scope/units/limitations/
compatibility sections, the then-current publication state, all local README/release-note
links, and the exact five marked example IDs. The CI workflow and focused
`documentation` command compile each fence independently with warnings as
errors.

The complete local run passed the 2,605-job default build, the 3,072-job
warning-as-error maintained build, all five README examples, all 31
direct-import probes, the 601-declaration/94-`simp` full-umbrella audit, the
92-export/480-exclusion root audit, and the 1,382-constant all-project axiom
audit. Only `propext`, `Classical.choice`, and `Quot.sound` were reported. The
static gate also passed the 44-file source scan, package/legal/toolchain and
release-safety contracts, two non-mutating render checks for every generator,
11 HTML and two generated JSON website checks, local release-document links,
and repository hygiene. Three independent read-only reviews of the public
documentation, executable example/CI contract, and legal/release claims reran
the focused gates, reproduced the unchanged Lean-tree and public-manifest
hashes, and found no remaining Step 10 blocker. This remains local working-tree
evidence: no commit, push, tag, release, website publication, Zenodo action,
clean exact-commit release-candidate checkout, or external Lake consumer is
claimed.

Previously on 2026-08-26, release-preparation Step 9 made the package and preliminary
legal contract explicit without changing Lean source or the frozen public API.
Lake now describes LeanInfoTheory `0.1.0` as a finite discrete
information-theory library, restores the Reservoir `math` keyword, and sets
`fixedToolchain = true` for the frozen Lean/mathlib `v4.33.1` baseline. The
regenerated manifest records that flag. A second `lake update` was byte-
idempotent at SHA-256
`392f0f382a11ec1ce0e71cf39eaef062c5a6446e02520a890e68ba6987e1ace9`;
relative to the Step 8 manifest, the flag is its only semantic change.

The static validator now enforces exact package, library, dependency, manifest,
canonical Apache-2.0, sole-author CFF, README disclosure, and preliminary
pre-Zenodo metadata. At that Step 9 checkpoint all 44 then-current Lean headers
passed and the then-current CFF passed isolated `cffconvert` 2.0.0 validation.
Step 14 has since finalized institutional, contributor, third-party,
no-`NOTICE`, and automatic post-release DOI decisions. Its initial
`2026-08-27` release-date decision was superseded on 2026-08-28 by the approved
`2026-09-01` date; Step 14 remains complete while exact-SHA qualification is
repeated.

The final local run passed the 2,605-job default build, the 3,072-job maintained
warning-as-error build, all 31 direct-import probes, the 601-declaration and
94-`simp` full-umbrella audit, the 92-export/480-exclusion root audit, and the
1,382-constant all-project axiom audit. An independent read-only review passed
the metadata and static gates, Lake/Reservoir resolution, Python syntax,
canonical-licence comparison, manifest reconstruction, and CFF schema
validation. It reproduced the unchanged 44-file Lean-tree hash
`36b5f081cadcb102e8fe2508433ef7c12881c4de5ca35f20c5ddbf33b5374ace`
and public-manifest hash
`d4c5bfa78588de605798f568b312a4cef2896855e36d3c983849270181e397be`,
and reported no Step 9 blocker.

Previously, on 2026-08-26, release-preparation Step 8 established one executable local and
CI trust contract without changing Lean source or the frozen public API.
`scripts/validate_release.py` owns the maintained eight-target list, requires
the exact three reviewed workflow files, and runs
the default build, the warning-as-error maintained build, strict source and
toolchain checks, non-mutating repeated generated-artifact checks, website
validation, and repository hygiene. The two website generators now expose
non-mutating `--check` modes.

Lean environment probes import all 31 supported modules directly and compare
each exact local-module closure and reviewable declaration/owner set with the
checked module graph and public manifest. The full umbrella independently
matches all 601 declarations and all 94 recorded `simp` attributes; the
lightweight root resolves all 92 exports to their exact canonical targets and
excludes the 480 opt-in declarations. The public axiom audit permits only
`propext`, `Classical.choice`, and `Quot.sound`. A broader maintained aggregate
audit checks every compiled project constant across all 44 modules, including
private, generated, and non-stable declarations, against the same allowlist.

The final local run passed the 2,605-job default build, the 3,072-job maintained
build, all 31 direct-import probes, the exact umbrella and root audits, and the
1,382-constant all-project axiom audit. An independent read-only review
recomputed the unchanged Step 7 Lean-tree and API-manifest hashes, ran
actionlint across all three workflows, and found no remaining Step 8 blocker.

The Lean, Pages, and manual dependency-update workflows now pin every direct
action to a reviewed full commit. The Lean workflow runs the shared static,
build, trust, and hygiene gates; Pages runs the static contract before upload.
At the Step 8 checkpoint these revisions were locally validated but unpushed.
Step 15 later removed the automatic release workflow without carrying the
candidate. Step 16 was assigned the guarded workflow landing plus fresh-
checkout/external-consumer and remote nonpublishing validation. At the
Step 8 checkpoint,
Step 11 still owned signature-bearing API documentation; it has since been
implemented locally. The public manifest still does not claim to detect same-
name signature drift, and Step 11 did not add committed signature fingerprints.

Previously, on 2026-08-26, release-preparation Step 7 completed the public API freeze
without changing Lean source. The 31-module full umbrella contains 601 unique,
documented project declarations (535 theorems, 56 definitions, nine
abbreviations, and one instance), split between 557
`LeanInfoTheory.Shannon` declarations and 44 `PMF` extensions. The explicit
root façade contains 92 unique exports, and the reviewed supported simp surface
contains 94 declarations. The 31 supported and 13 non-stable modules partition
all 44 local modules; all six aggregate/façade/reference anchors own zero
declarations.

Lean resolved all 601 canonical names through `LeanInfoTheory.Shannon` and all
92 root aliases plus targets through `LeanInfoTheory`. Negative environment
probes excluded all 115 non-stable declarations from the full umbrella and all
480 opt-in supported declarations from the five-module root. The maintained
warning-as-error matrix passed with 3,072 jobs, and default `lake build` passed
with 2,605 jobs. All 601 declarations depend only on `propext`,
`Classical.choice`, and `Quot.sound`; strict placeholder and supplemental trust
scans are clean, and every one of the 44 Lean files has the exact EPFL/MIL
header.

`docs/v0.1-public-api.json` and both website generators found all five rendered
text artifacts current on two independent non-mutating passes. The manifest
`--check` mode and website checker passed, as did whitespace, conflict-marker,
JSON, and local-link checks. Three parallel read-only audits and a separate independent
final validation found no naming, assumption, attribute, helper-visibility,
namespace, export, ownership, manifest, or status blocker. The final review
also recomputed 120 private supported declarations (100 theorems and 20
definitions), all absent from the public manifest. No commit, push, tag,
release, Zenodo deposit, website publication, or `ShannonCert` access occurred.

Previously, on 2026-08-26, release-preparation Step 6 completed the nats-first
units surface. Its maintained warning-as-error matrix passed with 3,072 jobs,
default `lake build` passed with 2,605 jobs, and its focused units, example,
boundary, trust, generated-reference, website, and hygiene checks all passed.

On 2026-08-26, release-preparation Step 5 completed its local import and
declaration-ownership normalization. The new entropy semantic owner, old
semantic aggregate, full Shannon umbrella, and lightweight root passed a
3,057-job focused warning-as-error build. The updated eight-target maintained
warning-as-error matrix passed with 3,071 jobs, and default `lake build` passed
with 2,605 jobs. Four positive consumers checked the root, focused entropy
owner, compatibility aggregate, and full umbrella; eight expected-failure
consumers confirmed root/focused/umbrella isolation from heavier or non-stable
declarations.

The generated graph is acyclic and matches the exact Step 5 contract: 43
modules, 87 edges, a five-module root closure, a 31-module full-umbrella closure,
and 12 excluded non-stable anchors. All six aggregates/facades own zero indexed
declarations. The five moved declarations retain their indexed names, kinds,
documentation, signatures as checked by Lean, and standard
`propext`/`Classical.choice`/`Quot.sound` axiom set. Both generators were
byte-idempotent; the website checker passed across 11 HTML and two JSON files;
placeholder, unsafe, exact-header, conflict, scratch, whitespace, and diff
checks passed. No commit, push, tag, release, Zenodo deposit, website
publication, or `ShannonCert` access occurred.

Previously, on 2026-08-25, release-preparation Step 4 completed its local ownership
separation and validation. Ten certificate-owned modules, six semantic
valuation adapters, fifteen aggregate toy declarations, and four finite-family
certificate consumers were removed while all reusable mathematical declarations
remained upstream. The strict focused build passed for the root, finite-family
semantic owners, and semantic/example aggregates; the maintained six-target
warning-as-error matrix passed with 3,069 jobs, and default `lake build` passed
with 2,606 jobs. Representative direct-import consumers elaborated the entropy,
channel, family, Fano, KL, Markov, sufficiency, data-processing, conditional-KL,
independence, and convexity APIs, while a guarded root consumer rejected an
opt-in finite-family theorem.

Both source-derived generators were byte-idempotent and report 41 modules, 77
local edges, 6 root-reachable modules, 35 opt-in modules, and 714 declarations
(713 documented plus one explicit example-only instance). The website
checker passed across 11 HTML files and two generated JSON files. Placeholder,
unsafe, deleted-name/import, exact-header, representative axiom, conflict,
scratch, whitespace, and diff checks pass. `ShannonCert` was not accessed or
modified; no commit, push, tag, release, Zenodo deposit, or website publication
occurred. An independent final review confirmed the extraction boundary,
retained API, generated counts, documentation, and repository hygiene with no
blocker.

The remainder of this subsection preserves the preceding Step 3 and Chunk 8
validation evidence.

On 2026-08-25, release-preparation Step 3 completed the one-time Lean/mathlib
upgrade and froze the local baseline at `v4.33.1`. All nine package checkouts
match `lake-manifest.json`, and all eight inherited revisions match the pinned
mathlib manifest. A final idempotent `lake update` reported no downloads and
completed successfully. The maintained release matrix passed with 3,079 jobs:

```powershell
lake -KwarningAsError=true build LeanInfoTheory `
  LeanInfoTheory.Shannon.EntropyBounds `
  LeanInfoTheory.Shannon.Units `
  LeanInfoTheory.Shannon.SemanticBridge `
  LeanInfoTheory.MathlibFragments `
  LeanInfoTheory.Examples
```

Focused validation also rebuilt every migration owner and the complete examples
aggregate. Strict scans found no proof placeholders, project axioms, unsafe or
partial declarations, external implementation hooks, native/run tactics, or
deprecated Bernoulli remnants. The independent frozen-diff audit found no
public signature, assumption, namespace, attribute, import, or root-boundary
change. Both source-derived generators were byte-idempotent on a second pass,
and the website checker passed across 12 HTML and two generated JSON files.
The architecture remains 51 modules, 100 local edges, 11 root-reachable
modules, and 40 separate-import modules. The declaration index now contains
881 entries because the existing example-only instance
`ThreePoint.instFintype` is written explicitly for Lean 4.33 compatibility and
is therefore visible to the source parser; its qualified name, type, instance
status, and opt-in ownership are unchanged.

The subsequent legal-metadata checkpoint retained all theorem bodies and
imports while replacing or adding the exact EPFL/MIL notice on all 51 tracked
Lean files. The official CFF validator `cffconvert` 2.0.0 accepted
`CITATION.cff` against schema 1.2.0, the root licence matches the canonical
Apache-2.0 text after newline normalization, and the source-derived generators
were byte-idempotent on a second pass. The exact-header scan passed 51/51 files,
the website checker again passed 12 HTML and two generated JSON files, and the
strict maintained release matrix again completed successfully with 3,079 jobs.
The `weak.linter.style.header = false` package option is limited to the
incompatible mathlib header-style check; all other strict build warnings remain
errors.

This is a validated but uncommitted pre-separation working tree based on
documentation-only `HEAD` `32b2aec`. It does not advance the last fully
validated committed Lean/source baseline or permit a push while the Step 2
remote release-workflow interlock remains unresolved.

On 2026-07-31, `C8.24` independently completed Chunk 8 validation. The
nine-target direct-owner/downstream build passed with 2,783 jobs, the
maintained ten-target suite passed with 2,792 jobs, and default `lake build`
passed with 2,240 jobs:

```powershell
lake build LeanInfoTheory.Shannon.FiniteFamily `
  LeanInfoTheory.Shannon.SemanticBridge.ConditionalKL `
  LeanInfoTheory.Shannon.SemanticBridge.FiniteFamilyIndependence `
  LeanInfoTheory.Shannon.SemanticBridge `
  LeanInfoTheory.Certificate.FiniteFamily `
  LeanInfoTheory.Examples.ConditionalKL `
  LeanInfoTheory.Examples.FiniteFamily `
  LeanInfoTheory.Examples `
  LeanInfoTheory

lake build LeanInfoTheory `
  LeanInfoTheory.Shannon.EntropyBounds `
  LeanInfoTheory.Shannon.Units `
  LeanInfoTheory.Shannon.SemanticBridge `
  LeanInfoTheory.MathlibFragments `
  LeanInfoTheory.Certificate.Submodularity `
  LeanInfoTheory.Certificate.Subadditivity `
  LeanInfoTheory.Certificate.Monotonicity `
  LeanInfoTheory.Certificate.ThreeWaySubadditivity `
  LeanInfoTheory.Examples

lake build
```

Direct and aggregate consumers exercised all 18 new declarations and the
existing concrete entropy-valuation/certificate path. Exact environment checks
confirmed root, intermediate-owner, certificate, and private-helper isolation.
All 15 new public theorems reported only `propext`, `Classical.choice`, and
`Quot.sound`. The strict placeholder scan, twice-idempotent generators,
website checker, exact declaration/module/source/anchor audit, and repository
hygiene pass. The generated state is 51 modules, 100 local edges, 11 root-
reachable modules, 40 opt-in modules, and 880 documented source declarations.
The pass used the incremental cache. At the time of C8.24 this was an
independently validated but uncommitted working tree. On 2026-08-20 the exact
validated source became checkpoint `1eef228`; its required remote build and
deployment workflows both succeeded.

On 2026-07-31, `C8.21` completed focused integration for the frozen Chunk 8
source. One combined build of the nine approved direct and downstream targets
passed with 2,783 jobs:

```powershell
lake build LeanInfoTheory.Shannon.FiniteFamily `
  LeanInfoTheory.Shannon.SemanticBridge.ConditionalKL `
  LeanInfoTheory.Shannon.SemanticBridge.FiniteFamilyIndependence `
  LeanInfoTheory.Shannon.SemanticBridge `
  LeanInfoTheory.Certificate.FiniteFamily `
  LeanInfoTheory.Examples.ConditionalKL `
  LeanInfoTheory.Examples.FiniteFamily `
  LeanInfoTheory.Examples `
  LeanInfoTheory
```

Direct and aggregate consumers exercised all 18 new public declarations and
the existing finite-family certificate adapter. Exact guarded consumers
confirmed the root, intermediate-owner, certificate, and private-helper
boundaries. The preliminary audit of all 15 new public theorems reported only
`propext`, `Classical.choice`, and `Quot.sound`. The strict placeholder,
conflict-marker, scratch, tracked-reference, whitespace, and diff checks pass.
A post-step consumer completed Future Work Note 17's exact intermediate import
matrix, and the affected semantic/certificate rebuild passed with 2,764 jobs.
At that step this was focused working-tree evidence only; `C8.23` and `C8.24`
subsequently completed generated/public reconciliation and independent final
validation.

On 2026-07-29, `C7.22` independently completed Chunk 7 validation. The direct
owner/example build passed with 2,704 jobs:

```powershell
lake build LeanInfoTheory.Probability.Finite `
  LeanInfoTheory.Probability.FiniteMixture `
  LeanInfoTheory.Shannon.LogSum `
  LeanInfoTheory.Shannon.EntropyConcavity `
  LeanInfoTheory.Shannon.SemanticBridge.Convexity `
  LeanInfoTheory.Examples.Convexity
```

The complete maintained ten-target milestone suite passed with 2,789 jobs.
Direct owner and aggregate consumers exercised all 28 new public declarations;
guarded root and private-helper consumers confirmed the intended boundaries.
All 26 new theorems reported only `propext`, `Classical.choice`, and
`Quot.sound`. The strict placeholder scan, exact declaration/source/anchor and
simp/import audits, twice-repeated byte-stable generators, website checker,
conflict-marker and disposable-probe scans, and final diff/hygiene checks all
pass. The generated references contain 48 modules, 90 local edges, 11
root-reachable modules, 37 opt-in modules, and 862 documented source
declarations. This is the validation evidence preserved by source checkpoint
`5e616d8`; it does not establish remote build or deployment status.

On 2026-07-28, `C6.24` independently completed Chunk 6 validation. The six-
target focused build passed with 2,770 jobs:

```powershell
lake build LeanInfoTheory.Shannon.FiniteFamily `
  LeanInfoTheory.Shannon.SemanticBridge.FiniteFamily `
  LeanInfoTheory.Certificate.FiniteFamily `
  LeanInfoTheory.Examples.FiniteFamily `
  LeanInfoTheory.Shannon.SemanticBridge `
  LeanInfoTheory.Examples
```

The maintained ten-target suite passed with 2,783 jobs, and default
`lake build` passed with 2,240 jobs. Positive direct-import consumers exercised
the lightweight core, semantic aggregate, certificate adapter, and examples
aggregate over infinite and empty index types, dependent heterogeneous
alphabets, empty/singleton/overlapping atoms, duplicate list entries,
arbitrary sources, concrete entropy valuation, and checked/raw certificate
paths. Six guarded negative consumers confirmed root and intermediate
aggregate isolation, private chain-helper visibility, and the absence of a
global example `Fintype` instance.

The strict placeholder scan was clean. A mechanical audit of all 89 new public
theorems reported only `propext`, `Classical.choice`, and `Quot.sound`. Both
generators were byte-idempotent; semantic checks confirmed 43 modules, 75 local
edges, 11 root-reachable modules, 32 opt-in modules, and 834 documented
declarations; and the website checker passed for 12 HTML files and two JSON
files. Root, imports, tracked textbooks, scratch files, generated artifacts,
whitespace, and the complete diff passed the final hygiene review. The pass
used the existing incremental cache rather than a cold release build.

On 2026-07-27, `C6.01` compiled an ignored disposable contract spike with
`lake env lean` and then deleted it. The check elaborated the approved
dependent-family representation for infinite and empty index types,
heterogeneous pointwise-finite alphabets, finite restrictions, repeated list
indices, and the exact `ShannonEntropyVal` field shapes. It changed no
production Lean source and therefore is feasibility evidence, not a new broad
milestone build.

On 2026-07-25, C5.20 passed the focused builds for
`Shannon.BinaryEntropy` (2,233 jobs), `Shannon.Fano` (2,702 jobs),
`Examples.Fano` (2,703 jobs), `Examples` (2,764 jobs), and the lightweight
root (2,240 jobs). The complete ten-target milestone suite passed with 2,779
jobs, and the default `lake build` passed with 2,240 jobs.

Disposable positive consumers exercised all 31 Chunk 5 declarations. Guarded
negative consumers confirmed the BinaryEntropy/Fano, Fano/examples,
private-helper, and lightweight-root boundaries. Axiom output for all 31
declarations contained only `propext`, `Classical.choice`, and `Quot.sound`.
The strict project-source placeholder scan was clean. All temporary consumers
were deleted.

Both generators were run again and reproduced all four artifact hashes byte
for byte. The website checker passed for 12 HTML files and two generated JSON
files. Final source, import, diff, temporary-file, process, textbook-file, and
whitespace hygiene checks found no unexplained artifact.

On 2026-07-25, C5.19 regenerated both source-derived reference sets twice with
byte-identical results. The website checker passed for 12 HTML files and two
generated JSON files, and the scoped diff-hygiene check passed.

On 2026-07-24, the `C5.18` documentation-only source rebuild completed
successfully with 2,764 jobs:

```powershell
lake build LeanInfoTheory.Shannon.Fano `
  LeanInfoTheory.Examples.Fano `
  LeanInfoTheory.Examples
```

The preceding `C5.17` API-freeze build completed successfully with 2,768 jobs:

```powershell
lake build LeanInfoTheory.Shannon.BinaryEntropy `
  LeanInfoTheory.Shannon.Fano `
  LeanInfoTheory.Examples.Fano `
  LeanInfoTheory.Examples `
  LeanInfoTheory
```

The current complete ten-target milestone suite was run on the final Chunk 5
working tree and completed with 2,779 jobs:

```powershell
lake build LeanInfoTheory `
  LeanInfoTheory.Shannon.EntropyBounds `
  LeanInfoTheory.Shannon.Units `
  LeanInfoTheory.Shannon.SemanticBridge `
  LeanInfoTheory.MathlibFragments `
  LeanInfoTheory.Certificate.Submodularity `
  LeanInfoTheory.Certificate.Subadditivity `
  LeanInfoTheory.Certificate.Monotonicity `
  LeanInfoTheory.Certificate.ThreeWaySubadditivity `
  LeanInfoTheory.Examples
```

### Focused build policy

During theorem work, build the touched module and its important downstream
aggregate. Before a milestone, run the current maintained suite in `AGENTS.md`.
The command blocks immediately above are historical Chunk 5--8 evidence and
include pre-Step-4 modules that no longer belong to LeanInfoTheory.

### CI expectations and remote state

`.github/workflows/lean_action_ci.yml`:

1. uses read-only repository permissions, concurrency cancellation, a bounded
   job timeout, and immutable full-commit references for direct actions;
2. runs `python scripts/validate_release.py static`, which checks source trust,
   exact package and preliminary legal metadata, the frozen toolchain/manifest
   relation, the automatic-release interlock, all five generated artifacts
   twice without modifying them, website links and JSON, and repository
   hygiene;
3. invokes the pinned `lean-action` commit for an explicit warning-as-error
   default build and mathlib cache setup;
4. invokes the shared maintained eight-target warning-as-error build;
5. runs fresh retained compatibility and complete current API/import/simp/root-
   export checks, with public and all-project-constant axiom audits (currently
   603 supported declarations; the retained baseline remains 601); and
6. finishes with the shared hygiene gate.

The Pages workflow uses the same non-mutating static contract before uploading
`home_page`, and all direct actions in the Lean, Pages, and manual dependency-
update workflows are pinned to reviewed commits. These are local workflow
definitions only until an approved push produces an exact-SHA remote run.

The GitHub Actions run for validated source baseline `217e35c` completed on
2026-07-23:

- build and placeholder check:
  `https://github.com/serhatemrecoban/LeanInfoTheory/actions/runs/30012026501`;
- website deployment:
  `https://github.com/serhatemrecoban/LeanInfoTheory/actions/runs/30012026200`.

The July 26 post-checkpoint handoff adds `Shannon.Units` to that explicit
workflow list. The final cleanup requires a successful remote workflow run
after push; that operational result does not redefine the validated Lean/source
baseline.

The remote handoff gate for `0324ee6` completed on 2026-07-30:

- build and placeholder check:
  `https://github.com/serhatemrecoban/LeanInfoTheory/actions/runs/30546320537`;
- website deployment:
  `https://github.com/serhatemrecoban/LeanInfoTheory/actions/runs/30546320388`.

Both runs succeeded. This fresh-checkout evidence agrees with the local
Chunk 7 milestone evidence without redefining source checkpoint `5e616d8`.

The remote Chunk 8 source-checkpoint gate for `1eef228` completed on
2026-08-20:

- build and placeholder check:
  `https://github.com/serhatemrecoban/LeanInfoTheory/actions/runs/32380332070`;
- website deployment:
  `https://github.com/serhatemrecoban/LeanInfoTheory/actions/runs/32380332151`.

Both runs succeeded for the exact source checkpoint. The following
documentation-only reconciliation records that remote state without changing
the validated Lean/source baseline.

### C9.01 local tooling validation

At C9.01, the source and dependency identities of the then-unchanged mathematical
library matched the release. Two exports after the isolated release's own warning-as-error build
and one export after a fresh current build agree byte-for-byte on all 601 retained
types. Three real compiling source mutations preserve names while changing a
premise, binder name or binder implicitness; each changes exactly the intended
type. Restoring the source and rebuilding reproduces the original export.
See [the compatibility evidence](compatibility/README.md) and
[step notes](plans/post-release-chunk-09-notes.md) for commands, exact identities,
original-evidence locations and failure disclosures. Current/frozen generation
checks and exporter tests are focused C9.01 checks. They do not replace C9.04's
cumulative qualification or C9.07's clean-checkpoint/full-suite/API-doc duties.

### C9.02 standalone compatibility

```powershell
python -B scripts/validate_release.py compatibility
python -B scripts/compatibility/test_current_policy.py
python -B scripts/compatibility/test_public_api_compatibility.py
python -B scripts/compatibility/run_compatibility_fixtures.py
```

The standalone command derives source inventory and runs its own current build
before retained signatures and compiled import/alias/attribute checks. It
preserves source hashes and original outputs in `.lake/compatibility/`; the real
fixture runner uses an owned ignored source copy. Consult the
[compatibility guide](compatibility/README.md) for strictness, policy records and
the same-type semantic limitation. The Python suites distinguish synthetic and
mocked checks from actual Lean evidence. Qualification and review status is in
the [C9.02 handoff](plans/post-release-chunk-09-notes.md#c902-implementation-and-prepared-handoff-2026-09-12).
C9.03 completed default/trust/API-doc integration. C9.04's completed combined
qualification is recorded in its dated [qualification table](compatibility/c9-04-qualification.md)
and [handoff](plans/post-release-chunk-09-notes.md#c904-qualification-and-prepared-handoff-2026-09-12).
Dated C9.06 theorem/consumer evidence is recorded separately in the
[step handoff](plans/post-release-chunk-09-notes.md#c906-information-decomposition-and-prepared-handoff-2026-09-12); the dated C9.05 evidence remains historical.

### C9.07 completed prerequisite and C10 validation

C9.07's actual private completion record establishes its cumulative qualification
and closure. Its [maintained handoff](handoffs/chunk-9.md) preserves the historical
source and review references. C10.01 passed its required focused builds, static
gate, compiled compatibility and independent review, and is privately closed.
C10.02 also passed focused/static checks and independent strict owner/consumer
review, and is privately closed. C10.03 passed focused/static validation and
independent strict owner/consumer and conversion-guard review, and is privately
closed. C10.04 passed focused/static validation and independent strict checks of
the complete owner, consumer, four signatures and all 21 theorem axiom sets; its
clean report was reconciled and the step privately closed. C10.05 passed its
focused/static and compiled-compatibility checks, with explicit applicability
after private consumer refinements, and independent processing review; its
clean report was reconciled and the step privately closed. C10.06 passed current
focused, generated/static, full trust (including fresh compiled compatibility)
and release-documentation checks, plus independent integrated-consumer/API
review. All four criteria were satisfied, the empty findings were explicitly
reconciled, and exact final-source closure was recorded privately.
C10.07's initial authorized clean-candidate suite and real two-pass current
file-mode API documentation passed. A fresh full-chunk independent review
assessed all 19 approved criteria and its original report was explicitly reconciled.
The [handoff](handoffs/chunk-10.md) identifies evidence and its applicability boundaries.
Final amended-candidate validation, exact API-doc/review applicability and
completion are established by C10.07's source-bound private records. This
maintained chronology does not itself certify closure; prior success does not
validate subsequent changes. No C9 requalification or validator redesign is implied.

### C11.06 cumulative validation boundary

C11.01--C11.05 and their reviews are complete for their captured source. The
selected C11.06 candidate retains their Lean/public API and adds cumulative
qualification and maintained context. The explicitly authorized initial checkpoint
`2147dd3449af620f41d9bed8d37c5be8252f20e8` passed the complete clean routine
suite, including compatibility, exact imports/root/attributes, all-project trust,
examples, generated references, website and hygiene. Its real two-pass current
API-doc gate and actual inspection expose the Coupling owner and all ten public
declarations with exact source/configuration attestation. The
[handoff evidence](handoffs/chunk-11.md#c1106-initial-evidence-and-applicability)
identifies the original results. Amendments require renewed complete routine
validation and exact API-doc applicability.

A fresh bound full-chunk review must assess all 17 approved criteria, including
the complete edge matrix, both private consumers, earlier-report reconciliation
and handoff readiness. Preserve and reconcile every original finding and criterion
assessment, including a clean report. Correct material issues and obtain renewed
review for material changes or criterion gaps. After every authorized amendment,
repeat the full routine suite; reuse API-doc evidence only when its exact inputs
and attestation remain applicable, otherwise repeat both real passes. Establish
R-to-F applicability, finish captured documents, prepare exact F and complete the
supported private closure. A favorable earlier or cumulative report alone does
not complete C11.06.

The [maintained handoff](handoffs/chunk-11.md) and
[implementation notes](plans/post-release-chunk-11-notes.md) preserve actual prior
evidence, source decisions, original failures, dependency-identity supplements
and the C10 new-module HTML-cache observation. Consult the C11.06 source-bound
private records for actual cumulative results and exact completion status.
No later chunk, push, publication or current-doc staging into the frozen release
route is authorized by this closeout request.

### Generated documentation and website checks

Use:

```powershell
python scripts/generate_v0_1_public_api.py --check
python scripts/generate_current_public_api.py --check
python scripts/generate_website_blueprint.py --check
python scripts/generate_website_api_index.py --check
python scripts/validate_release.py static
```

The separate, potentially multi-hour signature-documentation gate is:

```powershell
python scripts/validate_release.py api-docs
```

Run it for an explicitly selected API-documentation milestone, including C14.04,
or the approved manual release gate, not as an ordinary push/pull-request check.
C14.04 requires a real two-pass current file-mode result on its exact
candidate; set the pinned Windows `LEANINFOTHEORY_ZIG` prerequisite. The static command above
checks the immutable documentation-tool pins and configuration without
regenerating the API-doc output.

The historical pre-release-Step-4 generated artifacts recorded the then-current
Chunk 8 surface (these are not the current files):

- 51 modules and 100 local import edges;
- 11 root-reachable and 40 separately importable modules;
- 880 public source declarations and 0 undocumented declarations.

`C6.23` corrected nested ordinary block-comment handling, so prose in
`Certificate.FiniteFamily` no longer creates a false declaration candidate.
`C7.21` retained that parser fix while adding curated Chunk 7 module metadata.
`C8.23` added the three Chunk 8 owners, corrected same-line leading attribute
recognition, and regenerated both reference sets. `C8.24` reproduced all four
artifacts byte-for-byte on the second pass and rechecked counts, source links,
unique anchors, module summaries, aggregate imports, root reachability, private
helper exclusion, and website consistency.

Steps 4--7 froze the historical release surface. The generated cumulative C12 totals
were 55 modules, 117 local edges, 5 root-reachable modules, 50 separate-import
modules and 757 declarations (756 documented). That supported surface contained
34 modules, 642 documented declarations, 94 reviewed simp declarations and
92 facade exports. The frozen release retains 601 declarations.
The source index is distinct from signature-bearing doc-gen. C10's completed
routine/API-doc checks and reconciled cumulative review remain evidence for
their captured source, not current documentation of the current Pinsker owner.
C11.01--C11.05 completion records preserve their focused/static/documentation/trust
evidence. C11.06's initial clean routine suite and real two-pass current API-doc
gate passed on the authorized checkpoint. The [C11 handoff](handoffs/chunk-11.md)
preserves original results; source-bound private records establish applicability
to amendments, fresh all-17-criterion review, reconciliation and exact completion.
C12.01--C12.03 have completed source-bound reviews and validation records.
The C12.03 full trust audit covered 55 modules and 1,746 local constants, using
only `propext`, `Classical.choice` and `Quot.sound`. C12.04's corrected
focused/static checks and actual current two-pass API docs with declaration
inspection passed. The authorized initial checkpoint `44d300c` also passed the
complete routine suite in the separate clean validation checkout. Final amended
candidate validation, exact documentation applicability and the fresh cumulative
review are preserved by the source-bound completion records at `492cd6e`. Its [handoff](handoffs/chunk-12.md)
distinguishes prior and current evidence and records the warning-enforcement audit.
Deployment status is checked from the Pages workflow after push rather than
inferred from local content. The public site is:
`https://serhatemrecoban.github.io/LeanInfoTheory/`.

### Placeholder and trust restrictions

- No `sorry`, `admit`, unapproved `axiom`, `opaque`, or `undefined` in project
  Lean source.
- No unsafe or partial declaration, external implementation hook,
  native-decision shortcut, or run tactic in project Lean source.
- Every compiled project constant may depend only on `propext`,
  `Classical.choice`, and `Quot.sound`.
- No certificate parser, checker, DSL, or solver is part of LeanInfoTheory.
- Successful compilation does not by itself prove an API is appropriately
  scoped; module, support, null-fiber, and equality contracts still require
  review.

## 17. Guidance for Different Assistant Roles

### General Assistant

1. Read Sections 0-4, 8, 11-14, and 16.
2. Check current Git status, `origin/master`, current CI, and any new project
   log entries.
3. Perform periodic cross-thread reconciliation after chunks or architectural
   checkpoints without treating this role as exclusive ownership or a
   prerequisite for other project threads' materially justified edits.
4. Keep future-work status separate from immediate work.
5. Do not silently rewrite history or promote an uncertain plan.

### Chunk implementation assistant

1. Read `AGENTS.md`, Sections 0, 3, 6, 7, 9, 11, 12, and 16.
2. Read the owning source modules and direct imports before editing.
3. Read the exact textbook theorem family for the active step.
4. Use temporary proof spikes to validate difficult contracts, then delete
   them.
5. Run focused builds, audit new names under Note 14, update the log as
   requested, and run the full suite at the milestone.

### Proof-review assistant

1. Treat current source and the compiled theorem statement as primary.
2. Check support, `ENNReal.top`, null fibers, coordinate orientation,
   `Fintype` versus `Finite`, and local measurable assumptions.
3. Check whether private helper promotion or a new alias is truly justified.
4. Verify downstream consumers and missing edge-case tests.
5. Report findings before summaries, with file and line references.

### Documentation assistant

1. Read Sections 0, 1, 4-8, 11, and 16.
2. Use the generated declaration index for current names and paths.
3. Distinguish proved, reused from mathlib, demonstrated by an example,
   generated, planned, and speculative work.
4. Do not call the current dependency map theorem-level leanblueprint or the
   API index full doc-gen.
5. Regenerate and check website artifacts after public Lean import or
   declaration changes.

### Mathematical brainstorming assistant

1. Read Sections 2, 3, 6, 9-13, and 15.
2. Separate mathematical desirability from current Lean feasibility and
   module ownership.
3. Identify which current declarations a proposal reuses.
4. State edge cases and likely support/finiteness assumptions.
5. Mark alternatives as proposals until the project lead approves a plan.

## 18. Pointers to Detailed Historical Records

### Maintained documents

- [Chunk 23 handoff](handoffs/chunk-23.md): delivered channel-code/converse APIs,
  actual consumers, source adaptations, earlier evidence and pending cumulative
  clean/API/review duties plus C24 prerequisites.

- [Chunk 17 handoff](handoffs/chunk-17.md): delivered product channels, exact
  consumers and boundaries, recorded cumulative qualification and C18/C23 contracts.

- [README](../README.md): public project status and module overview.
- [Agent instructions](../AGENTS.md): operational and naming rules.
- [Current Lean state](current-lean-state.md): detailed completed chunk and
  theorem status.
- [Project log](project-log.md): chronological implementation record and all
  40 numbered Future Work Notes.
- [Foundation conventions](foundation-conventions.md): stable mathematical and
  import conventions.
- [Roadmap](roadmap.md): public near-, medium-, and long-term milestones.
- [Downstream API feedback](downstream-api-feedback.md): canonical intake and
  triage for deduplicated post-release discoverability evidence.
- [Chunk 9 handoff](handoffs/chunk-9.md): delivered growth gates/helpers, exact
  evidence references, cumulative closeout requirements and remaining-work triggers.
- [Chunk 11 handoff](handoffs/chunk-11.md): ten public coupling declarations,
  private consumers, prior evidence and limits, pending cumulative closeout, and
  C12/C14 prerequisites and remaining-work owners.
- [Chunk 14 handoff](handoffs/chunk-14.md): six continuity declarations, private
  mathematical consumers, completed Step 1--3 evidence, pending C14.04 cumulative
  qualification and remaining-work owners/triggers.
- [Chunk 5 plan](plans/chapter2-chunk-05.md): approved step contracts and
  implementation outcomes for the completed finite-Fano phase.
- [Chunk 6 plan](plans/chapter2-chunk-06.md): approved finite-family,
  concrete-valuation, and checked-certificate implementation sequence.
- [Chunk 7 plan](plans/chapter2-chunk-07.md): completed finite log-sum,
  mixture, entropy/KL convexity, and mutual-information implementation
  sequence with checkpoint evidence.
- [Chunk 8 plan](plans/chapter2-chunk-08.md): approved finite conditional-KL,
  conditional-family CMI, and mutual-independence implementation sequence;
  complete through `C8.24` and checkpointed as `1eef228`.
- [Semantic bridge design](semantic-bridge-design.md): original bridge design
  and conditional-law choices.
- [Semantic bridge API audit](semantic-bridge-api-audit.md): audited mathlib
  and local helper boundaries.
- [Blueprint overview](../blueprint/README.md): current generated-documentation
  scope and long-term blueprint layers.

### Generated references

- [Declaration index](../home_page/docs/declaration_index.json)
- [Module graph](../home_page/blueprint/module_graph.json)
- [Hand-written module guide](../home_page/module-guide.html)

### Phase checkpoints

- Pre-roadmap transition: `7855d0d`
- Chunk 1: `7ab3aa0`
- Chunk 2: `e5e9825`
- Chunk 3: `a5cc9e9`
- Chunk 4: `f990f2e`
- Chunk 5 handoff cleanup: `11e071c`
- Shared canonical-memory policy: `2413cb1`
- Chunk 5 implementation and validated Lean/source baseline: `ec78829`
- Chunk 6 implementation and validated Lean/source baseline: `7b5f0db`
- Chunk 7 implementation and validated Lean/source baseline: `5e616d8`
- Chunk 8 implementation and validated Lean/source baseline: `1eef228`

### Temporary historical inputs

The ignored reports
`tmp/codex-handoffs/pre-roadmap-inherited-context.md` and
`tmp/codex-handoffs/chunks-1-4-inherited-context.md` were reconciliation
inputs for this document. They are not canonical, may be deleted, and must
never override current source or maintained documentation.
