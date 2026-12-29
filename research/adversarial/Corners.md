# The same inverse paths solve every pair of time budgets

**Explore · PROPOSED.** One clock counts odd steps. The other
counts all shortcut steps. Among incoming paths we seek a small
multiplicative part of the terminal value. We show that the
**entire Pareto frontier** for the two clocks and this objective
consists of the odd-depth winners. We then isolate the contribution
made when two consecutive winners belong to different branches.
In particular one product detects exactly these changes in a
permanent sequence, leaving an explicit case if it vanishes.

The finite proof is elementary. The limit calculation uses
[Incoming][inc] and [Product][prod]. Important precedents include
[Align][align] for testing losses by clock alignment, [Clock][cl]
for exact shortcut optimization and [Winner pairs][wp] for
the finite algorithm and adjacent odd-depth rule.

## 1. Three simultaneous inequalities

All vertices here are **positive odd units** ($3\nmid x$). Write
$$
 g(x)=v_2(3x+1),\quad Sx=(3x+1)/2^{g(x)},\quad
 T_j(x)=\sum_{i<j}g(S^i x),\qquad
 p_j(x)=3^j 2^{-T_j(x)} x .
$$
Fix any terminal $v$. A candidate is any $(x,j)$ with $S^j x=v$.
Minimize $p_j(x)$, its time $T_j(x)$ and j simultaneously. Let
$X_j$ minimize $p_j(x)$ at exact j and write $a_j=T_j(X_j)$,
$m_j=p_j(X_j)$, so $(X_0,a_0,m_0)=(v,0,v)$.

**Proposition.** Every candidate of depth n and time t is dominated
by one of these winners. More precisely take the **least**
$j\ge0$ with $m_j\le p_n(x)$. Then
$$
           j\le n,\qquad a_j\le t,\qquad m_j\le p_n(x).            \tag{1}
$$
Either $(x,n)=(X_j,j)$, or both the time and price inequalities
are strict. In the second case write $d=n-j,\ r=t-a_j$. Then
$$
            r\ge2,\qquad
      0< 3^d x-2^r X_j < 2^r/3 .                                 \tag{2}
$$
Thus one can recover $X_j$ by dropping r low bits of $3^d x$.
The subtracted remainder is odd and if $d>0$ prime to three.
At $r=2$ it must equal one.

To prove this, first note existence by induction. At a last edge
of gap g into v the predecessor must be $(2^g v-1)/3$, and
admissible gaps exist among 1 through 4 by reducing modulo 9.
The intercept $v-p_j(x)$ from this choice is at most
$2^{-g}(3/2)^{j-1}$ times an absolute constant, by composing
the odd maps with their gains at most $3/2$. Some positive
intercept is available for $j>0$, so the best is attained among
finitely many last edges, using induction for the rest. At any
fixed depth oddness gives uniqueness. Across all depths equality
of prices forces equality of the two clocks by taking valuations
at 2 and 3, and then the launch is the same.

Prepending a legal return to $X_{j-1}$ strictly improves its price.
Deleting the first return of $X_j$ shows that
$$
                 0<m_{j-1}-m_j\le3^{j-1}2^{-a_j}.               \tag{3}
$$
In particular none of the displayed winners can be dominated by
another. Now $j\le n$ is automatic. For $j=0$ only the empty
path qualifies by positivity of the intercept. Otherwise
$$
       0\le p_n(x)-m_j < m_{j-1}-m_j\le 3^{j-1}2^{-a_j}.
$$
If $t\le a_j$ the difference is an integral multiple of
$3^j2^{-a_j}$, forcing equality. For $t>a_j$ clearing denominators
gives (2), including the lower bound on r.

As a result, for **any downward closed set** of clock pairs,
minimization over its admissible candidates reduces to selecting
the largest j with $(j,a_j)$ allowed, provided such a maximum
exists. This includes arbitrary simultaneous budgets, and weighted
time with nonnegative weights. For exact shortcut time t and
arbitrary odd count, allow initial even steps. The odd launch
of a path to v can be padded by doubling it to use any larger
budget, preserving its price. So this rule also recovers the
shortcut winners of [Clock][cl].

The same inequalities apply to a fixed launch on any infinite
trajectory when comparison is allowed after any common suffix.
For clarity, the finite budgets above concern one fixed endpoint.
We give the precise permanent interpretation below.

