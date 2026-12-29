# Three ordinary minima, five with one edit

**Explore · PROPOSED, computer-assisted finite arithmetic and counting.**
This extends [TwentySeven](TwentySeven.md) to a simultaneous result for
**every nondecreasing combination** of three quantities. It also gives
a lower bound on the forward time required to escape by a sequence of
mergers. Unrestricted comparison clocks are allowed throughout.

Use the shortcut $T(x)=x/2$ on even inputs and $(3x+1)/2$ on odd
inputs. The three quantities are ordinary size $x$ and the two different
arithmetic ranks

$$
 P(x)=\frac{(2x+1)^2}{3^{v_3(2x+1)}},\qquad
 R_*(x)=\min_{a\ge0}\frac{(g_a x+c_a)^2}{3^{v_3(g_a x+c_a)}},
 \quad g_a=3^a-2^{a+1},\quad c_a=3^a-2^a.
$$

Use zero for a vanishing component. A point is Pareto minimal in a set
if no other point is at most as large in all three coordinates and
strictly smaller in at least one.

## 1. Exact frontiers in a thin progression

Use (1) of [TwentySeven](TwentySeven.md) with $B\ge41$. Explicitly,
$D=88519643$, $M=319204443$, $41\le B\le C$, $A\ge300$,
$2^C3^A\le X^{0.005}$, and sample uniformly from one class

$$
 X\le n<2X,\qquad n\equiv r\pmod {2^C},\qquad
 Dr+M\equiv0\pmod {2^B},\qquad n\equiv27\pmod {3^A}.
$$

Let $\mathcal A$ be the entire ordinary predecessor set of $T^B(n)$,
including the endpoint. Equivalently it contains all positive $m$
meeting the ordinary forward orbit of $n$ by date $B$, with no cap on
the other clock. Let $\mathcal A^+$ be the union of the same predecessor
sets over all forward choices with zero or one edit through $B$. An edit
replaces one $T(x)$ by $T(9x+4)$. Each earlier meeting can be continued
to date $B$ by ordinary steps on both sides.

**Theorem.** With relative probability at least $4/5-o(1)$ as
$X\to\infty$, uniformly in this range, the Pareto minima of
$\mathcal A$ are exactly $n,V,U$ and those of $\mathcal A^+$ are
exactly $n,W,Z,V,U$, in the order below. Each indicated frontier is
strictly increasing in ordinary size and $R_*$ and strictly decreasing
in $P$.

| Point | Formula | Limiting size ratio $s$ | $v_3(2x+1)$ |
|---|---|---|---:|
| $n$ | $n$ | $1$ | 0 |
| $W$ | $31+2^{24}(n-27)/3^{15}$ | $2^{24}/3^{15}$ | 2 |
| $Z$ | $121+2^{18}(n-27)/3^{10}$ | $2^{18}/3^{10}$ | 5 |
| $V$ | $(3^{13}n+1556563)/2^{18}$ | $3^{13}/2^{18}$ | 6 |
| $U$ | $T^8(n)$ | $3^7/2^8$ | 7 |

For each point $x$ the limiting $P(x)/P(n)$ is $s^2/3^{v_3(2x+1)}$.
The limiting $R_*(x)/R_*(n)$ is $3s^2$ except at $n$ itself.

### Consequence for mixed steps and cycles

Let $F(x)=f(x,P(x),R_*(x))$ for **any** function into a totally ordered
set which is nondecreasing in each coordinate. This includes fixed
lexicographic orders and nondecreasing nonlinear combinations. On the
same successful starts, $F$ attains its minimum over $\mathcal A$ at
one of $n,V,U$. Indeed every point is dominated by a Pareto minimum,
by taking a minimal point in its finite lower box. Write $v$ for one
such minimizer. It has an ordinary path to $T^B(n)$ of length

$$
                D_n=B,\qquad D_V=B-18,\qquad D_U=B-8.
$$

Thus $v$ has no ordinary lower-$F$ merger by forward date $B-18$.
The choice of $v$ may depend on $f$ and $n$. The same three-point
set works for every $f$.

More generally take any chain $v_0=v, v_1,\ldots,v_t$ of ordinary
mergers $T^{a_i}(v_{i-1})=T^{b_i}(v_i)$ for $1\le i\le t$.
If $F(v_t)<F(v)$, then necessarily

$$
  \max_{1\le i\le t}\left(\sum_{j=1}^i a_j-\sum_{j=1}^{i-1}b_j\right)
                      >D_v\ge B-18.                           \tag{1}
$$

Indeed as long as this inequality fails through step $i$, the next
merger takes place on or before the known path to the common endpoint,
and $v_i$ reaches it in $D_v+\sum_{j=1}^i(b_j-a_j)$ steps. This follows
by induction and keeps every visited source in $\mathcal A$. The bound
charges the largest forward displacement in the chain. Repeatedly
walking an edge in both directions gives no cumulative progress in (1).

