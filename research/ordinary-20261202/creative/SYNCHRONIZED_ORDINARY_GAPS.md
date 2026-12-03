# Many ordinary pairs with one physical gap on the full least-core branch

Let \(3q\) be the least bad multiple of three in the bounded-cycle alternative of PR205, and suppose the smooth core of every positive ancestor of its cycle is at least \(q/3\). Write \(s=(3q-1)/2\), \(z=\log_2s\), \(\gamma=\log_23\), and set
\[
           n=\lceil(z+4)/\gamma\rceil+1,\qquad
           m=\lfloor .696n\rfloor,\qquad b=n-m .
\]
There are more than \(s^{.026}\) **pairwise disjoint pairs of actual odd cycle sites**, written \((x_j^-,x_j^+)\), and a single positive integer \(D\) with \(x_j^+-x_j^-=D\) for every pair. They have the following simultaneous physical properties.

* In each pair both odd orbits follow the same word of \(m\) exact accelerated valuations, entirely in \(\{1,2\}\). These words differ between every two pairs, yet all have the same total valuation \(E\).
* At date \(m\) every pair has exactly the same positive ordinary gap \(3^mD/2^E\), an integer divisible by \(3^m\). The original gap \(D\) is divisible by \(2^{\lfloor m\gamma\rfloor}\).
* From date \(m\) onwards all the greater arms follow one common prescribed word of length \(b\). All the lesser arms follow another common prescribed word for those same \(b\) dates. At that date the pairs occupy distinct residues modulo \(3^m\), while within each side the integers lie in a single dyadic residue class modulo \(2^{1+E_\pm}\), where \(E_\pm\) is the corresponding suffix total valuation.

This gives a power-size multiplicity obstruction within the remaining core range. It requires neither integer pair-sum uniqueness nor a bound on any four-arm carry throughout the full circuit. It leaves open whether an actual cycle can contain this family. [Full core source and period inputs](../cycles/CREST_CORE_DESCENT.md) · [Separate core descent](CORRECTED_CREST.md)

## The physical word classes

The finite exclusion gives \(z>108,237,616\). Put \(l=\log_2p\), where \(p\) is the least odd period. The [direct clock](../coordinator/SINGLE_PROFILE_CYCLE_CLOCK.md) gives \(l>(z-400)/5.0564\). For completeness the period upper bound from splitting all native words into blocks of 2304 at horizon \(\lceil\log_3(6s)\rceil\) gives \(l<2310+.284z\): a given valuation word fixes an odd terminal site modulo \(3^h\), and at this length different sites in the strip cannot share a residue. In particular \(p^2\ll s\) and \(l<z\) throughout the stated range. [2304-date block certificate](../cycles/CREST_CORE_DESCENT.md) · [Native ternary residue argument](../cycles/TERNARY_CORE_CLOCK.md)

Use the sorted integral octave \([15s/4,15s/2)\) of the [isolated-ones proof](../cycles/ISOLATED_ONES_EXCLUSION.md). The actual odd site \(x\) has label \(Z=cx\), with \(c=1,2,4\), and \(Y=(Z-c)/4\). At each common winding \(h\) we have \(2^hY'=3Y+d\), where the digit \(d\) is determined by the current tag and valuation. On the first \(W+1\) spatial ranks, \(W=\lfloor p/l^6\rfloor\), retain a common initial tag \(c_0\); this leaves \(K>p/(3l^6)\) distinct integers \(Y\), and the ordinary gaps have the same order as the \(Y\) gaps. The distinctness here already follows from \(c_0\) being fixed. Over any prescribed chronological segment a native word together with its initial tag determines the complete integer digit word for all these arms individually, by the common winding update \(2^hc'=2^ec\). Unwrapped tags stay in \(\{1,2,4\}\) and the underlying odd site remains the true one on a partly wrapped row.

Writing \(a=1034/2304\), the numbers of possible prefix and suffix words, including the tag at their respective starting dates, are at most
\[
                  U=2^{2306+am},\qquad V=2^{2306+ab}.
\]
Indeed the 2304-date count is simultaneous over phase cells; a remainder costs at most \(2^{2304}\) and the starting tag has at most three choices. Partition the \(K\) arms by their prefix. The [exact arithmetic](check_synchronized_gaps.py) gives \(K>2U\). Cauchy–Schwarz therefore produces at least \(K^2/(4U)\) distinct unordered pairs in common prefix classes. Orient each from lower to higher initial \(Y\). There are at most \(V^2\) ordered assignments of the two full suffix words, so one such assignment occurs on at least \(K^2/(4UV^2)\) pairs.

