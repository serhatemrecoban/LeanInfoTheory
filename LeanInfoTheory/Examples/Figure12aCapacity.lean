/-
Copyright © 2026 ECOLE POLYTECHNIQUE FEDERALE DE LAUSANNE (EPFL),
Switzerland, Mathematics of Information Laboratory (MIL).
All rights reserved.

Licensed under the Apache License, Version 2.0.
See the LICENSE file for details.

Author: Serhat Emre Coban
-/

import LeanInfoTheory.Shannon.StandardChannelCapacity

/-!
# One bit from the four-symbol channel in Shannon's Figure 12a

Number the inputs and outputs from top to bottom starting at zero. Each input
sends its mass equally to its own output and the next, cyclically. The uniform
prior and the prior on inputs zero and two each induce the uniform output.
This example follows corrected Shannon §16 and the Figure 12a calculation in
Coban's Shannon1948Lean case study (SC05).
-/

namespace LeanInfoTheory.Examples.Figure12aCapacity

open LeanInfoTheory.Shannon

noncomputable section

private abbrev uniform := PMF.uniformOfFintype (Fin 4)

/-- Draw a fair bit and choose one of the two given symbols. -/
private def pair (a b : Fin 4) : PMF (Fin 4) :=
  (PMF.uniformOfFintype Bool).map (fun bit => if bit then b else a)

private def channel (x : Fin 4) := pair x (x + 1)

private theorem row_entropy (x : Fin 4) : entropy (channel x) = Real.log 2 := by
  have distinct : x ≠ x + 1 := by fin_cases x <;> decide
  have hinj : Function.Injective (fun bit : Bool => if bit then x + 1 else x) := by
    intro i j hij
    cases i <;> cases j <;> simp_all
  change entropy ((PMF.uniformOfFintype Bool).map _) = _
  rw [entropy_map_injective _ hinj, entropy_uniformOfFintype]
  norm_num

private theorem pair_mass (a b y : Fin 4) :
    ((pair a b) y).toReal = (if y = a then (2 : ℝ)⁻¹ else 0) +
      (if y = b then (2 : ℝ)⁻¹ else 0) := by
  rw [pair, PMF.map_apply, tsum_fintype, Fintype.sum_bool]
  simp only [PMF.uniformOfFintype_apply, Fintype.card_bool, Nat.cast_ofNat, Bool.false_eq_true,
    if_false, if_true]
  split_ifs <;> norm_num [ENNReal.toReal_add]

private theorem uniform_output : uniform.bind channel = uniform := by
  ext y
  apply (ENNReal.toReal_eq_toReal_iff' ((uniform.bind channel).apply_ne_top y)
    (uniform.apply_ne_top y)).mp
  rw [PMF.bind_toReal_apply, Fin.sum_univ_four]
  fin_cases y <;> norm_num +decide [channel, pair_mass, PMF.uniformOfFintype_apply]

private theorem alternating_output : (pair 0 2).bind channel = uniform := by
  ext y
  apply (ENNReal.toReal_eq_toReal_iff' (((pair 0 2).bind channel).apply_ne_top y)
    (uniform.apply_ne_top y)).mp
  rw [PMF.bind_toReal_apply, Fin.sum_univ_four]
  fin_cases y <;> norm_num +decide [channel, pair_mass, PMF.uniformOfFintype_apply]

private theorem point_output_ne : (PMF.pure 0).bind channel ≠ uniform := by
  intro eq
  have hm := congrArg (fun p : PMF (Fin 4) => (p 2).toReal) eq
  rw [PMF.pure_bind] at hm
  norm_num +decide [channel, pair_mass, PMF.uniformOfFintype_apply] at hm

private theorem capacity_nats : channelCapacity channel = Real.log 2 := by
  rw [channelCapacity_eq_log_card_sub_of_row_entropy_eq channel row_entropy ⟨_, uniform_output⟩]
  have logSquare := Real.log_pow (2 : ℝ) 2
  norm_num at logSquare ⊢
  linarith

private theorem capacity_bits : natsToBits (channelCapacity channel) = 1 := by
  rw [capacity_nats]
  exact div_self (Real.log_pos (by norm_num : (1 : ℝ) < 2)).ne'

private theorem achieves_one_bit (p : PMF (Fin 4)) (hp : p.bind channel = uniform) :
    mutualInfo (PMF.channelJoint p channel) = channelCapacity channel ∧
      natsToBits (mutualInfo (PMF.channelJoint p channel)) = 1 := by
  have attains := (mutualInfo_channelJoint_eq_channelCapacity_iff_bind_eq_uniformOfFintype
    p channel row_entropy ⟨_, uniform_output⟩).mpr hp
  exact ⟨attains, (congrArg natsToBits attains).trans capacity_bits⟩

/-- Uniform input attains the one-bit capacity. -/
example : mutualInfo (PMF.channelJoint uniform channel) = channelCapacity channel ∧
    natsToBits (mutualInfo (PMF.channelJoint uniform channel)) = 1 :=
  achieves_one_bit _ uniform_output

/-- Choosing just the first and third inputs with equal probability also attains one bit. -/
example : mutualInfo (PMF.channelJoint (pair 0 2) channel) = channelCapacity channel ∧
    natsToBits (mutualInfo (PMF.channelJoint (pair 0 2) channel)) = 1 :=
  achieves_one_bit _ alternating_output

/-- A point input leaves the third output impossible and falls strictly below capacity. -/
example : (PMF.pure 0).bind channel ≠ uniform ∧
    mutualInfo (PMF.channelJoint (PMF.pure 0) channel) < channelCapacity channel := by
  refine ⟨point_output_ne, (mutualInfo_channelJoint_le_channelCapacity _ channel).lt_of_ne ?_⟩
  exact fun h => point_output_ne
    ((mutualInfo_channelJoint_eq_channelCapacity_iff_bind_eq_uniformOfFintype
      _ channel row_entropy ⟨_, uniform_output⟩).mp h)

end

end LeanInfoTheory.Examples.Figure12aCapacity
