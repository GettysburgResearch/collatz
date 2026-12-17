# Applying symbolic clock recurrences to escape

**Proposed written proof with the external relative height input in
[Symbolic](SYMBOLIC.md).** This note concerns uninterrupted intervals
of distinct states on a positive shortcut trajectory. The new estimates use
the separated collision observation in
[Separation](../dependence/SEPARATION.md). The earlier
[elementary estimates](SHORTCUT.md) require no such height theorem.

For $T(x)=(3^e x+e)/2$, $e=x\bmod2$, suppose that the states $x_i=T^i x_0$
are distinct and lie in $[Y,DY]$ for $0\le i\le N$.
For fixed D, $Y\ge2$, the following are sufficient upper bounds,
with constants depending on D.

| Shortcut factor D | Corresponding odd-state factor C | Bound for N |
|---|---|---|
| $D<6$ | $C<4$ | $O_D(Y^{1/2}\log^5(2Y))$ |
| $D<9/2$ | $C<3$ | $O_D(Y^{1/3}\log^5(2Y))$ |
| $D<4$ | $C<8/3$ | $O_D(Y^{1/8}\log^5(2Y))$ |
| $D<27/8$ | $C<9/4$ | $O_D(Y^{1/255}\log^5(2Y))$ |

The middle column uses the same conversion as [Shortcut](SHORTCUT.md).
Between distinct successive odd states the intermediate shortcut
states are distinct across the whole segment. A repetition at
two even states would also repeat the next odd term. Thus the
bounds also apply to each period of a cycle up to its last distinct
odd state, as well as to escaping trajectories.
At $D\le3$ the logarithmic bound there is stronger. The positive
orbit may still leave and return arbitrarily often. In particular
no global escape exclusion or critical residue bound is inferred.

## 1. Passing from a rational clock to an indeterminate

Let $Q_i$ count odd departures before i,
$\rho=\log_3 2$, $q_j=\lfloor j\rho\rfloor$,
$\eta_j=\{j\rho\}$, and $W_i=2^i3^{-Q_i}$.
Write S for the range of $Q_i-\rho i$ across the observed list.
Use a rectangular array with entries $W_{i+j}$, for any finite
row and column index sets with the sums in range. Its symbolic
version has entries $z^{Q_{i+j}}$ over $\mathbb Q(z)$.

Here is the rank comparison suggested by the author of
[Separation](../dependence/SEPARATION.md). If $S<2$, partition
the columns by $\eta_j$ into K arcs each of length less than
$2-S$, without crossing the cut. On each arc the integers
$Q_{i+j}-q_j$ in a fixed row vary by less than two. Subtract
their row minimum in that arc, leaving a binary matrix B.
The original matrix on the arc becomes $J+(1/3-1)B$ after
nonzero row and column scalings, with J all ones. Its symbolic
version likewise becomes $J+(z-1)B$. Hence
$$
              \operatorname{rank}_{\mathbb Q(z)}(\text{symbolic})
                  \le K(1+\operatorname{rank}_{\mathbb Q}(\text{original})).
                                                                    \tag{1}
$$
Indeed the symbolic matrix on one arc is a linear combination
of the scaled numerical matrix and J.

For a **balanced** relation supported inside one arc there is
an exact transfer with the same support. If $\sum c_j=0$ and
$$
                     \sum_j c_j 3^{q_j-Q_{i+j}}=0,
$$
then the total coefficient on each of the two possible exponents
vanishes separately, so
$$
                     \sum_j c_j z^{Q_{i+j}-q_j}=0.                \tag{2}
$$

## 2. The improved uninterrupted-visit bounds

Take fixed parameters $0<\sigma<v<\tau_h$ with
$D<3^{1+\sigma}$, where $h\ge0$ and
$\tau_h=\min_{1\le j\le h}\|j\rho\|$ for $h>0$,
$\tau_0=1$. As in [Shortcut §§2–3](SHORTCUT.md), truncate if
necessary to have $D\exp(N/(3Y))<3^{1+\sigma}$. This ensures
$S<1+\sigma$ by the product formula for $x_i$. Set
$$
     a=\lfloor1-v+(h+1)\rho\rfloor,\qquad
     2\le k<\max(2^{h+1},3^a).
