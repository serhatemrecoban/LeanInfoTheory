/-
Copyright © 2026 ECOLE POLYTECHNIQUE FEDERALE DE LAUSANNE (EPFL),
Switzerland, Mathematics of Information Laboratory (MIL).
All rights reserved.

Licensed under the Apache License, Version 2.0.
See the LICENSE file for details.

Author: Serhat Emre Coban
-/

import LeanInfoTheory.Probability.IidBinaryTesting

/-!
# Fixed-level tests on finite iid words

The singleton, sparse, length-two and disjoint examples use the same rejection
convention throughout. The length-two laws put positive mass on both sides of
the threshold and on the tied words, where randomization changes the optimum.
The final caller combines a strict upper tail and a strict lower tail under the
null to bound the optimum at two different thresholds.
-/

namespace LeanInfoTheory.Examples.IidBinaryTesting

open PMF.BinaryTest

namespace EqualLaws

private noncomputable def pointLaw : PMF Unit := PMF.pure ()

private theorem logLikelihood_eq_zero (w : Fin 1 → Unit) :
    PMF.iidLogLikelihoodRatio pointLaw pointLaw 1 w = 0 := by
  have h : w 0 = () := Subsingleton.elim _ _
  simp [PMF.iidLogLikelihoodRatio, pointLaw, PMF.pure_apply, h]

private theorem randomized_optimum :
    iidMinTypeIIError pointLaw pointLaw 1 (1 / 4) = 3 / 4 := by
  rw [iidMinTypeIIError_self pointLaw 1 (1 / 4) (by norm_num) (by norm_num) (by norm_num)]
  norm_num

-- A rejection event containing even one word contains the whole singleton word space.
private theorem deterministic_miss (s : Set (Fin 1 → Unit))
    (hs : size (ofEvent s) (pointLaw.iid 1) ≤ 1 / 4) :
    typeIIError (ofEvent s) (pointLaw.iid 1) = 1 := by
  have hmass : (pointLaw.iid 1).toOuterMeasure s = 0 := by
    apply ((pointLaw.iid 1).toOuterMeasure_apply_eq_zero_iff s).2
    refine Set.disjoint_left.mpr fun w _ hw => ?_
    have hfull : (pointLaw.iid 1).toOuterMeasure s = 1 :=
      ((pointLaw.iid 1).toOuterMeasure_apply_eq_one_iff s).2 fun z _ =>
        Subsingleton.elim w z ▸ hw
    rw [size, rejectProb_ofEvent, hfull] at hs
    norm_num at hs
  change 1 - rejectProb (ofEvent s) (pointLaw.iid 1) = 1
  rw [rejectProb_ofEvent, hmass, ENNReal.toReal_zero, sub_zero]

-- At threshold zero every observation is a tie, so the strict upper tail is empty.
private theorem sharp_converse (g : PMF.BinaryTest (Fin 1 → Unit))
    (hg : size g (pointLaw.iid 1) ≤ 1 / 4) :
    3 / 4 ≤ typeIIError g (pointLaw.iid 1) := by
  have h := exp_neg_mul_le_typeIIError pointLaw pointLaw 1 (1 / 4) 0 g Set.Subset.rfl hg
  have htail : {w | 0 < PMF.iidLogLikelihoodRatio pointLaw pointLaw 1 w} = ∅ := by
    ext w
    simp [logLikelihood_eq_zero]
  rw [htail] at h
  norm_num at h ⊢
  exact h

private theorem witness_errors :
    size (iidLogLikelihoodTest pointLaw pointLaw 1 0) (pointLaw.iid 1) = 0 ∧
    typeIIError (iidLogLikelihoodTest pointLaw pointLaw 1 0) (pointLaw.iid 1) = 1 := by
  have htail : {w | PMF.iidLogLikelihoodRatio pointLaw pointLaw 1 w < 0} = ∅ := by
    ext w
    simp [logLikelihood_eq_zero]
  have hs : size (iidLogLikelihoodTest pointLaw pointLaw 1 0) (pointLaw.iid 1) = 0 := by
    rw [size_iidLogLikelihoodTest, htail]
    simp
  refine ⟨hs, ?_⟩
  change 1 - size (iidLogLikelihoodTest pointLaw pointLaw 1 0) (pointLaw.iid 1) = 1
  rw [hs, sub_zero]

end EqualLaws

namespace Sparse

private abbrev Word := Fin 1 → Bool
private def word (b : Bool) : Word := fun _ => b
private noncomputable abbrev nullLaw := PMF.pure false

