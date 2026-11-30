/-
Copyright © 2026 ECOLE POLYTECHNIQUE FEDERALE DE LAUSANNE (EPFL),
Switzerland, Mathematics of Information Laboratory (MIL).
All rights reserved.

Licensed under the Apache License, Version 2.0.
See the LICENSE file for details.

Author: Serhat Emre Coban
-/

import LeanInfoTheory.Shannon.SourceChannelPrefix
import LeanInfoTheory.Shannon.SourceChannelSeparation
import LeanInfoTheory.Probability.TotalVariation
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Data.Fintype.Lattice
import Mathlib.InformationTheory.Hamming

/-!
# Symbol error for source–channel codes

Expected normalized Hamming distance measures the fraction of source symbols
reconstructed incorrectly after transmission over a memoryless channel.
Shannon's frequency-of-errors criterion (corrected 1948 paper, §27) is used
in the finite memoryless case study of Coban, `Shannon1948Lean`, SC06.
For the equality case of §13, Theorem 11, SC08 uses prefix recovery and
per-length minimizers. Here the public prefix theorem supplies the candidate
codes. A strict entropy–capacity gap also gives vanishing whole-block error.
-/

namespace LeanInfoTheory.Shannon

open Filter
open scoped BigOperators

section Metric

universe u v w

variable {S : Type u} {X : Type v} {Y : Type w} [Fintype S] [Fintype Y]

/-- Expected fraction of incorrectly reconstructed symbols under the iid
source and memoryless channel. The empty word has loss zero. -/
noncomputable def sourceChannelSymbolErrorFraction (p : PMF S) (W : X → PMF Y) (n : ℕ)
    (E : (Fin n → S) → (Fin n → X)) (D : (Fin n → Y) → (Fin n → S)) : ℝ := by
  classical
  let J := PMF.channelJoint (PMF.iid p n) (fun s => PMF.memorylessChannel W n (E s))
  exact ∑ z : (Fin n → S) × (Fin n → Y), (J z).toReal * ((hammingDist (D z.2) z.1 : ℝ) / n)

/-- At block length zero, the expected symbol-error fraction is zero for every code. -/
theorem sourceChannelSymbolErrorFraction_zero_length (p : PMF S) (W : X → PMF Y)
    (E : (Fin 0 → S) → (Fin 0 → X)) (D : (Fin 0 → Y) → (Fin 0 → S)) :
    sourceChannelSymbolErrorFraction p W 0 E D = 0 := by
  simp [sourceChannelSymbolErrorFraction]

/-- The expected fraction of symbol errors is nonnegative at every block length. -/
theorem sourceChannelSymbolErrorFraction_nonneg (p : PMF S) (W : X → PMF Y) (n : ℕ)
    (E : (Fin n → S) → (Fin n → X)) (D : (Fin n → Y) → (Fin n → S)) :
    0 ≤ sourceChannelSymbolErrorFraction p W n E D := by
  classical
  unfold sourceChannelSymbolErrorFraction
  exact Finset.sum_nonneg fun z _ => mul_nonneg ENNReal.toReal_nonneg
    (div_nonneg (Nat.cast_nonneg _) (Nat.cast_nonneg _))

/-- For each code, the expected fraction of symbol errors is at most the
probability of reconstructing the whole block incorrectly. -/
theorem sourceChannelSymbolErrorFraction_le_errorProbability (p : PMF S) (W : X → PMF Y) (n : ℕ)
    (E : (Fin n → S) → (Fin n → X)) (D : (Fin n → Y) → (Fin n → S)) :
    sourceChannelSymbolErrorFraction p W n E D ≤ sourceChannelErrorProbability p W n E D := by
  classical
  change _ ≤ decodingErrorProbability
    (PMF.channelJoint (PMF.iid p n) (fun s => PMF.memorylessChannel W n (E s))) D
  rw [decodingErrorProbability_eq_sum]
  apply Finset.sum_le_sum
  intro z _
  by_cases he : D z.2 = z.1
  · simp [he]
  · rw [if_pos he]
    have hdist : hammingDist (D z.2) z.1 ≤ n := by
      simpa using (hammingDist_le_card_fintype (x := D z.2) (y := z.1))
    have hfrac : (hammingDist (D z.2) z.1 : ℝ) / n ≤ 1 :=
      div_le_one_of_le₀ (by exact_mod_cast hdist) (Nat.cast_nonneg _)
    simpa using mul_le_mul_of_nonneg_left hfrac
      ((PMF.channelJoint (PMF.iid p n) (fun s => PMF.memorylessChannel W n (E s))).toReal_nonneg z)

end Metric

