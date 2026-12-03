# Four-sum rigidity forces an all-height odd spread beyond 3.159

For every nontrivial positive ordinary Collatz cycle, its greatest and least odd states \(M,s\) satisfy
\[
                              M>3.159s .
\]
The effective clock needed for this value is the [single-profile bound](../coordinator/SINGLE_PROFILE_CYCLE_CLOCK.md). With just the weaker [elementary cubic clock](../coordinator/ELEMENTARY_CYCLE_CLOCK.md) in its place the same argument gives \(M>3.04s\). Both versions use the published verification of the ordinary starting range, the [finite fourfold proof](../creative/LONG_EXACT_FOUR.md), and the Voutier and Mann inputs to the [effective sparse-recurrence theorem](../coordinator/EFFECTIVE_RANK_RECURRENCE.md).

The new step upgrades the prior bounded-fourth-sum comparison to **distinct integer sums of four labels at every starting rank**. Two earlier forced labels and a single intermediate native tag identify the current label modulo 36. The known physical bound on a putative fourth-sum collision is small enough to turn this modular information into an exact recurrence for a corrected integer sequence.

## Set the physical octave

Write \(p\) for the primitive odd period, \(A\) for the total division exponent, \(\gamma=\log_2 3,\ a=A/p-1,\ e=1-a,\ q=A-p,\ z=\log_2s,\ l=\log_2p\). Assume \(M\le R s\) with \(R=3159/1000\), or \(R=304/100\) for the elementary-clock conclusion. The finite result leaves \(z>77,000,000\). The product of the odd-edge equations gives \(0<A/p-\gamma<1/(2s)\). The [checked continued-fraction prefix](../cycles/LONG_CLOCK_EXCLUSIONS.md) yields \(l>2^{25}\) on this tail: any smaller (even unreduced) denominator would give error greater than \(1/(14,465,969p^2)\), contradicting the height. The elementary upper bound \(s<2^{175}p^{5.59}\) now suffices for all the sparse-recurrence size requirements below.

Fix \(v=1/32768\), \(L=2^{1-v}s\). Fold each true odd state \(x\) to \(Z=cx\in[L,2L)\), where \(c\in\{1,2\}\) because \(L<2s\) and \(M<2L\). The true successor \(Z\mapsto3Z+c\) strictly increases on the ordered dyadic lift, permuting its rays. Its rank shift is \(A\) by telescoping the grade changes over a period. Use \(Z_{r+p}=2Z_r,\ c_{r+p}=2c_r,\ Z_{r+A}=3Z_r+c_r\). At fundamental rank \(r\) the chronological step rotates the fraction \(f=r/p\) by \(a\) modulo one, with winding \(b=1\) for \(f<e\), and \(b=2\) otherwise.

The coarse four-bit estimate \(p<48s^{9/10}\) from the [sparse-recurrence proof](../coordinator/EFFECTIVE_RANK_RECURRENCE.md) applies since \(R<3.3\). Consequently \(p/s<2^{-6500}\). The oscillation of \(\log_2(Z_r/L)-r/p\) is at most \(p/(2s)\) by the product bound and transitivity. Its absolute value at a fundamental rank is at most \(1/p+p/(2s)\), by placing the first and last fundamental labels in \([L,2L)\). In particular
\[
                     |Z_r/Z_0-2^{r/p}|<2p/s .
\]

Use \(W=\lfloor p/l^6\rfloor\). All unwrapped tags at offsets \(0\le j\le W\) are one or two at every fundamental base: the first \(W\) labels lie below \(2s\), hence are odd, so their wrapped tags double to two. Tags below true label \(2s\) are all one, and those above \(M\) all two, including these wraps. For \(\eta=\log_2(R/2)\), the fraction of fundamental bases with a possibly variable offset window is at most
\[
                     \eta + W/p + 2/p + p/s .
\]
Indeed the two physical thresholds have log angles \(v\) and \(v+\eta\), and the offset spans \(W/p\). The two angle errors and the rank endpoints give the displayed bound (equivalently count the consecutive bases whose windows meet both constant regions or the interval between them, using the oscillation estimate). Also every stencil is forced two whenever \(f>U=.65951\), since \(v+\log_2(3.159/2)<.65950\) and the angle errors are smaller than \(10^{-8}\).

## The bounded comparison on the decisive arc

