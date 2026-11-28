# Checkpoint 4: positive representatives, finite carries, and exponential samples

This is an interim review in the requested 12:31:15–21:31:15 UTC pass.
The pass continues. None of the arguments below proves Collatz. The
coordinator reconstructed the written arguments and independently ran their
finite controls normally and with Python optimization. Exact scopes and
source hashes are in [CHECKPOINT_04_EVIDENCE.json](CHECKPOINT_04_EVIDENCE.json).
No additional Lean compilation is claimed here.

## Source pins and verdicts

All paths in this table are under research/astra-global-pursuit-20261128.
The source commits are the author commits incorporated into PR 222; verdicts
apply to these written statements and their explicitly identified inputs.

| Claim | Author commit | Path | Review |
|---|---|---|---|
| Exact-clock separated inverse fibres | 0588ac4d16ef321f09a518c39d238971da4864a7; finite control strengthened in 8ad9310e378382d50e5821a3bef44bae3d5eaa0e | wild/PRESCRIBED_CLOCK_FIBRES.md | VERIFIED, source-qualified fixed-total floor |
| Stopped reciprocal identity | 0bc5f12066e1d8b9986b951ef54cc1be91f3d9d2 | wild/STOPPED_DYADIC_RECIPROCAL.md | VERIFIED as a written all-scale argument |
| Positive gain calibration | f52be54bf9b01772f53814fffc8aa8ee5739f3b0 | dynamics/POSITIVE_GAIN_CALIBRATION.md | VERIFIED, identified maximal and orbit-union inputs |
| Rational-base carry code | df285462419241aece6c8a193dec5df7d24a172d | dynamics/RATIONAL_BASE_CARRIES.md | VERIFIED finite algebra and written infinite equivalence |
| Accepted finite bridges | ab8d809f29d3bb65fd597af44d570d475872ecc3 | dynamics/FINITE_CHARGED_BRIDGES.md | VERIFIED, simple-prefix hypothesis retained |
| Exponent-sampled ordinary tripling | d440c23754e30aa448b28465693b246bf8a998e7, with priority correction ef8e5551bb988cdeae4eac8ae7733c5c9a3c2332 | arithmetic/EXPONENT_SAMPLED_TRIPLING.md | VERIFIED WITH FIXES to attribution, source-qualified scalar tail |

Here VERIFIED means a reconstructed written proof at the specified scope,
not formal verification of the complete argument.

## 1. Ordinary inverse fibres with one repeated clock

The construction fixes one odd depth k, one total division clock
d in the central square-root band about 2k, and one unit source residue
modulo 3^h. It repeats those same restrictions at every block. Weaver
202/v1, input 2, supplies at each ordinary endpoint at least
c A^(-1) 3^(-h)/sqrt(k) bounded-offset words, with A=3^k/2^d.

The congruence used in the floor is a unit class modulo 3^(k+h).
Every legal inverse prefix from a positive odd integer is itself a positive
odd integer: divisibility by three and the numerator 2^e y-1 leave no
negative or fractional state. Distinct words give distinct sources because
the forward valuations recover the word. Thus their offsets are separated
by at least 2A. Keeping a constant fraction gives child intervals separated
at the same scale as their lengths. Repetition is legitimate because the
floor is uniform in the actual endpoint.

The resulting dimension lower bound follows from an ordinary separated
tree measure. Its scale constant may depend on the fixed A, which is harmless
for the dimension of each constructed compact set. It does not establish
positive Lebesgue length or positive canonical probability of that set.

The separate canonical-support assertion needs more than positive finite
cylinder probability. The note supplies it by proving zero is a support
point at each fixed integer fibre. A sufficiently high off-cycle parent
can avoid the finitely many future orbits starting below a chosen M.
Every inverse suffix then has distinct states above M; uniform reciprocal
packing makes its relative correction small. Sending M and then that
parent's division exponent to infinity establishes the support claim.
At a periodic target, the initial off-cycle edge is explicitly separated
from the repeated calendar.