-- The value map embeds the mismatching coordinates into the omitted interval.
open Classical in
private theorem hamming_le_of_prefix_eq {S : Type*} {m n : ℕ} (hm : m ≤ n)
    (u v : Fin n → S) (agree : ∀ i : Fin m, u (Fin.castLE hm i) = v (Fin.castLE hm i)) :
    hammingDist u v ≤ n - m := by
  rw [hammingDist, ← Nat.card_Ico m n]
  apply Finset.card_le_card_of_injOn Fin.val _ (fun _ _ _ _ h => Fin.ext h)
  intro i hi
  refine Finset.mem_Ico.mpr ⟨?_, i.isLt⟩
  by_contra! h
  exact (Finset.mem_filter.mp hi).2 (agree ⟨i, h⟩)

open Classical in
private theorem exists_padded_decoder {S B : Type*} [Fintype S] [Fintype B] {m n : ℕ}
    (q : PMF ((Fin n → S) × B)) (decodePrefix : B → Fin m → S) (fill : S)
    (hm : m ≤ n) (hn : 0 < n) :
    ∃ D : B → Fin n → S,
      (∑ z, (q z).toReal * ((hammingDist (D z.2) z.1 : ℝ) / n)) ≤
        1 - (m : ℝ) / n +
          decodingErrorProbabilityOf q (fun z i => z.1 (Fin.castLE hm i))
            Prod.snd decodePrefix := by
  let D (b : B) (i : Fin n) := if h : i.val < m then decodePrefix b ⟨i.val, h⟩ else fill
  refine ⟨D, ?_⟩
  let tail := 1 - (m : ℝ) / n
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have htail : 0 ≤ tail := sub_nonneg.mpr ((div_le_one hn').mpr (by exact_mod_cast hm))
  have total : ∑ z, (q z).toReal * tail = tail := by rw [← Finset.sum_mul, q.sum_toReal, one_mul]
  change _ ≤ tail + _
  rw [decodingErrorProbabilityOf_eq_toOuterMeasure, PMF.toOuterMeasure_toReal_eq_sum,
    ← total, ← Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  rintro ⟨s, b⟩ _
  by_cases ok : decodePrefix b = fun i => s (Fin.castLE hm i)
  · simp only [Set.indicator_apply, Set.mem_ofPred_eq, ok, ne_eq, not_true_eq_false,
      if_false, add_zero]
    apply mul_le_mul_of_nonneg_left _ (q.toReal_nonneg _)
    have hcount := hamming_le_of_prefix_eq hm (D b) s (fun i => by
      simpa [D, Fin.castLE, i.isLt] using congrFun ok i)
    have hcast : (hammingDist (D b) s : ℝ) ≤ n - m := by
      simpa only [Nat.cast_sub hm] using (Nat.cast_le (α := ℝ)).mpr hcount
    dsimp [tail]
    rw [← div_self hn'.ne', ← sub_div]
    exact div_le_div_of_nonneg_right hcast hn'.le
  · simp only [Set.indicator_apply, Set.mem_ofPred_eq, ok, ne_eq, not_false_eq_true, if_true]
    have hcount : (hammingDist (D b) s : ℝ) ≤ n := by
      exact_mod_cast (hammingDist_le_card_fintype (x := D b) (y := s)).trans_eq (Fintype.card_fin n)
    have hunit := mul_le_mul_of_nonneg_left ((div_le_one hn').mpr hcount) (q.toReal_nonneg (s, b))
    rw [mul_one] at hunit
    exact hunit.trans (le_add_of_nonneg_left (mul_nonneg (q.toReal_nonneg _) htail))

private theorem symbolError_pure_const {S X Y : Type*} [Fintype S] [Fintype Y]
    (s : S) (W : X → PMF Y) (n : ℕ) (E : (Fin n → S) → Fin n → X) :
    sourceChannelSymbolErrorFraction (PMF.pure s) W n E (fun _ _ => s) = 0 := by
  classical
  have iid : PMF.iid (PMF.pure s) n = PMF.pure (Function.const (Fin n) s) :=
    PMF.finiteProduct_pure _
  unfold sourceChannelSymbolErrorFraction
  apply Finset.sum_eq_zero
  rintro ⟨word, out⟩ _
  by_cases h : (Function.const (Fin n) s) = word
  · subst word
    change _ * ((hammingDist (Function.const (Fin n) s) (Function.const (Fin n) s) : ℝ) / n) = 0
    rw [hammingDist_self]
    simp
  · simp [PMF.channelJoint_apply, iid, PMF.pure_apply, Ne.symm h]

/-- At equality of source entropy and channel capacity, one deterministic family of codes
has vanishing expected fraction of incorrectly reconstructed symbols, with one channel
use per source symbol. The family is defined at every block length. -/
theorem exists_sourceChannelCode_tendsto_symbolErrorFraction_zero_of_entropy_eq_channelCapacity
    {S X Y : Type*} [Fintype S] [Fintype X] [Nonempty X] [Fintype Y]
    (p : PMF S) (W : X → PMF Y) (h : entropy p = channelCapacity W) :
    ∃ (E : ∀ n : ℕ, (Fin n → S) → Fin n → X) (D : ∀ n : ℕ, (Fin n → Y) → Fin n → S),
      Tendsto (fun n => sourceChannelSymbolErrorFraction p W n (E n) (D n)) atTop (nhds 0) := by
  classical
  rcases eq_or_lt_of_le (entropy_nonneg p) with hzero | hpos
  · obtain ⟨s, rfl⟩ := (entropy_eq_zero_iff p).mp hzero.symm
    refine ⟨fun _ _ _ => Classical.arbitrary X, fun _ _ _ => s, ?_⟩
    simpa only [symbolError_pure_const] using
      (tendsto_const_nhds (x := (0 : ℝ)) (f := atTop (α := ℕ)))
  let : Nonempty S := ⟨p.support_nonempty.choose⟩
  let Code (n : ℕ) := ((Fin n → S) → Fin n → X) × ((Fin n → Y) → Fin n → S)
  let error (n : ℕ) (c : Code n) := sourceChannelSymbolErrorFraction p W n c.1 c.2
  -- Each optimum is chosen before choosing a prefix fraction or an error tolerance.
  choose code optimal using fun n => Finite.exists_min (error n)
  refine ⟨fun n => (code n).1, fun n => (code n).2, tendsto_order.mpr ⟨?_, ?_⟩⟩
  · intro a ha
    exact Eventually.of_forall fun n => ha.trans_le (sourceChannelSymbolErrorFraction_nonneg ..)
  · intro ε hε
    obtain ⟨ρ, hlo, hhi⟩ := exists_between (max_lt (show (0 : ℝ) < 1 by norm_num)
      (show 1 - ε < 1 by linarith))
    have hρ := (le_max_left 0 (1 - ε)).trans_lt hlo
    have htail : 1 - ρ < ε := by linarith [le_max_right 0 (1 - ε)]
    have hmargin : ρ * entropy p < channelCapacity W := by
      rw [← h]
      exact mul_lt_of_lt_one_left hpos hhi
    obtain ⟨enc, pre, reliable⟩ :=
      exists_sourceChannelCode_tendsto_prefixErrorProbability_zero p W ρ hρ hhi hmargin
    let m (n : ℕ) := ⌊ρ * (n : ℝ)⌋₊
    have fits (n : ℕ) : m n ≤ n :=
      Nat.floor_le_of_le (mul_le_of_le_one_left (Nat.cast_nonneg n) hhi.le)
    have ratio : Tendsto (fun n : ℕ => (m n : ℝ) / n) atTop (nhds ρ) :=
      (tendsto_nat_floor_mul_div_atTop hρ.le).comp tendsto_natCast_atTop_atTop
    have close := ((tendsto_const_nhds (x := (1 : ℝ))).sub ratio).add reliable
    have eventual := close.eventually (gt_mem_nhds (show 1 - ρ + 0 < ε by simpa using htail))
    filter_upwards [eventually_gt_atTop (0 : ℕ), eventual] with n hn hbound
    let joint := PMF.channelJoint (PMF.iid p n) (fun s => PMF.memorylessChannel W n (enc n s))
    obtain ⟨D, bound⟩ := exists_padded_decoder joint (pre n) p.support_nonempty.choose (fits n) hn
    exact ((optimal n (enc n, D)).trans bound).trans_lt hbound

/-- An iid source at or below the capacity of a finite memoryless channel admits one
deterministic code family whose expected normalized Hamming error tends to zero. -/
theorem exists_sourceChannelCode_tendsto_symbolErrorFraction_zero_of_entropy_le_channelCapacity
    {S X Y : Type*} [Fintype S] [Fintype X] [Nonempty X] [Fintype Y]
    (p : PMF S) (W : X → PMF Y) (h : entropy p ≤ channelCapacity W) :
    ∃ (E : ∀ n : ℕ, (Fin n → S) → Fin n → X) (D : ∀ n : ℕ, (Fin n → Y) → Fin n → S),
      Tendsto (fun n => sourceChannelSymbolErrorFraction p W n (E n) (D n)) atTop (nhds 0) := by
  rcases h.lt_or_eq with hlt | heq
  · obtain ⟨E, D, reliable⟩ := exists_sourceChannelCode_tendsto_errorProbability_zero p W hlt
    exact ⟨E, D, squeeze_zero (fun n => sourceChannelSymbolErrorFraction_nonneg p W n (E n) (D n))
      (fun n => sourceChannelSymbolErrorFraction_le_errorProbability p W n (E n) (D n)) reliable⟩
  · exact exists_sourceChannelCode_tendsto_symbolErrorFraction_zero_of_entropy_eq_channelCapacity
      p W heq

end LeanInfoTheory.Shannon