private noncomputable def fair : PMF Bool :=
  PMF.ofFintype (fun _ => ENNReal.ofReal (1 / 2)) (by
    rw [Fintype.sum_bool, ← ENNReal.ofReal_add (by norm_num) (by norm_num)]
    norm_num)

private theorem sum_words (f : Word → ℝ) : (∑ w, f w) = f (word true) + f (word false) := by
  rw [← (Equiv.funUnique (Fin 1) Bool).symm.sum_comp f, Fintype.sum_bool]
  rfl

private theorem fair_mass (w : Word) : (fair.iid 1 w).toReal = 1 / 2 := by
  norm_num [PMF.iid, PMF.finiteProduct_apply, Fin.prod_univ_one, fair, PMF.ofFintype_apply]

private theorem null_mass (w : Word) :
    (nullLaw.iid 1 w).toReal = if w 0 = false then 1 else 0 := by
  cases h : w 0 <;>
    norm_num [PMF.iid, PMF.finiteProduct_apply, Fin.prod_univ_one, nullLaw, PMF.pure_apply, h]

private theorem dominated : nullLaw.support ⊆ fair.support := by
  intro b _
  norm_num [PMF.mem_support_iff, fair, PMF.ofFintype_apply]

private theorem supported (w : Word) : w ∈ (nullLaw.iid 1).support ↔ w 0 = false := by
  cases h : w 0 <;> simp [PMF.mem_support_iff, PMF.iid, PMF.finiteProduct_apply,
    nullLaw, PMF.pure_apply, h]

private theorem statistic (w : Word) :
    PMF.iidLogLikelihoodRatio nullLaw fair 1 w = if w 0 = false then Real.log 2 else 0 := by
  cases h : w 0 <;> norm_num [PMF.iidLogLikelihoodRatio, Fin.sum_univ_one, h, nullLaw,
    PMF.pure_apply, fair, PMF.ofFintype_apply, ENNReal.toReal_div]

private theorem decision (w : Word) (t : ℝ) :
    (iidLogLikelihoodTest nullLaw fair 1 t w : ℝ) =
      if w 0 = false ∧ t ≤ Real.log 2 then 0 else 1 := by
  unfold iidLogLikelihoodTest
  rw [ofEvent_apply]
  simp only [Set.mem_compl_iff, Set.mem_ofPred_eq, supported, statistic]
  by_cases h : w 0 = false
  · by_cases ht : t ≤ Real.log 2 <;> simp [h, ht]
  · simp [h]

private theorem characteristics (t : ℝ) :
    size (iidLogLikelihoodTest nullLaw fair 1 t) (nullLaw.iid 1) =
        (if t ≤ Real.log 2 then 0 else 1) ∧
      typeIIError (iidLogLikelihoodTest nullLaw fair 1 t) (fair.iid 1) =
        (if t ≤ Real.log 2 then 1 / 2 else 0) := by
  simp only [size, typeIIError, power, rejectProb, sum_words, decision, fair_mass, null_mass]
  by_cases ht : t ≤ Real.log 2 <;> norm_num [word, ht]

-- At log 2 the only null-supported word is a tie. It contributes half the alternative mass.
private theorem at_log_two :
    PMF.iidLogLikelihoodRatio nullLaw fair 1 (word false) = Real.log 2 ∧
      size (iidLogLikelihoodTest nullLaw fair 1 (Real.log 2)) (nullLaw.iid 1) = 0 ∧
      typeIIError (iidLogLikelihoodTest nullLaw fair 1 (Real.log 2)) (fair.iid 1) = 1 / 2 ∧
      Real.exp (-Real.log 2) = 1 / 2 := by
  have h := characteristics (Real.log 2)
  simp only [le_refl, if_true] at h
  refine ⟨by simp [statistic, word], h.1, h.2, ?_⟩
  rw [Real.exp_neg, Real.exp_log (by norm_num : (0 : ℝ) < 2)]
  norm_num

private theorem optimum_lower : 3 / 8 ≤ iidMinTypeIIError nullLaw fair 1 (1 / 4) := by
  have hempty : {w | Real.log 2 < PMF.iidLogLikelihoodRatio nullLaw fair 1 w} = ∅ := by
    ext w
    cases h : w 0 <;> simp [statistic, h, (Real.log_pos (by norm_num : (1 : ℝ) < 2)).le]
  have h := exp_neg_mul_le_iidMinTypeIIError nullLaw fair 1 (1 / 4) (Real.log 2)
    (by norm_num) (by norm_num) (by norm_num) dominated
  rw [hempty, at_log_two.2.2.2] at h
  norm_num at h ⊢
  exact h

