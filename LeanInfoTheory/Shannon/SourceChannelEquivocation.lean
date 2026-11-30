/-
Copyright © 2026 ECOLE POLYTECHNIQUE FEDERALE DE LAUSANNE (EPFL),
Switzerland, Mathematics of Information Laboratory (MIL).
All rights reserved.

Licensed under the Apache License, Version 2.0.
See the LICENSE file for details.

Author: Serhat Emre Coban
-/

import LeanInfoTheory.Shannon.SourceChannelSymbolConverse

/-!
# Attainable source–channel equivocation

For a finite iid source and one use of a memoryless channel per source symbol,
one deterministic encoder family attains limiting uncertainty per source symbol
`max 0 (entropy p - channelCapacity W)` given the received word. Above capacity,
we compare a minimizing encoder at each length with encoders protecting a shorter
source prefix. At and below capacity we use vanishing symbol error.
-/

namespace LeanInfoTheory.Shannon

open Filter

universe u v w

private theorem sourceChannelEquivocation_div_le_of_prefix
    {S : Type u} {X : Type v} {Y : Type w} [Fintype S] [Fintype Y]
    (p : PMF S) (W : X → PMF Y) {m n : ℕ} (hmn : m ≤ n)
    (E : (Fin n → S) → Fin n → X) (D : (Fin n → Y) → Fin m → S) (hn : 0 < n) :
    sourceChannelEquivocation p W n E / n ≤
      (1 - (m : ℝ) / n) * entropy p + Real.log 2 / n +
        sourceChannelPrefixErrorProbability p W hmn E D * ((m : ℝ) / n) *
          Real.log (Fintype.card S : ℝ) := by
  let take (s : Fin n → S) (i : Fin m) := s (Fin.castLE hmn i)
  let J := PMF.channelJoint (PMF.iid p n) (fun s => PMF.memorylessChannel W n (E s))
  have prefixLaw : (PMF.iid p n).map take = PMF.iid p m :=
    PMF.finiteProduct_map_restrict (fun _ : Fin n => p) (Fin.castLEEmb hmn)
  have prefixEntropy : entropyOf J (take ∘ Prod.fst) = (m : ℝ) * entropy p := by
    change entropy (J.map (take ∘ Prod.fst)) = _
    rw [← PMF.map_comp, PMF.channelJoint_map_fst, prefixLaw, entropy_iid]
  have wordEntropy : entropyOf J Prod.fst = (n : ℝ) * entropy p := by
    change entropy (J.map Prod.fst) = _
    rw [PMF.channelJoint_map_fst, entropy_iid]
  have hmi := mutualInfoOf_comp_left_le J Prod.fst Prod.snd take
  change mutualInfoOf J (take ∘ Prod.fst) Prod.snd ≤ mutualInfoOf J Prod.fst Prod.snd at hmi
  simp only [mutualInfoOf_eq_entropyOf_sub_condEntropyOf, prefixEntropy, wordEntropy,
    condEntropyOf_fst_snd] at hmi
  have hf := condEntropyOf_fano_weak J (take ∘ Prod.fst) Prod.snd D
  change condEntropyOf J (take ∘ Prod.fst) Prod.snd ≤ Real.log 2 +
    sourceChannelPrefixErrorProbability p W hmn E D * Real.log (Fintype.card (Fin m → S) : ℝ) at hf
  rw [Fintype.card_fun, Fintype.card_fin, Nat.cast_pow, Real.log_pow] at hf
  have hraw : condEntropy J ≤ ((n : ℝ) - m) * entropy p + Real.log 2 +
      sourceChannelPrefixErrorProbability p W hmn E D * m * Real.log (Fintype.card S : ℝ) := by
    linarith only [hmi, hf]
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  calc
    sourceChannelEquivocation p W n E / n ≤ _ := div_le_div_of_nonneg_right hraw hn'.le
    _ = _ := by field_simp

