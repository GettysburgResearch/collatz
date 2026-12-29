# Reading ordinary orbits at repeated phase conditions

**Explore · PROPOSED, written reduction.** Use
$T(2u)=u,\ T(2u+1)=3u+2$ on positive integers and write $J_j$
for the number of odd departures before date $j$. Sample $X$
uniformly on **any** interval of $2^N$ consecutive positive
integers. There are no restrictions on the translate or the
weight of the word. Set
$$
           m\longrightarrow\infty,\qquad N2^{-m}\longrightarrow\infty .
$$
For instance take $m=\lfloor(\log_2 N)/2\rfloor$.
Mark each date $0\le j\le N-m$ where the integer part of
the uncorrected affine value satisfies
$$
                   \lfloor 3^{J_j(X)}X/2^j\rfloor
                                        \equiv0\pmod{2^m}.         \tag{1}
$$

## 1. A limiting fraction

Let $E$ be the set of positive integers never reaching one,
and $\nu$ the explicit probability law of [Shadow](Shadow.md).
With probability tending to one there are
$(1+o(1))N2^{-m}$ marks. Moreover
$$
 \boxed{
 \frac{\#\{\text{marked }j:J_{j+m}(X)-J_j(X)>.55m\}}
      {\#\{\text{marked }j\}}
                         \ \longrightarrow\ \nu(E)
                         \quad\text{in probability}.}             \tag{2}
$$
Set ratios to zero on an empty sample. This gives a criterion
for Collatz using one ordinary trajectory sampled in a dyadic
interval, without deciding whether the limit in (2) is zero.
The proof allows any fixed threshold strictly between $1/2$
and $1/\log_2(10/3)$. By full support even a **single**
nonconvergent positive integer would give a strictly positive
limit. For a two-bit test see §4.

## 2. Exact conditional sampling

For the numerator $Z_j$ of the first $j$ steps let
$$
    R_j=Z_j/2^j,\qquad
    H_j=1+\lfloor R_j\rfloor,\qquad
    T^j X=3^{J_j}X/2^j+R_j.
$$
If $R_j$ is an integer then the entire prefix is even.
Indeed the two-order of $Z_j$ for any other word is the
position of its first one, starting at position zero. Thus
the correct shadow at a mark is
$Y_j=\lceil R_j\rceil$, equal to $H_j$ except on the
all-even prefix where we set $Y_j=0$. In this proof extend
$T$ by $T(0)=0$ solely to allow that case. Since the actual
state is an integer, (1) is exactly the condition
$$
                       T^j X\equiv Y_j \pmod{2^m}.
$$
At a mark the next $m$ parities therefore agree with the
ordinary word starting from $Y_j$, including the stated
convention at zero.

Write $\mathcal F_j$ for the first $j$ parities. They
determine $Y_j$. Through date $N$ the tape of parities is
exactly fair, by the parity bijection on a complete period.
Consequently the indicator $I_j$ of a mark is
$\mathcal F_{j+m}$-measurable and
$\mathbb E(I_j\mid\mathcal F_j)=p=2^{-m}$.
In particular $I_j$ and $I_{j+r}$ are independent for
$r\ge m$. At smaller positive lags
$$
                        \mathbb E(I_j I_{j+r})\le p\,2^{-r}.
$$
Indeed after reading through $\mathcal F_{j+m}$ the
second mark requires one specific word of $r$ fresh bits
if its already revealed bits are compatible.

More generally, for **any** real weights $|U_j|\le1$
measurable at $\mathcal F_j$,
$$
        \mathbb E\left|\sum_{j=0}^{N-m}(I_j-p)U_j\right|^2
                                                       \ll Np.    \tag{3}
$$
At lags at least $m$ condition on the later prefix to get
zero. At smaller positive lags use the bound above plus
$3p^2$, then sum. This proves the mark count and allows
its use with any one bounded test of the current $Y_j$.

## 3. Sampling a stationary marginal

The empirical laws of $Y_j$ over all dates and over
the marks both converge in probability, in total variation,
to $\nu$ on the nonnegative integers, with $\nu(0)=0$.
For all dates it suffices to work on a fair tape. At any
fixed length $h$ and any $j\ge h$ truncate $R_j$ to its last
$h$ letters, read backwards in the sum defining the affine
perpetuity in [Shadow §1](Shadow.md). The truncated quantity
is a function of an $h$-letter window, so disjoint windows
give independent tests. Every fixed atom's empirical
frequency after rounding thus has variance $O(h/N)$.
Its mean is the corresponding probability for the fair
perpetuity truncated at $h$, up to $O(h/N)$ from boundary
dates.

Couple the reversed $j$ letters to a fair infinite word.
The truncated sums at lengths $h,j$ lie in order below
the limiting real sum, which is almost surely finite,
positive and nonintegral by Shadow §§2–3. Their ceilings
therefore agree with the limiting ceiling except with
probability tending to zero as $h\to\infty$, uniformly
in $j\ge h$. This also bounds the expected fraction of
changed atoms. Taking $N$ large first and then $h$ gives
convergence of each empirical atom. The same follows
for marked dates by (3), since $Np\to\infty$. A fixed
finite set of atoms carries all but an arbitrarily small
fraction of $\nu$, giving total variation convergence
for both laws.

In particular the test can depend on $m$ and distinguish
any desired set of length-$m$ words. Use the set with
more than $.55m$ ones. As in Shadow §5 its indicator at
each fixed positive shadow converges pointwise to the
indicator of $E$. Integrating under $\nu$ proves (2).

## 4. A two-bit criterion and the scale of the marks

It even suffices to test the **last two bits** of each
marked word. Take $N=2^{2m}$, for example. Collatz holds
if and only if the fraction of marks with both departures
$j+m-2,j+m-1$ odd tends to zero in probability.
In one direction every fixed convergent shadow eventually
alternates, so the conclusion follows by §3. Conversely
for any binary word of length $M$ and weight $q$ there
are at least $2q-M-1$ adjacent pairs of ones by counting
runs. From any $y\in E$ the lower limiting odd frequency
is at least $\tau=1/\log_2(10/3)$. Thus the lower limit
of the **Cesàro means over $m$** of the two-bit probabilities
under $\nu$ is at least $(2\tau-1)\nu(E)$ by Fatou.
If $\nu(E)>0$ they cannot tend to zero, and §3 transfers
this obstruction to the sampled fractions.

The condition $Np\to\infty$ is necessary even for a
nonempty marked sample with probability tending to one.
Write $a_t$ for the probability of no mark at the first
$t$ candidate dates, taking $a_t=1$ for $t\le0$.
The conditional probability identity of §2 gives
$a_t\ge a_{t-1}-p a_{t-m}$, since all marks through date
$t-m-1$ are known before date $t-1$. Hence by induction
$a_t\ge(1-2p)a_{t-1}$ for large $m$, using
$(1-2p)^{-(m-1)}\le2$. If $Np$ stays bounded along a
subsequence the empty-sample probability there stays
bounded away from zero.

The missing inference is a vanishing upper bound on a
marked fraction independent of the ordinary shadow
problem. A fair unconditioned tape alone does not yield
it, since a mark anticipates exactly the word being tested.
