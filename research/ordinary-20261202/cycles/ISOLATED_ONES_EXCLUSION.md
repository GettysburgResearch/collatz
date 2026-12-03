# The full bounded binary branch requires consecutive valuation-one steps

Let s>1 be the minimum odd state, M the maximum odd state and p the primitive odd period of a positive ordinary Collatz cycle. If all its accelerated valuations belong to {1,2} and M≤(16s+7)/3, then **two consecutive valuations are one**. Thus the bounded least-tripling-disagreement alternative has a maximal physical odd run of length at least three at every height. The conclusion applies to any cycle with the two stated physical bounds. Its external inputs are the ordinary finite convergence verification, the Broadbent–Kadiri–Lumley–Ng–Wilk bound for the Chebyshev function used by the explicit cubic clock, and the Voutier and Mann theorems in the effective sparse rank lemma. A second clock estimate gives a shorter numerical join. No exponent-three irrationality estimate or Subspace Theorem is needed. [Finite interval](LONG_CLOCK_EXCLUSIONS.md) · [Cubic clock and published Chebyshev input](../coordinator/ELEMENTARY_CYCLE_CLOCK.md) · [Alternative two-logarithm audit](../square/WOODS_ALL_HEIGHT_AUDIT.md) · [Effective spatial recurrence](../coordinator/EFFECTIVE_RANK_RECURRENCE.md)

## Integer labels and signed pair sums

Assume no consecutive native ones. Put \(z=\log_2s,\ l=\log_2p,\ W=\lfloor p/l^6\rfloor\). The verified full binary interval extends through \(z=70{,}050{,}979>2^{26}\). Use it up to \(z=2^{26}\). On the remaining tail the explicit cubic clock and the earlier binary word bound give
\[
       (z-26005)/5.17<l\le13+.479z.
\]
In particular \(p>2^{12000}\) and \(p/s<2^{-5105}\). Let \(L=15s/4\). Fold each positive odd state into \([L,2L)\) by a tag \(c\in\{1,2,4\}\), sort the distinct integer labels \(Z=cx\) by increasing rank, and extend \(Z,c\) by doubling every \(p\) ranks. The lifted successor sends \(Z\) to \(3Z+c\). On successive fundamental integers this is weakly increasing since the largest drop of a tag is three. The same holds across the doubling seam, where the new tag is at least two. A tie is impossible because the targets have distinct next odd parts, by primitivity. Thus the lift shifts ranks by one common integer, the total valuation \(A\): the winding in an edge equals its native valuation plus the difference of the two fundamental tag exponents, which sums to zero. The rotation by \(A\) is transitive. Write \(\rho=A/p\), \(\gamma=\log_2 3\). The exact product clock gives \(0<\rho-\gamma<1/(2s)\). The periodic error \(\log_2(Z_r/L)-r/p\) changes by at most \(1/(2s)\) on each true edge. Its range is at most \(p/(2s)\); its value at rank zero is nonnegative and its value at the last rank is below \(1/p\). [Prior rank chart and clock argument](BINARY_ODD_SPREAD.md)

For any base rank and all unwrapped offsets \(0\le j\le W\), the tags remain one, two or four. In a wrapped slot its initial fundamental label is below \(4s\), so has tag at most two. All these labels have logarithmic height relative to \(L\) within \(W/p+1/p+p/s<10^{-9}\) of the base rank fraction \(f\), including wrapped slots. A tag four therefore requires \(f\ge\log_2(16/15)-10^{-9}\). A tag one requires \(f\le\log_2(64/45)+2\cdot10^{-9}\), allowing the additive \(7/3\) in the physical ceiling. It also implies that the current native valuation is two: at tag one, \(x\ge L\), and valuation one would land above \((16s+7)/3\).

Use the integer label
\[
          Y=(Z-c)/4=c(x-1)/4.
\]
It is integral at tags two and four, and at tag one the native valuation two gives \(x=1\bmod8\). At a common chronological winding \(b\), if the native valuation on the arm is \(e\), then
\[
  2^b c'=2^e c,\qquad 2^bY'=3Y+d,\qquad
    d=\begin{cases}c/2&e=1,\\0&e=2.\end{cases}                       \tag{1}
\]
For \(e=1\), \(x=3\bmod4\) gives \(Y=d\bmod c\). For \(e=2\), \(Y=0\bmod 2c\). Also \(Y=c\mathbf1_{e_{\rm prev}=1}\bmod3\), since every physical predecessor has valuation one or two. These statements apply to every unwrapped column of a rank window, whose original odd value is unchanged by wrapping.

For any two unequal multisets of two offsets write \(P\) for their signed spatial difference polynomial, with signs \(+,+,-,-\), and \(H_r=P(E)Y_r\). In (1) the signed digit difference has magnitude at most four. Opposite nonzero signs cannot be consecutive: from magnitude one the worst possible new numerator of the opposite sign has magnitude one, indivisible by \(2^b\). The [finite transition check](check_isolated_ones.py) proves two stronger facts.

1. After a zero, no strictly positive run can continue for 49 dates. Every positive value in such a run is at most six. Exchanging the two signs gives the negative version.
2. If \(|H|\le6\) on the 90 dates before and after a row with \(.031\le f\le.039\), its value at that row is zero.

