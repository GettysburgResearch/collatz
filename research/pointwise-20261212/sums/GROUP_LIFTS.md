# Additive recovery from an arbitrary set of parity intervals

**Proposed written theorem.** Use the shortcut map T on positive
integers, dividing by two on an even departure and taking $(3x+1)/2$
on an odd departure. Suppose we have a family of length-N trajectories
with
$$
       \log_2 x_t=L+o(L)\qquad(0\le t\le N),\qquad N=O(L)
$$
uniformly, where L is an integer tending to infinity. We can place
the L observed bits in any bounded number of intervals. They need
not be the first L and may lie on either side of the next test.
Let the test be one disjoint interval of length m. For any group
of m observed bits, we can translate its information into **one
summand modulo $2^m$** of the integer state at the test. Each
summand separately preserves all but $o(L)$ bits of the information
of its group. The comparisons work even when the other summands
are completely unknown.

This extends the single-window congruence in
[PR 230, CRITICAL_CRT](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/CRITICAL_CRT.md)
and the individual lifts in
[PR 229, FREE](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/FREE.md).
The new point is how to eliminate **all intervening unknowns**
without a linear loss in precision. We use a packing argument in
the additive group after applying the Subspace Theorem as in
[ERASURE_PROJECTIONS](ERASURE_PROJECTIONS.md). A consequence for
entropies of erasures at the critical total L is proved separately
in [ERASURE_LOSS](ERASURE_LOSS.md).

## 1. Statement

Partition the observed bits into groups $W_1,\ldots,W_p$ of length
m each, leaving any remaining observed bits $W_0$ as context.
Each group is a union of intervals. Assume the total number of pieces
is bounded and that $m\ge c L$ for fixed $c>0$. Write t for the
first date of the test. Then partition the family into $2^{o(L)}$
classes. On each class there are a function A of $W_0$ and functions
$Y_i$ of $W_i$ alone such that
$$
       \boxed{\quad x_t \equiv A(W_0)+\sum_{i=1}^p Y_i(W_i)
                                    \pmod {2^m} .\quad}          \tag{1}
$$
For every $i>0$, $Y_i$ is injective on the possible words in that
group within the class. The actual test parity word is obtained from
the residue in (1) by a permutation of the binary tree, reading
from low order to high order. In particular a test on any sequence
of consecutive output bits, conditionally on earlier bits, applies
to an ordinary true parity interval.

All bounds allow the cuts to depend on L. The ambient family, cuts
and groups can be chosen afresh for every application. There is no
assertion that the same $Y_i$ works at all cuts. No stochastic
independence has been imposed on the words.

## 2. The finite congruence

