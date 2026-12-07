/-
Copyright © 2026 ECOLE POLYTECHNIQUE FEDERALE DE LAUSANNE (EPFL),
Switzerland, Mathematics of Information Laboratory (MIL).
All rights reserved.

Licensed under the Apache License, Version 2.0.
See the LICENSE file for details.

Author: Serhat Emre Coban
-/

import LeanInfoTheory.Probability.Iid
import LeanInfoTheory.Probability.NeymanPearson

/-!
# Fixed-level testing on finite iid words

A randomized test on a word rejects the null `P` with the probability it assigns
to that word. At positive length and a size cap strictly between zero and one,
`iidMinTypeIIError` is the attained minimum probability of accepting the null
under the alternative `Q`. A negative size cap admits no test. The released
finite Neyman–Pearson theorem supplies a test of exactly the prescribed size.
Attainment allows arbitrary pairs of laws, including pairs with disjoint support.

The iid log-likelihood ratio sums the single-letter natural logs of null mass
divided by alternative mass. Under support inclusion it agrees with the log of
the block-mass ratio on the support of the null word law.

Polyanskiy and Wu (2024), §14.1 and Theorem 14.11 in §14.4, use a lower bound
on null acceptance. The size cap here is one minus that acceptance level.
Their §14.2 uses an extended log likelihood. The real-valued coordinate sum
agrees with it on null-supported words under support inclusion.

The converse in §14.3, Theorem 14.10 (14.9), bounds the miss probability of
every admissible randomized test in terms of the strict upper tail under the
null. Applying it to an attaining test gives the same bound on the minimum.

The threshold witness accepts a null-supported word when its log likelihood
is at least the threshold. It accepts supported ties and rejects words outside
the null support. Its size is the strict lower tail under the null, and under
support inclusion its miss probability is at most `exp (-t)`. This uses the
atomwise bound of §14.4, Corollary 14.12, including equality at the threshold.
-/

namespace PMF
namespace BinaryTest

variable {X : Type*} [Fintype X]

/-- The infimum of the type-II errors of randomized tests on length-`n` iid words
whose rejection probability under the null word law is at most `α`. For `α < 0`
no test is admissible: the real infimum of the empty set is zero in Lean,
not the error of an attaining test. At positive length and `0 < α < 1`,
`isLeast_iidMinTypeIIError` gives an attaining test. -/
noncomputable def iidMinTypeIIError (P Q : PMF X) (n : ℕ) (α : ℝ) : ℝ :=
  sInf {b : ℝ | ∃ g : PMF.BinaryTest (Fin n → X),
    size g (PMF.iid P n) ≤ α ∧ typeIIError g (PMF.iid Q n) = b}

private theorem exists_size_eq_isLeast (P Q : PMF X) (n : ℕ) (α : ℝ)
    (hα : α ∈ Set.Icc (0 : ℝ) 1) :
    ∃ f : PMF.BinaryTest (Fin n → X), size f (PMF.iid P n) = α ∧
      IsLeast {b : ℝ | ∃ g : PMF.BinaryTest (Fin n → X),
        size g (PMF.iid P n) ≤ α ∧ typeIIError g (PMF.iid Q n) = b}
        (typeIIError f (PMF.iid Q n)) := by
  obtain ⟨c, γ, hsize, hpower⟩ :=
    exists_likelihoodThresholdTest (PMF.iid P n) (PMF.iid Q n) α hα
  refine ⟨likelihoodThresholdTest _ _ c γ, hsize, ⟨⟨_, hsize.le, rfl⟩, ?_⟩⟩
  rintro _ ⟨g, hg, rfl⟩
  exact sub_le_sub_left (hpower g hg) 1

/-- At positive length and an interior size cap, the optimum is attained and
is at most the type-II error of every randomized test satisfying the cap. -/
theorem isLeast_iidMinTypeIIError (P Q : PMF X) (n : ℕ) (α : ℝ)
    (_hn : 0 < n) (hα₀ : 0 < α) (hα₁ : α < 1) :
    IsLeast {b : ℝ | ∃ g : PMF.BinaryTest (Fin n → X),
      size g (PMF.iid P n) ≤ α ∧ typeIIError g (PMF.iid Q n) = b}
      (iidMinTypeIIError P Q n α) := by
  obtain ⟨_, _, hleast⟩ := exists_size_eq_isLeast P Q n α ⟨hα₀.le, hα₁.le⟩
  simpa only [iidMinTypeIIError, hleast.csInf_eq] using hleast

