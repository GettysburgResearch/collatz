# Comparing parity words on either of two clocks

**Proposed written theorem.** Use the positive shortcut map of
[SHADOWS](SHADOWS.md), binary logs, $\gamma=\log 3$ and $g=\gamma-1$.
The maps along words W of length L and weight Q have the form
$$
 f_W(x)=\frac{3^Q x+C_W}{2^L},\qquad
 \Lambda(W)=\max_{V\text{ suffix of }W}(\gamma |V|_1-|V|).
$$
Allow the empty suffix. Take two trajectories from $x,y$ with
at most N steps each. Partition the two words into a fixed number
of corresponding pieces. Use either one of the two conditions

* corresponding pieces have equal length, or
* corresponding pieces have equal weight.

Mark any of the pairs that have **identical** words and **different**
entry states. There is no condition on the unmarked pairs beyond
the selected alignment. Name the marked words $W_i$, counted once,
and the unmarked ones $G_{ij}$, counted on both paths. Assume the
inputs on each path are distinct, or more generally that the
sum of $1/x_t$ over odd departures on each path is $o(N)$.
In the equal length case even this can be omitted. Then
$$
 \boxed{\displaystyle
  \sum_i |W_i|\le \log(xy)+
    \sum_i\Lambda(W_i)+\sum_{i,j}\Lambda(G_{ij})+o(N).}             \tag{1}
$$
One can end the paths at the last match. In particular this
works for shifted views of one simple path or one primitive cycle,
whether we shift on the shortcut clock or the odd clock. In the
second case use a whole string $10^{a-1}$ for each odd step.

For equal lengths, if $\log(xy)=o(N)$, matched pieces cover
at most $(2g/\gamma+o(1))N$ steps by $\Lambda(W)\le g|W|$.
For equal weights, if there are p odd departures in each word,
at most $N=O(p)$ steps and $\log(xy)=o(p)$, the matched pieces
have total weight at most $(2g/\gamma+o(1))p$. Indeed
$|W|+\Lambda(W)\ge\gamma |W|_1$ and the sum of all $\Lambda$
on the two paths is at most $2gp$. The coefficient is about
$.738$. The estimate controls a bounded number of intervals.
It leaves open paths with frequent brief disagreements.

The method uses the order of bases in [SHADOWS](SHADOWS.md)
and the monomial lifts of
[GREEDY §2](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/escape/GREEDY.md).
The difference of the matched states is the same linear form
on both sides after normalization. This gives a lower bound on
an intersection of spans even in the presence of other relations.

## 1. The two directions

Suppose (1) fails by at least $\epsilon N$ on a sequence.
We may suppose $\log(xy)=O(N)$, so all state heights are
$2^{O(N)}$. Work forward for equal lengths, backward for equal
weights. At each level i, meaning the end of piece i in the
chosen direction, put $F_{j,i}=U_{j,i}x_{j,i}$ for the current
state on path j, with $U_{j,0}=1$. Use $S=\{\infty,2,3\}$.
The following quantities describe a piece of forward word W
of length L and weight Q. Write $r$ for the common prime,
$s$ for the other one. A, B are respectively the cumulative
exponents of r and s through the current level in the chosen
direction. In each row A is common to both paths, B can depend
on j. Write $t_i=A\log r$.

|Direction|$r$|$s$|Increments of A and B|$U_{j,i}$|extra cost $d(W)$|
|---|---|---|---|---|---|
|Forward|2|3|$L,Q$|$2^A3^{-B}$|$\Lambda(W)$|
|Backward|3|2|$Q,L$|$3^A2^{-B}$|$L+\Lambda(W)-\gamma Q$|

Put $Z_{j,i}=F_{j,i}-F_{j,i-1}$. We have
$$
 Z_{j,i}=\pm r^{A_{\rm prev}}s^{-B} C_W,\qquad
 0\le C_W\le (N+1)2^{L+\Lambda(W)} .
$$
The sign is negative in the backward case by solving the
affine identity for its initial state. In either direction
$d(W)\ge0$, and the product of the real and s-adic absolute
values of a nonzero increment has binary log at most
$t_i+d(W)+O(\log(N+1))$. Also $|F_{j,i}|_r\le 2^{-t_i}$.