Use a common partition into nonempty consecutive blocks, including
the whole test as one block G. Split at all observation and group
boundaries. Denote the observed index set by O, and all others by
D, thus $G\in D$. For block j starting at $t_j$ with length $l_j$
and odd count $q_j$, put
$$
 C_j=\sum_{0\le i<l_j,\ x_{t_j+i}\ {\rm odd}}
                    2^i3^{\#\{\text{later odd departures in block j}\}} .
$$
Keep the counts fixed at a total cost of $O(\log L)$ bits.
With $Q=\sum_j q_j$ and $Q_j=\sum_{i\le j}q_i$ in chronological
order, write $w_j=2^{t_j}3^{Q-Q_j}$. Then
$$
          2^N x_N=3^Q x_0+\sum_j w_j C_j .                      \tag{2}
$$
On every subinterval of length l the number of odds q satisfies
$q\log_2 3=l+o(L)$ uniformly, by taking logs in the trajectory
equation and bounding the cumulative corrections by
$O(N 2^{-L+o(L)})$. Thus
$$
  |C_j|\le 2^{l_j+o(L)},\qquad
  w_j=2^{N-l_j+o(L)},\qquad 3^Q=2^{N+o(L)} .
$$
Given $q_j$, we have $C_j\equiv-3^{q_j}x_{t_j}\bmod2^{l_j}$,
so the integer $C_j$ determines the word of its block. Conversely
the word specifies $C_j$. These follow directly from the block
equation and the parity bijection.

## 3. Separation of short vectors

Fix a small $\epsilon>0$. For all sufficiently large L there is
no nonzero integer solution of
$$
  3^Q d_0+\sum_{j\in J} w_j d_j=2^N d_* ,\qquad
  \sum_{j\in J} l_j\le N-L,                                      \tag{3}
$$
with
$$
       |d_0|\le 2^{L-\epsilon L},\qquad
       |d_j|\le 2^{l_j-\epsilon L}\quad(j\in J).
$$
We give the details to include vectors unrelated to true states.
From (3) we have $|d_*|\le 2^{L-\epsilon L+o(L)}$. If all internal
terms vanish, coprimality forces $2^N\mid d_0$, giving zero.
If $d_0=0$, reduce at the first nonzero internal term modulo
$2^{t_j+l_j}$ to get $2^{l_j}\mid d_j$, impossible. If $d_*=0$,
use the last nonzero internal term at three, obtaining
$3^{q_j}\mid d_j$, impossible by the size bound.

If (3) fails for a sequence, pass to a fixed support, dropping
zero coordinates. Set $X_0=3^Qd_0,\ X_j=w_jd_j,\ X_*=-2^N d_*$.
There is no further fixed rational relation independent of their
sum being zero along a subsequence. Indeed eliminate $X_0$, clear
denominators, and take the first remaining internal coefficient
$r_j\ne0$. As before $2^{l_j}\mid r_jd_j$ is impossible for fixed
$r_j$. A multiple of $X_*$ alone is also impossible.

Apply the rational Subspace Theorem as in
[ERASURE_PROJECTIONS, product estimate](ERASURE_PROJECTIONS.md).
Use the forms omitting $X_0$ at infinity and two, and the forms
omitting $X_*$ at three. Each list is a basis on the hyperplane.
Their product of absolute values is at most
$$
     3^{-Q}|d_*|\prod_{j:d_j\ne0}|d_j|
                    \le 2^{-\epsilon L+o(L)} .
$$
All coordinates have height $2^{O(L)}$, so some fixed additional
relation holds along a subsequence. This contradiction proves (3).

## 4. Short representatives with few translation labels

Work in the group $R=\mathbb Z/2^N\mathbb Z$. Map an integer vector
on the initial and hidden coordinates to
$$
                 B(z)=3^Q z_0+\sum_{j\in D} w_j z_j\bmod 2^N .
$$
Take the box of nonnegative entries with $z_0<2^{L-\epsilon L}$
and $z_j<2^{l_j-\epsilon L}$, including zero for small coordinates.
Its image S has size at least $2^{N-O(\epsilon L)}$: differences
satisfy the separation bounds in (3) since
$\sum_{j\in D}l_j=N-L$. The implied constant depends only on
the number of blocks. Take a maximal disjoint family of translates
$d+S$. There are at most $2^{O(\epsilon L)}$ translation labels d.
For any $v\in R$ some $v+S$ and $d+S$ intersect, so
$$
            v=d+B(z),\qquad
           |z_0|\le 2^{L-\epsilon L},\quad
           |z_j|\le 2^{l_j-\epsilon L}\quad (j\in D).             \tag{4}
$$
Choose one such pair deterministically for each v.

For each group $i=0,\ldots,p$, apply (4) to
$v_i=-\sum_{j\in W_i} w_j C_j$ using the notation $j\in W_i$
for its constituent blocks. Write $d_i,z^{(i)}$ for the resulting
label and vector. Include all labels in the class information.
By (2) the true hidden vector $z^{\rm true}=(x_0,(C_j)_{j\in D})$
satisfies
$$
          B\left(z^{\rm true}-\sum_i z^{(i)}\right)=\sum_i d_i .
$$
The vector in parentheses has coordinates bounded by
$2^{L+o(L)},2^{l_j+o(L)}$. For fixed labels there are only
$2^{O(\epsilon L)+o(L)}$ possibilities: cut each coordinate
into intervals of length $2^{L-\epsilon L}$ or
$2^{l_j-\epsilon L}$ as appropriate, then use (3) on differences
within each box. Include the vector itself in the class information.

Read its G coordinate. Since $x_t\equiv -3^{-q_G} C_G\bmod2^m$,
this gives (1) with
$$
                     Y_i=-3^{-q_G}z_G^{(i)}\bmod 2^m
$$
and the constant absorbed in A. The translation label was chosen
from the group's own data and has then been frozen.

## 5. Injectivity

Include in the class information the intervals containing the
observed $C_j$ at widths $2^{l_j-\epsilon L}$. Compare two group-i
values having the same summand in (1), within a class. Then
$\Delta z_G^{(i)}=0$ since it is a multiple of $2^m$ smaller in
magnitude than that modulus, by (4). Corresponding differences
in the other hidden coordinates obey the bounds in (3) with
$\epsilon/2$ for large L. Subtract the two representations (4)
for this group. The label cancels, so (3) applies with internal set
$$
                    J=(D\setminus\{G\})\cup W_i.
$$
Its total length is $(N-L)-m+m=N-L$. Thus all the observed
$C_j$ differences within the group vanish. The parity words agree.

The class count is $2^{O(\epsilon L)+o(L)}$, for every fixed
$\epsilon>0$. Choosing $\epsilon$ tending to zero sufficiently
slowly proves the assertion. Any finite list of applications
can use a joint refinement. The number of applications is kept
fixed before passing to the height limit.

## Limitations

This proof uses a full height's worth of observations. It allows
dependence between the available words and uses only the deterministic
lift and a short class label. It does not supply new bits when
almost all the original observed bits are missing.
