/-
Copyright © 2026 ECOLE POLYTECHNIQUE FEDERALE DE LAUSANNE (EPFL),
Switzerland, Mathematics of Information Laboratory (MIL).
All rights reserved.

Licensed under the Apache License, Version 2.0.
See the LICENSE file for details.

Author: Serhat Emre Coban
-/

import LeanInfoTheory.Probability.FiniteCover
import LeanInfoTheory.Shannon.CodingRate
import LeanInfoTheory.Shannon.SemanticBridge.AEP

/-!
# Minimum cover sizes for iid words

For a fixed target mass strictly between zero and one, the logarithm of the
minimum cover size per source symbol converges to entropy in nats. The same
conclusion holds when words are enumerated in descending order of mass.
At target mass one, a cover must contain every supported word.

These results specialize Shannon's corrected 1948 paper, §7 and Appendix 3,
and use the typical-set argument of Cover and Thomas (1991), §3.3.
Coban's Shannon1948Lean case study, SC04, formalized the fixed-mass iid
bounds and the need for a common sufficiently large block length.
-/

namespace LeanInfoTheory.Shannon

open Filter
open scoped BigOperators

variable {A : Type*} [Fintype A]

-- A cover and a typical set whose masses sum to more than one must overlap.
private theorem cover_card_lower_bound (p : PMF A) (n : ℕ) (q δ : ℝ)
    (s : Finset (Fin n → A)) (hs : q ≤ ((PMF.iid p n).toOuterMeasure s).toReal)
    (ht : 1 - q / 2 ≤ ((PMF.iid p n).toOuterMeasure (weakTypicalSet p n δ)).toReal) :
    (q / 2) * Real.exp (n * (entropy p - δ)) ≤ (s.card : ℝ) := by
  classical
  let t := weakTypicalSet p n δ
  let mass := fun x => (PMF.iid p n x).toReal
  have hsum (u : Finset (Fin n → A)) :
      ((PMF.iid p n).toOuterMeasure u).toReal = ∑ x ∈ u, mass x := by
    rw [PMF.toOuterMeasure_apply_finset, ENNReal.toReal_sum (fun x _ => PMF.apply_ne_top _ x)]
  have hunion : ∑ x ∈ s ∪ t, mass x ≤ 1 := calc
    _ ≤ ∑ x, mass x := Finset.sum_le_sum_of_subset_of_nonneg
      (Finset.subset_univ _) (fun _ _ _ => ENNReal.toReal_nonneg)
    _ = 1 := PMF.sum_toReal _
  have hinter : q / 2 ≤ ∑ x ∈ s ∩ t, mass x := by
    have h := Finset.sum_union_inter (s₁ := s) (s₂ := t) (f := mass)
    linarith only [hs.trans_eq (hsum s), ht.trans_eq (hsum t), hunion, h]
  have bound : q / 2 ≤ (s.card : ℝ) * Real.exp (-(n : ℝ) * (entropy p - δ)) := calc
    _ ≤ ∑ x ∈ s ∩ t, mass x := hinter
    _ ≤ ∑ _x ∈ s ∩ t, Real.exp (-(n : ℝ) * (entropy p - δ)) :=
      Finset.sum_le_sum fun _ hx => (weakTypicalSet_mass_bounds p (Finset.mem_inter.mp hx).2).2
    _ = ((s ∩ t).card : ℝ) * Real.exp (-(n : ℝ) * (entropy p - δ)) := by simp
    _ ≤ _ := mul_le_mul_of_nonneg_right
      (Nat.cast_le.mpr (Finset.card_le_card Finset.inter_subset_left)) (Real.exp_pos _).le
  have h := mul_le_mul_of_nonneg_right bound (Real.exp_pos ((n : ℝ) * (entropy p - δ))).le
  simpa only [mul_assoc, ← Real.exp_add, neg_mul, neg_add_cancel, Real.exp_zero, mul_one] using h

