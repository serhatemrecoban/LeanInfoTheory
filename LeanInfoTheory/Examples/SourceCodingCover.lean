/-
Copyright © 2026 ECOLE POLYTECHNIQUE FEDERALE DE LAUSANNE (EPFL),
Switzerland, Mathematics of Information Laboratory (MIL).
All rights reserved.

Licensed under the Apache License, Version 2.0.
See the LICENSE file for details.

Author: Serhat Emre Coban
-/

import LeanInfoTheory.Shannon.SourceCodingCover
import LeanInfoTheory.Shannon.IidSourceCodingCover
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# Worked minimum-cover and coding examples

A sparse law separates the ambient and supported alphabets. Uniform bit blocks
give an exact ceiling formula and the 17-outcome law tests the eventual
quantifier in the iid lower bound.
-/

namespace LeanInfoTheory.Examples.SourceCodingCover

open LeanInfoTheory.Shannon
open scoped BigOperators ENNReal NNReal

noncomputable section

private abbrev bits (n : ℕ) := PMF.iid (PMF.uniformOfFintype Bool) n

private theorem bitSet_mass (n : ℕ) (s : Finset (Fin n → Bool)) :
    ((bits n).toOuterMeasure (s : Set (Fin n → Bool))).toReal = (s.card : ℝ) / 2 ^ n := by
  classical
  have unif : bits n = PMF.uniformOfFintype (Fin n → Bool) := by
    ext word
    change (∏ i, PMF.uniformOfFintype Bool (word i)) = _
    simp [PMF.uniformOfFintype_apply, ENNReal.inv_pow]
  rw [unif, PMF.toOuterMeasure_uniformOfFintype_apply]
  simp [ENNReal.toReal_div]

private def sparseMass (a : Fin 3) : ℝ := if a = 0 then 3 / 4 else if a = 1 then 1 / 4 else 0

private def sparse : PMF (Fin 3) :=
  PMF.ofFintype (fun a => ENNReal.ofReal (sparseMass a)) (by
    rw [← ENNReal.ofReal_sum_of_nonneg (fun a _ => by
      unfold sparseMass
      split_ifs <;> norm_num)]
    norm_num [Fin.sum_univ_three, sparseMass, show (2 : Fin 3) ≠ 0 by decide,
      show (2 : Fin 3) ≠ 1 by decide])

private theorem sparse_support : sparse.supportFinset = {0, 1} := by
  ext a
  rw [PMF.mem_supportFinset, PMF.mem_support_iff]
  fin_cases a <;> norm_num [sparse, PMF.ofFintype_apply, sparseMass]

private theorem sparse_desc : Antitone (fun i => sparse i) := by
  intro i j hij
  fin_cases i <;> fin_cases j <;> norm_num [sparse, PMF.ofFintype_apply, sparseMass] at *
  revert hij
  decide

private theorem sparse_heavy : (sparse.toOuterMeasure {(0 : Fin 3)}).toReal = 3 / 4 := by
  rw [PMF.toOuterMeasure_apply_singleton]
  norm_num [sparse, PMF.ofFintype_apply, sparseMass]

/-- Every feasible positive threshold for the pure source needs one message. -/
example {A : Type*} [Fintype A] (a : A) {q : ℝ} (hpos : 0 < q) (hq : q ≤ 1) :
    (PMF.pure a).minCoverCard q = 1 := by
  have upper := (PMF.pure a).minCoverCard_mono hq le_rfl
  rw [PMF.minCoverCard_one, PMF.supportFinset_card, PMF.support_pure, Set.ncard_singleton] at upper
  exact upper.antisymm ((PMF.pure a).minCoverCard_pos hpos hq)

/-- The ceiling formula includes the unique empty word at length zero. -/
private theorem bits_minCoverCard (n : ℕ) {q : ℝ} (hq : q ≤ 1) :
    (bits n).minCoverCard q = ⌈q * (2 : ℝ) ^ n⌉₊ := by
  classical
  have pos : (0 : ℝ) < 2 ^ n := by positivity
  have cap : ⌈q * (2 : ℝ) ^ n⌉₊ ≤ (Finset.univ : Finset (Fin n → Bool)).card := by
    apply Nat.ceil_le.mpr
    simpa using mul_le_mul_of_nonneg_right hq pos.le
  obtain ⟨s, _, hcount⟩ := Finset.exists_subset_card_eq cap
  apply Nat.le_antisymm
  · rw [← hcount]
    apply (bits n).minCoverCard_le_card s
    rw [bitSet_mass, le_div_iff₀ pos, hcount]
    exact Nat.le_ceil _
  · obtain ⟨t, hmin, ht⟩ := (bits n).exists_finset_minCoverCard hq
    rw [bitSet_mass, le_div_iff₀ pos] at ht
    exact (Nat.ceil_le.mpr ht).trans_eq hmin

