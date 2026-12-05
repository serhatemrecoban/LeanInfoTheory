/-
Copyright © 2026 ECOLE POLYTECHNIQUE FEDERALE DE LAUSANNE (EPFL),
Switzerland, Mathematics of Information Laboratory (MIL).
All rights reserved.

Licensed under the Apache License, Version 2.0.
See the LICENSE file for details.

Author: Serhat Emre Coban
-/

import LeanInfoTheory.Probability.FiniteChannel

/-!
# Lossy block source codes

A deterministic block code encodes a source word and decodes its message to a word
over a possibly different alphabet. The joint law pairs each source word with
its own reconstruction. The source may have any law on words of the given length.
The mean and strict excess take the same pair law and the same source-first
loss. For words, pass the average letter loss to both.

The code type and reconstruction adapt `RateDistortionCode` and `codeReproduction`
of Fubin Yan, Ruxuan Dong, Ruoxuan Shi, Duolei Wang and Kenneth W. Shum. Their
`codeJointPMF` uses an iid source. Here the source-word law is an argument.
See [RateDistortion.lean at the comparison revision](https://github.com/fubinyan/rate_distortion_lean4/blob/6ebee5bca945015ec2964ea94148e6de3857959d/RateDistortion.lean).
-/

namespace LeanInfoTheory.Shannon

noncomputable section

universe u v w

/-- A total encoder from source words to `M` messages and a total decoder to
reconstruction words of the same length. Equal alphabets give the existing
`BlockSourceCode` by definitional equality. -/
abbrev LossyBlockSourceCode (X : Type u) (Z : Type v) (n M : ℕ) :=
  ((Fin n → X) → Fin M) × (Fin M → Fin n → Z)

namespace LossyBlockSourceCode

variable {X : Type u} {Z : Type v} {n M : ℕ}

/-- The message selected for a source word. -/
abbrev encoder (c : LossyBlockSourceCode X Z n M) : (Fin n → X) → Fin M := c.1

/-- The reconstruction word assigned to a message. -/
abbrev decoder (c : LossyBlockSourceCode X Z n M) : Fin M → Fin n → Z := c.2

/-- Encode a source word and decode the resulting message. -/
def reconstruct (c : LossyBlockSourceCode X Z n M) (s : Fin n → X) : Fin n → Z :=
  c.decoder (c.encoder s)

/-- The joint law of the source word drawn from `S` and its reconstruction. -/
def reconstructionJoint (c : LossyBlockSourceCode X Z n M) (S : PMF (Fin n → X)) :
    PMF ((Fin n → X) × (Fin n → Z)) :=
  PMF.channelJoint S (PMF.deterministicChannel c.reconstruct)

end LossyBlockSourceCode

open scoped BigOperators NNReal

variable {X : Type u} {Z : Type v}

/-- Mean letter loss of a realized pair of words. The empty-word average is zero.
This is the finite-loss version of Yan et al.'s `blockDistortion`. -/
def blockDistortion {n : ℕ} (d : X → Z → ℝ≥0) (s : Fin n → X) (z : Fin n → Z) : ℝ≥0 :=
  (∑ i, d (s i) (z i)) / n

/-- Expected source-first loss under the supplied joint law.
For an iid source and deterministic reconstruction this specializes to the
finite-loss form of Yan et al.'s `expectedDistortion`. -/
def meanDistortion [Fintype X] [Fintype Z] (H : PMF (X × Z)) (c : X → Z → ℝ≥0) : ℝ :=
  ∑ u, (H u).toReal * (c u.1 u.2 : ℝ)

/-- Probability that the loss on the sampled pair strictly exceeds a real threshold. -/
def excessDistortionProbability (H : PMF (X × Z)) (c : X → Z → ℝ≥0) (t : ℝ) : ℝ :=
  (H.toOuterMeasure {u | t < (c u.1 u.2 : ℝ)}).toReal

/-- Compute mean distortion on a pushforward by summing over the original samples. -/
theorem meanDistortion_map {Ω : Type w} [Fintype Ω] [Fintype X] [Fintype Z]
    (q : PMF Ω) (f : Ω → X × Z) (c : X → Z → ℝ≥0) :
    meanDistortion (q.map f) c = ∑ ω, (q ω).toReal * (c (f ω).1 (f ω).2 : ℝ) := by
  classical
  simp only [meanDistortion, PMF.map, PMF.bind_toReal_apply, Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro ω _
  simp [PMF.pure_apply, apply_ite, ite_mul]

/-- A bound on every realized letter loss also bounds their average, at every length.
This adapts Yan et al.'s `blockDistortion_le_bound` to a bound along the given words. -/
theorem blockDistortion_le {n : ℕ} (d : X → Z → ℝ≥0) (s : Fin n → X) (z : Fin n → Z)
    {B : ℝ≥0} (h : ∀ i, d (s i) (z i) ≤ B) : blockDistortion d s z ≤ B := by
  apply div_le_of_le_mul₀ zero_le zero_le
  calc
    ∑ i, d (s i) (z i) ≤ ∑ _ : Fin n, B := Finset.sum_le_sum fun i _ => h i
    _ = B * n := by simp [mul_comm]

/-- A cost bounded on the support of the realized pair has mean at most the threshold
plus the support bound times the probability of strict excess. -/
theorem meanDistortion_le_add_mul_excessDistortionProbability [Fintype X] [Fintype Z]
    (H : PMF (X × Z)) (c : X → Z → ℝ≥0) {t : ℝ} (ht : 0 ≤ t) {B : ℝ≥0}
    (hB : ∀ u ∈ H.support, c u.1 u.2 ≤ B) :
    meanDistortion H c ≤ t + (B : ℝ) * excessDistortionProbability H c t := by
  classical
  let excess := {u : X × Z | t < (c u.1 u.2 : ℝ)}
  have hprob : excessDistortionProbability H c t = ∑ u, (excess.indicator H u).toReal := by
    change (H.toOuterMeasure excess).toReal = _
    rw [H.toOuterMeasure_apply_fintype, ENNReal.toReal_sum]
    intro u _
    by_cases hu : u ∈ excess <;> simp [hu, H.apply_ne_top u]
  calc
    meanDistortion H c ≤ ∑ u : X × Z,
        ((H u).toReal * t + (excess.indicator H u).toReal * (B : ℝ)) := by
      apply Finset.sum_le_sum
      intro u _
      by_cases hu : u ∈ excess
      · rw [Set.indicator_of_mem hu]
        by_cases hs : u ∈ H.support
        · exact (mul_le_mul_of_nonneg_left (NNReal.coe_le_coe.mpr (hB u hs))
              (H.toReal_nonneg u)).trans (le_add_of_nonneg_left (mul_nonneg (H.toReal_nonneg u) ht))
        · simp [(H.apply_eq_zero_iff u).2 hs]
      · rw [Set.indicator_of_notMem hu]
        have hle : (c u.1 u.2 : ℝ) ≤ t := le_of_not_gt hu
        simpa using mul_le_mul_of_nonneg_left hle (H.toReal_nonneg u)
    _ = t + (B : ℝ) * excessDistortionProbability H c t := by
      rw [Finset.sum_add_distrib, ← Finset.sum_mul, ← Finset.sum_mul, H.sum_toReal, one_mul,
        ← hprob, mul_comm (excessDistortionProbability H c t)]

end

end LeanInfoTheory.Shannon
