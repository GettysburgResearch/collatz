# How small can the sample window be?

**Proposed written result.** We can shrink the half-width in log
coordinates to **any arbitrarily slowly growing function** for the
sufficient direction of the one-bit test. This uses [CELLS](CELLS.md)
and [ONE_GRADE §1](../renewal/ONE_GRADE.md), with the stated input
from Tao's Proposition 7.3. All logarithms are natural unless marked.

As in [the one-bit test](README.md), use the shortcut map T,
$n$ even, $q_n$ the number of odd departures and $R=(4/3)^{n/2}$.
Sample with probability proportional to $1/x$ on
$$
                 R e^{-B}<x\le R e^B,\qquad q_n(x)=n/2.
$$
Let $P(n,B)$ be the probability that $T^nx$ is odd.
The following statements concern $B\to\infty,\ B\le\sqrt n$.

1. If there is **any** counterexample, then for some $\epsilon>0$
   one has $P(n,B)\ge1/2+\epsilon$ for all sufficiently large B
   throughout this range. The constant and onset need not be
   effective.
2. If there is no counterexample then $P(n,\sqrt n)\to1/2$,
   and the same holds for some $B=o(\sqrt n)$ with $B\to\infty$.
3. In either case $\liminf P(n,B)\ge1/2$. A positive bias in a
   particularly narrow sequence of windows could also come from
   large **finite** delays. Section 4 gives an explicit condition
   on those delays.

For example a proof that the probability is at most $1/2+o(1)$
on a subsequence at $B=\log\log n$ would settle convergence.
Even $B=\log\log\log n$ suffices. For a given sequence
$n\to\infty$ one may choose B after inspecting all its eligible
samples. This does not assert a convergence rate under the
hypothesis that all individual starts terminate.

## 1. The standard pair

Write S and D for the signed and unsigned reciprocal masses in
the sample, multiplied by $\sqrt n$. The sign is
$F(z)=2(z\bmod2)-1$. Then $2P(n,B)-1=S/D$.
The part ending at 1 or 2 has
$$
                 S_0=o(B),\qquad D_0\sim2\phi(0)d_1 B,           \tag{1}
$$
where $d_1>0$ is the logarithmic density reaching one.

In fact the input tends to infinity. It passes 4 at a unique
time $t=n-j$, $j\ge1$. Starting from 4, the first j steps
have $\lfloor(j-1)/2\rfloor$ odd departures, so
$2q_t-t$ is 2 for even j and 1 for odd j.
The output sign is $(-1)^j$. From the uniform product bound
on this simple path, $\log(x/R)=-\nu j+O(1)$ with
$\nu=\tfrac12\log(4/3)$. Thus $1\le j\le B/\nu+O(1)$, with only
$O(1)$ ambiguous values at the upper end.
By [ONE_GRADE (3)](../renewal/ONE_GRADE.md) with the entire
correction interval, each complete j contributes
$2\phi(0)\nu d_1+o(1)$ to the scaled unsigned mass, uniformly
since $t=n-O(\sqrt n)$. This proves (1).

The other inputs are given by [CELLS (6)](CELLS.md) at $J=(-B,B]$.
Keep that notation. By CELLS §4 the early part has signed
mass $o(B)$ and unsigned mass $O(B)$. We study the late part.

## 2. A lower bound uniform in the length of a delay

Fix a root y and $c_*\le U\le1$. For this section take **all**
j in CELLS §1 including the early ones. They form an initial
interval $0\le j<L$. Put
$$
 r_j=r_j(y),\quad v_j=\log(yU)+a r_j-\nu j,\quad
 w_j=2\phi(r_j/\sqrt n),\qquad a=\tfrac12\log3 .
$$
Write
$$
 D_y=\sum_{j<L} w_j\mathbf1_{\{-B<v_j\le B\}},\qquad
 S_y=\sum_{j<L} w_j\mathbf1_{\{-B<v_j\le B\}}(r_{j+1}-r_j).
$$
For all sufficiently large B there is an absolute constant K
with
$$
                 S_y\ \ge\ \frac{\nu}{2a}D_y-K B.                 \tag{2}
$$
The possible endpoint of the admissible interval can be very
late. The bound does not depend on that endpoint.

Let $G(t)=\max(0,\min(2B,t+B))$. Since
$v_{j+1}-v_j=a(r_{j+1}-r_j)-\nu$ has magnitude below one,
$$
  \mathbf1_{\{-B<v_j\le B\}}(v_{j+1}-v_j)
   \ge G(v_{j+1})-G(v_j)-\mathbf1_{\{|v_j+B|\le1\}} .
$$
There is no loss for crossing the upper cutoff by concavity there.
The total variation of the weights on this interval is bounded
by an absolute constant. Indeed $r_j\ge\theta j$ with
$\theta=1/10$, $|r_{j+1}-r_j|=1$ and
$|\phi'(t)|\ll e^{-t^2/4}$. Thus the weighted telescoping
term is at least $-O(B)$.

For the boundary near $-B$ there is a further bound
$$
           \sum_{j<L} w_j\mathbf1_{\{|v_j+B|\le1\}}
                                  \ll D_y/B.                      \tag{3}
$$
Before any repetition, $v_j=\log(U\,T^jy\,U_j(y))$ is bounded
below by $2\log c_*$ by the simple-path product estimate.
This leaves only an extra cycle, since all retained states
are above two. Write p for its period in shortcut steps.
At each phase $j_0$ on the first lap, the sequence
$v_{j_0+lp}=v_{j_0}-l\Delta$ has
$$
  0<\Delta=\sum_{w\ {\rm odd\ on\ lap}}\log(1+1/(3w))\ll1 .
