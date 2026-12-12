# A real Fourier estimate for rational clocks

**Proposed written theorem, for review.** Write
\(\lambda=Q/M\) for relatively prime integers \(M>Q>1\).
Let \(D_j\) be independent copies of a finitely supported
integer digit D, and let \(\mu\) be the real law of
\(\sum_{j\ge0}\lambda^j D_j\). Suppose distinct digit words
of each fixed length give distinct finite sums and
\[
                   \kappa=\sum_d\Pr(D=d)^2<\lambda .                   \tag{1}
\]
Then the proposed conclusion is that \(\mu\) has a density
in \(L^2(\mathbb R)\) and, writing \(\rho=1/\lambda\),
\[
           \int_{\rho^n\le|\xi|<\rho^{n+1}}
                  |\widehat\mu(\xi)|^2\,d\xi
                         \ll_A (1+n)^{-A}\qquad(A>0).           \tag{2}
\]
The assertion with a strict reverse inequality in (1) is
impossible, by the collision of two prefixes and the
\(L^2\) small-ball bound. No conclusion at equality is intended.

For unbiased binary digits this applies throughout the rational
range \(1/2<\lambda<1\), including \(2/3\) and \(3/4\).
The distinctness follows by clearing denominators, reading
the final digit modulo M and repeating. More generally this
works for digits distinct modulo M.

### Why this occurs in the Collatz problem

Take a binary Collatz word of l bits with exactly r ones, in
outermost-first order. Its affine intercept is \(D/2^l\)
and slope \(3^r/2^l\), with D as in
[AC (2)](../rational/AC.md). The D values are distinct
modulo \(2^l\). Thus for iid uniform such words, whenever
\[
            1<3^r<2^l,\qquad {l\choose r}>2^l/3^r ,
\]
(2) gives a real density for the limiting intercept, including
\(l=2,r=1\). The fixed linear change of variables merely shifts
the frequency bands. For \({l\choose r}>3^r\) one has a
separate ternary conclusion in
[HOMOGENEOUS](../kepler/HOMOGENEOUS.md). Neither assertion
controls the conditional law after fixing **both** coordinates,
much less a forward trajectory from a specified integer.

