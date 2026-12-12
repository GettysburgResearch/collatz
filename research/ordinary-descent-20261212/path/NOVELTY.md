# How much of a prefix has already occurred?

**PROPOSED written theorem.** Use the shortcut map on positive integers and record one bit per departure. Consider a family of N-step paths with distinct departing states, \(N\to\infty\), and
\[
 \log_2 x_i=\lambda i+o(N)\quad(0\le i\le N),\qquad \lambda\ge0,          \tag{1}
\]
uniformly. In particular this holds on every hypothetical escape with a limiting exponential growth rate, including rate zero. For any \(1\le n\le N\) with \(\liminf n/N>0\), write \(D(n,N)\) for the number of distinct n-bit factors in the N-bit prefix. Then
\[
 \boxed{ D(n,N)\ge\min\{N-n+1,N/(1+\lambda)\}-o(N).}                  \tag{2}
\]
If \(n/N\) stays strictly above \(\lambda/(1+\lambda)\), **every** factor has a unique start for large N. This last part also follows from elementary congruences.

For comparison, the [finite-prefix theorem in PR 229](https://github.com/GettysburgResearch/collatz/blob/cc972f505ce06909c8179ea77178ea89b14a7e83/research/pursuit-20261211/complexity/PREFIX.md) applies without (1) but uses an observation length quadratic in the target factor count divided by n, measured in units of n. Here the proportion in (2) remains at least \(1/\log_2 3\) when n is a sufficiently small fixed fraction of N. Indeed \(x_{i+1}+1\le (3/2)(x_i+1)\) gives \(\lambda\le\log_2(3/2)\). No threshold for N is claimed. We do not assume that an arbitrary escape has a limiting growth rate.

## The set of positions to charge

Call a start j old if some \(i<j\) has the same next n bits. Form U as the union of intervals \([j,j+n)\) for all old starts. These are intervals of integer positions. We prove
\[
                    |U|\le \frac{\lambda}{1+\lambda}N+o(N).          \tag{3}
\]
If U is nonempty, its size is at least the number of old starts plus \(n-1\). Each distinct factor has exactly one first start. Thus (3) proves (2), including the boundary case of o(N) old starts. If \(\lambda=0\), equal words imply \(2^n\mid x_j-x_i\) by the exact affine formula, which is impossible for distinct states of size \(2^{o(N)}\). Henceforth take \(\lambda>0\).

Take a minimal subcover by the indicated intervals. It has bounded size since no point belongs to three of them. For three intervals containing a point, the middle one in the order of their starts would be redundant. Thus their number is at most \(2N/n\). Choose an earlier match for each retained interval, possibly overlapping it. Partition U at the endpoints into a bounded number of disjoint pieces, assigning each to one covering interval. On each piece the bits are copied from earlier positions by one translation to the left through some positive distance d.

## Resolving overlaps and small periods

Pass to a subsequence fixing the number of pieces and taking limits of all the ratios d/N. On each piece with \(d=o(N)\), the word is periodic of period d wherever both positions lie in that piece. The carry of **any chosen subinterval** of such a piece belongs to the field K of [the rank argument](RANK.md), after adjoining finitely many clock powers. To see this, take whole d-bit periods from the start of the subinterval followed by a remainder. A period and the remainder each have \(o(N)\) bits, hence carry of bit height \(o(N)\). The carry of k whole periods is the carry of one period times
\[
              \frac{3^{q k}-2^{d k}}{3^q-2^d},
\]
where q is the period's odd count. The denominator does not vanish. Composition with the remainder uses just two further clock powers. Even if k tends to infinity the number of powers needed stays bounded. A shorter subinterval already has small carry.

All other translations decrease the index by at least \(cN\) with one fixed \(c>0\). Follow a translated piece back, splitting its image at the endpoints of the partition into copied and uncopied pieces. Stop on an uncopied piece or on a piece with small period. Every branch stops in at most \(1+1/c\) translations. Thus the whole prefix is a concatenation of a bounded number of words which are either from subintervals of the complement of U or have carries in K. Cutting that complement at all source endpoints makes its source intervals disjoint. All refinements still have bounded cardinality. This is why the lower bound on n/N is used.

## A single estimate for all old starts

Fix \(0<\epsilon<1\) and discard the first \(m=\lceil\epsilon N\rceil\) positions **from the path on which we apply the arithmetic estimate**, retaining any source words located there. Cutting at m requires at most a bounded number of additional subdivisions. For each resulting block of length l, its actual carry satisfies
\[
                   h(C)\le(1+\lambda)\lim l/N                       \tag{4}
\]
when nonzero, at scale \(p=N\). In fact \(C\le 2^l x_{i+l}\) alone is too weak. Divide the affine identity by \(3^q x_i\). The relative error is at most \(O(N)2^{-\lambda i+o(N)}\) by (1) and \(i\ge m\), proving (4). Any source word used in this suffix has this same carry even if its own occurrence was much earlier. Ignore unused source words.

Apply (5) of [RANK](RANK.md) to the suffix, using one column per nonzero disjoint source carry and the column 1 for carries in K. The latter coefficients may be large, but their heights are exactly the heights of the corresponding carries, so the strict inequalities (4) of RANK hold by (2) there. Counting the cost of every available column is an upper bound for the cost of the chosen basis. On any subsequence on which \(|U|/N\to u\), after the indicated further extractions,
\[
                1-\epsilon\le\lambda\epsilon+(1+\lambda)(1-u).
\]
Let \(\epsilon\downarrow0\). This proves (3). Subsequence and field choices can be made separately for each fixed epsilon.

## What survives for irregular growth

Suppose more generally \(N^{-1}\log_2 x_{\lfloor tN\rfloor}\to f(t)\) uniformly, with \(f(0)=0\) and \(f(t)>0\) for all \(0<t\le1\). The function f is Lipschitz since the one-step log changes lie in \([-1,1]\). Pass to a subsequence where the endpoints of the bounded cover, divided by N, converge. Denote the limiting union in \([0,1]\) by V. Then
\[
                   |V|\le \int_{[0,1]\setminus V}(f')_+(t)\,dt.      \tag{5}
\]
Indeed a disjoint source interval with limiting endpoints a,b has carry bounded in normalized log by
\[
             b-a+f(b)-\min_{[a,b]} f \le b-a+\int_a^b (f')_+(t)\,dt.
\]
This follows by writing each odd summand of the carry as \(2^l x_{i+l}\) times at most \(1/(3x_j)\) for that departing state j, then summing at most N terms. It works at the source even for \(a=0\). The proof above now gives \(1-\epsilon\le f(\epsilon)+1-|V|+\int_{[0,1]\setminus V}(f')_+\). Endpoints of intervals have measure zero. Taking epsilon down to zero proves (5). In particular \(|V|\le1-1/\log_2 3\) by the one-step bound on \(x+1\).

Finally, for a path family of distinct departing states with arbitrary limiting profile, equal n-bit factors still require a state of magnitude at least \(2^n\) in the pair. The proof of (5) requires a positive lower height throughout each fixed suffix. If the profile returns to zero, splitting into excursions by itself would pay again for words copied between them. Even (2) permits parity words with very few repetitions. No descent theorem for those words is proved here.
