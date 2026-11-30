/-
Copyright © 2026 ECOLE POLYTECHNIQUE FEDERALE DE LAUSANNE (EPFL),
Switzerland, Mathematics of Information Laboratory (MIL).
All rights reserved.

Licensed under the Apache License, Version 2.0.
See the LICENSE file for details.

Author: Serhat Emre Coban
-/

import LeanInfoTheory.Probability.Finite
import Mathlib.Data.Fin.Tuple.Sort

/-!
# Minimum cardinality of a probability cover

For a finite law and a mass threshold `0 < q ≤ 1`, the minimum cover size is
the least number of outcomes needed to carry mass at least `q`. At full mass,
it counts the positive-mass atoms. This is the covering quantity in Shannon's
1948 paper, §7 and Appendix 3, studied in Coban's `Shannon1948Lean`, SC04.
-/

namespace PMF

universe u

variable {A : Type u}

private theorem exists_cover_card [Finite A] (p : PMF A) {q : ℝ} (hq : q ≤ 1) :
    ∃ k : ℕ, ∃ s : Finset A, s.card = k ∧ q ≤ (p.toOuterMeasure (s : Set A)).toReal := by
  classical
  let := Fintype.ofFinite A
  refine ⟨_, Finset.univ, rfl, ?_⟩
  rw [Finset.coe_univ, (p.toOuterMeasure_apply_eq_one_iff _).2 (Set.subset_univ _),
    ENNReal.toReal_one]
  exact hq

/-- The least cardinality of a set of outcomes with mass at least `q`.
For `q > 1` there is no feasible cover and the value is set to zero. -/
noncomputable def minCoverCard [Finite A] (p : PMF A) (q : ℝ) : ℕ := by
  classical
  exact if hq : q ≤ 1 then Nat.find (exists_cover_card p hq) else 0

/-- Every feasible threshold has a minimum-cardinality cover. -/
theorem exists_finset_minCoverCard [Finite A] (p : PMF A) {q : ℝ} (hq : q ≤ 1) :
    ∃ s : Finset A, s.card = p.minCoverCard q ∧ q ≤ (p.toOuterMeasure (s : Set A)).toReal := by
  classical
  rw [minCoverCard, dif_pos hq]
  exact Nat.find_spec (exists_cover_card p hq)

/-- A set carrying at least the target mass bounds the minimum cover size. -/
theorem minCoverCard_le_card [Finite A] (p : PMF A) {q : ℝ} (s : Finset A)
    (hs : q ≤ (p.toOuterMeasure (s : Set A)).toReal) : p.minCoverCard q ≤ s.card := by
  classical
  unfold minCoverCard
  split
  next hq => exact Nat.find_min' (exists_cover_card p hq) ⟨s, rfl, hs⟩
  next => exact Nat.zero_le _

/-- A positive feasible threshold needs at least one outcome. -/
theorem minCoverCard_pos [Finite A] (p : PMF A) {q : ℝ} (hpos : 0 < q) (hq : q ≤ 1) :
    0 < p.minCoverCard q := by
  obtain ⟨s, hcard, hmass⟩ := p.exists_finset_minCoverCard hq
  rw [← hcard, Finset.card_pos]
  by_contra hempty
  rw [Finset.not_nonempty_iff_eq_empty.mp hempty] at hmass
  exact hpos.not_ge (by simpa using hmass)

/-- Raising a feasible threshold cannot decrease the number of outcomes needed. -/
theorem minCoverCard_mono [Finite A] (p : PMF A) {q r : ℝ} (hqr : q ≤ r) (hr : r ≤ 1) :
    p.minCoverCard q ≤ p.minCoverCard r := by
  obtain ⟨s, hcard, hmass⟩ := p.exists_finset_minCoverCard hr
  exact (p.minCoverCard_le_card s (hqr.trans hmass)).trans_eq hcard

/-- At full mass, the minimum cover consists of exactly the positive-mass atoms. -/
theorem minCoverCard_one [Fintype A] (p : PMF A) :
    p.minCoverCard 1 = p.supportFinset.card := by
  classical
  have full : p.toOuterMeasure (Set.univ : Set A) = 1 :=
    (p.toOuterMeasure_apply_eq_one_iff _).2 (Set.subset_univ _)
  apply Nat.le_antisymm
  · apply p.minCoverCard_le_card
    rw [coe_supportFinset, (p.toOuterMeasure_apply_eq_one_iff _).2 Set.Subset.rfl,
      ENNReal.toReal_one]
  · obtain ⟨s, hcard, hmass⟩ := p.exists_finset_minCoverCard (show (1 : ℝ) ≤ 1 from le_rfl)
    have hle : p.toOuterMeasure (s : Set A) ≤ 1 :=
      (p.toOuterMeasure.mono (Set.subset_univ _)).trans_eq full
    have hfull : p.toOuterMeasure (s : Set A) = 1 :=
      (ENNReal.toReal_eq_one_iff _).mp (le_antisymm (by
        simpa only [ENNReal.toReal_one] using ENNReal.toReal_mono ENNReal.one_ne_top hle) hmass)
    have hsub := (p.toOuterMeasure_apply_eq_one_iff _).mp hfull
    rw [← hcard]
    apply Finset.card_le_card
    intro a ha
    exact hsub ((p.mem_supportFinset a).mp ha)