$$
The upper bound follows from reciprocal packing on a simple
list of states, uniformly even for long periods. At the same
phase $r_{j_0+lp}$ increases with l by the positive net excess
of the cycle. Hence the weights are nonincreasing. If any
retained date of this phase lies in the boundary strip, there
are at most $1+2/\Delta$ such dates, and at least a constant
times $B/\Delta$ earlier retained dates at this phase with
$v_j\in[-3B/4,-B/2]$. Here $v_{j_0}\ge2\log c_*$ and B is
sufficiently large. These earlier dates all enter $D_y$.
Comparing weights and summing over phases proves (3).
Combining the estimates gives $a S_y\ge(\nu-O(1/B))D_y-O(B)$,
as claimed.

## 3. A fixed root and then the whole tail

Let $\mathcal Y$ comprise $y\ge3$ satisfying (2) of CELLS
through $i(y)=\lfloor\log_2 y\rfloor$. Then
$$
             \sum_{y\in\mathcal Y}(1+\log y)/y<\infty            \tag{4}
$$
by the binary period estimate of CELLS §3. The late contributions
in CELLS (6) can be replaced by the sums of $S_y,D_y$ over
$\mathcal Y$ integrated against $d\Lambda_y(U)/y$. The replacement
costs $O(1)$ by (4), since at most $i(y)$ early dates were added.
Denote these latter integrated sums by $S_*,D_*$.

For each fixed $y\in\mathcal Y$ either the infinite requirements
$T^j y>2,\ r_j\ge\theta j$ fail at some date, or they hold
forever. In the first case both $S_y,D_y$ are $O_y(1)$.
In the second case, for some absolute $c>0$,
$$
                       \liminf S_y/B\ge c,                       \tag{5}
$$
uniformly in U. To see this on escape, extend the sum to all
j using the Gaussian tail of total size $o(1)$ beyond $10n/11$.
The lower edge is always immaterial for large B by simplicity.
Pair each downward crossing of r to the next upward crossing
as in [the proof of (2)](README.md#2-pair-each-downward-crossing-with-its-return).
The returning up-step occurs at a smaller v and has a greater
weight. The first up-steps from levels $0\le h\le B$ are
unmatched and included for all sufficiently large B, since
$v_j\le\log y+(a-\nu)h$ there and $a-\nu<1$.
Each costs at least $2\phi(1)$ in positive signed mass.

In the eventual extra cycle case let $m'>2\rho-1>0$ be its
mean excess per step and $0<\chi=\nu-a m'<1$, using the
notation of the one-bit test. Then $r_j=m'j+O_y(1)$ and
$v_j=-\chi j+O_y(1)$ uniformly in U. The retained test differs
from $j\le B/\chi$ at $O_y(1)$ dates for large B. The restriction
$j\le10n/11$ is then automatic there. Periodic averaging gives
$S_y=m'D_y+O_y(1)$ by the bounded variation of the weights, and
the first $\lfloor B\rfloor$ dates give $D_y\gg B$ uniformly.
This proves (5) with an absolute c also in this case.

From (2) and (5), for some absolute $\epsilon_0>0$,
$$
                     S_*\ge \epsilon_0 D_*-o(B).                 \tag{6}
$$
Indeed if $D_y\ge 4a K B/\nu$ then (2) gives
$S_y\ge\nu D_y/(4a)$. Below that threshold use (5) for each
fixed infinite root and the $O_y(1)$ bound for a finite root.
Thus for a fixed sufficiently small $\epsilon_0$ the negative
part of $(S_y-\epsilon_0 D_y)/B$ tends to zero pointwise and
is uniformly bounded by K from (2). Integrate by (4) and the
bounded masses of $\Lambda_y$.

Finally, in case of any failure take the least **unit modulo
three** y in one failing component. Such units occur after
every odd departure and their forward iterates remain units.
Consequently $y\ge3$, $T^i y\ge y$ and multiplication of
the steps gives $q_i(y)\ge\rho i$, with
$\rho=\log2/\log(10/3)>\beta$. By (4) of CELLS this infinite
root has positive mass. Hence $D_*\gg_y B$ by (5).

Combining (1), (6), CELLS (6) and the early estimates gives
$D=D_*+O(B)$ with $D\gg B$, and
$S\ge\epsilon_0 D_*-o(B)$. This proves the uniform lower limit,
strict in case of failure.

## 4. Finite delays and the converse

If all positive starts terminate, every fixed y has only
finitely many admissible dates. Thus $D_*=o(\sqrt n)$ by
(4), since the Gaussian always gives $D_y\ll\sqrt n$.
This gives the converse at $B=\sqrt n$, and a choice of
$B=o(\sqrt n)$ by taking successively $B=\sqrt n/l$ with
fixed l growing on a sufficiently slow diagonal.

More explicitly, write $L_y$ for the number of admissible dates
before imposing $j\le10n/11$. If
$$
           \sum_{y\in\mathcal Y}\frac{\min(L_y,\sqrt n)}y=o(B)
$$
along a chosen sequence, then $D_*=o(B)$ there and
$P(n,B)\to1/2$. Even if each $L_y$ is finite, (4) alone does
not prove this estimate at every prescribed slow B.
A bias in a narrow test needs to be interpreted with this
qualification.
