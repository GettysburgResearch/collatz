# A sharper high-floor correction from occupation at fixed odd clocks

**PROPOSED.** Every finite simple positive shortcut trajectory all of whose states exceed \(B=2^{68}\) has log correction
\[
 \sum_{u\text{ odd departure}}\log(1+1/(3u))<9/100 .
\]
This is an independent, weaker finite arithmetic bound. It improves the numerical estimate used in PR227 alone. It offers **no new best bound for comparisons or high-floor paths**, even at the smaller floor used here. Nikzad, Frinkle and Bagherzadeh, [Lemma 2.20](https://hexagonmath.org/pdf/2611.00033v1), already bound the sum of odd reciprocals by 9/50 for every finite nonrepeating path with inputs above 28,019,077,177,231,758,495, which is less than 2^68. Their log correction bound is therefore below 0.06 under weaker hypotheses. [PR224's full argument](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_c/JOINT_ESCAPE_AND_CYCLE_LOSS_BUDGET.md), using the published convergence floor 2^71, gives 0.023834600775 for the combined loss budget of all escaping components and extra cycles. Our method's distinguishing feature is a short explicit calculation with fixed odd clocks. The numerical sharpening direction is retired.

Use \(U(u)=(3u+1)/2^{v_2(3u+1)}\) on odd positive integers. All its outputs are prime to three. Remove at most the first odd departure from a given simple segment if divisible by three. For the remaining finite odd sequence of distinct units larger than \(B\), write \(F(x)\) for the number strictly below \(x\). Fix grid values \(B\le h<x\), and an integer clock \(1\le k\le512\). Keep all indices with \(k\) successors remaining. When \(y=U^k(u)<h\), the possible endpoints are distinct, on this same segment, so they cost at most \(F(h)\) in total. The final at most \(k\) omitted indices cost \(k\). For every remaining \(B<u<x\) let \(s\) be the sum of the first \(k\) halving valuations. Then
\[
 h\le y\le 2^{-s}(3+B^{-1})^k u
       \le 2^{-s}3^k (1+2k/B)u.
\]
The last inequality follows from \((1+1/(3B))^k\le(1-k/(3B))^{-1}\) by the binomial series and \(k\le512\). Put \(D=3^k(B+2k)\). Thus \(2^s\le xD/(hB)\), and the candidate sources lie in \([\max(B+1,\lceil2^shB/D\rceil),x)\). Each of the \(\binom{s-1}{k-1}\) valuation compositions prescribes one odd residue modulo \(2^{s+1}\): for each next exact valuation the new free bits in the source pass through an odd multiplier, including the final bit enforcing an odd endpoint. Equivalently, for the word's integer affine constant \(c\) the single congruence \(3^k u+c\equiv2^s\pmod{2^{s+1}}\) recursively enforces every intermediate odd departure. In an integer interval of length \(d\), this class supplies at most \(T=\lceil d/2^{s+1}\rceil\) consecutive members; at most \(\lceil2T/3\rceil\) are ternary units. Summing the resulting bound over all allowed totals yields \(F(x)\le k+F(h)+E(x,h,k)\). Neither stochastic independence nor stationarity is used.

The checker inducts on grid values \(2^n a/2\) for \(a=2,3\), including the final \(2^{512}\). On each interval \([l,x]\) integrate \(F(t)/t^2\) using its endpoint upper bound. Adding \(F(2^{512})/2^{512}\) bounds the contribution of all unit states below the final grid height to the reciprocal sum; the value at a single endpoint in the integral is immaterial.

For the remaining octave \([2^n,2^{n+1})\), \(n\ge512\), use \(q=\lceil3n/5\rceil\). Discard at most \(q\le n\) terminal indices. If \(S_q\ge n\), the remaining points have distinct positive endpoints below \(2(3+B^{-1})^q\). Otherwise their first \(n\) shortcut parities contain at least \(q\) ones. Every length-\(n\) word occurs exactly once on the whole octave by the elementary parity bijection. The count of this second case is at most \((5/2)^n(3/2)^{-q}\) by binomial weighting. Divide by \(2^n\) and sum. With \(A=3+B^{-1}\) the resulting tail is at most
\[
 (2n_0+2)2^{-n_0}
 +2A(967/1000)^{n_0}/(1-967/1000)
 +(981/1000)^{n_0}/(1-981/1000),\quad n_0=512.
\]
The two exponential comparisons are checked by raising to the fifth power. The removed first nonunit costs at most \(1/B\). Finally \(\log(1+1/(3u))\le1/(3u)\).

For PR227's scalar comparisons, two arms end together at the same raw clock with native-minus-rival odd count \(r\). Their starting ratio \(v/(3^r x)\) equals the native correction product divided by the rival correction product. In an escaping component the rival is simple and stays above the verified floor, hence this ratio exceeds \(e^{-0.09}>0.91\). For a source on a nonstandard cycle, truncate to the earliest meeting as in the [PR227 proof](https://github.com/GettysburgResearch/collatz/blob/9b5e82c9a2eaf61f33d11027ec8e0db428aed129/research/edit-cover-20261130/explorer_b/MACROSCOPIC_SCALAR_COMPARISONS_AND_ESCAPE.md). This yields a simple rival before the meeting and preserves the grade difference. The old [raw-clock certificate](https://github.com/GettysburgResearch/collatz/blob/9b5e82c9a2eaf61f33d11027ec8e0db428aed129/research/edit-cover-20261130/coordinator/check_high_floor_correction.py) also uses occupancy descent. The new computation closes its recurrence on odd ternary units at a common odd clock and counts each possible valuation total in its actual truncated source interval.

Run `python check_odd_occupation.py` for the exact rational certificate. This does not replay the exhaustive verification below \(2^{68}\).
