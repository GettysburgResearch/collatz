# Actual brackets cannot keep the periods of their limiting atoms

**PROPOSED written theorem, source-qualified.** The purely atomic
limit in [BOUNDARIES](BOUNDARIES.md) cannot be upgraded to a claim
that a typical ordinary bracket follows one of its atoms forever.
Here we bound how early *any* short period can become permanent.
The estimate also concerns finite strings, without assuming a
rational address.

Use the binary invariant coloring F of mean $0<p<1$,
the octave $2^n\le x<2^{n+1}$ with uniform integer x, and the
successive bracket digits $w_0,w_1,\ldots$ of BOUNDARIES. Write
$\mathcal D_n=\{F(x)\ne F(x+1)\}$. Use [GROWING](GROWING.md)
with its inputs, the [zero entropy of the finite boundary
language][Z], [coalescing grade paths][G] and the
[progression correlation][A]. The precise rational bracket
calculation is related to [rational persistent boundaries][R].
We do not require bounded orbits of either signed rational
correction from that calculation.

## 1. Statement

Fix any $A\ge1$. For integers $0\le J\le A\sqrt n$ and
$1\le P\le A\sqrt n$, consider the test that the digits starting
at J are periodic with period P for the next
$\lceil B(P+1)\sqrt n\rceil$ places. The period need not be
minimal. Then
$$
 \boxed{\displaystyle
 \lim_{B\to\infty}\ \limsup_{n\to\infty}
     \Pr\{\text{some }(J,P)\text{ passes}\mid\mathcal D_n\}
                                                   =0 .}          \tag{1}
$$
In particular, conditional on the disagreement, the probability
that the actual address has an eventually periodic expansion with
both period and preperiod at most $A\sqrt n$ tends to zero.
For a fixed rational address the limiting probability of exact
equality is zero, including either expansion of a dyadic point.

For comparison, [GROWING (1)](GROWING.md) shows that for every
$L_n=o(\sqrt n)$ the first $L_n$ digits approach in total
variation the corresponding truncation of a law concentrated
on eventually periodic words of period at most two. There is
no contradiction. The truncations in that theorem stop before
a length at which the departure from a short period must normally
be visible. Neither result decides whether a particular integer
bracket has a periodic tail.

## 2. Each candidate forces a color on many separated affine families

Use $Q_j$ for the number of odd departures in j shortcut steps,
also on rationals of odd denominator. If the first $J+P$ digits
of a candidate consist of a prefix with integer value U followed
by a block of length P, write $\alpha\in[0,1]$ for the value of
the infinite repetition of the block in base two. The all-one
block has $\alpha=1$. Include each choice of $J,P$ as part of
the candidate. It suffices to keep prefixes passing the
collision test of [Z, (2)][Z], since the midpoint color rule
there is the same after orienting the colors. There are
$$
                            2^{o(\sqrt n)}                         \tag{2}
$$
candidates. Indeed the bound $2^{o(l)}$ at length l is uniform
on summing up to $2A\sqrt n$, even after including the split
location. No bound for the number of all periodic words of
length P would by itself give (2).

Suppose the repetition holds through s more digits after J
for a multiple s of P. The upper bracket is
$$
                  2^s(2^Jx+U+\alpha)+(1-\alpha).
$$
If $\alpha<1$, take this bracket and put $z=1-\alpha$.
If $\alpha=1$, take the lower bracket instead and put $z=-1$.
The chosen side stays the same for every such s. Its color is
therefore constant over the available s. The first s shortcut
bits of this integer are those of z by congruence at two.
Consequently its state at time s is
$$
                  3^{q_s}(2^Jx+U+\alpha)+T^s z,
                         \qquad q_s=Q_s(z).                        \tag{3}
$$

For every integer $k\ge1$ there is a multiple s of P with
$$
       k\le q_s\le k+P,\qquad
       s\le (P+3)(k+1)+P .                                       \tag{4}
$$
For $z=-1$ this is immediate. Otherwise z is positive of odd
denominator $d\le2^P-1$, initially at most 1. While the state
is at least 2, a halving reduces the positive part of its
binary logarithm by one. An odd step increases that positive
part by at most one. Hence there are at most $q_s$ halvings
from states at least 2. Within any run of even departures the
remaining halvings start below 2 and there are at most $P+1$
of these since every positive state is at least $1/d$.
There are at most $q_s+1$ runs. Thus $s\le(P+3)(q_s+1)$
at every date, so the count reaches k. Round its first hitting
date up to a multiple of P. This proves (4).

