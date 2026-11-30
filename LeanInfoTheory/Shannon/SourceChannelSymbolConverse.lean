/-
Copyright © 2026 ECOLE POLYTECHNIQUE FEDERALE DE LAUSANNE (EPFL),
Switzerland, Mathematics of Information Laboratory (MIL).
All rights reserved.

Licensed under the Apache License, Version 2.0.
See the LICENSE file for details.

Author: Serhat Emre Coban
-/

import LeanInfoTheory.Shannon.SourceChannelConverse
import LeanInfoTheory.Shannon.SourceChannelSymbolError

/-!
# Symbol-error converse for source–channel codes

Conditioning on the channel output leaves a source equivocation per symbol
bounded by q-ary entropy at the expected fraction of incorrectly reconstructed
symbols. Each coordinate decoder observes the entire channel output word.
Vanishing symbol error is possible exactly at or below capacity. Above
capacity every code has mean symbol error bounded away from zero.
-/

namespace LeanInfoTheory.Shannon

open Filter
open scoped BigOperators

universe u v w

section FiniteBounds

variable {S : Type u} {X : Type v} {Y : Type w} [Fintype S] [Fintype Y]

/-- The expected fraction of symbol errors is the average of the coordinate
error probabilities under the source/output joint law. At length zero the
empty sum and the symbol-error fraction both vanish. -/
theorem sourceChannelSymbolErrorFraction_eq_sum_div (p : PMF S) (W : X → PMF Y) (n : ℕ)
    (E : (Fin n → S) → (Fin n → X)) (D : (Fin n → Y) → (Fin n → S)) :
    sourceChannelSymbolErrorFraction p W n E D =
      (∑ i : Fin n, decodingErrorProbabilityOf
        (PMF.channelJoint (PMF.iid p n) (fun s => PMF.memorylessChannel W n (E s)))
        (fun z => z.1 i) Prod.snd (fun y => D y i)) / n := by
  classical
  let J := PMF.channelJoint (PMF.iid p n) (fun s => PMF.memorylessChannel W n (E s))
  have hcount (z : (Fin n → S) × (Fin n → Y)) :
      (J z).toReal * (hammingDist (D z.2) z.1 : ℝ) =
        ∑ i, if D z.2 i ≠ z.1 i then (J z).toReal else 0 := by
    change _ * ((Finset.univ.filter (fun i => D z.2 i ≠ z.1 i)).card : ℝ) = _
    rw [Finset.natCast_card_filter, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    split_ifs <;> simp
  change (∑ z, (J z).toReal * ((hammingDist (D z.2) z.1 : ℝ) / n)) = _
  simp_rw [← mul_div_assoc, hcount]
  rw [← Finset.sum_div, Finset.sum_comm]
  apply congrArg (· / (n : ℝ))
  apply Finset.sum_congr rfl
  intro i _
  rw [decodingErrorProbabilityOf_eq_toOuterMeasure, PMF.toOuterMeasure_toReal_eq_sum]
  apply Finset.sum_congr rfl
  intro z _
  by_cases h : D z.2 i = z.1 i <;> simp [h, J]

/-- For every positive length, equivocation per source symbol in nats is at
most q-ary entropy evaluated at the expected symbol-error fraction. -/
theorem sourceChannelEquivocation_div_le_qaryEntropy_symbolErrorFraction
    (p : PMF S) (W : X → PMF Y) (n : ℕ)
    (E : (Fin n → S) → (Fin n → X)) (D : (Fin n → Y) → (Fin n → S)) (hn : 0 < n) :
    sourceChannelEquivocation p W n E / n ≤
      Real.qaryEntropy (Fintype.card S) (sourceChannelSymbolErrorFraction p W n E D) := by
  classical
  let J := PMF.channelJoint (PMF.iid p n) (fun s => PMF.memorylessChannel W n (E s))
  let coord (i : Fin n) (z : (Fin n → S) × (Fin n → Y)) := z.1 i
  let err (i : Fin n) := decodingErrorProbabilityOf J (coord i) Prod.snd (fun y => D y i)
  have hsum : sourceChannelEquivocation p W n E ≤ ∑ i, Real.qaryEntropy (Fintype.card S) (err i) :=
    calc
      condEntropy J = condEntropyOf J Prod.fst Prod.snd := (condEntropyOf_fst_snd J).symm
      _ ≤ ∑ i, condEntropyOf J (coord i) Prod.snd := by
        convert! condEntropyOf_pi_le_sum J coord Prod.snd
      _ ≤ _ := Finset.sum_le_sum fun i _ =>
        condEntropyOf_fano_qary J (coord i) Prod.snd (fun y => D y i)
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hweights : (∑ _i : Fin n, (n : ℝ)⁻¹) = 1 := by simp [nsmul_eq_mul, hn'.ne']
  have hj := (Real.strictConcaveOn_qaryEntropy (q := Fintype.card S)).concaveOn.le_map_sum
    (w := fun _ : Fin n => (n : ℝ)⁻¹) (p := err)
    (fun _ _ => inv_nonneg.mpr hn'.le) hweights
    (fun i _ => ⟨decodingErrorProbabilityOf_nonneg J (coord i) Prod.snd _,
      decodingErrorProbabilityOf_le_one J (coord i) Prod.snd _⟩)
  rw [sourceChannelSymbolErrorFraction_eq_sum_div]
  exact (div_le_div_of_nonneg_right hsum hn'.le).trans (by
    simpa only [smul_eq_mul, ← div_eq_inv_mul, ← Finset.sum_div] using hj)

end FiniteBounds

section SymbolErrorLimits

variable {S X Y : Type*} [Fintype S] [Fintype Y]

/-- For any supplied family with vanishing mean symbol error, equivocation given
the channel output tends to zero per source symbol. -/
theorem tendsto_sourceChannelEquivocation_div_of_tendsto_symbolErrorFraction
    (p : PMF S) (W : X → PMF Y)
    (E : ∀ n : ℕ, (Fin n → S) → Fin n → X) (D : ∀ n : ℕ, (Fin n → Y) → Fin n → S)
    (he : Tendsto (fun n => sourceChannelSymbolErrorFraction p W n (E n) (D n)) atTop (nhds 0)) :
    Tendsto (fun n : ℕ => sourceChannelEquivocation p W n (E n) / n) atTop (nhds 0) := by
  have hlim := (Real.qaryEntropy_continuous (q := Fintype.card S)).continuousAt.tendsto.comp he
  apply squeeze_zero' (Eventually.of_forall fun n =>
    div_nonneg (condEntropy_nonneg _) (Nat.cast_nonneg n))
  · filter_upwards [eventually_gt_atTop (0 : ℕ)] with n hn
    exact sourceChannelEquivocation_div_le_qaryEntropy_symbolErrorFraction p W n (E n) (D n) hn
  · simpa only [Real.qaryEntropy_zero, Function.comp_def] using hlim

variable [Fintype X] [Nonempty X]

private theorem entropy_sub_channelCapacity_le_sourceChannelEquivocation_div
    (p : PMF S) (W : X → PMF Y)
    (n : ℕ) (E : (Fin n → S) → Fin n → X) (hn : 0 < n) :
    entropy p - channelCapacity W ≤ sourceChannelEquivocation p W n E / n := by
  apply (le_div_iff₀ (show 0 < (n : ℝ) by exact_mod_cast hn)).2
  rw [mul_comm]
  exact mul_entropy_sub_channelCapacity_le_sourceChannelEquivocation p W n E

/-- Vanishing expected symbol error for a supplied deterministic code family
requires source entropy at most the capacity of the memoryless channel. -/
theorem entropy_le_channelCapacity_of_tendsto_symbolErrorFraction
    (p : PMF S) (W : X → PMF Y)
    (E : ∀ n : ℕ, (Fin n → S) → Fin n → X) (D : ∀ n : ℕ, (Fin n → Y) → Fin n → S)
    (he : Tendsto (fun n => sourceChannelSymbolErrorFraction p W n (E n) (D n)) atTop (nhds 0)) :
    entropy p ≤ channelCapacity W := by
  have hlim := tendsto_sourceChannelEquivocation_div_of_tendsto_symbolErrorFraction p W E D he
  apply sub_nonpos.mp
  apply le_of_tendsto_of_tendsto tendsto_const_nhds hlim
  filter_upwards [eventually_gt_atTop (0 : ℕ)] with n hn
  exact entropy_sub_channelCapacity_le_sourceChannelEquivocation_div p W n (E n) hn

/-- A finite iid source admits a deterministic family with vanishing expected
symbol error using one memoryless channel use per symbol exactly when its entropy
is at most channel capacity. -/
theorem exists_sourceChannelCode_tendsto_symbolErrorFraction_zero_iff
    (p : PMF S) (W : X → PMF Y) :
    (∃ (E : ∀ n : ℕ, (Fin n → S) → Fin n → X) (D : ∀ n : ℕ, (Fin n → Y) → Fin n → S),
      Tendsto (fun n => sourceChannelSymbolErrorFraction p W n (E n) (D n)) atTop (nhds 0)) ↔
      entropy p ≤ channelCapacity W := by
  constructor
  · rintro ⟨E, D, he⟩
    exact entropy_le_channelCapacity_of_tendsto_symbolErrorFraction p W E D he
  · exact exists_sourceChannelCode_tendsto_symbolErrorFraction_zero_of_entropy_le_channelCapacity
      p W

/-- Above capacity one positive lower bound on expected symbol error applies to
every positive block length and every deterministic encoder and decoder. -/
theorem exists_pos_le_sourceChannelSymbolErrorFraction_of_channelCapacity_lt_entropy
    (p : PMF S) (W : X → PMF Y) (hgap : channelCapacity W < entropy p) :
    ∃ η : ℝ, 0 < η ∧ ∀ (n : ℕ), 0 < n →
      ∀ (E : (Fin n → S) → Fin n → X) (D : (Fin n → Y) → Fin n → S),
        η ≤ sourceChannelSymbolErrorFraction p W n E D := by
  have hzero : Real.qaryEntropy (Fintype.card S) 0 < entropy p - channelCapacity W := by
    rw [Real.qaryEntropy_zero]
    exact sub_pos.mpr hgap
  have near := (Real.qaryEntropy_continuous (q := Fintype.card S)).continuousAt.tendsto.eventually
    (gt_mem_nhds hzero)
  obtain ⟨η, hη, hsmall⟩ := Metric.eventually_nhds_iff.mp near
  refine ⟨η, hη, ?_⟩
  intro n hn E D
  by_contra! he
  have hdist : dist (sourceChannelSymbolErrorFraction p W n E D) 0 < η := by
    simpa only [Real.dist_eq, sub_zero, abs_of_nonneg (sourceChannelSymbolErrorFraction_nonneg ..)]
      using he
  have hbound := (entropy_sub_channelCapacity_le_sourceChannelEquivocation_div p W n E hn).trans
    (sourceChannelEquivocation_div_le_qaryEntropy_symbolErrorFraction p W n E D hn)
  exact (not_lt_of_ge hbound) (hsmall hdist)

end SymbolErrorLimits

end LeanInfoTheory.Shannon
