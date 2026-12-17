# Applying symbolic clock recurrences to escape

**Proposed written proof, elementary in §§1–2.** The short
collision argument uses [Separation](../dependence/SEPARATION.md)
and the [Wronskian theorem](../dependence/WRONSKIAN.md) with the
column-replacement estimate of [Symbolic §1](SYMBOLIC.md).
The external height theorem in the later sections of Symbolic is
needed only in the separate rank test in §3 below.

For $T(x)=(3^e x+e)/2$, $e=x\bmod2$, suppose that the states $x_i=T^i x_0$
are distinct and lie in $[Y,DY]$ for $0\le i\le N$.
For fixed D, $Y\ge2$, the following are sufficient upper bounds,
with constants depending on D.

| Shortcut factor D | Corresponding odd-state factor C | Bound for N |
|---|---|---|
| $D<6$ | $C<4$ | $O_D(Y^{1/2})$ |
| $D<9/2$ | $C<3$ | $O_D(Y^{1/3})$ |
| $D<4$ | $C<8/3$ | $O_D(Y^{1/8})$ |
| $D<27/8$ | $C<9/4$ | $O_D(Y^{1/255})$ |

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
The claim is $N\ll Y^{1/k}$ at fixed parameters.
The four table rows take $(h,k)=(0,2),(1,3),(1,8),(7,255)$,
respectively. To check the strict endpoints, take v just below
$\rho$, $1-\rho$, $2\rho-1$ and $2-3\rho$ in those four cases.
The first and third choices give $a=1,2$ and use backward
propagation. The second and fourth use forward propagation with
$h=1,7$, for which $\tau_1=1-\rho$ and $\tau_7=2-3\rho$.
The four limiting values of $3^{1+v}$ are exactly
$6,9/2,4,27/8$. Strict inequalities leave room to choose the
intermediate $\sigma$, truncate, and place separated shifts.

Take $m=\lceil K_0Y^{1/k}\rceil$ for a sufficiently large
constant $K_0$. We can assume $N$ exceeds a large multiple of m,
aiming for a contradiction. In particular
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

### Checking the endpoints and the linear threshold

Use the Q list starting at $i_0=h+1$ and ending at
$i_1=N-h-2$. Its length is $L=N-2h-2$. All rows
$0\le i<L-m$ in this list satisfy (3) after reindexing.
In particular the **last** required row begins at
$i_0+L-m-1=N-m-h-2$. Its last possible shifted entry is
at $i_1$. The following K row used to infer its mark equality
lies within the propagated comparison. This handles both
directions of propagation, including the backward one.

The hypotheses of the [Wronskian theorem](../dependence/WRONSKIAN.md)
now hold. Use $u=1/3$ in its numerical identity. The two
different k-element sets are in $[1,m]$. Their union has phases
in an interval shorter than $2-S$, where S bounds the range of
the Q list minus its linear part. Each set separately has
phase separation at least the fixed distance $0<c\le1$ between
the chosen subintervals. Subtracting $Q_{i_0}$ from the whole
list only multiplies both sides of the equality by the same
nonzero scalar.

If $L\ge100(1+S)k^2m/c$, the theorem gives $1\le d\le m$
and an integer a with $Q_{i+d}-Q_i=a$ whenever both indices
belong to a trimmed sublist of length $L'\ge L-m$. Thus the
shortcut parity words at the first date of that sublist and
d dates later agree for $L'-1-d$ steps. The two initial states
are congruent modulo $2^{L'-1-d}$ by the parity bijection.
They are distinct positive integers at most $DY$, so
$L'-1-d\le\log_2(DY)$. In both cases this yields the explicit
upper bound
$$
       N\le 2h+2+\max\{100(1+S)k^2m/c,\ 2m+1+\log_2(DY)\}.
$$
This proves $N\ll_{D,h,\sigma,v,k}Y^{1/k}$ after (4) of
[Shortcut](SHORTCUT.md) is enforced by truncation as above.
Only the width condition, the separated choices and the
integral lift identities enter this use of the Wronskian theorem.

If instead one uses the classification of all roots from
[Symbolic](SYMBOLIC.md) and [Separation §3](../dependence/SEPARATION.md),
the length threshold is $L\gg m\log^5(2m)$. That route gave
an extra logarithmic factor before the Wronskian argument.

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
