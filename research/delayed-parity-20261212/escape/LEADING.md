# Leading digits on one nonrepeating trajectory

For previous work on infinitely many occurrences inside
**fixed** leading windows see [rStation 203](https://rstation.ai/problems/collatz/papers/203)
and [PRIOR](PRIOR.md).

**PROPOSED written theorems.** Use the positive shortcut
$T(x)=(3^e x+e)/2$, $e=x\bmod2$. Fix any trajectory of a
positive integer with no repeated state. Use its first N states,
and sample uniformly from their odd dates. Write
$$
                 Y_b(x)=x/b^{\lfloor\log_b x\rfloor}
$$
for the leading mantissa in an integer base $b\ge2$. The digits
below the leading digit are the fractional digits of $Y_b$, padded
with zeros after the last digit if necessary. We allow arbitrarily
rapid growth on this trajectory. The conclusions do not amount
to an exclusion of escape.

The two proofs use the classical finite type bound for nonzero
linear forms in logarithms of fixed positive rational numbers,
as in [Baker and Wüstholz](https://doi.org/10.1515/crll.1993.442.19).
The first uses [CIRCLE](CIRCLE.md). For the second we adapt
[PR 232, ROTATION](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/rotation/ROTATION.md)
and its digit argument to a clock with two kinds of increment.

## 1. Statements

Take $W=W(N)\to\infty$ with $W\le\log_b N$. Test frequencies
of a fixed nonempty word w within the first W fractional digits.
Count overlapping occurrences, dividing by W. Vanishing margins
of bounded length at either end have no effect on the conclusions.

**All bases.** There is $c_b>0$ depending only on b such that
for every fixed $\tau>0$ the following holds with probability
tending to one:
$$
                    \operatorname{freq}(w)
                         \ge c_b b^{-|w|}-\tau .                    \tag{1}
$$
One can take $c_b=1/(B+1)$ with B from (3) below. In particular,
every fixed digit word occurs at positive linear frequency on
almost all the sampled rows. This includes base ten.

**Bases composed of two and three.** Let $b=2^a3^c$ for
integers $a,c\ge0$, $a+c>0$. Then the frequency approaches
$b^{-|w|}$ in probability. More generally take fixed d and
nonnegative offsets $A_1,\ldots,A_d$ in the fractional digits,
depending on N, with pairwise gaps tending to infinity. Test
the empirical law
$$
         \frac1W\sum_{r=0}^{W-1}
         \delta_{\left(b^{A_j+r}Y_b(x)\bmod1\right)_{1\le j\le d}}
                       \quad\text{on }\mathbb T^d .               \tag{2}
$$
Suppose $A_*=\max_j A_j$ satisfies $A_*+W\le\log_b N$ and
either $A_*=O(W)$ or $A_*+W\le(1-\delta)\log_b N$ for fixed
$\delta>0$. Then (2) tends in probability to Haar measure,
and for every fixed positive tolerance in a metric inducing
weak convergence, the exceptional probability is
$O(\exp(-\sigma W))$ for some fixed $\sigma>0$. The same estimate
holds at fixed tolerance for aligned frequencies of fixed words
by approximation of boxes. This supplies an exponential upper
bound even for an offset zero and an arbitrarily slowly growing W.

For **any** b the latter estimate on (2) still holds if one
counts only exceptional rows with $\log_b x\le \exp(\kappa W)$,
retaining the full denominator in the probability, for some
small enough $\kappa>0$ depending on the test. In particular for
$W=\lfloor\log_b N\rfloor$ it applies up to $x=\exp(N^\rho)$
for a sufficiently small fixed positive $\rho$.

None of these tests determines the final digit or an individual
parity law. They control a leading region in the ordinary numeral.
The distinction matters even if that region includes almost all
the written digits.

## 2. A lower bound for leading entropy in any base

In the rest of this note logs without a base are natural.
Write $x_i=T^i x_0$, $e_i=x_i\bmod 2$ and
$q_i=\sum_{j<i} e_j$. We have $\sum_{i<N}1/x_i=O(\log N)$
by distinctness, and
$$
 \log_b x_i=\log_b x_0+q_i\log_b3-i\log_b2+E_i,\qquad
 E_i=\sum_{j<i}e_j\log_b(1+1/(3x_j)).
$$
In particular $q_N\ge N\log_3 2-O_{x_0}(\log N)$.
Fix $B\ge1$ with
$$
        \|q\log_b 3-l\log_b 2\|
                          \gg_b l^{-B}\quad(1\le q\le l),           \tag{3}
$$
where the norm is distance to the nearest integer. This follows
from the cited theorem, since $3^q/2^l$ cannot equal an integer
power of b, positive, negative or zero.

Choose $0<\lambda<1/(B+1)$ and let
$T_0=\lfloor b^{\lambda W}\rfloor$. Partition the dates into
consecutive blocks of $T_0$ and a possible shorter last block.
Discard those where the variation of E exceeds a sufficiently
small fixed multiple of $T_0^{-B}$. The discarded dates are
$O_b(T_0^{1+B}\log N)=o(N)$. In each retained block the angles
$\{\log_b x_i\}$ on odd dates are separated by
$\gg_b T_0^{-B}$ by (3), since between two odd dates there
is at least one odd departure. Their mantissas are separated
by at least a constant times as much.

Consider now **any** subsets of the odd dates with cardinality
$\gg N$. Sample uniformly on one such subset. The first W
fractional digits of $Y_b(x)$ have entropy at least
$$
                        (\lambda-o(1))W\log b.                    \tag{4}
$$
Indeed on the retained part each length-W word occurs at most
$b-1$ times per block for large N, allowing for the leading
digit, since $\lambda B<1$. Thus its conditional probability
there is $O(1/T_0)$, and the omitted fraction is $o(1)$.
Use concavity of entropy.

Pass to a weak limit of the point laws on the circle after a
uniform independent shift $0\le r<W$ of those fractional digits,
that is, of $\{b^rY_b(x)\}$. This limit $\omega$ is invariant
under multiplication by b and has entropy at least
$\lambda\log b$. To handle endpoints, first pass to a limit
on the one-sided sequence space of base-b expansions. For
each fixed h, subadditivity on disjoint h-blocks, averaged
over the h offsets and followed by concavity, bounds the
left entropy in (4) above by
$$
             (W/h)\,H(\text{random shifted h-block})
                       +O(h\log b).
$$
Pass to the limit and then let h grow. Mapping sequences to
the circle changes entropy rate by zero since the ambiguous
points are eventually constant tails, or directly since the
two length-h codings allow at most two choices for each other.
Increasing $\lambda$ proves the bound $c_b\log b$.

## 3. From entropy to the frequency of each word

Take a uniform date i among **all** N dates and the same random
digit offset r. Form a local process with tape $e_{i+t}$ and
circle coordinates
$$
           z_t=b^{r-\lfloor\log_b x_i\rfloor}x_{i+t}\bmod 1 .
$$
Use arbitrary padding outside the path. Any subsequential
finite-dimensional limit is invariant under the time shift
and simultaneous multiplication by b fixing the tape.
For the shift, changing the sampled index by one changes
$\lfloor\log_b x_i\rfloor$ by at most one since each ratio lies
in $[1/2,2]$. Compensating by moving r by that amount costs
at most $2/W$ in total variation. For multiplication by b simply
move r by one. The scaled additive correction tends to zero
in probability. Indeed except on $o(N)$ dates
$x_i\ge N b^{-\sqrt W/2}$ by distinctness, and except for
a vanishing fraction of offsets $r\le W-\sqrt W$.
Thus (1) of CIRCLE holds in the limit.

Condition the limiting law on $e_0=1$, which has positive
probability. By joint ergodic decomposition and CIRCLE the
law $\mu$ of $z_0$ under this conditioning is a mixture of
Haar and a measure with zero base-b entropy. Conditioning
on odd dates keeps zero entropy on a zero entropy component
since the conditioning event is invariant under the base map.
One may use entropy affinity as in [BANDS §2](BANDS.md).

The measure $\omega$ of §2 from any subsets of size $\gg N$
satisfies $\omega\le C\mu$ on a common subsequence. Hence it
too is a mixture of Haar and zero entropy. For details, the
invariant set of generic points for Haar has full Haar measure
and zero mass under any zero entropy invariant measure. Indeed
its normalized restriction, if nonzero, would be Haar by
time averaging, impossible by entropy affinity. On this set
the restriction of $\omega$ is likewise proportional to Haar.
On its complement $\omega$ is bounded by a constant multiple
of the zero entropy part, so its restriction there has zero
entropy again by affinity. By §2 the Haar fraction of $\omega$
is therefore at least $c_b$.

If (1) failed, select a positive fraction of poor rows as that
subset. The open interior of the b-adic arc of w has
$\omega$-mass at least $c_b b^{-|w|}$. By the open-set lower
bound for weak convergence, the average on the poor rows
could not be deficient by a fixed tolerance. The possible
last $|w|-1$ positions do not affect this argument. This
proves (1).

## 4. Rotation on a clock counting both kinds of step

Now let $b=2^a3^c$ as in §1. Put $g=\gcd(a,c)$,
$a'=a/g,\ c'=c/g,\ B_0=b^{1/g}$. Choose integers u,v with
$a'u+c'v=1$, and put
$$
         \theta=u\log_{B_0}3-v\log_{B_0}2,\qquad \beta=\theta/g .
$$
Then $a'\theta=\log_{B_0}3-v$ and
$c'\theta=-\log_{B_0}2+u$. Therefore
$$
   \log_b x_i=\log_b x_0+m_i\beta+(v q_i-u i)/g+E_i,\qquad
                           m_i=a'q_i+c'i .
$$
The slope $\beta$ has finite Diophantine type by the cited
linear forms bound. In fact $( -v,u)$ and $(a',c')$ have
determinant $-1$, so the logarithms in the ratio defining
$\beta$ are rationally independent. The clock $m_i$ increases
strictly on the ordered odd dates even if $c'=0$.

Set $M=(a'+c')N$. Interpolate the errors $E_i$ to a
nondecreasing sequence $D_j$ for $0\le j<M$ with
$D_{m_i}=E_i$ on odd dates and total variation $O_b(\log N)$.
One may use constant values in gaps. For each of the g shifts
$\ell/g$ define
$$
      u_j=\{\log_b x_0+j\beta+\ell/g+D_j\},\qquad y_j=b^{u_j}.
$$
Each observed odd mantissa is found in one of these boundedly
many sequences. For upper bounds on counts of exceptional rows
we can use all the sequences with all their indices. No
conditioning on the assignment of shifts is needed.

## 5. A uniform frequency estimate

We include the changes to the rotation argument for this clock.
For any fixed $0<\xi<1/2$, uniformly for $R\to\infty$, $R\le N$,
$$
  \mathcal D(f)=\sup_I\left|M^{-1}
          \sum_{j<M}\mathbf1_I(u_j)e^{2\pi i f y_j}\right|
            \ll R^{-\sigma_0}\qquad (R^\xi\le |f|\le R^{1-\xi})     \tag{5}
$$
for some $\sigma_0>0$. Use intervals $I\subset[0,1)$.
Only finite type $\|d\beta\|\gg d^{-B_1}$ with $B_1\ge1$,
and the log variation bound, are required.

First the angle discrepancy for these intervals is
$O(N^{-a_0})$ for some $a_0>0$. Indeed by partial summation
the normalized Fourier coefficient at positive integer l is
$O((1+l\log N)l^{B_1}/N)$ by comparison with a geometric
sum. Apply the Erdős–Turán inequality through
$N^{1/(2B_1+4)}$ frequencies. Integration by parts then gives
$$
                \mathcal D(f)\ll |f|^{-1}+|f|N^{-a_0}
                                         \qquad (|f|\ge1).        \tag{6}
$$
For the integral against uniform angle use the smooth density
$1/(y\log b)$ on $[1,b]$.

Take $2\le H\le Q/8$, $HQ\le N/8$, and choose $1\le d\le Q$
by Dirichlet with $\omega=d\beta-\operatorname{nint}(d\beta)$
of magnitude at most $1/Q$. For $1\le h<H$ put
$f_h=f(b^{h\omega}-1)$. We claim
$$
 \mathcal D(f)^2\ll
 \max_{1\le h<H}\mathcal D(f_h)+H^{-1}+H/Q+N^{-a_0}
          +(HQ\log N/N)^{1/2}+|f|HQ\log N/N .                   \tag{7}
$$
Indeed average the H shifts by $0,d,\dots,(H-1)d$ of the
zero-extended summand, and use Cauchy–Schwarz on their support
of length at most $M+Hd$. Expanding gives a diagonal cost
$O(1/H)$ and correlations at the displayed lags. For each lag
the mean of $|D_{j+hd}-D_j|$ over valid pairs, normalized by M,
is $O_b(HQ\log N/N)$ by summing increments. Discard pairs
with change exceeding $(HQ\log N/N)^{1/2}$ by Markov's
inequality. Discard also angles that close to the shifted
interval endpoints and angles within that distance plus $H/Q$
of an endpoint of $[0,1]$, using the discrepancy estimate.
On the rest, both masks together are the intersection of I
with $I-h\omega$. Replacing $y_{j+hd}$ by $b^{h\omega}y_j$
costs $O_b(|f|HQ\log N/N)$ on average by the same increment
sum. Restoring discarded and boundary indices in the resulting
correlation proves (7).

For fixed $\xi$ put $a_*=\min(\xi/2,a_0/4)$ and choose
$0<\lambda<\min(\xi/8,a_* /(4B_1))$. Use
$Q=\lfloor R^\lambda\rfloor$, $H=\lfloor R^{\lambda/2}\rfloor$
in (7) while $|f|>R^{a_*}$. At each step
$$
             |f|R^{-2B_1\lambda}\le |f_h|
                      \le |f|R^{-\lambda/3}
$$
for large R, by finite type. After boundedly many steps all
frequencies are in $[R^{a_*/2},R^{a_*}]$ in magnitude.
All error terms have a fixed power saving since
$\log N/N\le\log R/R$ eventually. Apply (6) at the end
and undo the bounded number of squarings to prove (5).

## 6. From frequencies to exceptional rows

Fix a nonzero integer vector h and consider the corresponding
Fourier test on (2). Put
$$
          P=\sum_{j=1}^d h_j b^{A_j},\qquad
          A=\max_{j:h_j\ne0} A_j .
$$
Then $|P|\asymp_h b^A$ eventually by the separation of offsets.
We show an exponential bound for deviations of the empirical
coefficient from zero by a fixed small $\tau>0$. Trim
$\lfloor\tau W/10\rfloor$ terms at either end. On the remaining
interval J of size m it suffices to bound the fraction of rows
for which
$$
             \left|m^{-1}\sum_{r\in J}
                         e^{2\pi i P b^r y_j}\right|\ge\tau/2.
$$
Take the $2k$-th moment over j for $k=\lfloor c_1 W\rfloor$,
with $c_1>0$ to be chosen small. Frequencies are
$P(\sum_{i=1}^k b^{r_i}-\sum_{i=k+1}^{2k} b^{r_i})$.
The zero frequencies contribute at most $(C k/m)^k$ with
an absolute C. To see this, that contribution is precisely
the same moment on a uniform circle variable y in place of
$y_j$. The functions $e^{2\pi i b^r y}$ are bounded reverse
martingale differences since the mean over the b lifts of
$b^{r+1} y$ vanishes. Applying the bounded-difference tail
estimate to real and imaginary parts and integrating gives
the stated bound.

Every nonzero frequency has magnitude between constant
multiples of $b^{A+\min J}$ and $k b^{A+\max J}$ by
divisibility. These are in the range of (5) for suitable
fixed $\xi>0$. If $A_*=O(W)$ take $R=b^{A+W}$, using the
trim at both ends. If $A_*+W\le(1-\delta)\log_b N$,
take $R=b^{(A+W)/(1-\delta/2)}$. In both cases $\log R$
is at least a fixed positive multiple of W. The normalized
absolute sum of the moment coefficients is one before
grouping, so (5) bounds all nonzero terms together by
$O(\exp(-c_2 W))$ for some $c_2>0$ independent of small $c_1$.
Markov's inequality, choosing $c_1$ small enough in terms
of $\tau,c_2$, now gives $O(\exp(-c_3 W))$ exceptional
fraction on the sequence. Sum over the g sequences in §4,
using $q_N\gg N$.

For **any other fixed base b**, use the clock and (5)
for base two. Put $s=\lfloor\log_2 x\rfloor$,
$l=\lfloor\log_b x\rfloor$. Then
$Y_b(x)=2^s b^{-l}Y_2(x)$ with multiplier in $[1/2,b]$.
In the moment proof multiply every frequency by this same
constant for a fixed pair $(s,l)$. Both the list of zero
terms and the estimates for the other terms are unchanged
up to constants. Count exceptions on the **whole** binary
clock for each pair. For $l\le\exp(\kappa W)$ there are
$O_b(\exp(\kappa W))$ pairs, since each l permits boundedly
many s. Choose $\kappa<c_3/2$ and sum the bounds.

Finally by compactness and Fourier uniqueness, for any
fixed positive tolerance from Haar in a weak metric there
are finitely many such tests at fixed positive tolerances
whose simultaneous success suffices. Use their common
exponents and sum the exceptional counts. This proves the
claims of §1.