/-- For identical laws the least type-II error is one minus the prescribed size.
The randomized optimizer has exactly that size. -/
theorem iidMinTypeIIError_self (P : PMF X) (n : ℕ) (α : ℝ)
    (_hn : 0 < n) (hα₀ : 0 < α) (hα₁ : α < 1) :
    iidMinTypeIIError P P n α = 1 - α := by
  obtain ⟨f, hsize, hleast⟩ := exists_size_eq_isLeast P P n α ⟨hα₀.le, hα₁.le⟩
  calc
    iidMinTypeIIError P P n α = typeIIError f (PMF.iid P n) := hleast.csInf_eq
    _ = 1 - α := congrArg (fun r : ℝ => 1 - r) hsize

end BinaryTest

variable {X : Type*}

/-- A real-valued sum in nats: a letter contributes the natural log of its
null mass divided by its alternative mass when both masses are positive, and
zero otherwise. In particular, a positive null mass and zero alternative mass
contribute zero rather than the extended log likelihood's positive infinity.
Under `P.support ⊆ Q.support` the sum agrees with the ordinary log likelihood
ratio on words in the support of the null word law. -/
noncomputable def iidLogLikelihoodRatio (P Q : PMF X) (n : ℕ) (w : Fin n → X) : ℝ :=
  ∑ i, Real.log ((P (w i) / Q (w i)).toReal)

