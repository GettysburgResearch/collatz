# Component labels on the primes

**PROPOSED written theorem, with source-qualified dependencies.**
Use \(T(2x)=x,\ T(2x+1)=3x+2\) on positive integers. A mark f
here is bounded, has a natural mean and satisfies \(f(Tx)=f(x)\)
above some fixed height. We use [CURVES](CURVES.md) and its
indicated inputs, the counting estimate (4) of
[PR231, RANGE](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/RANGE.md),
and [the prime grid argument](PRIME_GRIDS.md). The density inputs
for actual components are listed in [APPLICATIONS](APPLICATIONS.md).
See [arithmetic inputs](PRIME_INPUTS.md) for the outside prime
theorems and proofs of the elementary bounds used below.
All logarithms without subscripts are natural. Write
\(e(u)=\exp(2\pi i u)\).

## 1. Results

For any mark f of ordinary mean d,
\[
 \boxed{\quad
       \sup_{\alpha\in\mathbb R}
          \left|\sum_{p\le X,\ p\ {\rm prime}}
                         (f(p)-d)e(\alpha p)\right|
                    =o(X/\log X).
       \quad}                                                       \tag{1}
\]
In particular every ordinary component has the same relative
density among primes as among all integers. This holds among
primes in every fixed reduced progression as well, by finite
Fourier inversion and the prime number theorem for that progression.

Here is the more general assertion proved below. Let I be a compact
interval of positive length in \((0,\infty)\). Take \(p\) uniformly
among the primes of \(NI\). Use the signed **linear** templates
of CURVES (1)–(2) with \(P(u)=u\), so
\[
   y_i(v)=b_i+\lambda_i v,\qquad \lambda_i=c_i A/D,\qquad
   y_i(v)\asymp N,\quad |\lambda_i|\asymp1\quad(v/N\in I).
\]
Here A is a fixed column of real algebraic numbers linearly
independent over the rationals. The rows \(c_i\) are integral
and D is a positive integer, all of size \(N^{o(1)}\). The
translations \(b_i\) are real. Require distinct slopes modulo
\(2^{\mathbb Z}3^{\mathbb Z}\), with the same allowance as
CURVES §6 for smooth ratios \(2^u3^v\) with
\(|v|/\sqrt{\log N}\to\infty\). The number of templates is fixed.
Take \(x_i(p)=y_i(p)+O(1)\) integral with arbitrary bounded
rounding errors. For fixed marks \(f_i\) of means \(d_i\),
\[
   \sup_{\alpha\in\mathbb R}\left|
       \mathbb E_p e(\alpha p)
       \left(\prod_i f_i(x_i(p))-\prod_i d_i\right)\right|=o(1).
                                                                        \tag{2}
\]
This gives (1) on proportional intervals. The prime number theorem
bounds the omitted initial portion, which can then be shrunk to zero.

Thus one can prescribe the components of \(p,\ N-p,\ 5p\)
at once on any fixed interior parameter interval. For any two
components \(C_1,C_2\) of densities \(d_1,d_2\),
\[
    \#\{p<N:\ p\ {\rm prime},\ p\in C_1,\ N-p\in C_2\}
                =(d_1d_2+o(1))\,N/\log N.                            \tag{3}
\]
First omit the endpoints, then restore them by the prime number
theorem. The same argument works for unions. Taking \(C_1=C_2\)
equal to a hypothetical failing component would give the
representation for **every** large N. Section 5 gives the
consequences with all summands prime.

## 2. Thickening a prime while preserving its labels

Fix \(0<\eta<1/10\). Put \(V=p+U\), with U uniform on the first
\(\lfloor N^\eta\rfloor\) nonnegative integers independently of p.
We will replace \(x_i(p)\) by \(\lfloor y_i(V)\rfloor\).
For each i,
\[
      \Pr\{f_i(x_i(p))\ne f_i(\lfloor y_i(V)\rfloor)\}
                          \ll \sqrt\eta+o(1).                         \tag{4}
\]
The constant is independent of \(\eta\). The limit in the error
is first taken with \(\eta\) fixed.

It suffices to compare \(z=\lfloor\lambda p+b\rfloor\) with
\(z+h\) uniformly for fixed-in-advance integer shifts
\(|h|\ll 1+N^\eta\). Indeed conditional on U each of the two
desired inputs has this form with only a bounded number of
possible h, even when the rounding rules depend on p. We bound
the probability of a failure of **counted fusion** by a time
\(m=\lfloor c_*\log_2 N\rfloor\), where \(0<c_*<1/4\) is fixed
and specified below. This means equality of actual states and
of the odd counts at time m. All earlier heights are
\(\gg N2^{-m}\), since the shortcut map decreases by at most
a factor two. Fusion therefore implies equal marks. Its occurrence
is a function of \(z\bmod 2^m\), since raising z by \(2^m\)
preserves the two counts and adds equal terms to the two states
if their counts agree. On a uniform binary input, RANGE (4)
bounds the failure probability by
\[
                  \ll (1+\sqrt{\log(2+|h|)})/\sqrt m.
\]

### Rational slopes, including large powers of two

Write \(\lambda=c/D_0\) in lowest terms, \(g=v_2(c)\) and
\(c=2^g d\) with d odd, allowing either sign. All rational slopes
here have numerator and denominator \(N^{o(1)}\), by linear
independence of the fixed entries of A and clearing fixed rational
coordinates in a number-field basis. Thus \(g=o(m)\).

By Brun–Titchmarsh applied to the modulus \(D_0\,2^m\) and
the prime number theorem for \(NI\), the law of p on its
reduced residue classes is dominated by a constant times
the uniform law there. Indeed the modulus is at most \(N^{1/3}\)
eventually. No prime in the sample divides it. For an upper bound
we may consequently use
\[
             p=r+D_0 j,\qquad r\ \text{uniform reduced mod }D_0,
                     \quad j\ \text{uniform mod }2^m
\]
independently, at cost of at most another factor of two for
dropping the parity restriction on j. Use one representative
for each r, including \(r=0\) if \(D_0=1\). Now
\(z=\lfloor cr/D_0+b\rfloor+2^g d j\). If \(g=0\) the
uniform-input estimate above already suffices.

For \(g>0\), \(D_0\) is odd. Conditional on r the low g bits
of z are fixed, and the remaining \(m-g\) bits are uniform.
Write \(W=z\bmod 2^g\). We claim uniformly in all integer h that
\[
            \mathbb E_r |Q_g(W+h)-g/2|
                            \ll \sqrt{\log(2D_0)} .                 \tag{5}
\]
Here \(Q_t(x)\) counts odd departures at dates \(0,\ldots,t-1\)
and depends only on \(x\bmod 2^t\), also for signed integers.
For \(0\le l\le g\) the distribution of \(W\bmod 2^l\) equals
that of
\[
               \lfloor 2^l R/D_0+b\rfloor\bmod 2^l
\]
with R uniform on reduced residues modulo \(D_0\). This follows
by multiplying r by the unit \(2^{g-l}d\bmod D_0\). Each class
corresponds to an interval on the circle of relative length
\(2^{-l}\). Inclusion-exclusion gives mass
\(2^{-l}+O(\tau(D_0)/\phi(D_0))\), where \(\tau\) is the divisor
count and \(\phi\) is Euler's totient. Also the elementary
site count gives mass at most
\((D_0 2^{-l}+2)/\phi(D_0)\). We have \(2^g\ll D_0\) by the
slope bound.

