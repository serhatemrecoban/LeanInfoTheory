/-
Copyright © 2026 ECOLE POLYTECHNIQUE FEDERALE DE LAUSANNE (EPFL),
Switzerland, Mathematics of Information Laboratory (MIL).
All rights reserved.

Licensed under the Apache License, Version 2.0.
See the LICENSE file for details.

Author: Serhat Emre Coban
-/

import LeanInfoTheory.Shannon.SourceChannelSymbolConverse
import LeanInfoTheory.Shannon.StandardChannelCapacity

/-!
# Symbol errors and channel-output equivocation

Two independent fair bits are sent over a channel with a single possible output.
Reconstructing the word `00` gives mean symbol error one half and block error three quarters.
The examples also check singleton and sparse sources, the empty word,
positive equality, and the error floor above capacity.
-/

namespace LeanInfoTheory.Examples.SourceChannelSymbolConverse

open LeanInfoTheory.Shannon

noncomputable section

private abbrev fair := PMF.uniformOfFintype Bool
private abbrev fixed (_ : Bool) : PMF Unit := PMF.pure ()
private abbrev encode {n : ℕ} (_ : Fin n → Bool) : Fin n → Bool := fun _ => false
private abbrev decode {n : ℕ} (_ : Fin n → Unit) : Fin n → Bool := fun _ => false
private abbrev Word := Fin 2 → Bool
private abbrev Out := Fin 2 → Unit
private abbrev joint := PMF.channelJoint (PMF.iid fair 2)
  (fun s => PMF.memorylessChannel fixed 2 (encode s))

private theorem joint_atom (s : Word) (y : Out) : (joint (s, y)).toReal = 1 / 4 := by
  rw [PMF.channelJoint_apply, ENNReal.toReal_mul]
  change (PMF.finiteProduct (fun _ : Fin 2 => fair) s).toReal *
    (PMF.productChannel (fun _ : Fin 2 => fixed) (encode s) y).toReal = _
  rw [PMF.finiteProduct_apply, PMF.productChannel_apply]
  norm_num [Fin.prod_univ_two, fair, PMF.uniformOfFintype_apply, PMF.pure_apply,
    ENNReal.toReal_mul]

private theorem sum_words (f : Word → ℝ) :
    (∑ s, f s) = ∑ a : Bool, ∑ b : Bool, f ![a, b] := by
  rw [← (finTwoArrowEquiv Bool).symm.sum_comp f, Fintype.sum_prod_type]
  rfl

private theorem distance (a b : Bool) :
    hammingDist (fun _ : Fin 2 => false) ![a, b] =
      (if a then 1 else 0) + (if b then 1 else 0) := by
  cases a <;> cases b <;> decide

private theorem symbol_error :
    sourceChannelSymbolErrorFraction fair fixed 2 encode decode = 1 / 2 := by
  classical
  calc
    _ = ∑ z : Word × Out, (joint z).toReal * ((hammingDist (decode z.2) z.1 : ℝ) / 2) := by
      unfold sourceChannelSymbolErrorFraction
      congr!
    _ = _ := by
      rw [Fintype.sum_prod_type]
      simp only [Fintype.sum_unique, joint_atom]
      rw [sum_words]
      norm_num [Fintype.sum_bool, decode, distance]

private theorem differs (a b : Bool) :
    (fun _ : Fin 2 => false) ≠ ![a, b] ↔ a = true ∨ b = true := by
  cases a <;> cases b <;> decide

private theorem block_error :
    sourceChannelErrorProbability fair fixed 2 encode decode = 3 / 4 := by
  classical
  change decodingErrorProbability joint decode = _
  rw [decodingErrorProbability_eq_sum, Fintype.sum_prod_type]
  simp only [Fintype.sum_unique, joint_atom]
  rw [sum_words]
  norm_num [Fintype.sum_bool, differs]

private theorem equivocation :
    sourceChannelEquivocation fair fixed 2 encode / 2 = Real.log 2 := by
  have hlow := mul_entropy_sub_channelCapacity_le_sourceChannelEquivocation fair fixed 2 encode
  have hhigh := condEntropy_le_entropy_fstMarginal joint
  change sourceChannelEquivocation fair fixed 2 encode ≤ entropy (joint.map Prod.fst) at hhigh
  rw [PMF.channelJoint_map_fst, entropy_iid] at hhigh
  rw [show channelCapacity fixed = 0 from channelCapacity_const (A := Bool) (PMF.pure ())] at hlow
  norm_num only [entropy_uniformOfFintype, Fintype.card_bool, Nat.cast_ofNat, sub_zero]
    at hlow hhigh
  linarith

/-- A decoder always returning `00` gives one half symbol error, three quarters
block error, and one bit of source uncertainty per channel use. -/
example : sourceChannelSymbolErrorFraction fair fixed 2 encode decode = 1 / 2 ∧
    sourceChannelErrorProbability fair fixed 2 encode decode = 3 / 4 ∧
    sourceChannelEquivocation fair fixed 2 encode / 2 = Real.log 2 :=
  ⟨symbol_error, block_error, equivocation⟩

/-- In this example substituting whole-block error into the binary Fano term
gives a value strictly below the actual equivocation per symbol. -/
example : Real.qaryEntropy (Fintype.card Bool)
      (sourceChannelErrorProbability fair fixed 2 encode decode) <
    sourceChannelEquivocation fair fixed 2 encode / 2 := by
  rw [Fintype.card_bool, Real.qaryEntropy_two, block_error, equivocation]
  exact Real.binEntropy_lt_log_two.mpr (by norm_num)

