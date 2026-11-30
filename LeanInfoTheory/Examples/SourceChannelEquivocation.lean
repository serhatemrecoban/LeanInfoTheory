/-
Copyright © 2026 ECOLE POLYTECHNIQUE FEDERALE DE LAUSANNE (EPFL),
Switzerland, Mathematics of Information Laboratory (MIL).
All rights reserved.

Licensed under the Apache License, Version 2.0.
See the LICENSE file for details.

Author: Serhat Emre Coban
-/

import LeanInfoTheory.Shannon.SourceChannelEquivocation
import LeanInfoTheory.Shannon.StandardChannelCapacity

/-!
# Source–channel equivocation examples

Each iid source symbol is a pair of fair bits. The encoder sends its first
component through a noiseless binary channel. Conditioning on the output leaves
one bit uncertain per symbol. Conditioning on a fixed reconstruction leaves both.
-/

namespace LeanInfoTheory.Examples.SourceChannelEquivocation

open LeanInfoTheory.Shannon

noncomputable section

private abbrev twoBits := PMF.uniformOfFintype (Bool × Bool)
private abbrev fair := PMF.uniformOfFintype Bool
private abbrev noiseless := PMF.deterministicChannel (id : Bool → Bool)
private abbrev sendFirst {n : ℕ} (s : Fin n → Bool × Bool) (i : Fin n) := (s i).1
private abbrev constantDecoder {n : ℕ} (_ : Fin n → Bool) (_ : Fin n) := (false, false)
private abbrev joint (n : ℕ) := PMF.channelJoint (PMF.iid twoBits n)
  (fun s => PMF.memorylessChannel noiseless n (sendFirst s))

private theorem pair_entropy : entropy twoBits = 2 * Real.log 2 := by
  rw [entropy_uniformOfFintype, Fintype.card_prod, Fintype.card_bool, Nat.cast_mul, Nat.cast_ofNat,
    Real.log_mul (by norm_num) (by norm_num)]
  ring

