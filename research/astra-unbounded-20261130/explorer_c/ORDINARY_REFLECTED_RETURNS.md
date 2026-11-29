# Positive returns to reflected signed predecessors

Use the raw shortcut \(T(n)=n/2\) for even \(n\), \(T(n)=(3n+1)/2\) for odd \(n\), at signed or positive ordinary integers as indicated. Let \(D\) be the magnitudes \(m\ge1\) for which \(-m\) reaches \(-1\), and \(k(m)\) the number of even departures before its first visit. For any fixed integer \(c\ge2\) define the positive set
\[
                     Y_c=\{c2^{k(m)}-m:m\in D\}.
\]
These are the actual positive coordinates at grade zero in the [mixed component construction](ATOMIC_MIXED_COMPONENTS.md) when \(3\nmid c\). The positive results below apply to every \(c\ge2\).

**Written conclusions.** A positive orbit with future floor \(B\) can hit \(Y_c\) only in a shrinking one-sided neighborhood of a single dyadic mantissa. Successive hits at distinct odd dates are separated by a positive power of \(B\), including on all hypothetical high positive cycles. If \(y\in Y_c\) survives strictly below-start descent through its own specified clock, then \(y\) is within \(O_c(y^{\log_3 2})\) of its dyadic center. An exact same-clock inverse test can produce a smaller positive merger. An infinite arithmetic progression defeats even the stronger test allowing every competing odd grade through one specified clock.

## The positive and signed clocks

Write \(k=k(m)\), \(y=c2^k-m\). The signed and positive sources agree modulo \(2^k\); at raw times \(0\le t\le k\), let \(q_t\) be their common accumulated odd count and write \(T^t(-m)=-m_t\). Then
\[
 T^t(y)=c\,2^{k-t}3^{q_t}-m_t,\qquad
 k(m_t)=k-t+q_t,\qquad 1\le m_t\le 2^{\,k-t+q_t}.                   \tag{1}
\]
For \(t\le k\), the signed path remains before or at its first visit to \(-1\), since that visit takes at least \(k\) steps. The formula for \(k(m_t)\) counts already-used evens; the upper bound follows from the fact that signed odd steps before hitting \(-1\) do not shrink magnitude. At \(t=k\), write \(j=q_k\) and \(u=m_k\). The true positive endpoint and the signed partner satisfy
\[
               T^k(y)=c3^j-u,\qquad k(u)=j,\qquad u\le2^j.            \tag{2}
\]
This is stronger than agreement of a coefficient or a residue.

A raw word with \(j\) odds at zero-based locations \(t_1<\cdots<t_j\) has affine map \((3^j x+C)/2^k\), \(C=\sum_{r=1}^j 2^{t_r}3^{j-r}\). The bound \(t_r\le k-j+r-1\) gives \(C/(2^k3^j)<2^{-j}\) for \(j\ge1\), and the bound also holds for \(j=0\) with zero constant. The signed path in (2) now gives
\[
                  \frac{m}{2^k}=\frac{u}{3^j}+\frac{C}{2^k3^j}
                       \le (2/3)^j+2^{-j}.                           \tag{3}
\]
Since \(m\le2^k\), the heights \(y\) lie in \([(c-1)2^k,c2^k)\). These intervals are disjoint for the possible integer values, also when \(c=2\).

If \(T^k(y)\ge y\), then (2) gives \(3^j\ge (1-1/c)2^k\), and (3) yields
\[
                       c2^k-y=m\ll_c y^{\log_3 2}.                   \tag{4}
\]
This conclusion requires only the terminal comparison. In particular every gate outside these power-width windows descends before or at the declared clock. The exponent in (4) comes from \(1-\log_3(3/2)=\log_3 2\). It does not assert that the points inside the windows survive.

More generally suppose the future raw path from \(y\) stays at or above \(B\ge2\) at least through time \(k\). Then \(c3^j\ge B\) by (2). With \(\beta=\log_3(3/2)\), (3) implies
\[
 0< \log_2(c2^k)-\log_2 y\ll_c B^{-\beta}.                           \tag{5}
\]
The inequality uses \(m/(c2^k)\le1/2\). Suppose two positive odd states belonging to \(Y_c\) are separated by \(s\ge1\) accelerated odd steps and their paths, including the two clocks required by (5), stay above the same \(B\). This includes each pair in an orbit of future floor \(B\) and each pair on a cycle of minimum \(B\). The raw even steps only change \(\log_2\)-height by integers. Summing the odd corrections gives
\[
 \|s\log_2 3\|_{\mathbf R/\mathbf Z}
     \ll_c B^{-\beta}+s/B.                                            \tag{6}
\]
The \(s\) terms are \(\log_2(1+1/(3x_i))\) with odd \(x_i\ge B\).

