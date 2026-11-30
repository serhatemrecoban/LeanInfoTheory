/-
Copyright © 2026 ECOLE POLYTECHNIQUE FEDERALE DE LAUSANNE (EPFL),
Switzerland, Mathematics of Information Laboratory (MIL).
All rights reserved.

Licensed under the Apache License, Version 2.0.
See the LICENSE file for details.

Author: Serhat Emre Coban
-/

import LeanInfoTheory.Probability.FiniteMixture
import LeanInfoTheory.Shannon.ChannelCapacity
import LeanInfoTheory.Shannon.SemanticBridge.ChannelKL

/-!
# Relative entropy of channel rows at capacity

For a finite channel, a prior attains capacity exactly when the divergence of
every row from its induced output is at most that prior's mutual information.
At an optimum, every row is dominated by the output law and each active row
has divergence equal to capacity. Divergences are measured in nats in `ENNReal`.

The proof perturbs a maximizing prior toward each point input and takes the
limit through positive mixtures. See Polyanskiy and Wu, §§5.2–5.3.
-/

namespace LeanInfoTheory.Shannon

open Filter InformationTheory
open scoped BigOperators ENNReal NNReal

universe u v

private theorem klDiv_le_of_binaryMixture_right {Y : Type*} [Finite Y]
    [MeasurableSpace Y] [MeasurableSingletonClass Y] (R q : PMF Y) (C : ℝ)
    (h : ∀ (t : NNReal) (_ : 0 < t) (ht : t < 1), InformationTheory.klDiv R.toMeasure
      (PMF.binaryMixture t ht.le R q).toMeasure ≤ ENNReal.ofReal C) :
    InformationTheory.klDiv R.toMeasure q.toMeasure ≤ ENNReal.ofReal C := by
  classical
  let := Fintype.ofFinite Y
  -- Dyadic mixtures approach the candidate output while giving the row positive weight.
  let t (n : ℕ) : NNReal := (1 / 2) ^ (n + 1)
  have tpos (n : ℕ) : 0 < t n := pow_pos (by norm_num) _
  have tlt (n : ℕ) : t n < 1 := pow_lt_one₀ (by norm_num) (by norm_num) (by omega)
  let Q (n : ℕ) := PMF.binaryMixture (t n) (tlt n).le R q
  have bound (n : ℕ) : InformationTheory.klDiv R.toMeasure (Q n).toMeasure ≤ ENNReal.ofReal C :=
    h _ (tpos n) (tlt n)
  have finite (n : ℕ) : InformationTheory.klDiv R.toMeasure (Q n).toMeasure ≠ ⊤ :=
    ne_top_of_le_ne_top ENNReal.ofReal_ne_top (bound n)
  have support (n : ℕ) : R.support ⊆ (Q n).support :=
    (klDiv_pmf_ne_top_iff_support_subset R (Q n)).1 (finite n)
  have realBound (n : ℕ) :
      ∑ y, (R y).toReal * Real.log ((R y).toReal / (Q n y).toReal) ≤ (ENNReal.ofReal C).toReal := by
    have hb := (ENNReal.toReal_le_toReal (finite n) ENNReal.ofReal_ne_top).2 (bound n)
    rw [toReal_klDiv_pmf_eq_sum R (Q n)
      ((toMeasure_absolutelyContinuous_iff_support_subset _ _).2 (support n))] at hb
    simpa only [ENNReal.toReal_div] using hb
  have tlim : Tendsto (fun n : ℕ => (t n : ℝ)) atTop (nhds 0) := by
    have hp := tendsto_pow_atTop_nhds_zero_of_lt_one
      (show (0 : ℝ) ≤ 1 / 2 by norm_num) (show (1 / 2 : ℝ) < 1 by norm_num)
    simpa [t, Function.comp_def, one_div] using hp.comp (Filter.tendsto_add_atTop_nat 1)
  have massLimit (y : Y) : Tendsto (fun n => (Q n y).toReal) atTop (nhds (q y).toReal) := by
    have hh := (tlim.mul_const (R y).toReal).add
      (((tendsto_const_nhds (x := (1 : ℝ))).sub tlim).mul_const (q y).toReal)
    convert hh using 1
    · funext n
      rw [show Q n y = _ from PMF.binaryMixture_apply _ _ R q y,
        ENNReal.toReal_add (ENNReal.mul_ne_top ENNReal.coe_ne_top (R.apply_ne_top y))
          (ENNReal.mul_ne_top ENNReal.coe_ne_top (q.apply_ne_top y))]
      simp only [ENNReal.toReal_mul, ENNReal.coe_toReal, NNReal.coe_sub (tlt n).le, NNReal.coe_one]
    · simp
  -- Bounded cross entropy bounds each nonnegative atom contribution.
  let K := (ENNReal.ofReal C).toReal - ∑ y, (R y).toReal * Real.log (R y).toReal
  have crossBound (n : ℕ) : ∑ y, (R y).toReal * (-Real.log (Q n y).toReal) ≤ K := by
    have heq :
        ∑ y, (R y).toReal * (-Real.log (Q n y).toReal) =
          (∑ y, (R y).toReal * Real.log ((R y).toReal / (Q n y).toReal)) -
            ∑ y, (R y).toReal * Real.log (R y).toReal := by
      rw [← Finset.sum_sub_distrib]
      apply Finset.sum_congr rfl
      intro y _
      by_cases hr : R y = 0
      · simp [hr]
      · have hm := ((Q n).mem_support_iff y).1 (support n ((R.mem_support_iff y).2 hr))
        rw [Real.log_div (ENNReal.toReal_ne_zero.2 ⟨hr, R.apply_ne_top _⟩)
          (ENNReal.toReal_ne_zero.2 ⟨hm, (Q n).apply_ne_top _⟩)]
        ring
    rw [heq]
    exact sub_le_sub_right (realBound n) _
  -- Each summand in the cross entropy is nonnegative, so the total bounds every active atom.
  have dominates : R.support ⊆ q.support := by
    intro y hy
    have hr : 0 < (R y).toReal := ENNReal.toReal_pos ((R.mem_support_iff y).1 hy) (R.apply_ne_top _)
    have lower (n : ℕ) : Real.exp (-K / (R y).toReal) ≤ (Q n y).toReal := by
      have hterm := Finset.single_le_sum (f := fun z => (R z).toReal * (-Real.log (Q n z).toReal))
        (fun z _ => mul_nonneg ENNReal.toReal_nonneg
          (neg_nonneg.2 (Real.log_nonpos ENNReal.toReal_nonneg ((Q n).toReal_le_one z))))
        (Finset.mem_univ y)
      have hm : 0 < (Q n y).toReal := ENNReal.toReal_pos
        (((Q n).mem_support_iff y).1 (support n hy)) ((Q n).apply_ne_top _)
      rw [← Real.exp_log hm, Real.exp_le_exp, div_le_iff₀ hr]
      linarith only [hterm.trans (crossBound n)]
    have hq := ge_of_tendsto' (massLimit y) lower
    apply (q.mem_support_iff y).2
    intro hzero
    simp only [hzero, ENNReal.toReal_zero, not_le_of_gt (Real.exp_pos _)] at hq
  -- On this support all logarithms in the finite expansion are continuous.
  have fin := (klDiv_pmf_ne_top_iff_support_subset R q).2 dominates
  apply (ENNReal.toReal_le_toReal fin ENNReal.ofReal_ne_top).1
  rw [toReal_klDiv_pmf_eq_sum R q
    ((toMeasure_absolutelyContinuous_iff_support_subset _ _).2 dominates)]
  simp only [ENNReal.toReal_div]
  refine le_of_tendsto' (x := atTop) ?_ realBound
  apply tendsto_finsetSum
  intro y _
  by_cases hr : R y = 0
  · simp [hr]
  · have hr' := ENNReal.toReal_ne_zero.2 ⟨hr, R.apply_ne_top _⟩
    have hq' := ENNReal.toReal_ne_zero.2
      ⟨(q.mem_support_iff y).1 (dominates ((R.mem_support_iff y).2 hr)), q.apply_ne_top _⟩
    exact (((tendsto_const_nhds (x := (R y).toReal)).div (massLimit y) hq').log
      (div_ne_zero hr' hq')).const_mul _

variable {A : Type u} {B : Type v} [Fintype A] [Nonempty A] [Fintype B]
    [MeasurableSpace B] [MeasurableSingletonClass B]

omit [Nonempty A] in
private theorem sum_mul_klDiv_row_eq (p : PMF A) (W : A → PMF B) (q : PMF B) :
    ∑ a, p a * InformationTheory.klDiv (W a).toMeasure q.toMeasure =
      ENNReal.ofReal (mutualInfo (PMF.channelJoint p W)) +
        InformationTheory.klDiv (p.bind W).toMeasure q.toMeasure := by
  let : MeasurableSpace A := ⊤
  have : MeasurableSingletonClass A := ⟨fun _ => trivial⟩
  rw [← conditionalKlDiv_eq_sum p W (fun _ => q)]
  exact conditionalKlDiv_const_eq_mutualInfo_add_klDiv p W q

private theorem klDiv_row_binaryMixture_le_of_optimal
    (p : PMF A) (W : A → PMF B)
    (hp : mutualInfo (PMF.channelJoint p W) = channelCapacity W)
    (x : A) (t : NNReal) (ht₀ : 0 < t) (ht₁ : t < 1) :
    InformationTheory.klDiv (W x).toMeasure
      (PMF.binaryMixture t ht₁.le (W x) (p.bind W)).toMeasure ≤
        ENNReal.ofReal (channelCapacity W) := by
  classical
  let s := PMF.binaryMixture t ht₁.le (PMF.pure x) p
  let q := PMF.binaryMixture t ht₁.le (W x) (p.bind W)
  let d (a : A) := InformationTheory.klDiv (W a).toMeasure q.toMeasure
  let c := ENNReal.ofReal (channelCapacity W)
  have output : s.bind W = q := by
    dsimp only [s, q, PMF.binaryMixture]
    rw [PMF.bind_bind]
    congr 1
    funext b
    cases b <;> simp [PMF.pure_bind]
  have original : c ≤ ∑ a, p a * d a := by
    rw [show (∑ a, p a * d a) = _ from sum_mul_klDiv_row_eq p W q, hp]
    exact le_self_add
  have mixture : (∑ a, s a * d a) ≤ c := by
    rw [show (∑ a, s a * d a) = _ from sum_mul_klDiv_row_eq s W q, output,
      InformationTheory.klDiv_self, add_zero]
    exact ENNReal.ofReal_le_ofReal (mutualInfo_channelJoint_le_channelCapacity s W)
  have linear : ∑ a, s a * d a =
      (t : ENNReal) * d x + ((1 - t : NNReal) : ENNReal) * ∑ a, p a * d a := by
    have mass (a : A) : s a =
        (t : ENNReal) * PMF.pure x a + ((1 - t : NNReal) : ENNReal) * p a :=
      PMF.binaryMixture_apply t ht₁.le (PMF.pure x) p a
    simp only [mass, add_mul, mul_assoc,
      Finset.sum_add_distrib, ← Finset.mul_sum]
    simp [PMF.pure_apply, ite_mul]
  have total : (t : ENNReal) + ((1 - t : NNReal) : ENNReal) = 1 := by
    rw [← ENNReal.coe_add, add_tsub_cancel_of_le ht₁.le, ENNReal.coe_one]
  change d x ≤ c
  apply (ENNReal.mul_le_mul_iff_right (ENNReal.coe_ne_zero.mpr ht₀.ne') ENNReal.coe_ne_top).mp
  apply (ENNReal.add_le_add_iff_right
    (ENNReal.mul_ne_top ENNReal.coe_ne_top (ENNReal.ofReal_ne_top))).mp
  calc
    (t : ENNReal) * d x + ((1 - t : NNReal) : ENNReal) * c
        ≤ (t : ENNReal) * d x + ((1 - t : NNReal) : ENNReal) * ∑ a, p a * d a :=
      by gcongr
    _ ≤ c := linear ▸ mixture
    _ = _ := by rw [← add_mul, total, one_mul]

/-- Against an optimal output law, every channel row has divergence at most
capacity, including rows whose input has zero prior mass. -/
theorem klDiv_row_le_channelCapacity_of_mutualInfo_eq
    (p : PMF A) (W : A → PMF B) (hp : mutualInfo (PMF.channelJoint p W) = channelCapacity W)
    (x : A) : klDiv (W x).toMeasure (p.bind W).toMeasure ≤ ENNReal.ofReal (channelCapacity W) :=
  klDiv_le_of_binaryMixture_right (W x) (p.bind W) (channelCapacity W)
    (klDiv_row_binaryMixture_le_of_optimal p W hp x)

/-- Each row used with positive probability by a capacity-achieving input has KL
divergence exactly equal to capacity against that input's output law. -/
theorem klDiv_row_eq_channelCapacity_of_mem_support
    (p : PMF A) (W : A → PMF B) (hp : mutualInfo (PMF.channelJoint p W) = channelCapacity W)
    {x : A} (hx : x ∈ p.support) :
    klDiv (W x).toMeasure (p.bind W).toMeasure = ENNReal.ofReal (channelCapacity W) := by
  classical
  let d (a : A) := klDiv (W a).toMeasure (p.bind W).toMeasure
  have bound (a : A) : d a ≤ ENNReal.ofReal (channelCapacity W) :=
    klDiv_row_le_channelCapacity_of_mutualInfo_eq p W hp a
  have finite (a : A) : d a ≠ ⊤ := (lt_of_le_of_lt (bound a) ENNReal.ofReal_lt_top).ne
  have weighted := sum_mul_klDiv_row_eq p W (p.bind W)
  rw [InformationTheory.klDiv_self, add_zero, hp] at weighted
  change ∑ a, p a * d a = _ at weighted
  have equalSum := congrArg ENNReal.toReal weighted
  rw [ENNReal.toReal_sum (fun a _ => ENNReal.mul_ne_top (p.apply_ne_top a) (finite a)),
    ENNReal.toReal_ofReal (channelCapacity_nonneg W)] at equalSum
  conv_lhs at equalSum => simp only [ENNReal.toReal_mul]
  have point (a : A) : (p a).toReal * (d a).toReal ≤ (p a).toReal * channelCapacity W := by
    apply mul_le_mul_of_nonneg_left _ ENNReal.toReal_nonneg
    exact (ENNReal.toReal_mono ENNReal.ofReal_ne_top (bound a)).trans_eq
      (ENNReal.toReal_ofReal (channelCapacity_nonneg W))
  have totals : ∑ a, (p a).toReal * (d a).toReal = ∑ a, (p a).toReal * channelCapacity W := by
    rw [← Finset.sum_mul, p.sum_toReal, one_mul, equalSum]
  have term := (Finset.sum_eq_sum_iff_of_le (fun a _ => point a)).1 totals x (Finset.mem_univ x)
  have mass : (p x).toReal ≠ 0 := (ENNReal.toReal_pos ((p.mem_support_iff x).mp hx)
    (p.apply_ne_top x)).ne'
  apply (ENNReal.toReal_eq_toReal_iff' (finite x) ENNReal.ofReal_ne_top).mp
  rw [ENNReal.toReal_ofReal (channelCapacity_nonneg W)]
  exact mul_left_cancel₀ mass term

/-- An input law attains capacity exactly when all rows, including unused ones,
have divergence against its output bounded by that input's own mutual information. -/
theorem mutualInfo_channelJoint_eq_channelCapacity_iff_klDiv_row_le
    (p : PMF A) (W : A → PMF B) :
    mutualInfo (PMF.channelJoint p W) = channelCapacity W ↔
      ∀ x, klDiv (W x).toMeasure (p.bind W).toMeasure ≤
        ENNReal.ofReal (mutualInfo (PMF.channelJoint p W)) := by
  constructor
  · intro hp x
    rw [hp]
    exact klDiv_row_le_channelCapacity_of_mutualInfo_eq p W hp x
  · intro rows
    apply (mutualInfo_channelJoint_le_channelCapacity p W).antisymm
    apply (channelCapacity_le_iff W _).2
    intro r
    apply (ENNReal.ofReal_le_ofReal_iff (mutualInfo_nonneg _)).mp
    calc
      ENNReal.ofReal (mutualInfo (PMF.channelJoint r W))
          ≤ ∑ x, r x * klDiv (W x).toMeasure (p.bind W).toMeasure := by
            rw [sum_mul_klDiv_row_eq]
            exact le_self_add
      _ ≤ ∑ x, r x * ENNReal.ofReal (mutualInfo (PMF.channelJoint p W)) :=
        Finset.sum_le_sum (fun x _ => mul_le_mul_right (rows x) (r x))
      _ = _ := by
        rw [← Finset.sum_mul, show (∑ x, r x) = 1 by simpa using r.tsum_coe, one_mul]

end LeanInfoTheory.Shannon