## 2. A mixed increment that sees a change of branch

Use natural logs. Set
$$
 b_n=\log(v/m_n),\quad L_n=b_n-b_{n-1},\quad
 \alpha(x)=\log(1+1/(3x)).
$$
For nonnegative budgets $n,t$ let $G(n,t)$ be the maximum
$\log(v/p_j(x))$ over candidates with $j\le n$ and $T_j(x)\le t$.
The empty candidate is allowed. At positive budgets define
$$
 C(n,t)=G(n,t)-\max\{G(n-1,t),\,G(n,t-1)\}.
$$
So a positive contribution requires both constraints to matter.
By (1), each row n has **exactly one positive entry**, at
$t=a_n$. Write $C_n$ for that entry. Put
$$
      R_n=\min\{d\in[1,n]:a_{n-d}\le a_n\}.
$$
This exists since $a_0=0$. Both before and after decreasing the
second budget, one can optimize simply by scanning the winning
times. In particular
$$
        C_n=b_n-b_{n-R_n}=\sum_{j=n-R_n+1}^{n}L_j .              \tag{4}
$$
Indeed the only winner with depth n is no longer affordable
after reducing t. The largest depth still affordable with time
$a_n$ is $n-R_n$ after reducing n. The latter option realizes
the maximum of the two smaller-budget values.

Deleting the first odd return of $X_n$ gives a candidate of
smaller depth and time. Its log gain is $b_n-\alpha(X_n)$
by multiplication of the step gains. Hence
$$
  \begin{array}{ll}
   C_n=L_n=\alpha(X_n) & \text{if } SX_n=X_{n-1},\\
   L_n<C_n<\alpha(X_n)& \text{if } SX_n\ne X_{n-1}.
  \end{array}                                                    \tag{5}
$$
For the second row we must have $a_n<a_{n-1}$, since otherwise
$2^{a_n-a_{n-1}} X_{n-1}-3X_n$ would be a positive integer at
most one by (3), forcing equality with the deleted path.
Then $R_n>1$ and (4) gives $C_n>L_n$. Equality with $\alpha(X_n)$
would force the price of the deleted path to coincide with
$m_{n-R_n}$ at a different depth, impossible by the unit condition.
The first row follows directly from deletion, which gives $R_n=1$.

The integer intervals $(n-R_n,n]$ are nested or disjoint. Indeed
if $n-R_n<j<n$, then $a_j>a_n$, so $a_{n-R_n}<a_j$ and
$j-R_j\ge n-R_n$. Formula (4) counts every $L_j$ once plus
one extra copy for each larger interval containing j.
There is a short check on each such interval. Write
$s=a_n-a_{n-R_n}$. Then
$$
            0<2^s X_{n-R_n}-3^{R_n} X_n\le 3^{R_n-1},           \tag{6}
$$
with strict upper inequality at a change of branch. This is (5)
after exponentiation. Also $0\le s\le4$ since the step from
$a_{n-R_n}$ to $a_{n-R_n+1}$ increases by at most four.
For that last fact use (3) and the price improvement obtained
by prepending the least available unit gap.

For example the switch at terminal 19 in [Incoming][inc] has
$X_4=59$, $a_4=8$, $X_3=709$, $a_3=10$. Here the shorter
affordable depth is $2$, with $X_2=133$ and $a_2=6$. Thus
$C_4=L_4+L_3$ and $4\cdot133-9\cdot59=1$. The best path at
depth four is a different branch from the path at depth three.

## 3. The limiting change of branch, including on a cycle

We use the following statements from [Incoming §§3–4][inc] and
[Product §§2–3][prod]. Partition all positive odd units by
eventual meeting under S. Within each component further partition
by equal-depth meeting. These phases are indexed so S advances
the phase by one, by all integers on an escape and cyclically
on a cycle. In each phase i there is a unique permanent winner
$z_i$: for every fixed x of that phase,
$X_n(S^n x)=z_i$ for all sufficiently large n, and $z_i$ wins
at all depths from itself. Also for the set $I_n$ of odd units
below $2\cdot3^{n+1}$ we have, uniformly in n,
$$
        \sum_{v\in I_n:\,X_n(v)\ge K}1/X_n(v)\ll K^{-\epsilon}   \tag{7}