Consequently a single zero anywhere forces \(|H|\le6\) on the whole primitive circuit and forces zero on the indicated spatial arc. The integer array \(Y\) satisfies the effective spatial recurrence lemma with scale \(Z_0/4\). Indeed the anchored relative angle error of \(Z\) is at most \(p/(2s)\), and subtracting \(c/Z_0\) adds at most \(4/L\) to the normalized error. Their sum after exponentiation is below \(2^{-5100}\). The labels are bounded by \(p^6\) by the two-logarithm estimate. The arc has length greater than \(p/2000\), while \(\deg P\le W\), its coefficients have magnitude at most two, and it has at most four terms. The lemma excludes that zero interval. Thus at **every** base, the \(W+1\) labels form a Sidon set under integer addition, with repetitions allowed. [Effective spatial recurrence with its external inputs](../coordinator/EFFECTIVE_RANK_RECURRENCE.md)

## Reproducing the two finite state conclusions

Put \(Q=10^9, a=584962501/Q\). On intervals of at most 384 dates in the proof, replace the actual fractional rotation by \(a\). For all the tested indices the cuts \(\{-t(\rho-1)\}\) have the same order as \(\{-ta\}\), since each moves by less than \(384/Q\) and the minimum spacing between surrogate cuts exceeds \(768/Q\). Map the actual initial fraction to the matching position by linear interpolation between the ordered cuts, including zero and one. The displacement is at most \(384/Q\); half-open membership, all the integer winding floors, and consequently all windings are preserved. Each surrogate row fraction differs from its actual row fraction by less than \(768/Q\). For the two-sided test this interpolation uses indices from −90 to 90 and takes the initial fraction at its center. The selected actual arc lies inside its tested surrogate interval \([.030,.040]\).

The surrogate rows always allow tag two, allow tag one through \(f=508153000/Q\), and tag four from \(f=93104000/Q\), including both endpoints. These enlarged ranges contain the actual choices by the geometric and rotation error bounds above. The replay brackets the logarithms by the convergent positive atanh series and checks the strict margins using exact rational arithmetic. It tests every phase cut for windings and tags and one point in every intervening open cell. At the wrap, the floor uses its right-hand value.

One arm stores its tag and whether its preceding native valuation was one. A candidate new valuation is rejected if it gives consecutive ones, gives one at tag one, or if \(2^e c/2^b\) is not an allowed integer tag on the next row. Each surviving arm gives its current residue \(Y=d\) modulo the power of two stated after (1). Four ordered arms therefore give the signed residue of \(H\) modulo the minimum of those four powers of two. The replay retains integral quotients of \(3H+\sum\pm d\) by \(2^b\) and sorts arms within each same-sign pair. That sorting preserves all continuations; allowing independent choices on coincident offsets only enlarges the test.

Starting with every state compatible with the ternary congruence at \(H=0\), the first test deletes all paths as soon as their sign ceases to be strictly positive. Across 426 initial phase tests the last surviving age is 48 and the greatest value is six, with no artificial magnitude cutoff. In the second test every allowed initial state and \(-6\le H\le6\) is tried. The center values are carried through all the remaining transitions before testing which survive. All 21 phase tests permit only zero at the center.

## Counting the two parts of the digit word

On 384 consecutive edges, the same one-arm integer recurrence gives at most
\[
        B=47663579232884296000837575925787366760770722238647333
            <3^{.288\cdot384}
\]
paths, with arbitrary initial tag and unrestricted previous flag (taking previous flag zero admits both possibilities). This maximum ranges over 2,310 phase tests. In any fixed calendar the number of distinct digit words of length \(d\) is therefore at most \(2^{386}3^{.288d}\): split into 384-edge blocks and overcount the remainder by three initial tags and two choices per remaining edge.

Observe the \(K=W+1\) columns for \(n=\lceil\log_3(8s)\rceil+1\) consecutive dates starting at rank zero. Equal coordinatewise two-column digit sums imply their initial integer \(Y\)-sums agree modulo \(2^{\lfloor n\rho\rfloor}>4s\), by iterating (1). The difference of any two initial pair sums has magnitude below \(4s\). The proved integer Sidon property therefore makes the two digit multisets identical up to permutation of the columns.

Use \(m=\lceil2n/3\rceil\) dates as prefix, and write \(U,V\) for the respective bounds on the numbers of prefix and suffix words. All nonzero ordered differences within equal-prefix buckets are distinct across all buckets by the preceding Sidon property. There are at most \(V^2\) possible suffix differences and hence \(K^2\le U(K+V^2)\) by Cauchy–Schwarz. Both \(U\) and \(V^2\) are at most \(2^{773}3^{.192n}\). It follows that \(K\le2^{774}3^{.192n}\). Since \(3^n\le72s\) and \(p<Kl^6\), this gives
\[
             l < .192 z+776+6\log_2 z.
\]
At \(z=2^{26}\), the cubic lower bound \((z-26005)/5.17\) exceeds this upper bound by more than 89,000 bits. The gap increases since \(\log_2 z\le 26+(z-2^{26})/2^{25}\). Here \(6l>z+3\) throughout the tail, which also covers the polynomial height hypothesis in the effective sparse recurrence. The alternative estimate \(s<2p^{5.055}\) gives the same contradiction already for \(z\ge2^{20}\). The replay verifies the constants for both joins. [Cubic cycle inequality](../coordinator/ELEMENTARY_CYCLE_CLOCK.md) · [Alternative bound](../square/WOODS_ALL_HEIGHT_AUDIT.md)
