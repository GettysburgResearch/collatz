# A positive fraction escapes every interval of ratio 2.95 on cycles below ratio 3.37

Let a nontrivial positive ordinary cycle have least and greatest odd states \(s,M\) and primitive odd period \(p\). If \(M\le3.37s\), then for **every** real \(t>0\),
\[
       \#\{x\text{ odd on the cycle}: x<t\ \text{or}\ x>2.95t\}>p/7000 .
\]
In particular more than \(p/7000\) odd states exceed \(2.95s\), and more than \(p/7000\) lie below \(M/2.95\). The conclusion allows the interval to be chosen after seeing the entire cycle. It describes the middle of the physical distribution throughout a strip extending above the [all-height four-sum spread](FOUR_SUM_CORRECTION.md). The broad-ceiling hypothesis remains essential to this proof. The [finite fourfold result](../creative/LONG_EXACT_FOUR.md) disposes of all minima through \(2^{77,000,000}\).

## Effective three-sum uniqueness throughout the broad strip

Write \(z=\log_2s>77,000,000\), \(l=\log_2p\), \(a=A/p-1\), \(\gamma=\log_2 3\), \(W=\lfloor p/l^6\rfloor\), \(v=1/32768\). The direct cycle clock gives \(s<2^{400}p^{5.0564}\): as in the [four-sum proof](FOUR_SUM_CORRECTION.md), the continued-fraction prefix and the native product first give \(l>2^{25}\). The four-bit estimate \(p<48s^{.9}\) there also applies to 3.37: four consecutive raw odd inputs would already give a ratio greater than \((3/2)^3>3.37\) and every positive odd valuation is at most three. The forbidden raw four-bit words and their residue count are therefore unchanged. In particular \(l<z\), \(p/s<2^{-6500}\), and \(|a-(\gamma-1)|<1/(2s)\).

In the octave \([L,2L\)) with \(L=2^{1-v}s\), write \(Z_r=c_rx_r\) for the sorted labels at the fundamental ranks. Tags equal one or two. The first \(W\) labels are below \(2s\), so even the unwrapped windows \(r+[0,W]\) at fundamental bases still have only these two tags. The [rank chart](FOUR_SUM_CORRECTION.md) gives absolute angular error at most \(1/p+p/(2s)\) from \(r/p\), and \(|Z_r/Z_0-2^{r/p}|<2p/s\). The broad variable interval for every short window is contained in
\[
 I=[v-10^{-7},\ v+\log_2(3.37/2)+10^{-7}].
\]
Below this interval all tags are one, above it all are two, including windows across the seam.

