# An escaping orbit has only quadratically many cheap dates in its entire lifetime

**PROPOSED written theorem.** For the positive ordinary shortcut map, let \(D(t)=D_x(t)\) denote the minimum ordinary Levenshtein distance of the first \(t\) native parity bits from all finite positive trajectories ending at 1. All depths and the empty trajectory are allowed. Logarithms carrying a subscript use that base. Write \(\alpha=\log_2 3\).

If the fixed ordinary source \(x\) escapes, then, for every nonnegative integer \(S\),
\[
 \boxed{\quad
 \#\{t\ge0:D(t)\le S\}\le
 (S+1)\left[1+\log_2(Kx)+\tfrac32\alpha S\right].
 \quad}                                                               \tag{1}
\]
Here \(K\) is the absolute simple-path multiplicative correction from the [elementary packing proof](CHEAP_DATES_FORCE_STANDARD_BASIN_PEAKS.md). In particular, every positive quantile of the distances up through \(X\) has order at least \(\sqrt X\), with a constant depending on that quantile. This controls the number of exceptionally cheap dates anywhere on the orbit. The earlier [PR224 result](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_b/ORDINARY_EDIT_DISTANCE_TO_INVERSE_TREES.md) gave an all-date logarithmic lower bound and a square-root lower bound at height records, hence also for the running maximum.

## A finite bound with the actual native correction