$$
for an absolute $\epsilon>0$. One may enlarge a period by a
fixed number of periods here using the packing proof in
[Incoming][inc]. Only large n matter.

Extend periodic lists to all integer i. Introduce a second
clock $t_i$ for the permanent winners, choosing $t_0$ freely.
For each fixed $d\ge0$ the differences are
$$
       t_{i+d}-t_i=T_n(z_i)-T_{n-d}(z_{i+d})\qquad(n\gg_{i,d}1).
                                                                    \tag{8}
$$
Indeed the two paths have the same endpoint there by the phase
convention, so the difference stabilizes and is additive.
Increasing i by a cycle period adds the full halving count.

For a finite terminal $S^n z_i$, write the successive winners
from depth n towards depth zero. For every fixed d the first
$d+1$ winners eventually read $z_i,\ldots,z_{i+d}$. This follows
by applying eventual optimality to $S^h z_i$ for $0\le h\le d$.
In particular
$$
   \ell_i=\lim_n L_n(S^n z_i)
       =\log\frac{2^{t_{i+1}-t_i}z_{i+1}}{3z_i}>0
$$
with eventual equality. The one-step ratio comes from the
two finite prices. Positivity also follows there, since the
prices are then in a fixed ratio strictly greater than one.

For each i set
$$
         R_i^*=\min\{d\ge1:t_{i+d}\ge t_i\}.
$$
This minimum exists even for escapes. Indeed the positive
finite increments through $R_n$ in (4) have sum at most
$\alpha(z_i)$. A more direct proof of finite recovery, also
giving a bound by a particular comparison, follows.

Apply (1) at terminal $S^n z_i$ to the deleted candidate
$S z_i$ of depth $n-1$. It is dominated by depth $n-d$ for
some $1\le d\le n$, with clock at most $T_n(z_i)-g(z_i)$.
On a cycle we already have recovery within a period.
On an escape these d are bounded for all large n. To see this
write
$$
 U(x)=\prod_{k\ge0}(1+1/(3S^k x))^{-1}.
$$
By [Incoming §4][inc] this product is positive and tends
uniformly to one as the phase tends to $+\infty$.
At a fixed common terminal the ratio of finite prices is the
ratio of the two U values, by cancellation of the common tail.
Thus the dominating launch has $U\le U(S z_i)<1$, bounding d
by its phase $i+d$. Passing to a constant d on a subsequence
and applying (8) proves recovery. The same argument starting
from any fixed unit x proves the permanent analogue of (1)
on an escape. On a cycle the bound on d follows instead because
the strictly positive $\ell_i$ are periodic and the sum of
any fixed number of initial increments through that d is
bounded by the finite log gain lost to the candidate. In detail,
at endpoint $S^n x$ the ratio $p_n(x)/m_n$ stabilizes at a
finite constant by the common tail with $z_i$. For the dominant
depth $n-d$ we have $m_{n-d}/m_n\le p_n(x)/m_n$, whereas for
any fixed $D\le d$ the ratio $m_{n-D}/m_n$ eventually equals
$\exp(\sum_{j=i}^{i+D-1}\ell_j)$. Take D larger than this bound
permits. Thus (2) also persists for fixed nonwinning odd units,
with clock differences read at a sufficiently late common arrival.

By (4), (8), for each permanent launch the corner with the full
clock eventually satisfies
$$
       C_n(S^n z_i)= c_i:=\sum_{j=i}^{i+R_i^*-1}\ell_j .          \tag{9}
$$
Here $C_n(v)$ still means the unique positive entry at terminal v.
In particular both inequalities in (5) stay strict for
$S z_i\ne z_{i+1}$, and otherwise both remain equalities.

## 4. A switch needs one more increment beyond recovery

There is a strengthening of the second line of (5).
Suppose $SX_n\ne X_{n-1}$ and put $j=n-R_n$. Then
$$
                j\ge1,\qquad C_n+L_j<\alpha(X_n).                \tag{10}
$$
In particular a switch cannot be made to balance just by paying
back all the log increments through the first affordable depth.

Apply (1) to $y=SX_n$ of depth $n-1$ and time $a_n-g(X_n)$.
Its dominant depth l satisfies $l\le j$, and $l<n-1$ so (2)
applies. If $l=j$, write $r=a_n-g(X_n)-a_j\ge2$. Then
$$
             4\ge a_{j+1}-a_j> a_n-a_j=r+g(X_n)\ge3 .