The physical interval corollary retains the absolute offset bound F:
every target in [AX+F,A(X+H)] receives the stated number of actual sources
inside [X,X+H]. This is a useful statement beyond complete binary periods.
It does not put a fixed low target in every arbitrarily short high interval.
Prior full-dimension canonical laws are credited to Weaver 175.

The exact control exercised 176 clock/residue rows, 556 rows with multiple
children, two rows with three separated children, and 37 explicit ordinary
addresses. It does not prove the external all-scale floor.

## 2. A reciprocal law at an odd-gap stopping time

For a deterministic real seed r>=0, an arbitrary ternary seed z, and k
independent geometric gaps, the least odd representative J above the real
endpoint is the image of the least positive binary representative V above r.
The source calendar is exactly tau=D_k+1, including the terminal odd bit.
Consequently the nearest-distance reciprocal is
2^(tau-1)/(V_tau-r+epsilon), for deterministic epsilon>=1.

The one-bit update gives a nonnegative drift
1/[2(1+S_t+epsilon 2^(-t))], with S_t=(V_t-r)/2^t. The unbounded optional
stop is justified rather than assumed: an unresolved word has only k or
fewer odd departures, so only polynomially many representatives remain,
and every such positive representative is exponentially large. Their
terminal weighted reciprocal mass tends to zero.

Removing the deterministic cutoff changes the accumulated drift by an
absolute bounded amount. The Bernoulli contraction on S has a bounded
Poisson coboundary for 1/[2(1+S)], whose uniform mean is log(2)/2.
This gives, uniformly in all deterministic seed choices and epsilon,

    E[3^k/(J-R_k+epsilon A)] =
       (log(2)/2) E[(D_k+1-max(1,ceil(log_2 epsilon)))_+] + O(1).

The linear and central-limit crossovers follow with uniform integrability
from the geometric-clock second moment. No stationary-law input is needed
for this identity; independent stationary seeds may be integrated afterward.
The relevant moving Mellin cutoff depends on J/A in the same word, and
cannot be substituted for deterministic epsilon. That dependence is retained
as a live target, not silently discarded.

Normal and optimized replays agreed on 36 exact stopped identities and
4,080 exact word identities. The optional-stop and coboundary arguments
remain written proofs.

## 3. Large positive gain does not imply a neighboring large gain

The signed target -2 has a finite sum of squared inverse gains. Indeed its
reflected positive first-hit paths to 2 are simple, have uniformly summable
reciprocals, and their gains are at most C divided by their starting height.
The sums over words stopped at their kth odd inverse therefore tend to
zero. Haar conditioning near -2 and the existing quadratic maximal-gain
bound show that a uniformly bounded gain predominates on those shrinking
ternary classes.

The transfer to positive integers includes every late inverse arrival.
At J=floor((3/5)log_2 Y), the finite residue discrepancy tends to zero;
the orbit-union remainder is O(log(Y) Y^(1-3/200)), smaller than the
selected progression of size Y^(69/70). The upper bound on G(y) follows
from the complete forward orbits of all possible small sources, not a
truncated search. An explicit all-odd inverse prefix gives the lower bound.

Thus almost all selected y congruent to -1 modulo
3^floor(log_3(Y)/70) have Y^(1/200)<=G(y)<=Y^(1/60), while G(2y)
is absolutely bounded. These are positive ordinary counterexamples to a
general raw-gain comparison. They do not have the linear normalized gain
of a hypothetical fixed escaping spine.

## 4. Finite positive rational-base operations

The three-state halving table satisfies a-2j=2b-3j' in every entry.
Summing it gives the exact whole-word carry identity. Positive outgoing
carry cannot disappear by adding leading zero digits. Appending the digit
one implements the odd affine letter.

