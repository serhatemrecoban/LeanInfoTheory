/-
Copyright © 2026 ECOLE POLYTECHNIQUE FEDERALE DE LAUSANNE (EPFL),
Switzerland, Mathematics of Information Laboratory (MIL).
All rights reserved.

Licensed under the Apache License, Version 2.0.
See the LICENSE file for details.

Author: Serhat Emre Coban
-/

import LeanInfoTheory.Shannon.LossySourceCoding
import LeanInfoTheory.Shannon.SourceCoding
import LeanInfoTheory.Probability.Iid
import LeanInfoTheory.Probability.TotalVariation
import Mathlib.Probability.Distributions.Uniform

/-!
# Deterministic reconstruction of a source word

These callers check the equal-alphabet interface and both coordinates of the
realized joint law. They also compare the mean and strict excess for different
couplings, pull the observations back to a source-word law, and expand a
single-letter channel distortion by rows.
-/

namespace LeanInfoTheory.Examples.LossySourceCoding

open LeanInfoTheory.Shannon

noncomputable section

universe u v

variable {X : Type u} {Z : Type v} {n M : ℕ}

example (c : BlockSourceCode X n M) : LossyBlockSourceCode X X n M := c

example (c : LossyBlockSourceCode X X n M) : BlockSourceCode X n M := c

example (c : BlockSourceCode X n M) :
    LossyBlockSourceCode.encoder c = SourceCode.encoder c := rfl

example (c : LossyBlockSourceCode X X n M) :
    SourceCode.decoder c = LossyBlockSourceCode.decoder c := rfl

example (c : BlockSourceCode X n M) (s : Fin n → X) (i : Fin n) :
    LossyBlockSourceCode.reconstruct c s i = SourceCode.decoder c (SourceCode.encoder c s) i := rfl

example (c : LossyBlockSourceCode X Z n M) (S : PMF (Fin n → X)) :
    c.reconstructionJoint S = S.map (fun s => (s, c.reconstruct s)) :=
  PMF.channelJoint_deterministicChannel S c.reconstruct

example (c : LossyBlockSourceCode X Z n M) (S : PMF (Fin n → X)) :
    (c.reconstructionJoint S).map Prod.fst = S :=
  PMF.channelJoint_map_fst S (PMF.deterministicChannel c.reconstruct)

private theorem outputLaw (c : LossyBlockSourceCode X Z n M) (S : PMF (Fin n → X)) :
    (c.reconstructionJoint S).map Prod.snd = S.map c.reconstruct :=
  (PMF.channelJoint_map_snd S (PMF.deterministicChannel c.reconstruct)).trans
    (PMF.bind_deterministicChannel S c.reconstruct)

example [Fintype X] (c : LossyBlockSourceCode X Z n M) (p : PMF X) :
    c.reconstructionJoint (PMF.iid p n) =
      (PMF.iid p n).map (fun s => (s, c.reconstruct s)) :=
  PMF.channelJoint_deterministicChannel (PMF.iid p n) c.reconstruct

private def unitCode (n : ℕ) : LossyBlockSourceCode Bool Unit n 1 :=
  (fun _ => 0, fun _ _ => ())

example (S : PMF (Fin n → Bool)) :
    ((unitCode n).reconstructionJoint S).map Prod.snd = PMF.pure (fun _ : Fin n => ()) :=
  (outputLaw (unitCode n) S).trans (PMF.map_const S (fun _ : Fin n => ()))

open scoped BigOperators NNReal ENNReal

/-! ### Block observables and thresholds -/

example (d : X → Z → ℝ≥0) (s : Fin 0 → X) (z : Fin 0 → Z) :
    blockDistortion d s z = 0 := by
  simp [blockDistortion]