private theorem first_law : twoBits.map Prod.fst = fair := by
  ext b
  apply (ENNReal.toReal_eq_toReal_iff' (PMF.apply_ne_top _ _) (PMF.apply_ne_top _ _)).mp
  cases b <;> norm_num [PMF.map_apply, tsum_fintype, Fintype.sum_prod_type, Fintype.sum_bool,
    PMF.uniformOfFintype_apply, ENNReal.toReal_add]

private theorem encoded_law (n : ℕ) : (PMF.iid twoBits n).map sendFirst = PMF.iid fair n := by
  change (PMF.finiteProduct (fun _ : Fin n => twoBits)).map
    (fun s i => (s i).1) = PMF.finiteProduct (fun _ : Fin n => fair)
  have h := PMF.finiteProduct_bind_productChannel (fun _ : Fin n => twoBits)
    (fun _ : Fin n => PMF.deterministicChannel (Prod.fst : Bool × Bool → Bool))
  simpa only [PMF.productChannel_deterministicChannel, PMF.bind_deterministicChannel, first_law]
    using h

private theorem joint_graph (n : ℕ) :
    joint n = (PMF.iid twoBits n).map (fun s => (s, sendFirst s)) := by
  have hrows : PMF.memorylessChannel noiseless n = PMF.deterministicChannel id :=
    PMF.productChannel_deterministicChannel (fun _ : Fin n => (id : Bool → Bool))
  change PMF.channelJoint _ (fun s => PMF.memorylessChannel noiseless n (sendFirst s)) = _
  rw [hrows]
  exact PMF.channelJoint_deterministicChannel _ sendFirst

private theorem output_equivocation (n : ℕ) :
    sourceChannelEquivocation twoBits noiseless n sendFirst = n * Real.log 2 := by
  change condEntropy (joint n) = _
  rw [joint_graph, condEntropy_eq, sndMarginal_map_pair,
    entropy_map_injective _ (fun ⦃_ _⦄ h => congrArg Prod.fst h), encoded_law,
    entropy_iid, entropy_iid, pair_entropy, entropy_uniformOfFintype, Fintype.card_bool,
    Nat.cast_ofNat]
  ring

private theorem constant_decoder_equivocation (n : ℕ) :
    condEntropyOf (joint n) Prod.fst (fun z => constantDecoder z.2) = n * (2 * Real.log 2) := by
  have h := mutualInfoOf_le_entropyOf_right (joint n) Prod.fst (fun z => constantDecoder z.2)
  change _ ≤ entropy ((joint n).map (Function.const _ (fun _ : Fin n => (false, false)))) at h
  rw [PMF.map_const, entropy_pure] at h
  have hzero := h.antisymm (mutualInfo_nonneg _)
  rw [mutualInfoOf_eq_entropyOf_sub_condEntropyOf, entropyOf_fst] at hzero
  change entropy ((joint n).map Prod.fst) - _ = 0 at hzero
  rw [PMF.channelJoint_map_fst, entropy_iid, pair_entropy] at hzero
  exact (sub_eq_zero.mp hzero).symm

/-- The source exceeds the one-bit channel capacity by exactly one bit per symbol. -/
example : 0 < channelCapacity noiseless ∧
    entropy twoBits - channelCapacity noiseless = Real.log 2 := by
  rw [channelCapacity_deterministicChannel_id, Fintype.card_bool, Nat.cast_ofNat, pair_entropy]
  exact ⟨Real.log_pos (by norm_num), by ring⟩

/-- At every positive length the channel output leaves one bit uncertain per symbol.
The constant reconstruction of the same transmission leaves both bits uncertain. -/
example (n : ℕ) (hn : 0 < n) :
    sourceChannelEquivocation twoBits noiseless n sendFirst / n = Real.log 2 ∧
      condEntropyOf (joint n) Prod.fst (fun z => constantDecoder z.2) / n = 2 * Real.log 2 := by
  have hn' : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn.ne'
  rw [output_equivocation, constant_decoder_equivocation]
  constructor <;> field_simp

end

namespace OptimalRate

open LeanInfoTheory.Shannon Filter

/-- On a channel with an input-independent output law, every encoder leaves the
full iid entropy uncertain, even at length zero. -/
example {S X Y : Type*} [Fintype S] [Fintype X] [Nonempty X] [Fintype Y]
    (p : PMF S) (q : PMF Y) (n : ℕ) (E : (Fin n → S) → Fin n → X) :
    sourceChannelEquivocation p (fun _ : X => q) n E = (n : ℝ) * entropy p :=
  sourceChannelEquivocation_eq_mul_entropy_of_channelCapacity_eq_zero p _
    (channelCapacity_const (A := X) q) n E

/-- The least limiting equivocation over deterministic encoder families is
attained for every source and channel, in nats per source symbol. -/
example {S X Y : Type*} [Fintype S] [Fintype X] [Nonempty X] [Fintype Y]
    (p : PMF S) (W : X → PMF Y) :
    IsLeast {r : ℝ | ∃ E : ∀ n : ℕ, (Fin n → S) → Fin n → X,
      Tendsto (fun n => sourceChannelEquivocation p W n (E n) / n) atTop (nhds r)}
      (max 0 (entropy p - channelCapacity W)) := by
  refine ⟨exists_encoder_tendsto_sourceChannelEquivocation_div p W, ?_⟩
  rintro r ⟨F, hF⟩
  apply max_le
  · apply le_of_tendsto_of_tendsto tendsto_const_nhds hF
    exact Eventually.of_forall fun n => div_nonneg (condEntropy_nonneg _) (Nat.cast_nonneg n)
  · apply le_of_tendsto_of_tendsto tendsto_const_nhds hF
    filter_upwards [eventually_gt_atTop (0 : ℕ)] with n hn
    apply (le_div_iff₀ (show 0 < (n : ℝ) by exact_mod_cast hn)).2
    rw [mul_comm]
    exact mul_entropy_sub_channelCapacity_le_sourceChannelEquivocation p W n (F n)

end OptimalRate

end LeanInfoTheory.Examples.SourceChannelEquivocation
