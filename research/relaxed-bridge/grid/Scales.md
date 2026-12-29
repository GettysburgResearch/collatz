# Ordinary parity changes on a common set of scales

**Explore · PROPOSED, source-qualified.** The arithmetic input is
[Evertse and Ferretti, *A further improvement of the quantitative
Subspace Theorem*, Theorem 1.2, (1.7) and Lemma 15.3][ef].
We use their interval conclusion for the height parameter itself.
The exceptional subspace is important. A bound on the number of
unspecified subspaces alone would not give this argument.

Write $T(x)=x/2$ on evens, $(3x+1)/2$ on odds.
A word of length $B$ records the departure parities at dates
$0,\ldots,B-1$. A change is a switch between neighboring digits.
All logarithms are natural unless marked.

**Theorem.** Let $\rho<\log 2$ be fixed and positive. At most
$\exp(O_\rho(1+k))$ dyadic lengths $B=2^j$ admit **any** positive
integer $z\le e^{\rho B}$ whose word has at most $k$ changes.
This single exceptional set of lengths works for all these starts.
The bound is effective in cardinality, without identifying the
exceptional lengths.

Consequently with $R=2+n/(1+\log x)$, the number of changes in
the first $n$ ordinary shortcuts from any positive $x$ is
$$
                        \gg\log R\log\log R                     \tag{1}
$$
for $R$ sufficiently large, uniformly in $x$. This also lower
bounds the counts of both digits up to a constant factor.
There is an absolute $c>0$ such that
$$
 \frac{T^n x+1}{(3/2)^n(x+1)}
       \ll \exp(-c\log R\log\log R).                            \tag{2}
$$
The same estimate holds for the positive odd return map $S$
and odd $x$. The result strengthens [Growth](../eliminate/Growth.md).
The bound still permits exponential growth.

## 1. A scale lemma

Here is a convenient slightly more general form. Fix a positive
constant $C\ge1$, and fix $0<\eta<\log p$, where $p,q$ are
two distinct fixed primes. Consider dyadic $B=2^j$, $j\ge0$,
for which there are nonzero rational numbers
$$
   v_0=z,\qquad v_i=h_i p^{d_i} q^{-e_i}
                         \quad (1\le i\le m)
$$
with the following properties.

* The integer $z$ satisfies $1\le z\le\exp((\log p-\eta)B)$.
* Both sequences $d_i,e_i$ are nondecreasing nonnegative integers
  bounded by $CB$. The nonzero rationals $h_i$ have numerator
  and denominator of absolute value at most $\exp(H_i)$ in lowest
  terms, with $\sum_i H_i\le\eta B/(100(m+1))$ and $H_i\ge0$.
* No nonempty subsum of the coordinates is zero, and
  $|v_0+\cdots+v_m|_p\le p^{-B}$.

Then the number of such lengths for $m\le k$ is
$\exp(O_{C,\eta,p,q}(1+k))$.

The case $m=0$ is impossible. Fix $n=m+1\ge2$ for this proof
only. Use the three places $\infty,p,q$ of $\mathbb Q$.
Take coordinate linear forms there, except that at $p$ we
replace the first by the sum of all coordinates. These systems
are independent and are of the special form (1.6) of [EF][ef].

Write $a_i=d_i\log p/B$, $b_i=e_i\log q/B$.
Round each down to a multiple of $\eta/(16n)$, writing
$\bar a_i,\bar b_i$. Use the following upper exponents $r_{iv}$
in the three columns of places, initially omitting the factors
$h_i$.
$$
 \begin{array}{c|ccc}
     &\infty &p&q\\\hline
   0&\log p-\eta &-\log p&0\\
   i>0&\bar a_i-\bar b_i+\eta/(16n)&
                       -\bar a_i&\bar b_i+\eta/(16n)
 \end{array}