/-- On a null-supported word, single-letter support inclusion identifies the
sum of log likelihoods with the natural log of the ratio of the word masses. -/
theorem iidLogLikelihoodRatio_eq_log_div_of_mem_support [Fintype X]
    (P Q : PMF X) (n : ℕ) (w : Fin n → X) (hPQ : P.support ⊆ Q.support)
    (hw : w ∈ (iid P n).support) :
    iidLogLikelihoodRatio P Q n w = Real.log (((iid P n) w / (iid Q n) w).toReal) := by
  have hp := (mem_support_finiteProduct_iff (fun _ : Fin n => P) w).mp hw
  have hpos (i : Fin n) : 0 < (P (w i)).toReal / (Q (w i)).toReal :=
    div_pos (ENNReal.toReal_pos (hp i) (P.apply_ne_top _))
      (ENNReal.toReal_pos (hPQ (hp i)) (Q.apply_ne_top _))
  delta iid
  simp only [iidLogLikelihoodRatio, finiteProduct_apply, ENNReal.toReal_div, ENNReal.toReal_prod]
  rw [← Finset.prod_div_distrib]
  exact (Real.log_prod (fun i _ => (hpos i).ne')).symm

namespace BinaryTest

variable [Fintype X]

private theorem typeIIError_eq_sum_accept (g : BinaryTest X) (R : PMF X) :
    typeIIError g R = ∑ x, (R x).toReal * (1 - (g x : ℝ)) := by
  change 1 - ∑ x, (R x).toReal * (g x : ℝ) = _
  simp only [mul_sub, mul_one, Finset.sum_sub_distrib, R.sum_toReal]

private theorem mass_le_exp_mul_of_logLikelihood_le (P Q : PMF X) (n : ℕ)
    (w : Fin n → X) (t : ℝ) (hPQ : P.support ⊆ Q.support)
    (ht : iidLogLikelihoodRatio P Q n w ≤ t) :
    ((iid P n) w).toReal ≤ Real.exp t * ((iid Q n) w).toReal := by
  by_cases hw : w ∈ (iid P n).support
  · have hp := (mem_support_finiteProduct_iff (fun _ : Fin n => P) w).mp hw
    have hq : w ∈ (iid Q n).support :=
      (mem_support_finiteProduct_iff (fun _ : Fin n => Q) w).mpr fun i => hPQ (hp i)
    have hqpos := ENNReal.toReal_pos hq ((iid Q n).apply_ne_top w)
    rw [iidLogLikelihoodRatio_eq_log_div_of_mem_support P Q n w hPQ hw,
      ENNReal.toReal_div] at ht
    exact (div_le_iff₀ hqpos).mp ((Real.log_le_iff_le_exp
      (div_pos (ENNReal.toReal_pos hw ((iid P n).apply_ne_top w)) hqpos)).mp ht)
  · rw [((iid P n).apply_eq_zero_iff w).mpr hw, ENNReal.toReal_zero]
    exact mul_nonneg (Real.exp_pos t).le ((iid Q n).toReal_nonneg w)

/-- Every randomized test of size at most `α` has this lower bound on its miss
probability. Words at the threshold stay outside the strict upper tail under the null. -/
theorem exp_neg_mul_le_typeIIError (P Q : PMF X) (n : ℕ) (α t : ℝ)
    (g : BinaryTest (Fin n → X)) (hPQ : P.support ⊆ Q.support)
    (hg : size g (iid P n) ≤ α) :
    Real.exp (-t) * (1 - α - ((iid P n).toOuterMeasure
      {w | t < iidLogLikelihoodRatio P Q n w}).toReal) ≤ typeIIError g (iid Q n) := by
  classical
  let p := iid P n
  let q := iid Q n
  let upper := {w | t < iidLogLikelihoodRatio P Q n w}
  have atom (w : Fin n → X) :
      (p w).toReal * (1 - (g w : ℝ)) ≤ upper.indicator (fun v => (p v).toReal) w +
        Real.exp t * ((q w).toReal * (1 - (g w : ℝ))) := by
    have ha := sub_nonneg.mpr (g w).property.2
    by_cases hw : w ∈ upper
    · rw [Set.indicator_of_mem hw]
      exact le_add_of_le_of_nonneg
        (mul_le_of_le_one_right (p.toReal_nonneg w) (sub_le_self 1 (g w).property.1))
        (mul_nonneg (Real.exp_pos t).le (mul_nonneg (q.toReal_nonneg w) ha))
    · rw [Set.indicator_of_notMem hw, zero_add, ← mul_assoc]
      exact mul_le_mul_of_nonneg_right
        (mass_le_exp_mul_of_logLikelihood_le P Q n w t hPQ (le_of_not_gt hw)) ha
  have hsum := Finset.sum_le_sum (s := Finset.univ) fun w _ => atom w
  rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← p.toOuterMeasure_toReal_eq_sum,
    ← typeIIError_eq_sum_accept, ← typeIIError_eq_sum_accept] at hsum
  rw [Real.exp_neg, inv_mul_le_iff₀ (Real.exp_pos t)]
  change 1 - size g p ≤ (p.toOuterMeasure upper).toReal + Real.exp t * typeIIError g q at hsum
  change size g p ≤ α at hg
  change 1 - α - (p.toOuterMeasure upper).toReal ≤ Real.exp t * typeIIError g q
  linarith

/-- At a positive length and an interior size cap, the strict upper tail under
the null gives a lower bound on the attained minimum type-II error. -/
theorem exp_neg_mul_le_iidMinTypeIIError (P Q : PMF X) (n : ℕ) (α t : ℝ)
    (hn : 0 < n) (hα₀ : 0 < α) (hα₁ : α < 1) (hPQ : P.support ⊆ Q.support) :
    Real.exp (-t) * (1 - α - ((iid P n).toOuterMeasure
      {w | t < iidLogLikelihoodRatio P Q n w}).toReal) ≤ iidMinTypeIIError P Q n α := by
  obtain ⟨g, hg, hmiss⟩ := (isLeast_iidMinTypeIIError P Q n α hn hα₀ hα₁).1
  rw [← hmiss]
  exact exp_neg_mul_le_typeIIError P Q n α t g hPQ hg

/-- The deterministic test accepting the null exactly on null-supported words
where the real statistic `iidLogLikelihoodRatio` is at least `t`. It accepts
supported ties and rejects every word outside the null support. -/
noncomputable def iidLogLikelihoodTest (P Q : PMF X) (n : ℕ) (t : ℝ) :
    BinaryTest (Fin n → X) :=
  ofEvent {w | w ∈ (iid P n).support ∧ t ≤ iidLogLikelihoodRatio P Q n w}ᶜ

/-- The size of the supported likelihood test is the strict lower-tail
probability under the null, including when the two laws have different supports. -/
theorem size_iidLogLikelihoodTest (P Q : PMF X) (n : ℕ) (t : ℝ) :
    size (iidLogLikelihoodTest P Q n t) (iid P n) =
      ((iid P n).toOuterMeasure {w | iidLogLikelihoodRatio P Q n w < t}).toReal := by
  unfold size iidLogLikelihoodTest
  rw [rejectProb_ofEvent]
  apply congrArg ENNReal.toReal
  apply (iid P n).toOuterMeasure_apply_eq_of_inter_support_eq
  ext w
  constructor
  · rintro ⟨h, hw⟩
    exact ⟨lt_of_not_ge (fun hge => h ⟨hw, hge⟩), hw⟩
  · rintro ⟨hlt, hw⟩
    exact ⟨fun h => (not_le_of_gt hlt) h.2, hw⟩

/-- Under support inclusion, the supported likelihood test has miss probability
at most `exp (-t)` for every real threshold. -/
theorem typeIIError_iidLogLikelihoodTest_le_exp_neg (P Q : PMF X) (n : ℕ) (t : ℝ)
    (hPQ : P.support ⊆ Q.support) :
    typeIIError (iidLogLikelihoodTest P Q n t) (iid Q n) ≤ Real.exp (-t) := by
  classical
  let p := iid P n
  let q := iid Q n
  let accept := {w | w ∈ p.support ∧ t ≤ iidLogLikelihoodRatio P Q n w}
  change typeIIError (ofEvent acceptᶜ) q ≤ _
  rw [typeIIError_ofEvent, compl_compl, q.toOuterMeasure_toReal_eq_sum]
  calc
    _ ≤ ∑ w, Real.exp (-t) * (p w).toReal := by
      apply Finset.sum_le_sum
      intro w _
      by_cases hw : w ∈ accept
      · rw [Set.indicator_of_mem hw]
        have hp := (mem_support_finiteProduct_iff (fun _ : Fin n => P) w).mp hw.1
        have hq : w ∈ q.support :=
          (mem_support_finiteProduct_iff (fun _ : Fin n => Q) w).mpr fun i => hPQ (hp i)
        have hpPos := ENNReal.toReal_pos hw.1 (p.apply_ne_top w)
        have hqPos := ENNReal.toReal_pos hq (q.apply_ne_top w)
        have ht := hw.2
        rw [iidLogLikelihoodRatio_eq_log_div_of_mem_support P Q n w hPQ hw.1,
          ENNReal.toReal_div] at ht
        rw [Real.exp_neg, le_inv_mul_iff₀ (Real.exp_pos t)]
        exact (le_div_iff₀ hqPos).mp ((Real.le_log_iff_exp_le (div_pos hpPos hqPos)).mp ht)
      · rw [Set.indicator_of_notMem hw]
        exact mul_nonneg (Real.exp_pos _).le (p.toReal_nonneg w)
    _ = Real.exp (-t) := by rw [← Finset.mul_sum, p.sum_toReal, mul_one]

/-- At positive length and an interior size cap, the strict lower-tail bound
makes the supported likelihood test admissible and bounds the optimum. -/
theorem iidMinTypeIIError_le_exp_neg_of_tail_le (P Q : PMF X) (n : ℕ) (α t : ℝ)
    (hn : 0 < n) (hα₀ : 0 < α) (hα₁ : α < 1) (hPQ : P.support ⊆ Q.support)
    (htail : ((iid P n).toOuterMeasure {w | iidLogLikelihoodRatio P Q n w < t}).toReal ≤ α) :
    iidMinTypeIIError P Q n α ≤ Real.exp (-t) := by
  have hsize : size (iidLogLikelihoodTest P Q n t) (iid P n) ≤ α := by
    rwa [size_iidLogLikelihoodTest]
  exact ((isLeast_iidMinTypeIIError P Q n α hn hα₀ hα₁).2
    ⟨iidLogLikelihoodTest P Q n t, hsize, rfl⟩).trans
    (typeIIError_iidLogLikelihoodTest_le_exp_neg P Q n t hPQ)

end BinaryTest

end PMF