For each candidate and each requested k choose that date using
only the candidate. The expression in (3) is
$2^J3^{q_s}x+C$ with integer C, $0\le C\le C_1 2^J3^{q_s}$.
Indeed $|T^s z|/3^{q_s}\le2$ by the affine expansion, and the
case $z=-1$ has $\alpha=1$. Apply J further steps to obtain an
arm
$$
                   3^g x+c,\qquad
            k\le g\le k+P+J,\qquad 0\le c\le C_2 3^g.             \tag{5}
$$
Here $g=q_s+Q_J(C)$ and $c=T^J C$, giving the bound by the
same expansion. Thus all the selected arms for one candidate
must have the same color whenever (4) is within its tested
length. Both constants are absolute.

Take integers $R\ge1$ and $D\ge 32(A+2)$ fixed for now.
Use the requested values
$$
                  k_l=\lceil lD\sqrt n\rceil,\quad 1\le l\le R.
$$
For each l collect **all candidates'** arms (5) into one
family. Add the reference arm $3^{k_l}x$ in each family and
the two anchors $x,x+1$ to the total list. For all large n
it suffices to use $B=10(RD+1)$ in (1), by (4). If in each
of several families all members have joined their reference
arm by a common time, then every passing candidate requires
**all those reference arms to have the same final color**.
This argument avoids a union bound over the candidates after
coloring.

## 3. An early cut, before using any color

On the common fair tape of x use effective grades $G_i(t)$
starting at the exponent of each arm and increasing at each
odd departure. Joining means equality as affine functions of
the unread input, including equality of grade. Let $\tau$ be
the first joining date of $x,x+1$. Choose $0<\eta<1/10$ and
put $m=\lfloor\eta n\rfloor$, $t=\lfloor n/2\rfloor$.
The ordinary octave gives exactly the fair law through t.
We will use only $\tau>m$ as a necessary condition for
$\mathcal D_n$, with
$$
  \Pr(\tau>m)\ll 1/\sqrt{\eta n},\qquad
           \Pr(\mathcal D_n)\asymp_p 1/\sqrt n                     \tag{6}
$$
by POTENTIAL as used in GROWING.

We first show that except for probability at most
$$
 \frac{C}{\sqrt n}
    (1+A+RD)^2 \eta^{-3/2}e^{-c/\eta}+o(n^{-1/2})                 \tag{7}
$$
on $\tau>m$, every arm deviates from its own initial grade
plus $m/2$ by at most $\sqrt n$. Here C and c are absolute.
The little-oh is for fixed parameters. Write L for the size
parameter of GROWING, so $L\ll(1+A+RD)\sqrt n$. At times
$b\ge C_0 L$ we have by [GROWING (3)](GROWING.md)
$$
           \mathbb E[N_b\mathbf1_{\tau>b}]
                       \ll (1+L^2/b)/\sqrt b,                     \tag{8}
$$
where $N_b$ counts distinct affine labels. In particular $N_m$
is tight on the scale of probabilities multiplied by $\sqrt n$,
after restriction to $\tau>m$ and at each fixed choice of
parameters.

