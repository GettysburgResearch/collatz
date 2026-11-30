# Outside Lean claims inspected during the covering search

The user explicitly encouraged outside results and permitted reliance on an author's compilation report, provided its provenance is clear. Compilation and the mathematical statement being certified remain separate questions. None of the three projects below is used as a premise in this packet. Their reported full builds were **not** repeated locally. The small independent counterexample at the end **was** compiled locally.

## A bounded-clock certificate that fails at an ordinary positive integer

At [AIDoctrine/CollatzLayerA, commit 5e27e335c8a1bca3b0cf2f89ee593d7bbe6d08fd](https://github.com/AIDoctrine/CollatzLayerA/blob/5e27e335c8a1bca3b0cf2f89ee593d7bbe6d08fd/CollatzLayerA_v8_1_FINAL.lean), the final result depends explicitly on two added axioms. The `odd_steps_certificate` axiom requires each odd `n>=2^71` in residue three modulo four to have, by some standard-map clock `k<=200`, at most 44 odd departures and at least 71 even departures. Its other axiom assumes convergence below `2^109`.

The first axiom is false. Set `n=2^101-1`. For the first 200 unaccelerated steps its parities alternate odd/even. Thus at every such clock the even count is at most the odd count; the asserted two inequalities cannot hold simultaneously. Algebraically the odd states are `3^j 2^(101-j)-1` for `0<=j<=100`. This is a supplied positive integer, with all stated source hypotheses satisfied. Accepting the author's compilation report therefore cannot provide the missing ordinary upper bound.

After checkpoint 5, the coordinator fetched the parallel PR226 continuation and found its earlier independent refutation using `2^100-1`, including a local Lean certificate. The present source audit and `2^101-1` replay are independent checks of the same failed axiom, not a priority claim. [PR226 refutation at 48305b9d8f6695ce89b0d5781b2a2b1ff2950d90](https://github.com/GettysburgResearch/collatz/blob/48305b9d8f6695ce89b0d5781b2a2b1ff2950d90/research/astra-closure-20261130/coordinator/OUTSIDE_CLOSURE_CLAIM_CHECK.md).

## An all-odd-chain result with the convergence bridge left open

[iamkhayyam/the-collatz-conjecture, PROOF_STATUS.md](https://github.com/iamkhayyam/the-collatz-conjecture/blob/2ef8e6d495043274e052cb05bb2608dc5d5ef003/PROOF_STATUS.md) reports successful formal proofs that no positive odd integer has an infinite all-odd chain under `(3n+1)/2`, together with elementary parity lemmas. The same status file explicitly lists cycle exclusion, divergence exclusion and the final convergence result as not formally completed. The all-odd-chain statement is compatible with any orbit having infinitely many even steps and does not settle the frontier or covering problem. This packet uses its own elementary all-odd-prefix divisibility argument where needed.

## A claimed exceptional orbit with a declaration-construction issue

At [xrchz/CollatzLean, commit a79357462a33d2a6babd4cf6c8d8bcd25425d653](https://github.com/xrchz/CollatzLean/tree/a79357462a33d2a6babd4cf6c8d8bcd25425d653), `Definitions.lean` states the usual problem. The claimed final exceptional profile is built by metaprogramming. `ProfileEnvelope.lean` explicitly tests equality of expression hashes for a Boolean-false expression and a Boolean-true expression. It also constructs a `NormalizedStep` projection on an `OrbitCarrier`, which is a different inductive type. `Limit.lean` then supplies the verified descending profile of 2 as the body of a declaration whose stated type is the exceptional profile. These source-level operations do not constitute an ordinary mathematical implication between the two profiles. The manifest names the project `nested-stale-projection-cache-false`.

The README reports Lean 4.32.1 and independent-checker success. This pass did not reproduce those runs or audit the relevant checker implementations. The claimed exceptional-orbit theorem is not imported into the Collatz research.

## The local certificate and its exact scope

[ExternalCertificateCounterexample.lean](ExternalCertificateCounterexample.lean) independently defines the unaccelerated map and its odd-departure count. Ordinary kernel reduction checks every clock in `Fin 201` at the explicit source `2^101-1`; a short proof translates this finite statement to the negation of the exact existential certificate above. It uses `decide`, not a native-code proof oracle. The selected source-hypothesis theorem has no axioms; the existential refutation's report contains only `propext` and `Quot.sound`. No external project or external axiom is imported. This finite refutation certifies the boundary of one outside claim; it is not a Collatz convergence theorem.
