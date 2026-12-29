# A sharp region of common ranks for ordinary merging

**Explore · PROPOSED.** We combine ordinary size with both arithmetic
ranks in one well-founded order, with an exact classification of when
this order has the same minimum forward clock as ordinary size. The
positive direction is algebraic. For necessity we use the all-clock
ancestor theorem of [Center](Center.md) and five finite computations.
This leaves open the existence of a lower merger for every ordinary
start.

## 1. Statement

Use the ordinary shortcut $T(x)=x/2$ for even inputs and $(3x+1)/2$
for odd inputs. Write $Z(x)=2x+1$, $h(x)=v_3(Z(x))$,

$$
 P(x)=Z(x)^2/3^{h(x)},\qquad
 R_*(x)=\min_{a\ge0}\frac{Z_a(x)^2}{3^{v_3(Z_a(x))}},\qquad
 Z_a(x)=3^a(x+1)-2^a(2x+1).
$$

A zero component has rank zero. These are the ranks of
[MINIMUM_RANK](../../astra-critical-mass/MINIMUM_RANK.md) with the
[global extension](../../astra-critical-mass/REMAINDER_CANCELLATION.md)
and [MOVING_GHOST_RANK](../../astra-three-routes/pass4/MOVING_GHOST_RANK.md).
For real weights $c,\lambda\ge1$ use the common rank

$$
             F(n)=\min\{n^2,\ \max\{cP(n),\lambda R_*(n)\}\}.
$$

This is nondecreasing in each of the three input quantities. It satisfies
$n\le F(n)\le n^2$, so every strictly decreasing chain on positive
integers is finite, even for real weights.

For an order $G$, write $b_G(n)$ for the least $b\ge0$ such that
$T^b(n)=T^L(m)$ for some $m>0$, $L\ge0$ with $G(m)<G(n)$.
Use $+\infty$ for an empty set. Write $b_{\rm size}$ for ordinary
numerical order. The comparison clock $L$ has no bound.

**Theorem.** The following conditions are equivalent.

1. $b_F(n)=b_{\rm size}(n)$ for every positive integer $n$.
2. Every $n$ with $h(n)\ge2$ has a lower-$F$ ordinary ancestor, i.e.
   a reduction at forward clock zero.
3. In **each** row of the table, at least one of the two inequalities
   holds.

| Test | First alternative | Second alternative |
|---|---|---|
| $H=3,4$ separately | $c\ge(4/3)^H$ | $\lambda\ge36(4/9)^H$ |
| $k=1,2,3$ separately | $c\ge(9/4)(64/81)^k$ | $\lambda\ge3(64/9)^k$ |

In particular $(c,\lambda)=(16/9,256/81)$ works and reducing either
weight with the other held fixed fails. Scaling gives the integer order

$$
             \min\{81n^2,\ \max\{144P(n),256R_*(n)\}\}.
$$

There are five other corner choices. The exact region is restricted to
$c,\lambda\ge1$ as stated.

Under the table conditions, each donor with $h\ge2$ can be replaced by
one with **square of ordinary size below the donor's $F$** using at most
$2\log_3(2n+1)+2$ inverse shortcuts at a donor $n$. In particular a
chain of common-rank reductions has a genuine well-founded order, and
each individual reduction can be converted to a size reduction without
increasing the forward clock. This explains why the combination does
not remove the forward-clock obstruction of [Pareto](Pareto.md).

The ranks can nevertheless be very different in value. For each $H\ge3$
choose an odd positive $u$ with
$(3^H-2^{H+1})u+1\equiv0\pmod{3^{2H}}$, possible since the coefficient
is a unit. At $n=(3^H u-1)/2$, one has $h(n)=H$ and
$Z_H(n)=3^H((3^H-2^{H+1})u+1)/2$. Thus $R_*(n)\le 3^{-H} n^2$,
using $0<((3^H-2^{H+1})u+1)/2<n$. Also $P(n)\le9\cdot3^{-H} n^2$.
Consequently $F(n)/n^2$ has infimum zero for every fixed pair of weights.

## 2. Algebraic reduction for the high-depth states

For $H=h(n)\ge2$, put

$$
       u=Z(n)/3^H,\qquad x=2^H u-1,\qquad
       \rho_H=2^{H+1}/3^H.
$$

Then $x>0$ is odd with $v_2(x+1)=H$. Its first $H$ departures are odd
followed by an even departure, and $T^{H+1}(x)=n$. In particular
$x=\rho_H(n+1/2)-1<\rho_H n<n$, so $b_{\rm size}(n)=0$ and
condition 1 implies condition 2 without any weight restrictions.

Assume condition 3. First suppose $H\ge3$ and set $t=v_3(n-x)$.
The identity