Halve m repeatedly with integer parts down to a date in
$[C_0 L,2C_0 L+2]$. At the smallest date, the probability that
even one arm has a centered deviation larger than
$\sqrt n/2$ is $o(n^{-1/2})$ by (2) and a fair binomial tail
$\exp(-c n/L)$ for each arm. This is the step where the
entropy of allowed prefixes is used. On each remaining
interval $[b,b']$, $b'=2b$ or $2b+1$, permit centered
increment $c_0\sqrt n(b/m)^{1/4}$ with $c_0$ so small that
the total permitted is at most $\sqrt n/2$. Bound failure on
$\tau>m$ by conditioning at b, summing over the distinct
labels there, and using (8). The bound for this interval is
$$
            C (1+L^2/b)b^{-1/2}e^{-c n/\sqrt{bm}}.
$$
Sum the geometrically spaced intervals to obtain (7).
Thus in family l the scaled positions $(G_i(m)-m/2)/\sqrt n$
are all in
$$
                  [lD-1,\ lD+2A+2] .                             \tag{9}
$$

At m, and later at t, we can discard any prefix with a
residual larger in absolute value than $n^{12}$, at cost
$o(n^{-1/2})$ unconditionally by [CUTS (6)][C]. Here for
$x=r+2^m v$ the residual is the difference of the state
from $3^{G_i(m)}(v+r/2^m)$, and likewise at t.


## 4. Many whole families join

There is a $\rho_A>0$ depending only on A with the following
property. With the cuts of §3 and outside the stated discards,
the probability on $\tau>m$ that fewer than $\rho_A R/2$
families satisfy both conditions below is at most
$$
           \frac{C}{\sqrt{\eta n}}
                 (e^{-c_A R}+R e^{-cD^2})+o(n^{-1/2}).
                                                                    \tag{10}
$$
The two conditions are

1. All the members are joined at t to their own reference arm.
2. Its final scaled grade $(G(t)-t/2)/\sqrt n$ is within
   $D/4$ of $lD$.

For the proof, first truncate the number of distinct labels at
m to a fixed large bound, with the scaled error arbitrarily
small by (8). Keep one representative of each label within
each family. Conditional on the prefix, the remaining input
is Haar through t. Normalize all the arms by taking as input
the state of least grade. This state is affine with odd slope
in the fresh tape. All other states are powers of three times
that input plus integer offsets of log size $o(n)$, since
the grade differences are $O_{A,D,R}(\sqrt n)$ and the
residuals are at most $n^{12}$. Each exponent is nonnegative.
These are exactly the hypotheses of [coalescing grade
paths][G].

In this normalization with grades divided by $\sqrt n$, the
limit from m onwards consists of Brownian motions of variance
rate $1/4$ coalescing on meeting, run for time $1/2-\eta$.
The positions in (9) include the initial centering. The same
limit records which labels have joined by t. To see the latter
explicitly, for each pair the limiting probability of joining
is the probability of equality at the final Brownian time by
[G, (1)][G]. A joined pair always has equal final coordinates.
Thus along a joint subsequential limit with the finitely many
joining indicators each equality agrees almost surely with the
indicator. This avoids assuming convergence at an atom by
continuity. The argument is uniform over the retained prefixes
by taking subsequences with convergent scaled positions, fixed
list sizes and fixed memberships.

First run the R limiting families independently. The extremes
in any one family are initially separated by at most $2A+3$.
Their probability of meeting before the end is bounded below
by $\rho_A>0$ by the reflection principle at time $1/3$.
All intermediate particles have then joined as well by order.
This includes a single-label family. The probability that
fewer than $\rho_A R/2$ families do so is at most $e^{-c_A R}$
by independence. Except with probability $O(R e^{-cD^2})$
neither extreme of any family moves by $D/8$ or more during
this time interval, by the Brownian maximal inequality.
On that event all families remain separated and the final
grade condition holds, by (9) and the choice of D. Thus the
independent construction agrees with common coalescing
motions there. The coordinate thresholds in the final grade
condition have no atoms. Passing back to finite lists, using
(6) and then removing the truncation, proves (10).

## 5. Opposite colors occur among the joined families

Now fix a prefix at t with $r\ge\rho_A R/2$ qualifying
families and bounded residuals. This choice uses **no terminal
colors**. The unread ordinary variable is uniform on
$[2^{n-t},2^{n-t+1})$. Among the r qualifying reference arms
the grades are separated by at least $D\sqrt n/2$.
Each is $t/2+O_{A,R,D}(\sqrt n)$, and the intercepts are
polynomial perturbations of the common prefix prediction.

Apply [AFFINE (1)][A] and its single-arm comparison just
as in [GROWING §3](GROWING.md). Every color has mean
$p+o(1)$ as a binary variable, and every pair has covariance
at most $C e^{-cD^2}+o(1)$. Indeed the denominator inside
the argument of erfc there is $O(\sqrt n)$,
and the offset after division by the relative power of three
is polynomial in n. The little-oh errors are uniform in this
selection for fixed parameters by the sequence formulation of
AFFINE. Hence the conditional variance of their average is at
most $1/r+C e^{-cD^2}+o(1)$. Since $p\in(0,1)$, the conditional
probability of unanimity is
$$
                 O_{p,A}(1/R+e^{-cD^2})+o(1).
$$
A passing candidate requires unanimity by §2, and actual
disagreement requires $\tau>m$.

Combine (6), (7), (10) and this last bound. For fixed A,
choose $R=\lceil1/\eta\rceil$ and
$D=\lceil 32(A+2)+1/\eta\rceil$. After taking $n\to\infty$
the conditional upper bound tends to zero as
$\eta\downarrow0$. In particular the variance term costs
only $O_{p,A}(\sqrt\eta)$ and the polynomial factor in (7)
is harmless. Since the test is decreasing in B, this proves
(1).

### Consequence for possible closure arguments

Under a nonconstant invariant coloring, the conditional
probability of an address with bounded period and preperiod
goes to zero, while the limiting distribution gives such
addresses mass one. A proof excluding all short periodic
addresses as *exact* persistent brackets would therefore
require another step to use the atomic law. The finite-string
estimate here supplies an upper scale for their persistence.
It does not exclude late departures from the corresponding
rational points.

[Z]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/boundary/BOUNDARY_ENTROPY.md
[R]: https://github.com/GettysburgResearch/collatz/blob/79051a1af320d1a81721fac334bc94061f13a171/research/astra-second-pursuit-20261129/a/RATIONAL_PERSISTENT_BOUNDARIES.md
[G]: https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md
[C]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/CUTS.md
[A]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/AFFINE.md


## 6. Excluding entire neighborhoods of rational addresses

There is a deterministic sequence $D_n$ growing faster than
$n^C$ for every fixed C such that the following holds, with
$\theta=\sum_{i\ge0} w_i2^{-i-1}$.

$$
 \boxed{\displaystyle
 \lim_{B\to\infty}\limsup_{n\to\infty}
 \Pr\left\{\exists a/d\in[0,1],\ 1\le d\le D_n,\quad
 |\theta-a/d|\le 2^{-B\sqrt n\,(1+\log_2 d)}
 \ \middle|\ \mathcal D_n\right\}=0 .}                            \tag{11}
$$

In particular every polynomial bound on d works, with the
displayed neighborhood for **each** d. The point is that even
a denominator with potentially large multiplicative order has
very short period once enough initial digits pass the finite
test. We also need a sharper length estimate than substituting
that period directly in (1).

Write $\mathcal L_h$ for the passing words in [Z]. Choose integers
$H_n$ with $H_n/\log n\to\infty$, $H_n\le n^{1/4}$ and
$\max_{1\le h\le H_n}|\mathcal L_h|\le n^{1/4}$ for all
sufficiently large n. This is possible by the zero entropy bound,
first taking any constant times $\log n$ and then diagonalizing
upwards. Use $D_n=2^{H_n-1}$.

Take a reduced fraction in the event of (11), and put
$h=\lceil\log_2 d\rceil+1$, $J=v_2(d)$. For fixed $B\ge1$
there are at least
$$
            M=\left\lfloor(B/2)\sqrt n(1+\log_2 d)\right\rfloor
$$
common initial digits of $\theta$ and a suitable expansion of
$a/d$ for all large n. Indeed a different endpoint of a binary
cell of depth M lies at distance at least $1/(d2^M)$ from
the rational. At a dyadic value choose the expansion on the
appropriate side, including the actual expansion in case of
equality. In that case the rational has period one after J.

For the nondyadic case consider the complete remainders
$\{2^{J+i}a/d\}$ for $0\le i\le|\mathcal L_h|$. Each has a
passing initial word of length h, since these words are factors
of the common prefix ($J+|\mathcal L_h|+h\le M$). Two such
words agree, so the remainders coincide by spacing $1/d$ and
$2^{-h}<1/d$. Multiplication by two is invertible modulo the
remaining odd denominator. Thus the period P starting at J is at
most $|\mathcal L_h|$. This proves $P,J\le n^{1/4}$.

Run §§2–5 with $A=1$. Keep all passing candidates with these
bounds on $P,J$, using the denominator $d'$ in lowest terms of
the infinite rational expansion of each candidate. In (4) the
choice of s now satisfies
$$
         s\le(\lceil\log_2 d'\rceil+3)(k+1)+P .
$$
Indeed the positive correction $1-\alpha$ has denominator at
most $d'$, so the bound on halvings from below 2 uses this
logarithm. Rounding up still costs at most P. The negative
correction already has $q_s=s$. Consequently if the event of
(11) holds then a candidate provides all the probes, since
$M\ge J+s$ for $k\le\lceil RD\sqrt n\rceil$ and B large enough
depending only on R and D. The family argument from (5) onward
is unchanged, proving (11).