-- At zero the total statistic on true equals the threshold. This Q-only word is rejected.
private theorem at_zero :
    (fair.iid 1 (word true)).toReal = 1 / 2 ∧
      PMF.iidLogLikelihoodRatio nullLaw fair 1 (word true) = 0 ∧
      (iidLogLikelihoodTest nullLaw fair 1 0 (word true) : ℝ) = 1 ∧
      typeIIError (iidLogLikelihoodTest nullLaw fair 1 0) (fair.iid 1) = 1 / 2 := by
  exact ⟨fair_mass _, by simp [statistic, word], by simp [decision, word],
    by simpa [(Real.log_pos (by norm_num : (1 : ℝ) < 2)).le] using (characteristics 0).2⟩

-- At log 4 the size exceeds the cap. The resulting zero miss cannot bound the optimum.
private theorem at_log_four :
    size (iidLogLikelihoodTest nullLaw fair 1 (Real.log 4)) (nullLaw.iid 1) = 1 ∧
      typeIIError (iidLogLikelihoodTest nullLaw fair 1 (Real.log 4)) (fair.iid 1) = 0 ∧
      Real.exp (-Real.log 4) = 1 / 4 ∧
      Real.exp (-Real.log 4) < iidMinTypeIIError nullLaw fair 1 (1 / 4) := by
  have hlog : Real.log 2 < Real.log 4 := Real.log_lt_log (by norm_num) (by norm_num)
  have h := characteristics (Real.log 4)
  simp only [hlog.not_ge, if_false] at h
  have hexp : Real.exp (-Real.log 4) = 1 / 4 := by
    rw [Real.exp_neg, Real.exp_log (by norm_num : (0 : ℝ) < 4)]
    norm_num
  refine ⟨h.1, h.2, hexp, ?_⟩
  rw [hexp]
  exact lt_of_lt_of_le (by norm_num : (1 / 4 : ℝ) < 3 / 8) optimum_lower

end Sparse

namespace TwoLetters

private abbrev Word := Fin 2 → Bool

private noncomputable def nullLaw : PMF Bool :=
  PMF.ofFintype (fun b => ENNReal.ofReal (if b then 3 / 4 else 1 / 4)) (by
    rw [Fintype.sum_bool, ← ENNReal.ofReal_add (by norm_num) (by norm_num)]
    norm_num)

private noncomputable def altLaw : PMF Bool :=
  PMF.ofFintype (fun b => ENNReal.ofReal (if b then 1 / 4 else 3 / 4)) (by
    rw [Fintype.sum_bool, ← ENNReal.ofReal_add (by norm_num) (by norm_num)]
    norm_num)

private noncomputable abbrev nullBlock := PMF.iid nullLaw 2
private noncomputable abbrev altBlock := PMF.iid altLaw 2

private theorem sum_words (f : Word → ℝ) :
    (∑ w, f w) = ∑ a : Bool, ∑ b : Bool, f ![a, b] := by
  rw [← (finTwoArrowEquiv Bool).symm.sum_comp f, Fintype.sum_prod_type]
  rfl

private theorem null_atom (a b : Bool) :
    (nullBlock ![a, b]).toReal = (if a then if b then 9 else 3 else if b then 3 else 1) / 16 := by
  cases a <;> cases b <;>
    norm_num [nullBlock, PMF.iid, PMF.finiteProduct_apply, Fin.prod_univ_two,
      ENNReal.toReal_mul, nullLaw, PMF.ofFintype_apply]

private theorem alt_atom (a b : Bool) :
    (altBlock ![a, b]).toReal = (if a then if b then 1 else 3 else if b then 3 else 9) / 16 := by
  cases a <;> cases b <;>
    norm_num [altBlock, PMF.iid, PMF.finiteProduct_apply, Fin.prod_univ_two,
      ENNReal.toReal_mul, altLaw, PMF.ofFintype_apply]

private theorem domination : nullLaw.support ⊆ altLaw.support := by
  intro a _
  cases a <;> norm_num [PMF.mem_support_iff, altLaw, PMF.ofFintype_apply]

private theorem null_supported (w : Word) : w ∈ nullBlock.support := by
  apply (PMF.mem_support_finiteProduct_iff (fun _ : Fin 2 => nullLaw) w).2
  intro i
  cases w i <;> norm_num [PMF.mem_support_iff, nullLaw, PMF.ofFintype_apply]