$$
                 Z_H(n)=3^H(n-x)                             \tag{1}
$$

controls the potentially small moving-index component.

* If $t\le H$ then $R_*(n)\ge n^2/9$. Indeed the $H$ component is
  $3^{H-t}(n-x)^2\ge(n-x)^2>n^2/9$ since $\rho_H\le16/27$.
  The first three components are $n^2,(n-1)^2/3,(n+5)^2/9$.
  For $2<a<H$ or $a>H$ the valuation of $Z_a(n)$ is respectively
  $a$ or $H$, and $Z_{a+1}(n)=3Z_a(n)+2^a(2n+1)$ for $a\ge2$.
  These components exceed the one at index 2. This proves the bound.
  Thus $x^2<F(n)$ if $4c/3^H\ge\rho_H^2$ or
  $\lambda/9\ge\rho_H^2$. These are exactly the first pair of tests,
  with the latter automatic for $H\ge5$ since $\lambda\ge1$.
* If $t>H$ then $h(x)=H$ by $Z(x)=Z(n)-2(n-x)$. Repeat the same
  inverse block once from $x$ to a positive donor $y$. Since
  $y<\rho_H^2 n$, we have $y^2<P(n)$ by
  $4(16/27)^H<1$ for $H\ge3$. This gives $y^2<F(n)$ even when
  the moving-index component in (1) is extremely small.

## 3. The depth-two rows and conversion of donors

Now $h(n)=2$. Then $n\equiv4\pmod9$ and $J=v_3(n+5)\ge2$.
For $n>4$, one has $n\ge22$ and $R_*(n)=(n+5)^2/3^J$.
Indeed the first two components $n^2,(n-1)^2/3$ are larger and
every index above two has valuation two and larger positive numerator.
For $n=4$ use $P(4)=9$, $R_*(4)=3$ and the ancestor 3 of square 9.
The table forces either $c>1$ or $\lambda>3$ by the $k=1$ row, so
$F(4)>9$.

For $n>4$, set $k=\lfloor J/2\rfloor$, $r_k=(8/9)^k$. A positive
ordinary ancestor is

$$
                    y=r_k(n+5)-5.
$$

Indeed $n+5\ge9^k$ gives $y\ge8^k-5>0$ and $9^k\mid n+5$ gives
integrality. The word `110` sends $z$ to $(9/8)(z+5)-5$, so $k$
copies send $y$ to $n$. The final integrality forces all branches to
be physical since a first wrong parity would introduce a persistent
dyadic denominator. Here $y<r_k n$. We have $y^2<F(n)$ if

$$
       4c/9\ge r_k^2\qquad\text{or}\qquad
       \lambda/3^{2k+1}\ge r_k^2,
$$

using $J\le2k+1$. These are the second pair of tests, with the first
automatic for $k\ge4$. The comparison clock is $3k\le(3/2)\log_3(n+5)$,
within the stated bound. This finishes the construction at every depth
at least two.

If $h(n)\le1$ then $P(n)>n^2$ and $F(n)=n^2$. Hence every smaller
numerical donor is lower in $F$ for such a source. Conversely given any
$F$ reduction with donor $m$, keep $m$ if $h(m)\le1$. Otherwise
replace it by the constructed ancestor with square below $F(m)$.
The resulting donor has square at most $F(m)<F(n)\le n^2$.
Prepending its path changes only the comparison clock. Together with
the clock-zero construction at high depths, this proves $3\Rightarrow1$.

## 4. Why each inequality is needed even with arbitrary inverse words

The preceding blocks alone do not prove necessity since the donor could
use any inverse path. Use [Center](Center.md) with the forms defining
$P,R_*$ and $K=1$. They satisfy its hypotheses since the coefficients
in the infinite list grow geometrically from index two onwards. If
$F(m)<F(n)$ then $m<n$ or $P(m)<n^2$, so this test includes every
possible lower donor.

For each fixed center $z$ below take $n\equiv z\pmod{3^A}$ with
$A\to\infty$ in (2) of [Center](Center.md), with no binary restriction.
Each center reaches 1 without a positive-time return to itself, as
verified in [check_weights.py](check_weights.py). For a fraction
$1-o(1)$ every possible lower ancestor is a lift of one of finitely
many paths $T^L(x)=z$. Write $p$ for its odd count and $s=2^L3^{-p}$.
Thus $m=x+s(n-z)$, $m/n\to s$, and $s\ge x/z$ by the nonnegative
affine offset. For $x>1$ let

$$
 D(x)=\min_{0\le a\le\max(2,h(x))}
          \frac{(3^a-2^{a+1})^2}{3^{v_3(Z_a(x))}}.
$$