example (hn : 0 < n) (a : ℝ≥0) (s : Fin n → X) (z : Fin n → Z) :
    blockDistortion (fun _ _ => a) s z = a := by
  have hn' : (n : ℝ≥0) ≠ 0 := Nat.cast_ne_zero.mpr hn.ne'
  simp only [blockDistortion, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  exact mul_div_cancel_left₀ a hn'

example [Fintype X] [Fintype Z] (H : PMF (X × Z)) (d : X → Z → ℝ≥0) :
    0 ≤ meanDistortion H d := by
  exact Finset.sum_nonneg fun u _ => mul_nonneg (H.toReal_nonneg u) (d u.1 u.2).property

example (H : PMF (X × Z)) (d : X → Z → ℝ≥0) (t : ℝ) :
    0 ≤ excessDistortionProbability H d t ∧ excessDistortionProbability H d t ≤ 1 := by
  have hfull : H.toOuterMeasure Set.univ = 1 :=
    (H.toOuterMeasure_apply_eq_one_iff _).2 (Set.subset_univ _)
  have hmass : H.toOuterMeasure {u | t < (d u.1 u.2 : ℝ)} ≤ 1 :=
    (H.toOuterMeasure.mono (Set.subset_univ _)).trans_eq hfull
  exact ⟨ENNReal.toReal_nonneg, by
    simpa only [excessDistortionProbability, ENNReal.toReal_one] using
      ENNReal.toReal_mono ENNReal.one_ne_top hmass⟩

example [Fintype X] [Fintype Z] (H : PMF (X × Z)) (a : ℝ≥0) :
    meanDistortion H (fun _ _ => a) = (a : ℝ) := by
  rw [meanDistortion, ← Finset.sum_mul, H.sum_toReal, one_mul]

example (H : PMF (X × Z)) (d : X → Z → ℝ≥0) (t : ℝ)
    (h : ∀ x z, (d x z : ℝ) = t) : excessDistortionProbability H d t = 0 := by
  have hempty : {u : X × Z | t < (d u.1 u.2 : ℝ)} = ∅ := by
    ext u
    simp [h]
  simp [excessDistortionProbability, hempty]

example (H : PMF (X × Z)) :
    excessDistortionProbability H (fun _ _ => 0) (-1) = 1 := by
  have hfull : H.toOuterMeasure Set.univ = 1 :=
    (H.toOuterMeasure_apply_eq_one_iff _).2 (Set.subset_univ _)
  simp [excessDistortionProbability, hfull]

-- The threshold can be the single-letter mean plus a positive real slack.
example [Fintype X] [Fintype Z] (H : PMF ((Fin n → X) × (Fin n → Z)))
    (priorJoint : PMF (X × Z)) (d : X → Z → ℝ≥0) (ε : ℝ) (_hε : 0 < ε) : ℝ × ℝ :=
  (meanDistortion H (blockDistortion d),
    excessDistortionProbability H (blockDistortion d) (meanDistortion priorJoint d + ε))

/-! ### Pullback to the source-word experiment -/

example [Fintype X] [Fintype Z] (code : LossyBlockSourceCode X Z n M)
    (S : PMF (Fin n → X)) (d : X → Z → ℝ≥0) :
    meanDistortion (code.reconstructionJoint S) (blockDistortion d) =
      ∑ s, (S s).toReal * (blockDistortion d s (code.reconstruct s) : ℝ) := by
  rw [LossyBlockSourceCode.reconstructionJoint, PMF.channelJoint_deterministicChannel,
    meanDistortion_map]

example (code : LossyBlockSourceCode X Z n M) (S : PMF (Fin n → X))
    (d : X → Z → ℝ≥0) (t : ℝ) :
    excessDistortionProbability (code.reconstructionJoint S) (blockDistortion d) t =
      (S.toOuterMeasure {s | t < (blockDistortion d s (code.reconstruct s) : ℝ)}).toReal := by
  rw [excessDistortionProbability, LossyBlockSourceCode.reconstructionJoint,
    PMF.channelJoint_deterministicChannel, PMF.toOuterMeasure_map_apply]
  rfl

-- Yan et al., RateDistortion.lean at 6ebee5b, lines 152–155 and 4720–4727.
-- With positive length, their extended average and iid weighted sum are finite.
-- The iid weight is the same coordinate product as their probBlock, by PMF.finiteProduct_apply.
example [Fintype X] [Fintype Z] (hn : 0 < n) (p : PMF X)
    (code : LossyBlockSourceCode X Z n M) (d : X → Z → ℝ≥0) :
    meanDistortion (code.reconstructionJoint (PMF.iid p n)) (blockDistortion d) =
      (∑' s : Fin n → X, PMF.iid p n s *
        ((∑ i : Fin n, (d (s i) (code.decoder (code.encoder s) i) : ℝ≥0∞)) / n)).toReal := by
  classical
  have hn' : (n : ℝ≥0) ≠ 0 := by exact_mod_cast hn.ne'
  have hblock (s : Fin n → X) :
      (∑ i : Fin n, (d (s i) (code.decoder (code.encoder s) i) : ℝ≥0∞)) / n =
        (blockDistortion d s (code.reconstruct s) : ℝ≥0∞) := by
    simp only [blockDistortion, LossyBlockSourceCode.reconstruct, ENNReal.coe_div hn',
      ENNReal.ofNNReal_finsetSum, ENNReal.coe_natCast]
  rw [LossyBlockSourceCode.reconstructionJoint, PMF.channelJoint_deterministicChannel,
    meanDistortion_map, tsum_fintype]
  simp only [hblock]
  rw [ENNReal.toReal_sum]
  · simp only [ENNReal.toReal_mul, ENNReal.coe_toReal]
  · intro s _
    exact ENNReal.mul_ne_top ((PMF.iid p n).apply_ne_top s) ENNReal.coe_ne_top

/-! ### Single-letter channel rows for C43 -/

example [Fintype X] [Fintype Z] (p : PMF X) (W : X → PMF Z) (d : X → Z → ℝ≥0) :
    meanDistortion (PMF.channelJoint p W) d =
      ∑ x, (p x).toReal * (∑ z, (W x z).toReal * (d x z : ℝ)) := by
  classical
  rw [meanDistortion, Fintype.sum_prod_type]
  simp only [PMF.channelJoint_apply, ENNReal.toReal_mul, Finset.mul_sum, mul_assoc]

-- At a null input every choice of channel row contributes zero.
example [Fintype Z] (p : PMF X) (x : X) (hx : p x = 0) (row : PMF Z) (d : X → Z → ℝ≥0) :
    (p x).toReal * (∑ z, (row z).toReal * (d x z : ℝ)) = 0 := by
  simp [hx]

/-! ### Two couplings of a fair bit -/

private abbrev fairBit := PMF.uniformOfFintype Bool

private abbrev copiedBit := PMF.channelJoint fairBit (PMF.deterministicChannel id)

private abbrev independentBit := PMF.channelJoint fairBit (fun _ => fairBit)

private def bitMismatch (x z : Bool) : ℝ≥0 := if x = z then 0 else 1

/-- Both copying a fair bit and drawing a fresh fair bit have the same two marginals. -/
example :
    copiedBit.map Prod.fst = independentBit.map Prod.fst ∧
      copiedBit.map Prod.snd = independentBit.map Prod.snd := by
  constructor <;> simp only [copiedBit, independentBit, PMF.channelJoint_map_fst,
    PMF.channelJoint_map_snd, PMF.bind_deterministicChannel, PMF.map_id, PMF.bind_const]

private theorem bitMismatch_outcomes (q : PMF (Bool × Bool)) :
    meanDistortion q bitMismatch = (q (false, true)).toReal + (q (true, false)).toReal ∧
      excessDistortionProbability q bitMismatch 0 =
        (q (false, true)).toReal + (q (true, false)).toReal := by
  classical
  constructor
  · norm_num [meanDistortion, bitMismatch, Fintype.sum_prod_type, Fintype.sum_bool, add_comm]
  · unfold excessDistortionProbability
    rw [PMF.toOuterMeasure_toReal_eq_sum]
    norm_num [Fintype.sum_prod_type, Fintype.sum_bool, Set.indicator_apply, bitMismatch, add_comm]

/-- Copying has zero loss. Independent reconstruction mismatches with probability one half. -/
example :
    (meanDistortion copiedBit bitMismatch = 0 ∧
      excessDistortionProbability copiedBit bitMismatch 0 = 0) ∧
    (meanDistortion independentBit bitMismatch = 1 / 2 ∧
      excessDistortionProbability independentBit bitMismatch 0 = 1 / 2) := by
  obtain ⟨copyMean, copyExcess⟩ := bitMismatch_outcomes copiedBit
  obtain ⟨indepMean, indepExcess⟩ := bitMismatch_outcomes independentBit
  rw [copyMean, copyExcess, indepMean, indepExcess]
  norm_num [copiedBit, independentBit, PMF.channelJoint_apply, PMF.deterministicChannel,
    PMF.pure_apply, fairBit, PMF.uniformOfFintype_apply, ENNReal.toReal_mul]

/-! ### Bounded loss -/

-- Taking a finite supremum supplies a uniform letter bound even for empty alphabets.
example [Fintype X] [Fintype Z] (d : X → Z → ℝ≥0) (s : Fin n → X) (z : Fin n → Z) :
    blockDistortion d s z ≤ Finset.univ.sup (fun u : X × Z => d u.1 u.2) := by
  apply blockDistortion_le
  intro i
  exact Finset.le_sup (f := fun u : X × Z => d u.1 u.2) (Finset.mem_univ (s i, z i))

-- A uniform letter bound gives the support hypothesis for any word-pair law.
example [Fintype X] [Fintype Z] (H : PMF ((Fin n → X) × (Fin n → Z))) (d : X → Z → ℝ≥0)
    {t : ℝ} (ht : 0 ≤ t) {B : ℝ≥0} (hd : ∀ x z, d x z ≤ B) :
    meanDistortion H (blockDistortion d) ≤
      t + (B : ℝ) * excessDistortionProbability H (blockDistortion d) t := by
  apply meanDistortion_le_add_mul_excessDistortionProbability H _ ht
  intro u _
  exact blockDistortion_le d u.1 u.2 fun i => hd (u.1 i) (u.2 i)

-- Here the cost is 3 on impossible outputs. Its support bound is 1, below the threshold 2.
example :
    let H := PMF.pure (false, false)
    let d := fun (_ : Bool) (z : Bool) => if z then (3 : ℝ≥0) else 1
    H (false, true) = 0 ∧ 1 < d false true ∧
      meanDistortion H d ≤ 2 + (1 : ℝ) * excessDistortionProbability H d 2 := by
  dsimp only
  refine ⟨by simp [PMF.pure_apply], by norm_num, ?_⟩
  apply meanDistortion_le_add_mul_excessDistortionProbability _ _ (by norm_num) (B := 1)
  intro u hu
  obtain rfl := (PMF.mem_support_pure_iff _ _).mp hu
  norm_num

/-! ### One-letter deterministic codes -/

private def oneLetterJoint (p : PMF Bool) (code : LossyBlockSourceCode Bool Z 1 M) :=
  code.reconstructionJoint (p.map fun b _ => b)

private theorem oneLetterMean [Fintype Z] (p : PMF Bool)
    (code : LossyBlockSourceCode Bool Z 1 M) (d : Bool → Z → ℝ≥0) :
    meanDistortion (oneLetterJoint p code) (blockDistortion d) =
      ∑ b : Bool, (p b).toReal * (d b (code.reconstruct (fun _ => b) 0) : ℝ) := by
  rw [oneLetterJoint, LossyBlockSourceCode.reconstructionJoint,
    PMF.channelJoint_deterministicChannel, PMF.map_comp, meanDistortion_map]
  simp [blockDistortion]

private theorem oneLetterEvent (p : PMF Bool) (code : LossyBlockSourceCode Bool Z 1 M)
    (d : Bool → Z → ℝ≥0) (P : ℝ → Prop) [DecidablePred P] :
    ((oneLetterJoint p code).toOuterMeasure {u | P (blockDistortion d u.1 u.2 : ℝ)}).toReal =
      ∑ b : Bool, if P (d b (code.reconstruct (fun _ => b) 0) : ℝ) then (p b).toReal else 0 := by
  classical
  rw [oneLetterJoint, LossyBlockSourceCode.reconstructionJoint,
    PMF.channelJoint_deterministicChannel, PMF.map_comp, PMF.toOuterMeasure_map_apply,
    PMF.toOuterMeasure_toReal_eq_sum]
  simp [Set.indicator_apply, Function.comp_def, blockDistortion]

private theorem oneLetterExcess (p : PMF Bool) (code : LossyBlockSourceCode Bool Z 1 M)
    (d : Bool → Z → ℝ≥0) (t : ℝ) :
    excessDistortionProbability (oneLetterJoint p code) (blockDistortion d) t =
      ∑ b : Bool, if t < (d b (code.reconstruct (fun _ => b) 0) : ℝ) then (p b).toReal else 0 :=
  oneLetterEvent p code d (fun r => t < r)

private def alwaysFalse : LossyBlockSourceCode Bool Bool 1 1 :=
  (fun _ => 0, fun _ _ => false)

-- The mean meets the budget, yet the decoder exceeds it on half the source words.
example :
    meanDistortion (oneLetterJoint fairBit alwaysFalse) (blockDistortion bitMismatch) = 1 / 2 ∧
    excessDistortionProbability (oneLetterJoint fairBit alwaysFalse) (blockDistortion bitMismatch)
      (1 / 2) = 1 / 2 := by
  have hfalse (b : Bool) : alwaysFalse.reconstruct (fun _ => b) 0 = false := rfl
  norm_num [oneLetterMean, oneLetterExcess, Fintype.sum_bool, fairBit, PMF.uniformOfFintype_apply,
    hfalse, bitMismatch]

private def quarterTrue : PMF Bool :=
  PMF.ofFintype (fun b => ENNReal.ofReal (if b then (1 / 4 : ℝ) else 3 / 4)) (by
    rw [Fintype.sum_bool, ← ENNReal.ofReal_add (by norm_num) (by norm_num)]
    norm_num)

private def trueLoss (b : Bool) (_ : Unit) : ℝ≥0 := if b then 1 else 0

example :
    let H := oneLetterJoint quarterTrue (unitCode 1)
    let c := blockDistortion trueLoss
    meanDistortion H c = 1 / 4 ∧ excessDistortionProbability H c 0 = 1 / 4 ∧
      excessDistortionProbability H c 1 = 0 := by
  norm_num [oneLetterMean, oneLetterExcess, Fintype.sum_bool, quarterTrue, PMF.ofFintype_apply,
    trueLoss]

private def complementCode : LossyBlockSourceCode Bool Bool 1 2 :=
  (fun s => if s 0 then 1 else 0, fun m _ => decide (m = 0))

private def directedLoss (x z : Bool) : ℝ≥0 :=
  if x = z then 0 else if x then 1 / 2 else 3 / 2

-- The two sampled losses are 3/2 and 1/2. The strict event excludes the tie.
example :
    let H := oneLetterJoint quarterTrue complementCode
    let c := blockDistortion directedLoss
    let reverseCost := blockDistortion (fun x z => directedLoss z x)
    meanDistortion H c = 5 / 4 ∧ excessDistortionProbability H c (1 / 2) = 3 / 4 ∧
      meanDistortion H reverseCost = 3 / 4 ∧
      excessDistortionProbability H reverseCost (1 / 2) = 1 / 4 ∧
      (H.toOuterMeasure {u | (1 / 2 : ℝ) ≤ (c u.1 u.2 : ℝ)}).toReal = 1 := by
  dsimp only
  have hcomp (b : Bool) : complementCode.reconstruct (fun _ => b) 0 = !b := by
    cases b <;> rfl
  rw [oneLetterEvent quarterTrue complementCode directedLoss (fun r => 1 / 2 ≤ r)]
  norm_num [oneLetterMean, oneLetterExcess, Fintype.sum_bool, quarterTrue, PMF.ofFintype_apply,
    hcomp, directedLoss]

/-! ### Whole-word decoding error at threshold zero -/

open Classical in
/-- At positive length, strictly positive Hamming distortion means a whole-word
decoding error, for every source-word law. -/
example {X : Type*} [Fintype X] {n M : ℕ} (hn : 0 < n)
    (code : BlockSourceCode X n M) (S : PMF (Fin n → X)) :
    excessDistortionProbability (LossyBlockSourceCode.reconstructionJoint code S)
        (blockDistortion (fun a b : X => if a = b then 0 else 1)) 0 =
      SourceCode.errorProbability code S := by
  have positive_iff (s z : Fin n → X) :
      (0 : ℝ) < (blockDistortion (fun a b : X => if a = b then 0 else 1) s z : ℝ) ↔
        z ≠ s := by
    change 0 < (∑ i, if s i = z i then (0 : ℝ≥0) else 1) / n ↔ z ≠ s
    rw [div_pos_iff_of_pos_right (Nat.cast_pos.mpr hn),
      Finset.sum_pos_iff_of_nonneg (fun _ _ => zero_le), Function.ne_iff]
    simp only [Finset.mem_univ, true_and]
    apply exists_congr
    intro i
    by_cases h : s i = z i
    · simp [h]
    · simp [h, Ne.symm h]
  rw [excessDistortionProbability, LossyBlockSourceCode.reconstructionJoint,
    PMF.channelJoint_deterministicChannel, PMF.toOuterMeasure_map_apply,
    SourceCode.errorProbability, decodingErrorProbabilityOf_eq_toOuterMeasure]
  apply congrArg ENNReal.toReal
  apply congrArg S.toOuterMeasure
  ext s
  exact positive_iff s (LossyBlockSourceCode.reconstruct code s)

end

end LeanInfoTheory.Examples.LossySourceCoding
