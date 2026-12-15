# The winning length of the inverse gain recovers the escape components

**Proposed elementary theorem.** A finite trit test counts exactly one
origin in the limit for each escaping component. A variable penalty
also reads the lower growth rate of its date minima. This works with
arbitrarily slow growth and uses no pressure estimates. The open task
is to bound the contribution at **exactly one winning length**.

Use the positive shortcut $T(2x)=x$, $T(2x+1)=3x+2$ and let $Q_r$
count odd departures. The maximal inverse slope itself is a prior
object, for example in
[PR 237, MAXIMAL_GAIN](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/grid/MAXIMAL_GAIN.md).
Here we retain the maximizing clock and penalize length. The mark on a
winner differs from the objective used to choose it.

## 1. One finite row

Fix $b\ge0$, put $\gamma=\log_2 3,\ \kappa=1/\gamma$, and for each
integer $1\le y\le2^N$ choose a word by the following rules.

* Enumerate all incoming paths $T^r x=y$ of lengths $0\le r\le2N$.
  The empty word is included. A word with $q$ odd departures is
  legal according to a single trit class modulo $3^q$. Indeed
  the inversions are $v\mapsto2v$ and $v\mapsto(2v-1)/3$, and
  an integral inversion preserves positivity. Each division fixes
  one new trit, since the unrevealed tail has unit multiplier.
* Maximize $3^q 2^{-(1+b)r}$. In ties take the longest path, then
  the smallest positive origin. Equivalently at equal length and
  grade, take the largest affine intercept. This ordering too is
  independent of the lift of the terminal trits.
* Call the winning length $\ell(y)$ and its odd count $q(y)$. Form
$$
         D_N(b)=\sum_{\substack{1\le y\le2^N\\\ell(y)=N}}
                              \frac{3^{q(y)}}{2^N y}.                 \tag{1}
$$
For instance at $b=0$ all comparisons are rational. More generally
a rational $(1+b)/\gamma$ only needs integer scores on the two
clocks. For arbitrary $b$ this is a mathematical family of tests.

On each escaping component $C$ use the shortcut dates $d$ and
corrected heights $P(x)$ of [FLOOR](FLOOR.md). Thus $d(Tx)=d(x)+1$,
$P(Tx)=3^{x\bmod 2}P(x)/2$, and
$$
       P(x)=x\prod_{\substack{i\ge0\\T^ix\ {\rm odd}}}
                    (1+1/(3 T^i x)),\qquad x\le P(x)\ll x .
$$
Only the elementary simple-path estimate in [LINEAR](LINEAR.md)
is needed here and throughout the proof. Define $x_C(b)$ if
$$
                  \inf_{x\in C}\ P(x)2^{-b d(x)}                     \tag{2}
$$
is attained. Choose the earliest date attaining it, then the smallest
integer at that date. This is well-defined when attained since
$P(x)\to\infty$ towards negative dates, where the penalty is at
least one. The choice does not depend on the origin of dates.

The limit and an effective one-sided estimate are
$$
 \boxed{\quad
      D_N(b)\ \longrightarrow\
      D(b)=\sum_{C:\ x_C(b)\ {\rm defined}}\frac1{P(x_C(b))},
      \qquad D(b)\le D_N(b)+O(e^{-cN}).
      \quad}                                                       \tag{3}
$$
Only escaping components enter this formula. In particular
$$
                 D(0)=\sum_C\frac1{\min_{x\in C}P(x)} .
$$
The bound on future **increases** is uniform in $b\ge0$. There
is no corresponding bound here on future losses.

Write $P_j=\min_{x\in C:\ d(x)=j}P(x)$ and
$A_C=\liminf_{j\to\infty}\log_2(P_j)/j$, the rate of the least
ordinary sites as well. Then
$$
     0\le A_C\le\gamma-1,\qquad
     \begin{cases}
       b<A_C &\Longrightarrow x_C(b)\ \text{exists},\\
       b>A_C &\Longrightarrow x_C(b)\ \text{does not exist}.
     \end{cases}                                                   \tag{4}
$$
At equality use the attainment test in (2). At $b=0$ it always
holds. No component contributes at $b=\gamma-1$, since that
would require a positive integer with odd departures forever.
Indeed $T^i x+1=(3/2)^i(x+1)$ through consecutive odd steps.

## 2. Proof and the cutoff

It is convenient first to allow every positive endpoint, testing
the specific path from $x$ to $T^N x$. Call $x$ selected when this
path wins. Each selected $x$ has
$$
                 Q_i(x)\ge(1+b)i/\gamma\quad(1\le i\le N),           \tag{5}
$$
by comparing with the suffix after $i$ departures. Selection is
nested in $N$. A competing path at date $N$ can append the same
departure as the path being tested, preserving any strict advantage
or tie-breaking advantage.

A fixed eventually periodic $x$ eventually loses. One complete lap
has homogeneous multiplier strictly below one by positivity of the
affine correction, so the full path eventually loses even against
the empty word. In an escaping component the gain of a path
from $v$ to $y$ is
$$
                        \frac{P(y)2^{-b d(y)}}{P(v)2^{-b d(v)}}.
