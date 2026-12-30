# A product of two gaps bounds three surviving classes

**Explore · PROPOSED.** This concerns **complete binary residue
tables**. Take the shortcut $T(2u)=u$, $T(2u+1)=3u+2$. A finite list
of arms starts at
$$
                   x_i=3^{a_i}X+b_i,\qquad G_i(0)=a_i,
$$
where $a_i\ge0$ and $b_i$ are integers, with a common fair binary tape
X. At date t, reveal the next low bit e of the tape and replace it by
the unread tape. An arm currently at grade g and intercept b becomes
the arm of grade $g+\epsilon$ and intercept $T(3^g e+b)$, where
$\epsilon=(3^g e+b)\bmod2$. Two arms fuse when both grade and
intercept agree. They stay fused. Through any fixed date this is a
calculation modulo a power of two.

For any three fixed arms, let $P(n)$ be the probability of three
distinct classes at date n. We obtain
$$
                            P(n)=O(1/n).                            \tag{1}
$$
The constant can depend on the three starting arms. The same estimate
for at least three classes in a fixed finite list follows by a union
bound. Compare the $o(n^{-1/2})$ conclusion of [PR 250, Ties §4][T].
The proof here uses the product of the two adjacent grade gaps. We
include the binary pair estimates used below, taking the tie estimates
in Ties §2 as the starting idea. The sharp two-arm hitting constant
and a Brownian limit are unnecessary here.

## 1. Pair bookkeeping

At any date, write a pair of states in increasing grade order as
$x,3^h x+D$, with $h\ge0$. Put $V=|D|/3^h$. Let $\sigma$ be the
fusion date, $\tau$ the first grade tie, and let N count all dates
strictly before fusion at which grades are tied. Absolute constants
suffice in the following estimates:
$$
 \Pr(\sigma>n)\ll (1+h+\sqrt V)/\sqrt n,\qquad
 \mathbb E N^2\ll 1+\sqrt V .                                    \tag{2}
$$
For fixed initial data all moments of N are finite. Also, writing
$W(t)$ for the difference of the grades in their original order,
$$
  h\le H:=\lim_t\mathbb E|W(t)|
       \le h+C\big(1+\sqrt{\log(2+|b_1|+|b_2|)}\big).           \tag{3}
$$

**Until a tie.** Before a grade tie, the positive gap j either holds
or jumps by a fresh fair sign. Whether it jumps is known before the
current bit, since both parity functions depend on e with odd
coefficient. The probability of holding for at least l steps on a
visit to j is at most $2^{-\max(0,l-v_2(3^j-1))}$. Indeed equal
parities for l steps are equivalent to initial states agreeing modulo
$2^l$, by the parity bijection. Apply this to the affine difference
$(3^j-1)x+D$ with x uniform modulo $2^l$. Thus the mean duration on
a visit, including the jump, is at most $2+v_2(3^j-1)$. The valuation
is 1 for odd j and $2+v_2(j)$ for even j, by factoring differences
of squares.

The embedded walk before hitting zero has expected visits to j at
most $2\min(h,j)$. Starting below j, the chance to reach it is $h/j$
by stopping the walk on the finite interval. Each visit has at least
$1/(2j)$ chance to hit zero before returning by going down first.
Stopping at zero or $M>h$, the expected elapsed time is $O(hM)$ by
summing over $j<M$, since the valuations have bounded average. The
upper exit has probability $h/M$. Taking $M=\lceil\sqrt n\rceil$
when this exceeds h gives $\Pr(\tau>n)\ll h/\sqrt n$, with the
other case immediate. In particular ties occur almost surely.

Write $Z=D/3^j$ before the tie. With lower and upper parities a,b
and $j'=j+b-a$,
$$
                Z'=3^a Z/2+b/(2\cdot3^{j'})-a/2 .
$$
Choose $\chi=(1+\sqrt3)/(2\sqrt2)<\rho<1$.
Conditionally on the past,
$$
     \mathbb E[\rho^{j'}\sqrt{|Z'|}]
       \le (\chi/\rho)\rho^j\sqrt{|Z|}+\rho^{j-1}.
