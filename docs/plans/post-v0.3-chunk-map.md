# After v0.3.0: lossy coding, statistical testing and side information

**Programme map, revision 3, 4 December 2026.** C41-C70 comprise 30 chunks: the completed common intake, 14 mathematical chunks on Track 1, 13 on Track 2, common mathematical/API qualification, and a final integration chunk owned by Track 1. The package scope and mathematical handoffs below are unchanged except for the separation of C69 and C70 responsibilities. This is a scheduling reference, not implementation or publication authority.

**The historical programme baseline is the [integrated commit 98517f7](https://github.com/serhatemrecoban/LeanInfoTheory/commit/98517f7292e824f89a8ea42f19ba5105c068b9c7)**: [964 supported declarations in 87 modules](https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/docs/current-public-api.json), including the Shannon case-study transfers. The [v0.3.0 tag](https://github.com/serhatemrecoban/LeanInfoTheory/releases/tag/v0.3.0), commit `d12af2d34d49ee493f55c8924cebff815b2953be` (918 in 77), remains the frozen release baseline. The 46 declarations and 10 modules between these points are existing work, not C41-C70 output. Consult the [living summary](../lean-info-theory-living-summary.md) and [C40 handoff](../handoffs/chunk-40.md) for historical context.

As with the [C25-C40 map](release-3-chunk-map.md), each chat owns its exact plan. The bold **Handoff** below is the proposed mathematical contract, not a required declaration name. Keep proof helpers private unless there is a real downstream use. Stop after one requested, approved step and its review; reserve each last step for cumulative validation and an honest handoff. If evidence changes a proof route, record the reason; seek the lead's decision before weakening a theorem, changing its public meaning or dropping an endpoint. Preserve completed IDs if a future chunk splits.

| Chunks | Package | What a downstream user can do at the end |
| --- | --- | --- |
| C41-C49 | Finite memoryless rate-distortion | Compute or bound the operational threshold, choose the distortion criterion and use a biased binary example. |
| C50-C52 | Lossy joint source-channel coding | Characterize achievable asymptotic distortion at one use per letter, including equality, and exhibit an optimal uncoded scheme. |
| C53-C54 | Finite Stein lemma | Obtain the optimum fixed-level testing exponent, including infinite divergence. |
| C55-C59 | Conditional types, binning and Slepian-Wolf | Code correlated sources separately and characterize the entire two-rate region. |
| C60-C62 | Side information at both terminals | Optimize conditional mutual information and turn the answer into actual codes. |
| C63-C68 | Side information only at the decoder | Use the operational Wyner-Ziv theorem and compare all three information patterns. |
| C69 | Mathematical and API qualification | Independently qualify the integrated theorem statements and supported callers for both tracks. |
| C70 | Joint integration and closeout (Track 1) | Account for every reviewed change on one final candidate and hand off to a separate release decision. |

## Schedule and identity

This is the canonical lookup for roadmap 4. Use **Chunk 4.2.5 (C57)** style in chat titles, plans, reviews and handoffs. Only the C-number goes into recorder arguments, step IDs, paths and receipts (e.g. `C57.02`). S denotes shared work, not a third track. The C41 display alias is retrospective only; never rename its plan, change its receipt or reapprove it. Keep existing section anchors for historical references. IDs stay fixed even if the actual start order changes; neither a lower C-number nor an earlier row is approval or a blanket completion dependency.

| Roadmap ID | Recorder ID | Work |
| --- | --- | --- |
| 4.S.1 | C41 | Translate the upstream probability and information interfaces |
| 4.1.1 | C42 | A lossy code and its two observable distortions |
| 4.1.2 | C43 | The information rate-distortion function and feasibility |
| 4.1.3 | C44 | Convexity, continuity and the zero-rate threshold |
| 4.1.4 | C45 | One-shot covering with a deterministic book |
| 4.1.5 | C46 | From one test channel to iid achievability |
| 4.1.6 | C47 | Finite-block converse for an arbitrary compressor |
| 4.1.7 | C48 | The operational rate-distortion theorem and its boundary |
| 4.1.8 | C49 | Exact Bernoulli/Hamming R(D) |
| 4.1.9 | C60 | Conditional information rate-distortion |
| 4.1.10 | C61 | Conditional covering and the direct coding theorem |
| 4.1.11 | C62 | Conditional converse and operational equality |
| 4.1.12 | C50 | Arbitrary joint codes and the finite-block separation converse |
| 4.1.13 | C51 | A separated construction for one channel use per source letter |
| 4.1.14 | C52 | One-use separation at equality and the matched binary example |
| 4.2.1 | C53 | Optimal type-II error and finite-sample threshold bounds |
| 4.2.2 | C54 | Finite-alphabet Stein lemma, including singular laws |
| 4.2.3 | C55 | Joint empirical laws and conditional typical sets |
| 4.2.4 | C56 | Random bins and finite collision bounds |
| 4.2.5 | C57 | Slepian-Wolf with decoder-only side information |
| 4.2.6 | C58 | The two-encoder Slepian-Wolf direct theorem |
| 4.2.7 | C59 | Full closed Slepian-Wolf region |
| 4.2.8 | C63 | The Wyner-Ziv variational problem |
| 4.2.9 | C64 | Bound the auxiliary alphabet and justify taking limits |
| 4.2.10 | C65 | A triple-typicality lemma for the selected reconstruction index |
| 4.2.11 | C66 | Cover, bin and decode: Wyner-Ziv achievability |
| 4.2.12 | C67 | Converse for arbitrary decoder-side-information codes |
| 4.2.13 | C68 | Compare the three models and recover known theorems |
| 4.S.2 | C69 | Independent mathematical and supported-API qualification |
| 4.1.15 | C70 | Joint integration and programme closeout |

**Pilot:** 4.1.1 (C42) and 4.2.1 (C53), from the same qualified post-C41 integration tip. Do not start the next pair automatically. After both are integrated, compare waiting time, review/merge rework and the lead's coordination burden before continuing or reverting to serial execution. The sections below remain in historical C-number order for lookup.

**Dependencies, not lockstep.** C41 handed off the reconstruction law to C42 and identified the finite-iid observable concentration gap. Whichever of C46/C54/C55 first needs a bridge owns it in the probability layer; the other track consumes its integrated interface. C60-C62 need ordinary rate-distortion and conditional laws (and C55 only if the chosen proof uses its estimates). Deliver C62 before C68 rather than waiting for C50-C52. For C65-C66 check the integrated C45-C46 covering and C55-C56 typicality/binning handoffs; C68 compares against C57 and C62. C50-C52 need ordinary lossy coding and channel coding, not completion of Track 2. Individual plans must check their exact imports and prerequisites. At an authorized early stopping point qualify only the finished packages; label others deferred, not passed. Early review is not full C69 or C70 closure.

<a id="before-supervised-c41"></a>

## Historical intake and parallel entry

C41.05 closed with receipt `99abfbb514317e82320446ba5b0a7911d67401d6fb708390bb04415ce622eeaa`; its final full-development and hygiene checks passed on clean local commit `041b16e68136d12575f9bbd06a831fe3d5f315a7`. No supported declaration was added. C41's historical plan, revision-2 roadmap bytes and source-bound evidence remain authoritative for that execution. Use the C41 handoff and ledger from this qualified source, not an older Desktop checkout merely because it has a copy of this map.

Use the [parallel chunk procedure](../parallel-chunks.md) and the existing [review operations](../review-operations.md). The coordinator must identify an integration tip descending from the clean C41 checkpoint which contains this revision, the C70-capable adapter and its passing fixture tests. Before review in either pilot checkout, verify that tip, working tree, dependency pins and local recorder installation. Register checkout, parent chat, reviewer and chunk ownership independently. C41's C41-C69 qualification and old install receipts do not attest to the new adapter or to a second checkout. Do not overwrite or transfer historical bindings.

## Sources and conventions

- **External formalization.** Fubin Yan, Ruxuan Dong, Ruoxuan Shi, Duolei Wang and Kenneth W. Shum, [paper](https://arxiv.org/abs/2610.22404) and [pinned source](https://github.com/fubinyan/rate_distortion_lean4/tree/6ebee5bca945015ec2964ea94148e6de3857959d). The lead reports author permission to use the work with citation. Record the source revision, theorem, attribution and whether each result is adapted, bridged or proved independently; retain applicable notices. Work against this library's APIs. No blanket dependency, new probability stack or toolchain upgrade. The external checkout uses Lean 4.28.0; this checkout pins 4.33.1. A theorem name in a README is not evidence that its current statement or proof builds here.
- **Textbook checkpoints.** Polyanskiy and Wu's [MIT notes](https://ocw.mit.edu/courses/6-441-information-theory-spring-2016/pages/lecture-notes/): Ch. 7 (Slepian-Wolf), 11 (asymptotic testing), 23-25 (lossy coding, covering, separation). Use [Wyner and Ziv's original paper](https://www.mit.edu/~6.454/www_fall_2001/kusuma/wynerziv.pdf) for the decoder-only information pattern. Each chunk should identify the exact statement/section and convention it relies on.
- **Shared mathematics.** Finite alphabets; a supplied PMF for the source, nonempty reconstruction alphabet, finite nonnegative letter distortion, additive average on positive-length words, positive integer message budgets. Distinct source and reconstruction alphabets by default. Use nats internally, bits only through explicit conversion. Real entropy/MI and extended-nonnegative rate infima fit together via proved conversions, never by applying `.toReal` to infinity. Null fibers have no probabilistic significance. Finite nonnegative distortion budgets suffice for the applications; preserve or explicitly bridge the upstream infinite-budget convention (trivially zero rate).
- **What counts as operational.** One deterministic code per length in one family, not a new family silently selected after seeing the source word or tolerance. For lossy codes distinguish the mean of the average distortion from the probability that the average exceeds a threshold. For lossless distributed codes use probability of a whole-word decoding error. Rates are log **budget** per source symbol for compression, and per channel use for channel capacity. The region closure is not a guarantee of exact finite-block performance.

## Ordinary lossy source coding

### C41. Translate the upstream probability and information interfaces

Compare the pinned upstream declarations (including the boundary update) with the local [semantic bridge](../../LeanInfoTheory/Shannon/SemanticBridge.lean), word PMFs, channels and units. **Handoff:** a checked example or small translation lemma showing that the induced joint law has the prescribed first marginal, output law and MI in the correct units; a theorem-by-theorem reuse ledger for C42-C48. Check a nonuniform binary source and a channel row on a zero-mass input. Don't ship a duplicate entropy just to make the port compile. For C46 (distortion), C54 (log likelihood) and C55 (symbol counts), identify a finite-iid sample-average concentration result for a real observable. Prefer direct use of pinned mathlib; the first chunk that needs a missing bridge owns it. A coding-specific information-density theorem is not a generic LLN, and Stein must not depend on lossy coding.

### C42. A lossy code and its two observable distortions

Define or generalize a deterministic encoder from source words to M messages and decoder to reconstruction words; specialize back to existing block coding where appropriate. **Handoff:** block-average loss, its expectation and its strict excess event evaluated on the *same* reconstructed word. Expose the bound from an excess probability to mean loss for bounded distortion. Test unequal alphabets, a constant decoder, and a word with exactly one Hamming mismatch: symbol distortion is 1/n, while block error is one. A code with mean D need not have small excess probability above D. At positive length, relate expected Hamming distortion on the actual source-channel law to the integrated [expected mismatch fraction](https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Shannon/SourceChannelSymbolError.lean); don't define another symbol-error metric.

### C43. The information rate-distortion function and feasibility

Optimize I(X;Z) over test channels with fixed source P and expected distortion at most D. **Handoff:** extended-valued R(D), infinity below Dmin = sum_x P(x) min_z d(x,z), and an attained finite minimum for each feasible D, including Dmin. Prefer optimizing on joint PMFs with fixed first marginal and bounded distortion: this is a compact set and [mutual information is continuous on joint laws](https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Shannon/Topology.lean). Recover a test channel with arbitrary fallback on null input rows; changing one such row must change neither distortion nor MI. Alternatively bridge the upstream attainment proof. Continuity in the input law with the channel fixed is not the continuity in the channel that a row-space proof needs. A constant positive distortion is a useful test: zero budget is infeasible even when the source is deterministic.

### C44. Convexity, continuity and the zero-rate threshold

**Handoff:** R is nonincreasing and convex on its feasible range, right-continuous at feasible thresholds (in particular Dmin), and R(D)=0 exactly when D is at least Dzero = min_z sum_x P(x)d(x,z). Use convexity of MI at fixed input and compactness at the left endpoint; do not infer endpoint continuity just from interior convexity. Check a biased bit and a singleton reconstruction alphabet where Dmin=Dzero. C47-C48 need limits without an extra continuity assumption on the caller.

### C45. One-shot covering with a deterministic book

For an arbitrary source-word law, reconstruction law Q, relation B(x) and M independent draws, prove the conditional miss probability (1-Q(B(x)))^M for fixed x. **Handoff:** average under the actual source law, select **one** supported deterministic book, and return an encoder choosing a successful index when there is one, with total fallback. Reuse the finite-product infrastructure behind [random codebooks](../../LeanInfoTheory/Shannon/RandomCodebook.lean). With two uniform binary draws and equality as the relation, miss is 1/4; also check mass zero/one and repeated words. Keep the pre-selection expectation available as well as the deterministic corollary: C66 must add decoding error for the same random book *before* selecting one. Never choose a different book for each x.

### C46. From one test channel to iid achievability

Use C45 at blocklength n with an iid reproduction book drawn from the **output marginal**, not the true conditional reproduction law. Transfer a good joint-pair event to a lower bound on independent-book hit mass for most source words, controlling both distortion and the information-density threshold. **Handoff:** for a fixed test channel and rate strictly above its MI, actual codes with vanishing probability of exceeding its mean distortion plus any positive slack. Use the [iid information density](../../LeanInfoTheory/Shannon/IidInformationDensity.lean) and a distortion LLN, or upstream's good-block-pair argument. Track all budgets and strict slack; zero-probability pairs must not manufacture hits.

### C47. Finite-block converse for an arbitrary compressor

For an iid source and any code of length n and budget M, with realized expected per-symbol distortion Dn, prove n R(Dn) <= I(X^n;Z^n) <= log M. **Handoff:** a source/reconstruction-law lower bound reusable even without a digital bottleneck, and its compressor corollary. Use chain rules with iid source coordinates, or time-sharing plus C44; do not assume a product reproduction law. A singleton budget must force zero information, not zero distortion.

### C48. The operational rate-distortion theorem and its boundary

**Handoff:** the achievable expected-distortion region is R >= R(D) at finite nonnegative rates; identify the same region under vanishing excess above D+epsilon for **every** epsilon>0. For the latter, use C46 and one diagonal family, and boundedness for the converse; equality of regions is not equivalence of the two tests on an arbitrary code sequence. State both the limsup-rate formulation and the every-length rate cap for the expected-distortion theorem. At positive boundary rate the [upstream refinement](https://github.com/fubinyan/rate_distortion_lean4/commit/6ebee5bca945015ec2964ea94148e6de3857959d) moves rate slack into vanishing distortion slack by mixing channels; at zero rate use C44's constant reconstruction. Check finite equality, infeasibility and short-length fallback. None of this promises distortion <= D at every n. Boundary regression (complete the concrete application in C49): for Bernoulli(1/4), Hamming D=0, the boundary rate is h2(1/4)<1 bit/symbol. At n=1 its every-length cap permits only M=1 and minimum mean distortion is 1/4, even though the family's asymptotic distortion can be zero.

### C49. Exact Bernoulli/Hamming R(D)

**Handoff:** for Bernoulli(q), in bits R(D)=h2(q)-h2(D) for 0 <= D <= min(q,1-q), and zero beyond. Give the biased case, not just the uniform corollary. A backward binary noise channel provides a witness; a *forward* symmetric crossover generally has the wrong MI for a biased source. At q=1/4, D=1/8 the backward construction has reproduction bias 1/6. Test D=0, saturation, q=0 or 1, and the removable singularity at q=D=1/2. Record exactly why the zero-distortion information threshold H(X) does not identify symbol error with word error. Compare the q=1/2 specialization to the integrated [fair-bit minimum under a distortion budget](https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Shannon/FairBitFidelity.lean), with units converted explicitly; discharge the C48 one-letter regression without making C48 depend on C49.

## Lossy source-channel separation

### C50. Arbitrary joint codes and the finite-block separation converse

Allow n source letters, m uses of a finite memoryless channel W, and an end-to-end reconstruction, without assuming that the encoder first compresses to a message set. **Handoff:** on its actual law, n R(Dn) <= I(X^n;Z^n) <= m C(W). Combine the reusable part of C47 with data processing and the existing arbitrary-input product capacity bound; do not count the source alphabet as the channel input alphabet. Contrast an uncoded identity scheme with a separated digital scheme. Deterministic encoders/decoders suffice for the headline; the information inequality extends to stochastic Markov chains if useful without a new code API.

### C51. A separated construction for one channel use per source letter

Choose intermediate rates strictly between R(D) and C(W). Fit the source budget inside the channel message alphabet including rounding and any subcode loss. Control transmission error under the **source-induced** index law using [expurgation](../../LeanInfoTheory/Shannon/OperationalExpurgation.lean); do not silently use the uniform channel error. **Handoff:** a single end-to-end code family with the required distortion; C50 rules out every joint family if R(D)>C(W). Prove the finite composition estimate first: excess <= source excess + channel index error; mean <= source mean + maximum letter loss times that error. Test a skewed prior concentrated on a bad message. Deliver the strict theorem here; C52 uses it to take the boundary limit.

### C52. One-use separation at equality and the matched binary example

**Handoff:** for one memoryless channel use per iid source letter and bounded finite letter distortion, achievable asymptotic distortion D is characterized by R(D) <= C(W). The direct construction should deliver one family with vanishing excess above D+epsilon for every epsilon>0 (hence limsup mean <= D); the converse covers all joint codes. At equality C>0, mix an attaining test channel with a constant-reproduction channel with weight t>0. Fixed-input convexity gives MI <= (1-t)C < C, with mean distortion <= D+t*dmax. Apply C51 at these relaxed thresholds and diagonalize over t, distortion slack and error tolerance to obtain **one** family at D. At C=0 use C44's constant reproduction and iid concentration. Do not infer finite-length distortion <= D, a vanishing tail above D itself, or vanishing block error at equality.

Use the integrated [Hamming equality theorem](https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Shannon/SourceChannelSymbolError.lean) as the D=0 comparison, not as proof for arbitrary loss. For a fair bit sent uncoded over BSC(p), 0 <= p <= 1/2, use the [one-letter BSC mismatch theorem](https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Shannon/FairBitFidelity.lean) and C49 to show p is optimal. At p=1/2 every odd n has probability 1/2 of exceeding exactly 1/2 distortion, although the tail above 1/2+epsilon vanishes. Also test p=0.

**Optional after the one-use theorem:** for m(n)/n -> k with 0<k<infinity, target the strict direct below k*C and converse above using C50's two-length law. If rounding or reindexing needs separate work, hand that off rather than holding the equality theorem or binary example open. No general bandwidth-boundary theorem is required.

## Fixed-level hypothesis testing

### C53. Optimal type-II error and finite-sample threshold bounds

Use the released [binary test](../../LeanInfoTheory/Probability/BinaryTesting.lean) and [Neyman-Pearson](../../LeanInfoTheory/Probability/NeymanPearson.lean) contracts: P is the null, and the test value is the probability of **rejecting** P. **Handoff:** for each positive n and fixed 0<alpha<1, define the attained minimum beta_n(alpha) under size <= alpha. Use the released optimal randomized test for attainment. In the finite-KL branch write L_n=log(P^n/Q^n) on P^n-support. For every real t and **every** randomized test of size <= alpha, require beta >= exp(-t)*(1-alpha-P^n[L_n>t]). The test accepting P on its support where L_n>=t has beta <= exp(-t) and size P^n[L_n<t]. The first bound is a converse, the second an explicit witness; keep the strict/non-strict tails straight. If P=Q, the randomized optimum is exactly 1-alpha, not necessarily the deterministic optimum.

### C54. Finite-alphabet Stein lemma, including singular laws

**Handoff:** the optimum exponent (-log beta_n(alpha))/n tends to KL(P||Q) in the extended nonnegative sense, with -log 0 = infinity. Fixed alpha is arbitrary in (0,1), not just tending to zero. An iid likelihood-ratio LLN gives both bounds via C53; [type probabilities](../../LeanInfoTheory/Shannon/TypeClassProbability.lean) are an alternative if the converse retains the fixed-level quantifier. When P assigns positive mass to a Q-null letter, accept P if that letter appears: size tends to zero and type-II error is exactly zero eventually. Check P=Q, sparse finite KL, and singular *overlapping* support. No coding imports should be needed for the public statement. Exact regression: P is fair, Q always outputs zero. Only the all-zero word contributes under Q, and it has P^n-mass 2^(-n); randomizing there gives beta_n(alpha)=max(0,1-2^n*alpha). At alpha=1/4 the optima at n=1 and n=2 are 1/2 and 0. A zero type-II error without the required size is not an admissible witness.

## Correlated lossless sources

### C55. Joint empirical laws and conditional typical sets

Use aligned coordinate pairs, the released [word type](../../LeanInfoTheory/Shannon/WordType.lean) and empirical PMF. **Handoff:** joint-type marginals match the individual empirical laws; typical iid pairs have probability tending to one; typical partner lists for a fixed word have size at most exp(n(H(X|Y)+slack)), and the swapped/joint estimates needed by C58. Conditional-type counting or strong joint typicality plus type-class bounds are alternatives. Never normalize an unobserved conditioning letter without a guard. A perfectly correlated fair pair should have essentially one compatible typical partner when empirical support forbids off-diagonal pairs. Preserve support conventions for C65. For C65-C66 retain a *product-PMF mass* estimate, not only list cardinalities: under independent iid U and Y, joint typicality has probability at most exp(-n*(I(Y;U)-delta)) for suitable tolerances and sufficiently large n. Derive it from the counts **and** atom masses, or from change of measure. Include a nonuniform U.

### C56. Random bins and finite collision bounds

Sample a bin map independently of the source, with distinct labels assigned independent uniform bins (a pairwise-independent family suffices for the basic bound). **Handoff:** for a candidate list and an actual label, every *other* label collides with probability 1/M; union-bound over competitors, then select a fixed map after averaging the actual error. For two encoders use independent bin maps so a competitor differing in both coordinates costs 1/(Mx My). Accept M=1 and singleton lists. Keep the generic collision lemma about labels, not a decoder specialized to one source model.

### C57. Slepian-Wolf with decoder-only side information

Encoder sees X^n alone; decoder receives its bin and Y^n. **Handoff:** lossless reconstruction of X^n with vanishing **word** error above H(X|Y), and no such family below it. Combine C55-C56 with conditional Fano for the converse, not a code whose encoder has seen Y^n. With Y=X, one message suffices; with independent Y the threshold is H(X). This separately callable result is also a check on C68.

### C58. The two-encoder Slepian-Wolf direct theorem

Independent encoders see X^n and Y^n respectively; one joint decoder must recover the pair. **Handoff:** deterministic code families at rate pairs strictly satisfying Rx>H(X|Y), Ry>H(Y|X) and Rx+Ry>H(X,Y). Count three disjoint competitor patterns: only X differs, only Y differs, both differ. Select a single pair of bin maps good for the joint source rather than picking two marginal guarantees. For identical fair bits the individual bounds alone admit (0,0); the sum bound correctly excludes it.

### C59. Full closed Slepian-Wolf region

**Handoff:** for the same code model and joint error, characterize the closed asymptotic region by the three **nonstrict** inequalities. Conditional Fano with side information gives each coordinate converse; joint Fano gives the sum converse. Take closure or diagonalize on a single family with limsup rate budgets; no exact finite-block corner assertion. Give callers at both chain-rule corners and at a noncorner on the dominant face. Test independent bits, identical bits and a constant source. A corner with the other source sent at H(Y) recovers the decoder-side threshold at the rate level, not by granting a free observation to an operational two-encoder decoder.

## Side information at both terminals

### C60. Conditional information rate-distortion

Fix a joint source (X,Y); the test channel may depend on both x and y. Optimize I(X;Z|Y) under the **one globally averaged** distortion constraint. **Handoff:** an attained finite value on the feasible set, extended value on an empty set, convexity, right continuity where needed, and a zero-rate decoder allowed to choose z(y). One characterization allocates different distortion budgets to Y-fibers; do not average the unconditional functions evaluated at an identical D on every fiber. For Y=X under Hamming loss, distortion zero costs zero rate. A null Y-row must not affect the value.

### C61. Conditional covering and the direct coding theorem

Both terminals see the *same* Y^n. Build books indexed by that side word, with candidate reconstructions drawn from the conditional output law; the message budget is common, and only the message is charged. **Handoff:** actual conditional codes above the C60 threshold, with vanishing excess above D+epsilon. Derandomize over the joint source experiment; do not let the decoder use the unobserved X^n. Conditional information density plus C45 or conditional types are legitimate routes. Check unequal alphabets and constant Y as ordinary coding.

### C62. Conditional converse and operational equality

**Handoff:** any such code satisfies n R_both(Dn) <= I(X^n;Z^n|Y^n) <= log M; combine with C61 to identify the closed operational region for mean and excess-with-slack criteria. Prove the iid conditional single-letter reduction without assuming independent reconstructed letters. Check a correlated pair where a one-message decoder can depend on Y and beat every constant reconstruction. Reuse C48's diagonal argument only after verifying rates and the common side word.

## Side information only at the decoder

### C63. The Wyner-Ziv variational problem

The encoder sees X alone, Y is observed only by the decoder. A finite auxiliary law has the factorization P(x,y)K(u|x) and a deterministic reproduction g(u,y). **Handoff:** the distortion-constrained infimum of I(X;U|Y) and its equivalent I(X;U)-I(Y;U) expression under this Markov condition. Use an explicit finite representation or a mathematically justified reduction in C64 rather than an unbounded Lean universe of auxiliary types. Check that U=X is allowed and U=Y is not freely available to the encoder. A decoder may use Y even when U is constant.

### C64. Bound the auxiliary alphabet and justify taking limits

**Handoff:** reduce every finite feasible auxiliary to a fixed finite alphabet, so attainment, time-sharing/convexity and right continuity on the feasible domain are usable by the converse. An economical option in Lean is the alphabet of **decoder strategies**: map u to the whole function y -> g(u,y). Distortion is unchanged, the Markov condition is preserved and conditional data processing cannot increase rate. Conversely evaluate a strategy at y. This gives the explicit, possibly loose bound |Z|^|Y| without needing a sharp support lemma; identify strategies only as *decoder actions*, not as transmitter observations of Y. A support-lemma proof and a sharper bound are alternatives, not prerequisites. Check that merging two identical strategy rows cannot worsen the objective.

### C65. A triple-typicality lemma for the selected reconstruction index

Under U-X-Y, a covering encoder chooses an index using X^n and a public book, **not Y^n**. **Handoff:** for an actual successful selected (x^n,u^n), bound the probability that the full triple with Y^n is bad, including the resulting bounded-letter distortion. One route conditions on x^n and the independent book: the side letters follow their memoryless conditional law, so a support-sensitive conditional concentration estimate applies uniformly to good pairs. A conditional-type proof is also possible. Do not claim that the selected u^n is still an unconditioned iid draw. Use a nontrivially correlated triple and a forbidden symbol pair; an independent triple alone cannot detect the error. At intake, check the complementary covering estimate with C45/C55: for sufficiently typical x^n a fresh entry drawn from P_U^n hits its jointly typical set with probability at least exp(-n*(I(X;U)+delta)) for large n. State nested typicality tolerances (including support restrictions) before selecting an index. If a needed estimate is missing, assign it here before C66 rather than assuming it from a typical-list count.

### C66. Cover, bin and decode: Wyner-Ziv achievability

Build a book with internal log-size per letter above I(X;U); transmit only the bin of the selected index. The decoder uses its bin and Y^n to recover a suitable index and reconstruct via g. **Handoff:** one fixed book, one fixed binning and one actual decoder with external rate above I(X;U)-I(Y;U) and vanishing excess above D+epsilon. Account separately for no cover, failed triple typicality, and a competing index in the bin. With L entries, the expected **whole** side-typical list is at most L*exp(-n*(I(Y;U)-delta)) before conditioning on selection. Choose the covering index without using bin labels. Conditional on the source, book and selected index, each other listed index collides with probability 1/B for B bins. Add this bound to the covering miss and the C65 triple failure in the **same ensemble**, then select one book/bin pair of small total error. Separate existence proofs for a covering book and a decodable book do not suffice. Check duplicate codewords, small integer budgets and an uninformative side word. Split covering and packing into separate chunks if no reviewed finite interface connects them.

### C67. Converse for arbitrary decoder-side-information codes

For a message J=f(X^n) and decoder output from (J,Y^n), use U_i=(J,Y without coordinate i), with an independent time-sharing coordinate as needed. **Handoff:** prove the Markov condition from the iid model, recover the same actual reproduction as a function of (U_i,Y_i), and bound n R_WZ(Dn) by log M. C64 reduces the potentially huge auxiliary; C66 and a limit argument give the closed operational theorem for expected and excess-with-slack distortion. No averaging over a fictitious uniform J. A converse proved only for C66's constructed bin codes is insufficient.

### C68. Compare the three models and recover known theorems

**Handoff:** on the same source and letter loss, prove R_both(D) <= R_WZ(D) <= R(D). Give callable reductions: constant Y recovers ordinary R(D); at D=0 under Hamming loss with reconstruction alphabet X, R_WZ(0)=H(X|Y); and Y=X permits zero-rate perfect reconstruction. For the zero-distortion case require reconstruction almost surely on support, not on every null pair. Cross-check C57: the **threshold** agrees with Slepian-Wolf, but a family with vanishing average Hamming loss need not itself have vanishing block error. A worked example of *strict* rate loss is valuable only if independently verified; these equalities and the sandwich do not depend on it. Cross-check C62 without reproving its coding theorem: give the Wyner-Ziv encoder the augmented source (X,Y), keep side information Y at the decoder, and set d'((x,y),z)=d(x,z). Both coding experiments are then the same. On the variational side use U=Z in one direction and conditional data processing through g(U,Y) in the other. This is a test with informative side information, not just a constant-Y reduction.

Positive-distortion caller: X is fair; independently erase the side bit with probability 1/2 (otherwise Y=X). Let U flip X with independent probability 1/4. Reproduce Y when revealed and U when erased: mean Hamming distortion is 1/8 and I(X;U|Y)=(1-h2(1/4))/2 bits. Invoke the direct theorem at a rate strictly above this value. This is an achievable upper bound, not a claim that the chosen auxiliary is optimal.

## Mathematical qualification and integration

### C69. Cross-package callers, source attribution and independent qualification

**Handoff:** for shared Chunk 4.S.2 (C69), independently qualify the theorem/API matrix on one combined clean candidate after both mathematical tracks are integrated. Each row links the statement, source and attribution, important nonclaim, supported imports and external-style compiling caller. Rerun the accumulated callers together in a fresh external package: biased Hamming and its one-letter cap, general separation equality versus the matched BSC, finite and singular Stein, a noncorner Slepian-Wolf pair, conditional coding and the Wyner-Ziv reductions and erasure caller.

Compare growth with 964 declarations/87 modules at the integrated pin, not the 918/77 tag. Check the three frozen release contracts, import/attribute boundaries, API growth approvals, trust, clean builds and generated docs. Record the tested commit, coverage, validation results and limits for C70. C69 qualifies the mathematical/API content; it does not close the integration register or publish.

### C70. Joint integration and programme closeout

**Handoff:** Chunk 4.1.15 (C70) is the **last chunk of Track 1**, with programme-wide responsibility. Do not begin it until all 14 prior Track 1 chunks, all 13 Track 2 chunks and shared C69 are complete and integrated; include the C41 base in the reconciliation. Compare every reviewed final source and integration decision with one exact clean candidate. Resolve any missing changes, conflicting shared documents or stale evidence. A semantic resolution goes back to the owning reviewer and lead as appropriate before acceptance. Bind fresh affected checks and the final clean combined development/compatibility, trust, consumer, docs and hygiene results to the candidate; credit C69 evidence only when demonstrably applicable. Record branch/commit/tree, attribution, remaining limitations, doc size and historic URL checks, and metadata-sensitive reruns for a separate release chat. No release tag, push, DOI, deployment or publication. Do not hold all feature merges until C70.

## Decisions to revisit with evidence

| When | Question to settle | Why it matters |
| --- | --- | --- |
| Before pilot reviews | Do C42 and C53 have the same qualified base, distinct worktrees/actors and verified actual plan routing? | Neither a C41 receipt nor a probe in the other checkout initializes this session. |
| After C43 and C46 | Is translating a particular upstream lemma shorter and clearer than reusing our local theorem directly? Does the selected-code statement feed C48? | Prevent two information APIs, lost upstream credit or a proof about the ensemble only. |
| After C49 | Does the strict direct, finite converse, closed-rate expected theorem and excess-slack theorem each have its own caller? | A rate boundary and a distortion boundary are different promises. |
| Once separation and Stein have both closed, in either order | Do the equality theorem and fixed-level exponent have independent callers? Is the optional bandwidth extension completed or explicitly deferred? | Gives a combined publication decision point without making Stein wait for coding. |
| After C59 | Are the two encoders actually local? Which count-to-mass estimates and selected-triple concentration remain for C65? | Slepian-Wolf partner counts alone do not qualify Wyner-Ziv covering or packing. |
| After C64 | Does the finite strategy reduction compile with the existing conditional DPI, or should this chunk prove the needed specialization? | Resolve the converse's compactness step before committing to a proof route for C67. |
| Before C69 | Are both tracks' mathematical packages integrated and their exact consumer rows available? | Qualify the combined mathematical/API candidate. |
| Before C70 | Does the single register show both tracks' mathematical work and C69 integrated on identified sources? | Track 1 owns the last chunk; its exit concerns the entire programme. |

Out of this map: continuous or Gaussian sources, error exponents beyond Stein, second-order coding rates, multiterminal lossy regions beyond Wyner-Ziv, executable optimizer implementations, and a guaranteed release date. They are not prerequisites for any endpoint above.
