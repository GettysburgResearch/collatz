# The sum of two independent solenoid endpoints is equivalent to Haar

**Proposed written theorem, with a Lean certificate for all residue
depths divisible by eight.** Put
$$
       S=(\mathbb R\times\mathbb Z_3)/\Delta\mathbb Z
$$
and let $\nu$ be the image of the stationary law $\mu$ of
[TWO_COPIES](TWO_COPIES.md) under projection $\pi$ to S. Use Haar
probability $m_S$. Write the characters of S as
$$
    \chi_r(\pi(x,z))=e(rx-\{rz\}_3),\qquad r\in\mathbb Z[1/3],
               \qquad f(r)=\int\chi_r\,d\nu .
$$
Indeed these are the characters of the product trivial on the
diagonal integers. Denote $\tau(a/2^k)=\pi(a/2^k,a/2^k)$, so that
$$
  \chi_r(\tau(a/2^k))=e\big(a[r]_{2^k}/2^k\big),
$$
where the brackets reduce the rational modulo $2^k$ by inverting
the odd denominator. This follows by subtracting the ternary
fractional part of $ra/2^k$.

Our conclusions are
$$
 \boxed{\quad\sum_r |f(r)|^{4-\delta}<\infty,\qquad
        \nu*\nu=h\,dm_S,\quad h\in L^2,\quad h>0\ \text{a.e.}\quad}    \tag{1}
$$
for some absolute $\delta>0$. In particular for the sum of four
independent copies the density is **continuous and strictly positive
everywhere**. The same is true of two plus two minus. For two
copies the difference has an $L^2$ density too. The argument
for equivalence in (1) is for the sum.

Compare the earlier
[stationary decoder](https://github.com/GettysburgResearch/collatz/blob/beed887c472e693b61921034cf47f1406b1f575c/research/astra-unbounded-20261130/explorer_a/STATIONARY_SOLENOID_DECODER.md),
where even the projected single copy determines its entire history,
and the [finite multiplicities](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/iris/SOLENOID.md).
The present statements have short proofs given TWO_COPIES.
[Finite sums](FINITE_SUMS.md) treats actual finite numerators, including
frequencies with no short rational lift.

## 1. Restriction to the discrete dual

For $r=J/3^m$ in lowest terms define
$H(r)=\log_2(2\cdot3^m+|J|)$, using $m=0$ for zero.
This is exactly the height of $(r,r\bmod1)$ in TWO_COPIES.
Its pointwise bound gives $|f(r)|\ll H(r)^{-1/4-\delta_0}$.
The continuous integral there alone would not imply the estimate
on this discrete set. We give the required energy bound
$$
                   \sum_{H(r)\le L}|f(r)|^2\ll\sqrt L.             \tag{2}
$$

Take $n=\lceil 4L\rceil$, $L\ge2$, and fix a tail point $(x,z)$.
At each prefix count q the images of this point in S are
$$
      \pi(3^q x/2^n,3^q z/2^n)+\tau(c_w/2^n),
       \qquad |w|=n,\quad |w|_1=q,
$$
where $c_w$ is the numerator in TWO_COPIES §1. The second summands
are distinct by that section. The r's in (2) are distinct
modulo $2^n$, since the numerator of any difference over a common
power-of-three denominator has magnitude at most $2^{2L+1}$.
By finite Parseval on $\mathbb Z/2^n$ the sum of the squares of
the contributions from count q is at most $2^{-n}\binom nq$,
uniformly in the tail. Integrate over the tail and use the
triangle inequality in $\ell^2$ as in TWO_COPIES §1. This proves
(2). Summing over dyadic heights as in that proof gives the first
part of (1). Plancherel gives h.

## 2. A balanced cover of every fibre

At length eight write
$$
 A=\left\{\sum_{i=0}^7 b_i 2^{7-i}3^{\sum_{j<i}b_j}:
          b_i\in\{0,1\},\quad \sum b_i=4\right\}.
$$
The elementary certificate in [PairCover.lean](PairCover.lean)
establishes
$$
                     A+A=\mathbb Z/256\quad\bmod 256.              \tag{3}
$$
The table supplies a witness pair for each residue. The low
bit of a table word is the first, outermost letter. The checked
recursion is $c_{bw}=2^{|w|}b+3^b c_w$.
The Lean conclusion $\texttt{cover}$ propagates (3) to any $8k$
letters with four ones in each successive eight. Indeed appending
an inner block with numerator a to k blocks with numerator x gives
$256x+81^k a$. Solve the low digit of the sum using (3) and
$81\cdot177\equiv1\bmod256$, then use the k-block assertion on
the quotient. The proof is over integers, including negative targets.
The certificate uses kernel reduction, with no external oracle.

Let $U=2^8 3^{-4}$ act on S. Tripling is an automorphism,
as seen on the dual, and $U$ preserves Haar probability and has
256 points per fibre. They differ by $\tau(j/256)$ for
$0\le j<256$. This also follows directly by solving for the
kernel of multiplication by 256. The map U is ergodic because
every nonzero character has an infinite forward orbit under its
dual map. More explicitly, an invariant square-integrable
function has equal coefficients along that orbit and hence
zero coefficients there.

Condition the two stationary endpoints on both tails after
eight letters. Write s for the sum of their projections.
Using four ones in each prefix, the resulting projections of
the full sum belong to $U^{-1}(s)$ and visit **every** member
by (3), since the linear part is common. Each word pair has
probability $2^{-16}$. Consequently for nonnegative tests $\phi$,
$$
   \int \phi h\,dm_S\ \ge\
    2^{-16}\int \sum_{Uy=s}\phi(y)h(s)\,dm_S(s)
       =2^{-8}\int\phi(y)h(Uy)\,dm_S(y).
$$
The last equality uses equal conditional Haar masses on a
fibre, by invariance under the kernel. Thus
$h(y)\ge 2^{-8}h(Uy)$ almost everywhere. Its zero set is forward
invariant up to null sets and therefore invariant modulo Haar.
By ergodicity and $\int h=1$ it is null. This proves (1).

For four copies the convolution of two $L^2$ densities is continuous
by continuity of translations in $L^2$. Since each factor is strictly
positive almost everywhere, the integral at **each** point is positive.
Compactness makes the lower bound uniform. Reflection of one
two-copy law proves the signed version.

## 3. A consequence for decoding

For any Borel set E of full $\nu$-measure, $E+E$ contains a set
of full Haar measure, and $E+E+E+E=S$. Indeed the sumsets
are analytic and universally measurable, the first claim follows
from (1), and two translates with full Haar measure intersect.
One can also first take a countable union of compact subsets of E
of full measure. Thus even if restricted to a full-measure set of
uniquely decodable single endpoints, four endpoints represent
every point of the group. No requirement on a particular ordinary
integer history follows.

## Verification

We ran Lean 4.36 with Std and warnings as errors.
The printed axioms for $\texttt{certified}$ are propext and for
$\texttt{cover}$ are propext, Classical.choice and Quot.sound.
The harmonic analysis and ergodic argument are written mathematics.