Take a finite prefix of length \(T\); put \(a_i=\#1(w_i(x))\) and \(P_i=x_i2^i/(x3^{a_i})\). These rational numbers increase by a factor \(1+1/(3x_i)\) at an odd departure and stay fixed at an even departure. Simplicity is unnecessary for the following finite statement. Suppose the displayed length-\(T\) word is aligned at cost \(s\) to an actual comparison path \(y_0,\ldots,y_m=1\) and has no equal pair of states at an aligned vertex. Then for every integer \(S\ge0\),
\[
 \#\{0\le i\le T:D(i)\le S\}
 \le(s+1)\left[1+\log_2(xP_T)+\alpha S+\tfrac12\alpha s\right].
 \tag{2}
\]
The terminal cost \(s\) in this inequality can be the cost of any such alignment. The distances inside the count are minima over their own separate actual comparison paths.

First, at each native date \(i\), take a comparison to 1 attaining \(D(i)\). The pure gains of two aligned words have ratio at most \(3^{D(i)}\) in either direction. The step gains, with a hold included, are \(1/2,1,3/2\); agreeing columns cancel. The comparison path has positive source at least one and multiplicative correction at least one. Consequently
\[
                         x_i\le xP_i 3^{D(i)}.                          \tag{3}
\]
Now use the single displayed alignment for date \(T\). At each of its vertices \((i,j)\), say \(e\) edits have already occurred. The suffix comparisons have pure gain ratio at most \(3^{s-e}\), and the native suffix correction is \(P_T/P_i\). Comparing their true endpoints \(x_T\) and 1 gives
\[
 y_j\le\frac{x_i}{x_T}\frac{P_T}{P_i}3^{s-e}
     \le\frac{xP_T}{x_T}3^{D(i)+s-e}.                                  \tag{4}
\]
The second inequality uses (3); the two native corrections combine to one. If \(D(i)\le S\), positivity and \(x_T\ge1\) give
\[
                  |x_i-y_j|\le xP_T3^{S+s-e}.                          \tag{5}
\]

If the next \(L\ge1\) columns agree, then \(2^L\mid x_i-y_j\) by the ordinary affine parity identity. The difference is nonzero by hypothesis. In a run with \(e\) edits before it, (5) permits low-cost matched departures only among its final
\(\lfloor\log_2(xP_T)+\alpha(S+s-e)\rfloor\) positions. There is at most one matching run for each \(e=0,\ldots,s\), empty runs included. Every native index \(0\le i<T\) has a unique departing column. At most \(s\) such departures are edits; add one for the last index \(T\). Summing over \(e\) proves (2).

For an escaping source the native trajectory is simple, \(P_T\le K\), and an aligned meeting with any path to 1 is impossible. Use (2) at **any** date \(T\) with \(D(T)\le S\), taking an optimal alignment. The count of predecessors of any member of the sublevel set is bounded by the right side of (1). This proves the globally quantified (1), including the possibility that one initially hypothesized infinitely many cheap dates.

A finite contrapositive has no escape or simplicity prerequisite. If \(D(T)\le s\) and the observed count of proved \(S\)-cheap dates exceeds the right side of (2) with this budget and the actual \(P_T\), an optimal alignment at \(T\) must meet. Following the comparator from that vertex gives a hit at 1 by native clock \(T+s\). Upper certificates suffice for the observed dates.

## Summability and sparse covering criteria

For escape, (1) gives \(\sum_{t\ge0}(1+D(t))^{-p}<\infty\) for all \(p>2\), by dyadic grouping of costs. For every \(0<q<1\) it also gives the explicit bound
\[
 \sum_{t\ge0}q^{D(t)}
 =(1-q)\sum_{S\ge0}q^S\#\{t:D(t)\le S\}
 \le \frac{1+\log_2(Kx)}{1-q}+\frac{3\alpha q}{(1-q)^2}.                \tag{6}
\]
The equality is the geometric tail identity and Tonelli's theorem for nonnegative sums. For comparison, PR224's all-date escape lower bound already gives geometric-weight summability whenever $q<1/\alpha$, in particular at $q=1/2$. Its earlier elementary cycle coefficient also suffices at $q=1/2$. The quadratic count extends escape summability to every $q<1$ and supplies the polynomial-weight estimate and the sparse schedules below.

Fix \(A>0\). On an escaping orbit at most \(O_{A,x}(\ln^2(X+2))\) dates \(t\le X\) satisfy \(D(t)\le A\ln(t+2)\), by (1). Furthermore, \(D\) is 1-Lipschitz in the native clock by prefix insertion or deletion. Hence distinct cheap dates in \([\sqrt X,X]\) separated pairwise by at least \(3\lceil\ln(X+2)\rceil\) have disjoint integer neighborhoods of radius \(\lfloor\ln(X+2)\rfloor\). All points of all these neighborhoods satisfy \(D\le (A+1)\ln(X+2)+1\). The unrestricted, all-dates count (1) bounds the number of these separated cheap dates by \(O_{A,x}(\ln(X+2))\).

[PR225's quantitative cycle separation](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/QUANTITATIVE_INVERSE_PERIODIC_PIECES.md) gives \(D(t)\gg_C\ln t\ln\ln t\) eventually for any source on a nonstandard cycle; a fixed transient costs at most its length. Its external input is Evertse's quantitative Subspace Theorem. Together with (1), this proves each of the following fixed-source equivalences.

* For **any** fixed \(q\in(0,1)\), \(x\) reaches 1 if and only if \(\sum_{t\ge0}q^{D(t)}=\infty\). A nonstandard cycle makes \(q^{D(t)}\le t^{-2}\) eventually. A convergent orbit has \(D(t)\le1\) eventually.
* \(x\) reaches 1 if and only if, for some \(A>0\), the count of dates \(t\le X\) with \(D(t)\le A\ln(t+2)\), divided by \(\ln^2(X+2)\), is unbounded in \(X\). At a nonstandard cycle there are only finitely many such dates. An escaping orbit obeys (1), and a convergent one supplies all large dates.
* Fix \(0<\beta<1\), and set \(n_j=\lceil\exp(j^\beta)\rceil\). Then \(x\) reaches 1 if and only if \(D(n_j)=O_x(\ln(n_j+2))\). In \([\sqrt X,X]\) the schedule has \(\asymp_\beta (\ln X)^{1/\beta}\) dates with successive gaps exceeding \(3\lceil\ln(X+2)\rceil\) for large \(X\), by the mean value theorem. The separated-date bound excludes escape. The cycle lower bound excludes every nonstandard cycle.

More generally, suppose an unbounded strictly increasing sequence of cheap dates has successive ratios tending to one. For fixed \(\delta>0\) and all large \(X\), it supplies a date to each subinterval of \([\sqrt X,X]\) of fixed multiplicative width \(1+\delta\), except possibly the two end intervals. Choosing every third such interval makes the selected dates pairwise separated by much more than \(\ln X\). There are \(\gg\ln X/\ln(1+\delta)\) of them. Take \(\delta\) small relative to the constant in the separated-date upper bound to exclude escape. Together with the cycle theorem this also characterizes convergence.

The hard remaining direction in every criterion is to prove an ordinary lower supply of near paths to 1. No such supply follows from the sublevel upper bound on a disjoint path. The scalar divergent-series criterion permits constructive or averaged lower estimates that only charge a sparse set of dates.
