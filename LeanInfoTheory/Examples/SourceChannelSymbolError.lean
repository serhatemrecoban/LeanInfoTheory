/-
Copyright © 2026 ECOLE POLYTECHNIQUE FEDERALE DE LAUSANNE (EPFL),
Switzerland, Mathematics of Information Laboratory (MIL).
All rights reserved.

Licensed under the Apache License, Version 2.0.
See the LICENSE file for details.

Author: Serhat Emre Coban
-/

import LeanInfoTheory.Shannon.SourceChannelSymbolError
import LeanInfoTheory.Shannon.SourceChannelDistortion
import LeanInfoTheory.Shannon.SourceChannelSymbolConverse
import LeanInfoTheory.Shannon.StandardChannelCapacity

/-!
# Symbol error at the boundary of source–channel separation

The fair bit and the noiseless binary channel have equal entropy and capacity.
A decoder that flips the first bit exhibits the difference between block error
and error frequency in Shannon's Theorem 11. The example follows the
transmission question formalized in Shannon1948Lean, SC06 and SC08. A noisy
one-letter channel tests the change in Hamming loss after a complement decoder.
-/

namespace LeanInfoTheory.Examples.SourceChannelSymbolError

open LeanInfoTheory.Shannon Filter
open scoped BigOperators

noncomputable section

private abbrev fairBit := PMF.uniformOfFintype Bool
private abbrev noiseless (A : Type*) := PMF.deterministicChannel (id : A → A)

private theorem fair_at_capacity : entropy fairBit = channelCapacity (noiseless Bool) := by
  rw [entropy_uniformOfFintype, channelCapacity_deterministicChannel_id]

/-- One pair of families meets every positive tolerance at positive capacity. -/
example :
    ∃ (E D : ∀ n : ℕ, (Fin n → Bool) → (Fin n → Bool)), ∀ ε : ℝ, 0 < ε →
      ∀ᶠ n in atTop,
        sourceChannelSymbolErrorFraction fairBit (noiseless Bool) n (E n) (D n) < ε := by
  obtain ⟨E, D, h⟩ :=
    exists_sourceChannelCode_tendsto_symbolErrorFraction_zero_of_entropy_eq_channelCapacity
      fairBit (noiseless Bool) fair_at_capacity
  exact ⟨E, D, fun _ hε => h.eventually (gt_mem_nhds hε)⟩

private abbrev blind : Bool → PMF Bool := fun _ => PMF.pure true

/-- The constant channel and pure source also satisfy the endpoint hypothesis. -/
example :
    ∃ (E D : ∀ n : ℕ, (Fin n → Bool) → (Fin n → Bool)), ∀ ε : ℝ, 0 < ε →
      ∀ᶠ n in atTop, sourceChannelSymbolErrorFraction (PMF.pure false) blind n (E n) (D n) < ε := by
  have hzero : entropy (PMF.pure false) = channelCapacity blind := by
    rw [entropy_pure, channelCapacity_const]
  obtain ⟨E, D, h⟩ :=
    exists_sourceChannelCode_tendsto_symbolErrorFraction_zero_of_entropy_le_channelCapacity
      (PMF.pure false) blind hzero.le
  exact ⟨E, D, fun _ hε => h.eventually (gt_mem_nhds hε)⟩

/-- Always reconstructing the supported symbol gives exact recovery at every length. -/
example (n : ℕ) :
    sourceChannelSymbolErrorFraction (PMF.pure false) blind n id (fun _ _ => false) = 0 := by
  classical
  have hp : PMF.iid (PMF.pure false) n = PMF.pure (fun _ : Fin n => false) :=
    PMF.finiteProduct_pure _
  unfold sourceChannelSymbolErrorFraction
  apply Finset.sum_eq_zero
  rintro ⟨s, y⟩ _
  by_cases hs : s = fun _ => false
  · subst s
    simp
  · simp [hp, PMF.channelJoint_apply, PMF.pure_apply, hs]

private abbrev sparse := fairBit.map (some : Bool → Option Bool)

example : sparse none = 0 := by simp [sparse, PMF.map_apply]

private theorem sparse_lt_capacity :
    entropy sparse < channelCapacity (noiseless (Option Bool)) := by
  rw [show entropy sparse = entropy fairBit from
    entropy_map_injective fairBit (Option.some_injective _),
    entropy_uniformOfFintype, channelCapacity_deterministicChannel_id]
  apply Real.log_lt_log <;> norm_num