private theorem logLikelihood_table (a b : Bool) :
    PMF.iidLogLikelihoodRatio nullLaw altLaw 2 ![a, b] =
      if a = b then if a then Real.log 9 else Real.log (1 / 9) else 0 := by
  rw [PMF.iidLogLikelihoodRatio_eq_log_div_of_mem_support _ _ _ _ domination (null_supported _),
    ENNReal.toReal_div, null_atom, alt_atom]
  cases a <;> cases b <;> norm_num

private theorem log_small : Real.log (1 / 9) < 0 := Real.log_neg (by norm_num) (by norm_num)
private theorem log_large : 0 < Real.log 9 := Real.log_pos (by norm_num)

private noncomputable abbrev witness := iidLogLikelihoodTest nullLaw altLaw 2 0

private theorem witness_weights (a b : Bool) :
    (witness ![a, b] : ℝ) = if a || b then 0 else 1 := by
  classical
  rw [witness, iidLogLikelihoodTest, ofEvent_apply]
  simp only [Set.mem_compl_iff, Set.mem_ofPred_eq, null_supported, true_and, logLikelihood_table]
  cases a <;> cases b <;> norm_num [log_large.le, not_le.mpr log_small]

private theorem witness_characteristics :
    size witness nullBlock = 1 / 16 ∧ typeIIError witness altBlock = 7 / 16 := by
  norm_num [size, typeIIError, power, rejectProb, sum_words, Fintype.sum_bool,
    null_atom, alt_atom, witness_weights]

private theorem upper_tail :
    (nullBlock.toOuterMeasure {w | 0 < PMF.iidLogLikelihoodRatio nullLaw altLaw 2 w}).toReal =
      9 / 16 := by
  classical
  rw [PMF.toOuterMeasure_toReal_eq_sum, sum_words]
  norm_num [Fintype.sum_bool, Set.indicator, logLikelihood_table, log_large,
    not_lt.mpr log_small.le, null_atom]

private theorem every_test_converse (g : PMF.BinaryTest Word) (hg : size g nullBlock ≤ 1 / 4) :
    3 / 16 ≤ typeIIError g altBlock := by
  have h := exp_neg_mul_le_typeIIError nullLaw altLaw 2 (1 / 4) 0 g domination hg
  rw [upper_tail] at h
  norm_num at h
  exact h

private noncomputable abbrev calibrated :=
  likelihoodThresholdTest nullBlock altBlock 1 ⟨1 / 2, by norm_num⟩

private theorem calibrated_weights (a b : Bool) :
    (calibrated ![a, b] : ℝ) = if a = b then if a then 0 else 1 else 1 / 2 := by
  cases a <;> cases b <;>
    norm_num [calibrated, likelihoodThresholdTest_apply, null_atom, alt_atom]

private theorem calibrated_characteristics :
    size calibrated nullBlock = 1 / 4 ∧ typeIIError calibrated altBlock = 1 / 4 := by
  norm_num [size, typeIIError, power, rejectProb, sum_words, Fintype.sum_bool,
    null_atom, alt_atom, calibrated_weights]

private theorem calibrated_optimum : iidMinTypeIIError nullLaw altLaw 2 (1 / 4) = 1 / 4 := by
  have hleast := isLeast_iidMinTypeIIError nullLaw altLaw 2 (1 / 4)
    (by decide) (by norm_num) (by norm_num)
  obtain ⟨g, hg, hmiss⟩ := hleast.1
  obtain ⟨hsize, hcal⟩ := calibrated_characteristics
  apply le_antisymm
  · exact (hleast.2 ⟨calibrated, hsize.le, rfl⟩).trans_eq hcal
  · have hp := power_le_power_likelihoodThresholdTest nullBlock altBlock 1
      ⟨1 / 2, by norm_num⟩ g (hg.trans_eq hsize.symm)
    calc
      1 / 4 = typeIIError calibrated altBlock := hcal.symm
      _ ≤ typeIIError g altBlock := sub_le_sub_left hp 1
      _ = _ := hmiss

end TwoLetters

namespace DisjointLaws

private def rejectTrue : Set (Fin 1 → Bool) := {w | w 0 = true}

private theorem supported_coordinate (b : Bool) (w : Fin 1 → Bool)
    (hw : w ∈ (PMF.iid (PMF.pure b) 1).support) : w 0 = b := by
  have hc := (PMF.mem_support_finiteProduct_iff (fun _ : Fin 1 => PMF.pure b) w).mp hw
  exact (PMF.mem_support_pure_iff b (w 0)).mp (hc 0)