## 2. Many independent copies of a matched difference

Pass to a diagonal subsequence deciding every fixed rational
linear relation among monomials in the $s^{B_{j,i}}$, and among
their products with the state and increment columns. Work with
sequences up to eventual equality. Modulo constant factors the
multiplicative group of the monomials is free abelian of fixed
finite rank l. Indeed it is finitely generated and a power being
eventually constant forces the positive base to be eventually
constant. Lift a basis and denote the corresponding monomials
by $M^a$, $a\in\mathbb Z^l$. They are rationally independent.
For any two distinct such monomials their integer exponents of s
differ by a quantity tending to infinity in magnitude, since
otherwise a fixed difference would recur and hence be eventual.
Thus a fixed finite combination with nonzero coefficients has
a unique least s-order eventually.

Take $a\in[0,R)^l\cap\mathbb Z^l$ with R a fixed positive integer,
so there are $m=R^l$ shifts. Use a singleton in rank zero.
Let $V_i$ be the rational span of the shifted columns $M^a F_{j,i}$.
For a matched piece,
$$
              \dim(V_{i-1}\cap V_i)\ge m-O(R^{l-1}) .             \tag{2}
$$
Indeed $r^{A_{\rm prev}}(x_{1,i-1}-x_{2,i-1})$ equals
$r^A s^{-\Delta B}(x_{1,i}-x_{2,i})$, where $\Delta B$ is
common across the match. The difference is nonzero because
$f_W$ is injective. After multiplying by a monomial, both
expressions are in their respective spans for indices in the
intersection of finitely many fixed translates of the box.
This gives (2) by monomial independence. Likewise, for a match
the shifted increments together have rank at most $m+O(R^{l-1})$
by the **union** of two fixed translates and the common $C_W$.
In rank zero all boundary errors are zero.

## 3. The product estimate

Let $A_i^*$ be the rank through level i and $B_i^*$ the rank
from i onward, and D the full rank. At infinity and s use a
greedy basis from the initial columns and then the shifted
increments in increasing levels. It selects
$n_i=A_i^*-A_{i-1}^*$ increments at level $i\ge1$ by equality
of the initial spans. At r take shifted state columns from the
last level back. Monomial factors have product one at the first
two places and absolute value one at r. The net saving of the
$t_i$ terms is therefore
$$
 \sum_{i\ge1}(t_i-t_{i-1})B_i^*-\sum_{i\ge1}t_i n_i
 =\sum_{i\ge1}(t_i-t_{i-1})(B_i^*+A_{i-1}^*-D).
$$
The bracket is the dimension of the intersection of the two
spans. It is always nonnegative and at least (2) for a match.

As in SHADOWS the product of these local forms has log bounded
below by $-o_R(N)$. Choose any independent subset of the
state columns as rational coordinates and clear powers of s
with one multiplier of size $2^{O_R(N)}$. The bases give
fixed rational linear forms, the resulting integral vectors
have size $2^{O_R(N)}$ and no rational dependence recurs.
The classical rational Subspace Theorem applies, with the
product formula covering dimension one.

Divide by m. The two initial states in the chosen direction
cost at most their combined binary log $H_0$. Each marked
word costs at most $(1+O(1/R))d(W)$ beyond its $t_i$ term,
each unmarked word at most $d(W)$, up to $o_R(N)$ in total.
We conclude
$$
 \sum_{\rm marked}\Delta t\le H_0+
         \sum_{\rm marked}d(W)+\sum_{\rm unmarked}d(G)
                                    +O(N/R)+o_R(N).
$$
This proves (1) directly in the forward case. In the backward
case, taking logs of the affine steps gives
$H_0=\log(xy)+\sum_{\rm both\ paths}(\gamma Q-L)+o(N)$
by the reciprocal assumption. The slope terms cancel for
each unmarked piece. A marked piece contributes twice to the
slope sum and only once to the d sum. Subtracting the residual
$\gamma Q-L$ from its $\Delta t=\gamma Q$ leaves L.
This proves (1) by taking R sufficiently large and then N large.
