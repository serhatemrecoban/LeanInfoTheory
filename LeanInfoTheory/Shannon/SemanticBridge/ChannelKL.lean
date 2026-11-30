/-
Copyright © 2026 ECOLE POLYTECHNIQUE FEDERALE DE LAUSANNE (EPFL),
Switzerland, Mathematics of Information Laboratory (MIL).
All rights reserved.

Licensed under the Apache License, Version 2.0.
See the LICENSE file for details.

Author: Serhat Emre Coban
-/

import LeanInfoTheory.Shannon.SemanticBridge.ConditionalKL

/-!
# Channel relative entropy against a fixed output law

The average divergence of a channel's rows from an arbitrary output law
splits into mutual information and the divergence of the actual output law.
The identity is unconditional in `ENNReal`.
-/

namespace LeanInfoTheory.Shannon

open MeasureTheory
open scoped ENNReal

private theorem klDiv_map_swap
    {X Y : Type*} [Finite X] [Finite Y]
    [MeasurableSpace X] [MeasurableSingletonClass X]
    [MeasurableSpace Y] [MeasurableSingletonClass Y] (p q : PMF (X × Y)) :
    InformationTheory.klDiv (p.map Prod.swap).toMeasure (q.map Prod.swap).toMeasure =
      InformationTheory.klDiv p.toMeasure q.toMeasure := by
  apply le_antisymm (klDiv_map_le p q Prod.swap)
  simpa only [PMF.map_comp, show @Prod.swap Y X ∘ @Prod.swap X Y = id from rfl, PMF.map_id]
    using (klDiv_map_le (p.map Prod.swap) (q.map Prod.swap) Prod.swap)

/-- The conditional KL divergence from a channel to a fixed output law is the
mutual information plus the divergence of the induced output from that law.
An active row outside the comparison support makes both sides infinite. -/
theorem conditionalKlDiv_const_eq_mutualInfo_add_klDiv
    {X Y : Type*} [Fintype X] [Fintype Y]
    [MeasurableSpace X] [MeasurableSingletonClass X]
    [MeasurableSpace Y] [MeasurableSingletonClass Y]
    (p : PMF X) (W : X → PMF Y) (q : PMF Y) :
    conditionalKlDiv p W (fun _ => q) = ENNReal.ofReal (mutualInfo (PMF.channelJoint p W)) +
      InformationTheory.klDiv (p.bind W).toMeasure q.toMeasure := by
  let j := PMF.channelJoint p W
  have hfst : fstMarginal j = p := PMF.channelJoint_map_fst p W
  have hsnd : sndMarginal j = p.bind W := PMF.channelJoint_map_snd p W
  -- Factoring the swapped joint takes the reference law out of the conditional term.
  have chain (r : PMF Y) :
      conditionalKlDiv p W (fun _ => r) =
        InformationTheory.klDiv (p.bind W).toMeasure r.toMeasure +
          conditionalKlDiv (p.bind W) (condFstGivenSndChannel j) (fun _ => p) := by
    change InformationTheory.klDiv j.toMeasure (indepProd p r).toMeasure = _
    rw [← klDiv_map_swap j (indepProd p r), indepProd_map_swap,
      ← channelJoint_condFstGivenSndChannel, hsnd]
    exact klDiv_channelJoint_eq_add_conditionalKlDiv (p.bind W) r _ (fun _ => p)
  have finiteMI := InformationTheory.klDiv_ne_top
    (joint_toMeasure_absolutelyContinuous_indepProd_marginals j) Integrable.of_finite
  have center := ENNReal.ofReal_toReal finiteMI
  rw [← mutualInfo_eq_toReal_klDiv_joint_indepProd j, hfst, hsnd] at center
  have atOutput := chain (p.bind W)
  rw [InformationTheory.klDiv_self, zero_add] at atOutput
  rw [chain, ← atOutput, add_comm]
  exact congrArg (· + InformationTheory.klDiv (p.bind W).toMeasure q.toMeasure) center.symm

end LeanInfoTheory.Shannon