/-- One strict-rate code family controls both errors for a ternary source
with two equiprobable symbols and one impossible symbol. -/
example :
    ∃ (E D : ∀ n : ℕ, (Fin n → Option Bool) → (Fin n → Option Bool)), ∀ ε : ℝ, 0 < ε →
      ∀ᶠ n in atTop,
        sourceChannelErrorProbability sparse (noiseless (Option Bool)) n (E n) (D n) < ε ∧
        sourceChannelSymbolErrorFraction sparse (noiseless (Option Bool)) n (E n) (D n) < ε := by
  obtain ⟨E, D, h⟩ := exists_sourceChannelCode_tendsto_errorProbability_zero
    sparse (noiseless (Option Bool)) sparse_lt_capacity
  refine ⟨E, D, fun ε hε => ?_⟩
  filter_upwards [h.eventually (gt_mem_nhds hε)] with n hn
  exact ⟨hn, (sourceChannelSymbolErrorFraction_le_errorProbability _ _ _ _ _).trans_lt hn⟩

example (p : PMF Bool) (W : ℕ → PMF Bool) (E : (Fin 0 → Bool) → (Fin 0 → ℕ))
    (D : (Fin 0 → Bool) → (Fin 0 → Bool)) :
    sourceChannelSymbolErrorFraction p W 0 E D = 0 :=
  sourceChannelSymbolErrorFraction_zero_length p W E D

/-- A positive transmission length can still protect an empty prefix. -/
example (p : PMF Bool) (D : (Fin 1 → Bool) → (Fin 0 → Bool)) :
    sourceChannelPrefixErrorProbability p (noiseless Bool) (Nat.zero_le 1) id D = 0 :=
  sourceChannelPrefixErrorProbability_zero p (noiseless Bool) 1 id D

/-- A zero-entropy source can use the strict-margin prefix family on a channel
of positive capacity. The decoder recovers a prefix of length ⌊n/2⌋. -/
example :
    ∃ (E : ∀ n : ℕ, (Fin n → Bool) → Fin n → Bool)
      (D : ∀ n : ℕ, (Fin n → Bool) → Fin ⌊(1 / 2 : ℝ) * n⌋₊ → Bool),
      Tendsto (fun n => sourceChannelPrefixErrorProbability (PMF.pure false) (noiseless Bool)
        (Nat.floor_le_of_le
          (mul_le_of_le_one_left (Nat.cast_nonneg n) (by norm_num : (1 / 2 : ℝ) ≤ 1)))
        (E n) (D n)) atTop (nhds 0) := by
  apply exists_sourceChannelCode_tendsto_prefixErrorProbability_zero
    (PMF.pure false) (noiseless Bool) (1 / 2) (by norm_num) (by norm_num)
  rw [entropy_pure, mul_zero, channelCapacity_deterministicChannel_id]
  apply Real.log_pos
  norm_num

private abbrev Word (n : ℕ) := Fin n → Bool

private def flipFirst {n : ℕ} (hn : 0 < n) (s : Word n) : Word n :=
  fun i => if i = ⟨0, hn⟩ then !(s i) else s i

private theorem first_distance {n : ℕ} (hn : 0 < n) (s : Word n) :
    hammingDist (flipFirst hn s) s = 1 := by
  have mismatches : Finset.univ.filter (fun i => flipFirst hn s i ≠ s i) = {⟨0, hn⟩} := by
    ext i
    by_cases h : i = ⟨0, hn⟩ <;> simp [flipFirst, h]
  rw [hammingDist, mismatches, Finset.card_singleton]

private theorem expectation_noiseless (p : PMF Bool) (n : ℕ) (g : Word n → Word n → ℝ) :
    ∑ z : Word n × Word n, ((PMF.channelJoint (PMF.iid p n)
        (PMF.memorylessChannel (noiseless Bool) n)) z).toReal * g z.1 z.2 =
      ∑ s, (PMF.iid p n s).toReal * g s s := by
  classical
  have rows : PMF.memorylessChannel (noiseless Bool) n = PMF.pure :=
    PMF.productChannel_deterministicChannel (fun _ : Fin n => id (α := Bool))
  rw [Fintype.sum_prod_type, rows]
  apply Finset.sum_congr rfl
  intro s _
  simp [PMF.channelJoint_apply, PMF.pure_apply, apply_ite, ite_mul]