For growing \(D_0\) use the classical estimates
\(\log \tau(D_0)\ll\log D_0/\log\log D_0\) and
\(D_0/\phi(D_0)\ll\log\log D_0\). At
\[
        l=\max\{0,g-\lceil C\log D_0/\log\log D_0\rceil\},
\]
the first bound on class masses gives domination by twice uniform
for sufficiently large absolute C, with \(l=0\) trivial. The
expected absolute centered grade through l steps is \(O(\sqrt l)\)
by the parity bijection. For the remaining \(g-l\) steps the
whole g-bit law is dominated by \(O(\log\log D_0)\) times uniform
by the second bound. Under uniform digits the remaining count
is binomial, so by the second moment and Cauchy–Schwarz its
expected absolute centered value under the dominated law is
\(O(\sqrt{(g-l)\log\log D_0})\). Adding h preserves both
dominations. This proves (5), with bounded \(D_0\) immediate.

For fixed r peel the g steps. Write the two starting values as
\(2^g Z+W,\ 2^g Z+W+h\) with the same Z. The new states have
the form
\[
     3^{Q_g(W)}Z+T^g W,\qquad 3^{Q_g(W+h)}Z+T^g(W+h).
\]
In doing this calculation we may give j an independent uniform
binary tail. The smaller-grade state is fresh Haar, the other
is \(3^k\) times it plus an integral offset c', where
\(k=|Q_g(W+h)-Q_g(W)|\). The normalized absolute offset
\(|c'|/3^k\) is at most \(|T^g W|+|T^g(W+h)|\), whose
logarithm after adding two is \(O(1+g+\log(2+|h|))\), directly
from the map. Apply RANGE (4) for \(m-g\) steps and average
using (5). The bound is
\[
               \ll \frac{1+\sqrt{\log(2D_0)}+
                       \sqrt{\log(2+|h|)}}{\sqrt m},
\]
which suffices. The peeled argument handles the possibly large
power of two in the numerator without a loss growing like
\(D_0/\phi(D_0)\) on the final probability.

### Irrational algebraic slopes

Let the fixed entries of A belong to a number field of degree
\(d_*\ge1\). Take \(c_*=1/(100d_*)\) in all cases. We show
that when \(\lambda\) is irrational, \(z\bmod2^m\) has mass
\(2^{-m}+o(2^{-m})\) in every class. For integers
\(1\le j\le N^{4c_*}\), approximate \(j\lambda/2^m\) by a
reduced fraction \(a/q\), \(q\le \lfloor\sqrt N\rfloor\)
and error at most \(1/(q\lfloor\sqrt N\rfloor)\).
The field norm gives
\[
   N^{-o(1)}(qj)^{-(d_*-1)}\ \ll
     |qj\lambda-2^m a|\ \ll\ N^{-1/2+c_*},
\]
since multiplication by an integer \(N^{o(1)}\) clears
denominators in the ring of integers, each other conjugate
has magnitude at most \(N^{o(1)}qj\), and the norm is a nonzero
integer. In particular \(q\ge N^{1/(8d_*)}\) eventually.
The proof of PRIME_GRIDS (1) with \(\kappa=0,\ H\asymp N\)
then gives normalized prime character averages
\(O(N^{-1/(16d_*)+o(1)})\), by its displayed squared bound
and the two estimates for the middle terms.
As in CURVES §2 convolve the law of
\(\{(\lambda p+b)/2^m\}\) with a Fejér kernel of order
\(\lfloor N^{4c_*}\rfloor\). The density differs from one by at most
\(N^{4c_*-1/(16d_*)+o(1)}=o(2^{-m})\). The displacement is
at most \(N^{-2c_*}\) except with probability \(O(N^{-2c_*})\),
by the kernel bound in CURVES. Thus the original law has
interval discrepancy \(o(2^{-m})\).
The classes of z are precisely intervals of length \(2^{-m}\),
proving the claim and hence (4).

## 3. Restoring the deleted time

By (4), after scaling each mark to absolute value at most one, we
may first target (2) with
\[
        G(v)=\prod_i f_i(\lfloor y_i(v)\rfloor)-\prod_i d_i,
              \qquad v=p+U .
\]
This costs \(O(\sqrt\eta)+o(1)\) in (2) even with the character.
Extend the same templates to the margin reached by U.
Fix \(\eta\) and any sequence of frequencies. Use the subsequence
and the three real weights W of PRIME_GRIDS §§2–3. For each
\(\kappa=\kappa_j\) sample v from the corrected weight \(W^\circ\)
in (5) of that note, normalized to probability. We claim
\[
              \lim_{j\to\infty}\limsup_N
                    |\mathbb E_{W^\circ}G(v)|=0 .                  \tag{6}
\]
We detail the modifications to CURVES §§3–5. In particular
there is no assumption that weak convergence on full prime
octaves suffices for the terminal mark.

For each fixed j every marginal rounded input is dominated by
\(O_\eta(1/N)\) per integer, since the weight is bounded above
and below and the slope magnitudes are bounded away from zero.
Thus all one-arm tightness, order and carry estimates in
CURVES §4 continue to hold unconditionally. The cell here is the
H-cell from PRIME_GRIDS §3. Put \(t_0=(1-\kappa)/\nu\).
First aim at an endpoint \(t_*<t_0\), positive and distinct from
the possible exceptional date. Start at a small \(s>0\) and,
if the exceptional date lies in \((s,t_*)\), remove a small open
neighborhood of it with closure in that interval. Write K for
the remaining compact set in \([s,t_*]\).

For any fixed list of strictly separated pieces in K of total
duration at most the allowed \(\lambda\), PRIME_GRIDS (6) gives
the grid input in CURVES §3. All phase rounding, peeling and
joint increment comparisons there hold with those grids, including
the extension in §6 of CURVES for widely separated smooth slopes.
For multiple prospective evaluations the joint maps on different
pieces are independent in the limit, and for one input per arm on
a single piece the centered increments are independent normals.
This description is conditional on the H-cell in the mean sense
of CURVES §4. The data still required from that section are the
order and carry comparisons with polynomial initial offsets.
Their exceptional probabilities tend to zero on average over cells
by the marginal domination just established. The same subsequence
extraction on a countable set of tests as there therefore applies.

Inward deletions, composition, and truncation of product-space
degrees in CURVES §4 now give independence for all the finitely
many short pieces in a fixed partition of K. These steps require
only a positive \(\lambda\) on this **fixed** K. Inward deletions
and subdivisions stay in K. For the degree argument one subdivides
each short piece into M parts, retaining degrees at most \(M^{3/4}\).
For fixed K the total duration in any term of the resulting
product or its squared absolute value is \(O(M^{-1/4})\).
It eventually fits the allowance for K, including terms on both
sides of the gap. The argument does not require independence of
the grade map on the omitted interval.

To see explicitly how to pass the gap, use the outward brackets
of CURVES §4, first at \(-\epsilon,+\epsilon\) at s for the
normalized grades
\[
                 (Q_{n_s}-n_s/2)/\sqrt{\log N}.
\]
At each partition cut round the two bounding outputs outwards
on a fixed mesh of size \(\Delta\), then add one more mesh step
outwards. Across the gap retain these grades, further enlarging
the bounds by \(\epsilon\) on either side (rounded up to mesh
size). The actual centered grade increments across it have
absolute value at most \(\epsilon\) except with probability
tending to zero as its duration goes to zero after N grows,
by unconditional tightness. The unconditional carry bounds at
both ends still hold. Similarly the actual initial centered
grades lie within \(\epsilon/2\) except for a probability vanishing
as \(s\downarrow0\). The order comparison now traps each actual
output with the same vanishing normalized error and mesh slack
as in CURVES. All failure probabilities here are averaged over the
cells. In particular no estimate on an arbitrarily selected
cell is needed.

For the limiting independent short maps the conditional expected
width is the entering width by monotonicity and the centered
normal marginal. The total expected width at the end is at most
\(4\epsilon+O(m'\Delta)\) per coordinate for a partition into
\(m'\) pieces. The lower comparison has the law of a sum of
independent normal increments of total variance \(|K|/4\)
per arm, plus errors bounded by \(2\epsilon+O(m'\Delta)\),
by using its transition laws. This argument can first use a finite
box of mesh points with exits discarded, and then enlarge the box,
as in CURVES §4. For fixed K let \(\Delta\downarrow0\) before
shrinking s and the omitted duration. Then let \(\epsilon\downarrow0\).
It follows that at \(t_*\) the conditional centered grade vector
converges in mean bounded-Lipschitz distance to the law of
independent centered normals of variance \(t_*/4\). Let
\(t_*\uparrow t_0\) through allowed dates. Unconditional tightness
again gives the corresponding assertion at \(t_0\), including
when \(t_0\) itself is exceptional.

## 4. Landing and returning to the primes

Apply CURVES §5 to this conditional limit. Its landing height
exponent is \(n=\lfloor\kappa L/\log 2\rfloor\).
Our H-cell has length comparable to \(N2^{-n}\exp(-\sqrt L)\),
sufficient for the within-cell estimate there. The domination of
the rescaled common input z in each fixed grade bin changes by
at most a factor \(O_\eta(1)\) from the bounded corrected weight.
Thus the probability of mark variation in a bin of normalized width
\(\zeta\) is \(O_\eta(\zeta/\sqrt\kappa)+o(1)\).
As in CURVES the conditional Gaussian bin probabilities weight
these costs before summation. First take \(N\to\infty\) for the
fixed grid, then shrink the bins and enlarge the grade window
at fixed \(\kappa\). This gives the same replacement by Gaussian
averages of the terminal profiles as there, now integrated against
\(W^\circ\).

For the final squared profile error the nonnegative integrand
under the corrected law is bounded in expectation by \(O_\eta(1)\)
times its expectation for the ordinary uniform v on \(NI\).
The variation bound and SPECTRUM argument of CURVES §5 apply
to that ordinary expectation. The error tends to zero on letting
\(\kappa_j\downarrow0\), since the domination constant is independent
of j. This proves (6).

The total mass of \(W^\circ/N\) is bounded. Its constant part
\(C_0/N\) integrates G to \(o(1)\) for fixed j by CURVES, with
the omitted endpoints negligible. By PRIME_GRIDS (4) the remaining
change from \(W^\circ-C_0\) to W for this bounded test tends to
zero in the order of limits in (6). The desired expression
\(N^{-1}\sum_v W(v)G(v)\) is independent of j. It tends to zero
on the extracted subsequence for each of the three weights.
Since every starting sequence admits this extraction, the same
holds without subsequences and uniformly over additive frequencies.
Finally let \(\eta\downarrow0\) in (4). This proves (2).

## 5. Prescribed components in sums of primes

Let \(R_k(n)\) count ordered representations of n as a sum of k
primes. For fixed prescribed components \(C_i\) of densities \(d_i\)
write \(R_{k,C}(n)\) for the count with the i-th prime in \(C_i\).
Then
\[
 \begin{split}
 R_{3,C}(n)&=(d_1d_2d_3+o(1))\,R_3(n)
                  &&\text{as odd }n\to\infty,\\
 R_{2,C}(n)&=(d_1d_2+o(1))\,R_2(n)
                  &&\text{for almost all even }n .
 \end{split}                                                        \tag{7}
\]
The second limit means convergence in density among even integers.
The same assertions hold for arbitrary fixed unions of components.

For the first assertion take h equal to one in
[PRIME_SUMS (1)](PRIME_SUMS.md), which also proves the stronger
result with growing prescribed histories. Cases with any summand
2 contribute \(O(n)\) representations, negligible at that scale.
The second assertion follows from [PRIME_SUMS §6](PRIME_SUMS.md).
In particular any failing component would supply all the summands
in these two statements. No assertion is made for every large
even integer with both summands prime.
