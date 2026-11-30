# Second coordinator reconstruction

This checkpoint preserves new written results and the distinctions needed
for continued proof pursuit. It does not settle Collatz. The coordinator
read and independently reconstructed the arguments below before publication.

## Sources and evidence

| Explorer source | Main contribution | Status |
|---|---|---|
| A, `6634763e2e14dbb86222fd1c695bbd695fa902ea` | Exponentially many bounded critical records in the standard basin outside linear edit covers | Written, using the explicitly sourced modular routing theorem; one exact finite witness replayed |
| B, `de2eacd892f20e2180c5de948c5e33561f0368aa` | Component laws conditional on either exact factor of near-equal prime products | Written, with ordinary RH and stated prior Collatz inputs; two finite identities compiled |
| C, `ed0af1d95ab3eaf45f2883a9df263dde8946bd39` | Explicit partition calculation on a full mixed component | Written; five finite identities compiled; prior existence results credited |
| C, `0c75a53a745dd7d162bd858eee1abe4cfef93f90` | Positive reflected returns and exact smaller-source tests | Written; finite all-parameter obstruction replayed |
| C, `368e4dbded1c85feace7ecdc7db1cd116fbd9e26` | Radial reconstruction with one actual positive binary integer fixed | Written conditional on an escaping ordinary component and prior height/flux theorems |

[Coordinator replay](COORDINATOR_CHECKPOINT_02_REPLAY.json) records the
new finite checks. [Mixed-component reconstruction](MIXED_COMPONENT_REVIEW.md)
and [its earlier replay](COORDINATOR_MIXED_REPLAY.json) give the first C
calculation separately. Source hashes in those records identify the exact
versions tested; the later C change also clarifies priority.

## Exact prime factors

The new estimate permits arbitrary bounded weights on the observed prime.
This is essential: choosing those weights after seeing each conditional
mean yields mean absolute error, not merely a joint average with one fixed
test. Full binary-cylinder absorption supplies the translation step on
the sparse product sample. The number of products in a binary class is
bounded before choosing the mark or factor weights.

The smoothed explicit formula is applied only to the unweighted prime
factor. A Dirichlet-polynomial mean-square estimate controls the other
factor even with arbitrary weights. The product window is first replaced
by a fixed window on each small factor cell, with the endpoint error paid
before the analytic replacement. The continuum term then depends only on
the ordinary component mark. The macroscopic discrepancy error is smaller
than the shrinking relative window because `gamma<alpha`.

In the integer-factor variant, the additive large sieve replaces the free
prime argument and requires no RH. Reversing the anchor treats the larger
prime, and the change between a uniform smaller prime and a uniform pair
has bounded density. End strips have vanishing relative weight. The
countable component law is handled by a finite mass truncation before
passing to total variation.

For the two factors themselves, a separate uniform shrinking-interval
prime comparison is required and is supplied. These three pair laws do
not give a triple product law. The exact identity
`1_(x=y!=z)=xy+z-xz-yz` therefore yields the combined mismatch probability
`b(1-b)`, while leaving its two orientations undetermined. Both finite
binary identities were freshly compiled with Lean 4.36.0 and imported
independently. One uses no axioms; the other's reported axioms are
`propext` and `Quot.sound`.