In particular an exact greedy cycle occurs. Taking the $P$-minimum
from $n$ with any forward budget from 8 to $B$ always returns $U$.
Taking the size minimum from $U$ with any budget from 0 to $B-8$
always returns $n$. The first minimum is unique because $P$ is
injective, as seen by recovering $v_3(2x+1)$ from $v_3(P(x))$ and then
recovering $2x+1$. The reverse step also strictly reduces $R_*$. Thus
each individual step has a strict improvement, but their composition
returns immediately to its start. A policy which chooses a different
step need not cycle.

For a matching upper order, use the suffix family of
[TwentySeven](TwentySeven.md) with $B=19+30l$ and
$C=B+3\lceil l/12\rceil$. The point $T^C(n)=o(n)$ is lower in **all
three** coordinates than any of $n,V,U$ for large $l$. Hence, when $f$
is strict on simultaneous strict improvements, the least ordinary
forward clock for the selected $v$ lies in $(B-18,C]$. The ratio of
the upper to lower bound tends to $121/120$. One may again take
$l=\lfloor(\log_2 X)/10000\rfloor$. This gives order $\log v$ on
actual positive starts, with bounded initial ternary depths, ordinary
odd runs of length at most nine, and unboundedly many active mode
changes before repayment. The first 23 departures from $V$ are
`11111111011011011010000`, then the trajectory agrees with the one
from $n$ at date 41.

The one-edit statement concerns the specified forward paths from $n$.
It does not permit a fresh edit from each new donor in (1), or infer
ordinary convergence from equality with an edited endpoint.

## 2. Verification that the five points occur

Write $S(x)=x/2$ on even $x$ and $(3x-D)/2$ on odd $x$, the magnitude
map on signed rationals $-x/D$. Signed paths are used to compute
identities, with physical realization checked separately. For the
ordinary middle point write $Q=1415743195$. Then

$$
 3^{13}M-2^{18}Q=1556563D,\qquad S^{23}(Q)=S^{41}(M).
$$

The two signed paths have 15 and 28 odd departures respectively, so
$T^{23}(V)=T^{41}(n)$ by the affine identities. Indeed $V$ is integral
by $2^B\mid Dn+M$, and the positive terminal is integral. Any first
incorrect branch on $V$ would introduce a dyadic denominator which
could never disappear. This proves physical realization. The ordinary
point $U$ follows immediately from the initial eight slots.

The extra points use just the edit at departure nine. With
$Y^+=T(9T^8(n)+4)$, one has

$$
              T^{13}(16n+13)=Y^+,\qquad
              T^{20}(W)=T^{14}(Z)=16n+13.
$$

For the first identity the signed numerator $16M-13D=3956515729$
reaches the same endpoint in 13 steps as the nine-step edited path
from $M$, with equal multiplication counts. For the other two, the
literal paths from 31 and 121 reach $16\cdot27+13$ in 20 and 14 steps
with 15 and 10 odd inputs respectively. These identities lift by the
same affine and terminal-integrality argument using $3^A\mid n-27$.
All of these finite calculations are in [check_pareto.py](check_pareto.py).

## 3. Why only a finite list can improve the frontier

Apply [TwentySeven](TwentySeven.md), keeping its notation. Except for
the fraction estimated there, every donor in $\mathcal A^+$ is at
least $n$ in ordinary size and at least $R_*(n)$ in moving rank. Thus
only $P(m)<P(n)$ can add a point to either frontier. We bound this
extra event outside a finite affine list, without assuming the independence
of rank values.

The same removal of comparison clocks $L\ge T_*$ works for $P$ alone.
For $m>100X^{1.006}$ write $2m+1=3^i u$ and use
$u<5X3^{-i/2}$ and $3^{i/2}>2m/(5X)$ to count $O(X^{0.994})$
possible large donors as in [Rank](Rank.md). The candidate count for
rounding errors is also unchanged up to constants. For the remaining
clocks, let $q$ be comparison odds minus forward multiplications,
$\alpha=2^{L-B}3^{-q}$. We again have $m\ge(1-o(1))\alpha n$ and
$m\to\infty$ uniformly. Since $v_3(2n+1)=0$, a necessary condition is

$$
             3^{v_3(2m+1)}>(99/100)\alpha^2.                  \tag{2}
$$

### Nonpositive $q$

As in Section 3 of [TwentySeven](TwentySeven.md), let $d=-q$,
$E=L-B$, $e=\max(0,-E)$, $\alpha=2^E3^d$. The signed donor numerator
$Q$ has grade $19E+30d\ge0$, $D<Q\le M2^{(19E+30d)/19}\le M\alpha$.
We have $m=x+\alpha(n-27)$ with
$x=\alpha(27+M/D)-Q/D$, $27\alpha\le x<31\alpha$ and $2^ex$ integral.
Write $i$ for the smallest integer $i\ge0$ with $3^i>(99/100)\alpha^2$.
Then

$$
           D(2m+1)=2\alpha(Dn+M)+D-2Q.
$$

The first term has valuation $d+1$. If $i\le d+1$, then
$3^i\le2Q-D<8D\alpha$. Otherwise $v_3(2Q-D)=d+1$, which implies
$2^e\le3D$.

