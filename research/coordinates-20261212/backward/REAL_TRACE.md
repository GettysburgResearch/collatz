# A stationary real density on every odd ternary lattice

**PROPOSED conditional written theorem.** The analytic input is the
rounded-path estimate (P) below, proposed in
[PR 232, REAL_PRESSURE](https://github.com/GettysburgResearch/collatz/blob/f1732bb93e1f484f235c0ac648fceb9fd2826fd9/research/pointwise-20261212/recovered/REAL_PRESSURE.md)
with its [clock conventions](https://github.com/GettysburgResearch/collatz/blob/f1732bb93e1f484f235c0ac648fceb9fd2826fd9/research/pointwise-20261212/recovered/REAL_CONTEXT.md).
We use its stated generality for finite clock symbols that can
record a mask. This input and its dependencies remain unreviewed.
The arithmetic identities in §2 are independent of it. This note
concerns the shortcut Collatz map \(T(2m)=m,\ T(2m+1)=3m+2\)
and the positive rational extension specified in §1.

## 1. Results

Let \(G_i\) be independent with \(\Pr(G_i=k)=2^{-k}\)
for integers \(k\ge1\). Let
\[
         B=\sum_{i\ge1}3^{i-1}2^{-(G_1+\cdots+G_i)} .
\]
Equivalently use independent fair bits with the maps
\(f_0(v)=v/2,\ f_1(v)=(3v+1)/2\), first bit outermost, or the
gap maps \(F_k(v)=(3v+1)/2^k\). The strong law gives almost sure
convergence. Define the odd lattice at depth d by
\[
             X_d=\{m/3^d:m>0,\ m\ {\rm odd}\}.
\]
It includes rationals with a smaller reduced denominator.

Under (P), B has a nonnegative lower semicontinuous real density g
satisfying the following pointwise assertions.

* \(g=0\) on \((-\infty,0]\), and g is bounded below by a positive
  constant on every compact subinterval of \((0,\infty)\).
* At **every** depth \(d\ge0\),
  \[
     \boxed{\displaystyle 3^{-d}\sum_{y\in X_d}g(y)=1/2.}          \tag{1}
  \]
  In particular \(0<g(y)<\infty\) at every point in these
  lattices. At each such y,
  \[
                 g(y)=\tfrac13\sum_{k\ge1}
                                  g((2^k y-1)/3).                 \tag{2}
  \]
  A value of an arbitrary almost-everywhere representative
  would not define this assertion.

There is a corresponding local limit with actual rational inputs.
For \(s\ge1\) send \(x=u/3^s\in X_s\) to
\[
     R_s x=\frac{u+3^{s-1}}{2^{v_2(u+3^{s-1})}\,3^{s-1}}
                      \in X_{s-1}.
\]
This is exactly the next-odd Collatz transition on that rational,
with parity of an odd-denominator rational determined by the
numerator. Let \(R_{d,j}=R_{d+1}\circ\cdots\circ R_{d+j}\).
For **any fixed** d and bounded positive interval I of nonzero
length, choose x uniformly on \(X_{d+j}\cap I\). As \(j\to\infty\),
\[
  \boxed{\displaystyle
        \mathcal L(R_{d,j}x)\longrightarrow
           \sum_{y\in X_d}2\cdot3^{-d}g(y)\,\delta_y
                       \quad\text{in total variation}.}           \tag{3}
\]
At \(d=0\) the limit is a probability on the positive odd integers,
independent of I and positive at every one of them. Restricting
the initial numerator to be coprime to three is **not** part of
(3). The final paragraph gives the corresponding restriction.

This differs from a weak real limit. For example, it fixes the
probability of every exact target and the whole limiting law at
the same time. It does not show that any one positive integer
ever visits another.

## 2. An exact arithmetic identity and the upper bound to prove

For nonnegative functions on the real line write
\[
   (Lh)(v)=h(2v)+\tfrac13 h((2v-1)/3),\qquad
   (Ph)(v)=\tfrac13\sum_{k\ge1}h((2^k v-1)/3).
\]
These are the forward operators on real densities under a fair
bit and an independent gap, respectively. The inverse argument of
the k-th gap at \(m/3^d\) has numerator \(2^k m-3^d\) on the
next lattice. For an odd signed numerator u with \(u+3^d\ne0\),
there is exactly one possible pair
\[
        k=v_2(u+3^d),\qquad m=(u+3^d)/2^k .
\]
When \(u>0\), one has \(m>0\). Hence for every nonnegative h
\[
   3^{-d}\sum_{y\in X_d} P^j h(y)
       \ \le\ 3^{-d-j}
        \sum_{u\in\mathbb Z\ {\rm odd}} h(u/3^{d+j}).              \tag{4}
\]
To iterate, use the two-sided odd lattice for upper bounds at
intermediate steps. If h vanishes on the nonpositive half-line,
equality holds with only \(u>0\) on the right. More precisely,
for any such h,
\[
 P^j h(y)=3^{-j}
       \sum_{\substack{x\in X_{d+j}\\R_{d,j}x=y}}h(x).            \tag{5}
\]
The uniqueness is at each depth and uses the actual incoming
numerator, including when it is a multiple of three.

We will construct an everywhere defined lower semicontinuous
density \(g\ge0\), supported in the positive half-line in the sense
\(g(v)=0\) for \(v\le0\), such that
\[
               Lg=g\quad\text{pointwise}.                         \tag{6}
\]
This gives \(g\ge Pg\) by expanding the first summand repeatedly,
with a nonnegative remainder. Therefore
\[
  3^{-d}\sum_{y\in X_d} g(y)
      \ \ge\ 3^{-d-j}\sum_{u>0\ {\rm odd}} g(u/3^{d+j}).
\]
The lower limit of the latter is at least \(1/2\) by lower
semicontinuity and Fatou applied to the midpoint step functions
on intervals of length \(2/3^{d+j}\).

For the opposite inequality it suffices to prove, for each
nonnegative Schwartz probability density \(\phi\) of compact
Fourier support, that
\[
             \liminf_{j\to\infty}P^j\phi(v)\ge g(v)
                        \quad\text{for every real }v.             \tag{7}
\]
Such densities exist by squaring the modulus of an inverse Fourier
transform of a nonzero smooth compactly supported function and
normalizing. In (4) the signed-lattice Riemann sum for \(\phi\)
tends to \(1/2\), so Fatou and (7) give the upper bound. We prove
(7) via a conditional estimate in the supremum norm. This is the
step for which a marginal \(L^p\) density alone would be insufficient.

## 3. Blocks and the analytic input

Take blocks of length \(\ell=8\). A clock symbol records the count
r of ones and an independent fair label in \(\{1,2\}\). Symbols
are iid. Put
\[
 M=2^\ell,\quad Q=3^r,\qquad
 d=\sum_{t=1}^r3^{t-1}2^{\ell-s_t},\quad
               1\le s_1<\cdots<s_r\le\ell .
\]
Thus a block acts as \(v\mapsto(d+Qv)/M\). Conditional on r
the digit is uniform on this list. The digits are distinct
modulo M, since the least binary exponent is read off first
from the odd coefficient, and one can subtract its term and
repeat at fixed r. For each \(a=1,2\) keep the list when the
label is a and replace it by the singleton \(\{0\}\) otherwise.
Denote these two digit lists by \(D_i^a\) at block i, starting
from zero. Use the original \(Q_i\) in both cases.

For either of these two masks, suppress the superscript a. Set
\[
   m_i(v)=|D_i|^{-1}\sum_{d\in D_i}e^{2\pi i d v}.
\]
For a given string of n clock symbols, use starts \(1\le u_0\le M\)
and the recurrence \(u_{i+1}=M u_i/Q_i\), requiring
\(u_i\ge1\) up through n. Put
\(N_i=\lfloor u_i+1/2\rfloor\), \(b_i=M N_i-Q_iN_{i+1}\).
For each feasible rounded word \((N_0,b_0,\ldots,b_{n-1})\)
take the supremum on its realizations of
\(\prod_{i<n}|m_i(u_i/Q_i)|^2\), and sum these suprema to give
\(Z_n\). Our sole non-elementary input is
\[
  \tag{P}
  \exists\,0<\alpha\le1\quad\forall A>0,\qquad
                       \mathbb E Z_n^\alpha\ll_A (1+n)^{-A}.
\]
The two masks can use different powers. This is the estimate
(2) in the linked REAL_PRESSURE with the hypotheses verified as
follows. The grade has positive mean and is nonconstant, and
\[
 b_*=\mathbb E\log(M/Q)=\ell(\log2-\tfrac12\log3)>0,\quad
 \mathbb E\log|D_i|
     \ge\tfrac12(\ell\log2-\log(\ell+1))> b_* .
\]
For the entropy inequality use the uniform binary word conditioned
on its count. At a selected block of count one, the list contains
both 1 and 2. Having \(|m_i((N+x)/Q_i)|=1\) requires
\((N+x)/Q_i\) integral and hence \(x=0\) for \(|x|\le1/2\).
This symbol has positive probability for each mask.

Two consequences of (P) will be useful.

1. Given the infinite clocks, the real subseries for each mask has
   a density in \(L^2\) almost surely. Indeed put
   \(A_i=\prod_{t<i}Q_t/M^i\), meaning
   \(A_i=(\prod_{t<i} Q_t)/M^i\), and \(S_i=-\log A_i\).
   For \(\xi\in[e^l,e^{l+1})\), \(l\ge1\), stop at the first
   \(n+1\) with \(S_{n+1}>\log\xi\). Reversing the first n clocks
   gives a path from \(u_0=A_n\xi\in[1,M]\) to \(u_n=\xi\),
   all values at least one. The product of the squared transforms
   of the first n digits is exactly the product in (P) in that
   order. A rounded word fixes the last integer, so it accounts
   for \(\xi\)-length at most one. The unused transform factors
   are bounded by one. The squared Fourier integral over this
   band is thus bounded by
   \(\sum_{n\ge l/\log M-1} Z_n(\text{reversed first n clocks})\).
   Taking the power \(\alpha\), expectation and then summing in l
   gives a finite sum by (P). The actual integrals are summable
   almost surely. Use symmetry at negative frequencies and Plancherel.
   This repeats the relevant part of the real marginal argument
   to specify exactly which estimate is needed.
2. Starts \(1\le u_0\le M^{J+1}\) cost at most
   \[
           \sum_{i=0}^J Z_{n+i}
                    (\underbrace{\mathbf0,\ldots,\mathbf0}_{i},
                        \text{original clock string})               \tag{8}
   \]
   in the same bound for a rounded-path integral. Here \(\mathbf0\)
   is a fixed symbol of count zero and probability \(p_0>0\).
   Partition the starts into \([M^i,M^{i+1}]\). Prepend i such
   clocks to start instead at \(u_0/M^i\). Their Q is 1, and
   their masks have modulus one. The terminal variable is unchanged.
   For iid original clocks, the \(\alpha\)-moment of each summand
   is bounded by \(p_0^{-i}\mathbb E Z_{n+i}^\alpha\) by conditioning.
   Thus (P) pays for any \(J=O(\log n)\).

## 4. A lower semicontinuous pointwise density

In addition to the clock sequence, condition on the bits of an
initial segment of length \(s\in\{0,\ldots,\ell-1\}\) before
starting the blocks. Denote all this information by \(\omega\).
The two real subseries are independent conditional on \(\omega\)
because their nonconstant digits are disjoint. Their sum, followed
by the initial affine map, gives B. By §3 their convolution has a
continuous bounded density \(g^\omega\) with integrable Fourier
transform, by Cauchy–Schwarz. It has compact support at almost all
clock sequences, since the digits are uniformly bounded and the
products \(A_i\) are summable almost surely. Use its continuous
version, zero on \((-\infty,0]\). The choice is measurable, for
example by Fourier inversion, with zero function assigned on a
null exceptional set.

Put \(g_s=\mathbb E g^\omega\) for this phase. It is a density of
B and is lower semicontinuous by Fatou. One has
\(g_s=L^s g_0\) pointwise by imaging a continuous conditional
density by the initial bits. Also \(g_0=L^\ell g_0\) pointwise.
Indeed, conditional on the clocks, the first full block gives a
finite mixture of affine images of the next conditional density.
Both sides are continuous densities of the same probability and
thus agree everywhere. Average over the clocks of the first block
and the independent remaining clocks. Therefore
\(g=\ell^{-1}\sum_{s=0}^{\ell-1}g_s\) satisfies (6).

The set where g is strictly positive contains an open interval
\((v,w)\subset(0,\infty)\). By (6) its images under every
composition of \(f_0,f_1\) are still in this set. The intervals
\(f_0^m f_1^n((v,w))\) cover all positive reals. For a given
\(t>0\) one needs
\[
                   \frac{2^m t+1}{(3/2)^n}\in(1+v,1+w).
\]
Choose arbitrarily large n and corresponding positive integers m
with \(2^m t/(3/2)^n\) in a fixed smaller interval, using the
irrational rotation by \(\log_2(3/2)\) modulo one. This proves
the claim and gives the compact-interval lower bounds by lower
semicontinuity.

## 5. A local limit conditional on the clocks

Take \(\phi\) as in (7), with Fourier support in \([-K,K]\),
\(K\ge1\). Given \(\omega\), use the first j gaps and then an
independent real seed of density \(\phi\). Call the resulting
density \(p_j^\omega\). The gaps are the actual bits up to and
including the j-th one. For fixed j their total length is bounded
given almost every \(\omega\), so this is a finite mixture of
smooth densities. We prove
\[
        \|p_j^\omega-g^\omega\|_\infty\longrightarrow0
                           \quad\text{in probability}.             \tag{9}
\]
For clarity omit the conditioned initial segment in the following
calculation. For each possible such segment, subtract its number
of ones from j and apply its fixed affine map to the result.
This costs a bounded factor in the supremum norm.

Write n for the number of complete blocks **strictly before** the
block containing the j-th one. Thus if the one ends its block,
that whole block is still the terminal block. The slope of the
complete blocks is \(A_n\). Inside the terminal block the extra
slope is at least \(1/M\). In particular
\[
 |\widehat p_j^\omega(\xi)|
   \le 1_{\{|\xi|\le KM/A_n\}}
                \prod_{i<n}|m_i^1(A_i\xi/M)m_i^2(A_i\xi/M)|.      \tag{10}
\]
For each fixed \(\xi\) the conditional transforms converge almost
surely to \(\widehat g^\omega(\xi)\), by the summability of the
clock products and the vanishing coefficient of the final seed.

### Low frequencies

The conditional real series restarted at block n has support in
\([0,R]\) with probability at least \(1-\epsilon\), uniformly in j,
for R sufficiently large depending on \(\epsilon>0\). Indeed its
first block is bounded and the clocks after that block have the
original iid law, since crossing the count j is a stopping time.
Choose \(0<\delta<1/(4\pi R)\). On this good event the conditional
tail transform has modulus at least \(1/2\) at frequencies
\(|u|\le\delta\). Thus on \(|\xi|\le\delta/A_n\) the product in
(10) is at most \(2|\widehat g^\omega(\xi)|\), by independence
of the full blocks and the remaining series. Multiply the absolute
transform difference on this band by the indicator of the good
event. Its integral tends to zero almost surely by dominated
convergence, since \(\widehat g^\omega\) is integrable.

### Remaining frequencies

For fixed \(\delta>0\) the integral of
\(|\widehat p_j^\omega|\) on
\(\delta/A_n\le|\xi|\le KM/A_n\) tends to zero in probability.
It suffices by Cauchy–Schwarz to prove this for the integral of
the squared modulus of each separate mask product through a
shorter prefix of \(h=n-D\) blocks. Dropping the final D factors
of each product costs nothing in an upper bound.

Choose \(D=\lceil C\log(j+1)\rceil\) with C sufficiently large.
Except with probability tending to zero,
\(c_1 j\le n\le c_2 j\) for fixed positive constants, and
\[
             S_n-S_i\ge (b_*/2)(n-i)\qquad(0\le i\le n-D).
\]
For the second assertion use bounded independent increments,
the exponential large-deviation bound and the union over every
deterministic pair of dates in the indicated range. This union
avoids treating the stopped prefix as iid.

For positive \(\xi\) in the remaining band, reverse the h clocks.
Start at \(u_0=A_h\xi\), so the path has every value at least one
for all sufficiently large j. Also \(u_0\le K M^{D+1}\) since each
forward slope is at least \(1/M\). Along this reversed path the
product in §3 gives exactly the squared modulus being integrated,
and the final variable is \(\xi\). Apply (8) with
\(J=D+\lceil\log_M K\rceil\), and also sum over **all**
deterministic h in \([c_1j-D,c_2j]\). For each h the reversed
prefix has iid clocks before conditioning on anything about n.
The expected \(\alpha\)-power of this sum is at most
\[
                 O_A\big(j(1+J)p_0^{-J}j^{-A}\big)=o(1)
\]
by (P) with A large. The same estimate holds at negative
frequencies. This proves the high-frequency claim.

Finally the integral of \(|\widehat g^\omega|\) above
\(\delta/A_n\) tends to zero almost surely. The probability loss
in the low frequencies was at most \(\epsilon\), which is
arbitrary. Fourier inversion proves (9).

## 6. Exact trace and the rational landing law

At every fixed v the pointwise expectation of \(p_j^\omega(v)\)
is \(P^j\phi(v)\). This follows by expanding the conditional
finite mixtures and noting that a gap word has probability
\(2^{-\sum G_i}\) and density Jacobian \(2^{\sum G_i}/3^j\).
Take a subsequence realizing the lower limit and then a
subsubsequence with almost sure convergence in (9). Fatou gives
the lower bound \(g_s(v)\) for each phase s, hence (7) by
averaging. Section 2 now proves (1). In particular all the
positive lattice traces are finite. The lower bound \(g\ge Pg\)
is equality there by (1) and (4), proving (2).

At every fixed d, (7), (1) and (4) imply
\[
       3^{-d}\sum_{y\in X_d}|P^j\phi(y)-g(y)|
                                  \longrightarrow0.              \tag{11}
\]
Indeed the sum of the negative parts tends to zero by domination
by g and (7), and the total signed difference has upper limit
at most zero. This works for every \(\phi\) used above. By scaling
it also works for a nonnegative Schwartz function of compact
Fourier support of arbitrary mass, multiplying g by that mass.

Convolve \(1_I\) with a nonnegative bandlimited Schwartz
approximate identity to obtain such functions with mass \(|I|\).
For any one of these functions \(\psi\), the upper limit of
\(3^{-d}\sum_{X_d}|P^j(1_I-\psi)|\) is at most
\(\tfrac12\|1_I-\psi\|_1\), by (4) and Riemann summation. This
goes to zero with the smoothing scale. Thus (11) holds with
\(1_I\) and \(|I|g\). By (5) and
\(\#(X_{d+j}\cap I)\sim 3^{d+j}|I|/2\) this is (3).

If the initial numerator must be prime to three, subtract the
population on \(X_{d+j-1}\). For \(d\ge1\) its image consists of
the same dynamics reduced by one denominator level, with limit
(3) at \(d-1\), viewed on \(X_d\). For \(d=0\) it first lands at
ordinary integers after \(j-1\) steps and then takes one more
ordinary odd step S. In either case the restricted limiting law
is \(3/2\) times the full limit minus \(1/2\) times the stated
image law, because the omitted fraction tends to \(1/3\).
This subtraction involves probability laws, with nonnegativity
also following from convergence of the restricted counts.

## 7. The ordinary question

For the **actual stationary pair**, take
\(Z=\sum_{i\ge1}3^{i-1}2^{-(G_1+\cdots+G_i)}\) in the trits
with the same gaps as B. In [STRIP](STRIP.md) one can then take
the independent real seed to be the remaining series of density
g. One ordinary odd x missing 1 forces, for each \(3/4<q<9/10\)
and \(0<a<b<1\),
\[
  \liminf_j (3/q)^j
      \Pr\{\lfloor B\rfloor\ {\rm odd},\
        Z\equiv\lfloor B\rfloor\bmod3^j,\
        \{B\}\in q^j(a,b)\}\ \ge\ (b-a)g(x)>0 .                  \tag{12}
\]
This is (4) of that note and lower semicontinuity, keeping x
alone. The same implication holds with \(q=1\) for escape.
In fact one may sum the right side over all relevant x by Fatou.
Thus a little-oh estimate along even one subsequence would settle
the corresponding question. We have no such upper estimate.
Equation (1) controls unshifted samples. In (12) the shift
depends on each ordinary trajectory, and the trit test singles
out a point at every depth. Neither (3) nor ordinary absolute
continuity estimates that dependence.