private theorem support_not_subset :
    ¬ (PMF.pure false).support ⊆ (PMF.pure true).support := by
  intro h
  have hf := h ((PMF.mem_support_pure_iff false false).2 rfl)
  simp at hf

private theorem separating_errors :
    size (ofEvent rejectTrue) (PMF.iid (PMF.pure false) 1) = 0 ∧
    typeIIError (ofEvent rejectTrue) (PMF.iid (PMF.pure true) 1) = 0 := by
  have hnull : (PMF.iid (PMF.pure false) 1).toOuterMeasure rejectTrue = 0 := by
    apply (PMF.toOuterMeasure_apply_eq_zero_iff _ _).2
    refine Set.disjoint_left.mpr fun w hw htrue => ?_
    have hfalse := supported_coordinate false w hw
    change w 0 = true at htrue
    simp [hfalse] at htrue
  have halt : (PMF.iid (PMF.pure true) 1).toOuterMeasure rejectTrueᶜ = 0 := by
    apply (PMF.toOuterMeasure_apply_eq_zero_iff _ _).2
    exact Set.disjoint_left.mpr fun w hw hout => hout (supported_coordinate true w hw)
  simp only [size, rejectProb_ofEvent, typeIIError_ofEvent, hnull, halt, ENNReal.toReal_zero,
    and_self]

private theorem optimum_zero :
    iidMinTypeIIError (PMF.pure false) (PMF.pure true) 1 (1 / 4) = 0 := by
  have hleast := isLeast_iidMinTypeIIError (PMF.pure false) (PMF.pure true) 1 (1 / 4)
    (by norm_num) (by norm_num) (by norm_num)
  have hsize : size (ofEvent rejectTrue) (PMF.iid (PMF.pure false) 1) ≤ 1 / 4 := by
    rw [separating_errors.1]
    norm_num
  refine le_antisymm (hleast.2 ⟨ofEvent rejectTrue, hsize, separating_errors.2⟩) ?_
  obtain ⟨g, _, hg⟩ := hleast.1
  rw [← hg]
  exact sub_nonneg.mpr (rejectProb_mem_Icc g _).2

end DisjointLaws

section SteinCaller

variable {X : Type*} (P Q : PMF X) (n : ℕ)

private theorem likelihood_as_coordinate_sum (w : Fin n → X) :
    PMF.iidLogLikelihoodRatio P Q n w =
      ∑ i, Real.log ((P (w i) / Q (w i)).toReal) := rfl

variable [Fintype X] (α : ℝ)

private theorem optimum_mem_unit_interval (hn : 0 < n) (hα₀ : 0 < α) (hα₁ : α < 1) :
    iidMinTypeIIError P Q n α ∈ Set.Icc (0 : ℝ) 1 := by
  obtain ⟨g, _, hmiss⟩ := (isLeast_iidMinTypeIIError P Q n α hn hα₀ hα₁).1
  rw [← hmiss]
  have h := rejectProb_mem_Icc g (Q.iid n)
  change 0 ≤ 1 - rejectProb g (Q.iid n) ∧ 1 - rejectProb g (Q.iid n) ≤ 1
  exact ⟨sub_nonneg.mpr h.2, sub_le_self _ h.1⟩

private theorem optimum_between_two_thresholds (u v : ℝ)
    (hn : 0 < n) (hα₀ : 0 < α) (hα₁ : α < 1) (hPQ : P.support ⊆ Q.support)
    (hu : ((P.iid n).toOuterMeasure {w | u < PMF.iidLogLikelihoodRatio P Q n w}).toReal ≤
      (1 - α) / 2)
    (hv : ((P.iid n).toOuterMeasure {w | PMF.iidLogLikelihoodRatio P Q n w < v}).toReal ≤ α) :
    0 < Real.exp (-u) * ((1 - α) / 2) ∧
      Real.exp (-u) * ((1 - α) / 2) ≤ iidMinTypeIIError P Q n α ∧
      iidMinTypeIIError P Q n α ≤ Real.exp (-v) := by
  refine ⟨mul_pos (Real.exp_pos _) (half_pos (sub_pos.mpr hα₁)), ?_,
    iidMinTypeIIError_le_exp_neg_of_tail_le P Q n α v hn hα₀ hα₁ hPQ hv⟩
  refine le_trans ?_ (exp_neg_mul_le_iidMinTypeIIError P Q n α u hn hα₀ hα₁ hPQ)
  exact mul_le_mul_of_nonneg_left (by linarith) (Real.exp_pos _).le

end SteinCaller

end LeanInfoTheory.Examples.IidBinaryTesting
