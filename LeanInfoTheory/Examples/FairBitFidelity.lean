/-
Copyright © 2026 ECOLE POLYTECHNIQUE FEDERALE DE LAUSANNE (EPFL),
Switzerland, Mathematics of Information Laboratory (MIL).
All rights reserved.

Licensed under the Apache License, Version 2.0.
See the LICENSE file for details.

Author: Serhat Emre Coban
-/

import LeanInfoTheory.Shannon.FairBitFidelity
import LeanInfoTheory.Shannon.Units

/-!
# Fair-bit fidelity in bits

These examples convert both one-use minima for a uniform bit to bits. At mismatch
one the exact constraint requires one bit of mutual information, while the same
error budget allows an independent reconstruction with zero mutual information.
-/

namespace LeanInfoTheory.Examples.FairBitFidelity

open LeanInfoTheory.Shannon

noncomputable section

private abbrev ratesInBits (P : ℝ → Prop) : Set ℝ :=
  {r | ∃ W : Bool → PMF Bool,
    P (decodingErrorProbability (PMF.channelJoint (PMF.uniformOfFintype Bool) W) id) ∧
    natsToBits (mutualInfo (PMF.channelJoint (PMF.uniformOfFintype Bool) W)) = r}

private theorem log_two_pos : 0 < Real.log 2 := Real.log_pos (by norm_num)

private theorem bits_zero : natsToBits 0 = 0 := zero_div _

private theorem min_in_bits {P : ℝ → Prop} {v : ℝ}
    (h : IsLeast {r : ℝ | ∃ W : Bool → PMF Bool,
      P (decodingErrorProbability (PMF.channelJoint (PMF.uniformOfFintype Bool) W) id) ∧
      mutualInfo (PMF.channelJoint (PMF.uniformOfFintype Bool) W) = r} v) :
    IsLeast (ratesInBits P) (natsToBits v) := by
  obtain ⟨⟨W, hW, hv⟩, lower⟩ := h
  refine ⟨⟨W, hW, congrArg natsToBits hv⟩, ?_⟩
  rintro _ ⟨V, hV, rfl⟩
  exact div_le_div_of_nonneg_right (lower ⟨V, hV, rfl⟩) log_two_pos.le

private theorem bits_sub_binEntropy (d : ℝ) :
    natsToBits (Real.log 2 - Real.binEntropy d) = 1 - natsToBits (Real.binEntropy d) := by
  change (Real.log 2 - Real.binEntropy d) / Real.log 2 = 1 - Real.binEntropy d / Real.log 2
  rw [sub_div, div_self log_two_pos.ne']

/-- The least mutual information in bits for a specified probability of mismatch. -/
theorem isLeast_exact_bits (d : ℝ) (hd0 : 0 ≤ d) (hd1 : d ≤ 1) :
    IsLeast {r : ℝ | ∃ W : Bool → PMF Bool,
      decodingErrorProbability (PMF.channelJoint (PMF.uniformOfFintype Bool) W) id = d ∧
      natsToBits (mutualInfo (PMF.channelJoint (PMF.uniformOfFintype Bool) W)) = r}
      (1 - natsToBits (Real.binEntropy d)) := by
  rw [← bits_sub_binEntropy]
  exact min_in_bits (P := (· = d)) (isLeast_mutualInfo_fairBit_exact d hd0 hd1)

/-- The least mutual information in bits for a mismatch probability bounded by `D`. -/
theorem isLeast_budget_bits (D : ℝ) (hD0 : 0 ≤ D) (hD1 : D ≤ 1) :
    IsLeast {r : ℝ | ∃ W : Bool → PMF Bool,
      decodingErrorProbability (PMF.channelJoint (PMF.uniformOfFintype Bool) W) id ≤ D ∧
      natsToBits (mutualInfo (PMF.channelJoint (PMF.uniformOfFintype Bool) W)) = r}
      (if D ≤ 1 / 2 then 1 - natsToBits (Real.binEntropy D) else 0) := by
  have h := min_in_bits (P := (· ≤ D)) (isLeast_mutualInfo_fairBit_le D hD0 hD1)
  by_cases hD : D ≤ 1 / 2
  · simpa only [if_pos hD, bits_sub_binEntropy] using h
  · simpa only [if_neg hD, bits_zero] using h

/-- Zero mismatch costs one bit under either interpretation. -/
example : IsLeast (ratesInBits (· = 0)) 1 ∧ IsLeast (ratesInBits (· ≤ 0)) 1 := by
  have e := isLeast_exact_bits 0 (by norm_num) (by norm_num)
  have b := isLeast_budget_bits 0 (by norm_num) (by norm_num)
  simpa only [Real.binEntropy_zero, bits_zero, sub_zero, if_pos (by norm_num : (0 : ℝ) ≤ 1 / 2)]
    using And.intro e b

/-- A mismatch probability of one half allows zero bits in both problems. -/
example : IsLeast (ratesInBits (· = 1 / 2)) 0 ∧ IsLeast (ratesInBits (· ≤ 1 / 2)) 0 := by
  have e := isLeast_exact_bits (1 / 2) (by norm_num) (by norm_num)
  have b := isLeast_budget_bits (1 / 2) (by norm_num) (by norm_num)
  have hhalf : Real.binEntropy (1 / 2) = Real.log 2 := by
    rw [one_div, Real.binEntropy_two_inv]
  simpa only [hhalf, if_pos le_rfl, show natsToBits (Real.log 2) = 1 from div_self log_two_pos.ne',
    sub_self] using And.intro e b

/-- Exact mismatch one costs one bit, and a budget of one costs zero. -/
example : IsLeast (ratesInBits (· = 1)) 1 ∧ IsLeast (ratesInBits (· ≤ 1)) 0 := by
  have e := isLeast_exact_bits 1 (by norm_num) (by norm_num)
  have b := isLeast_budget_bits 1 (by norm_num) (by norm_num)
  simpa only [Real.binEntropy_one, bits_zero, sub_zero, if_neg (by norm_num : ¬ (1 : ℝ) ≤ 1 / 2)]
    using And.intro e b

/-- The two minima already differ strictly at the interior distortion three quarters. -/
example : ∃ r : ℝ, 0 < r ∧ IsLeast (ratesInBits (· = 3 / 4)) r ∧
    IsLeast (ratesInBits (· ≤ 3 / 4)) 0 := by
  refine ⟨_, ?_, isLeast_exact_bits (3 / 4) (by norm_num) (by norm_num), ?_⟩
  · apply sub_pos.mpr
    change Real.binEntropy (3 / 4) / Real.log 2 < 1
    exact (div_lt_one log_two_pos).mpr (Real.binEntropy_lt_log_two.mpr (by norm_num))
  · simpa only [if_neg (by norm_num : ¬ (3 / 4 : ℝ) ≤ 1 / 2)] using
      isLeast_budget_bits (3 / 4) (by norm_num) (by norm_num)

end

end LeanInfoTheory.Examples.FairBitFidelity