The crucial positivity constraint is stronger than a formal affine coding:
after a first noninteger value, the reduced dyadic denominator exponent
increases at every letter. A finite word with that denominator has a
minimum possible positive real size. The quantity
(2/3)^d(v+1) stays fixed on an append and decreases by at least a fixed
factor on every allowed halve. Hence a noninteger finite-word path permits
only finitely many subsequent halvings.

The source-free suffix algorithm records nonnegative charges j_i in
{0,1,2}. Its finite identity is
n=2^h p_h+sum(2^(i-1)j_i). An infinite schedule with infinitely many
halvings is a positive ordinary schedule precisely when the charge sum
is a positive finite integer. In particular, the charges eventually vanish.
The noninteger budget proves the converse has actual parities, rather
than merely positive formal endpoints. Eventual passage to 1 is still
unproved; the note identifies an equivalent relative termination problem.

The finite extension exposes one remaining accepting carry bit when only
the h-place source projection is imposed. Rejection has signed register -1
and an absorbing sequence of unit charges after a single transition.
For an accepted schedule whose true integer prefix is simple, all reciprocal
corrections before the wrong letter are uniformly bounded by orbit packing;
after it, finite representability forces geometric height growth and another
uniform reciprocal budget. If the terminal gain is at most A, all wrong
letters lie within O(log(nA)) positions of the end. For each fixed simple
source and bounded A, the number of accepted schedules per length is
therefore bounded independently of that length. No matching lower supply
has been established.

Eliahou and Verger-Gaugry's arXiv v1 asks for an explicit even operation in
Question 4.4; the author note uses the published sequential numbering,
Question 20. The coordinator read the arXiv version directly. The table
answers the operation question, not the Collatz conjecture or their separate
saturated-word frequency questions. No outside Lean bundle for this base
representation was rebuilt.

Finite controls agreed on 3,279 word/register identities, 1,489 noninteger
paths, 57,358 native charges, 4,096 reconstructed sources, and 8,100
accepted/rejected finite bridge schedules.

## 5. Exponent sampling preserves genuine ordinary joins

For one fixed odd b, the starts q_k=2^k b-1 and 3q_k have explicit
long rises. At date k their reversed endpoints are z and 3z+2, with
z=3^(k-1)b-1. Powers of three sample one of two fixed unions of binary
classes. The period modulo 2^t has size 2^(t-2); choosing t near log_2 K
lets the imported native scalar tail control every interval of K exponents
without changing b. All but O(K/sqrt(log K)) exponents genuinely
synchronously join by date k+log_2 K+O(1).

The stronger limiting excess-clock law includes asynchronous meetings.
A meeting before k is algebraically impossible. For a fixed extra deadline,
any pre-rise participant must be within a bounded number of ticks of k.
There are then only finitely many affine suffix formulas. Unequal slopes
have at most one crossing each; equal slopes force equal dates by their
2-adic valuations and then equal effective odd grades. The limiting
ordinary meeting event is therefore the native counted-fusion cylinder,
not merely an upper bound obtained by ignoring accidental intersections.
The fair mixed-parity grade walk gives a matching inverse-square-root tail.

The same argument applies to signed periodic offsets with equal positive
mean odd frequency, after splitting the exponent into common-period
classes. Its constants may depend on the offset.

The original rise formulas and favorable two-step meeting already occur
in Paper 232, section 5. The author added explicit credit before this
review was integrated. The contribution under review is the fixed-odd-part
exponent law and complete excess-clock limit. These typical or alternating
successful exponents do not guarantee a joining cofactor in every physical
demand set. Exact replay checked 3,531 two-arm rises and 24 complete
exponent periods.

## Continuing work

An adaptive sign-barrier stopping argument and new ordinary carry/mass
comparisons are under active development. They are not incorporated into
the verdicts above. Both escape and nonstandard positive cycles remain
part of the complete-resolution target, and the nine-hour pass continues.