private theorem exists_encoder_tendsto_equivocation_div_of_pos_lt
    {S : Type u} {X : Type v} {Y : Type w} [Fintype S] [Fintype X] [Nonempty X] [Fintype Y]
    (p : PMF S) (W : X → PMF Y) (hC : 0 < channelCapacity W)
    (hgap : channelCapacity W < entropy p) :
    ∃ E : ∀ n : ℕ, (Fin n → S) → Fin n → X,
      Tendsto (fun n : ℕ => sourceChannelEquivocation p W n (E n) / n)
        atTop (nhds (entropy p - channelCapacity W)) := by
  classical
  -- One minimizing encoder at each length works for every later choice of prefix fraction.
  choose E least using fun n => Finite.exists_min (sourceChannelEquivocation p W n)
  refine ⟨E, tendsto_order.mpr ⟨?_, ?_⟩⟩
  · intro a ha
    filter_upwards [eventually_gt_atTop (0 : ℕ)] with n hn
    apply ha.trans_le
    apply (le_div_iff₀ (show 0 < (n : ℝ) by exact_mod_cast hn)).2
    rw [mul_comm]
    exact mul_entropy_sub_channelCapacity_le_sourceChannelEquivocation p W n (E n)
  · intro b hb
    have hH := hC.trans hgap
    obtain ⟨r, hr, hrC⟩ := exists_between
      (max_lt hC (show entropy p - b < channelCapacity W by linarith only [hb]))
    let ρ := r / entropy p
    have hρ : 0 < ρ := div_pos ((le_max_left _ _).trans_lt hr) hH
    have hρ₁ : ρ < 1 := (div_lt_one hH).2 (hrC.trans hgap)
    have hrate : ρ * entropy p = r := div_mul_cancel₀ r hH.ne'
    have htail : (1 - ρ) * entropy p < b := by
      rw [sub_mul, one_mul, hrate]
      linarith only [(le_max_right 0 (entropy p - b)).trans_lt hr]
    obtain ⟨enc, dec, reliable⟩ := exists_sourceChannelCode_tendsto_prefixErrorProbability_zero
      p W ρ hρ hρ₁ (hrate.trans_lt hrC)
    let m (n : ℕ) := ⌊ρ * (n : ℝ)⌋₊
    have fits (n : ℕ) : m n ≤ n :=
      Nat.floor_le_of_le (mul_le_of_le_one_left (Nat.cast_nonneg n) hρ₁.le)
    have ratio : Tendsto (fun n : ℕ => (m n : ℝ) / n) atTop (nhds ρ) :=
      (tendsto_nat_floor_mul_div_atTop hρ.le).comp tendsto_natCast_atTop_atTop
    have close := ((((tendsto_const_nhds (x := (1 : ℝ))).sub ratio).mul_const (entropy p)).add
      (tendsto_const_div_atTop_nhds_zero_nat (Real.log 2))).add
      ((reliable.mul ratio).mul_const (Real.log (Fintype.card S : ℝ)))
    have eventual := close.eventually (gt_mem_nhds (by simpa only [zero_mul, add_zero] using htail))
    filter_upwards [eventually_gt_atTop (0 : ℕ), eventual] with n hn hbound
    have finiteBound := sourceChannelEquivocation_div_le_of_prefix p W (fits n) (enc n) (dec n) hn
    have best := div_le_div_of_nonneg_right (least n (enc n)) (Nat.cast_nonneg n)
    exact best.trans_lt (finiteBound.trans_lt hbound)

/-- Above capacity, one deterministic encoder family attains the excess of source
entropy over channel capacity as its limiting equivocation per source symbol. -/
theorem exists_encoder_tendsto_sourceChannelEquivocation_div_of_channelCapacity_lt_entropy
    {S X Y : Type*} [Fintype S] [Fintype X] [Nonempty X] [Fintype Y]
    (p : PMF S) (W : X → PMF Y) (hgap : channelCapacity W < entropy p) :
    ∃ E : ∀ n : ℕ, (Fin n → S) → Fin n → X,
      Tendsto (fun n => sourceChannelEquivocation p W n (E n) / n) atTop
        (nhds (entropy p - channelCapacity W)) := by
  rcases (channelCapacity_nonneg W).lt_or_eq with hpos | hzero
  · exact exists_encoder_tendsto_equivocation_div_of_pos_lt p W hpos hgap
  · let E : ∀ n : ℕ, (Fin n → S) → Fin n → X := fun _ _ _ => Classical.choice ‹Nonempty X›
    refine ⟨E, tendsto_const_nhds.congr' ?_⟩
    filter_upwards [eventually_gt_atTop (0 : ℕ)] with n hn
    have hn' : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn.ne'
    rw [sourceChannelEquivocation_eq_mul_entropy_of_channelCapacity_eq_zero p W hzero.symm,
      hzero.symm, sub_zero, mul_div_cancel_left₀ _ hn']

/-- For every finite iid source and memoryless channel, one deterministic encoder
family attains the optimal asymptotic equivocation `max 0 (H - C)`, in nats per
source symbol with one channel use per symbol. -/
theorem exists_encoder_tendsto_sourceChannelEquivocation_div
    {S X Y : Type*} [Fintype S] [Fintype X] [Nonempty X] [Fintype Y]
    (p : PMF S) (W : X → PMF Y) :
    ∃ E : ∀ n : ℕ, (Fin n → S) → Fin n → X,
      Tendsto (fun n => sourceChannelEquivocation p W n (E n) / n) atTop
        (nhds (max 0 (entropy p - channelCapacity W))) := by
  rcases le_or_gt (entropy p) (channelCapacity W) with h | h
  · obtain ⟨E, D, he⟩ := (exists_sourceChannelCode_tendsto_symbolErrorFraction_zero_iff p W).2 h
    rw [max_eq_left (sub_nonpos.mpr h)]
    exact ⟨E, tendsto_sourceChannelEquivocation_div_of_tendsto_symbolErrorFraction p W E D he⟩
  · rw [max_eq_right (sub_nonneg.mpr h.le)]
    exact exists_encoder_tendsto_sourceChannelEquivocation_div_of_channelCapacity_lt_entropy p W h

end LeanInfoTheory.Shannon