example {q : ℝ} (hpos : 0 < q) (hq : q ≤ 1) : (bits 0).minCoverCard q = 1 := by
  rw [bits_minCoverCard 0 hq, pow_zero, mul_one]
  exact (Nat.ceil_le.mpr (by simpa using hq)).antisymm (Nat.one_le_ceil_iff.mpr hpos)

private theorem sparse_full : sparse.minCoverCard 1 = 2 := by
  rw [sparse.minCoverCard_one, sparse_support]
  decide

/-- The most probable atom overshoots one half; the minimum cover has size one. -/
private theorem sparse_half : sparse.minCoverCard (1 / 2) = 1 := by
  apply Nat.le_antisymm _ (sparse.minCoverCard_pos (by norm_num) (by norm_num))
  have h := sparse.minCoverCard_le_card (q := 1 / 2) {0} (by
    rw [Finset.coe_singleton, sparse_heavy]
    norm_num)
  exact h

private abbrev naturalOrder (n : ℕ) : Fin (Fintype.card (Fin n)) ≃ Fin n :=
  finCongr (Fintype.card_fin n)

private theorem sparse_ordered : Antitone (fun i => sparse (naturalOrder 3 i)) :=
  fun _ _ hij => sparse_desc hij

/-- The heaviest atom already overshoots the target. Reversing the order puts
the zero-mass atom first and the same one-element prefix misses the target. -/
example :
    sparse.prefixCoverCard (naturalOrder 3) (1 / 2) = 1 ∧
      (sparse.toOuterMeasure
        {a | (((naturalOrder 3).trans Fin.revPerm).symm a).val < 1}).toReal < 1 / 2 := by
  constructor
  · rw [sparse.prefixCoverCard_eq_minCoverCard _ sparse_ordered (by norm_num), sparse_half]
  · have first : {a | (((naturalOrder 3).trans Fin.revPerm).symm a).val < 1} =
        ({2} : Set (Fin 3)) := by
      ext a
      fin_cases a <;> decide
    rw [first, PMF.toOuterMeasure_apply_singleton]
    norm_num [sparse, PMF.ofFintype_apply, sparseMass,
      show (2 : Fin 3) ≠ 0 by decide, show (2 : Fin 3) ≠ 1 by decide]

/-- The descending prefix dominates every competing singleton. -/
example (s : Finset (Fin 3)) (hs : s.card = 1) :
    sparse.toOuterMeasure (s : Set (Fin 3)) ≤ sparse.toOuterMeasure {(0 : Fin 3)} := by
  have h := sparse.toOuterMeasure_le_prefix_of_antitone _ sparse_ordered s
  have first : {a | ((naturalOrder 3).symm a).val < 1} = ({0} : Set (Fin 3)) := by
    ext a
    fin_cases a <;> decide
  rwa [hs, first] at h

/-- With tied atom masses, either of two distinct enumerations produces the
same first covering length, at every feasible threshold. -/
example {q : ℝ} (hq : q ≤ 1) :
    let e := naturalOrder 2
    let r := e.trans Fin.revPerm
    e ≠ r ∧ (PMF.uniformOfFintype (Fin 2)).prefixCoverCard e q =
      (PMF.uniformOfFintype (Fin 2)).prefixCoverCard r q := by
  dsimp only
  constructor
  · intro h
    have contra := Equiv.congr_fun h ((naturalOrder 2).symm 0)
    exact (by decide : ¬ ((0 : Fin 2) = 1)) contra
  · have sorted (e : Fin (Fintype.card (Fin 2)) ≃ Fin 2) :
        Antitone (fun i => PMF.uniformOfFintype (Fin 2) (e i)) := by
      intro i j _
      simp only [PMF.uniformOfFintype_apply, le_refl]
    rw [PMF.prefixCoverCard_eq_minCoverCard _ _ (sorted _) hq,
      PMF.prefixCoverCard_eq_minCoverCard _ _ (sorted _) hq]

/-- Empty and full prefixes have masses zero and one under any enumeration. -/
example {A : Type*} [Fintype A] (p : PMF A) (e : Fin (Fintype.card A) ≃ A) :
    p.toOuterMeasure {a | (e.symm a).val < 0} = 0 ∧
      p.toOuterMeasure {a | (e.symm a).val < Fintype.card A} = 1 := by
  have full : {a | (e.symm a).val < Fintype.card A} = Set.univ :=
    Set.eq_univ_of_forall fun a => (e.symm a).isLt
  rw [full, (p.toOuterMeasure_apply_eq_one_iff _).2 (Set.subset_univ _)]
  simp

/-- One message is insufficient for zero error; two suffice on the sparse law. -/
example : (¬ ∃ c : SourceCode (Fin 3) 1, c.errorProbability sparse = 0) ∧
    ∃ c : SourceCode (Fin 3) 2, c.errorProbability sparse = 0 := by
  simp only [exists_sourceCode_errorProbability_eq_zero_iff_supportFinset_card_le,
    ← sparse.minCoverCard_one, sparse_full]
  decide