$$
The claim is $N\ll Y^{1/k}\log^5(2Y)$ at fixed parameters.
The four table rows take $(h,k)=(0,2),(1,3),(1,8),(7,255)$,
respectively, with v chosen as in [Shortcut §4](SHORTCUT.md).

Take $m=\lceil K_0Y^{1/k}\rceil$ for a sufficiently large
constant $K_0$. We can assume $N$ exceeds a large multiple of
$m\log^5(2m)$, aiming for a contradiction. In particular
$m<N/3$. Choose k **fixed separated open subintervals** of
$(1-v,1-\sigma)$. From each one take a shift $1\le l\le m$
with $\eta_l$ in that subinterval. Bounded gaps of rotation
visits give $\gg m^k$ choices, with a fixed positive constant.

Use the same ternary lifts $K_i(l),R_i(l)$ as in
[Shortcut (5)](SHORTCUT.md) for $0\le i\le N-m$.
At the comparison endpoint (initial for forward propagation,
terminal for backward propagation), each sum of k chosen lifts
is an integer in $[1,3k(4DY+1)]$. There is a collision of two
distinct tuples. By [Shortcut (7)](SHORTCUT.md), the equality
of K sums holds on all rows $h+1\le i\le N-m-h-1$, and the
equality of R sums follows where the next row is available.
Let $c_l$ be the difference of multiplicities, canceling common
terms. There are equally many $+1$ and $-1$ coefficients and at
most one of each per subinterval. By the R formula there,
$$
                   \sum_l c_l 3^{q_l-Q_{i+l}}=0
                    \qquad (h+1\le i\le N-m-h-2).                \tag{3}
$$
All shifts lie in an arc of length $v-\sigma<2-S$, so (2) applies.

Put $l_0=\min\{l:c_l\ne0\}$ and
$$
              P(T,z)=\sum_{c_l\ne0}c_l z^{-q_l}T^{l-l_0}.
$$
On the subsegment of symbolic entries used by (3), starting at
$h+1+l_0$ and ending at $N-m-h-2+\max\{l:c_l\ne0\}$, this is
a reversible recurrence. Write L for its number of entries,
$L\ge N-m-2h-2$. Let f be the minimal reversible recurrence
from [Symbolic](SYMBOLIC.md) on this subsegment, of degree
$r\le\deg P\le m$. It divides P. Indeed the residual after
applying P to the two-sided extension by f is annihilated by f
and vanishes on at least r consecutive dates. Thus it vanishes
identically, and division by f gives the assertion.

By [Symbolic](SYMBOLIC.md), each root has the form $\omega z^\lambda$
with $\omega$ a root of unity and $|\lambda-\rho|\ll1/N$.
We recall the separation argument for these particular coefficients.
Substitution in P groups the signed terms according to equal
exponents $\lambda l-q_l$, up to the same translation. Each
exponent differs from $\eta_l$ by $O(m/N)$. For large enough
$N/m$ a group therefore lies within one of the fixed separated
subintervals. It must have at least two terms to cancel, hence
exactly two, one from each tuple. The matching is independent
of the root, being by subinterval.