/-- The coordinate Fano bound applies to the expected fraction of errors
under the same code and source/output law. -/
example : sourceChannelEquivocation fair fixed 2 encode / 2 ≤ Real.binEntropy
    (sourceChannelSymbolErrorFraction fair fixed 2 encode decode) := by
  simpa only [Fintype.card_bool, Real.qaryEntropy_two, Nat.cast_ofNat] using
    sourceChannelEquivocation_div_le_qaryEntropy_symbolErrorFraction fair fixed 2 encode decode
      (by decide)

/-- A fair bit on the constant channel has a single positive lower bound on
symbol error, valid for all positive lengths and all codes. -/
example : ∃ η : ℝ, 0 < η ∧ ∀ n : ℕ, 0 < n →
    ∀ (E : (Fin n → Bool) → (Fin n → Bool)) (D : (Fin n → Unit) → (Fin n → Bool)),
      η ≤ sourceChannelSymbolErrorFraction fair fixed n E D := by
  apply exists_pos_le_sourceChannelSymbolErrorFraction_of_channelCapacity_lt_entropy
  rw [show channelCapacity fixed = 0 from channelCapacity_const (A := Bool) (PMF.pure ()),
    entropy_uniformOfFintype, Fintype.card_bool, Nat.cast_ofNat]
  exact Real.log_pos (by norm_num)

namespace Boundary

open LeanInfoTheory.Shannon Filter
open scoped BigOperators

/-- At length zero the channel-output equivocation and the symbol error are both zero. -/
example {S X Y : Type*} [Fintype S] [Fintype Y]
    (p : PMF S) (W : X → PMF Y)
    (E : (Fin 0 → S) → Fin 0 → X) (D : (Fin 0 → Y) → Fin 0 → S) :
    sourceChannelEquivocation p W 0 E = 0 ∧ sourceChannelSymbolErrorFraction p W 0 E D = 0 := by
  let J := PMF.channelJoint (PMF.iid p 0) (fun s => PMF.memorylessChannel W 0 (E s))
  have hb := condEntropy_le_entropy_fstMarginal J
  change condEntropy J ≤ entropy (J.map Prod.fst) at hb
  have h0 : condEntropy J ≤ 0 := by
    simpa only [J, PMF.channelJoint_map_fst, entropy_iid, Nat.cast_zero, zero_mul] using hb
  exact ⟨h0.antisymm (condEntropy_nonneg J), sourceChannelSymbolErrorFraction_zero_length p W E D⟩

/-- Every coordinate reconstruction of a singleton source is correct, and the
q-ary converse yields zero equivocation per source symbol. -/
example {X Y : Type*} [Fintype Y] (p : PMF Unit) (W : X → PMF Y) (n : ℕ)
    (E : (Fin n → Unit) → Fin n → X) (D : (Fin n → Y) → Fin n → Unit) (hn : 0 < n) :
    sourceChannelSymbolErrorFraction p W n E D = 0 ∧ sourceChannelEquivocation p W n E / n = 0 := by
  classical
  have he : sourceChannelSymbolErrorFraction p W n E D = 0 := by
    have hunit (a b : Unit) : a ≠ b ↔ False := ⟨fun h => h (Subsingleton.elim a b), False.elim⟩
    simp [sourceChannelSymbolErrorFraction_eq_sum_div, decodingErrorProbabilityOf_eq_toOuterMeasure,
      hunit]
  have hb := sourceChannelEquivocation_div_le_qaryEntropy_symbolErrorFraction p W n E D hn
  rw [he, Real.qaryEntropy_zero] at hb
  exact ⟨he, hb.antisymm (div_nonneg (condEntropy_nonneg _) (Nat.cast_nonneg n))⟩

private abbrev sparsePrior := (PMF.uniformOfFintype Bool).map (some : Bool → Option Bool)

/-- A third symbol of probability zero contributes nothing to the one-bit capacity
requirement for reliable symbol reconstruction. -/
example {X Y : Type*} [Fintype X] [Nonempty X] [Fintype Y] (W : X → PMF Y)
    (E : ∀ n : ℕ, (Fin n → Option Bool) → Fin n → X)
    (D : ∀ n : ℕ, (Fin n → Y) → Fin n → Option Bool)
    (he : Tendsto (fun n => sourceChannelSymbolErrorFraction sparsePrior W n (E n) (D n))
      atTop (nhds 0)) :
    sparsePrior none = 0 ∧ Real.log 2 ≤ channelCapacity W := by
  refine ⟨by simp [sparsePrior, PMF.map_apply], ?_⟩
  have h := entropy_le_channelCapacity_of_tendsto_symbolErrorFraction sparsePrior W E D he
  rwa [entropy_map_injective _ (Option.some_injective Bool), entropy_uniformOfFintype,
    Fintype.card_bool, Nat.cast_ofNat] at h

/-- At positive equality the same code family has vanishing symbol error and
vanishing equivocation per source symbol. -/
example :
    let p := PMF.uniformOfFintype Bool
    let W := PMF.deterministicChannel (id : Bool → Bool)
    ∃ E D : ∀ n : ℕ, (Fin n → Bool) → Fin n → Bool,
      Tendsto (fun n => sourceChannelSymbolErrorFraction p W n (E n) (D n)) atTop (nhds 0) ∧
      Tendsto (fun n => sourceChannelEquivocation p W n (E n) / n) atTop (nhds 0) := by
  intro p W
  have hEq : entropy p = channelCapacity W := by
    rw [entropy_uniformOfFintype, channelCapacity_deterministicChannel_id]
  obtain ⟨E, D, he⟩ := (exists_sourceChannelCode_tendsto_symbolErrorFraction_zero_iff p W).2 hEq.le
  exact ⟨E, D, he, tendsto_sourceChannelEquivocation_div_of_tendsto_symbolErrorFraction p W E D he⟩

end Boundary

end

end LeanInfoTheory.Examples.SourceChannelSymbolConverse
