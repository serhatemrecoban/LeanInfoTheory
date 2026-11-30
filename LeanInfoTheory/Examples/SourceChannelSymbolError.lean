/-
Copyright © 2026 ECOLE POLYTECHNIQUE FEDERALE DE LAUSANNE (EPFL),
Switzerland, Mathematics of Information Laboratory (MIL).
All rights reserved.

Licensed under the Apache License, Version 2.0.
See the LICENSE file for details.

Author: Serhat Emre Coban
-/

import LeanInfoTheory.Shannon.SourceChannelSymbolError
import LeanInfoTheory.Shannon.StandardChannelCapacity

/-!
# Symbol error at the boundary of source–channel separation

The fair bit and the noiseless binary channel have equal entropy and capacity.
A decoder that flips the first bit exhibits the difference between block error
and error frequency in Shannon's Theorem 11. The example follows the
transmission question formalized in Shannon1948Lean, SC06 and SC08.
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
example (p : PMF Bool) {n : ℕ} (hn : 0 < n) :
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

end

end LeanInfoTheory.Examples.SourceChannelSymbolError
