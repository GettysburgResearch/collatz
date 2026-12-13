# Joint cost of arbitrary shadowed intervals

**Proposed written theorem.** Here logs are binary, $\gamma=\log_2 3$ and $g=\gamma-1$. For a
binary word $W$ write $f_W$ for the prescribed composition of the
shortcut branches $f_0(z)=z/2$, $f_1(z)=(3z+1)/2$, in reading
order. Let
$$
       \Lambda(W)=\max_{V\text{ suffix of }W}(\gamma\#_1(V)-|V|),
$$
including the empty suffix.

Take any finite trajectory $x_0,\ldots,x_n$ of positive integers
under the shortcut map, and write $H=\log x_0$. Mark at most a fixed
number $k$ of disjoint intervals of bits, in order
$[a_i,b_i)$, with words $W_i$. Their lengths are $L_i=b_i-a_i$.
Let $G_i$ be the gap immediately before mark i, starting at
$b_{i-1}$, with $b_0=0$. No trailing gap is charged.

**Theorem.** For each mark, take any rationals $c_i,c_i'$ with
$$
          f_{W_i}(c_i)=c_i',\qquad c_i\ne x_{a_i}.
$$
Let the positive integer D clear all their denominators, and use
$c_0'=x_0$. Put
$$
 R_i=\log\left(D\max(1,|c_i|,|c_{i-1}'|)\right),\qquad
 N=H+n+\log D+\max_i\log\max(1,|c_i|,|c_i'|).
$$
Then uniformly as $N\to\infty$,
$$
          \boxed{\displaystyle
          \sum_i L_i\ \le\ \sum_i\big(R_i+\Lambda(G_i)\big)
                                 +o_k(N).}                      \tag{1}
$$

In particular, if all the endpoint rationals have numerator and
denominator of magnitude $2^{o(H+n)}$, one can take $\log D=o(H+n)$
and obtain
$$
                \sum_i L_i\le H+\sum_i\Lambda(G_i)+o(H+n).       \tag{2}
$$
There are no assumptions on the interior of any mark or gap, the
number of distinct words or labels among the marks, or how far
a matching parity pattern continues past a mark.

This extends the joint constant-interval estimate of
[Weaver 174, §9](https://rstation.ai/problems/collatz/papers/174).
For periodic dictionaries with a different cost model see also
[Weaver 15](https://rstation.ai/problems/collatz/papers/15).
The new point in the proof is to use opposite orders of basis
selection on a minimal rational subspace.

## Proof of (1)

Write $q_t$ for the number of odd departures before t and
$U_t=2^t3^{-q_t}$. Define
$$
       F_i=D U_{a_i}(x_{a_i}-c_i)
          =D U_{b_i}(x_{b_i}-c_i'),\qquad F_0=0.
$$
The equality follows by subtraction through the marked word. Each
$F_i$ for $i>0$ is nonzero. The second expression gives
$v_2(F_i)\ge b_i$. The first shows that $F_i$ has denominator
dividing $3^{q_{a_i}}$, so for $Z_i=F_i-F_{i-1}$ one has
$v_3(Z_i)\ge -q_{a_i}$. Moreover
$$
       Z_i=D U_{a_i}\left(f_{G_i}(c_{i-1}')-c_i\right),
       \qquad
       |Z_i|\le(n+2) U_{a_i} 2^{\Lambda(G_i)+R_i}.
$$
Indeed, the initial value and each affine translation in the
gap are multiplied by suffix slopes at most $2^{\Lambda(G_i)}$.

Suppose (1) fails by at least $\epsilon N$ along a sequence.
Pass to a subsequence with a fixed number m of marks, and
choose a rational subspace of $\mathbb Q^m$ of smallest dimension d
containing infinitely many of the corresponding vectors $F$.
Restrict to those vectors. On that subspace use the following bases
of linear forms, indexed in increasing order.

* At infinity and at 3 take $Z_{\alpha_r}$, obtained by greedy
  selection from left to right.
* At 2 take $F_{\beta_r}$, obtained by greedy selection from right
  to left, then listed from left to right.

Both lists have d members since both full systems are bases in
the ambient space. For any i, the first list uses as many indices
$\le i$ as the rank of $F_1,\ldots,F_i$, since the corresponding
initial spans of Z and F coincide. The second list uses as many
indices $\ge i$ as the rank of $F_i,\ldots,F_m$. These two spans
together generate the entire dual space and their intersection
contains the nonzero form $F_i$. Their ranks thus sum to at least
$d+1$. Consequently
$$
       \#\{r:\alpha_r\le i\}>\#\{r:\beta_r<i\}.
$$
Taking $i=\beta_r$ gives $\alpha_r\le\beta_r$. Every mark i
belongs to at least one interval $[\alpha_r,\beta_r]$.
In particular
$$
          \sum_{r=1}^d(b_{\beta_r}-a_{\alpha_r})\ge \sum_i L_i.
$$

Use any d independent coordinate projections as coordinates on the
subspace. Clear all $F_i$ by $3^{q_n}$, which costs exactly one
in the product of the norms at infinity, 2 and 3. The resulting
integer vector has sup norm $2^{O(N)}$, since
$x_t+1\le(3/2)^t(x_0+1)$. Our product of the d forms at each of
the three places is bounded by
$$
  (n+2)^d 2^{\sum_r(
         R_{\alpha_r}+\Lambda(G_{\alpha_r})
              +a_{\alpha_r}-b_{\beta_r})}
     \le (n+2)^d2^{-\epsilon N}.
$$
For $d=1$ this contradicts the product formula up to fixed
nonzero rational factors. Otherwise the classical $S$-adic
Subspace Theorem for integer vectors and fixed rational forms
puts an infinite subsequence in a smaller rational subspace,
contradicting minimality.

## Consequences for simple paths

Suppose $x_0,\ldots,x_{n-1}$ are distinct. In (2) each marked
interval can be chosen independently from either class below.

1. Any contiguous periodic pattern of period $h_i=o(H+n)$, with
   arbitrary final cut. Discard intervals shorter than or equal to
   one period if needed. They cost $o(H+n)$ in length and their
   removal increases the sum of gap bounds by at most
   $o(H+n)$ since $\Lambda$ is subadditive. For the rest take the
   fixed point of the first period word. It is
   $C/(2^{h_i}-3^q)$ where the formal map of a period is
   $(3^q z+C)/2^{h_i}$, and $|C|\le 2^{O(h_i)}$. The end label
   is the image under at most one further period, so both heights
   have the required size. Equality at entry would repeat the
   actual state after one period.
2. Any word also read on a positive trajectory between two states
   of size $2^{o(H+n)}$, with the other entry different from the
   marked entry. Use those two states as the labels. In particular
   this covers arbitrary exact copies of earlier segments between
   low states of the same simple trajectory, even when the earlier
   segments overlap the marks.

Let $Q_{11}(W)$ count occurrences of 11 entirely inside a word.
In a suffix of an unmarked gap pair each 1 immediately followed
by 0 with that 0. These disjoint pairs have negative log slope,
and each remaining 1 except possibly the last begins a pair 11.
Thus $\Lambda(G)\le g(1+Q_{11}(G))$. In particular for the whole
word B,
$$
 \sum_i (L_i+gQ_{11}(W_i))
                 \le H+gQ_{11}(B)+o(H+n).
$$
Alternatively $\Lambda(G)\le g|G|$, giving
$\gamma\sum_i L_i\le H+gn+o(H+n)$. If $H=o(n)$ then at least
$(1/\gamma-o(1))n$ bits lie outside the marks. This applies both
to prefixes of a fixed aperiodic positive orbit and to one turn
of a primitive positive cycle from its minimum whenever
$H=o(n)$.

For a word of odd-step valuations, each letter e corresponds to
the shortcut string $10^{e-1}$. A periodic valuation block with
one period of exponent sum $o(H+n)$ is therefore allowed, as is
the zero part of any individual fall. For a marked valuation
block of B halvings, O odd departures, and P rises (letters 1),
its charge is $B+gP+O(1)\ge\max(B,\gamma O)+O(1)$, since
$B\ge2O-P$. The full-word count of pairs 11 is at most the total
number of rises.

Without further hypotheses the bounds above control only a bounded number of marked intervals.
They do not force a positive density of short defects along the
trajectory.

## Arbitrarily many marks chosen by their entry heights

The fixed-number restriction in (2) can be removed with an
aggregate hypothesis on the **actual heights at the selected
dates**. In a sequence with $H+n\to\infty$, take any number m
of disjoint marked intervals as in (1), with no requirement of
simplicity for now. Set
$$
      h_i=\log x_{a_i},\qquad
      u_i=\log\max(1,|A_i|,B_i,|A_i'|,B_i'),
$$
where the two rational labels in lowest terms are $A_i/B_i$ and
$A_i'/B_i'$ with positive denominators. Suppose
$$
       m=o(H+n),\qquad \sum_i h_i=O(H+n),\qquad
                      \sum_i u_i=o(H+n).                         \tag{3}
$$
Then (2) holds for the **entire** selection.

To prove it, fix an integer $r\ge1$. Pick a residue class modulo r
of the indices $i>1$ on which the sum of $h_i$ is at most
$\sum_i h_i/r$. Cut the trajectory at the entries $a_i$ of this
class. Start at $x_0$ for the first batch, then at each cut, and
stop each batch at its last marked end. There are at most r marks
in every batch. The gap preceding a cut is dropped, which can
only lower the right side. In each batch use as D the product of
its label denominators. The sum of all $R_i$ for these applications
is at most
$$
             H+\frac1r\sum_i h_i+O_r\left(\sum_i u_i\right).
$$
The sum of all N in the applications is $O_r(H+n)$. For each
fixed r their errors sum to $o_r(H+n)$: given any positive
tolerance use uniformity above a fixed threshold, and charge a
bounded loss per batch below the threshold, where the total loss
is $o(H+n)$ since the number of batches is. Divide by $H+n$,
take the upper limit, then let r tend to infinity. This proves
(2) under (3).

For distinct input states the middle condition in (3) implies
the first by $\sum_i h_i\ge\log(m!)$. Thus one may, for example,
mark any number of disjoint periodic intervals satisfying
$$
        L_i\ge c\log x_{a_i},\qquad
        \sum_i \text{period length}_i=o(H+n)                       \tag{4}
$$
for any fixed $c>0$. Remove intervals no longer than one period
as before. Even (4) can be relaxed to just $\sum_i h_i=O(H+n)$
and the stated sum of period lengths. The same argument covers
all such intervals with constant integer anchors 0 or $-1$,
including single-bit intervals.

In one primitive cycle from the least odd state or on a fixed
simple infinite orbit, let P count rises among the first p odd
departures. Then $H=o(p)$, the shortcut length is $O(p)$, and
$P\gg p$. For cycles use the classical two-logarithm bound on H.
For the other assertions take logs of the product of odd steps,
using distinctness to bound the total log correction by
$O(\log(p+1))$, and note that the total halvings are at least
$2p-P$. Mark any disjoint rise runs of lengths $r_i$ with
$r_i\ge c\log y_i$, where $y_i$ is their odd entry. Mark also
any falls of exponent $a_j\ge c\log z_j$, where $z_j$ is the
source of that odd step. Their zero strings start at heights
at most $\log z_j+1$. The sum of all selected entry heights is
$O_c(p)$ and the number of marks is $o(p)$, so (2) gives
$$
      \boxed{\displaystyle
          \gamma\sum_i r_i+\sum_j a_j\le gP+o(p).}             \tag{5}
$$
In particular **all** rise runs of length at least any fixed
positive fraction of the current binary log height together
account for at most $1-1/\gamma+o(1)$ of the rises. This allows
an arbitrary number of runs, at arbitrary absolute heights.
The same statement holds for any selection of $O(p/M)$ runs
and falls, where M is the maximum binary log height along the
supplied segment, provided $M\to\infty$. In particular the
number of rise runs multiplied by M is $\omega(p)$ along
either kind of trajectory.
## Two consequences on short windows

For any fixed $\epsilon>0$ use $n=\lceil(1+\epsilon)H\rceil$ as
$x_0\to\infty$. On a simple path at least
$(\epsilon/\gamma-o(1))H$ bits lie outside any bounded number
of marked periodic intervals of periods $o(H)$. This follows
from $\gamma\sum_i L_i\le H+gn+o(H)$. In fact the number of
constant runs tends to infinity even **without** simplicity.
Otherwise mark every run and use label 0 on zeros and $-1$
on ones, both fixed by their respective branches. This gives
$n\le H+o(H)$. The coefficient one cannot be lowered since
$2^j-1$ starts with j odd departures. In particular from a
large primitive cycle minimum $s$, these first
$\lceil(1+\epsilon)\log s\rceil$ shortcut steps already contain
an unbounded number of odd departures with
$1<a_i< c\log s$ for every fixed $c>0$. Only one zero run
may be cut at the end and only boundedly many can be longer
than $c\log s-1$.

Next consider a simple path of n shortcut departures with all
$n+1$ states in $[n^{\alpha-o(1)},n^{\alpha+o(1)}]$, for a
fixed positive $\alpha$. Fix $c>0$ and any $k_n=o(\log n)$.
Only $o(n)$ dates can begin a length $\lceil c\log n\rceil$
word of period at most $k_n$ wholly within the path. Indeed,
take a maximal disjoint family of these words. The family
satisfies (3) by the fixed-point construction. Every gap has
$\Lambda(G)=o(\log n)$ by the height bounds and positivity
of translations on every suffix. Thus (2) bounds the total
marked length by $o(n)$. Maximality covers all the candidate
starts by doubling that total length. In particular this applies
on late dyadic segments of a simple shortcut trajectory
$x_t=t^{\alpha+o(1)}$.