## Recovering the common integer differences

Within every retained pair the signed digit difference vanishes at each of the first \(m\) dates. For the final \(b\) dates it is the same for all pairs by the two fixed suffixes. Iterating the integral recurrence through \(n\) dates shows that the initial \(Y\)-gaps for all pairs coincide modulo \(2^{B_n}\), where \(B_n\ge\lfloor n\gamma\rfloor\) is the common cumulative winding. This modulus exceeds \(8s\), while all positive initial \(Y\)-gaps lie below \(2s\). Thus they coincide as ordinary integers. Call the common \(Y\)-gap \(G\). The original odd gap is \(D=4G/c_0>0\).

The suffix words include their date-\(m\) starting tags. These two tags are the same within each pair, since the two prefix valuations and initial tag agree. Thus every one of the selected arms has the same tag \(c_m\) there. The prefix recurrence gives \(2^{B_m}G_m=3^mG\), so \(2^{B_m}\mid G\) and \(3^m\mid G_m\). The common ordinary gap at that date is \(4G_m/c_m\), and \(E=B_m+\log_2(c_m/c_0)\) is the total native valuation. This proves both divisibilities and the exact relation between the two physical gaps.

If two distinct pairs had the same prefix, their greater arms would have the same complete \(n\)-date digit word. The same dyadic modulus would then give equal initial \(Y\), and their common \(G\) would also identify the lesser arms. Thus all the prefix words in this family are different. The two sites at date \(m\) share their ternary residue modulo \(3^m\). Its reduction modulo three uniquely determines the last binary native valuation, because \(2^{e}x_m=1\bmod3\) and \(e\in\{1,2\}\). Reversing then determines the preceding site modulo \(3^{m-1}\), and induction recovers the entire word. The different prefixes therefore give different residues modulo \(3^m\). A prescribed future word of total valuation \(E_\pm\) likewise determines the present odd integer modulo \(2^{1+E_\pm}\) by iterating the affine maps backwards from the odd final parity. The edges with one fixed positive difference among distinct integers form disjoint paths, so a matching keeps at least one third of the pairs. Finally
\[
       \log_2\frac{K^2}{12UV^2}
       >2l-12\log_2z-6926-a(1.304n+1)>.026z .
\]
The last comparison has more than 25,000 bits of margin at \(z=108,237,616\), and its margin increases thereafter as the verifier checks. The disjointness persists at every common forward date, since the odd map permutes the primitive cycle.

## Size of the common gap

In fact \(D>s^{.827}\), and \(D/2^E>s^{.13}\). To see this, let \(i,i+h\) be the spatial ranks of any pair, with \(0\le i<i+h\le W\). Write \(S=Z_0/c_0\ge s\). The anchored estimate gives
\[
 D=S2^{i/p}(2^{h/p}-1)+\epsilon,\qquad |\epsilon|\le32p .
\]
Indeed each individual label error in the displayed normalization is at most \(2Sp/s\le16p\). The spans \(h\) are distinct. Otherwise two pairs with the same span and different starts would give main terms differing by at least \(s(2^{1/p}-1)^2>s/(4p^2)>64p\), while their two errors differ by at most \(64p\). The needed \(s>256p^3\) follows from \(l<2310+.284z\).

As \(i\) runs through \([0,W]\), solving for \(h\) puts these integers in an interval of length at most \(2DW/s+128p^2/s\). In detail the argument of \(p\log_2(1+x)\) ranges from \(2^{-W/p}(D-32p)/S\) to \((D+32p)/S\); the lower bound is positive by the dyadic divisibility already proved. Use \(1-2^{-W/p}\le W/p\) and \(1/\ln2<2\). Thus more than \(B=K^2/(12UV^2)\) pairs force \(D>Bs/(8W)\) at these heights. As \(W\le p/l^6\), this implies
\[
          \log_2D>z+l-6\log_2z-6928-a(1.304n+1)>.827z .
\]
Since \(E=B_m+\log_2(c_m/c_0)\le m\gamma+4\), the final assertion follows. This locates the common ordinary gap far above its forced power of two.