All larger indices have valuation $h(x)$ and larger absolute slope,
so this is also the minimum over all indices. The limiting ratios of
$P(m)/P(n)$ and $R_*(m)/R_*(n)$ are respectively

$$
          p'=s^2 3^{h(z)-h(x)},\qquad r'=s^2 D(x)/D(z).       \tag{2}
$$

These follow directly from (5) of [Center](Center.md). Only finitely
many lifted paths need consideration for each fixed test, so strict
coefficient comparisons hold simultaneously with relative probability
$1-o(1)$. The empty path is the identity and can never be lower.

Here are the finite inputs for proper paths to these centers.

| Center $z$ | $h(z)$ | $D(z)$ | Bounds for every proper path | Cutoff for $x$ |
|---:|---:|---:|---|---:|
| 148 | 3 | $1/9$ | $s\ge16/27$, $p'>1$, $r'>1$ | 20000 |
| 40 | 4 | $1/9$ | $s\ge32/81$, $p'>4/3$ | 100 |
| $3^{2k+1}-5$, $k=1,2,3$ | 2 | $3^{-(2k+1)}$ | $s\ge r_k$, $r'>1$, and either $p'>1$ or $r'\ge64/9$ | $8\cdot3^{2k+1}+5$ |

To check beyond the cutoffs, $D(x)\ge1/(x+5)$ because
$|Z_a(x)|\le |3^a-2^{a+1}|(x+5)$ and all slopes have magnitude at
least one. Also $3^{h(x)}\le2x+1\le3x$. With $s\ge x/z$ these give

$$
          p'\ge3^{h(z)-1}x/z^2,\qquad
          r'\ge(x-5)/(z^2D(z)).
$$

These imply the required bounds above each stated cutoff, using the
$r'\ge64/9$ alternative in the final row. Up to the cutoffs the checker
iterates each $x\ge2$ to either 1 or the center, testing (2) exactly
in the second case. The respective proper-path counts are 726, 29,
54, 65 and 76. The start 1 cannot reach any of the centers.

### Failure of the first pair of tests

If the $H=3$ row fails, choose $z=148$. Then

$$
          F(n)/n^2\longrightarrow \max(4c/27,\lambda/9)
                          <(16/27)^2.
$$

Every proper candidate has limiting square at least $(16/27)^2$
relative to $n^2$, and both ranks are strictly larger in the limit
than those of $n$. Hence $F(m)>F(n)$ with the stated probability.

Otherwise if the $H=4$ row fails take $z=40$. Now
$\lambda<36(4/9)^4$ and the $H=3$ test forces $c\ge64/27$.
We have $\lim F(n)/n^2<(32/81)^2$. Every proper candidate has
limiting square at least $(32/81)^2$ and the limiting coefficient of
$cP(m)$ exceeds $(4/3)(64/27)\cdot4/81=(32/81)^2$. Again no
lower ancestor exists on a relative fraction $1-o(1)$.

### Failure at depth two

Suppose both preceding tests hold but the $k$ row fails, taking the
least failing $k$. Put $L_k=3(64/9)^k$ and choose $z=3^{2k+1}-5$.
We have $\lambda\ge L_{k-1}$. Indeed for $k>1$ this follows from
the preceding row since its first threshold is larger. For $k=1$,
$c<16/9$ forces $\lambda\ge256/81>3=L_0$ by the depth-three test.
Failure of the $k$ row gives

$$
           \lim F(n)/n^2=\max(4c/9,\lambda/3^{2k+1})<r_k^2.
$$

Every proper candidate has $s^2\ge r_k^2$ and $r'>1$. When $p'>1$
this already suffices. Otherwise $r'\ge64/9$ and the limiting
coefficient of $\lambda R_*(m)$ is at least

$$
             \frac{64}{9}\frac{L_{k-1}}{3^{2k+1}}=r_k^2.
$$

Thus the lower-ancestor condition fails in each remaining case,
proving $2\Rightarrow3$.

## Replay and unresolved cases

The positive theorem at $(16/9,256/81)$ is also kernel-checked in
[Weights.lean](lean/Weights.lean). Its `clock_equivalence` proves equality
of merger existence at **each** prescribed forward date for the scaled
integer rank. See the [Lean replay](lean/README.md). The classification
for other weights and the necessity proof are separate paper arguments.

Run `python -B check_weights.py`. The finite paths above are the only
computer-assisted part specific to this theorem. All positive reductions
are proved symbolically. The counterfamilies use the independent
counting proof of [Center](Center.md).

The classification concerns elimination of the full high-depth set by
inverse words. For the remaining $h\le1$, the equality of least forward
clocks retains the ordinary size problem exactly. Even at $h=0$ the
family of [TwentySeven](TwentySeven.md) needs unbounded forward clocks.
No total successful selector on the residual or ordinary Collatz proof
is supplied.
