# A power of the period many physical three-step crests

Let a positive ordinary cycle have least odd site \(s>1\), greatest odd site at most \((16s+7)/3\), primitive odd period \(p\), and all accelerated valuations in \(\{1,2\}\). Suppose every maximal raw odd run has length at most three. Write \(B\) for the number of length-three runs on one circuit. Then, along any family with \(p\longrightarrow\infty\),
\[
 \liminf\frac{\log B}{\log p}\ge \frac{1-.192\cdot5.17}{3}=0.00245333\ldots .
\]
With the audited Woods two-logarithm input the lower bound is
\[
                  (1-.192\cdot5.055)/3=0.00981333\ldots .
\]
The weaker clock uses the published Chebyshev estimate underlying the explicit cubic proof. Both conclusions also use the cited Voutier and Mann bounds. The [isolated-ones theorem](../cycles/ISOLATED_ONES_EXCLUSION.md) ensures \(B\ge1\) at every height. This result controls how many distinct ordinary crests a large hypothetical cycle must supply. No effective onset for the displayed power estimates is claimed. [Cubic clock](../coordinator/ELEMENTARY_CYCLE_CLOCK.md) · [Alternative clock audit](../square/WOODS_ALL_HEIGHT_AUDIT.md)

In particular, suppose the least smooth cofactor of any bad integer is \(u\), with \(9u\) bad and \(3u\) good, and the least bad multiple of three has the bounded PR205 alternative. There are at least \(B\) **distinct** odd ternary units \(a\in[u,4u/3]\) with
\[
        a,\ 3a,\ 9a\text{ good},\qquad 27a-1,\ 27a\text{ bad}.
\]
Indeed every cycle odd-run entry \(y=2^m a-1\) has \(3^m a\) bad, by two successive singleton exits, so \(a\ge u\). Its last odd site is \(2\cdot3^{m-1}a-1\). The least bad multiple is \(2s+1\le9u\). If \(m\ge4\), that last odd site is at least \(54u-1>(16s+7)/3\). Thus all runs have length at most three. At each triple run the native odds are \(8a-1,12a-1,18a-1\). Their upper neighbors are all good, and \(18a-1\le(16s+7)/3\) gives \(a\le4u/3+1/27\), hence \(a\le4u/3\) by integrality. Each entry is one modulo six, so \(a\) is a ternary unit. The next entry \((27a-1)/2\) is bad and has a singleton exit, so \(27a\) is bad. Distinct entries have distinct \(a\). [Least-core selector](../coordinator/LEAST_CORE_CROSSING.md) · [Good neighbors of ordinary cycle phases](https://github.com/GettysburgResearch/collatz/blob/3fa7ef4a0011b35447a70f587b400878d5ea8ebe/research/astra-unconventional-20261126/cycle/GOOD_NEIGHBORS.md)

## Keeping different triple runs apart across columns

Use the folded chart and notation of the isolated-ones proof. Put \(\ell=\log_2p\). Fold each native odd value \(x\) to \(Z=cx\) in \([15s/4,15s/2)\). In a spatial window of diameter at most \(p/\ell^6\) the unwrapped tags \(c\) are one, two or four. Write \(Y=(Z-c)/4\). On the common winding \(b\) at a true edge of valuation \(e\),
\[
              2^bY'=3Y+d,\qquad d=(c/2)\mathbf1_{e=1}.
\]
For any four columns let \(H=Y_1+Y_2-Y_3-Y_4\). The signed digit difference has magnitude at most four. Opposite strict signs of \(H\) cannot be consecutive since the only potential opposite-sign numerator at magnitude one is indivisible by two.

Call the second of two consecutive valuation-one edges a gate. There are exactly \(B\) gates because three consecutive ones are excluded by the run bound. The following finite assertions hold for the same expanded tag calendar as in the isolated-ones proof.

1. Starting from \(H=0\), if at most one specified column may use gates, then \(|H|\le8\) for arbitrarily many subsequent dates. The specified column may use any number of gates.
2. During a gate-free interval on all four columns, a trace staying in \([-8,8]\) must hit zero within 80 dates.
3. If the trace stays in this band and all columns are gate-free during the 90 dates on either side of a row with folded rank fraction in \([.031,.039]\), then \(H=0\) there.

The first two assertions use a finite overestimate with 8,192 equal cells on the phase circle. One step moves a cell by the integer part of \(8192(\log_2 3-1)\) or by one more. The true increment differs from \(\log_2 3-1\) by less than \(1/(2s)\), which preserves this integer part on the large-height tail. Winding and tag masks include every intersecting cell and an extra margin. A column stores its tag and the number of preceding ones, capped at two. An ordinary column prohibits a second one, and the specified column prohibits a third one. The current integer congruences are exactly those of the isolated-ones proof. In particular the four-arm transition keeps the signed residue modulo the minimum of the four physical powers of two, then keeps only integral quotients. Ternary initial residues use the preceding-one flag. At the initial date, retaining flag one in place of an actual run of two only enlarges continuations.

The reachability calculation from all ternary-compatible zeros stabilizes in 79 rounds, reaches 3,270,647 pairs of a grid cell and a state, and has maximum magnitude eight without a magnitude cutoff. Changing signs handles a distinguished negative column. The gate-free check starts from every positive value through eight, drops exits from the given band and all zero contacts, and is empty at date 80. The negative case follows by sign exchange. Assertion 3 reuses the 21 two-sided arc calendars of the preceding proof with the larger cap eight. [Exact replay](check_many_three_crests.py) · [Physical digit restrictions and arc coordinates](../cycles/ISOLATED_ONES_EXCLUSION.md)

It suffices to treat \(1\le B\le p^{.02}\). Let
\[
                W=\left\lfloor\frac{p}{10^8 B\ell^6}\right\rfloor .
\]
Write \(A\) for the primitive rank increment. Time translates by one correspond to spatial translates by \(A\) modulo \(p\), and \((A,p)=1\). Let \(G\) be the set of the \(B\) chronological gate dates modulo \(p\). Among the offsets \(0,\dots,W\), select a subset \(C\) whose distinct differences avoid
\[
           A\big(G-G+[-160,160]\big)\pmod p.
\]
Greedy deletion costs at most \(321B^2+1\) offsets per chosen column, hence \(|C|\gg p/(B^3\ell^6)\). Gate dates on different chosen columns are separated by at least 161 dates around the circuit.

Suppose four **distinct** chosen columns give an equal pair sum at one base. Starting from that zero, successive gates in those four columns can be grouped by the name of the column supplying them. Within the first group assertion 1 bounds the carry by eight. Before a change of column there are at least 160 gate-free dates. Continue the old one-column bound over this gap and use assertion 2 to find a new zero before the next group. Induction gives the bound for the whole circuit. This argument starts again from the same aligned columns when the circuit repeats. Assertion 3 then forces \(H=0\) on the entire indicated spatial arc except at most \(4\cdot181B\) ranks, since each gate can contaminate at most 181 center dates. There is a consecutive clean zero interval of length \(N\gg p/B\). The next argument excludes this interval even though its relative length can shrink.

## Sparse recurrence on the shorter spatial interval

The previous binary word count gives \(p\le s^{.479+o(1)}\), and the cubic clock gives \(s\le p^{5.17+o(1)}\). Thus \(|Y_r|\le p^6\), and in the fundamental chart these integer labels track \(L_0 2^{r/p}\) with uniform relative error \(O(p/s)\) for \(L_0=Z_0/4\). The zero interval lies inside the fundamental chart even after adding our offsets because its containing arc is strictly inside the rank interval and \(W/p\to0\).

Here are the changes needed in the [effective sparse-recurrence argument](../coordinator/EFFECTIVE_RANK_RECURRENCE.md). The nonzero signed pair polynomial has at most four monomials and degree at most \(W\), and \(N/W\gg\ell^6\). Start any interior block of at least a fixed multiple of \(p/B\) consecutive labels annihilated by its translated recurrence, shortening the preceding interval by at most \(W\) if necessary. In the finite generating identity \(DS=U+T^NV\), the boundary polynomials have degree less than \(W\). Each root \(\lambda\) of the effective denominator of degree \(d\) satisfies
\[
              d\,h(\lambda)\ll W\log p/(N-W)\ll\ell^{-5}.
\]
This follows by differentiating at the common order of the two boundary terms below the root multiplicity in \(D\), exactly as in the cited proof. A nonzero root has multiplicity at most three here. Voutier's lower bound, with the elementary small-degree cases, forces torsion for all large \(p\).

Mann's theorem now requires strides only \(6|i-j|\), from the at most six pairs of exponents of the four-term polynomial. With multiplicities the annihilating product has at most 18 factors. Replace each stride by a multiple in \([N/256,N/128]\), possible since \(6W=o(N)\). The resulting product has degree less than \(N/4\). The coefficient at \(\lfloor N/2\rfloor\) vanishes by the same boundary identity. Replacing the normalized labels by \(2^{r/p}\) there gives an absolute value \(\gg (N/p)^{18}\gg B^{-18}\), while the replacement error is \(O(2^{18}p/s)\). The former is at least a constant times \(p^{-.36}\); the latter is \(o(p^{-1})\). This contradiction proves that no four distinct chosen columns can have equal pair sums at any base.

## Counting the physical words

Fix the base rank zero and \(n=\lceil\log_3(8s)\rceil+1\) ordinary odd dates. Remove from \(C\) every column with a gate during this window. At each date at most \(B\) columns are removed since the offsets are distinct. As \(s\le p^{5.17+o(1)}\) and \(B\le p^{.02}\), this costs at most \(nB=o(|C|)\). Write \(K\gg p/(B^3\ell^6)\) for the remaining number.

In this initial window the \(Y\) labels are strictly increasing with spatial rank for all large \(p\). The geometric spacing is \(\gg s/p\) for adjacent ranks, whereas the individual absolute error is \(O(p)\), and \(s/p^2\to\infty\). Any fixed nonzero directed difference of these labels occurs at most twice. Indeed the ordered pairs at one positive difference form disjoint paths in increasing order, and three distinct edges contain two disjoint ones. Those two would give an equal pair sum on four distinct columns. Negative differences follow by reversal.

Let \(m=\lceil2n/3\rceil\), and bound the numbers of possible prefix and suffix digit words by \(U,V\) respectively. Inside each equal-prefix bucket, every nontrivial ordered pair is classified by the coordinatewise difference of the suffix words. Two occurrences of the same difference have the same initial integer difference, by iterating the common signed recurrence modulo the total winding power of two. This modulus exceeds \(4s\), greater than the possible discrepancy between two initial differences. Consequently each such classification occurs at most twice over all buckets combined. We have
\[
                K^2\le U(K+2V^2).
\]
The gate-free 384-edge word certificate in the isolated-ones proof gives \(\max(U,V^2)\ll 3^{.192n}\ll s^{.192}\). Hence \(K\ll s^{.192}\), and
\[
                    p\ll B^3(\log p)^6s^{.192}.
\]
Substituting either quoted clock gives the two claims. The construction and the word estimate use true accelerated dates of the candidate cycle. The estimate says nothing about the existence of that cycle or about an escaping ordinary orbit.