Let \(P(T)\) be the difference of two unequal multisets of four offsets in \([0,W]\), as a difference of sums of monomials, with repetitions permitted. Put \(H_r=P(E)Z_r\), where \(E\) increases spatial rank by one. On a chronological edge to \(r'\),
\[
                      2^bH_{r'}=3H_r+D_r,\qquad |D_r|=|P(E)c_r|\le4.
\]
On forced-two rows \(D_r=0\). The [earlier reverse bound for fourth sums](https://github.com/GettysburgResearch/collatz/blob/7307fb0ecd756a4affc4c831f5bef4279ac5d3fe/research/astra-critical-rigidity-20261128/cycles/FOUR_SUM_GEOMETRIC_SPACING.md) has the following exact finite form here. If \(H\) vanishes at any fundamental rank, its magnitude is bounded everywhere by the middle column.

| Current fractional rank | Bound on \(|H_r|\) | Upper bound for \(|H_{r'}|\) used in reverse |
|---|---:|---:|
| \(0\le f<2e-a\) | 12 | 17 |
| \(2e-a\le f<e\) | 14 | 20 |
| \(e\le f\le U\) | 17 | 12 |
| \(U<f<2e\) | 16 | 14 |
| \(2e\le f<1\) | 20 | 17 |

In fact \(0<2e-a<e<a<U<2e\) and \(U<3-4a\). Rotation gives the stated successor ranges, including \(f'\in[0,2e-a)\) in the third row and \(f'\in[e,a)\) in the fifth. In the first three rows take the integer part of \((2^b|H_{r'}|+4)/3\). In the last two \(3H_r=4H_{r'}\), so \(3\mid H_{r'}\); the greatest admissible successor magnitudes are 12 and 15. These inequalities propagate the bounds backwards, starting from any zero and traversing the whole circuit.

Now take the fixed fundamental arc
\[
                         .82946<r/p<.83006.
\]
Its entire interior lies in \(U<f<2e\). Two dates earlier the fraction \(f+1-2a\) also exceeds \(U\); one date earlier it is \(f-a\). The intervening windings are 2, then 1. The strict margins exceed \(10^{-5}\), including the \(W\) translated offsets as needed. For each true label \(Z_j\) on this arc and its preceding labels, both the first and last rows are forced two. The earlier edge gives \(4Z_{j-q}=3Z_{\mathrm{first}}+2\) in fundamental normalizations, so \(Z_{j-q}\equiv2\pmod 3\). The later edge gives
\[
                  2Z_j=3Z_{j-q}+c_{j-q}\equiv6+c_{j-q}\pmod9 .
\]
As \(Z_j\) is twice an odd state, it is two modulo four. The two possibilities for \(Z_j\bmod36\) are 26 for \(c_{j-q}=1\), and 22 for \(c_{j-q}=2\). Hence throughout the arc
\[
                           Z_j+4c_{j-q}\equiv30\pmod {36}.
\]

Define an integer array on all fundamental ranks by \(V_j=Z_j+4c_{(j-q)\bmod p}\). For every translate of the complete stencil inside the displayed arc, \(P(E)V_r\) is divisible by 36, since \(P(1)=0\). If \(H\) vanishes anywhere, the fourth row of the table gives \(|P(E)Z_r|\le16\). The added term \(4P(E)c_{r-q}\) has magnitude at most 16. It follows that
\[
                             P(E)V_r=0
\]
on every such translate, since \(32<36\). The predecessor indices used here are interior fundamental ranks; the definition away from the tested arc only supplies an integer array for the recurrence theorem.

The arc contains a consecutive string of more than \(p/2000\) ranks, since its fractional length is \(0.00060\). The array satisfies \(|V_j|<p^6\) and \(|V_j/Z_0-2^{j/p}|<2^{-5100}\) on all fundamental ranks, using the estimates above and the additive correction of at most eight. The nonzero polynomial \(P\) has degree at most \(W\), at most eight terms and coefficients of magnitude at most four. The effective sparse-recurrence theorem forbids precisely this consecutive annihilation. Thus the true integer fourth sums are distinct at every base.

## The fourth-sum code and the effective join

Take \(n=\lceil(z+6)/\gamma\rceil+1\) consecutive chronological edges. Averaging over the initial fundamental base gives one calendar with at most
\[
                 k\le n(\eta+W/p+2/p+p/s)<n\eta+1
\]
possibly varying tag rows. Each date permutes the base ranks. The excess is less than one since \(n<z,\ l>z/6\) by the elementary clock at this height, and \(p/s<48s^{-.1}\).

The \(W+1\) columns of binary tag bits on these \(k\) rows form a binary \(B_4\) code. Equal fourth sums of bits give equal aggregate tags at every date, also on the constant rows. Iterating the common integer recurrence implies that the difference of the initial fourth sums of labels is divisible by \(2^{\lfloor nA/p\rfloor}>32s\). All unwrapped labels in one initial window are positive and below \(5s\), so its absolute value is smaller than this modulus. Integer equality, including at partially wrapped windows, now identifies the unordered quadruples by the preceding result.

For a \(B_4\) code of cardinality \(C\), the torus eighth-moment argument gives \(C^4\le24(256/70)^k\). Indeed the probability of a collision of two independent ordered fourth sums of uniform words is at most \(24/C^4\). It is a convex torus \(L^8\) functional of the word distribution, invariant under coordinate flips. Averaging those flips produces the uniform cube, with collision probability \((70/256)^k\). This is the same [finite fourth-code comparison](../coordinator/SUBCRITICAL_CYCLE_GAP.md) used below the older critical width.

Since \(W+1>p/l^6\) and \(l<z\), we get \(l<6\log_2z+2+.468k\). When \(R=3.159\), the [single-profile clock](../coordinator/SINGLE_PROFILE_CYCLE_CLOCK.md) requires \(l>(z-400)/5.0564\); when \(R=3.04\) the elementary clock already requires \(l>(z-175)/5.59\). Each contradicts the upper bound starting at \(z=77,000,000\), with increasing margin. The [integer and rational replay](check_four_sum_correction.py) verifies the phase inequalities, both CRT residues, arc length, logarithm bounds and both tail joins. The finite fourfold result covers the lower range.