Even the integer gap \(|3^s-2^h|\ge1\) gives \(s\gg_c\log B\) at large \(B\). The standard fixed-logarithm lower bound gives effective constants \(a>0,\nu\ge1\) with \(\|s\log_2 3\|\ge a s^{-\nu}\). If the first term on the right of (6) dominates this lower bound up to a factor of two then \(s\gg_c B^{\beta/\nu}\). Otherwise the second gives \(s\gg_c B^{1/(\nu+1)}\), which is at least as strong because \(\beta<1/2\). Thus successive marked odd sites are separated by \(\gg_c B^{\beta/\nu}\) odd steps, even allowing a whole lap for a single marked cycle phase. In particular the marked odd dates on every ordinary escaping trajectory have upper Banach density zero: on any sufficiently late tail the future floor tends to infinity. This only establishes gaps tending to infinity, which still permit infinitely many visits. The arithmetic lower bound uses the fixed, multiplicatively independent rational bases 2 and 3 and a nearest-integer coefficient \(h=O(s)\). [Gouillon, explicit lower bounds for linear forms in two logarithms](https://doi.org/10.5802/jtnb.537).

## A genuinely smaller positive merger and a failed universal version

At the signed endpoint \(-u\) in (2) take any legal inverse word with exactly \(j\) odd steps, raw length \(d\), and signed source \(-v\). Since the signed endpoint reaches \(-1\), \(v\in D\) and \(k(v)=k(u)+d-j=d\), provided the signed prefix does not leave \(-1\) in forward time before its designated endpoint. This proviso holds automatically for \(u\ne1\); for \(u=1\), a padded all-odd suffix at the fixed point changes no even count. At the positive endpoint \(c3^j-u\) the same inverse is legal, with source \(c2^d-v>0\), by affine inversion. It reaches exactly the same ordinary endpoint, and \(d<k\) or \(d=k,\ v>m\) supplies a strictly smaller positive initial value. For \(d<k\) use the disjoint height bands above. This test uses the whole signed inverse word, including its endpoint and all integral steps.

The test cannot always succeed even after including competitors of arbitrary odd grade. Take \(m=97,\ k=13\); its first 13 signed steps use \(j=9\) odd branches and end at \(-230\), which has 9 remaining even departures before \(-1\). For **every** integer \(c\ge2\), the ordinary source \(y=8192c-97\) stays strictly above its start through all 13 proper positive dates. Its terminal state is \(19683c-230\). No smaller positive integer can reach that terminal state by raw step 13, even at a different grade. For the first assertion, the thirteen exact grades are \(1,2,3,4,5,5,6,7,7,7,8,9,9\); \(3^{q_t}>2^t\) at each date. For the second, split \(c=c_0+81h\), \(2\le c_0\le82,\ h\ge0\), and enumerate the actual inverse tree through depth 13 at each base. When extending \(h\), every branch numerator shift has the required \(3^{13}\) in the terminal lift, hence all eligibility choices are unchanged. Every affine source base is at least \(8192c_0-97\) and every slope per increment of \(h\) is at least \(81\cdot8192\), as the exact checker verifies. In particular a smaller source cannot meet an earlier point by that point's own deadline, since continuation would give an arrival by step 13. The obstruction concerns this deadline alone.

## Cardinality and the ordinary specialization of the partition sum

At a fixed even count \(k\), divide the signed roots by their number \(q\) of odd steps before first arrival at \(-1\). If \(q\ge k/4\), then \(m\le2^k(3/4)^q\): every one of these odd departures has magnitude at least three and multiplies magnitude by at least \(4/3\). There are at most \(2^k(3/4)^{k/4}\) such integers. For \(q<k/4\) each word of \(k+q\) steps determines at most one source, so their number is at most
\[
 \sum_{q\le k/4}\binom{k+q}{q}\le5^{k/4}(1-1/5)^{-k-1}.
\]
Both exponential bases are strictly less than \(15/8\), as can be checked after raising to the fourth power. Therefore
\[
 \#\{m\in D:k(m)=k\}\ll(15/8)^k,\qquad
 \#(Y_c\cap[1,X])\ll_c X^{\log_2(15/8)}.                             \tag{7}
\]
In particular the \(A_p,B_p\) in (3) of the companion theorem are finite and continuous through \(p=1\). Its Haar mean has a simple pole from the right there with residue \(3B_1/(4\log(2/\sqrt3))\).

For \(3\nmid c\), the whole negative-grade part of that partition sum at this **ordinary ternary parameter** equals the following positive-orbit series:
\[
 \sum_{n\ge1} n^{-p}
 \sum_{\substack{t\ge1:\ T^{t-1}n\ {\rm odd}\\ T^t n=y_m\in Y_c}}
 \left(\frac{y_m}{2^{k(m)}}\right)^p
 \left(\prod_{\substack{0\le i<t\\ T^in\ {\rm odd}}}
       \left(1+\frac1{3T^in}\right)^{-1}\right)^p .                    \tag{8}
\]
Here \(y_m=c2^{k(m)}-m\); its magnitude uniquely determines \(k(m)\), and then \(m\). Indeed a legal first-entry inverse word ending in an odd letter at \(y_m\) has a unique ordinary positive source \(n\). Its slope \(\Lambda=3^q/2^t\) satisfies \(\Lambda n/y_m\) equal to the product in (8). Conversely each of the displayed visits gives the distinct mixed source with that first-entry word. The external uniform reciprocal packing on distinct positive orbit segments implies that along an escaping orbit the product is bounded below by a positive absolute constant. Thus infinite visits by one escaping positive orbit at the specified odd-predecessor landings would force divergence of (8) at every \(p>1\). A priori Haar almost-sure finiteness does not give finiteness at any specified ordinary parameter. The return separation (6) leaves that pointwise question open. [Weaver, uniform interval compression and its reciprocal consequence](https://rstation.ai/problems/collatz/papers/28/v3).

The finite checker replays the signed trajectory, the 81 full inverse branches-of-parameters through 13 steps (20,979 nodes altogether), the base and slope lower bounds, and the two rational fourth-power comparisons used in (7). The infinite estimates are written proofs. [Checker](check_reflected_returns.py) · [Exact counts](../../../reports/astra-unbounded-20261130/explorer_c/reflected-return-check.json).