$$
Thus $\log|L_{iv}(\mathbf v)|_v\le B r_{iv}+\sum H_i$ at
each place, and $\sum_{iv}r_{iv}\le-7\eta/8$. The place $p$
in row zero uses the actual small sum, including its coefficients.
There are at most $\exp(O(n))$ arrays since each of the two
rounded sequences is ordered, of length below $n$ on $O(n)$
possible values. Use the count of multisets for each sequence.

Let $\bar r_v$ be the mean over rows. Choose a sufficiently
large fixed $K$ so that $c_{iv}=(r_{iv}-\bar r_v)/K$ has
$\sum_v\max_i c_{iv}\le1$ and $\eta/(2K)<1$. Such $K$ is
uniform since the array entries are bounded. Then (1.5) of EF
holds including the zero sums at each place. Put $Q=e^{KB}$.
Their twisted height (1.3) satisfies
$$
 \begin{aligned}
 \log H_Q(\mathbf v)
 &\le B\sum_v \bar r_v+4\sum H_i\\
 &\le-\eta B/(2n).
 \end{aligned}
$$
Indeed the local maximum at each indicated place is bounded
by $\exp(B\bar r_v+\sum H_i)$ after twisting. All other places
together cost at most $\exp(\sum H_i)$ by the denominator bound.

Apply Theorem 1.2 at $\delta=\eta/(2nK)$. The exceptional proper
space is cut out by some nonempty zero subsums by their (1.7)
and Lemma 15.3, so cannot contain $\mathbf v$. It follows that
either $Q\le n^{1/\delta}$ or $Q$ is in one of $\exp(O(n))$
intervals $[Q_0,Q_0^\omega]$ with $\omega=\delta^{-1}\log(6n)$.
The small range contains $O(1+\log n)$ dyadic $B$, and so does
each interval since $\log Q=KB$. Sum over the arrays and $m$.
This proves the scale lemma. In particular the intervals do
not depend on which witnesses occur at a given length.

## 2. Encoding all runs of ones

Put $p=2,q=3$ and $\eta=\log2-\rho$. For a word from $z$
let $a_i$ count its first $i$ odd departures and set
$\alpha_i=2^i/3^{a_i}$. A run of ones occupying $[i,j)$ adds
$\alpha_i-\alpha_j$ to the change in $\alpha_l T^l z$.
This follows since each odd step multiplies the shifted value
$T^l z+1$ by $3/2$. A zero adds nothing. Thus
$$
         z+\sum_{[i,j)}(\alpha_i-\alpha_j)
                           =\alpha_B T^B z.                     \tag{3}
$$
If the word ends with a one, remove the term $-\alpha_B$
from the left. The new right side is $\alpha_B(T^B z+1)$.
In either case it is positive and has 2-valuation at least $B$.

The remaining signed terms have distinct 2-valuations strictly
below $B$. Their indices consist of the changes and possibly
date zero. No nonempty subset of them can sum to zero or even
to a number of 2-valuation at least $B$, by the unique
smallest valuation. A vanishing subset containing $z$ is also
impossible since its complement would have to sum to the
positive right side. Now §1 applies with $C=1$, $m\le k+1$
and $h_i=\pm1$. This proves the first assertion.

## 3. Passing to one trajectory

Use $\rho=1/2$ and all dyadic $B$ with
$12(1+\log x)\le B\le n/2$. The word on $[B,2B)$ starts at
$$
          T^B x\le (3/2)^B(x+1)\le e^{B/2}.
$$
For large $R$ there are $J\asymp\log R$ such disjoint intervals.
With $k=\lfloor c'\log J\rfloor$ and $c'>0$ a sufficiently
small absolute constant, at most $\sqrt J$ of them permit
at most $k$ internal changes. Summation proves (1).
An alternating sequence of runs has at least half the change
count in occurrences of each digit. The ordinary and odd growth
ratios in (2) follow from the two one-step inequalities of
[Growth §2](../eliminate/Growth.md). In particular the sum of
the excess gaps in the first $n$ odd returns dominates the
number of even departures in the first $n$ shortcuts.

[ef]: https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf
