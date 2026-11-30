/-
Copyright © 2026 ECOLE POLYTECHNIQUE FEDERALE DE LAUSANNE (EPFL),
Switzerland, Mathematics of Information Laboratory (MIL).
All rights reserved.

Licensed under the Apache License, Version 2.0.
See the LICENSE file for details.

Author: Serhat Emre Coban
-/

import LeanInfoTheory.Shannon.SourceCodingAsymptotic
import LeanInfoTheory.Shannon.OperationalCapacity
import LeanInfoTheory.Shannon.OperationalExpurgation

/-!
# Reliable transmission of a source prefix

An encoder sees a complete iid source word and can use the entire channel block.
A prefix decoder need only recover the first `m` symbols. At a fixed fraction
`ρ`, the strict rate margin `ρ * entropy p < C` suffices for reliable recovery.
The construction extends the prefix argument in the Shannon1948Lean case study
(SC08, proof revision `f982a8ec49526551bb9ae4bb69ca420ef724174d`).
-/

namespace LeanInfoTheory.Shannon

open Filter

universe u v w

/-- Probability of incorrectly decoding the first `m` symbols, under the joint
law of the full iid word and the channel output produced by its encoding. -/
noncomputable def sourceChannelPrefixErrorProbability
    {S : Type u} {X : Type v} {Y : Type w} [Fintype S] [Fintype Y]
    (p : PMF S) (W : X → PMF Y) {m n : ℕ} (hmn : m ≤ n)
    (E : (Fin n → S) → Fin n → X) (D : (Fin n → Y) → Fin m → S) : ℝ :=
  decodingErrorProbabilityOf
    (PMF.channelJoint (PMF.iid p n) (fun s => PMF.memorylessChannel W n (E s)))
    (fun z i => z.1 (Fin.castLE hmn i)) Prod.snd D

/-- A decoder always recovers the unique empty prefix, at every channel block length. -/
theorem sourceChannelPrefixErrorProbability_zero
    {S : Type u} {X : Type v} {Y : Type w} [Fintype S] [Fintype Y]
    (p : PMF S) (W : X → PMF Y) (n : ℕ)
    (E : (Fin n → S) → Fin n → X) (D : (Fin n → Y) → Fin 0 → S) :
    sourceChannelPrefixErrorProbability p W (Nat.zero_le n) E D = 0 := by
  have empty : {z : (Fin n → S) × (Fin n → Y) |
      D z.2 ≠ fun i : Fin 0 => z.1 (Fin.castLE (Nat.zero_le n) i)} = ∅ :=
    Set.eq_empty_iff_forall_notMem.mpr fun _ h => h (Subsingleton.elim _ _)
  rw [sourceChannelPrefixErrorProbability, decodingErrorProbabilityOf_eq_toOuterMeasure, empty]
  simp

private theorem decodingError_comp_le {Ω A B Y : Type*} (q : PMF Ω)
    (s : Ω → A) (y : Ω → Y) (encode : A → B) (decode : B → A) (decide : Y → B) :
    decodingErrorProbabilityOf q s y (decode ∘ decide) ≤
      decodingErrorProbabilityOf q s (encode ∘ s) decode +
        decodingErrorProbabilityOf q (encode ∘ s) y decide := by
  let sourceBad := {z | decode (encode (s z)) ≠ s z}
  let channelBad := {z | decide (y z) ≠ encode (s z)}
  have sub : {z | decode (decide (y z)) ≠ s z} ⊆ sourceBad ∪ channelBad := by
    intro z hz
    by_cases hc : decide (y z) = encode (s z)
    · change decode (decide (y z)) ≠ s z at hz
      exact Or.inl (hc ▸ hz : decode (encode (s z)) ≠ s z)
    · exact Or.inr hc
  have finite (b : Set Ω) : q.toOuterMeasure b ≠ ⊤ := by
    rw [PMF.toOuterMeasure_apply]
    exact q.tsum_coe_indicator_ne_top b
  simp only [decodingErrorProbabilityOf_eq_toOuterMeasure, Function.comp_apply]
  rw [← ENNReal.toReal_add (finite sourceBad) (finite channelBad)]
  exact ENNReal.toReal_mono (ENNReal.add_ne_top.mpr ⟨finite _, finite _⟩)
    ((MeasureTheory.measure_mono (μ := q.toOuterMeasure) sub).trans
      (MeasureTheory.measure_union_le (μ := q.toOuterMeasure) _ _))

private theorem prefix_comp_le {S : Type u} {X : Type v} {Y : Type w}
    [Fintype S] [Fintype Y] {m n M : ℕ} (hmn : m ≤ n)
    (p : PMF S) (W : X → PMF Y) (a : BlockSourceCode S m M) (b : BlockChannelCode X Y n M) :
    let take (s : Fin n → S) (i : Fin m) := s (Fin.castLE hmn i)
    sourceChannelPrefixErrorProbability p W hmn (b.encoder ∘ a.encoder ∘ take)
        (a.decoder ∘ b.decoder) ≤
      a.errorProbability (PMF.iid p m) +
        b.errorProbabilityWithPrior W ((PMF.iid p m).map a.encoder) := by
  intro take
  let q := PMF.iid p n
  let send := a.encoder ∘ take
  let K (j : Fin M) := PMF.memorylessChannel W n (b.encoder j)
  let J := PMF.channelJoint q (K ∘ send)
  have prefixLaw : q.map take = PMF.iid p m :=
    PMF.finiteProduct_map_restrict (fun _ : Fin n => p) (Fin.castLEEmb hmn)
  have sourceLaw : J.map (take ∘ Prod.fst) = PMF.iid p m := by
    rw [← PMF.map_comp, PMF.channelJoint_map_fst, prefixLaw]
  have messageLaw : J.map (fun z => (send z.1, z.2)) =
      PMF.channelJoint ((PMF.iid p m).map a.encoder) K := by
    rw [← prefixLaw, PMF.map_comp]
    simp only [J, PMF.channelJoint, PMF.map_bind, PMF.bind_map, PMF.map_comp]
    rfl
  apply (decodingError_comp_le J (take ∘ Prod.fst) Prod.snd a.encoder a.decoder b.decoder).trans_eq
  congr 1
  · rw [← sourceLaw]
    unfold SourceCode.errorProbability decodingErrorProbabilityOf
    rw [PMF.map_comp]
    rfl
  · exact congrArg (fun Q => decodingErrorProbability Q b.decoder) messageLaw

/-- With one channel use per source symbol, a fixed fraction `ρ` of the word can
be decoded with vanishing prefix block error whenever `ρ * entropy p` is strictly
below capacity. The same encoder and decoder families work for every tolerance. -/
theorem exists_sourceChannelCode_tendsto_prefixErrorProbability_zero
    {S : Type u} {X : Type v} {Y : Type w} [Fintype S] [Fintype X] [Nonempty X] [Fintype Y]
    (p : PMF S) (W : X → PMF Y) (ρ : ℝ) (hρ : 0 < ρ) (hρ₁ : ρ < 1)
    (h : ρ * entropy p < channelCapacity W) :
    ∃ (E : ∀ n : ℕ, (Fin n → S) → Fin n → X)
      (D : ∀ n : ℕ, (Fin n → Y) → Fin ⌊ρ * (n : ℝ)⌋₊ → S),
      Tendsto (fun n => sourceChannelPrefixErrorProbability p W
        (Nat.floor_le_of_le (mul_le_of_le_one_left (Nat.cast_nonneg n) hρ₁.le)) (E n) (D n))
        atTop (nhds 0) := by
  classical
  let m (n : ℕ) := ⌊ρ * (n : ℝ)⌋₊
  have prefixFits (n : ℕ) : m n ≤ n :=
    Nat.floor_le_of_le (mul_le_of_le_one_left (Nat.cast_nonneg n) hρ₁.le)
  have grows : Tendsto m atTop atTop := tendsto_nat_floor_mul_atTop ρ hρ
  obtain ⟨R, hlow, hhigh⟩ := exists_between h
  have room : entropy p < R / ρ := (lt_div_iff₀ hρ).mpr (by simpa [mul_comm] using hlow)
  obtain ⟨r, hsource, hr⟩ := exists_between room
  have rpos : 0 ≤ r := (entropy_nonneg p).trans hsource.le
  have margin : ρ * r < R := by simpa only [mul_comm r] using (lt_div_iff₀ hρ).mp hr
  obtain ⟨A, hA, a, ha, hcompression⟩ :=
    exists_blockSourceCode_tendsto_errorProbability_zero p hsource
  obtain ⟨_, M, hM, c, hc, hrate⟩ :=
    isAchievableRate_of_lt_channelCapacity W ((mul_nonneg hρ.le rpos).trans margin.le) hhigh
  obtain ⟨B, hB, b, _, _, hb, _, hcapacity⟩ :=
    exists_expurgated_family_of_tendsto_errorProbability W R M hM c hc hrate
  have envelope : ∀ᶠ n in atTop, ρ * r ≤ codeRate n (B n) := by
    simpa only [sub_sub_cancel] using hcapacity (R - ρ * r) (sub_pos.mpr margin)
  have fitting : ∀ᶠ n in atTop, A (m n) ≤ B n := by
    filter_upwards [eventually_gt_atTop (0 : ℕ), grows.eventually (eventually_gt_atTop 0),
      grows.eventually hcompression, envelope] with n hn hm hs ht
    have exponent : (m n : ℝ) * r ≤ (n : ℝ) * codeRate n (B n) := calc
      _ ≤ (ρ * n) * r := mul_le_mul_of_nonneg_right
        (Nat.floor_le (mul_nonneg hρ.le (Nat.cast_nonneg n))) rpos
      _ = n * (ρ * r) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left ht (Nat.cast_nonneg n)
    have bound := ((codeRate_le_iff hm (hA _) r).mp hs).trans (Real.exp_le_exp.mpr exponent)
    rw [exp_mul_codeRate hn (hB n)] at bound
    exact_mod_cast bound
  have codes (n : ℕ) : ∃ (enc : (Fin n → S) → Fin n → X)
      (dec : (Fin n → Y) → Fin (m n) → S), A (m n) ≤ B n →
      sourceChannelPrefixErrorProbability p W (prefixFits n) enc dec ≤
        (a (m n)).errorProbability (PMF.iid p (m n)) + (b n).maximalErrorProbability W (hB n) := by
    by_cases fits : A (m n) ≤ B n
    · let i := Fin.castLEEmb fits
      let j : Fin (A (m n)) := ⟨0, hA _⟩
      let small := (b n).restrictMessages i j
      let take (s : Fin n → S) (k : Fin (m n)) := s (Fin.castLE (prefixFits n) k)
      refine ⟨small.encoder ∘ (a (m n)).encoder ∘ take, (a (m n)).decoder ∘ small.decoder,
        fun _ => (prefix_comp_le (prefixFits n) p W (a (m n)) small).trans (add_le_add_right ?_ _)⟩
      apply (small.errorProbabilityWithPrior_le_maximalErrorProbability W _ (hA _)).trans
      apply (small.maximalErrorProbability_le_iff W (hA _) _).mpr
      intro k
      exact ((b n).messageErrorProbability_restrictMessages_le W i j k).trans
        (((b n).maximalErrorProbability_le_iff W (hB _) _).mp le_rfl (i k))
    · exact ⟨fun _ _ => Classical.choice ‹Nonempty X›, fun _ _ => p.support_nonempty.choose,
        fun contra => (fits contra).elim⟩
  choose E D bound using codes
  refine ⟨E, D, squeeze_zero'
    (Eventually.of_forall fun _ => decodingErrorProbabilityOf_nonneg _ _ _ _)
    (fitting.mono bound) ?_⟩
  have sumLimit := (ha.comp grows).add hb
  rw [add_zero] at sumLimit
  exact sumLimit

end LeanInfoTheory.Shannon
