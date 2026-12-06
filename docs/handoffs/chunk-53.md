# Chunk 4.2.1 (C53) → Chunk 4.2.2 (C54)

For any finite null law `P`, alternative `Q`, positive word length and fixed rejection cap `0 < α < 1`, the minimum randomized miss probability is attained. Under `P.support ⊆ Q.support`, two strict-tail estimates under the null bound this same optimum from below and above. C54 can apply the bounds directly, even when the test used for the upper bound differs from the optimizer.

C53.06 prepares this branch for cumulative review. The private completion record establishes acceptance. Before C54 starts, the coordinator must record checked integration and passing results for both deferred clean checks below. C54 also requires its own approval. [C53 plan](../plans/post-v0.3-chunk-53.md#c53-06) · [Integration procedure](../parallel-chunks.md#from-reviewed-to-integrated)

## Focused interface

Import `LeanInfoTheory.Probability.IidBinaryTesting`. Its direct imports are `LeanInfoTheory.Probability.Iid` and `LeanInfoTheory.Probability.NeymanPearson`. The full `LeanInfoTheory.Shannon` umbrella re-exports it. The focused dependency closure is probability-only. [Owner and exact Lean signatures](../../LeanInfoTheory/Probability/IidBinaryTesting.lean) · [Neyman–Pearson](../../LeanInfoTheory/Probability/NeymanPearson.lean)

Write `Pₙ = P.iid n`, `Qₙ = Q.iid n`, `R[E] = (R.toOuterMeasure E).toReal` and `w : Fin n → X`. The value `(g w : ℝ)` of a randomized test is its probability of **rejecting P**. Size is the mean of this weight under `Pₙ`. Type-II error is the mean of `1 − g(w)` under `Qₙ`. Unqualified names below belong to `PMF.BinaryTest`. The alphabet has a `Fintype` instance, except that the coordinate sum itself works on any type.

| Name | Statement and assumptions |
| --- | --- |
| `iidMinTypeIIError P Q n α` | Real infimum `βₙ(α)` of the set of `typeIIError g Qₙ` with `size g Pₙ ≤ α`. |
| `isLeast_iidMinTypeIIError` | For `n > 0` and `0 < α < 1`, `.1` supplies an admissible attaining test and `.2` compares the minimum with any feasible error. Applies to arbitrary law pairs. |
| `iidMinTypeIIError_self` | Under the same length and cap hypotheses, the optimum for `P = Q` is `1 − α`. |
| `PMF.iidLogLikelihoodRatio P Q n w` | `Lₙ(w) = ∑ i, Real.log ((P (w i) / Q (w i)).toReal)`, in nats. |
| `PMF.iidLogLikelihoodRatio_eq_log_div_of_mem_support` | If `P.support ⊆ Q.support` and `w ∈ Pₙ.support`, then `Lₙ(w) = Real.log ((Pₙ w / Qₙ w).toReal)`. |
| `exp_neg_mul_le_typeIIError` | Under support inclusion, for any `n, α, t` and any `g` of size at most `α`, `exp(−t) · (1 − α − Pₙ[Lₙ > t]) ≤ typeIIError g Qₙ`. |
| `exp_neg_mul_le_iidMinTypeIIError` | Under support inclusion at positive length and an interior cap, the same lower bound holds for `βₙ(α)`. |
| `iidLogLikelihoodTest P Q n t` | The event test rejecting the complement of `{w ∈ Pₙ.support ∣ t ≤ Lₙ(w)}`. |
| `size_iidLogLikelihoodTest` | For any laws, length and threshold, size is exactly `Pₙ[Lₙ < t]`. |
| `typeIIError_iidLogLikelihoodTest_le_exp_neg` | Under support inclusion, the witness has miss at most `exp(−t)` at every length and threshold. |
| `iidMinTypeIIError_le_exp_neg_of_tail_le` | Under support inclusion at positive length and an interior cap, `Pₙ[Lₙ < t] ≤ α` implies `βₙ(α) ≤ exp(−t)`. |

The released `exists_likelihoodThresholdTest` supplies an exact-size optimizer by comparing power with every feasible test. For the converse, multiply the mass comparison on `Lₙ ≤ t` by the fractional acceptance weight. For the explicit witness, `typeIIError_ofEvent` gives the alternative mass of its supported acceptance set. The size equation characterizes admissibility in both directions.

Changing the real observable on null letters can change its sum on words outside `Pₙ.support`. Use `PMF.toOuterMeasure_apply_inter_support` to restrict either strict tail to that support. Use `PMF.toOuterMeasure_apply_eq_of_inter_support_eq` to equate the null probabilities of events agreeing there. An unsupported word may carry positive alternative mass, so the witness always rejects it, even at a tie of the extended statistic.

Polyanskiy and Wu’s August 2024 draft uses a minimum null acceptance in §14.1. Here that level is `1 − α`. Section 14.2 uses an extended log likelihood. The converse uses §14.3, Theorem 14.10, equation (14.9), with multiplier `exp(t)`. Section 14.4, Theorem 14.11 supplies the randomized optimizer. Corollary 14.12 uses strict acceptance. C53 accepts supported ties because the atomwise inequality `Qₙ(w) ≤ exp(−t) · Pₙ(w)` includes equality. [PW24 source identity](../references.md#pw24-polyanskiy-and-wu-newer-draft)

## Inputs to the fixed-level Stein argument

On the finite-KL branch take `D = (InformationTheory.klDiv P.toMeasure Q.toMeasure).toReal`. The semantic KL module provides `LeanInfoTheory.Shannon.klDiv_pmf_ne_top_iff_support_subset` and `LeanInfoTheory.Shannon.toReal_klDiv_pmf_eq_sum`. With a measurable space and measurable singletons, `(LeanInfoTheory.Shannon.toMeasure_absolutelyContinuous_iff_support_subset P Q).2 hPQ` supplies absolute continuity from support inclusion for the sum formula. Its summand uses exactly the observable in `Lₙ`. [Finite KL statements](../../LeanInfoTheory/Shannon/SemanticBridge/KL.lean)

Fix `0 < α < 1` and `ε > 0`. C54 needs the following estimates for all sufficiently large positive lengths.

| Threshold | Input under Pₙ | Consequence |
| --- | --- | --- |
| `u = (n : ℝ) * (D + ε)` | `Pₙ[Lₙ > u] ≤ (1 − α)/2` | `0 < exp(−u) · ((1 − α)/2) ≤ βₙ(α)` |
| `v = (n : ℝ) * (D − ε)` | `Pₙ[Lₙ < v] ≤ α` | `βₙ(α) ≤ exp(−v)` |

The first estimate justifies taking the real logarithm and bounds the normalized negative log from above. The second bounds it from below. At any fixed positive length under domination, the maximum of `Lₙ` on the finite nonempty null support has strict upper-tail mass zero. The converse there gives a positive lower bound even before concentration applies.

The permanent `SteinCaller` uses arbitrary thresholds and obtains `0 ≤ βₙ(α) ≤ 1` for arbitrary laws. This standalone version uses the thresholds above. [Full caller and examples](../../LeanInfoTheory/Examples/IidBinaryTesting.lean)

```lean
import LeanInfoTheory.Probability.IidBinaryTesting

open PMF.BinaryTest

variable {X : Type*} [Fintype X] (P Q : PMF X) (n : ℕ) (α : ℝ)

example (hn : 0 < n) (ha : 0 < α) (hb : α < 1) (hPQ : P.support ⊆ Q.support)
    (D ε : ℝ) (_hε : 0 < ε)
    (hu : ((P.iid n).toOuterMeasure
      {w | (n : ℝ) * (D + ε) < PMF.iidLogLikelihoodRatio P Q n w}).toReal ≤ (1 - α) / 2)
    (hv : ((P.iid n).toOuterMeasure
      {w | PMF.iidLogLikelihoodRatio P Q n w < (n : ℝ) * (D - ε)}).toReal ≤ α) :
    0 < Real.exp (-((n : ℝ) * (D + ε))) * ((1 - α) / 2) ∧
      Real.exp (-((n : ℝ) * (D + ε))) * ((1 - α) / 2) ≤ iidMinTypeIIError P Q n α ∧
      iidMinTypeIIError P Q n α ≤ Real.exp (-((n : ℝ) * (D - ε))) := by
  have hlow := exp_neg_mul_le_iidMinTypeIIError P Q n α ((n : ℝ) * (D + ε)) hn ha hb hPQ
  have hhigh := iidMinTypeIIError_le_exp_neg_of_tail_le P Q n α ((n : ℝ) * (D - ε))
    hn ha hb hPQ hv
  refine ⟨mul_pos (Real.exp_pos _) (half_pos (sub_pos.mpr hb)), ?_, hhigh⟩
  refine le_trans ?_ hlow
  exact mul_le_mul_of_nonneg_left (by linarith only [hu]) (Real.exp_pos _).le
```

C54 owns the supported mean identity, concentration, and convergence of the exponent to canonical KL in `ENNReal`, assigning infinity at zero miss. Coordinate any shared finite-iid concentration result with C46/C55. For a letter with positive P mass and zero Q mass, accept P when the letter occurs. The miss is zero and the size `(1 − P(a))ⁿ` eventually satisfies the cap. This uses unrestricted attainment. C54 also checks equal laws, sparse finite KL, and the overlapping singular pair with fair P and Q concentrated at zero. In the latter case the target optimum is `max(0, 1 − 2ⁿ · α)`, giving `1/2` at length one and zero at length two for `α = 1/4`. [C41 obligations](chunk-41.md#remaining-obligations-by-owner-and-trigger) · [C54 contract](../plans/post-v0.3-chunk-map.md#c54-finite-alphabet-stein-lemma-including-singular-laws)

## Permanent checks at α = 1/4

| Laws and length | What the examples establish |
| --- | --- |
| Identical point masses, one letter | The randomized optimum and sharp converse are `3/4`. Every feasible deterministic event has miss one. At zero the witness has size zero and miss one. |
| P concentrated on false, Q fair, one letter | At `log 2` the witness has size zero and miss `1/2`. The optimum is at least `3/8`. At zero the Q-only word is rejected. At `log 4` the witness has size one and miss zero, while `exp(−log 4) = 1/4 < β₁(1/4)`. |
| Boolean `P(true) = 3/4`, `Q(true) = 1/4`, two letters | In order `00,01,10,11` the masses in sixteenths are `(1,3,3,9)` and `(9,3,3,1)`. At zero the explicit witness accepts both mixed ties, giving size `1/16` and miss `7/16`. The universal lower bound is `3/16`. Half rejection on each tie gives size and optimal miss `1/4`. |
| Disjoint point masses, one letter | Rejecting true gives size and miss zero. Unrestricted `IsLeast` yields optimum zero. |

## Validation and integration

The isolated `codex/r4-c53` branch starts at `c85a42514dcba4757eb3b45c7fe117a5e13cb6ca`. Plan revision 2 and the two Lean files identify the mathematical source by SHA-256.

| File | SHA-256 |
| --- | --- |
| [Plan](../plans/post-v0.3-chunk-53.md) | `648a6f06cf8720fabe7079ac1117acb70779e77efd66dddd40e3d6f1a16d8036` |
| [Owner](../../LeanInfoTheory/Probability/IidBinaryTesting.lean) | `329badb97bb0e0c35568186a88aa2c58c8925dbc5ca64a87d3f97362f5c26a4f` |
| [Examples](../../LeanInfoTheory/Examples/IidBinaryTesting.lean) | `9319f84a4b2682fa9f02c05920cd157e0f11bdd8aba07826b88948c23285c127` |

The C53-only delta is three definitions and eight theorems. The full umbrella gains one probability module, and the examples aggregate gains one private regression module. The supported inventory grows from 964 declarations in 87 modules to 975 in 88, with 92 lightweight-root exports and 94 reviewed simp declarations. Reconcile both growth records and regenerate the shared inventory and site artifacts on the combined source. [Policy](../compatibility/current-api-policy.json) · [Inventory](../current-public-api.json)

C53.06 built the owner, examples and both aggregates with warnings as errors. A fresh caller compiled through the focused and full imports. The standalone Lean block above also compiled. Development static and compiled compatibility passed, retaining all 601, 811 and 918 declarations in the three release contracts. The trust gate checked all 88 direct supported imports and 5,472 constants in 168 project modules, using only `propext`, `Classical.choice` and `Quot.sound`. Release documentation compiled five README examples and 13 website examples.

Git gives the source and inventory comparison against the exact common base. The earliest local compiled comparison already includes the three C53.01 additions. All 967 signatures from that export are retained, and all 975 signatures and import boundaries match C53.05. Use the C53.06 private records in the implementation checkout for the criterion mapping, command receipts, independent review and final source reference once issued. The development compatibility result for the isolated branch has SHA-256 `77c062fd6d87e578414406c4f87b4a44662be2cbca1adffad617087282d92216`.

**Deferred at pilot closure.** The lead deferred the full development suite (`python -B scripts/validate_development.py`) and the hygiene check (`python -B scripts/validate_release.py hygiene`); neither was counted as a pass in the C53 pilot review. At integration the coordinator runs both on the first authorized clean candidate containing C53, repeats both after any amendment, and records the exact commit and results in the primary coordination register. C54 requires both passes, checked integration, and separate authorization to start.
