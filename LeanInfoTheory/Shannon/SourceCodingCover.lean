/-
Copyright © 2026 ECOLE POLYTECHNIQUE FEDERALE DE LAUSANNE (EPFL),
Switzerland, Mathematics of Information Laboratory (MIL).
All rights reserved.

Licensed under the Apache License, Version 2.0.
See the LICENSE file for details.

Author: Serhat Emre Coban
-/

import LeanInfoTheory.Probability.FiniteCover
import LeanInfoTheory.Shannon.SourceCoding

/-!
# Minimum covers and fixed-length source codes

The least number of messages required for success probability at least `q`
is the minimum cardinality of a set of source outcomes of mass at least `q`.
The decoder is total and its success set may include additional outcomes.
-/

namespace LeanInfoTheory.Shannon

/-- A finite source law admits a deterministic code with error at most `1 - q`
exactly when the message budget is at least its minimum `q`-cover size.
This includes a zero budget and the full-mass threshold. -/
theorem exists_sourceCode_errorProbability_le_iff_minCoverCard_le
    {A : Type*} [Finite A] (p : PMF A) {q : ℝ} (hpos : 0 < q) (hq : q ≤ 1) (M : ℕ) :
    (∃ c : SourceCode A M, c.errorProbability p ≤ 1 - q) ↔ p.minCoverCard q ≤ M := by
  classical
  let := Fintype.ofFinite A
  constructor
  · rintro ⟨c, hc⟩
    apply (p.minCoverCard_le_card c.successSet ?_).trans c.card_successSet_le
    rw [c.successProbability_eq_one_sub_errorProbability]
    linarith
  · intro hM
    obtain ⟨s, hcard, hmass⟩ := p.exists_finset_minCoverCard hq
    obtain ⟨c, _, hc⟩ := exists_sourceCode_errorProbability_le p s (hcard.trans_le hM)
      ((p.minCoverCard_pos hpos hq).trans_le hM)
    refine ⟨c, hc.trans ?_⟩
    let : MeasurableSpace A := ⊤
    have total := MeasureTheory.probReal_add_probReal_compl (μ := p.toMeasure)
      (s := (s : Set A)) MeasurableSet.of_discrete
    simp only [MeasureTheory.Measure.real, PMF.toMeasure_apply_eq_toOuterMeasure] at total
    linarith

/-- Zero-error fixed-length coding needs exactly one available message per
supported outcome. Source values of mass zero do not increase this budget. -/
theorem exists_sourceCode_errorProbability_eq_zero_iff_supportFinset_card_le
    {A : Type*} [Fintype A] (p : PMF A) (M : ℕ) :
    (∃ c : SourceCode A M, c.errorProbability p = 0) ↔ p.supportFinset.card ≤ M := by
  have iffAtOne := exists_sourceCode_errorProbability_le_iff_minCoverCard_le
    p (q := 1) zero_lt_one le_rfl M
  rw [sub_self, p.minCoverCard_one] at iffAtOne
  constructor
  · rintro ⟨c, hc⟩
    exact iffAtOne.mp ⟨c, hc.le⟩
  · intro h
    obtain ⟨c, hc⟩ := iffAtOne.mpr h
    exact ⟨c, hc.antisymm (decodingErrorProbabilityOf_nonneg _ _ _ _)⟩

end LeanInfoTheory.Shannon
