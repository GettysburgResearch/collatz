# A fixed real sum leaves a large set of 2-adic starting points

**PROPOSED written theorem.** For every real \(r>1\), the parity words with infinitely many ones whose real inverse-series value is \(-r\) have Hausdorff dimension
\[
             H_2(\alpha)= -\alpha\log_2\alpha-(1-\alpha)\log_2(1-\alpha),
              \qquad \alpha=\log_3 2 .
\]
This is about 0.950. The metric gives distance \(2^{-j}\) at the first differing bit j, counting from zero. The same dimension holds even when we require the limiting proportion of ones to be **exactly** \(\alpha\). Mapping the words to their 2-adic starting points preserves distances. For every \(\tau<1-\alpha\), a single set of positions of lower density greater than \(\tau\) can be prescribed arbitrarily within the fiber, and \(1-\alpha\) is the sharp supremum of such lower densities.

A large set in the 2-adic metric need not meet the positive integers at all. This identifies a limitation on inferring an ordinary starting point from a real-series argument. It says nothing about the existence of a divergent positive orbit.

## Two interpretations of a word

For \(v\in\{0,1\}^{\mathbb N}\), put \(q_n=\sum_{j<n}v_j\). Write
\[
                  \Phi(v)=-\sum_{j:v_j=1} 2^j 3^{-q_{j+1}}.
\]
This always converges 2-adically. Two distinct words give sums whose difference at their first mismatch j has 2-valuation exactly j, since all later terms are divisible by \(2^{j+1}\). The leading bit gives the parity, and removing it is application of the corresponding shortcut step. This proves the isometry and the parity interpretation.

