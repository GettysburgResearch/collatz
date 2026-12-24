# Plasma AI Collatz corpus: comparison with this repository

**EXTERNAL SOURCE-QUALIFIED comparison. Collatz remains open, both here and in the external corpus.** Nothing below promotes an outside claim to repository-verified status. The connections in the last sections are **PROPOSED** and have no narrow review.

## Source pin and what was actually examined

- Repository: [plasma-ai/collatz](https://github.com/plasma-ai/collatz), head `356812b5f350b4c518d42897b2b8d17495ff7754` (committed 2026-12-23, "Release the 783-page Collatz paper and 247 new claim records through L14506"). Inspected 2026-12-24.
- Read in full: the README and agent guide, the paper's README, abstract, introduction through the table of tests, the section on powers of a base, the scope-and-open-problems section, and the formal-statements appendix.
- Read as claim cards: L315, L715, L526–L528, L13494, L13496, L13499, L13547–L13549, L13778, L13795, L13827, L14132, L14133 (statement and proof), and L14138. Also tallied the generated standing table.
- **Evidence level: source inspection only.** No evidence program, Lean gate or paper check was run, and no external proof was reconstructed. The exceptions are the short deductions marked as checked below.
- **Licence:** no licence file is present at the pinned head. This note therefore paraphrases statements and links to the source; it copies no text, code or data.
- Our side: `main` at `ab7a62c` together with every branch head fetched on 2026-12-24 (240 refs, 16,877 unique text-file versions). This covers the 140+ open research PRs opened since the September integration.

A miss in a targeted search of a 46,000-file corpus means only that the search did not find it. It is not proof of absence.

## What the external corpus is

| Item | Count or content at the pin |
|---|---|
| Claim ledger | 7,490 claims: 6,616 proved at tier 0 (author-recorded), 29 proved but marked stale, 67 at tier 1 (independent adversarial check), 2 at tier 2 (Lean plus fidelity audit), 475 refuted, 301 open. |
| Paper | One 783-page LaTeX paper, *Limit laws, the backward tree and orbit constraints for the Collatz map*, organised as Theorems A–O. All 64 claims mapped from its theorems are **tier 0**. Its appendix states that the Lean declarations for these theorems are *propositions only*: type-checking them proves nothing. |
| Lean | The tier-2 items are L315 and L715 (next section). About 465 tier-0 claims also name a Lean declaration. |
| Library | About 950 source folders, each with a digest and extracted results. |

### The two tier-2 claims

- **L315** states that every positive orbit reaches 1 if and only if three targets hold: L526 (no nontrivial cycle), L527 and L528. L527 forbids divergent orbits whose checkpoint depths tend to infinity along present-dominated times. L528 forbids divergent orbits with a bounded-depth subsequence along those times. **Checked:** for a divergent orbit, the hypothesis of L528 is exactly the negation of the hypothesis of L527. So L527 and L528 together say "no divergent orbit", and L315 is a formalisation of the classical cycle/divergence split. The "Lean-proved reduction to three targets" is real formal plumbing. It is not a mathematical narrowing of the problem.
- **L715** gives a Lean-checked, explicit positive density of integers reaching 1 within `(523/50) log n` ordinary steps. This is a genuine machine-checked density theorem. Our `main` has no counterpart. Our branches cite related source-qualified results by Mazur and Lau.

## The announced headline results, checked against the source

**1. "If one counterexample exists, a positive proportion of integers are counterexamples."** This is their density-of-misses corollary, claim L14133 from L14132, both tier 0. The paper attributes the lower-density form to Mazur's 2026 preprint (Corollary 1.2).

- We already have this, on branches only. [PR #211 at `4b44cded`](https://github.com/GettysburgResearch/collatz/blob/4b44cded44af5bb7c3ce67fb16a70c898ad505d5/research/astra-reciprocal-rigidity-20261127/descent/postpeak/stopped/SOURCE_VARIANCE.md) and [PR #186 at `1a57a3bf`](https://github.com/GettysburgResearch/collatz/blob/1a57a3bf3c83ba2fa87d3b2216cfaff970f7a493/literature/deep-machinery-20261122/02_analysis_and_entropy.md) record it as source-qualified, using Mazur's positive-predecessor theorem and Lau's explicit version 2. It is not on `main`. There, [the Mazur dossier](../mazur-2026/README.md) still treats predecessor counts as `X^0.901`, which has density zero.
- What they add: natural density (not only lower density) for every invariant set, from L13778 at tier 0. They also give a uniform constant, `d(B) >= c/(2 min B)`.
- **Checked:** the step from L14132 to L14133 is elementary and correct. The least element `b` of an invariant set is odd, `T(b) = (3b+1)/2` is prime to three and at most `2b`, and every predecessor of `T(b)` lies in the set. The load-bearing input is L14132: `d(y) >= c/y` uniformly for every `y` prime to three. That claim is tier 0 and was not checked here.
- L13547 is a weaker explicit version at tier 1. Predecessor sets have lower density at least `t^(-2.1)/D_all`. It is conditional on Vandehey (arXiv:1606.07911, Theorem 5.1) and on Lau v2 (Lemmas 5.2 and 15.7).

**2. "Then for almost every n, some power of n is a counterexample."** This is in their section on powers of a base. It follows from the density dichotomy together with L14138, which is tier 0 and **assumes the Subspace Theorem**. L14138 says that invariant marks evaluated at polynomials with no relation of the form `Q_i = 2^a 3^c Q_j` are asymptotically independent.

- With `Q_j(x) = x^j`, the values `f(n), f(n^2), ..., f(n^r)` are asymptotically independent Bernoulli variables with mean `rho`. Here `f` marks starts that reach 1 and `rho` is the density of such starts. So the bases all of whose first `r` powers reach 1 have density `rho^r`. If a miss exists, `rho < 1`, and that density tends to zero as `r` grows.
- The contrapositive is one of their equivalent formulations. If a positive proportion of bases have every power reaching 1, the conjecture holds.
- **Not in our repository** on `main` or any branch, as far as targeted search found. It is a reformulation: it decides nothing about which case holds.

**3. "Many equivalent formulations."** Their test table lists 11 equivalent conditions for the conjecture, 3 for cycles, 3 for escape and 3 for a single start. These involve probability, binary length, profile translates, infinite products, inverse masses and Fourier coefficients. Our own equivalences include the SC* least-source equivalence, the bounded-minimum extraction criterion and the one-sided count criterion in PR #256. Equivalences reformulate the problem. They do not narrow it.

## What they have that we do not

Tiers are theirs. "Ours" means `main` unless a PR is named.

| Their result | Tier | Nearest of ours | Comment |
|---|---|---|---|
| Natural density of every invariant set, the landing law of the tilted minimum, and head masses comparable to `1/z` (L13778, Theorem A) | 0 | Branches cite the same 2026 preprints (Valbuena, Leen) | A measure-theoretic framework that our `main` lacks. |
| Uniform predecessor density `d(y) >= c/y` (L14132, Theorem B) | 0 | PR #186 records Lau's `t^(-25/11)` version as source-qualified | Uniformity in `y` is new to us. It is unchecked and load-bearing. |
| Exact-date first-visit local limit law, reading inverse paths from the logarithmic correction, clock-mixture identification, date rigidity, and profile translates (`R^4 V ⊆ V` exactly when there are no extra cycles) | 0 | Partial: limit laws from Leen's terminal theorems on branches | Probabilistic structure, mostly new to us. |
| Laws for two or more starts: coalescence, an arcsine law for digit erasure, polynomial samples, three translates | 0 | None found | New to us. |
| Disproof of both bounds in Lagarias's equidistribution conjecture for word numerators (Section 22) | 0 | None found | New to us. |
| Zeros of Collatz polynomials equidistribute on circles of radius `2/sqrt(3)` or `2/3^(1/4)`, depending on the sampling | 0 | None found | New to us. |
| Superlinear factor complexity for every orbit that is not eventually periodic (Theorem G(2)) | 0 | `main` has only the [linear-slope repair in the centred model](../../integrated/factor-complexity/README.md). PR #229 at `5b8a18d5` has a Lean bridge to the escape case from a stated arithmetic hypothesis, which Lean does not prove. PR #229 and PR #248 cite Weaver, Paper 173, 2026-11-19 | Known result in our branches. `main`'s packet is now weaker than the literature. |
| At most `10 X^0.95` sites below `X` on any non-repeating segment, improved to exponent `0.9083` via the Subspace Theorem. At most `10 V^(19/20)` periodic points below `V` (L13496, tier 1) | 0 and 1 | Our native no-descent bound `6499 + 2 X^(19/20)` | Same entropy exponent, `H_2(log_3 2) ≈ 0.94996`, but different objects. Their 0.9083 goes below it. |
| Divergent orbits: a depth bound at present-dominated times, via Evertse–Ferretti (L13494) | 1 | Our corrected 256-stage exclusion also uses S-unit finiteness | Same toolkit, different target. |
| Barriers to methods: abstract (2,3) parity systems with a ghost ray (L32–L34), and no automatic well-founded descent relation (Theorem I) | 1 and 0 | Our completion ghost, finite safety automata and finite-feature rank obstructions | Parallel "what cannot work" results. |

## What we have that they lack or treat differently

- **Review model.** Each of our integrated results carries a claim-level verdict at a pinned commit: VERIFIED, VERIFIED WITH FIXES, GAP or REJECTED. Their record is 99% tier 0, including every paper theorem. We have far fewer results, but a larger share has been independently checked.
- **Ordinary realization.** We have the bounded-minimum existence criterion, signed residue stabilization, and the `1110` completion ghost at `-19/11`. They have 2-adic closure and ghost material (L29–L34). Targeted search did not find our bounded-minimum criterion stated there.
- **Complete exclusions of specified architectures.** These are the corrected 256-stage ordinary exclusion via Evertse, the native Padé stack-completion theorem for eventual periods 1–9 with its period-ten ceiling, and full-tree rigidity in the six-branch chart. They have extensive six-branch material on `3^12 : 2^19` in about 450 files. It was not compared clause by clause.
- **Coefficient stopping.** We have all-supercritical divergence, the SC* least-source equivalence and the orbitwise supercritical tail. They record the classical coefficient-stopping conjecture, but these theorems were not found there.
- **Rank certificates and transport.** We have physical merging certificates, the source-121 obstruction to inverse-only search, and the obstruction that unsafe returns can destroy finite moments. Nothing comparable was found there.

## Can the two be consolidated into a full resolution?

**No.** Combining the two corpora does not close either open case.

- Their three open targets are exactly "no nontrivial cycle" and "no divergence", the latter split in two (see L315 above).
- Their density theorems all have the shape "the exceptional set is empty or has positive density" or "this limit equals that value exactly when the conjecture holds". None proves which alternative occurs.
- Our strongest results exclude specified architectures or give conditional bridges.

The two programs meet at one point, which [PR #186](https://github.com/GettysburgResearch/collatz/blob/1a57a3bf3c83ba2fa87d3b2216cfaff970f7a493/literature/deep-machinery-20261122/README.md) already identified:

- Suppose a miss exists and let `b` be the least one. Then every predecessor of `T(b)` stays at or above `b` forever.
- So the set `E_F` of starts whose orbits never go below a fixed floor `F` has positive lower density at `F = b`.
- With a positive predecessor-density input, the fixed-floor survivor target of our [exceptional-mass program](../../integrated/exceptional-mass/README.md) therefore weakens:
  - from "exponent below 0.901" (the bridge recorded on `main`)
  - to "lower density below `c(2F)` for every floor `F`", where `c(t)` is the predecessor-density constant.
- With their uniform L14132, that is "below `c/(2F)`". The threshold for a uniform power bound `F^(-beta)` falls from `beta > 25/11` (Lau) to `beta > 1`.

But this weakened target is still equivalent to the conjecture. A hypothetical miss set is invariant and has positive density, so it admits no pullback saving. Any survivor-specific gain must use something that a genuine invariant set of positive density lacks. Neither corpus has such an argument. That first unsupported step is the same in both projects.

## Proposed connections and next steps (PROPOSED, unreviewed)

1. **Integrate our own backlog first.** Most of the overlap found here already exists on our unmerged branches: the positive-density dichotomy (#186, #211, #217), superlinear complexity (#229, #248), and imports of the Valbuena and Leen limit laws. `main` has absorbed no research since the September consolidation. Their visible advantage is mostly consolidation: one paper and one ledger.
2. **Update the mass-route target on `main`.** Restate the open obligation in the [exceptional-mass guide](../../integrated/exceptional-mass/README.md) as "lower density zero of the eternal survivors above each fixed floor". Keep the predecessor-density input source-qualified, with Mazur or Lau v2 as source and L14132 and L13547 as external alternatives. Keep the remark that this target is itself equivalent to the conjecture. A narrow review of the least-miss deduction is enough. It is the same check made above for L14133.
3. **Annotate the factor-complexity packet.** Say that superlinear complexity for every non-eventually-periodic shortcut orbit is stated in the literature (Weaver, Paper 173; Plasma Theorem G(2)) and that PR #229 formalises its escape-case consequence from a stated arithmetic hypothesis, which Lean does not prove. Then decide whether to keep IC-REP-001 as a model-specific result.
4. **Candidate external imports, each needing its own source check.** L14132 (uniform predecessor density, load-bearing). L13778 (natural density and the landing law). L14138 (independence at polynomial arguments, which is conditional on the Subspace Theorem). Section 22 (the counterexample to the equidistribution conjecture), which is small enough to check exactly.
5. **A shared barrier table.** Their method barriers (L32–L34, Theorem I, the Christoffel-pair cycle exclusions) and our architecture exclusions (256-stage, Padé, six-branch rigidity, the source-121 obstruction) are complementary lists of routes that fail. Cross-referencing them would keep either project from repeating a known dead end.

**Strongest uncertainty.** Every external theorem used above is tier 0 except L13494, L13496, L13547 and L715, and none was reconstructed here. In particular, the uniformity in L14132 and the Subspace-Theorem-conditional independence in L14138 carry all the weight of the "powers" headline.