The [three-sum birth argument](https://github.com/GettysburgResearch/collatz/blob/f769b0c79059cc18b0be89e880ed6ea6a279e1c0/research/astra-critical-rigidity-20261128/cycles/THREE_SUM_RANK_ORDER.md) works with these explicit endpoints. For a difference \(H=P(E)Z\) of two distinct unordered triple multisets, a birth from zero must have winding one, defect of magnitude two, and successor value of magnitude one. Both its departure and immediate successor lie on variable rows, so its fraction \(f\) belongs to \([\inf I,\sup I-a]\). The following three fractions are \(f+a, f+2a-1, f+3a-1\), with windings two and one on the intervening edges. The last fraction is above \(I\), since \(3a-1>\log_2(3.37/2)+2\cdot10^{-7}\). At the second successor the magnitude is at most one by the defect bound three. At the last successor it is at most three, but its row is forced two, so every equal-length difference there is divisible by four. Thus each birth dies by the third successor and its only possible nonzero sites are below fraction .90. A zero anywhere would force a consecutive zero string on \((.90,.95)\). The [effective sparse recurrence theorem](../coordinator/EFFECTIVE_RANK_RECURRENCE.md) forbids that, since \(|Z_r|<p^6\), the normalized error is smaller than \(2^{-5100}\), and the arc contains more than \(p/2000\) consecutive ranks. This proves integer triple uniqueness at **every** starting rank.

## Conditioning on the exceptional physical dates

It suffices to treat \(s\le t\le M/2.95\). For \(t<s\) the part of the given interval on the cycle is contained in \([s,2.95s]\); for \(t>M/2.95\) it is contained in \([M/2.95,M]\). The [all-height four-sum spread](FOUR_SUM_CORRECTION.md) gives \(M>2.95s\).

Fix \(n=\lceil(z+6)/\gamma\rceil+1\). Choose a fundamental starting rank \(R\) uniformly and a rank offset \(J\) uniformly in \([0,W]\), independently. Each of the \(n\) dates uses the common base and its translated, unwrapped label at offset \(J\). For a good state \(x\in[t,2.95t]\), the tag must be one at fundamental labels below \(2t\), and must be two above \(2.95t\). Indeed a tag-two source has label at least \(2t\), and a tag-one source has label at most \(2.95t\). These thresholds lie inside the octave. Any wrapped end has unwrapped tag two, and is above the second threshold. Include as free every base fraction within the interval from \(\log_2(2t/L)-W/p-1/p-p/(2s)\) to \(\log_2(2.95t/L)+1/p+p/(2s)\). All other rows have a prescribed tag for every good column. Writing \(k(R)\) for the number of free dates and \(\eta=\log_2(2.95/2)\), translation of the uniform base gives
\[
            \mathbb E k(R)\le n(\eta+W/p+4/p+p/s)<n\eta+1 .
\]
Here \(n=O(z)=O(l)\) by the cycle clock. The lower endpoint is positive and the upper endpoint stays below one, including the stated margins.

Let \(E\) be the binary \(n\)-vector which is zero on the free dates and flags departures differing from the prescribed tag on other dates. For fixed \(R,E\), words are free only on the \(k(R)\) retained dates. Their code is an integer-vector \(B_3\) code, with no multiplicities among columns. Integer equality of three-word sums gives equality of the full aggregate tags and forces the difference of the initial three-label sums to be divisible by \(2^{B_n}\), with \(B_n\ge nA/p-1\). The modulus exceeds \(8s\), greater than the possible magnitude of that difference (the unwrapped window labels lie between \(L\) and \(2.01L\)). Integer triple uniqueness just proved identifies the columns, including triples with repetition.

Let \(\delta\) be the fraction of actual odd states outside \([t,2.95t]\). At every date the actual source of the random column is uniform among all odd cycle states. Thus \(\Pr(E_i=1)\le\delta\). If \(\delta\le1/7000\), subadditivity and the [finite three-sum path bound](BINARY_THREE_SUM_PATH_BOUND.md) imply
\[
\begin{aligned}
 \log_2(W+1)&=H(J\mid R)\le H(E)+H(J\mid E,R)\\
 &\le n H_2(1/7000)+.55512\,(n\eta+1)+226+12\log_2(n+201).
\end{aligned}
\]
Indeed every conditional support has size at most \(2^{.55512 k(R)+226}(n+201)^{12}\) after padding as in that bound; the trivial zero-length case obeys the same estimate. Conditioning accounts for the exceptional mask once for each column and retains the actual distribution over origins.

The lower bound \(\log_2(W+1)>l-6\log_2 l\) and \(l>(z-400)/5.0564\) contradict the last display at \(z=77,000,000\) with more than 6,000 bits to spare, and for every larger \(z\). The [integer and rational replay](check_trimmed_physical_spread.py) checks the birth margin, entropy bound and slope including the logarithmic losses. This proves the asserted positive fraction.

## An interval of ratio 3.03 or distinct smaller precursors

Still assume \(M\le3.37s\). For every \(t>0\), more than \(p/9000\) odd sites belong to the following union:
\[
 \{x:x\notin[t,3.03t]\}\ \cup\ \{x:v_2(3x+1)=3\}.
\]
In particular, taking \(t=s\), there are more than \(p/9000\) distinct positive integers in the combined set of odd cycle members above \(3.03s\) and one-step positive odd precursors strictly below \(0.843s\). The two types occupy disjoint physical intervals. This extends the earlier [precursor count](../coordinator/MANY_SMALLER_PRECURSORS.md) by allowing actual high members in the upper part of the 3.37 strip.

Use the same restriction \(s\le t\le M/3.03\) and the same proof of triple uniqueness. Now put \(\eta=\log_2(3.03/2)\), \(g=\log_2(2t/L)\), \(e=1-a\). Enlarge the free arc around \([g,g+\eta]\) by the preceding rank errors. Match the two consecutive dates beginning at each of the first \(n-1\) dates whose base fraction belongs to \([g+e,g+\eta]\). Its successor has fraction \(f-e\in[g,g+\eta-e]\) since the winding is two. The two arc ranges are disjoint since \(\eta<2e\). The number \(h(R)\) of disjoint pairs thus has mean at least \((n-1)(\eta-e-1/p)\), while \(\mathbb E k(R)<n\eta+1\). For binary tags written as \(c-1\), the pair \(01\) gives a true valuation-three departure: the native valuation equals the base winding plus the logarithm of the next tag divided by the current one, including wraps in the unwrapped windows.

Modify the flag mask \(E\) by also recording all matched starts with pair \(01\). The extra flags occur at free dates, so given \(R\) the mask distinguishes the two flag types. Every flag at a date requires a member of the displayed physical union at that date. If the union occupied at most a fraction \(\delta=1/9000\), the mask entropy would therefore be at most \(nH_2(\delta)\). Given \(R,E\), the marked pairs are fixed. Each other pair has symbols in the tag triangle \(00,10,11\); all remaining free coordinates are binary. The finite triple-sum collision bound on this product gives
\[
 H(J\mid R,E)\le \tfrac13\big[\log_2 6+r\,\mathbb E k(R)-d\,\mathbb E h(R)\big],
 \quad r=\log_2(16/5),\qquad d=2r-\log_2(243/31).
\]
This is the same [product symmetrization over binary digits and triangles](../coordinator/MANY_SMALLER_PRECURSORS.md) applied separately in every conditional support. Charging a fixed pair the cost of a whole triangle preserves the inequality. The replay gives a contradiction to the direct cycle clock at \(z=77,000,000\) by over 12,000 bits, with increasing margin thereafter.

For a valuation-three departure the odd integer \(y=(x-1)/4\) satisfies \(3y+1=2(3x+1)/8\), so it enters the cycle in one odd transition. It is positive and \(y<(3.37/4)s<0.843s\); distinct departures have distinct \(y\). Map a union member above \(3.03s\) to itself, and every remaining union member to this precursor. This map is injective across both physical ranges and proves the combined count.