$$
This forces $g(X_n)=1$, $r=2$ and $a_{j+1}-a_j=4$.
By (2), $3^{n-1-j} y-4X_j=1$, hence $X_j\equiv2\bmod3$.
But an increase of four requires $16X_j=3X_{j+1}+1$,
so $X_j\equiv1\bmod3$. The contradiction gives $l<j$.
Thus $p_{n-1}(y)>m_l\ge m_{j-1}$ by strict dominance.
Divide by $m_n$ and take logs. This proves (10) and gives
$\alpha(z_i)-c_i>\ell_{i+R_i^*}$ at every permanent change
by eventual equality.

## 5. Two finite tests for the same obstruction

Define the two log sums
$$
 D_n^-=\sum_{v\in I_n}(C_n(v)-L_n(v)),\qquad
 D_n^+=\sum_{v\in I_n}\big(\alpha(X_n(v))-C_n(v)\big).
$$
Their exponentials are finite rational products. Then
$$
 \boxed{\quad
   \lim_n D_n^-=\sum_{C,i}(c_i-\ell_i),\qquad
   \lim_n D_n^+=\sum_{C,i}(\alpha(z_i)-c_i).
 \quad}                                                        \tag{11}
$$
Count each phase once, using just one period in a cyclic
component. Both sums converge and vanish simultaneously.
They vanish exactly when the permanent winners in **every**
component form a single genuine forward sequence
$S z_i=z_{i+1}$ throughout. No lower bound on the frequency of
a change is needed. Even one change on one component gives
strictly positive limits in both tests.

For proof, index each finite sum by winning launch x, which
determines $v=S^n x$. Every fixed x has $S^n x\in I_n$ eventually
by $Sx+1\le3(x+1)/2$. Nonpermanent launches eventually disappear,
and for the permanent launches we just proved eventual equality
of the individual summands with those in (11). The tail in
launch coordinates tends to zero uniformly by (5), (7) and
$\alpha(x)\le1/(3x)$. This proves (11), also in sum norm
over launches. Apply the two alternatives of (5).

If the limits vanish, every positive cycle must consist of its
own winners. Indeed its winners would themselves be periodic,
and the only cycle in a component is the original one.
Moreover on every cycle and on a bilateral escaping path of
winners, each point is the **smallest unit predecessor of
the next**, by the one-step optimization. In the escaping case
all these winners in both directions are actual ordinary
positive integers. A one-sided sequence starting at the
minimum of the component need not have this property.

Nothing here establishes that either limit is zero or that
the remaining bilateral paths are impossible. In particular
a finite-depth switch like the one at 19 does not certify a
permanent switch. The contributions in (11) concern only
permanent ones. The earlier product [Product][prod] continues
to test even the components without a change of branch.

[inc]: https://github.com/GettysburgResearch/collatz/blob/4968953493a9005fb31779d90ebee0fc37fb428e/research/complexity-20261220/incoming/README.md
[prod]: https://github.com/GettysburgResearch/collatz/blob/4968953493a9005fb31779d90ebee0fc37fb428e/research/complexity-20261220/incoming/PRODUCT.md
[align]: https://github.com/GettysburgResearch/collatz/blob/150564fee99fca764a1538c7a1e6e317a55b7e44/research/tate-20261220/winners/ALIGN.md
[cl]: https://github.com/GettysburgResearch/collatz/blob/150564fee99fca764a1538c7a1e6e317a55b7e44/research/tate-20261220/synchronous/CLOCK.md
[wp]: https://github.com/GettysburgResearch/collatz/blob/6b8d021a5ec5bffb2701875ada34fcc8c18452c2/research/inverse-circuits-20261220/Collatz-Winner-Pairs.md

## Replay

[check_corners.py](check_corners.py) compares all inverse paths
up to time 28 for depths up to 7 on 100 odd unit targets. It
checks both budget constraints, the recovery intervals and (10).
[Corners.lean](Corners.lean) checks the integer spacing argument
from the strict scaled inequalities and the residue contradiction
in §4 in Lean 4.24 with Std. It does not formalize selection
of the winners, the Collatz trajectories or the limit passage.
