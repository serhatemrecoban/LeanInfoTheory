/-
Copyright © 2026 ECOLE POLYTECHNIQUE FEDERALE DE LAUSANNE (EPFL),
Switzerland, Mathematics of Information Laboratory (MIL).
All rights reserved.

Licensed under the Apache License, Version 2.0.
See the LICENSE file for details.

Author: Serhat Emre Coban
-/

import LeanInfoTheory.Shannon.LossySourceCoding
import LeanInfoTheory.Shannon.SourceChannelSymbolError

/-!
# Hamming distortion after source–channel decoding

The received word and the reconstructed word may differ. Pushing the source/received
joint law through the decoder gives the source/reconstruction law for mean distortion.
-/

namespace LeanInfoTheory.Shannon

open scoped BigOperators NNReal

universe u v w

open Classical in
/-- At positive length, mean Hamming distortion of the decoded reconstruction equals the
expected fraction of symbol errors under the source and memoryless channel. -/
theorem meanDistortion_eq_sourceChannelSymbolErrorFraction
    {S : Type u} {X : Type v} {Y : Type w} [Fintype S] [Fintype Y]
    (p : PMF S) (W : X → PMF Y) {n : ℕ} (hn : 0 < n)
    (E : (Fin n → S) → (Fin n → X)) (D : (Fin n → Y) → (Fin n → S)) :
    meanDistortion
      ((PMF.channelJoint (PMF.iid p n) (fun s => PMF.memorylessChannel W n (E s))).map
        (fun u => (u.1, D u.2)))
      (blockDistortion (fun a b : S => if a = b then 0 else 1)) =
      sourceChannelSymbolErrorFraction p W n E D := by
  have hammingAverage (s z : Fin n → S) :
      (blockDistortion (fun a b : S => if a = b then 0 else 1) s z : ℝ) =
        (hammingDist z s : ℝ) / n := by
    rw [blockDistortion, NNReal.coe_div, NNReal.coe_natCast,
      div_left_inj' (Nat.cast_ne_zero.mpr hn.ne'), NNReal.coe_sum, hammingDist,
      Finset.natCast_card_filter]
    apply Finset.sum_congr rfl
    intro i _
    by_cases h : s i = z i
    · simp [h]
    · simp [h, Ne.symm h]
  simp only [meanDistortion_map, hammingAverage, sourceChannelSymbolErrorFraction]

end LeanInfoTheory.Shannon