/-- On every nonempty block, this decoder loses exactly one symbol and fails
whole-block reconstruction with probability one, for any binary source law. -/
private theorem first_errors (p : PMF Bool) {n : ℕ} (hn : 0 < n) :
    sourceChannelSymbolErrorFraction p (noiseless Bool) n id (flipFirst hn) = 1 / (n : ℝ) ∧
      sourceChannelErrorProbability p (noiseless Bool) n id (flipFirst hn) = 1 := by
  classical
  constructor
  · calc
      _ = ∑ s, (PMF.iid p n s).toReal * ((hammingDist (flipFirst hn s) s : ℝ) / n) := by
        unfold sourceChannelSymbolErrorFraction
        convert! expectation_noiseless p n (fun s y => (hammingDist (flipFirst hn y) s : ℝ) / n)
          using 1
        congr!
      _ = _ := by
        simp only [first_distance, Nat.cast_one, ← Finset.sum_mul, PMF.sum_toReal, one_mul]
  · let g (s y : Word n) : ℝ := if flipFirst hn y ≠ s then 1 else 0
    have mis (s : Word n) : flipFirst hn s ≠ s :=
      hammingDist_ne_zero.mp (by rw [first_distance]; decide)
    rw [sourceChannelErrorProbability, decodingErrorProbability_eq_sum]
    calc
      _ = ∑ z : Word n × Word n, ((PMF.channelJoint (PMF.iid p n)
          (PMF.memorylessChannel (noiseless Bool) n)) z).toReal * g z.1 z.2 := by
        apply Finset.sum_congr rfl
        intro z _
        by_cases h : flipFirst hn z.2 = z.1 <;> simp [h, g]
      _ = ∑ s, (PMF.iid p n s).toReal * g s s := expectation_noiseless p n g
      _ = 1 := by simp [g, mis, PMF.sum_toReal]

/-! ### Hamming distortion on the reconstructed word -/

open scoped NNReal

open Classical in
example {S X Y : Type*} [Fintype S] [Fintype Y] (p : PMF S) (W : X → PMF Y)
    {n : ℕ} (hn : 0 < n) (E : (Fin n → S) → (Fin n → X)) (D : (Fin n → Y) → (Fin n → S)) :
    let J := PMF.channelJoint (PMF.iid p n) (fun s => PMF.memorylessChannel W n (E s))
    meanDistortion (J.map (fun u => (u.1, D u.2)))
        (blockDistortion (fun a b : S => if a = b then 0 else 1)) =
      (∑ i : Fin n, decodingErrorProbabilityOf J (fun u => u.1 i) Prod.snd (fun y => D y i)) / n :=
  (meanDistortion_eq_sourceChannelSymbolErrorFraction p W hn E D).trans
    (sourceChannelSymbolErrorFraction_eq_sum_div p W n E D)

private abbrev bitLoss (a b : Bool) : ℝ≥0 := if a = b then 0 else 1

private theorem first_loss {n : ℕ} (hn : 0 < n) (s : Word n) :
    (blockDistortion bitLoss s (flipFirst hn s) : ℝ) = 1 / n := by
  have h (i : Fin n) :
      bitLoss (s i) (flipFirst hn s i) = if i = ⟨0, hn⟩ then 1 else 0 := by
    by_cases hi : i = ⟨0, hn⟩
    · subst i
      cases hb : s ⟨0, hn⟩ <;> simp [bitLoss, flipFirst, hb]
    · simp [bitLoss, flipFirst, hi]
  simp [blockDistortion, h]

private abbrev firstJoint (p : PMF Bool) {n : ℕ} (hn : 0 < n) :=
  (PMF.channelJoint (PMF.iid p n) (PMF.memorylessChannel (noiseless Bool) n)).map
    (fun u => (u.1, flipFirst hn u.2))

private theorem firstJoint_eq_map (p : PMF Bool) {n : ℕ} (hn : 0 < n) :
    firstJoint p hn = (PMF.iid p n).map (fun s => (s, flipFirst hn s)) := by
  have rows : PMF.memorylessChannel (noiseless Bool) n = PMF.deterministicChannel id :=
    PMF.productChannel_deterministicChannel (fun _ : Fin n => id (α := Bool))
  rw [firstJoint, rows, PMF.channelJoint_deterministicChannel, PMF.map_comp]
  rfl

private theorem first_excess (p : PMF Bool) {n : ℕ} (hn : 0 < n) (t : ℝ) :
    excessDistortionProbability (firstJoint p hn) (blockDistortion bitLoss) t =
      if t < 1 / (n : ℝ) then 1 else 0 := by
  classical
  have pre : (fun s : Word n => (s, flipFirst hn s)) ⁻¹'
      {u | t < (blockDistortion bitLoss u.1 u.2 : ℝ)} =
        if t < 1 / (n : ℝ) then Set.univ else ∅ := by
    ext s
    simp [first_loss]
  rw [firstJoint_eq_map, excessDistortionProbability, PMF.toOuterMeasure_map_apply, pre]
  split_ifs
  · rw [((PMF.iid p n).toOuterMeasure_apply_eq_one_iff _).2 (Set.subset_univ _),
      ENNReal.toReal_one]
  · simp