$$
The sum before the tie of the last terms has bounded expectation by
$\sum_{j\ge1}2j(2+v_2(3^j-1))\rho^{j-1}<\infty$. Stopping first
at a bounded time and then using Fatou gives
$$
                          \mathbb E\sqrt{|D_\tau|}\le\sqrt V+C.     \tag{4}
$$

**Successive ties.** At a tie use the nonnegative integer absolute
displacement d. Zero means fusion. If $d>0$ is even, the next tie
is immediate with displacement $d/2$ or $3d/2$, equally likely.
If d is odd, the first step creates gap one with absolute normalized
displacement at most $d/2+1/6$. Hence at the next tie, by (4),
$$
                       \mathbb E\sqrt{d'}\le\chi\sqrt d+C.          \tag{5}
$$
From any fixed finite set of positive displacements a fixed number
of bits gives a uniformly positive chance of fusion. For even d take
the smaller state even. For odd d take the smaller state even to
produce $y=3x+(3d+1)/2$, with x now the lower grade. While the offset
is even take x even, halving the offset. At odd offset take x odd.
The new tie has displacement at most $(3d-1)/4$. Repeating reaches
zero, and each bit can indeed be selected.

Here are details on moment control. With $L(d)=1+\sqrt d$, choose
a finite interval $[0,d_0]$ so that outside it (5) gives
$\mathbb E L(d')\le\lambda L(d)$ for some $\lambda<1$. The number
J of tie transitions before returning to this interval has
$\Pr(J>j)\le\lambda^j L(d)$ by induction. From inside the interval
try a fixed number k of tie transitions with success probability at
least $\epsilon>0$ as above, keeping zero absorbing. At trial end
the expected L is uniformly bounded by (5). Upon failure the time
to begin the next trial is k plus a return time, with an exponential
tail uniform over the finite starting set. For some $r>1$ the
expectation of $r^{k+J}$ times the failure indicator is bounded by
$1-\epsilon/2$ uniformly. This follows by continuity at $r=1$, taking
$r\lambda<1$. Summing over the possible first successful trials gives
a uniform exponential moment of the remaining tie count from inside
the interval. Including the initial return and (4) gives
$\mathbb E r^N\ll1+\sqrt V$, decreasing r if needed. This proves the
second assertion of (2) and the fixed-data moment statement.

Every tie transition has conditional duration, truncated at n, of
expectation $O(\sqrt n)$ by the first hitting bound from gap one.
The initial duration has truncated expectation $O(h\sqrt n)$.
Summing these expected costs through fusion and dividing by n proves
the first assertion of (2).

**Grade distance.** The process W is a martingale. Its expected
absolute value increases by at most the probability of an unfused
tie on the current date, since off ties its sign cannot strictly
reverse in one step. Thus $h\le H\le h+C(1+\sqrt V)$ by (2).

For a better bound evolve two auxiliary real numbers $R_i$ from
$b_i$ by $R_i'=(3^{\epsilon_i}R_i+\epsilon_i)/2$ on the sampled
parities. At every date $V\le |R_1|+|R_2|$: the common term
proportional to the initial input cancels in the normalized
difference. For $0<p<1$ each marginal has
$$
 \mathbb E(|R_i'|^p\mid\text{past})
                \le\frac{1+3^p}{2^{p+1}}|R_i|^p+1               \tag{6}
$$
with coefficient below one by strict concavity. Burn
$l=\lceil C_0\log(2+|b_1|+|b_2|)\rceil$ steps with $C_0$ large.
Then $\mathbb E\sqrt{V_l}=O(1)$ by (6). The expected absolute gap
is at most $h+\sqrt l$ by bounded martingale increments. Restarting
the preceding bound gives (3).

## 2. The product drift

For three arms sort the grades $g_1\le g_2\le g_3$ at each date
and define
$$
              A=g_2-g_1,\quad B=g_3-g_2,\quad Z=AB .
$$
When both gaps are positive the old order remains usable after the
step, allowing ties. The expectation of each increment is zero
conditionally. Their product is nonpositive pointwise, since
$(\epsilon_2-\epsilon_1)(\epsilon_3-\epsilon_2)\le0$ for bits.
Consequently $\mathbb E(Z'\mid\text{past})\le Z$.
If there is a tie, $Z'$ is bounded by one plus the old range of
grades. It is zero if any two arms have already fused.

Write $M_n=\max_{i,j,t\le n}|G_i(t)-G_j(t)|$ and let $N_*$ sum
the three unfused tie counts. Constants may now depend on the
starting triple. For every pair, bounded increments which stop
at fusion give
$$
 \mathbb E W(n)^2\le W(0)^2+\sum_{j<n}\Pr(\sigma>j)=O(\sqrt{1+n}).
$$
The martingale $L^2$ maximal inequality and (2) give
$\mathbb E M_n^2=O(\sqrt{1+n})$ and $\mathbb E N_*^2=O(1)$.
Hence the drift bound first gives
$$
          \mathbb E Z_n\le Z_0+\mathbb E[(1+M_n)N_*]
                                  =O((1+n)^{1/4}).                \tag{7}
$$

Let $E_n$ be the event of three distinct classes at n. Restart there
on the adjacent pair with the smaller grade gap. Write
$L_n=1+\sum_i\sqrt{|R_i(n)|}$. By (2) and $\min(A,B)\le\sqrt Z$,
$$
 P(2n)\ll n^{-1/2}
           \left(\sqrt{P(n)\mathbb E Z_n}
                       +\mathbb E[1_{E_n} L_n]\right).           \tag{8}
$$
The last expectation is $O(P(n)^{1/3})$ by (6) with $p=3/4$ and
Hölder. Inserting $P(n)=O(n^{-1/2})$ from any pair and (7) gives
$P(n)=O(n^{-5/8})$, using monotonicity for odd n.

## 3. Summing the remaining tie costs

On a dyadic block $[n,2n)$ the expected total of the possible
positive drift costs in §2 is at most
$$
                   \mathbb E[1_{E_n}(1+M_{2n})N_*].
$$
Put $M_{2n}\le n^{1/2+1/32}$ and $N_*\le n^{1/32}$ as truncation
thresholds. The retained cost is $O(n^{-1/16})$ by the last bound
for $P(n)$. The discarded cost is $O(n^{-2})$, for example by
Cauchy–Schwarz, $M_{2n}=O(n+1)$ deterministically, the exponential
tail of $N_*$, and the bounded-increment martingale tail
$\Pr(M_{2n}>n^{1/2+1/32})\ll n\exp(-c n^{1/16})$ for large n.
The latter follows from the exponential moment bound for each
centered increment in $[-1,1]$ and a union over dates. Thus
$\sup_n\mathbb E Z_n<\infty$ by dyadic summation.

For the last use of (8), improve the displacement term. From
(2), after first burning $l=\lceil C_0\log(2+|R_i|+|R_j|)\rceil$
steps as in §1, we have the conditional bound
$$
 \Pr(\sigma>n\mid\text{current chart})
 \ll\frac{1+h+\sqrt{\log(2+|R_i|+|R_j|)}}{\sqrt n}.              \tag{9}
$$
Here $\sigma$ counts additional steps and the current auxiliary
numbers give the normalized displacement by subtraction. If
$l\ge n/2$ the bound is trivial with an enlarged constant. Otherwise
use (6), the expected gap after the burn, and (2) for the remaining
steps. Consequently $L_n$ in (8) can be replaced by
$1+\sum_i\sqrt{\log(2+|R_i(n)|)}$, bounded in $L^2$ by (6).
Now (8) gives $P(2n)\le C\sqrt{P(n)/n}$. Thus $nP(n)$ is bounded
on dyadic n by induction, since the next term is at most $2C$
times the square root of the previous one. Monotonicity proves (1).

Everything above is about finite shared tape calculations. In
particular the estimate has no assertion about three distinct
components of ordinary positive orbits after their binary input
bits are exhausted.

[T]: https://github.com/GettysburgResearch/collatz/blob/a3f79072713e6dcb5db169632efe0a3376f75fdb/research/tate-20261220/adjacent/TIES.md