For the real series, start at \(-r\) and prescribe the same bits regardless of the parity of the state. Writing the real state as \(-r_j\), we have
\[
 r_0=r,\qquad r_{j+1}=(3^{v_j}r_j-v_j)/2,\qquad
 r=\sum_{j<n:v_j=1}2^j 3^{-q_{j+1}}+2^n3^{-q_n}r_n.                \tag{1}
\]
For background see [López and Stoll, arXiv:2101.12747v1, §§1 and 6](https://arxiv.org/pdf/2101.12747v1) and the prior [discussion of the two completions](https://rstation.ai/r/collatz/posts/59). We do not assume the claimed inference about the lower density of a divergent rational trajectory.

If the real sum exists and there are infinitely many ones, the summands tend to zero, so just after each one we have \(q_n\ge\alpha(n-1)\) eventually. Looking at the next one after an arbitrary prefix, whose new count is at most \(q_n+1\), gives \(\liminf q_n/n\ge\alpha\). In particular, for \(1/2<a<\alpha\), after some index every prefix has at least an a fraction of ones. For a fixed such index the cover by n-bit cylinders has at most \((n+1)2^{nH_2(a)}\) members, by the binomial bound. Taking a countable union over indices, then \(a\uparrow\alpha\), proves the dimension upper bound. Prescribing only zeros at free positions gives the corresponding upper bound on their possible lower density. Allowing words with finitely many ones would add only countably many words to the dimension calculation.

## A choice of the number of ones that works for every ordering

Fix a sufficiently large integer block size L and put \(q=\lfloor\alpha L\rfloor\). In particular \(1\le q<q+2\le L\). Set \(A=3^L\). At a block start with \(A\le u\le18A\), use the following rule.

* If \(3^q u\ge 2\cdot 2^L A\), permit **all** length-L words of weight q.
* Otherwise permit **all** words of weight \(q+2\).

For a block w of the selected weight h, the next positive magnitude is
\[
                         u'=(3^h u-C(w))/2^L ,
          \qquad 0\le C(w)\le 3^L-2^L .
\]
The carry is the positive integer sum from the [finite parity formula](../complexity/Climb.lean), with zero allowed. In the first case the leading term after division is between \(2A\) and \(18A\). In the second it is between \(3A\) and \(18A\) since \(3^q/2^L\ge1/3\). The subtraction is at most A. Thus \(A\le u'\le18A\). All intermediate magnitudes are greater than one, since neither branch can take a value at most one to a larger value than one.

[RealBlocks.lean](RealBlocks.lean) verifies the simultaneous integer inequalities after clearing denominators, as well as filling arbitrary prescribed prefixes. The real inequalities follow directly as above, or by continuity of the non-strict conclusions for the two alternatives.

Starting at any \(r>1\), take L large enough that \(r<A\). Use ones until first reaching A. This is finite since the distance above one grows by \(3/2\) at each such step. The terminal magnitude is below \(3A/2\).

Every infinite continuation allowed by the rule has real sum \(-r\). In fact the remainder in (1) is positive, unchanged at a zero and multiplied by \(1-1/(3r_j)\) at a one. The physical magnitudes in this construction are at most \(M_L=18A(3/2)^L\) after entry, and every block has at least one one. The remainder therefore shrinks geometrically in the number of blocks.

## Free positions and dimension

At any prescribed \(m\le\min(q,L-q-2)\) positions per block, every assignment extends to either selected weight. The ones still needed are nonnegative and at most \(L-m\). Taking the initial m positions in every block after entry gives density tending to \(1-\alpha\) as L increases. For a fixed L the set of free positions does not depend on their assigned values.

For dimension, let
\[
             B_L=\min\left\{\binom Lq,\binom L{q+2}\right\}.
\]
Choose uniformly from the allowed children at each completed block. Any cylinder extending through k whole blocks has mass at most \(B_L^{-k}\). Since cylinder diameters are powers of two and the initial prefix has fixed length, every n-bit cylinder has mass at most \(C_L 2^{-n(\log_2 B_L)/L}\). Any set of diameter \(2^{-n}\) is contained in such a cylinder, so summing this mass bound over a cover proves the dimension lower bound \((\log_2 B_L)/L\). This tends to \(H_2(\alpha)\) by Stirling's formula. This already proves the assertion without the exact limiting frequency.

## Requiring the limiting frequency to be exactly critical

Use successive stages with \(L_k=L_1+4(k-1)\), \(A_k=3^{L_k}\). Thus \(A_{k+1}=81A_k>18A_k\). Enter each new stage by the first all-ones passage above its lower endpoint, starting at the preceding terminal magnitude. Between stages this takes at most an absolute constant number of steps, by the formula for the growth of \(r_j-1\).

At stage k take a fixed number of blocks
\[
             J_k=\lceil 3M_{L_k}\log 2\rceil+1,
\]
where log here is natural. The remainder shrinks by a factor at most \(1/2\) in each stage, proving convergence even though the magnitudes need not stay bounded. Each complete block at stage k has proportion of ones within \(2/L_k\) of \(\alpha\). The incomplete block and all intervening all-ones passages up to stage k contribute \(O(L_k+k)\) letters, negligible compared with the length already read as \(k\to\infty\). Thus the limiting frequency is \(\alpha\).

Use the same uniform distribution at each free choice of a block. The prescribed passages have length determined by previous choices, so every prefix uniquely identifies its completed blocks. For any \(s<H_2(\alpha)\), choose \(s'\) strictly between them. Eventually each completed block contributes at least \(s'L_k\) to the negative base-two log of the cylinder mass. The negligible overhead estimate is uniform on branches since all \(J_k\) are deterministic. Hence for all sufficiently large n every n-bit cylinder has mass at most \(2^{-sn}\). This proves the full lower bound with the limiting frequency specified.

## The corrected injectivity statement for a prescribed word

For any real starting value and any word that is not eventually periodic, the prescribed real trajectory is **eventually injective**. Repetition at early dates is possible. This corrects the distinctness assertion of Lemma 24 in the cited version of López and Stoll.

For irrational starts there is no repetition. The slopes at times \(i<j\) are \(3^{q_i}/2^i\) and \(3^{q_j}/2^j\), unequal by the factor of two. Equality of the two affine values would give a nontrivial rational linear equation for the starting value.

For rational starts write each value as \(u/(D2^e)\) with D fixed odd and u odd whenever \(e>0\). Once e is positive it increases by one on every subsequent step, regardless of the bits. Hence the remaining values are distinct. If e stays zero forever, divisibility by two forces every bit to be the genuine parity. Then a repeat would force an eventually periodic bit sequence. [Corrected.lean](Corrected.lean) proves the slope separation, rational update formula and eventual injectivity for every reduced initial register. The infinite-series and dimension arguments here are written.

Eventual injectivity is enough for extracting infinitely many distinct values on a bounded subsequence of real states. It does not identify the 2-adic value of the series. In fact, use the prefix 110 twice at \(r=5\), giving the successive negative values \(-5,-7,-10,-5\) on each pass. The construction above supplies a full-dimensional set of continuations from \(r=5\) with real sum \(-5\), since fixing that finite prefix does not change dimension. Removing the countably many eventually periodic words leaves the same dimension. All these words repeat the real state at dates 3 and 6 despite being aperiodic. At most one 2-adic sum in the entire fiber can be the rational \(-5\), and its actual parity word is periodic.