/-- One length threshold works for the typical-set upper bound and for the
cardinality lower bound of every set carrying the target mass at that length. -/
theorem exists_forall_iid_cover_card_bounds (p : PMF A) {q δ : ℝ}
    (hq : 0 < q) (hq' : q < 1) (hδ : 0 < δ) :
    ∃ N : ℕ, ∀ n ≥ N,
      q ≤ ((PMF.iid p n).toOuterMeasure (weakTypicalSet p n δ)).toReal ∧
      ((weakTypicalSet p n δ).card : ℝ) ≤ Real.exp (n * (entropy p + δ)) ∧
      ∀ s : Finset (Fin n → A), q ≤ ((PMF.iid p n).toOuterMeasure s).toReal →
        (q / 2) * Real.exp (n * (entropy p - δ)) ≤ (s.card : ℝ) := by
  apply eventually_atTop.mp
  have hcut : max q (1 - q / 2) < 1 := max_lt hq' (by linarith)
  filter_upwards [(tendsto_prob_weakTypicalSet p hδ).eventually (lt_mem_nhds hcut)] with n hn
  exact ⟨(le_max_left _ _).trans hn.le, card_weakTypicalSet_le p n δ,
    fun s hs => cover_card_lower_bound p n q δ s hs ((le_max_right _ _).trans hn.le)⟩

/-- At any fixed target mass strictly between zero and one, the least number
of iid words covering that mass has exponential rate equal to entropy in nats. -/
theorem tendsto_codeRate_iid_minCoverCard (p : PMF A) {q : ℝ}
    (hq : 0 < q) (hq' : q < 1) :
    Tendsto (fun n : ℕ => codeRate n ((PMF.iid p n).minCoverCard q)) atTop (nhds (entropy p)) := by
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  have hδ := half_pos hε
  obtain ⟨N, bound⟩ := exists_forall_iid_cover_card_bounds p hq hq' hδ
  have overhead := (tendsto_const_div_atTop_nhds_zero_nat (Real.log (q / 2))).eventually
    (lt_mem_nhds (neg_neg_of_pos hδ))
  filter_upwards [eventually_ge_atTop N, eventually_gt_atTop 0, overhead] with n hn hn0 hsmall
  obtain ⟨ht, htcard, hall⟩ := bound n hn
  let P := PMF.iid p n
  let K := P.minCoverCard q
  change dist (codeRate n K) (entropy p) < ε
  have hK : 0 < K := P.minCoverCard_pos hq hq'.le
  have hnR : (0 : ℝ) < n := by exact_mod_cast hn0
  have hu : codeRate n K ≤ entropy p + ε / 2 := by
    apply (codeRate_le_iff hn0 hK _).2
    exact (Nat.cast_le.mpr (P.minCoverCard_le_card _ ht)).trans htcard
  obtain ⟨s, hcard, hmass⟩ := P.exists_finset_minCoverCard hq'.le
  have lower := hall s hmass
  change s.card = K at hcard
  rw [hcard] at lower
  have hq2 := half_pos hq
  have hlog := Real.log_le_log (mul_pos hq2 (Real.exp_pos _)) lower
  rw [Real.log_mul hq2.ne' (Real.exp_pos _).ne', Real.log_exp] at hlog
  have hl : Real.log (q / 2) / n + (entropy p - ε / 2) ≤ codeRate n K := by
    apply (le_div_iff₀ hnR).2
    rw [add_mul, div_mul_cancel₀ _ hnR.ne', mul_comm (entropy p - ε / 2)]
    exact hlog
  rw [Real.dist_eq, abs_lt]
  change -(ε / 2) < Real.log (q / 2) / n at hsmall
  change -ε < codeRate n K - entropy p ∧ _ < ε
  constructor
  · linarith only [hl, hsmall, hε]
  · linarith only [hu, hε]

/-- In any nonincreasing enumeration of the iid word masses at each length,
the first prefix reaching a fixed interior target mass has entropy rate. -/
theorem tendsto_codeRate_iid_prefixCoverCard (p : PMF A) {q : ℝ}
    (hq : 0 < q) (hq' : q < 1)
    (e : ∀ n : ℕ, Fin (Fintype.card (Fin n → A)) ≃ (Fin n → A))
    (he : ∀ n, Antitone (fun i => PMF.iid p n (e n i))) :
    Tendsto (fun n : ℕ => codeRate n ((PMF.iid p n).prefixCoverCard (e n) q))
      atTop (nhds (entropy p)) := by
  apply (tendsto_codeRate_iid_minCoverCard p hq hq').congr
  intro n
  exact congrArg (codeRate n) ((PMF.iid p n).prefixCoverCard_eq_minCoverCard
    (e n) (he n) hq'.le).symm

end LeanInfoTheory.Shannon
