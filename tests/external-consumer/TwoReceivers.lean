/-
Copyright © 2026 ECOLE POLYTECHNIQUE FEDERALE DE LAUSANNE (EPFL),
Switzerland, Mathematics of Information Laboratory (MIL).
All rights reserved.

Licensed under the Apache License, Version 2.0.
See the LICENSE file for details.

Author: Serhat Emre Coban
-/

import LeanInfoTheory.Shannon.LossySourceCoding

namespace TwoReceivers

open LeanInfoTheory.Shannon
open scoped NNReal

private def hamming (x y : Bool) : ℝ≥0 := if x = y then 0 else 1

private theorem flip_loss (b : Bool) : hamming b (!b) = 1 := by
  cases b <;> rfl

/-- The same source is reconstructed faithfully by one receiver and bitwise flipped
by the other. At positive blocklength their expected per-symbol losses are 0 and 1. -/
theorem receiver_means {n : ℕ} (hn : 0 < n) (p : PMF (Fin n → Bool)) :
    meanDistortion (p.map (fun s => (s, s))) (blockDistortion hamming) = 0 ∧
    meanDistortion (p.map (fun s => (s, fun i => !(s i)))) (blockDistortion hamming) = 1 := by
  classical
  constructor
  · rw [meanDistortion_map]
    simp [blockDistortion, hamming]
  · have hflip (s : Fin n → Bool) :
        blockDistortion hamming s (fun i => !(s i)) = 1 := by
      simp only [blockDistortion, flip_loss, Finset.sum_const, Finset.card_univ,
        Fintype.card_fin, nsmul_eq_mul, mul_one]
      exact div_self (Nat.cast_ne_zero.mpr hn.ne')
    rw [meanDistortion_map]
    simpa only [hflip, NNReal.coe_one, mul_one] using p.sum_toReal

end TwoReceivers
