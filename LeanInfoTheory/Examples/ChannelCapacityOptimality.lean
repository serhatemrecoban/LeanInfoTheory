/-
Copyright © 2026 ECOLE POLYTECHNIQUE FEDERALE DE LAUSANNE (EPFL),
Switzerland, Mathematics of Information Laboratory (MIL).
All rights reserved.

Licensed under the Apache License, Version 2.0.
See the LICENSE file for details.

Author: Serhat Emre Coban
-/

import LeanInfoTheory.Shannon.ChannelCapacityOptimality
import LeanInfoTheory.Shannon.SemanticBridge.Convexity

/-!
# Capacity and unused channel inputs

Two inputs send distinct noiseless bits. A third input can have any output law.
A fair-bit third row gives two priors with identical outputs and different
mutual information. Duplicating a deterministic row gives an unused input
attaining equality in the capacity bound.
-/

namespace LeanInfoTheory.Examples.ChannelCapacityOptimality

open LeanInfoTheory.Shannon InformationTheory
open scoped ENNReal

noncomputable section

private abbrev fair := PMF.uniformOfFintype Bool
private abbrev splitPrior := fair.map some
private abbrev thirdOnly := PMF.pure (none : Option Bool)

private def rows (third : PMF Bool) : Option Bool → PMF Bool
  | none => third
  | some b => PMF.pure b

private theorem split_output (third : PMF Bool) : splitPrior.bind (rows third) = fair := by
  rw [PMF.bind_map]
  exact PMF.bind_pure fair

private theorem unused_mass : splitPrior none = 0 := by
  apply (splitPrior.apply_eq_zero_iff none).2
  simp [splitPrior]

private theorem split_info (third : PMF Bool) :
    mutualInfo (PMF.channelJoint splitPrior (rows third)) = Real.log 2 := by
  rw [mutualInfo_channelJoint_eq_entropy_bind_sub_sum, split_output, entropy_uniformOfFintype,
    Fintype.sum_option]
  simp [rows, entropy_pure]

private theorem split_attains (third : PMF Bool) :
    mutualInfo (PMF.channelJoint splitPrior (rows third)) = channelCapacity (rows third) := by
  apply (mutualInfo_channelJoint_le_channelCapacity _ _).antisymm
  rw [split_info]
  exact channelCapacity_le_log_card_output (rows third)