variable [Fintype A]

/-- A finite law admits an enumeration in nonincreasing order of atom mass. -/
theorem exists_antitone_mass_equiv (p : PMF A) :
    ∃ e : Fin (Fintype.card A) ≃ A, Antitone (fun i => p (e i)) := by
  classical
  let e := (Fintype.equivFin A).symm
  let mass (i : Fin (Fintype.card A)) := OrderDual.toDual (p (e i))
  exact ⟨(Tuple.sort mass).trans e, Tuple.monotone_sort mass⟩

/-- For a mass-descending enumeration, the prefix of length `s.card` has mass
at least that of `s`. Equal-mass atoms may appear in any order. -/
theorem toOuterMeasure_le_prefix_of_antitone (p : PMF A) (e : Fin (Fintype.card A) ≃ A)
    (h : Antitone (fun i => p (e i))) (s : Finset A) :
    p.toOuterMeasure (s : Set A) ≤ p.toOuterMeasure {a | (e.symm a).val < s.card} := by
  classical
  let ranks := s.map e.symm.toEmbedding
  have hcard : ranks.card = s.card := Finset.card_map _
  let rank := ranks.orderEmbOfFin hcard
  have hmap : (Finset.univ.map rank.toEmbedding).map e.toEmbedding = s := by
    change (Finset.univ.map (ranks.orderEmbOfFin hcard).toEmbedding).map e.toEmbedding = s
    rw [Finset.map_orderEmbOfFin_univ]
    ext a
    simp [ranks]
  let front := (Fin.castLEEmb s.card_le_univ).trans e.toEmbedding
  have fits (j : ℕ) (hj : j < s.card) : j ≤ (rank ⟨j, hj⟩).val := by
    induction j with
    | zero => exact Nat.zero_le _
    | succ j ih =>
      have hj' := Nat.lt_of_succ_lt hj
      exact Nat.succ_le_of_lt ((ih hj').trans_lt (rank.strictMono
        (show (⟨j, hj'⟩ : Fin s.card) < ⟨j + 1, hj⟩ from Nat.lt_succ_self j)))
  calc
    p.toOuterMeasure (s : Set A) = ∑ i : Fin s.card, p (e (rank i)) := by
      rw [p.toOuterMeasure_apply_finset]
      calc
        _ = ∑ a ∈ (Finset.univ.map rank.toEmbedding).map e.toEmbedding, p a :=
          congrArg (fun t : Finset A => ∑ a ∈ t, p a) hmap.symm
        _ = _ := by
          simp only [Finset.sum_map, Equiv.toEmbedding_apply]
          rfl
    _ ≤ ∑ i : Fin s.card, p (front i) := Finset.sum_le_sum fun i _ => h (fits i.val i.isLt)
    _ = p.toOuterMeasure (Finset.univ.map front : Finset A) := by
      rw [p.toOuterMeasure_apply_finset, Finset.sum_map]
    _ ≤ _ := by
      apply p.toOuterMeasure.mono
      intro a ha
      obtain ⟨i, _, rfl⟩ := Finset.mem_map.mp ha
      change (e.symm (e (Fin.castLE s.card_le_univ i))).val < s.card
      rw [e.symm_apply_apply]
      exact i.isLt

/-- The first prefix length whose accumulated mass reaches `q` in enumeration `e`.
When no prefix reaches `q`, the natural infimum is zero. -/
noncomputable def prefixCoverCard (p : PMF A) (e : Fin (Fintype.card A) ≃ A) (q : ℝ) : ℕ :=
  sInf {k : ℕ | q ≤ (p.toOuterMeasure {a | (e.symm a).val < k}).toReal}

/-- The first cumulative mass at least `q` gives exactly the minimum number of
outcomes needed to cover `q`, for every nonincreasing enumeration. -/
theorem prefixCoverCard_eq_minCoverCard (p : PMF A) (e : Fin (Fintype.card A) ≃ A)
    (h : Antitone (fun i => p (e i))) {q : ℝ} (hq : q ≤ 1) :
    p.prefixCoverCard e q = p.minCoverCard q := by
  classical
  unfold prefixCoverCard
  apply IsLeast.csInf_eq
  constructor
  · obtain ⟨s, hc, hs⟩ := p.exists_finset_minCoverCard hq
    change q ≤ (p.toOuterMeasure {a | (e.symm a).val < p.minCoverCard q}).toReal
    rw [← hc]
    apply hs.trans (ENNReal.toReal_mono _ (p.toOuterMeasure_le_prefix_of_antitone e h s))
    rw [p.toOuterMeasure_apply]
    exact p.tsum_coe_indicator_ne_top _
  · intro k hk
    let t := Finset.univ.filter (fun a => (e.symm a).val < k)
    have ht : (t : Set A) = {a | (e.symm a).val < k} := by ext; simp [t]
    refine (p.minCoverCard_le_card t (ht ▸ hk)).trans ?_
    rw [← Finset.card_range k]
    apply Finset.card_le_card_of_injOn (fun a => (e.symm a).val)
    · intro a ha
      exact Finset.mem_range.mpr (Finset.mem_filter.mp ha).2
    · intro a _ b _ hab
      exact e.symm.injective (Fin.ext hab)

end PMF