private theorem first_mean (p : PMF Bool) {n : ℕ} (hn : 0 < n) :
    meanDistortion (firstJoint p hn) (blockDistortion bitLoss) = 1 / (n : ℝ) := by
  rw [firstJoint_eq_map, meanDistortion_map]
  simp only [first_loss, ← Finset.sum_mul, PMF.sum_toReal, one_mul]

/-- One mismatch at positive length gives strict excess at zero and none at its actual loss. -/
example (p : PMF Bool) {n : ℕ} (hn : 0 < n) :
    let H := firstJoint p hn
    let L := blockDistortion (n := n) bitLoss
    meanDistortion H L = 1 / (n : ℝ) ∧ excessDistortionProbability H L 0 = 1 ∧
      excessDistortionProbability H L (1 / n) = 0 ∧
      sourceChannelErrorProbability p (noiseless Bool) n id (flipFirst hn) = 1 := by
  have hn' : (0 : ℝ) < n := Nat.cast_pos.mpr hn
  exact ⟨first_mean p hn, by simp [first_excess, hn'], by simp [first_excess],
    (first_errors p hn).2⟩

example (p : PMF Bool) :
    meanDistortion (firstJoint p (by decide : 0 < 2)) (blockDistortion bitLoss) = 1 / 2 ∧
      sourceChannelErrorProbability p (noiseless Bool) 2 id (flipFirst (by decide)) = 1 :=
  ⟨first_mean p (by decide), (first_errors p (by decide)).2⟩

/-! ### A noisy one-letter channel with a complement decoder -/

private def quarterOutput : PMF Bool :=
  PMF.ofFintype (fun b => ENNReal.ofReal (if b then (1 / 4 : ℝ) else 3 / 4)) (by
    rw [Fintype.sum_bool, ← ENNReal.ofReal_add (by norm_num) (by norm_num)]
    norm_num)

-- The encoder is the identity and both inputs have the same noisy channel row.
private def noisyReceived : PMF (Word 1 × Word 1) :=
  PMF.channelJoint (PMF.iid (PMF.pure false) 1)
    (PMF.memorylessChannel (fun _ : Bool => quarterOutput) 1)

private theorem noisyReceived_eq_map :
    noisyReceived =
      quarterOutput.map (fun b => ((fun _ : Fin 1 => false), fun _ : Fin 1 => b)) := by
  have hsource : PMF.iid (PMF.pure false) 1 = PMF.pure (fun _ : Fin 1 => false) :=
    PMF.finiteProduct_pure _
  have heval : (PMF.iid quarterOutput 1).map (fun w => w 0) = quarterOutput :=
    PMF.finiteProduct_map_eval (fun _ : Fin 1 => quarterOutput) 0
  have hrestore : ((fun (b : Bool) (_ : Fin 1) => b) ∘ fun w : Word 1 => w 0) = id := by
    funext w i
    exact congrArg w (Subsingleton.elim 0 i)
  have hword := congrArg (fun q : PMF Bool => q.map (fun b (_ : Fin 1) => b)) heval
  simp only [PMF.map_comp, hrestore, PMF.map_id] at hword
  rw [noisyReceived, hsource, PMF.channelJoint, PMF.pure_bind]
  change (PMF.iid quarterOutput 1).map (fun y => ((fun _ : Fin 1 => false), y)) = _
  simp only [hword, PMF.map_comp, Function.comp_def]

/-- One quarter of received bits differ from the source; complementing the received bit
makes three quarters of the reconstructions wrong. -/
example :
    let decoder (y : Word 1) : Word 1 := fun i => !(y i)
    let H := noisyReceived.map fun u => (u.1, decoder u.2)
    let loss := blockDistortion (n := 1) (fun x z : Bool => if x = z then (0 : ℝ≥0) else 1)
    (noisyReceived.toOuterMeasure {u | u.1 0 ≠ u.2 0}).toReal = 1 / 4 ∧
      meanDistortion H loss = 3 / 4 ∧ excessDistortionProbability H loss (1 / 2) = 3 / 4 := by
  classical
  dsimp only
  simp only [noisyReceived_eq_map, PMF.map_comp, meanDistortion_map, excessDistortionProbability,
    PMF.toOuterMeasure_map_apply, PMF.toOuterMeasure_toReal_eq_sum]
  norm_num [Fintype.sum_bool, Set.indicator_apply, Function.comp_def, blockDistortion,
    quarterOutput, PMF.ofFintype_apply]

end

end LeanInfoTheory.Examples.SourceChannelSymbolError