private theorem deterministic_row_kl (b : Bool) :
    klDiv (PMF.pure b).toMeasure fair.toMeasure = ENNReal.ofReal (Real.log 2) := by
  have finite := (klDiv_pmf_ne_top_iff_support_subset (PMF.pure b) fair).2
    (fun y _ => PMF.mem_support_uniformOfFintype y)
  apply (ENNReal.toReal_eq_toReal_iff' finite ENNReal.ofReal_ne_top).mp
  rw [toReal_klDiv_pmf_uniformOfFintype, entropy_pure,
    ENNReal.toReal_ofReal (Real.log_nonneg (by norm_num))]
  norm_num

private theorem third_only_info : mutualInfo (PMF.channelJoint thirdOnly (rows fair)) = 0 := by
  rw [mutualInfo_channelJoint_eq_entropy_bind_sub_sum, PMF.pure_bind, Fintype.sum_option]
  simp [thirdOnly, rows, PMF.pure_apply]

/-- Both priors produce a fair bit. Only the split prior transmits a bit of information. -/
example : splitPrior.bind (rows fair) = fair ∧ thirdOnly.bind (rows fair) = fair ∧
    mutualInfo (PMF.channelJoint splitPrior (rows fair)) = Real.log 2 ∧
    channelCapacity (rows fair) = Real.log 2 ∧
    mutualInfo (PMF.channelJoint thirdOnly (rows fair)) = 0 := by
  exact ⟨split_output fair, PMF.pure_bind _ _, split_info fair,
    (split_attains fair).symm.trans (split_info fair), third_only_info⟩

/-- Against either prior's common output, the two deterministic row divergences
are one bit each. The fair row's divergence is zero. -/
example : (∀ b : Bool, klDiv (rows fair (some b)).toMeasure fair.toMeasure =
      ENNReal.ofReal (Real.log 2)) ∧ klDiv (rows fair none).toMeasure fair.toMeasure = 0 :=
  ⟨deterministic_row_kl, klDiv_self _⟩

/-- The three explicit divergences also certify the split prior by the sufficient
direction of the row criterion. -/
example : mutualInfo (PMF.channelJoint splitPrior (rows fair)) = channelCapacity (rows fair) := by
  apply (mutualInfo_channelJoint_eq_channelCapacity_iff_klDiv_row_le _ _).mpr
  intro x
  rw [split_output, split_info]
  cases x with
  | none => exact (klDiv_self fair.toMeasure).le.trans bot_le
  | some b => exact (deterministic_row_kl b).le

private theorem unused_exceeds (b : Bool) :
    ENNReal.ofReal (mutualInfo (PMF.channelJoint thirdOnly (rows fair))) <
      klDiv (rows fair (some b)).toMeasure (thirdOnly.bind (rows fair)).toMeasure := by
  rw [third_only_info, PMF.pure_bind, ENNReal.ofReal_zero]
  exact (ENNReal.ofReal_pos.mpr (Real.log_pos (by norm_num))).trans_eq (deterministic_row_kl b).symm

/-- Both unused deterministic rows exceed the third-only candidate's own mutual
information. Either one refutes its capacity optimality by the row criterion. -/
example : (∀ b : Bool, thirdOnly (some b) = 0 ∧
      ENNReal.ofReal (mutualInfo (PMF.channelJoint thirdOnly (rows fair))) <
        klDiv (rows fair (some b)).toMeasure (thirdOnly.bind (rows fair)).toMeasure) ∧
    mutualInfo (PMF.channelJoint thirdOnly (rows fair)) ≠ channelCapacity (rows fair) := by
  refine ⟨fun b => ⟨by simp [thirdOnly, PMF.pure_apply], unused_exceeds b⟩, ?_⟩
  intro hp
  exact (unused_exceeds false).not_ge
    ((mutualInfo_channelJoint_eq_channelCapacity_iff_klDiv_row_le _ _).mp hp (some false))

/-- An unused copy of a deterministic row meets the divergence bound with equality
in a channel of capacity `log 2`. -/
example : channelCapacity (rows (PMF.pure false)) = Real.log 2 ∧ splitPrior none = 0 ∧
    klDiv (rows (PMF.pure false) none).toMeasure
        (splitPrior.bind (rows (PMF.pure false))).toMeasure =
      ENNReal.ofReal (channelCapacity (rows (PMF.pure false))) := by
  refine ⟨(split_attains _).symm.trans (split_info _), unused_mass, ?_⟩
  have used : some false ∈ splitPrior.support := by simp [splitPrior]
  exact klDiv_row_eq_channelCapacity_of_mem_support _ _ (split_attains _) (x := some false) used

local instance : MeasurableSpace (Option Bool) := ⊤
local instance : MeasurableSingletonClass (Option Bool) := ⟨fun _ => trivial⟩

/-- Padding the noiseless channel with an unreachable output preserves its
one-bit optimum. Every row has finite divergence against the optimal output. -/
example :
    let W := PMF.deterministicChannel (some : Bool → Option Bool)
    none ∉ (fair.bind W).support ∧ channelCapacity W = Real.log 2 ∧
      ∀ b, klDiv (W b).toMeasure (fair.bind W).toMeasure ≠ ⊤ := by
  let W := PMF.deterministicChannel (some : Bool → Option Bool)
  have info : mutualInfo (PMF.channelJoint fair W) = Real.log 2 := by
    rw [mutualInfo_channelJoint_eq_entropy_bind_sub_sum, PMF.bind_deterministicChannel,
      entropy_map_injective _ (Option.some_injective Bool), entropy_uniformOfFintype]
    simp [W, entropy_pure]
  have attains : mutualInfo (PMF.channelJoint fair W) = channelCapacity W := by
    apply (mutualInfo_channelJoint_le_channelCapacity _ _).antisymm
    rw [info]
    exact channelCapacity_le_log_card_input W
  refine ⟨?_, attains.symm.trans info, fun b => ?_⟩
  · simp [PMF.bind_deterministicChannel]
  · exact (lt_of_le_of_lt (klDiv_row_le_channelCapacity_of_mutualInfo_eq _ _ attains b)
      ENNReal.ofReal_lt_top).ne

/-- A comparison law missing the active output `true` makes both sides of
the compensation identity infinite. -/
example :
    let q := PMF.pure false
    klDiv (splitPrior.bind (rows fair)).toMeasure q.toMeasure = ⊤ ∧
      conditionalKlDiv splitPrior (rows fair) (fun _ => q) = ⊤ := by
  dsimp only
  have singular : klDiv (splitPrior.bind (rows fair)).toMeasure (PMF.pure false).toMeasure = ⊤ := by
    rw [split_output, klDiv_pmf_eq_top_iff_not_support_subset]
    intro h
    have impossible := h (PMF.mem_support_uniformOfFintype true)
    simp at impossible
  exact ⟨singular, by rw [conditionalKlDiv_const_eq_mutualInfo_add_klDiv, singular, add_top]⟩

/-- A singular row on a null input contributes zero to the same identity. -/
example :
    let p := PMF.pure (some false)
    let q := PMF.pure false
    p (some true) = 0 ∧ klDiv (rows fair (some true)).toMeasure q.toMeasure = ⊤ ∧
      conditionalKlDiv p (rows fair) (fun _ => q) = 0 := by
  dsimp only
  refine ⟨by simp [PMF.pure_apply], ?_, ?_⟩
  · apply (klDiv_pmf_eq_top_iff_not_support_subset _ _).2
    simp [rows]
  · rw [conditionalKlDiv_eq_sum, Fintype.sum_option, Fintype.sum_bool]
    simp [PMF.pure_apply, rows]

end

end LeanInfoTheory.Examples.ChannelCapacityOptimality