For $i\le A+d$ the congruence $3^i\mid 2x+1$ is necessary. In the
second case above, $3^i\le2^e(2x+1)\le63\alpha 2^e$. Thus in both
cases $\alpha<220D$, which forces $d<6000$ since
$\alpha\ge(3/2^{30/19})^d$. Enumerate every such $d,E$ and test

$$
 Q\equiv\alpha M\pmod D,\qquad
 Q\equiv\alpha(27D+M)+D/2\pmod{3^i}.
$$

The enumeration uses the grade and magnitude constraints, including
actual signed paths to their anchors. It makes 97277 parameter checks,
finds 51 distinct candidate pairs of signed numerator and grade, and
keeps 110 formulas including repetitions of a signed numerator at
different scales.

For $i>A+d$ we have $3^{A+d}\mid 2x+1$, so
$3^{A+d}\le63\alpha 2^e$. This requires $E\ge0$ and
$2^E\ge3^A/63$. Using the same CRT with $A+d$ in place of $i$ leaves
at most $4\alpha/3^{A+d}+1$ candidates per $d,E$. Each fixes one
residue of $(n-27)/3^A$ modulo $3^{i-A-d}$ and thus costs at most
$3^{A+d}/((99/100)\alpha^2)$ before rounding. Their product is at
most $68/\alpha$. Summing over $d\ge0$ and $2^E\ge3^A/63$ gives
less than $13000\cdot3^{-A}<1/10000$.

### Positive $q$

Use (9) and (10) of [TwentySeven](TwentySeven.md). The substituted
marker is odd, $z_*=27\cdot2^E+H$ with $H=(2^E M-Q)/D\ge0$,
$Q>D$ odd of grade $19E$ and $z_*<31\cdot2^E$. The positive
substituted donor $x$ reaches it in $J$ steps with $s=\min(q,A)$
odd departures. Put $\beta=2^{E+J}/3^s$. Then $1<x<31\beta$ and
$(s,x)$ uniquely determines the formula across all forward choices.

When $q<A$ we have $\beta=\alpha$ and $m=x+\alpha(n-27)$. If
$3^{A-q}\nmid2x+1$, then (2) requires
$2x+1\ge3^{v_3(2x+1)}>(99/100)(x/31)^2$, hence $x<2048$.
Literal iteration to 1 for all these $x$, testing each eligible odd
marker and (2), gives seven candidate grade pairs and four retained
formulas.

As in [TwentySeven](TwentySeven.md), remaining cases require
$x>W_0=2^{22}$ since all smaller starts visit 1 within 222 odds.
For $q<A$ the cost is bounded by (10) of [Five](Five.md) with
prefactor $31^2/(99/100)$ in place of $3\cdot81/8$. This uses
$3^{A-q}\mid2x+1$ and the unique formula per $(q,x)$. It is at most
$27000/W_0$. For $q\ge A$, any remaining inverse word with length $t$
and odd count $d$ costs at most

$$
      \min\{(100/99)3^d/(\beta^2 4^t),\ 3^{-d}\}.
$$

The final block sum of [TwentySeven](TwentySeven.md) applies unchanged
since $100/99<21/20$. Thus this part costs at most
$22000\cdot18/W_0$. With the previous estimates and the actual
bounds from [TwentySeven](TwentySeven.md), the total main cost is below

$$
 \frac2{10000}+\frac{3700+27000+2\cdot22000\cdot18}{2^{22}}<1/5.
$$

The rounding and long-history terms total $o(1)$.

## 4. Exact comparisons on the finite list

Every retained formula has the form $m=x+s(n-27)$, where the slope
$s$ is $\alpha$ from the respective case. The checker uses exact
rational arithmetic. It computes $h=v_3(2x+1)$ and $t_a=v_3(g_a x+c_a)$
for $0\le a\le\max(2,h)$. Each value is strictly below $300-q$, so
these valuations agree with the corresponding ones at every physical
$m$ in the class. For $a>\max(2,h)$ the valuation is $h$, by
$g_a m+c_a=3^a(m+1)-2^a(2m+1)$. Those larger indices do not improve
the minimum: the absolute linear form is increasing from index 2
onwards and the component at $\max(2,h)$ has valuation at least $h$.
Thus the limiting triples relative to $n$ are exactly

$$
           \left(s,\ s^2/3^h,\ 27s^2\min_a g_a^2/3^{t_a}\right).
$$

The ordinary set uses only candidates reaching the same signed anchor
as $M$, since the peeled signed path reaches an ordinary forward point
of $M$. This leaves 76 formulas. For the one-edit union we allow all
114. These are upper lists and no assumption is made that every entry
is physical. In each list every entry outside the displayed frontier
is **strictly** larger in all three limiting coordinates than some
displayed point. Within each frontier, the strict orders in Section 1
are checked. All comparisons persist for large $X$ by finiteness, and
Section 2 supplies physical paths for every required point. This
proves both exact frontiers.

## Replay and scope

Run `python -B check_twentyseven.py` and `python -B check_pareto.py`.
The latter checks the additional residue enumeration, positive paths,
limiting orders, and physical identities. These finite checks are used
with the counting arguments above. The result restricts a broad class
of possible ranks and mixed strategies on a specific ordinary family.
It does not exclude an adaptive unbounded search or settle convergence.
