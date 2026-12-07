# LeanInfoTheory

[![Lean build and release gates](https://github.com/serhatemrecoban/LeanInfoTheory/actions/workflows/lean_action_ci.yml/badge.svg)](https://github.com/serhatemrecoban/LeanInfoTheory/actions/workflows/lean_action_ci.yml)
[![Deploy main website](https://github.com/serhatemrecoban/LeanInfoTheory/actions/workflows/promote-v04-pages.yml/badge.svg)](https://github.com/serhatemrecoban/LeanInfoTheory/actions/workflows/promote-v04-pages.yml)
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.22229598.svg)](https://doi.org/10.5281/zenodo.22229598)

**A machine-checked information theory library for Lean 4.**

LeanInfoTheory brings finite probability laws, Shannon information measures,
channels and coding theorems together in a reusable API built on mathlib.
Use it to prove statements about finite distributions, tests and codes in Lean.

The goal of LeanInfoTheory is to build a foundation for a collaboratively
maintained information-theory library.

Created and maintained by [Serhat Emre Coban](https://serhatemrecoban.github.io/).
[Collaboration guide](CONTRIBUTING.md) · [Contributors and acknowledgments](#contributors-and-acknowledgments)

Version **0.4.0** (7 December 2026) contains **987 supported declarations in 90 modules**.
Its 69 additions cover transmission at capacity, channel optimization, block distortion and finite-block testing.
LeanInfoTheory uses the **Apache-2.0** license.

[Get started](#installation) ·
[Practical guides](https://serhatemrecoban.github.io/LeanInfoTheory/docs/) ·
[v0.4.0 API reference](https://serhatemrecoban.github.io/LeanInfoTheory/docs/v0.4.0/) ·
[Theorem highlights](https://serhatemrecoban.github.io/LeanInfoTheory/theorems.html) ·
[PFR case study](https://serhatemrecoban.github.io/LeanInfoTheory/docs/research-projects.html#pfr-case-study) ·
[Cite v0.4.0](#citation) ·
[Watch my LeanInfoTheory talk at EPFL](https://youtu.be/CXHebbD7ouA)

## What's new in v0.4.0

- **How many symbols can a decoder recover?** For a finite iid source and a finite memoryless channel with nonempty input and one use per source symbol, vanishing expected symbol-error fraction is achievable exactly when `H ≤ C`. This includes equality; it does not assert vanishing *block* error there. This is one of seven packages motivated by Shannon’s 1948 paper, alongside minimum cover budgets, equivocation, capacity optimizers and fair-bit fidelity. [Symbol-error theorem](https://serhatemrecoban.github.io/LeanInfoTheory-API-v0.4.0/v0.4.0/LeanInfoTheory/Shannon/SourceChannelSymbolConverse.html#LeanInfoTheory.Shannon.exists_sourceChannelCode_tendsto_symbolErrorFraction_zero_iff)
- **How much distortion does a reconstruction incur?** Compute the mean loss and the probability of strictly exceeding a threshold on the same source/reconstruction pair. At positive length, decoded Hamming loss averages to the expected fraction of wrong symbols. [Prove the mean loss for two receivers](https://serhatemrecoban.github.io/LeanInfoTheory/docs/release-4-examples.html#two-receivers)
- **How small can a test’s miss probability be?** At positive iid blocklength and size cap `0 < α < 1`, a randomized optimum exists for every pair of finite laws. With null support included in alternative support, likelihood tails give finite-block bounds on that optimum. [Fixed-level testing API](https://serhatemrecoban.github.io/LeanInfoTheory-API-v0.4.0/v0.4.0/LeanInfoTheory/Probability/IidBinaryTesting.html#PMF.BinaryTest.isLeast_iidMinTypeIIError)

From the v0.3.0 baseline (918 declarations, 77 modules), the Shannon 1948 work adds 46 declarations to reach 964 in 87 modules; distortion adds 12, and testing adds 11. The lightweight root still exports 92 declarations and the reviewed `simp` set has 94. No general R(D) theorem or Stein’s lemma is part of v0.4.0. [Release notes](docs/releases/v0.4.0.md) · [Project paper on arXiv](https://arxiv.org/abs/2612.03923)

<details>
<summary>Historical v0.3.0 highlights and examples</summary>

## What's new in v0.3.0

Use a focused import to bring a package into your own proof. Each example links to the theorem’s full Lean signature.

- **Finite hypothesis testing and Neyman–Pearson.**
  For two finite laws and any size budget in [0, 1], a randomized likelihood-threshold test attains that size and maximizes power. A shared randomization probability handles threshold ties.
  Import `LeanInfoTheory.Probability.NeymanPearson`.
  [Exact-size test](https://serhatemrecoban.github.io/LeanInfoTheory-API-v0.3.0/v0.3.0/LeanInfoTheory/Probability/NeymanPearson.html#PMF.BinaryTest.exists_likelihoodThresholdTest) · [Test at size ¼](https://serhatemrecoban.github.io/LeanInfoTheory/docs/release-3-examples.html#finite-testing)
- **Information density and one-shot coding.**
  At fixed blocklength and positive message count `M`, a deterministic code has uniform-message average error at most the probability of missing threshold `t` under the true input–output law plus `(M − 1) exp(−t)`. Threshold ties count as misses. The log-likelihood interpretation requires joint support.
  Import `LeanInfoTheory.Shannon.ChannelCodingOneShot`.
  [One-shot error bound](https://serhatemrecoban.github.io/LeanInfoTheory-API-v0.3.0/v0.3.0/LeanInfoTheory/Shannon/ChannelCodingOneShot.html#LeanInfoTheory.Shannon.exists_blockChannelCode_errorProbability_le_of_infoDensityThreshold) · [Bound two-message error](https://serhatemrecoban.github.io/LeanInfoTheory/docs/release-3-examples.html#one-shot)
- **Operational channel capacity and expurgation.**
  For a finite memoryless channel with nonempty input, information capacity is the least upper bound of rates achievable with vanishing average error. Expurgating the high-error messages retains at least half the messages and gives vanishing maximal error.
  Import `LeanInfoTheory.Shannon.OperationalCapacity` and `LeanInfoTheory.Shannon.OperationalExpurgation`.
  [Capacity as a least upper bound](https://serhatemrecoban.github.io/LeanInfoTheory-API-v0.3.0/v0.3.0/LeanInfoTheory/Shannon/OperationalCapacity.html#LeanInfoTheory.Shannon.isLUB_isAchievableRate) · [Handle zero capacity](https://serhatemrecoban.github.io/LeanInfoTheory/docs/release-3-examples.html#capacity)
- **Lossless source–channel separation.**
  With one channel use per iid source symbol, source entropy below channel capacity (`H < C`) suffices for vanishing block error, and vanishing block error implies `H ≤ C`. The equality case remains open here.
  Import `LeanInfoTheory.Shannon.SourceChannelSeparation` and `LeanInfoTheory.Shannon.SourceChannelConverse`.
  [Direct separation theorem](https://serhatemrecoban.github.io/LeanInfoTheory-API-v0.3.0/v0.3.0/LeanInfoTheory/Shannon/SourceChannelSeparation.html#LeanInfoTheory.Shannon.exists_sourceChannelCode_tendsto_errorProbability_zero) · [Apply an error tolerance](https://serhatemrecoban.github.io/LeanInfoTheory/docs/release-3-examples.html#separation)
- **Binary prefix coding.**
  On the actual support of a finite source, the optimal expected prefix length per symbol for an iid block of positive length `n` is at least the entropy in bits and less than that entropy plus `1/n`.
  Import `LeanInfoTheory.Shannon.PrefixCodeLengthIid`.
  [Per-symbol length bounds](https://serhatemrecoban.github.io/LeanInfoTheory-API-v0.3.0/v0.3.0/LeanInfoTheory/Shannon/PrefixCodeLengthIid.html#LeanInfoTheory.Shannon.optimalPrefixLength_iid_div_bounds) · [Bound two-symbol blocks](https://serhatemrecoban.github.io/LeanInfoTheory/docs/release-3-examples.html#prefix)
- **Method of types.**
  For positive blocklength, a type class has iid probability equal to its multinomial cardinality times `exp(−n(H(q) + D(q‖p)))` when empirical law `q` is supported by prior `p`. Entropy and KL use nats. If an observed symbol has zero prior mass, the class has probability zero and KL is infinite.
  Import `LeanInfoTheory.Shannon.TypeClassProbability`.
  [Exact type-class probability](https://serhatemrecoban.github.io/LeanInfoTheory-API-v0.3.0/v0.3.0/LeanInfoTheory/Shannon/TypeClassProbability.html#LeanInfoTheory.Shannon.iid_toOuterMeasure_typeClass) · [Compute type-class mass](https://serhatemrecoban.github.io/LeanInfoTheory/docs/release-3-examples.html#types)

The [v0.3.0 release notes](docs/releases/v0.3.0.md) give the assumptions
and scope of each package.

</details>

## What you can build

- **Research formalizations:** reuse information identities, inequalities, and
  equality characterizations in your own mathematical arguments.
- **Channel and inference proofs:** work with finite stochastic channels,
  conditional independence, data processing, and sufficient statistics.
- **Information-theoretic tools:** build downstream applications on checked
  mathematical results, without adding application-specific machinery to the
  library itself.

Start with [getting started](home_page/docs/getting-started.html),
[information measures](home_page/docs/information-measures.html), or
[Markov chains and data processing](home_page/docs/markov-data-processing.html).
The [research-project guide](home_page/docs/research-projects.html) explains how
to choose a release, map paper statements to APIs, and keep new mathematics in
the right project.

## Positioning

LeanInfoTheory is a reusable Lean 4 and mathlib library for finite Shannon
information theory. It complements mathlib's existing binary and q-ary entropy,
measure-theoretic KL divergence, and coding foundations with a coherent
finite-`PMF` API for entropy, information measures, channels, semantic bridges,
Markov structure, data processing, finite families, and sufficiency.

Certificate representations, parsers, checking DSLs, import adapters, and
application demonstrations belong to downstream projects. Paper-specific
constructions also remain downstream. Broadly reusable information-theory
results stay in LeanInfoTheory when their ownership and assumptions are general.

<details>
<summary>Release details, validation, and current development</summary>

## Release

### v0.4.0

See the [fourth-release notes](docs/releases/v0.4.0.md) for results, assumptions and attribution.

### Historical v0.3.0

The [third-release notes](docs/releases/v0.3.0.md) cover six packages, the supported imports and the limits of the coding theorems. The lightweight root exports 92 declarations.

### Historical v0.2.0

**811 supported declarations. 57 supported modules.**
Version **0.2.0**, dated **5 November 2026**, expands the library by 210
supported declarations and 26 modules while retaining the original surface.
The [published release notes](https://github.com/serhatemrecoban/LeanInfoTheory/releases/tag/v0.2.0)
describe the mathematical coverage, assumptions and limits. Zenodo archives this version at
[10.5281/zenodo.23973538](https://doi.org/10.5281/zenodo.23973538).

Its mathematical coverage includes total variation, maximal couplings and
transport, Markov gluing, Pinsker, finite-alphabet continuity and topology;
independent finite products and iid blocks; weak AEP and fixed-length source
coding, with achievability strictly above entropy and source converses below
entropy; and attained finite-channel information capacity, product and standard
channel formulas, and actual-code finite/asymptotic weak converses.

Version 0.2.0 proves a channel weak converse. The third release
adds channel achievability and the operational capacity theorem. Canonical
units are **nats**.

### Historical v0.1.0

The [original release notes](docs/releases/v0.1.0.md) and versioned documentation
remain available unchanged.

`v0.1.0` is the first public-library release of LeanInfoTheory. It establishes
a reusable finite-information-theory foundation and the source-compatibility
baseline for the `0.1.x` line. Its scope is deliberately foundational: this
release does not claim a complete formalization of information theory or of any
particular textbook or research paper.
The release date is `2026-09-01` in Europe/Zurich. Zenodo archived the immutable
GitHub Release and issued the version DOI
[`10.5281/zenodo.22229599`](https://doi.org/10.5281/zenodo.22229599). The
all-versions DOI is
[`10.5281/zenodo.22229598`](https://doi.org/10.5281/zenodo.22229598). The tagged citation file records the original publication date.

The released `v0.1.0` surface contains 31 modules, 601 documented
project-owned declarations, 92 lightweight-root exports, and 94 reviewed
`simp` declarations. Maintained release validation rejects proof placeholders
and permits only `propext`, `Classical.choice`, and `Quot.sound` as axioms.
Signature-bearing API documentation covers all 601 supported declarations at
the versioned `/docs/v0.1.0/` route, with source links bound to the exact
release commit. The release process also validates a clean exact checkout and
a minimal external Lake consumer.

The historical release and its 601-declaration retained contract remain unchanged.
Validation compares that baseline and the complete 811-declaration surface
independently of current inventory, imports, attributes, documentation and trust.
See the [compatibility checks](docs/compatibility/README.md) for their limits.

</details>

## Installation

LeanInfoTheory `v0.4.0` targets Lean 4 and mathlib `v4.33.1`. Align the
consumer project's `lean-toolchain` with:

```text
leanprover/lean4:v4.33.1
```

For a tag-based installation, add the v0.4.0 dependency to your project's `lakefile.toml`.

```toml
[[require]]
name = "LeanInfoTheory"
git = "https://github.com/serhatemrecoban/LeanInfoTheory"
rev = "v0.4.0"
```

Projects pinned to an earlier tag can use the [v0.3.0 API](https://serhatemrecoban.github.io/LeanInfoTheory/docs/v0.3.0/), [v0.2.0 API](https://serhatemrecoban.github.io/LeanInfoTheory/docs/v0.2.0/) or the [v0.1.0 API](https://serhatemrecoban.github.io/LeanInfoTheory/docs/v0.1.0/).

Update dependencies, fetch the mathlib cache, and build:

```sh
lake update
lake exe cache get
lake build
```

LeanInfoTheory declares `fixedToolchain = true`. Lake may prioritize that
toolchain during dependency resolution, so a consumer should not silently mix
LeanInfoTheory `v0.4.0` with incompatible Lean, mathlib, or other fixed-toolchain
dependencies. Use the immutable version tag rather than an untagged branch when
reproducibility matters.

### Working from a source checkout

Use the pinned toolchain and build the complete mathematical umbrella:

```sh
lake exe cache get
lake build LeanInfoTheory.Shannon
```

A separate project can instead point to an existing local checkout with the
following path dependency, replacing the example path with its real location:

```toml
[[require]]
name = "LeanInfoTheory"
path = "../LeanInfoTheory"
```

Record the exact source tree and local changes used. A moving path dependency
does not provide an immutable release identity. The marked examples below are
checked in-tree. The [external consumer account](docs/qualification/c24-external-consumer.md)
and [qualification handoff](docs/handoffs/chunk-24.md) record the completed local runs; any successor SHA requires fresh external
compilation. For reproducible use, select a published immutable tag from the
GitHub Releases page and retain the resolved toolchain and manifest.

## Five-minute quick start

Each Lean block in this section is compiled independently with warnings treated
as errors by the maintained release validator. The larger in-tree example
hierarchy is linked below.

### Lightweight root

Use `LeanInfoTheory` for the lightweight finite-PMF and information-measure
surface:

<!-- lean-example:lightweight-root -->
```lean
import LeanInfoTheory

open LeanInfoTheory.Shannon

example : entropy (PMF.pure false) = 0 := by
  exact entropy_pure false
```

### Complete supported umbrella

Use `LeanInfoTheory.Shannon` when dependency weight is not a concern and the
complete supported mathematical stack is wanted:

<!-- lean-example:full-umbrella -->
```lean
import LeanInfoTheory.Shannon

open LeanInfoTheory.Shannon

example (p : PMF (Bool × Bool)) :
    condEntropy p ≤ entropy (fstMarginal p) := by
  exact condEntropy_le_entropy_fstMarginal p
```

### Focused channel import

Channels are ordinary functions `α → PMF β`; an input law `p` is sent through
`W` using `p.bind W`:

<!-- lean-example:focused-channel -->
```lean
import LeanInfoTheory.Probability.FiniteChannel

noncomputable def flipChannel : Bool → PMF Bool :=
  PMF.deterministicChannel Bool.not

example (p : PMF Bool) :
    p.bind flipChannel = p.map Bool.not := by
  exact PMF.bind_deterministicChannel p Bool.not
```

### Convert nats to bits

Canonical information quantities use natural logarithms. Conversion to bits is
an opt-in scalar operation:

<!-- lean-example:nats-to-bits -->
```lean
import LeanInfoTheory.Shannon.Units

open scoped BigOperators
open LeanInfoTheory.Shannon

example (p : PMF Bool) :
    natsToBits (entropy p) =
      ∑ b, -(p b).toReal * Real.logb 2 (p b).toReal := by
  simpa [natsToBits, natsToBase] using entropy_div_log p 2
```

### Keep the real-KL guard

Mathlib's canonical KL divergence is `ENNReal`-valued and can be infinite.
Real-valued consequences therefore retain a support or finiteness guard:

<!-- lean-example:guarded-real-kl -->
```lean
import LeanInfoTheory.Shannon.SemanticBridge.KL

open LeanInfoTheory.Shannon
open MeasureTheory

example {α : Type*} [Finite α]
    [MeasurableSpace α] [MeasurableSingletonClass α]
    (p q : PMF α) (h : p.support ⊆ q.support) :
    (InformationTheory.klDiv p.toMeasure q.toMeasure).toReal = 0 ↔ p = q := by
  exact toReal_klDiv_pmf_eq_zero_iff p q h
```

## Choosing imports

For the new results, start with `LeanInfoTheory.Shannon.SourceChannelSymbolConverse`,
`LeanInfoTheory.Shannon.LossySourceCoding`, `LeanInfoTheory.Shannon.SourceChannelDistortion`
or `LeanInfoTheory.Probability.IidBinaryTesting`. The [module guide](https://serhatemrecoban.github.io/LeanInfoTheory/module-guide.html#v04-modules) groups the other focused imports by question.
The table below lists earlier imports retained in v0.4.0.

| Import | Intended use |
| --- | --- |
| `LeanInfoTheory` | Lightweight finite-PMF support, entropy, and elementary information measures. |
| `LeanInfoTheory.Shannon` | Complete supported mathematical umbrella. |
| `LeanInfoTheory.Probability.FiniteChannel` | Raw PMF-valued channels and elementary channel laws. |
| `LeanInfoTheory.Shannon.EntropyBounds` | Sharp alphabet- and support-cardinality entropy bounds. |
| `LeanInfoTheory.Shannon.Fano` | Deterministic decoding error and finite Fano inequalities. |
| `LeanInfoTheory.Shannon.FiniteFamily` | Dependent finite families and chain-rule algebra. |
| `LeanInfoTheory.Shannon.Units` | Scalar conversion from nats to another valid base or bits. |
| `LeanInfoTheory.Shannon.SemanticBridge` | Complete conditional-law, KL, independence, Markov, data-processing, convexity, finite-family, Pinsker and sufficiency bridge in current source; Pinsker is new in v0.2.0. |
| `LeanInfoTheory.Shannon.SemanticBridge.Pinsker` | **New in v0.2.0:** canonical ENNReal Pinsker, support-guarded Real bounds and quantitative independence in nats. |
| `LeanInfoTheory.Probability.TotalVariation` / `Coupling` | New in v0.2.0: TV, maximal couplings and coupling transport. |
| `LeanInfoTheory.Probability.FiniteProduct` / `Iid` | New in v0.2.0: independent products and finite iid blocks. |
| `LeanInfoTheory.Shannon.SemanticBridge.AEP` | New in v0.2.0: finite-iid weak AEP and typical-set probability limit. |
| `LeanInfoTheory.Shannon.SourceCodingAsymptotic` | New in v0.2.0: fixed-length source achievability, converse and threshold APIs. |
| `LeanInfoTheory.Shannon.ChannelCapacity` / `StandardChannelCapacity` | New in v0.2.0: attained information capacity and standard-channel formulas. |
| `LeanInfoTheory.Shannon.ChannelCodingAsymptotic` | New in v0.2.0: vanishing-error rate upper bounds and weak-converse obstructions. |

Focused semantic submodules remain supported imports when the full bridge is
unnecessary. The exact historical supported list and frozen declarations are in
the [`v0.1.x` public API contract](docs/v0.1-public-api.md) and its
[frozen release manifest](docs/v0.1-public-api.json). The
[current manifest](docs/current-public-api.json) lists all 987 supported
declarations and their owning modules in v0.4.0.

`LeanInfoTheory.Basic`, `LeanInfoTheory.MathlibFragments`, and the
`LeanInfoTheory.Examples` hierarchy are maintained development, reference, and
regression anchors, but they are not part of the supported release API. Neither public
mathematical umbrella imports them.

## Supported mathematical scope

The retained foundation includes:

- finite `PMF` support, real-mass, map, bind, mixture, product, marginal, and
  raw channel utilities;
- finite entropy, conditional entropy, mutual information, conditional mutual
  information, their random-variable forms, and pair/triple/family chain rules;
- entropy bounds and equality cases, deterministic processing, recovery,
  submodularity, subadditivity, and finite Fano inequalities;
- finite-family entropy and information algebra, including dependent alphabets
  and mutual-independence equality characterizations;
- semantic conditional-law and expected-self-information views;
- finite PMF bridges to mathlib KL divergence, including support/finiteness,
  equality, log-sum, convexity, conditional-KL, and data-processing results;
- ordinary and conditional independence, finite Markov chains, stochastic
  channels, posteriors, and information-processing theorems; and
- fixed-prior and model-family sufficiency, exact recovery, Fisher--Neyman
  factorization, and guarded KL-preservation characterizations.

The mathematical development draws on standard references, including Thomas M.
Cover and Joy A. Thomas, *Elements of Information Theory* (John Wiley & Sons,
1991). See the [foundation conventions](docs/foundation-conventions.md) for the
broader reference set and the conventions used when adapting textbook
statements to Lean and mathlib.

## Mathematical conventions and limitations

- Canonical real-valued entropy and information quantities are measured in
  **nats**, matching mathlib's natural-logarithm APIs. `natsToBase b` is
  algebraically total, but its information-theoretic interpretation requires
  `1 < b`; `natsToBits` is the base-two specialization.
- Random-variable quantities are defined through pushforward laws using
  `PMF.map`. Product types are right-associated.
- Finite-alphabet assumptions remain visible in theorem statements. Source
  probability spaces are not made finite merely because a random variable has
  a finite codomain.
- Support-sensitive results keep their support hypotheses. Total conditional
  laws may use a documented fallback on null fibers, but no theorem assigns
  probabilistic meaning to that fallback.
- `InformationTheory.klDiv` remains canonically `ENNReal`-valued. Do not treat
  `ENNReal.toReal ⊤ = 0` as a finite KL value; establish support inclusion,
  absolute continuity, or another finiteness guard before real conversion.
- Channels remain functions `α → PMF β`; the library does not introduce a
  second bundled finite-channel abstraction.

Version 0.3.0 proves finite memoryless channel achievability strictly below
capacity and a weak converse. The separation theorem uses an iid source and
one channel use per symbol. Binary prefix lengths are measured in bits on the
source support. A channel strong converse, feedback or cost-constrained coding,
and general stationary or ergodic sources remain outside this scope.
See the [limitations register](docs/lean-info-theory-living-summary.md#11-known-limitations-and-open-questions).

## Compatibility policy

The retained v0.1.0, v0.2.0 and v0.3.0 surfaces preserve public module paths, project-owned
names, namespaces, types, assumptions, documented semantics, root exports and
reviewed attributes. No breaking migration is selected. A minor version number
does not waive a retained contract; a necessary breaking change needs an explicit
migration decision. Private declarations, proof terms, generated names, imported
mathlib declarations and explicitly non-stable modules are outside this promise.

The original 601-declaration contract remains a separate historical comparison.
The 811- and 918-declaration comparisons retain elaborated types, universes,
ownership, import boundaries, root exports and reviewed attributes. Source
inventory and rendered documentation do not establish compatibility by themselves,
and equal types do not prove unchanged definition bodies or mathematical semantics.
See the [release contract](docs/v0.2-release-contract.md) and
[retained-API account](docs/compatibility/README.md).

## Examples and documentation

### Perfect Functional Representations case study

[PerfectFunctionalRepresentationsLean](https://serhatemrecoban.github.io/PerfectFunctionalRepresentationsLean/)
formalizes the definitions and main results of *On Perfect Functional Representations*,
within its documented finite-alphabet, support and auxiliary-variable qualifications.
It was completed using unchanged LeanInfoTheory v0.1.0, with paper-specific
constructions kept downstream. It demonstrates historical library reuse.

Historical use of v0.1.0 and the independent compatibility validation of v0.2.0
are distinct evidence. The [research-project guide](home_page/docs/research-projects.html#pfr-case-study)
describes the reuse lessons and the boundary between general library results and
paper-specific downstream constructions.

### Guides and examples

Three worked examples from Shannon’s paper show equivocation in bits, the
prefix-code overhead for a repeated fair bit, and the two-class form of the
iid AEP. [Research-project guide](home_page/docs/research-projects.html#shannon-1948)

In v0.4.0, `LeanInfoTheory.Shannon.SourceChannelSymbolError`
extends source–channel separation to equality for expected symbol-error fraction.
For a finite iid source and finite memoryless channel with one use per source
symbol, a single deterministic family has vanishing symbol error when
`entropy p ≤ channelCapacity W`. The examples compute both error criteria for
a decoder that flips the first bit of every positive-length noiseless block.
[Theorem and proof](LeanInfoTheory/Shannon/SourceChannelSymbolError.lean) · [Examples](LeanInfoTheory/Examples/SourceChannelSymbolError.lean)

The converse makes this an equivalence. Above capacity, one positive lower
bound on the expected fraction of wrong symbols holds for every deterministic
code at every positive length. Before decoding, the uncertainty about the
source word given the channel output is at least `n * (H - C)` nats. For two
independent fair bits sent through a constant channel and reconstructed as
`00`, the expected fraction wrong is (1/2) and the probability of a wrong
word is (3/4).
[Symbol-error converse](LeanInfoTheory/Shannon/SourceChannelSymbolConverse.lean) · [Two-bit example](LeanInfoTheory/Examples/SourceChannelSymbolConverse.lean)

The smallest attainable limiting equivocation per source symbol is
`max 0 (H - C)` nats. One deterministic encoder family attains it. For
example, a noiseless channel carrying one bit of each independent fair
two-bit source symbol leaves one bit uncertain. A decoder that always
returns a fixed symbol leaves both bits uncertain to someone observing
only its reconstruction.
[Attaining encoder families](LeanInfoTheory/Shannon/SourceChannelEquivocation.lean) · [Worked example](LeanInfoTheory/Examples/SourceChannelEquivocation.lean)

For fixed-length source coding, v0.4.0 also gives the exact
message budget for any target success probability `0 < q ≤ 1`. It is the
smallest number of outcomes whose combined probability reaches `q`. For iid
blocks and a fixed `q < 1`, the logarithm of that count divided by the block
length tends to source entropy in nats. At `q = 1`, every supported word must
be recoverable. [One-shot equivalence](LeanInfoTheory/Shannon/SourceCodingCover.lean) · [Iid theorem](LeanInfoTheory/Shannon/IidSourceCodingCover.lean) · [Worked examples](LeanInfoTheory/Examples/SourceCodingCover.lean)

To test whether any finite-channel input law attains capacity, compare each
channel row with the output law induced by that input. The input is optimal
exactly when every row's KL divergence is at most the input's own mutual
information. Each positive-mass input then gives equality. In a channel with
rows sending zero, one, and a fair bit, using only the fair-bit row gives a
uniform output and zero mutual information. The two unused rows detect the
failure of optimality.
[Optimality criterion](LeanInfoTheory/Shannon/ChannelCapacityOptimality.lean) · [Three-row example](LeanInfoTheory/Examples/ChannelCapacityOptimality.lean)

For a finite channel whose rows all have entropy `h`, a single input law
producing uniform output certifies capacity `log |Y| - h` in nats. Every
input law producing uniform output then attains capacity, and these are all
the maximizers. In Shannon’s Figure 12a, both the uniform input and equal
weights on just the first and third inputs attain one bit per use.
[Capacity and optimizer theorems](LeanInfoTheory/Shannon/StandardChannelCapacity.lean) · [Figure 12a example](LeanInfoTheory/Examples/Figure12aCapacity.lean)

For a fair source bit and a binary reconstruction, fixing the mismatch
probability at `d` gives an attained minimum mutual information of
`log 2 - Real.binEntropy d` nats. With an upper bound on mismatch, the
minimum follows the same formula up to one half and is zero thereafter.
At exact mismatch one, the reconstructed bit determines the source by
complementation. A budget of one allows an independent reconstruction.
[Fair-bit fidelity](LeanInfoTheory/Shannon/FairBitFidelity.lean) · [Values in bits](LeanInfoTheory/Examples/FairBitFidelity.lean)

- [Getting started with information theory in Lean](home_page/docs/getting-started.html).
- [Two receivers: a worked v0.4.0 proof of mean distortion](https://serhatemrecoban.github.io/LeanInfoTheory/docs/release-4-examples.html).
- [Six worked examples for v0.3.0](https://serhatemrecoban.github.io/LeanInfoTheory/docs/release-3-examples.html).
- [Entropy, mutual information, and KL divergence](home_page/docs/information-measures.html).
- [Markov chains and data processing](home_page/docs/markov-data-processing.html).
- [Formalizing a research paper](home_page/docs/research-projects.html).
- [LeanInfoTheory and mathlib](home_page/docs/mathlib.html).

Maintained Lean examples include:

- [`LeanInfoTheory.Examples.Units`](LeanInfoTheory/Examples/Units.lean) covers
  arbitrary-base, entropy, MI, CMI, and guarded real-KL conversion.
- [`LeanInfoTheory.Examples.SupportSensitive`](LeanInfoTheory/Examples/SupportSensitive.lean)
  covers support-cardinality bounds, null fibers, functional dependence, and
  recovery.
- [`LeanInfoTheory.Examples.StochasticChannels`](LeanInfoTheory/Examples/StochasticChannels.lean)
  covers stochastic channels, cascade support, KL contraction, and entropy
  growth.
- [`LeanInfoTheory.Examples.SufficientStatistics`](LeanInfoTheory/Examples/SufficientStatistics.lean)
  covers fixed-prior and family sufficiency, recovery, posterior, and KL
  boundaries.
- [`LeanInfoTheory.Examples.Fano`](LeanInfoTheory/Examples/Fano.lean) and
  [`LeanInfoTheory.Examples.FiniteFamily`](LeanInfoTheory/Examples/FiniteFamily.lean)
  provide concrete Fano and dependent-family consumers.

The non-stable [`LeanInfoTheory.Examples`](LeanInfoTheory/Examples.lean)
aggregate builds all maintained examples. The
[foundation conventions](docs/foundation-conventions.md) explain representation
and semantic choices. The source-derived
[declaration index](home_page/docs/api-index.html) remains a lightweight
supplement. The separate [signature-bearing API documentation
gate](docs/api-documentation.md) renders the current supported surface for local
inspection. The [v0.2.0 API](https://serhatemrecoban.github.io/LeanInfoTheory-API/v0.2.0/)
and [v0.1.0 API](https://serhatemrecoban.github.io/LeanInfoTheory/docs/v0.1.0/)
document those published versions. The [v0.3.0 API](https://serhatemrecoban.github.io/LeanInfoTheory/docs/v0.3.0/) and [v0.4.0 API](https://serhatemrecoban.github.io/LeanInfoTheory-API-v0.4.0/v0.4.0/) each have their own versioned host. The [theorem blueprint](https://serhatemrecoban.github.io/LeanInfoTheory/blueprint/) describes v0.3.0. The supporting website is
<https://serhatemrecoban.github.io/LeanInfoTheory/>.

<details>
<summary>Contributor build and release procedures</summary>

## Reproducing maintained builds

The repository validator requires Python 3.11 or newer; ordinary Lake consumers
do not need Python or documentation-build tools at runtime. Obtain the release
snapshot with Git, Elan/Lake, and Python 3.11+ available:

```sh
git clone --branch v0.4.0 https://github.com/serhatemrecoban/LeanInfoTheory.git
cd LeanInfoTheory
lake exe cache get
python scripts/validate_development.py
```

The validator runs the default build and the eight-target warning-as-error
build, compiles every marked README example independently, verifies every
supported direct-import closure, checks the retained API, root exports, `simp`
surface, and approved axiom allowlist, scans for proof placeholders and
implementation shortcuts, checks generated artifacts and the website twice,
and finishes with strict repository hygiene. Run it from a clean checkout: it
rejects staged, unstaged, and unignored untracked files. The repository's LF
checkout policy keeps Lake manifests byte-stable on Windows as well as Unix.
This routine suite deliberately excludes the much heavier signature-bearing
documentation build.

The development validator’s `static` command checks source
and policy, `compatibility` rebuilds the comparisons against v0.1.0,
v0.2.0 and v0.3.0, and `trust` checks imports, reviewed attributes and permitted axioms.

For the v0.2.0 maintenance branch, run `python scripts/validate_published.py` from a clean
clone that includes the v0.2.0 tag. Its `static` command checks the current citation,
website, deployment safeguards and the release inputs. The full command also builds the
current checkout and runs the retained API and trust checks.

Useful focused commands are:

```sh
python scripts/validate_release.py documentation
python scripts/validate_release.py focused LeanInfoTheory.Shannon.FiniteFamily
python scripts/validate_development.py static
python scripts/validate_development.py compatibility
python scripts/validate_development.py trust
```

At release and documentation milestones, run the separate API-documentation
gate explicitly:

```sh
python scripts/validate_release.py api-docs
```

Linux uses a system `cc`. On Windows this command requires the exact reviewed
`zig.exe` from the official Zig 0.16.0 x86_64 archive, supplied through
`LEANINFOTHEORY_ZIG`; the validator checks both its version and SHA-256. This is
a build-only prerequisite, not a LeanInfoTheory dependency. The command defaults
to local `file:` source links, so its raw output is not publishable. Inspect
current development output directly under `docbuild/.lake/build/doc/`.
Its source-content attestation is invalidated by signature, body or docstring
changes even if the current manifest is unchanged. Current output cannot be
staged as `/docs/v0.1.0/`; historical preview/release staging requires the exact
release source, and maintenance combines a separately validated frozen route.
A clean exact-commit release reproduction
instead sets `DOCGEN_SRC=github`. See the
[API-documentation build contract](docs/api-documentation.md) for the exact
compiler hash, source-link rules, output boundary, and measured cost.

Ordinary push and pull-request CI runs only the routine gates. Release
qualification additionally uses manually dispatched, nonpublishing gates for the
signature-bearing API documentation and the complete Pages artifact. The API
documentation job has a 360-minute timeout. Publication remains a distinct,
explicitly authorized operation.

## Controlled release procedure

Publication is deliberately manual. The automatic toolchain-triggered release
workflow has been permanently removed, and ordinary branch pushes cannot
create a tag, GitHub Release, or Pages deployment. The Pages workflow prepares
and validates an artifact on manual dispatch but deploys only when its Boolean
`publish` input is explicitly true.

The release procedure freezes one exact candidate commit, validates it locally,
from a clean checkout, through an external Lake consumer, and through remote
nonpublishing gates, then subjects that same SHA to an independent final review.
GitHub publication, API deployment and main-site deployment each require
explicit authorization. Verify the API site before switching the main site's
stable links, then verify the archive and DOI.

For v0.1.0, I enabled immutable GitHub Releases, created the annotated
`v0.1.0` tag, published the GitHub Release, allowed Zenodo ingestion, and
deployed the prepared site. The release tag and deployed versioned API both
resolve to commit `0bef5ef5124d7c33afc1aaed8d4f34a1c3a5ce8f`.

The approved automatic integration archived the immutable GitHub Release as
[Zenodo record `22229599`](https://zenodo.org/records/22229599).
`CITATION.cff` remains the canonical repository metadata source; no
`.zenodo.json` is used. Zenodo and DataCite record École Polytechnique Fédérale
de Lausanne as the structured `RightsHolder`, while Serhat Emre Coban remains
the sole creator with affiliation `EPFL, Mathematics of Information
Laboratory`. The archived ZIP was verified byte-for-byte against the immutable
tag. The issued DOI and later default-branch citation updates are post-release
state and do not alter the `v0.1.0` snapshot.

The approved tag must not be moved. Any post-release correction belongs in a
documented follow-up release. Tag signing is preferred when an appropriate
maintainer signing identity is available, but it is not a `v0.1.0` blocker.

</details>

## Roadmap

The [public roadmap](home_page/roadmap.html) describes further finite
information theory, downstream research formalizations and documentation.
The v0.3.0 operational capacity and separation results use weak converses.

## Contributors and acknowledgments

I welcome collaborators, whether you work in information theory, Lean, or both.
You don't need a finished proof: a theorem you need, a counterexample that
clarifies an assumption, or a correction to a guide is a useful place to start.
See the [collaboration guide](CONTRIBUTING.md) or
[open an issue](https://github.com/serhatemrecoban/LeanInfoTheory/issues).

1. Thanks to **Emre Telatar** and **Yanina Y. Shkel** for their guidance in information theory.
2. Thanks to **Thomas Bourgeat** and **Viktor Kunčak** for their guidance in formal verification.

[See code contributors on GitHub](https://github.com/serhatemrecoban/LeanInfoTheory/graphs/contributors).

## AI-assisted development

LeanInfoTheory has been developed with extensive assistance from AI coding
agents, primarily OpenAI Codex and ChatGPT. I define the
mathematical scope and conventions, direct the implementation, review the
project architecture and public theorem statements, and validate released
code through Lean's kernel, project builds, continuous integration, and
explicit checks against proof placeholders. AI-generated code is treated as
untrusted until it passes Lean and the project's validation process. The
project does not claim that its Lean proof code was written manually or that
every proof has been manually audited line by line.

Lean's kernel checks that accepted formal declarations follow from their
formal assumptions. Kernel checking does not replace human responsibility for
selecting the intended theorem, stating the right assumptions, fixing semantic
and units conventions, reviewing the architecture, or checking that the formal
statement has the intended mathematical interpretation.

## Authorship, copyright, and license

I developed LeanInfoTheory at EPFL, Mathematics of Information Laboratory.
Copyright ©
2026 École polytechnique fédérale de Lausanne (EPFL), the project rights
holder. The project is licensed under the Apache License, Version 2.0; see
[LICENSE](LICENSE).

## Citation

Serhat Emre Coban (2026). *LeanInfoTheory* (v0.4.0) [Software]. Zenodo. [10.5281/zenodo.24926961](https://doi.org/10.5281/zenodo.24926961).

[BibTeX](https://zenodo.org/records/24926961/export/bibtex) · [Citation metadata](CITATION.cff) · [Archived release](https://zenodo.org/records/24926961).

**Historical v0.3.0 citation:**

Serhat Emre Coban (2026). *LeanInfoTheory* (v0.3.0) [Software]. Zenodo. [10.5281/zenodo.24563089](https://doi.org/10.5281/zenodo.24563089).

[BibTeX](https://zenodo.org/records/24563089/export/bibtex) · [Release and source](https://github.com/serhatemrecoban/LeanInfoTheory/releases/tag/v0.3.0) · [Tagged citation metadata](https://github.com/serhatemrecoban/LeanInfoTheory/blob/v0.3.0/CITATION.cff).

The [v0.2.0 archive](https://doi.org/10.5281/zenodo.23973538) and
[v0.1.0 archive](https://doi.org/10.5281/zenodo.22229599) identify those specific releases.
The [all-versions DOI](https://doi.org/10.5281/zenodo.22229598) identifies LeanInfoTheory across releases.