$$
Every fixed $v$ in the component is a competitor eventually, since
it reaches $T^N x$ for all large $N$ in exactly $N+d(x)-d(v)$
departures. Thus selection at every length is exactly the choice
$x=x_C(b)$, with the longest tie corresponding to the earliest
date. These arguments work as well with cap $N+h_N$ for any
nondecreasing sequence $h_N$ of nonnegative integers tending to
infinity.

A term of (1) from $x$ is
$$
         w_N(x)=3^{Q_N(x)}2^{-N}/T^N x
          =\frac1x\prod_{\substack{i<N\\T^i x\ {\rm odd}}}
                    (1+1/(3T^i x))^{-1}\le1/x.
$$
It decreases to $1/P(x)$ on escape. Also $x\le y$ by (5) and the
positive affine map. The cutoff $y\le2^N$ therefore ensures
$x\le2^N$. Every fixed $x$ eventually qualifies for this cutoff,
since $T^N x+1\le(3/2)^N(x+1)$.

Set $\delta=1-H_2(\kappa)>0$, with entropy in bits. In
$[2^k,2^{k+1})$ with $k\le N$ at most $2^{k(1-\delta)}$
starts can be selected. The first $k$ parities give every binary
word once, and (5) requires at least $\kappa k$ ones. The estimate
follows from the binomial tail bound, including the trivial $k=0$
case. Thus the contribution from $x\ge X$ is
$O(X^{-\delta})$ uniformly. This proves the limit in (3), including
summability. The same limit holds for the unweighted selection
measure with each atom marked by $1/x$ instead, replacing $1/P$
by $1/x$ in its formula.

In passing from date $N$ to **any** later row, charges on previous
origins cannot increase, and any new origins must have been
excluded by $T^N x>2^N$. These satisfy $x+1>(4/3)^N$.
The same tail estimate gives the stated error, with
$c=\delta\log(4/3)$ and an absolute constant. For example the tail
over $x\ge X\ge1$ is at most
$2^\delta X^{-\delta}/(1-2^{-\delta})$. This also bounds the
total future positive variation after summing over single steps
with the geometric rate. Formula (4) follows directly since
$P_j2^{-bj}\to\infty$ if $b<A_C$ and has liminf zero if $b>A_C$.
The bound on $A_C$ comes from following a fixed orbit.

## 3. Changing the penalty and varying it with the horizon

The limiting function in (3) decreases weakly in $b$. If the same
component contributes at $b_1<b_2$, its chosen date cannot move
backwards by comparison of the two minimizing inequalities.
Its $P$ therefore cannot decrease, by the inequality at $b_1$.
A new component cannot enter by (4). In particular
$$
         D(0)-\lim_{b\downarrow0}D(b)
                     =\sum_{C:A_C=0}(\min_{x\in C}P(x))^{-1}.       \tag{6}
$$
Indeed each component with $A_C>0$ has a fixed finite list of
possible minima throughout $0\le b\le A_C/2$. At zero no two
different dates have the same $P$, since ratios of heights are
$3^q2^{-r}$ with $r$ the date difference. Thus its minimizer is
constant near zero. The summable bound at zero justifies passing
through the component sum.

There is a different answer if one uses small positive penalties
in a **single** sequence of rows. For $0\le b_N\le B/N$ with
fixed $B$, one has $D_N(b_N)\to D(0)$, retaining even the terms
on the right of (6). Indeed at a fixed escaping $x$ a winning
competitor $v$ must have $P(v)\le2^B P(x)$ by the length cap.
There are finitely many such $v$. Eventually every one of them
is tested and comparisons reduce to those at zero, including
the same-date tie. A losing nonminimum has a fixed winning
competitor at zero with strictly smaller height or the same date
and smaller origin. The cyclic argument and the uniform tail
estimate still apply.

## 4. Reading the gaps from the same row

Use $b=0$ and replace $2N$ by $N+h$, for a **fixed** integer
$h\ge0$. Denote the sum by $D_{N,h}$. On each escaping component
call $j$ a record if $P_j<P_i$ for all $i>j$. At a record define
$$
           g_j=\inf\{j-i:i<j,\ P_i<P_j\},\qquad\inf\varnothing=\infty .
$$
Then
$$
           D_{N,h}\ \longrightarrow\
             \sum_C\sum_{j\ {\rm record},\ g_j>h}\frac1{P_j}.      \tag{7}
$$
Indeed a fixed origin of date $j$ is eventually compared to each
origin of date at least $j-h$, and can never be compared with
one earlier than that. Different dates never tie at zero.
The same summable tail argument proves (7). Thus consecutive
differences of these limits give the exact weighted distribution
of the gaps between successive records. Only the first record in
each component has infinite gap.

[check_length.py](check_length.py) replays the exact maximization
and its prefix conditions at small horizons. Vanishing of (1) in
the limit at zero would exclude escapes. Additional cycles require
a separate argument, for example their nonzero part of
[LINEAR (1)](LINEAR.md).

