# An effective ancestor-clock bound on the entire least-core-exponent-two branch

Let \(3q\) be the least bad multiple of three in PR205, and put \(s=(3q-1)/2\). In either the crossing or bounded-cycle alternative, let \(u\) be a lower bound on the smooth cores of all positive ancestors of the selected bad trajectory. The smooth core removes all factors of two and three. Suppose \(q\le3u\), as holds when \(9u\) is bad and \(u\) is the global least bad smooth core. Write \(\beta=377/(768\log_2 3)<.309715\).

* In the bounded alternative the primitive odd period satisfies \(p<2^{771}s^{.31}\). No such minimum exists for \(s\le2^{108,237,616}\).
* In the ordinary first-crossing alternative the orbit crosses the PR205 boundary \(6q\) within \(O(q^\beta)\) shortcut clocks. The same bound applies to the first repetition on the bounded alternative.
* If the reported irrationality exponent \(\mu(\log_2 3)\le3\) is used, the possible bounded-cycle minima have an absolute upper bound. This last upper bound is ineffective.

The counting proof uses finite integer arithmetic and the ordinary least-bad-integer and least-triple floors. The finite exclusion additionally uses the direct convergence verification and the audited binary continued-fraction prefix. The [four-source proof](CORE_FOUR_SOURCE.md) gives a stronger asymptotic period exponent of 0.30 using the fixed-place Subspace Theorem; the method here gives an explicit period multiplier and also applies to an open ordinary trajectory. [Source for the first crossing](https://github.com/GettysburgResearch/collatz/blob/32d722c5d5597846da5dad842c8ea15742abc176/research/astra-fixed-target-closure-20261124/ordinary/README.md) · [Global bad-integer floor](https://github.com/GettysburgResearch/collatz/blob/ec633e97/research/astra-unconventional-20261126/cycle/GOOD_NEIGHBORS.md) · [Finite clock certificate](LONG_CLOCK_EXCLUSIONS.md) · [Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11)

## Testing a true integer ancestor with a finite ternary clock

At ternary precision \(k\), start at zero modulo \(3^k\) and read any length-\(a\) word in the two formal raw maps \(r\mapsto r/2\) and \(r\mapsto(3r+1)/2\). Let \(d\) be its number of odd letters and \(B\) its numerator at zero, so its maps compose to \((3^d X+B)/2^a\). Suppose the terminal residue equals an actual positive bad integer \(x\) modulo \(3^k\).

For \(d\le k\), reversing the word from \(x\) now gives an actual positive integer \(v\), with \(3^{k-d}\mid v\). Indeed reverse a halving by doubling. At a reverse odd letter the output congruence gives an integral \((2y-1)/3\), positive and odd, and consumes one known ternary digit. If the original formal word used \(d>k\) odd letters, retain only its suffix of the last \(k\) odd letters and the intervening and trailing even letters. Its starting residue no longer affects the full output modulo \(3^k\), so the shortened word gives a true ancestor with exactly \(k\) odd letters. The omitted raw ticks only improve the height estimate below. This explains why the unrestricted shortest-clock test may allow every formal word.

For a nonempty word containing an odd letter,
\[
             2^a x=3^d v+B>3^d v.
\]
For the zero-odd case the weak inequality suffices. All ancestors are bad, so \(v\ge s\), and a multiple of three satisfies \(v\ge2s+1\). Also \(u\ge q/3=(2s+1)/9\), so \(v\ge3^{k-d}u\) when \(d\le k\). Hence a word of \(a\) ticks reaching the residue forces the corresponding lower bound for \(x/s\):
\[
\begin{array}{c|c}
  \text{allowed number of odd letters}&\text{lower bound}\cr
  \text{arbitrary} & 2\cdot3^{k-2}/2^a\cr
  d=k-1 & 2\cdot3^{k-1}/2^a\cr
  d=k & 3^k/2^a .
\end{array}                                                             \tag{1}
\]
These are ordinary ancestor inequalities, including for a nonperiodic target. A left-padding of even letters at the formal zero does not change the final residue or the odd count. For each row of (1), the search may therefore start just below the first tick budget whose bound falls below the entire physical ceiling.

The [integer verifier](check_core_source.cpp) splits each test into a forward prefix of at most twelve ticks and a reverse suffix. The forward numerator of a word increases from \(B\) to \(3B+2^t\) at an odd letter in position \(t\) and stays \(B\) at an even letter. Store all these prefix numerators modulo the possible remaining ternary powers and their possible odd counts. If the prefix length is \(h\), the reverse search stores \(r=2^h y\bmod 3^j\) at precision \(j\). Its even predecessor is \(2r\bmod3^j\). Its odd predecessor is \((2r-2^h)/3\bmod3^{j-1}\) when this division is integral. At the meeting point compare the scaled residue with the stored prefix numerators, including the odd count for the last two rows of (1). The replay compares this split calculation with literal enumeration for every split of every budget up to nine, every residue up to \(3^5\), and both unrestricted and prescribed feasible odd counts.

## The dictionary of actual binary odd words

Throughout a completed low-to-low run the odd values lie in \([s,(16s+7)/3]\). Each run starts at \(y=2^m a-1\) with \(3\nmid a\). The initial direct source \(3q\), and later entries congruent to one modulo three, both have this property. When the landing is still low it has another singleton exit, so \(3^m a\) is bad and \(a\ge u\). The inequalities in the [core-crest proof](CORE_FOUR_SOURCE.md) give \(m\le3\). The accelerated odd valuations are one or two; three consecutive ones are impossible, and the landing from two consecutive ones is the last odd state of an \(m=3\) run, \(18a-1\ge4s+1\).

One binary native word of length \(k\) fixes its terminal residue modulo \(3^k\), independent of its initial integer. Appending valuation \(e\) sends residue \(r\bmod3^{k-1}\) to \((3r+1)/2^e\bmod3^k\). For every surviving word the checker retains an enclosing interval for its terminal log-height \(\log_2(x/s)\). It intersects the physical interval, the height interval inherited from the word with its last letter deleted, the interval for its true suffix with the first letter deleted, the post-double-one lower bound, and the three ancestor-clock tests (1). A missing shorter word deletes all its extensions. These are necessary conditions, so all true words survive.

All log entries in the checker are integers in units of \(1/Q\), \(Q=10^9\), with \(\Gamma=1584962501\). The [rational logarithm enclosure](check_isolated_ones.py) gives \(|Q\log_2 3-\Gamma|<1\). The physical upper log is below \(2415038000/Q\) for \(s\ge2^{71}\), by \(\log_2(16/3)=4-\log_2 3\) and \(\log_2(1+7/(16s))<1/Q\). Each true native log increment differs from \((\Gamma-eQ)/Q\) by less than \(2/Q\), including its positive correction. In (1) the verifier subtracts \((k+4)/Q\) from each candidate log lower bound. No test relies on floating-point rounding.

There are 37,520 surviving words at 21 native dates. Two successive 21-words must overlap in twenty letters. To count 768 further edges, divide the fractional part of the initial log-height into 32 equal cells. In a cell with left endpoint \(f\), use \(\{f+t\Gamma/Q\}\) as nominal phase. The current true log-height belongs to the interval from that phase plus an integer grade to the same number plus \(1/32\), enlarged on both sides by \((2\cdot768+4)/Q\). The grade may be \(-1,0,1,2\) and changes by the nominal winding minus the native valuation. These statements follow by summing the true log increments, so no rank equidistribution is required. At each date the new 21-word must overlap the previous one and its height interval must meet the nominal phase-and-grade interval.

The integer transfer starts from all permitted histories and grades. Whenever a coefficient reaches \(2^{54}\), divide every positive coefficient by \(2^{16}\) rounding upward and keep the shared scale. Every target has at most two predecessors, so the intermediate unsigned 64-bit sums are valid. The final sums use 128-bit integers. All 32 phase cells need fewer than \(2^{372}\) paths apiece. Consequently fewer than \(2^{377}\) native 768-words occur, including the cost of choosing a phase cell. This count applies to words having 21 preceding native dates within the strip. For a cycle such dates are always available; on a finite path discard the first 21 dates before using the count.

## Period, first crossing and the finite range

Put \(j=\lceil\log_3(6s)\rceil\). A length-\(j\) native past fixes the actual terminal modulo \(3^j\), while all physical terminal odds lie in an interval shorter than \(3^j\). Divide that past into 768-edge blocks and a remainder. The number of possible terminals, when 21 preceding dates are available, is at most
\[
        2^{768+(377/768)j}<2^{771}s^\beta <2^{771}s^{.31}.
\]
Distinct cycle sites give the period bound. On an open PR205 low chain only the first \(j+21\) native dates lack the full past. Up to the first crossing or repetition the entries are distinct, so their number is \(O(q^\beta)\). Each completed interior run costs at most four raw ticks. The last crossing run costs at most \(1+\log_2(6q+1)\), and the recentered and direct paths differ by a fixed initial shift at their merger in the recentered case. This proves the deadline. The finitely many small \(s\) needed for these asymptotic statements do not affect the constants.

The earlier full bounded-cycle interval covers \(s\le2^{70,050,979}\). For \(z=\log_2s\) above that range and at most 108,237,616, the new upper bound gives \(\log_2p\le771+.31z\le33,554,432\). The [independent continued-fraction certificate](LONG_CLOCK_EXCLUSIONS.md) gives \(|A/p-\log_2 3|>1/(14,465,969p^2)\), where \(A\) is the total native valuation. Here \(14,465,969p^2<2s\) since \(24+2\cdot771+.62z<1+z\). This contradicts the positive product clock. The separate ineffective finiteness conclusion follows from \(\beta<1/3\) and the cited limiting irrationality exponent.

The standalone replay uses a C++17 compiler with unsigned 128-bit integers.

```sh
c++ -O3 -std=c++17 check_core_source.cpp -o /tmp/check-core-source
/tmp/check-core-source
```
