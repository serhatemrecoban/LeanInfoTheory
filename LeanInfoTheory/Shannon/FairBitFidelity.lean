/-
Copyright © 2026 ECOLE POLYTECHNIQUE FEDERALE DE LAUSANNE (EPFL),
Switzerland, Mathematics of Information Laboratory (MIL).
All rights reserved.

Licensed under the Apache License, Version 2.0.
See the LICENSE file for details.

Author: Serhat Emre Coban
-/

import LeanInfoTheory.Shannon.Fano
import LeanInfoTheory.Shannon.StandardChannelCapacity

/-!
# Fair-bit fidelity under Hamming distortion

A uniform source bit is reconstructed through a channel `Bool → PMF Bool`. Its
distortion is the probability that the reconstructed bit differs from the source.
At exact distortion `d` the least mutual information is `log 2 - binEntropy d`
nats. For an upper bound on distortion this minimum drops to zero at one half
and stays zero for larger budgets.
-/

namespace LeanInfoTheory.Shannon

/-- Under any input law, the probability that a binary symmetric channel changes
its input is its crossover probability. -/
theorem decodingErrorProbability_channelJoint_binarySymmetricChannel
    (p : PMF Bool) (ε : NNReal) (hε : ε ≤ 1) :
    decodingErrorProbability (PMF.channelJoint p (PMF.binarySymmetricChannel ε hε)) id =
      (ε : ℝ) := by
  have off (a : Bool) : PMF.binarySymmetricChannel ε hε a (!a) = ε := by
    change PMF.binaryMixture ε hε (PMF.pure (!a)) (PMF.pure a) (!a) = _
    cases a <;> simp [PMF.binaryMixture_apply, PMF.pure_apply]
  have ht : PMF.binarySymmetricChannel ε hε true false = ε := off true
  have hf : PMF.binarySymmetricChannel ε hε false true = ε := off false
  have hp : (p true).toReal + (p false).toReal = 1 := by
    simpa only [Fintype.sum_bool] using p.sum_toReal
  rw [decodingErrorProbability_eq_sum]
  simp [Fintype.sum_prod_type, PMF.channelJoint_apply,
    ENNReal.toReal_mul, ht, hf, ← add_mul, hp]

/-- For a fair source bit the least mutual information among reconstruction
channels with mismatch probability exactly `d` is `log 2 - binEntropy d` nats.
The binary symmetric channel of crossover `d` attains the minimum. -/
theorem isLeast_mutualInfo_fairBit_exact (d : ℝ) (hd0 : 0 ≤ d) (hd1 : d ≤ 1) :
    IsLeast {r : ℝ | ∃ W : Bool → PMF Bool,
      decodingErrorProbability (PMF.channelJoint (PMF.uniformOfFintype Bool) W) id = d ∧
      mutualInfo (PMF.channelJoint (PMF.uniformOfFintype Bool) W) = r}
      (Real.log 2 - Real.binEntropy d) := by
  constructor
  · let ε : NNReal := ⟨d, hd0⟩
    have hε : ε ≤ 1 := hd1
    refine ⟨PMF.binarySymmetricChannel ε hε,
      decodingErrorProbability_channelJoint_binarySymmetricChannel _ ε hε, ?_⟩
    rw [mutualInfo_channelJoint_binarySymmetricChannel_uniformOfFintype,
      channelCapacity_binarySymmetricChannel]
    rfl
  · rintro _ ⟨W, herror, rfl⟩
    have hbound := condEntropy_fano (PMF.channelJoint (PMF.uniformOfFintype Bool) W) id
    rw [herror] at hbound
    norm_num at hbound
    rw [mutualInfo_eq_entropy_fstMarginal_sub_condEntropy]
    change _ ≤ entropy ((PMF.channelJoint _ W).map Prod.fst) - _
    rw [PMF.channelJoint_map_fst, entropy_uniformOfFintype]
    simpa only [Fintype.card_bool, Nat.cast_ofNat] using sub_le_sub_left hbound (Real.log 2)

/-- The least mutual information of a fair bit and its binary reconstruction
under mismatch probability at most `D`, in nats. At budgets of at least one
half an independent reconstruction attains zero. -/
theorem isLeast_mutualInfo_fairBit_le (D : ℝ) (hD0 : 0 ≤ D) (hD1 : D ≤ 1) :
    IsLeast {r : ℝ | ∃ W : Bool → PMF Bool,
      decodingErrorProbability (PMF.channelJoint (PMF.uniformOfFintype Bool) W) id ≤ D ∧
      mutualInfo (PMF.channelJoint (PMF.uniformOfFintype Bool) W) = r}
      (if D ≤ 1 / 2 then Real.log 2 - Real.binEntropy D else 0) := by
  split_ifs with hsmall
  · obtain ⟨W, hW, hvalue⟩ := (isLeast_mutualInfo_fairBit_exact D hD0 hD1).1
    refine ⟨⟨W, hW.le, hvalue⟩, ?_⟩
    rintro r ⟨V, hV, hr⟩
    let J := PMF.channelJoint (PMF.uniformOfFintype Bool) V
    let e := decodingErrorProbability J id
    have he0 : 0 ≤ e := decodingErrorProbability_nonneg J id
    have heD : e ≤ D := hV
    have hhalf : D ≤ (2 : ℝ)⁻¹ := by simpa only [one_div] using hsmall
    have hmono := Real.binEntropy_strictMonoOn.monotoneOn
      ⟨he0, heD.trans hhalf⟩ ⟨hD0, hhalf⟩ heD
    exact (sub_le_sub_left hmono _).trans
      ((isLeast_mutualInfo_fairBit_exact e he0 (heD.trans hD1)).2 ⟨V, rfl, hr⟩)
  · obtain ⟨W, hW, hvalue⟩ := (isLeast_mutualInfo_fairBit_exact (1 / 2) (by norm_num)
      (by norm_num)).1
    rw [one_div, Real.binEntropy_two_inv, sub_self] at hvalue
    refine ⟨⟨W, hW.le.trans (le_of_not_ge hsmall), hvalue⟩, ?_⟩
    rintro r ⟨V, _, rfl⟩
    exact mutualInfo_nonneg _

end LeanInfoTheory.Shannon