The five-steps-per-binary-digit test uses the separately cited ordinary
clock law. Successful fusion happens before either large source can reach
one, so it preserves the first-arrival clock. For products, all cells use
the same ordinary exceptional set; their bounded overlap avoids requiring
a quantitative decay rate for the clock tail. The coordinator opened
[Paper 233, section 4 and reference 11](https://rstation.ai/problems/collatz/papers/233)
to check the scope of that imported clock assertion. The RH input is the
outside-reported ShortGRH result at the exact pin stated in the research
note, not a local Lean build of RH. No estimate making the mismatch
frequency vanish has been established here.

## Critical positive records

The edit count first bounds *all* possible comparison sources by
`3^s/g(w)` and their lengths by `[N-s,N+s]`. It then counts scripts, so
it does not assume a truncated inverse tree. The critical-grade family
uses fixed-size blocks with bounded grade discrepancy and free internal
permutations. Its initial and final all-odd buffers force positive
no-descent and a terminal height record while keeping the whole excursion
within a constant factor of the start.

The coordinator checked the exact scope of the outside common-clock
routing theorem in [Weaver and Wren, Paper 48 v2, Theorem 8 and (81)--(83)](https://rstation.ai/problems/collatz/papers/48).
The chosen large ancestor of one dominates both affine offsets. All words
of the same grade consequently have a common first-hit clock and occupy
one exponentially narrow relative shell. No source is fixed as `N` grows.

The finite witness was independently replayed. Its 120-step record has
78 odd steps and first reaches one at step 727. All 512,962 target-one
words in the exact allowance-12 box were checked. The minimum *in that
box* is 28, while the justified unrestricted conclusion is only distance
greater than 12. This distinction is explicit in the report. The example
does not require the external routing theorem.

## Ordinary reflected sources and radial reconstruction

At a reflected source the first `k` steps share their actual parity with
the signed reference. The endpoint formula retains the remaining signed
even count. Its affine offset bound confines a non-descending gate to the
stated power-width interval. Comparing two such logarithmic phases gives
the return-gap estimate; the power version imports the standard fixed
two-logarithm lower bound, while the weaker logarithmic separation uses
only an integer gap. Neither result provides a supply of returns.

The all-parameter 13-step obstruction was checked by a full inverse census
on 81 parameter classes. The terminal lift has sufficient ternary
divisibility to preserve every eligibility choice through the complete
deadline, including competitors at a different grade. The finite base and
slope inequalities therefore apply to every integer parameter in each
class. The census has 20,979 nodes. This rejects only that deadline, not
eventual smaller mergers.

For radial reconstruction, the binary integer is genuinely fixed. Grades
at least `-r` project bijectively to the indicated part of its true positive
component. Lower grades have exact nontrivial ternary denominator. Their
unique first entrance to grade `-r` supplies the leakage calculation.
The eligible ordinary gates are exactly those not congruent to 2 modulo
three. Distinct radii use disjoint ordinary boundary grades, so the sum
of their expected leakage is finite for exponents between one and two.
Countable-exponent summability then implies all higher moments on the
same single perturbation, even where the separate expectations diverge.

The convergence in variation is after **binary projection**. On the full
profinite space corresponding atoms are displaced, and the stronger
variation assertion would be false. For cyclic positive binary sources,
the distinct perturbed forward points alone have heights tending to zero
and force infinite partition sums. For the first-power residue, summing
the raw even towers gives `B_(b,1)=2m_b-(2/3)m_(b-1)`, and the prior
negative-end Cesaro flux gives the stated mean residue without exchanging
the two limits. The finite replay checked 1,890 unit-word rows, including
negative dyadic exponents; it does not exhibit an escaping integer.

Bare existence of whole atomic mixed components was already in PR224.
The new material here is the explicit grade/denominator disintegration,
its averaged and almost-sure moment distinction, the positive reflected
specialization, and the fixed-positive radial reconstruction. The prior
existence and counting results are now linked explicitly.

## Parallel pass and the elementary certificate

The coordinator read PR225 at
`c4c3c2a586f7cca1d46d25ef1081d1e61cf51fc9`. It independently establishes
the same superlogarithmic cycle-to-tree separation as this packet, with
a one-ended finite-state edit lemma. Its section 3 sharpens the elementary
escape cap by applying the pure-gain comparison to every aligned suffix.
At a record this bounds all comparator states directly, improving the
coefficient to `1/sqrt(log_2 3)`. That short argument was reconstructed
here and credited in the revised finite certificate. The earlier version
and its weaker coefficient remain in the first checkpoint's history.

The parallel polynomial empirical-normality results concern native
parameter-digit horizons; they are complementary to our polynomial
absorption theorem and do not identify a fixed ordinary forward fate.
No parallel material was bulk-imported, and PR225 was not modified.