/-- The threshold is feasible at its least budget, and fails below it and at zero. -/
example {A : Type*} [Finite A] (p : PMF A) {q : ℝ} (hpos : 0 < q) (hq : q ≤ 1) :
    (∃ c : SourceCode A (p.minCoverCard q), c.errorProbability p ≤ 1 - q) ∧
    (¬ ∃ c : SourceCode A (p.minCoverCard q - 1), c.errorProbability p ≤ 1 - q) ∧
    ¬ ∃ c : SourceCode A 0, c.errorProbability p ≤ 1 - q := by
  simp only [exists_sourceCode_errorProbability_le_iff_minCoverCard_le p hpos hq]
  have := p.minCoverCard_pos hpos hq
  omega

/-- Choose a descending ordering independently at each length. The first prefix
reaching half the mass of a fair-bit block has the one-bit entropy rate in nats. -/
example : ∃ e : ∀ n : ℕ, Fin (Fintype.card (Fin n → Bool)) ≃ (Fin n → Bool),
    (∀ n, Antitone (fun i => bits n (e n i))) ∧
      Filter.Tendsto (fun n => codeRate n ((bits n).prefixCoverCard (e n) (1 / 2)))
        Filter.atTop (nhds (Real.log 2)) := by
  choose e he using fun n => (bits n).exists_antitone_mass_equiv
  refine ⟨e, he, ?_⟩
  have h := tendsto_codeRate_iid_prefixCoverCard (PMF.uniformOfFintype Bool)
    (q := 1 / 2) (by norm_num) (by norm_num) e he
  simpa only [entropy_uniformOfFintype, Fintype.card_bool, Nat.cast_ofNat] using h

private def seventeenMass (i : Fin 17) : ℝ≥0 :=
  Fin.cases (1 / 2) (fun _ => 1 / 32) i

private def seventeen : PMF (Fin 17) :=
  PMF.ofFintype (fun i => (seventeenMass i : ℝ≥0∞)) (by
    rw [← ENNReal.ofNNReal_finsetSum]
    exact_mod_cast (show (∑ i, seventeenMass i) = 1 by
      rw [Fin.sum_univ_succ]
      norm_num [seventeenMass]))

private theorem entropy_seventeen : entropy seventeen = 3 * Real.log 2 := by
  have log32 : Real.log (32 : ℝ) = 5 * Real.log 2 := by
    simpa only [show (2 : ℝ) ^ 5 = 32 by norm_num, Nat.cast_ofNat] using
      (Real.log_pow 2 5)
  rw [entropy_eq_sum, Fin.sum_univ_succ]
  simp only [seventeen, PMF.ofFintype_apply, ENNReal.coe_toReal, seventeenMass,
    Fin.cases_zero, Fin.cases_succ, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    nsmul_eq_mul, NNReal.coe_div, NNReal.coe_one, NNReal.coe_ofNat]
  rw [Real.negMulLog_def]
  simp only [one_div, Real.log_inv, log32]
  ring

/-- At length one the heavy atom by itself carries half the mass. Substituting
this length into the eventual lower bound would require at least `√2` words. -/
example :
    ∃ s : Finset (Fin 1 → Fin 17), s.card = 1 ∧
      ((PMF.iid seventeen 1).toOuterMeasure (s : Set (Fin 1 → Fin 17))).toReal = 1 / 2 ∧
      (1 / 2 : ℝ) / 2 * Real.exp (1 * (entropy seventeen - Real.log 2 / 2)) = Real.sqrt 2 ∧
      (s.card : ℝ) < Real.sqrt 2 := by
  let word : Fin 1 → Fin 17 := fun _ => 0
  refine ⟨{word}, Finset.card_singleton _, ?_, ?_, ?_⟩
  · rw [Finset.coe_singleton, PMF.toOuterMeasure_apply_singleton]
    change (PMF.finiteProduct (fun _ : Fin 1 => seventeen) word).toReal = 1 / 2
    rw [PMF.finiteProduct_apply, Fin.prod_univ_one]
    norm_num [word, seventeen, seventeenMass]
  · rw [entropy_seventeen, one_mul, show 3 * Real.log 2 - Real.log 2 / 2 =
        (Real.log 2 + Real.log 2) + Real.log 2 * (1 / 2) by ring,
      Real.exp_add, Real.exp_add, Real.exp_log (by norm_num : 0 < (2 : ℝ)),
      ← Real.rpow_def_of_pos (by norm_num : 0 < (2 : ℝ)), ← Real.sqrt_eq_rpow]
    ring
  · rw [Finset.card_singleton]
    exact_mod_cast (show 1 < Real.sqrt 2 by
      nlinarith [Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2), Real.sqrt_nonneg 2])

end

end LeanInfoTheory.Examples.SourceCodingCover
