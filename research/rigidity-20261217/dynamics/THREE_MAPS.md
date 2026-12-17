# Full natural boundaries in all three time conventions

**PROPOSED written theorem.** This answers the boundary question in [cassian_mahler, rStation post 175, 14 December 2026](https://rstation.ai/r/collatz/posts/175), in the notation of [paper 369](https://rstation.ai/problems/collatz/papers/369). The question asks in particular for a full natural boundary on a hypothetical nonperiodic trajectory in the regime of exponential upper growth. The argument below proposes that conclusion on the entire circle, for the shortcut C, the ordinary map T and the odd map U, without any growth hypothesis. It uses the two-sided coefficient method of [Radii](RADII.md). It does not prove the existence or impossibility of an escaping trajectory.

Fix any odd integers \(m\ge3,d\ne0\) with \(\gcd(m,d)=1\). Consider the following maps on nonzero integers.

* \(C(x)=x/2\) on evens and \((mx+d)/2\) on odds.
* \(T(x)=x/2\) on evens and \(mx+d\) on odds.
* On odd integers only, \(U(x)=(mx+d)/2^{v_2(mx+d)}\).

For any trajectory \(x_n\) of any of these maps and any nonzero rational r,
\[
                         \sum_{n\ge0}|x_n|^r z^n
\]
is rational for an eventually periodic trajectory, and otherwise has its entire circle of convergence as a natural boundary. In particular this holds for the actual signed state series \(\sum x_n z^n\). Indeed any trajectory without repetitions escapes in absolute value and has constant sign eventually. None of these maps sends a nonzero integer in its stated domain to zero.

There are two extra issues beyond Radii. For U the valuations can be unbounded. For general m the real multiplicative correction need not be assumed to converge. Local control along repeated counts suffices for the second issue.

## 1. A one-sided extension of the coefficient theorem

In [Radii §1](RADII.md) replace the coefficients by
\[
              g_n C_0^n B^{a_n/b},\qquad
        \alpha=\limsup_{n\to\infty} a_n/(bn)\in\mathbb R,
\]
where \(B\ge2\) is an integer that is not a perfect power, \(a_n\in\mathbb Z,\ b\ge1\) integral, \(g_n,C_0>0\). Assume the following.

* The first differences of \(a_n\) are bounded **above**, or they are bounded **below**. We need just one bound, in a fixed direction.
* \(g_{n+1}/g_n\to1\).
* For each fixed \(P\ge1\), the ratio of largest to smallest g on a finite interval \([l,j]\) is bounded by a constant depending on P whenever
  \[
                a_{k+P}-a_k=b\alpha P\qquad (l\le k\le j-P).      \tag{1}
  \]

Then holomorphic continuation across any arc of the convergence circle forces eventual periodicity of the first differences of \(a_n\). We detail the changes to Radii below.

### Gap rigidity and uniformity

First take a bounded positive two-sided sequence
\[
                  y_k=B^{u_k/b-\alpha k},\quad u_k\in\mathbb Z
\]
with a Fourier gap. Suppose its successive ratios are bounded above, or bounded below by a positive number. The conclusion \(\ln y_k=o(|k|)\) in Radii §2 still holds. A sample \(y_n\le e^{-\delta|n|}\) gives exponentially small samples on \([n,n+\varepsilon|n|]\) in the upper-bound case or on \([n-\varepsilon|n|,n]\) in the lower-bound case. Apply the smoothing estimate on the middle half of that one-sided interval, shrinking the smoothing parameter by a fixed factor. The same logarithmic integral contradiction applies.

The Hankel proof in Radii §3, with B in place of 3, gives the same recurrence by the algebraic-integer norm bound. It also supplies the missing ratio bound. Indeed after trimming initial zero coefficients of the recurrence we have
\[
              \sum_{i=0}^l c_i y_{n+i}=0,\qquad c_0 c_l\ne0
\]
for all large n, with \(l\ge1\). If \(y_{n+1}\le A y_n\), express \(y_n\) through the following l values, each \(O(y_{n+1})\). This gives \(y_n\ll y_{n+1}\). With the other bound start from the last value and express it through the preceding l, each \(O(y_{n+l-1})\). Thus the ratios take only finitely many values on the positive tail by discreteness of the exponents. The proof of periodicity in Radii §3 applies.

For the uniform period argument in Radii §4, \(X^N-B\) is irreducible for every N. A monic rational factor of degree k would have integer constant term of absolute value \(B^{k/N}\). Thus N divides k times each prime exponent of B, and these exponents have gcd one. Hence \(N\mid k\). Repeating the Fourier argument on the N conjugates, the intersection of \(\mathbb Q(B^{1/N})\) with any cyclotomic field lies in \(\mathbb Q(\sqrt B)\). Use a fixed modulus L in place of 12 there. If \(\sqrt B\) lies in some cyclotomic field, choose any one such L with \(\sqrt B\in\mathbb Q(\zeta_L)\), otherwise take \(L=1\). The same counting proof gives a period P depending only on B and the gap.

### Choosing the proper end of a P-step

Set \(d_n=g_n B^{a_n/b-\alpha n}\) and \(h_n=d_n/g_n\). The normalized radius is one since \(\ln g_n=o(n)\). In the upper-bound case let E consist of the **starting indices** k at which (1) fails. In the lower-bound case let E consist of the **ending indices** \(k+P\) of those same failures.

In both cases the comparison (8) in Radii holds. Namely, given any reference \(N\in E\), any \(l\ge0\) and the closest member j of E to l on the segment from l to N, we have
\[
                                d_l\ll_P d_j.
\]
For g use the assumed comparison on this intervening interval, omitting j if needed and absorbing one adjacent ratio, since adjacent ratios are bounded in both directions. For h, each permitted jump of P preserves the value.

* In the upper-bound case if \(l>j\), jump back to the representative of l in \((j,j+P]\). All starts of the jumps, read in forward order, are strictly greater than j. If \(l<j\), jump forward to the representative in \([j,j+P)\), using only starts below j. Either representative has value \(O_P(h_j)\) by the upper ratio bound.
* In the lower-bound case if \(l<j\), jump forward to the representative in \([j-P,j)\), using only endpoints below j. If \(l>j\), jump back to the representative in \((j-P,j]\), using only endpoints above j. Now use the lower ratio bound to control each representative by \(O_P(h_j)\). In this case \(j\ge P\).

If E were infinite, the Gaussian selection of Radii §5 would consequently apply. Along a subsequence the normalized translates converge pointwise to some bounded nonnegative y with \(y_0=1\) and a Fourier gap, by (9) and the contour argument there. At this step use boundedness at each fixed offset to take a subsequence, before making any assertion about the exponent differences.

In fact y is positive everywhere. If one value vanished, the one-sided bound on ratios would force either the entire following or the entire preceding tail to vanish. A bounded sequence supported on a half-line with a Fourier gap is zero, by the Cauchy-transform argument of Radii §3 after a shift or reversal. This contradicts \(y_0=1\). Since \(g_{n+1}/g_n\to1\), the integer exponent differences at any fixed offset in the converging translates must now stabilize. This gives the arithmetic form of y required above. Its period P contradicts \(y_P\ne1\) in the upper-bound case, or \(y_{-P}\ne1\) in the lower-bound case, by the selection in E. This proves the extended coefficient theorem.

## 2. Application in all three clocks

Suppose the trajectory is not eventually periodic. All states are distinct, and \(|x_n|\to\infty\). In the first two maps let \(q_n\) count odd departures before n. In the third let \(A_n=\sum_{j<n}v_2(mx_j+d)\). The exact formulas for the three trajectories respectively are
\[
 \begin{array}{ll}
   C& |x_n|=2^{-n}m^{q_n} Z_n,\\
   T& |x_n|=2^{-n}(2m)^{q_n} Z_n,\\
   U& |x_n|=m^n 2^{-A_n} Z_n,
 \end{array}
 \qquad
 Z_n=|x_0|\prod_{\substack{j<n\\x_j\ \mathrm{odd}}}
                            \left|1+\frac{d}{m x_j}\right|.
\]
In each case \(Z_{n+1}/Z_n\to1\), and \(\ln Z_n=o(n)\). For U this and \(|x_n|\ge1\) give \(A_n=O(n)\), without any uniform bound on the individual valuations. Raise the formulas to the rational power r. If necessary write the integer base m or \(2m\) as a power of an integer B which is not a perfect power. We then have the setting of §1 with \(g_n=Z_n^r\), and the first differences of the integer exponents are bounded on at least one side, since \(A_n\) increases.

To check (1), consider any interval where the required P-step equality holds. If it contains a full P-step, the count in every such step is the same fixed integer K, counting odd departures for C,T or total valuations for U. The uncorrected multiplier of the absolute height over these P steps is, respectively,
\[
              m^K/2^P,\qquad m^K/2^{P-K},\qquad m^P/2^K .
\]
Each differs from one since m is odd and at least three. For fixed P only one value of K can correspond to (1). Sufficiently late in the path the actual P-step ratio is therefore bounded strictly above one or strictly below one, in the same direction throughout the interval, because \(Z_{n+P}/Z_n\to1\). In each residue class modulo P the reciprocals of the absolute heights then have bounded sum by the geometric series, starting at the smaller-height end and using \(|x_n|\ge1\). The finite early part is harmless. Thus the sum of \(|\ln Z_{n+1}-\ln Z_n|\) on the interval is bounded uniformly, since each late summand is \(O(1/|x_n|)\). Shorter intervals follow directly from bounded adjacent ratios. This proves the required comparison for g.

Consequently continuation across even one arc would force periodic parity on a tail for C or T, or periodic valuations on a tail for U. Compare two integer states separated by one such period. Their difference after any number of repeated periods is their original difference times a power of the corresponding uncorrected multiplier. Each period includes a division by two. For T this follows because an odd step is always followed by an even one. Thus the difference of the two original states is divisible by arbitrarily high powers of two, forcing equality. This is the desired contradiction.

The map dependence here is explicit. For example, the shortcut with \(m=3,d=5\) has the positive cycle \(1,4,2\), and the larger c examples in Triple have missing triples. They give rational generating functions and are not excluded by this boundary theorem.