For the real input we use the \(L^2\)-dimension conclusion of
[Shmerkin, Theorem 6.2](https://annals.math.princeton.edu/wp-content/uploads/annals-v189-n2-p01-s.pdf).
For comparison see [Varjú](https://arxiv.org/abs/1602.00261)
on algebraic parameters close to one, and
[OpenAI](https://github.com/openai/math/tree/main/preprints/Arithmetic-classification-and-non-Pisot-singularity-for-Bernoulli-convolutions-October-3-2026)
on classification of measure type. We make no claim of priority.
The proof below is independent of a classification theorem.
The infinite-measure step and the passage from sparse paths
to the norm bound in particular need separate scrutiny.

## 1. A pressure bound per rounding change

Normalize the digits by subtracting a common digit and dividing
by the positive gcd of their differences. This only translates
and rescales the series. Use
\[
       f(x)=|\mathbb E e^{2\pi i D x}|^2,\qquad
       w(x)=f(x)^{1-1/L}
\]
for the normalized digits, taking L as in [FINITE](FINITE.md).
Thus \(0\le f\le1\), with equality to one only at integers.

On \(1\le u\le\rho\) use the rounded paths of
[SPARSE](SPARSE.md). In particular
\[
 Q N_{i+1}=M N_i-a_i,\qquad Q x_{i+1}=M x_i+a_i,\qquad
                   |x_i|\le1/2 .
\]
Let \(\mathbb P_n\) be *any* probability on these paths
through step n, let J count \(a_i\ne0\) for \(0\le i<n\)
and let \(B=\mathbb E_n J\). By SPARSE,
\(\log(n+1)=o(B)\) uniformly. We will prove
\[
 \limsup_n \frac1B\left[
 H_{\mathbb P_n}(N_0,a_0,\ldots,a_{n-1})+
       \mathbb E_n\sum_{i<n}\log w(x_i)\right]\le0.             \tag{3}
\]
Here \(\log0=-\infty\). A key distinction from
[the other orientation](../kepler/HOMOGENEOUS.md) is that
the **integer** part of the expanding frequency is determined
by the causal history. When passing to limits, keep it in
the compact group \(\mathbb Z_Q\). The real fractional part
at the current date generally is not known from that history.

## 2. Discarding sparse pieces at sublinear information cost

The initial integer has bounded entropy. Give also the length
of the initial zero string at cost \(O(\log(n+1))\).
Number the remaining items, a jump with h subsequent zeros,
including the possibly unfinished last item. Consider the
measure of their lengths obtained by taking expected counts
and dividing by B. On an arbitrary subsequence pass further
to a weak limit on \(\mathbb N_0\cup\{\infty\}\).
Choose \(A_n\to\infty\) sufficiently slowly that
\[
 \lim_{R\to\infty}\limsup_n B^{-1}
                \mathbb E_n\#\{R<h<A_n\}=0 .                   \tag{4}
\]
Use convergence of the masses at each finite h by a diagonal
argument. No bound on the log moment is assumed.

For each item with \(h\ge A_n\) mark the interval of
\(\lceil C_n\log(1+h)\rceil\) items ending there, clipped at
the beginning. Choose \(C_n\to\infty\) still more slowly,
at most \(\log A_n\), so that SPARSE part 2 applies with
constant \(2C_n\) at every \(h\ge A_n\). The deterministic
partition of [CUTS §2](../rational/CUTS.md) gives pieces
covering this union with no overlap. A piece with final h
zero labels has at most \(2C_n\log h\) jumps, at most
\(h^4\) steps, and
\[
              \sum_{\rm pieces}\log(1+h)
                              \ll J/C_n+\log(n+1).              \tag{5}
\]
The proof there of (5)–(7) uses only the item list, the
thresholds and \(\log(n+1)=o(B)\). In particular the physical
positions, lengths and final h values can be given by data W
of entropy \(o(B)\). Indeed the lengths of the intervening
retained portions of m items are at most \(A_n m\);
the number of pieces times \(\log A_n\) has expectation
\(o(B)\) by (5), and one uses \(\log(1+m)\le\epsilon m+C_\epsilon\).

In each marked piece its starting integer is already known
when it is reached. By SPARSE part 2 the list of possible
labels there costs \(O(\log(1+h))\) nats, thus \(o(B)\)
altogether by (5). With \(H_i\) the realized conditional
entropy of \(a_i\) given W, the initial data just described
and the preceding labels, we get
\[
 H_{\mathbb P_n}(N_0,a_{[0,n)})\le
           o(B)+\mathbb E_n\sum_{i\ {\rm retained}} H_i .     \tag{6}
\]
We may drop the log weights at omitted dates for an upper
bound. The judgment whether date i is retained is made from
the conditioning data in (6).

## 3. Tails at retained dates

Set \(D_i=v_Q(N_i)\), the greatest j with \(Q^j\mid N_i\).
It is finite and \(O(n+1)\), since \(1\le N_i\ll \rho^n\).
Zero labels decrease D by one. A jump i of large depth has
\[
                  D_{i+s}\le C s
              \quad(1\le s\le c_0 D_i,\ i+s\le n) .             \tag{7}
\]
Indeed
\[
       Q^s N_{i+s}=M^s N_i-S,\qquad
       S=\sum_{k<s}Q^k M^{s-1-k} a_{i+k},\qquad |S|\ll M^s .
\]
If S vanished, \(Q^s\mid N_i\) and
\(x_{i+s}=\rho^s x_i\). Thus the first s steps would be
roundings of the integer trajectory \(\rho^k N_i\) with
errors \(\rho^k x_i\) of size strictly below one half for
\(k<s\), and the prescribed last rounding agrees too.
There would be no jump at i. Thus \(S\ne0\),
\(v_Q(S)\le C s<D_i\) for small \(c_0\), proving (7).
This works for composite Q as well.

For later reference we detail the estimate
\[
 \lim_{R\to\infty}\limsup_n B^{-1}
   \mathbb E_n\!\sum_{\substack{\rm retained\ jumps\ i\\D_i>R}}
                        \log(2+D_i)=0 .                        \tag{8}
\]
Take \(Cc_0<1/4\). Each such i sends weight \(1/s\)
at offsets \(T<s\le c_0 D_i\). For two contributing
centers \(i<j\) at the same date v,
\(v-j\le c_0 D_j\le(j-i)/4\). Hence all these distances
are geometrically separated. At a date in the h zero
steps after one jump through the following jump, the
contributing centers are earlier than the zero steps.
Their distance to the first zero date is at least
\(h/C\) by (7), since that date has depth at least h.
Together these facts give total weight in that segment
\(O(\min(1,(1+h)/T))\). For \(h=0\) this follows just
from geometric separation. At the final unfinished item
the same argument covers its h steps. Summing over retained
items and using (4), the contribution divided by B tends
to zero as T grows. The intervening boundaries can be
charged separately at \(O(1)\) each.

The weight received in each marked piece of length m is
\(O(1+\log m)\), since all sending centers are earlier
than the piece. This costs \(o(B)\) by (5). For contributions
beyond the horizon one can extend the rounded path through
\(n+O(n)\) dates so that the geometric separation still holds.
Their total cost is \(O(\log(n+1))\) by distance from the
horizon. The weight sent by a jump with \(D_i>T^3\)
is at least a constant times \(\log(2+D_i)\) for T large.
This proves (8).

At a retained date the current depth is known. For \(D_i>R\)
bound entropy by the code which gives probability
\((2+D_i)^{-2}\) to the jump event, split uniformly among
nonzero labels, and the rest to zero. The jump contribution
is negligible by (8), the zero contribution \(O(J/R)\)
by the depth drift on each zero string. At \(D_i\le R\)
there are only \(O_R(J+1)\) dates. Write d for age, the
distance to the preceding jump strictly before the current
date. Discard the first jump at bounded cost if necessary.
On retained dates of age exceeding l the expected number
of jumps divided by B tends to zero with l by (4), apart
from \(o(B)\) boundaries. Concavity of binary entropy of
the jump indicator and the bounded alphabet now give
\[
 \lim_{l\to\infty}\limsup_n B^{-1}
            \mathbb E_n\sum_{\rm retained,\ d>l} H_i=0.        \tag{9}
\]

## 4. Limiting laws

Take the expected counting measure on retained items divided
by B, retaining in a two-sided window around each item the
lengths, labels, Q-adic integers and real phases. Pad beyond
the component of contiguous retained items. Boundaries are
\(o(B)\) in expectation by (5). There is a stationary
subprobability limit along a subsequence by (4), compactness
of the coordinates for bounded lengths, and telescoping.
For tightness at a fixed offset in the item sequence charge
each long item at most once to that offset. If the retained
mass tends to zero then (9) and bounded entropy at bounded
ages prove (3) directly.

Count all dates in each item in the limit to obtain an
invariant measure m, possibly infinite. Local windows of
this measure are supported on limits of actual paths.
There are infinitely many jumps in both directions, and
the jump event has finite measure. On dates of age at
most l the measures converge on continuous local tests:
for each age \(k\le l\) count its date from the preceding
jump, using a bounded window of items and checking that
the next jump is at least k steps away. The dates lost
at piece ends have expected count \(o(B)\) at fixed l.
The origin is now an ordinary date of the path.

For the entropy upper bound, fix l and use only the age
through l, finitely many past labels and \(N_i\bmod Q^j\)
for fixed j. All are functions of the conditioning data
in (6), so this can only increase the entropy, also after
averaging over dates by concavity. These finite entropies
on bounded-age dates pass to the limit. On the same dates
truncate \(\log w\) below at \(-K\), a continuous test,
dropping all other log weights. Refine the conditionings,
send K to infinity, then use (9) to increase l. The limsup
in (3) is bounded above by
\[
          H_m(a_0\mid a_{i<0},N_0)+
                                \int\log w(x_0)\,dm .           \tag{10}
\]
These are integrated quantities on the sigma-finite
conditioning field. The entropy is finite by the depth
code and the same bound as in (8) on integer depths
truncated at any fixed level, followed by monotone
convergence. Alternatively, for the infinite components
use the zero-entropy assertion below, and for the finite
ones the code and the depth estimate of ADIC §1.
For clarity, the jump-depth bound passes on the jump
slice, using the next item as necessary for age tails.
On bounded depths each depth level has mass at most the
jump mass by counting runs. Infinite depth has zero
measure on jumps by (8), hence also at other dates
by two-sided recurrence and the zero-label relation.

Use the ergodic decomposition of the finite item law,
counting all dates for each component. The component is
known from the past labels and \(N_0\) up to null sets.
Indeed the real phase is recovered from the entire future
label sequence by \(\rho>1\), and the integer coordinate
is recovered from those labels in \(\mathbb Z_Q\).
Thus the entire stationary item law on a component is
determined by its label law. Backward averages of finite
label tests at jump dates recover the latter. Equivalently
use the item process with the adjacent jump as origin.
The conditional entropy in (10) therefore disintegrates
as the average over components, first on finite age slices.

On an infinite component the entropy is zero by the
[Q-adic recovery argument](../kepler/ADIC.md), and the
potential is nonpositive. On a finite component normalize
to probability and use [FINITE §3](FINITE.md).
This proves (3), taking a subsequence realizing any
putative violation.

## 5. Summing the bands

Any jump has at least one adjacent phase at distance
at least \(1/(M+Q)\) from zero. The maximum of f on
these centered phases is strictly below one. Each phase
can serve at most two jumps. Hence
\[
          \sum_{i<n}\log f(x_i)
            \le\sum_{i<n}\log w(x_i)-c(J-1)
\]
for some \(c>0\), because the last phase may be missing.
For each word \((N_0,a_{[0,n)})\) take a point with product
of f at least half the supremum, dropping zero products.
Sample these representatives with probabilities proportional
to their products. The entropy variational identity, (3)
and \(\log(n+1)=o(B)\) give
\[
            \sum_{\rm words}\sup\prod_{i<n} f(x_i)
                          \ll_A (1+n)^{-A}                     \tag{11}
\]
for every A. Indeed the log of the representative sum is at
most \(-c(B-1)+o(B)\).

A word fixes \(N_n\), hence occupies length at most
\(\rho^{-n}\) in u. For \(\xi=\rho^n u\), \(1\le u<\rho\),
\(|\widehat\mu(\xi)|^2\le\prod_{i<n} f(x_i(u))\), by
dropping the factor at n and the infinite tail. Changing
variables and using (11) proves (2) on positive frequencies,
and symmetry gives the other half. The density assertion
follows by Plancherel. Finally if \(\kappa>\lambda\), matching
prefixes gives mass at least \(\kappa^n\) to the event that
two independent infinite sums differ by \(O(\lambda^n)\).
An \(L^2\) density gives \(O(\lambda^n)\) by Cauchy–Schwarz,
which is impossible in this case.

## 6. Continuity at the two-bit Collatz clock

If additionally \(\kappa<\lambda^2\), the even and odd
subseries have \(L^2\) densities separately. Indeed use
the same D with contraction \(\lambda^2\) and (2), noting
that a collision of finite sums at every other position
would also give an exact overlap at the original ratio.
The two densities are related by a dilation. Their convolution
is continuous, compactly supported and has modulus
\[
          \sup_x |g(x+h)-g(x)|
                    \ll_A (1+\log(1/|h|))^{-A}
                                    \quad (0<|h|\le1/2)
\]
for each A. To see this, use Cauchy–Schwarz and (2) on
the two transforms above frequency \(|h|^{-1/2}\), and
the bound \(O(|h|^{1/2})\) for the change of phase below
it. In particular the conclusion applies to unbiased
binary digits for every rational \(1/\sqrt2<\lambda<1\),
including the two-bit Collatz ratio \(3/4\).

## Verification boundary

[Rounding.lean](Rounding.lean) proves the transport equations,
nonvanishing after a first jump, a size bound, and the
Q-adic depth restriction used in (7). The last statement
has the exact form
\[
 Q^{s+d}\mid N_0,\quad Q^d\mid N_s,\quad a_0\ne0
             \quad\Longrightarrow\quad Q^{s+d}\le M^s
\]
for positive s under the displayed recursions and centered
phase bounds. It also checks the divisibility from a run
of zero labels used in SPARSE. These are finite arithmetic
statements. The Diophantine, entropy and Fourier arguments
in these notes are written proofs only.