For every matched pair $(l,l')$ we obtain
$$
           \lambda=(q_l-q_{l'})/(l-l'),\qquad
                             \omega^{l-l'}=1.
$$
All roots have the same slope. They are simple in P since
$T\partial_T P$ leaves a nonzero coefficient in each of the
same disjoint exponent groups. If g is the gcd of the positive
absolute gaps, then $1\le g\le m$ and f divides $T^g-z^{g\lambda}$
with $g\lambda$ integral. Consequently the true $Q_i$ on the
subsegment satisfy $Q_{i+g}-Q_i=g\lambda$ on all contained
pairs. The shortcut parity words at the first date and g steps
later agree for $L-g-1$ steps. Their starts are congruent modulo
$2^{L-g-1}$ by the parity bijection. This exceeds $DY$, forcing
a repetition contrary to the hypothesis. This proves the estimates.

## 3. A separate test without sparse coefficients

For clarity, here is what the root classification gives in the
absence of a separated collision. Suppose on L consecutive dates
starting at a positive integer X the symbolic clock has minimal
reversible degree r as in [Symbolic](SYMBOLIC.md). Assume both
of its size conditions, and take $0<\lambda<1$ for all slopes,
as holds in particular for bounded S and large s by (1) there.
Write $b_\lambda$ for the denominator in lowest terms, and
$d_\lambda$ for the total degree of that slope. Define the integer
$$
      B=\sum_{\lambda,\mu}
                \frac{d_\lambda d_\mu}
                     {\gcd(b_\lambda,b_\mu)} .                   \tag{4}
$$
If
$$
             L\ge20(r+1)+\log_2(4X+1),\qquad L>B,
$$
then the actual trajectory is periodic from X.

To see this, specialize to the true clock
$W_i=2^i3^{-Q_i}$. A polynomial annihilating W on these entries is
$g(T)=6^r f(T/2,1/3)$. It has nonzero end coefficients, and
$g(1)\ne0$ since $\rho$ is irrational and no slope equals it.
By [Symbolic (6)](SYMBOLIC.md), f has integer coefficients, its
z-degrees lie in $[0,r]$, and the coefficients at $z=1$ are
bounded in absolute value by $2^r$ since the specialized roots
are roots of unity. The single-monomial property in part 1 there
therefore gives integer coefficients of g bounded by $12^r$.

Put $V_i=(4x_i+1)W_i$. Since $V_{i+1}-V_i=W_i$, the values
$(g(T)V)_i$ are a common constant on $0\le i\le L-1-r$.
Multiplied by $3^r$ the constant is an integer at the first date,
of modulus at most $(r+1)36^r(4X+1+2^r)$, whereas at the
last date it is divisible by $2^{L-1-r}$. Hence it vanishes.
Extend V and W by g in both directions. The identity
$V_{i+1}-V_i=W_i$ continues by the common recurrence.

For a slope $\lambda$, the roots of g have form
$2\cdot3^{-\lambda}\omega$, closed under multiplication by all
$b_\lambda$th roots of unity, with multiplicities invariant.
Write the extension W as a sum of exponentials times polynomials,
of degree less than the corresponding root multiplicity, by the
usual characteristic-root formula. The sequence
$$
                  (W_{i+1}-2W_i)(3W_{i+1}-2W_i)
$$
therefore satisfies a reversible recurrence of degree at most B.
Indeed, for a pair of slopes and
$h=\gcd(b_\lambda,b_\mu)$, rotate the first root by any hth root
of unity and the second by its inverse. This groups the ordered
pairs into free orbits of size h with a common product and
unchanged multiplicities. A product of two roots of respective
multiplicities u and v costs at most $u+v-1\le uv$ degrees.
Summing over the orbits gives (4).

There are $L-1\ge B$ observed zeros. Thus the quadratic identity
extends everywhere. The positive W has two possible ratios, so
its finite normalized recurrence state is periodic as in
[Shortcut §1](SHORTCUT.md). The argument there with $g(1)\ne0$
then forces V to have the same period multiplier and the actual
trajectory from X to be periodic.

For example, with just one slope $a/b$, (4) is $r^2/b$.
On an escape satisfying the length hypothesis this gives
$r\ge\sqrt{bL}$. When S is bounded and $s\asymp L$, importing
$\mu(\rho)\le3$ as stated by [Chudnovsky, Theorem 11.1][log]
also gives $b\gg_\epsilon L^{1/3-\epsilon}$ from
$|\rho-a/b|\ll_S 1/L$. Thus $r\gg_\epsilon L^{2/3-\epsilon}$
in the single-slope case. This last observation uses an extra
outside result. Neither this irrationality bound nor the
single-slope assumption is needed in §2.

See [check_symbolic.py](check_symbolic.py) for finite algebraic
tests. The arithmetic argument gives necessary conditions on
escape and does not force small rank on a general trajectory.

[log]: https://arxiv.org/abs/2610.28079v1
