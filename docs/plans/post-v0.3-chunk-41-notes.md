# C41 — Finite source laws, channels and iid concentration

## C41.01 — Translating a finite source and channel

A source law `p : PMF X` and a channel `W : X → PMF Y` determine a joint law `J` on `X × Y`. The first projection recovers `p` and the second has law `p.bind W`. Yan et al. and LeanInfoTheory use the same bind/map construction. Their information interfaces differ in the result type and in how they express finiteness. The dictionary below gives a caller enough information to move between the two statements. [Approved C41 plan](post-v0.3-chunk-41.md#c4101--record-the-translation-dictionary)

### Sources and qualification

| Input | Identity and evidence |
| --- | --- |
| LeanInfoTheory | Checkout `.worktrees/s8api`, mathematical HEAD `98517f7292e824f89a8ea42f19ba5105c068b9c7`, tree `f215ce59032576b2e388a1b24a974554274bdc66`. Lean 4.33.1 and mathlib `0df444a360eaa60ab8c11dca51a86af692955474`. All nine dependency checkouts matched their manifest revisions at intake. The current inventory has 964 supported declarations in 87 modules, 94 reviewed simp names and 92 lightweight-root exports. The workflow, tests, review documentation, roadmap and chunk plan form the local working delta. [Manifest][inventory] · [Dependency pins][local-pins] |
| Frozen release | v0.3.0 at `d12af2d34d49ee493f55c8924cebff815b2953be` preserves 918 declarations in 77 modules. The checks retain the separate 601-, 811- and 918-declaration contracts. The integrated development surface adds 46 declarations and 10 modules beyond v0.3.0. [Compatibility guide][compat] |
| Upstream | Fubin Yan, Ruxuan Dong, Ruoxuan Shi, Duolei Wang and Kenneth W. Shum, `rate_distortion_lean4` at `6ebee5bca945015ec2964ea94148e6de3857959d`, tree `52c46c4e32e25871f944723dbe44c6a5082856cf`. The read-only local checkout is a sibling of `s8api`, at `../fubin-rate-distortion-6ebee5b` when reading from the integrated checkout. The 290,048 bytes of `RateDistortion.lean` have SHA-256 `4249cf42ccdbd2e4b37457c2812e9c58c92a8c43d6caa5ccce79dde468f1c06e`. Upstream pins Lean 4.28.0 and mathlib `8f9d9cff6bd728b17a24e163c9402775d9e6a365`. Declaration statements and the authors’ build log supply the upstream evidence. This note credits their definitions and theorems. [Source][up] · [Toolchain][up-tool] · [Dependency pins][up-pins] · [Authors’ build log][up-log] |

The recorder delivered both the roadmap and the C41 plan, refused the roadmap as the plan, passed 12 rendered-request cases and nine negative controls, and passed 195 regression tests with one Windows symlink-permission skip. The native reviewer assessed all 13 proposed criteria as satisfied. The lead approved the reviewed revision 2 bytes `2aa5404d829f7f9167c1771e52de327b5cfd2d8fbfb04641868ef1b913780338`. Updating the reserved status line to Approved preserved the normative SHA-256 `5265b0a036e788283cc9ee3c199153e51c260b17a99744bc820ca9e986de05e8`. In the checkout’s private `.lit-review/setup/` store, `c41-workflow-qualification/sha256-index.json`, `c41-workflow-qualification/regression/full-suite.json`, `c41-plan-r2/reconciliation-pointer.json` and `c41-execution-authority/approved-status.json` identify the separate records.

The compatibility replay passed in two supported groups. Retention detected a renamed binder in the 918 contract, a lost declaration, a changed simp attribute and a leaked root alias. The first growth run stopped early because 14 links in the development README pointed to sources absent from the frozen fixture. A fresh growth run paired that surface with the maintenance README from `d83272103f81aa278e6a49d1a6c078958dad404e`. Only the README differed between the two positive fixture trees. At clean fixture commit `89f8e4fcebec9962eaa923ae14c760198bd9e0af`, development accepted exactly one addition, all 601/811/918 released declarations were retained, and exact publication rejected the extra compiled declaration. The focused, umbrella and lightweight consumers passed, both missing import approvals triggered their respective refusals, and the full development suite passed with all 13 guide examples and final hygiene. The first attempt and retry are indexed under `c41-workflow-qualification/development-fixture/` as `baseline-98517f7-attempt-1.json` and `baseline-98517f7-growth-retry-2.json`. The retry index SHA-256 is `f375ddb8c105a847a0fdc825b29bf7857befc9b6cdf1a039129de91b75a48356`. These observations qualify the isolated fixture. The development checkout has its own step validations.

### PMFs, words and projections

The authors’ `RateDistortion` is a section. The upstream names below are root-level. The two type parameters can have independent universes. In the table, `x : X`, `y : Y`, `p : PMF X`, `q : PMF Y`, `W : X → PMF Y`, `J : PMF (X × Y)`, and `n : ℕ`. A PMF atom has type `ENNReal`. Its mass is a probability, with no logarithmic unit. Local names beginning with `Shannon.` below abbreviate `LeanInfoTheory.Shannon.`. [Upstream section variables][section]

| Upstream declaration and arguments | Local counterpart and equality |
| --- | --- |
| [`induced_joint p W`][joint] | `PMF.channelJoint p W : PMF (X × Y)`. Both definitions reduce to `p.bind fun x => (W x).map fun y => (x, y)`. [FiniteChannel][local-joint] |
| [`induced_joint_apply p W x y`][atom] | `PMF.channelJoint_apply p W x y` gives `J (x, y) = p x * W x y` for the induced joint. [Local atom law][local-atom] |
| [`induced_joint_fst p W`][fst] | `PMF.channelJoint_map_fst p W` gives `J.map Prod.fst = p`. The local abbreviation for this pushforward is `Shannon.fstMarginal J`. [First projection][local-fst] · [Marginals][marginals] |
| [`induced_joint_snd_apply p W y`][snd-apply] and [`induced_joint_snd p W`][snd] | `PMF.channelJoint_map_snd p W` gives `J.map Prod.snd = p.bind W`. The finite output atom is `∑ x, p x * W x y` by `PMF.bind_apply` and `tsum_fintype`. The local abbreviation for the second projection is `Shannon.sndMarginal J`. [Second projection][local-snd] |
| [`fstMarginal_apply J x`][up-fst-atom] and [`sndMarginal_apply J y`][up-snd-atom] | For any joint, local `Shannon.fstMarginal_apply` sums over the second coordinate (`[Fintype Y]`), and `Shannon.sndMarginal_apply` sums over the first (`[Fintype X]`). These specialize to the channel projections above. [First marginal atom][local-fst-atom] · [Second marginal atom][local-snd-atom] |
| [`Xblock n X`][words] and [`Yblock n Y`][repro-words] | Both are function types, respectively `Fin n → X` and `Fin n → Y`. The input and reconstruction alphabets can differ. |
| [`probBlock n p w`][word-atom], [`iidBlockPMF n p`][iid] and [`iidBlockPMF_apply n p w`][iid-atom] | For `w : Fin n → X`, both sides assign mass `∏ i : Fin n, p (w i)`. Locally `PMF.iid p n` unfolds to `PMF.finiteProduct (fun _ : Fin n => p)`. Apply `PMF.finiteProduct_apply`. Note the reversed order of `p` and `n`. [Iid][local-iid] · [Finite product][local-product] |

The local joint constructor and both projection laws work for arbitrary types, without enumerating either alphabet. Upstream `induced_joint` also needs only the two PMF arguments. Its atom and projection **theorems** carry `Fintype` and `DecidableEq` instances for both alphabets from the finite proof context. Both independent-product constructors below work for arbitrary types. The upstream product atom theorem carries the finite-context instances, whereas the local product atom theorem works for arbitrary types. [Upstream theorem diagnostics][up-log] · [Local projection proofs][local-fst]

The word types have no class arguments. The position product `probBlock` uses the canonical finite index and needs no alphabet instances. Upstream `iidBlockPMF` and `iidBlockPMF_apply` take both `[Fintype X]` and `[DecidableEq X]`. Locally `PMF.iid` takes `[Fintype X]`, and `finiteProduct_apply` uses a finite index and finite coordinate alphabets. Both laws include length zero, where there is one empty word and its mass is the empty product one. A positive length matters when dividing by `n` to form a per-letter quantity, as in upstream `blockDistortion`. A supplied PMF has nonempty support, so one can choose a supported input and then a supported value from its channel row. A total reconstruction into a positive-length word needs an available output letter when a default word is required. Changing a channel row outside the source support preserves the joint and hence both projections. `PMF.channelJoint_eq_iff_eq_on_support` states the exact criterion. [Positive-length average][block-loss] · [Upstream nonempty witnesses][nonempty] · [Support nonemptiness][support-nonempty] · [Equality on support][local-null]

### Independence and information in nats

Let `J₁ = J.map Prod.fst`, `J₂ = J.map Prod.snd`, and let `Q` be the independent product of these two specific marginals.

| Upstream declaration and arguments | Local counterpart, result type and units |
| --- | --- |
| [`product_pmf p q`][indep] and [`product_pmf_apply p q x y`][indep-atom] | `Shannon.indepProd p q : PMF (X × Y)` uses `p.bind fun x => q.map fun y => (x, y)`. The local `indepProd_apply` gives mass `p x * q y`. [Product][local-indep] · [Product atom][local-indep-atom] |
| [`kl_divergence P R`][kl] for `P R : PMF A` | `InformationTheory.klDiv P.toMeasure R.toMeasure : ENNReal` in nats, possibly `⊤`. Upstream installs `MeasurableSpace A := ⊤` inside the definition. Use the discrete space on the **pair type** when `A = X × Y`. [Pinned mathlib definition][math-kl] |
| [`mutual_information J`][mi] | Upstream computes `kl_divergence J Q : ENNReal`. The local KL expression in the preceding row with `P = J` and `R = Q` has the same direction. [Local unconditional KL bridge][local-kl] |
| [`shannonEntropy P`][entropy] and [`mutualInformationEntropy J`][ent-mi] | Both finite entropies sum `Real.negMulLog (P x).toReal`. Both real MI expressions are `H(J₁) + H(J₂) − H(J)`, in nats. Local `Shannon.entropy` requires `[Fintype A]` and `Shannon.mutualInfo J : ℝ` requires `[Fintype X] [Fintype Y]`. The entropy definitions need no measurable structure. [Entropy][local-entropy] · [Algebraic MI][local-mi] |
| [`support_joint_subset_product_marginals J`][support] | `J.support ⊆ Q.support`. For the channel-induced joint, `Shannon.support_channelJoint_subset_indepProd p W` gives this inclusion directly with marginals `p` and `p.bind W`. For arbitrary `J`, the local product bridge gives absolute continuity, and the finite discrete PMF equivalence gives support inclusion. [Channel support][local-support] · [General joint][local-ac] · [Support equivalence][local-ac-iff] |
| [`mutual_information_eq_ofReal_entropy J`][conversion] | Upstream states `mutual_information J = ENNReal.ofReal (mutualInformationEntropy J)`. Locally `Shannon.mutualInfo_eq_toReal_klDiv_joint_indepProd J` states `Shannon.mutualInfo J = (InformationTheory.klDiv J.toMeasure Q.toMeasure).toReal`. Both refer to one finite joint and the product of its own marginals. [Local equality][local-kl] |

The upstream KL, joint-product and KL-valued MI definitions use no alphabet enumeration. Its real entropy and real MI use the finite alphabet sums. The upstream support and MI-conversion theorems are stated in the section with both `Fintype` and both `DecidableEq` instances. The bound variables for the conversion are the two implicit alphabet types, these instance arguments, and the explicit joint PMF. The argument supplies all required support evidence internally.

For the local support criterion on an alphabet `A`, supply `[Finite A] [MeasurableSpace A] [MeasurableSingletonClass A]`. On the discrete space every singleton is measurable. The local MI bridge takes the two `Fintype` instances and the measurable space and measurable singletons on `X × Y`. A joint-support atom projects to a supported atom of each marginal. Their product is therefore positive; the argument permits null atoms. Local `Shannon.klDiv_pmf_ne_top_iff_support_subset` gives `D(J ∥ Q) ≠ ⊤`. Applying `ENNReal.ofReal` to the local equality and simplifying `ENNReal.ofReal_toReal` with that finite-KL witness gives `D(J ∥ Q) = ENNReal.ofReal (Shannon.mutualInfo J)`. A generic pair with support outside its reference law has divergence `⊤`. Its `toReal` is zero, so that conversion would lose the distinction. [Finite and infinite KL criteria][finite-kl] · [Upstream finite-sum proof][up-sum]

The logarithm in both entropy and KL is natural. A caller needing bits can import `LeanInfoTheory.Shannon.Units` and apply `Shannon.natsToBits (Shannon.mutualInfo J)`. Unfolding `natsToBits` and `natsToBase` gives `Shannon.mutualInfo J / Real.log 2`. The joint and its marginals require no change of base. Polyanskiy–Wu, MIT 6.441, Chapter 2 §§2.2–2.3 gives the channel factorization and MI-as-divergence convention used here. [Units definitions][units] · [Chapter 2][chapter2]

### Verification

For the local signatures, run `lake env lean -DwarningAsError=true --stdin` with a direct owning import and `#check` commands. The probability owners are `Probability.FiniteChannel`, `Probability.FiniteProduct` and `Probability.Iid`. The Shannon owners are `Shannon.Entropy`, `Shannon.InfoMeasures`, `Shannon.SemanticBridge.Product`, `Shannon.InformationDensity`, `Shannon.SemanticBridge.KL` and `Shannon.Units`. Prefix each import with `LeanInfoTheory.`. The nine recorded probe groups checked 31 signatures, including the mathlib KL operation and `ENNReal.ofReal_toReal`. Additional direct-import probes cover the entropy sum, marginal atom equalities, bind atom and nonempty support. For the upstream iid instance lists, a separate stdin probe elaborated the pinned definitions and atom lemma against the installed local dependencies. The upstream comparison otherwise uses source inspection at the external pin. Its bundled log records the authors’ build. The local signature probes elaborate against installed dependencies. On the integrated checkout, `python -B scripts/validate_release.py focused LeanInfoTheory.Probability.FiniteChannel LeanInfoTheory.Probability.Iid LeanInfoTheory.Shannon.SemanticBridge.KL LeanInfoTheory.Shannon.InformationDensity LeanInfoTheory.Shannon.Units` passed using the incremental build cache. This step did not perform a clean upstream rebuild. The full clean build, documentation, trust and hygiene results above belong to the isolated compatibility fixture.

## C41.04 — Concentration of finite-iid sample averages

Fubin Yan et al. already prove the finite-block inequality for an arbitrary real observable. In the integrated library, mathlib supplies Chebyshev and the variance of independent sums. The remaining interface for the first consumer is to express these facts once for a finite iid PMF and its event mass. The same statement serves distortion, log likelihood and empirical frequencies. [Approved criteria](post-v0.3-chunk-41.md#c4104--identify-finite-iid-concentration-for-three-callers) · [Upstream finite-block theorem][c4-upbound]

### Finite-block statement

Take a finite alphabet `X`, a law `p : PMF X`, and any `f : X → ℝ`. Write `μ = ∑ x, (p x).toReal * f x` and `V = ∑ x, (p x).toReal * (f x − μ)^2`. For each positive length `n`, let `Pₙ = PMF.iid p n` and `Aₙ(w) = (∑ i : Fin n, f (w i)) / (n : ℝ)`. For every real `ε > 0` the target is

```text
(PMF.iid p n).toOuterMeasure {w | ε ≤ |Aₙ(w) − μ|} ≤ ENNReal.ofReal (V / ((n : ℝ) * ε²)).
```

In `iidBlockPMF_blockRealAverage_deviation_le` the left side sums the iid atom over all words satisfying the same **closed** deviation test. Expand `PMF.toOuterMeasure_apply` and the finite indicator sum to identify these expressions. The authors’ right side is `ofReal ((V / n) / ε²)`, the same number by real division. Their statement uses finite enumeration and decidable equality, with no full-support or positive-variance assumption. Their proof substitutes the mean and variance of the block average into finite-PMF Chebyshev. [Finite PMF event mass][c4-mass] · [Upstream moments][c4-upmom] · [Upstream inequality][c4-upbound]

### Applying pinned mathlib on each word space

1. **Coordinate law and mean.** Choose the discrete measurable structure on `X` locally, and write `mₙ = Pₙ.toMeasure` on `Fin n → X`. Evaluation at any `i` pushes `Pₙ` to `p` by `PMF.finiteProduct_map_eval`. By `PMF.toMeasure_map` its measure pushforward is `p.toMeasure`. Integrating `f` gives the same `μ` at each coordinate by `PMF.integral_eq_sum`. Linearity and `n > 0` give `∫ Aₙ dmₙ = μ`. [Coordinate marginal][c4-eval] · [Measure pushforward][c4-map] · [Finite integral][c4-integral]
2. **Second moments and independence.** Finite discreteness and finite measure give `MemLp (fun w => f (w i)) 2 mₙ` and `MemLp Aₙ 2 mₙ` by `MemLp.of_discrete`. For `i ≠ j`, `Shannon.isIndependentOf_finiteProduct_eval` and `Shannon.isIndependentOf_iff_indepFun` give independence of the projections under `mₙ`. Compose each with the measurable function `f`. Transport of the coordinate variance and the finite integral formula give `Var(f(w i)) = V`. Apply `ProbabilityTheory.IndepFun.variance_sum` on `Finset.univ` and multiply by `(1/n)²` to obtain `Var(Aₙ) = V/n`. [Finite second moments][c4-memlp] · [Projection independence][c4-indep] · [Measure interpretation][c4-bridge] · [Variance of a sum][c4-varsum]
3. **Event and limit.** Apply `ProbabilityTheory.meas_ge_le_variance_div_sq` to `Aₙ` under `mₙ`. Rewrite its integral and variance as above and use `PMF.toMeasure_apply_eq_toOuterMeasure` on the deviation set. For fixed `ε > 0`, the real upper bound is `(V/ε²)/n → 0`. Continuity of `ENNReal.ofReal` and the lower bound zero squeeze the numerical event masses to zero. Each length has its own word space. Only probabilities enter the limit. The positive lengths are cofinal. [Chebyshev][c4-cheb] · [Measure to event mass][c4-event] · [Numerical limit][c4-limit] · [Extended nonnegative limit][c4-ofreal]

**Probability-only route for the first consumer.** An anonymous Lean probe checked
`(PMF.iid p n).toMeasure = Measure.pi (fun _ : Fin n => p.toMeasure)`: both measures assign the word `w` the singleton mass `∏ i, p (w i)`. On this countable space equality on singletons suffices. Under that equality, `ProbabilityTheory.variance_sum_pi` directly gives the variance of the sum of coordinate observations from their one-letter second moments. This route uses `LeanInfoTheory.Probability.Iid` and mathlib. If the first caller needs a named finite-PMF bound, it should own the small assembly in a focused probability module. C46 is the first planned caller. C54 can use or introduce the same interface independently of lossy coding. [PMF product atom][c4-atom] · [Measure product atom][c4-piatom] · [Measure extensionality][c4-ext] · [Product variance][c4-varpi]

The measure conversion compiles with imports `LeanInfoTheory.Probability.Iid` and `Mathlib.Probability.Moments.Variance`.

```lean
open MeasureTheory

variable {X : Type*} [Fintype X] [MeasurableSpace X] [MeasurableSingletonClass X]

example (p : PMF X) (n : ℕ) :
    (PMF.iid p n).toMeasure = Measure.pi (fun _ : Fin n => p.toMeasure) := by
  classical
  apply Measure.ext_of_singleton
  intro w
  simp only [PMF.toMeasure_apply_singleton _ _ (measurableSet_singleton _),
    Measure.pi_singleton, PMF.iid, PMF.finiteProduct_apply]
```

The local `Shannon.SemanticBridge.AEP` contains a private coordinate measure identity and private normalized moments and deviation bounds specialized to self-information. Its public `tendsto_selfInfo_iid_deviation` centers block self-information at entropy. The separate `tendsto_infoDensity_iid_deviation` centers channel information density at MI. A search of the supported inventory and the probability sources found no public arbitrary-`f` finite-PMF bound with the event above. Existing results cover the probability and variance steps. The finite-PMF statement and its numerical limit remain the consumer’s packaging work. [AEP internals][c4-aepmom] · [Private bound and public AEP][c4-aep] · [Channel information density][c4-info]

### Three callers

| Caller | Law, observable and mean | Event, prerequisites and check |
| --- | --- | --- |
| **C46 · Distortion** | Draw iid pairs under `J = PMF.channelJoint p W`. Use `f(x,z) = (d x z : ℝ)` for finite nonnegative letter loss. Its mean is the test channel’s single-letter expected loss. `PMF.finiteProduct_channelJoint_map` sends a word of pairs to the pair of words with law `PMF.channelJoint (PMF.iid p n) (PMF.memorylessChannel W n)`. | Pull the strict upper tail `Aₙ > μ+ε` back along this word-splitting map. It lies inside the closed two-sided deviation. This controls the true test pair. C46 must still transfer good-pair mass to a book drawn independently from the output marginal. With a fair binary source, identity test channel and Hamming loss, true-pair loss is zero almost surely. Pairing independent fair marginals instead gives mean 1/2. Yan et al.’s distortion specialization uses the inverse word-pair map. [Word-law transport][c4-joint] · [Upstream specialization][c4-dist] |
| **C54 · Log likelihood** | Under the null law `Pₙ = PMF.iid P n`, assume `P.support ⊆ Q.support`. On that support take `ℓ(x) = Real.log ((P x / Q x).toReal)` and extend by any real value elsewhere. Both atoms are positive on `P.support`. The mean equals `(InformationTheory.klDiv P.toMeasure Q.toMeasure).toReal` in nats, with finite KL by support inclusion. | On every supported word the block log likelihood ratio is the sum of the letter values, so either tail of its per-symbol value outside `μ ± ε` is bounded by the closed deviation. Changing the extension on null letters leaves the event mass unchanged. If `P(a)>0` and `Q(a)=0`, KL is infinite. Seeing `a` has null-law probability `1−(1−P(a))ⁿ` and alternative-law probability zero. This case needs the singular argument. [Product support and atoms][c4-pmfsupp] · [Support and KL][c4-kl] · [Finite KL expansion][c4-klmean] |
| **C55 · Counts** | For letter `a` use `fₐ(x)=1[x=a]` under `p`. Its mean is `θₐ=(p a).toReal` and variance `θₐ(1−θₐ)`. At positive length its average is `symbolCount w a / n` in real arithmetic, the real atom of `empiricalPMF hn (wordType w)`. For aligned pairs take one pair as the letter and use its actual joint PMF. | For simultaneous accuracy take the union of `ε ≤ abs(frequencyₙ(a)−θₐ)` over the finite alphabet. A finite union bound gives at most `∑ₐ θₐ(1−θₐ)/(n ε²)` in real probabilities, tending to zero. The counts for different labels may be dependent. Under a fair diagonal pair law every supported word has zero off-diagonal counts. [Counts][c4-count] · [Empirical atoms][c4-emp] · [Finite union bound][c4-union] |

**Boundary check.** For two fair binary draws and the true-symbol indicator, `μ = 1/2` and `V = 1/4`. At `ε = 1/2`, exactly the two constant words meet the closed deviation. Their combined mass and the bound both equal `1/2`. For a constant observable the variance and every positive-width deviation mass are zero.

The source comparison uses Yan et al.’s pinned upstream file under Lean 4.28.0 and the integrated Lean 4.33.1 environment for the local probes. The probes check the named signatures and the individual transport, variance, event and caller applications. The calculation of the general finite-PMF bound above records their composition for the first consumer. Cover–Thomas (1991), §§3.1 and 12.1, supplies the iid-average and empirical-frequency conventions. [Reference register](../references.md) · [C42–C48 reuse ledger](post-v0.3-chunk-41-ledger.md)

[inventory]: https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/docs/current-public-api.json
[local-pins]: https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/lake-manifest.json
[compat]: https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/docs/compatibility/README.md
[up]: https://github.com/fubinyan/rate_distortion_lean4/blob/6ebee5bca945015ec2964ea94148e6de3857959d/RateDistortion.lean
[up-tool]: https://github.com/fubinyan/rate_distortion_lean4/blob/6ebee5bca945015ec2964ea94148e6de3857959d/lean-toolchain
[up-pins]: https://github.com/fubinyan/rate_distortion_lean4/blob/6ebee5bca945015ec2964ea94148e6de3857959d/lake-manifest.json
[up-log]: https://github.com/fubinyan/rate_distortion_lean4/blob/6ebee5bca945015ec2964ea94148e6de3857959d/build-verification.log
[chapter2]: https://ocw.mit.edu/courses/6-441-information-theory-spring-2016/184197ca5d5418da2415d37e929860b9_MIT6_441S16_chapter_2.pdf
[support-nonempty]: https://github.com/leanprover-community/mathlib4/blob/0df444a360eaa60ab8c11dca51a86af692955474/Mathlib/Probability/ProbabilityMassFunction/Basic.lean#L86
[math-kl]: https://github.com/leanprover-community/mathlib4/blob/0df444a360eaa60ab8c11dca51a86af692955474/Mathlib/InformationTheory/KullbackLeibler/Basic.lean#L57
[section]: https://github.com/fubinyan/rate_distortion_lean4/blob/6ebee5bca945015ec2964ea94148e6de3857959d/RateDistortion.lean#L27
[joint]: https://github.com/fubinyan/rate_distortion_lean4/blob/6ebee5bca945015ec2964ea94148e6de3857959d/RateDistortion.lean#L769
[atom]: https://github.com/fubinyan/rate_distortion_lean4/blob/6ebee5bca945015ec2964ea94148e6de3857959d/RateDistortion.lean#L772
[fst]: https://github.com/fubinyan/rate_distortion_lean4/blob/6ebee5bca945015ec2964ea94148e6de3857959d/RateDistortion.lean#L786
[snd-apply]: https://github.com/fubinyan/rate_distortion_lean4/blob/6ebee5bca945015ec2964ea94148e6de3857959d/RateDistortion.lean#L796
[snd]: https://github.com/fubinyan/rate_distortion_lean4/blob/6ebee5bca945015ec2964ea94148e6de3857959d/RateDistortion.lean#L803
[words]: https://github.com/fubinyan/rate_distortion_lean4/blob/6ebee5bca945015ec2964ea94148e6de3857959d/RateDistortion.lean#L63
[word-atom]: https://github.com/fubinyan/rate_distortion_lean4/blob/6ebee5bca945015ec2964ea94148e6de3857959d/RateDistortion.lean#L2313
[iid]: https://github.com/fubinyan/rate_distortion_lean4/blob/6ebee5bca945015ec2964ea94148e6de3857959d/RateDistortion.lean#L2347
[block-loss]: https://github.com/fubinyan/rate_distortion_lean4/blob/6ebee5bca945015ec2964ea94148e6de3857959d/RateDistortion.lean#L152
[indep]: https://github.com/fubinyan/rate_distortion_lean4/blob/6ebee5bca945015ec2964ea94148e6de3857959d/RateDistortion.lean#L735
[indep-atom]: https://github.com/fubinyan/rate_distortion_lean4/blob/6ebee5bca945015ec2964ea94148e6de3857959d/RateDistortion.lean#L1426
[kl]: https://github.com/fubinyan/rate_distortion_lean4/blob/6ebee5bca945015ec2964ea94148e6de3857959d/RateDistortion.lean#L713
[mi]: https://github.com/fubinyan/rate_distortion_lean4/blob/6ebee5bca945015ec2964ea94148e6de3857959d/RateDistortion.lean#L740
[entropy]: https://github.com/fubinyan/rate_distortion_lean4/blob/6ebee5bca945015ec2964ea94148e6de3857959d/RateDistortion.lean#L380
[ent-mi]: https://github.com/fubinyan/rate_distortion_lean4/blob/6ebee5bca945015ec2964ea94148e6de3857959d/RateDistortion.lean#L748
[support]: https://github.com/fubinyan/rate_distortion_lean4/blob/6ebee5bca945015ec2964ea94148e6de3857959d/RateDistortion.lean#L1638
[conversion]: https://github.com/fubinyan/rate_distortion_lean4/blob/6ebee5bca945015ec2964ea94148e6de3857959d/RateDistortion.lean#L1730
[up-sum]: https://github.com/fubinyan/rate_distortion_lean4/blob/6ebee5bca945015ec2964ea94148e6de3857959d/RateDistortion.lean#L717
[local-joint]: https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Probability/FiniteChannel.lean#L64
[local-atom]: https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Probability/FiniteChannel.lean#L94
[local-fst]: https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Probability/FiniteChannel.lean#L130
[local-snd]: https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Probability/FiniteChannel.lean#L151
[marginals]: https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Shannon/InfoMeasures.lean#L35
[local-iid]: https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Probability/Iid.lean#L37
[local-product]: https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Probability/FiniteProduct.lean#L54
[local-null]: https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Probability/FiniteChannel.lean#L383
[local-indep]: https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Shannon/SemanticBridge/Product.lean#L44
[local-indep-atom]: https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Shannon/SemanticBridge/Product.lean#L68
[local-kl]: https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Shannon/SemanticBridge/KL.lean#L298
[local-entropy]: https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Shannon/Entropy.lean#L36
[local-mi]: https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Shannon/InfoMeasures.lean#L601
[local-support]: https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Shannon/InformationDensity.lean#L44
[local-ac]: https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Shannon/SemanticBridge/Product.lean#L234
[local-ac-iff]: https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Shannon/SemanticBridge/KL.lean#L63
[finite-kl]: https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Shannon/SemanticBridge/KL.lean#L89
[units]: https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Shannon/Units.lean#L46
[nonempty]: https://github.com/fubinyan/rate_distortion_lean4/blob/6ebee5bca945015ec2964ea94148e6de3857959d/RateDistortion.lean#L124
[up-fst-atom]: https://github.com/fubinyan/rate_distortion_lean4/blob/6ebee5bca945015ec2964ea94148e6de3857959d/RateDistortion.lean#L907
[up-snd-atom]: https://github.com/fubinyan/rate_distortion_lean4/blob/6ebee5bca945015ec2964ea94148e6de3857959d/RateDistortion.lean#L922
[local-fst-atom]: https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Shannon/InfoMeasures.lean#L93
[local-snd-atom]: https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Shannon/InfoMeasures.lean#L120
[repro-words]: https://github.com/fubinyan/rate_distortion_lean4/blob/6ebee5bca945015ec2964ea94148e6de3857959d/RateDistortion.lean#L64
[iid-atom]: https://github.com/fubinyan/rate_distortion_lean4/blob/6ebee5bca945015ec2964ea94148e6de3857959d/RateDistortion.lean#L2355

[c4-upbound]: https://github.com/fubinyan/rate_distortion_lean4/blob/6ebee5bca945015ec2964ea94148e6de3857959d/RateDistortion.lean#L3241-L3251
[c4-upmom]: https://github.com/fubinyan/rate_distortion_lean4/blob/6ebee5bca945015ec2964ea94148e6de3857959d/RateDistortion.lean#L3184-L3238
[c4-dist]: https://github.com/fubinyan/rate_distortion_lean4/blob/6ebee5bca945015ec2964ea94148e6de3857959d/RateDistortion.lean#L3441-L3472
[c4-mass]: https://github.com/leanprover-community/mathlib4/blob/0df444a360eaa60ab8c11dca51a86af692955474/Mathlib/Probability/ProbabilityMassFunction/Basic.lean#L142-L154
[c4-eval]: https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Probability/FiniteProduct.lean#L86-L92
[c4-map]: https://github.com/leanprover-community/mathlib4/blob/0df444a360eaa60ab8c11dca51a86af692955474/Mathlib/Probability/ProbabilityMassFunction/Constructions.lean#L102-L103
[c4-integral]: https://github.com/leanprover-community/mathlib4/blob/0df444a360eaa60ab8c11dca51a86af692955474/Mathlib/Probability/ProbabilityMassFunction/Integrals.lean#L47-L53
[c4-memlp]: https://github.com/leanprover-community/mathlib4/blob/0df444a360eaa60ab8c11dca51a86af692955474/Mathlib/MeasureTheory/Function/LpSeminorm/Basic.lean#L799-L803
[c4-indep]: https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Shannon/SemanticBridge/FiniteProduct.lean#L65-L72
[c4-bridge]: https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Shannon/SemanticBridge/Independence.lean#L238-L251
[c4-varsum]: https://github.com/leanprover-community/mathlib4/blob/0df444a360eaa60ab8c11dca51a86af692955474/Mathlib/Probability/Moments/Variance.lean#L422-L429
[c4-cheb]: https://github.com/leanprover-community/mathlib4/blob/0df444a360eaa60ab8c11dca51a86af692955474/Mathlib/Probability/Moments/Variance.lean#L397-L403
[c4-event]: https://github.com/leanprover-community/mathlib4/blob/0df444a360eaa60ab8c11dca51a86af692955474/Mathlib/Probability/ProbabilityMassFunction/Basic.lean#L273-L277
[c4-limit]: https://github.com/leanprover-community/mathlib4/blob/0df444a360eaa60ab8c11dca51a86af692955474/Mathlib/Analysis/SpecificLimits/Basic.lean#L50-L56
[c4-ofreal]: https://github.com/leanprover-community/mathlib4/blob/0df444a360eaa60ab8c11dca51a86af692955474/Mathlib/Topology/Instances/ENNReal/Lemmas.lean#L70-L75
[c4-atom]: https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Probability/FiniteProduct.lean#L54-L60
[c4-piatom]: https://github.com/leanprover-community/mathlib4/blob/0df444a360eaa60ab8c11dca51a86af692955474/Mathlib/MeasureTheory/Constructions/Pi.lean#L298-L300
[c4-ext]: https://github.com/leanprover-community/mathlib4/blob/0df444a360eaa60ab8c11dca51a86af692955474/Mathlib/MeasureTheory/Measure/Dirac.lean#L111-L112
[c4-varpi]: https://github.com/leanprover-community/mathlib4/blob/0df444a360eaa60ab8c11dca51a86af692955474/Mathlib/Probability/Moments/Variance.lean#L447-L460
[c4-aepmom]: https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Shannon/SemanticBridge/AEP.lean#L81-L151
[c4-aep]: https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Shannon/SemanticBridge/AEP.lean#L196-L230
[c4-info]: https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Shannon/IidInformationDensity.lean#L185-L202
[c4-joint]: https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Probability/ProductChannel.lean#L163-L175
[c4-pmfsupp]: https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Probability/FiniteProduct.lean#L54-L64
[c4-kl]: https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Shannon/SemanticBridge/KL.lean#L63-L113
[c4-klmean]: https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Shannon/SemanticBridge/KL.lean#L194-L198
[c4-count]: https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Shannon/WordType.lean#L36-L72
[c4-emp]: https://github.com/serhatemrecoban/LeanInfoTheory/blob/98517f7292e824f89a8ea42f19ba5105c068b9c7/LeanInfoTheory/Shannon/EmpiricalPMF.lean#L44-L46
[c4-union]: https://github.com/leanprover-community/mathlib4/blob/0df444a360eaa60ab8c11dca51a86af692955474/Mathlib/MeasureTheory/OuterMeasure/Basic.lean#L84-L87
