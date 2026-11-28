# A signed rational model with a Heaviside top chart and sparse infinite variation

Use the affine charts of [the solenoid interface argument](ORDINARY_SOLENOID_INTERFACES.md). A formal chart field assigns a Boolean value to every admissible pair \((a,b)\) and obeys all the literal dyadic and odd edge identities of an ordinary limit. An ordinary limit also arises by evaluating one *fixed complete positive-integer basin* at all \(aN_i+b\) along a common sequence of positive centers \(N_i\). This last condition is substantive.

Choose an ordinary integer \(c=z_2\) and a ternary integer \(z_3\ne c\). To a chart site attach the actual signed rational
\[
               X=ac+b\in\mathbb Z[1/3].
\]
Binary integrality follows from admissibility. Put \(d=v_3(z_3-c)\) and \(v=v_3(a)\). The reduced denominator of \(X\) is \(3^h\), where \(h=\max(0,-v-d)\). Indeed the ternary coordinate \(az_3+b\) is integral, while its difference from \(X\) has valuation \(v+d\).

Use binary parity to halve an even rational or send an odd one to \(3X+1\). For a nonzero rational only finitely many consecutive halvings are possible. Each odd departure while \(h>0\) lowers the denominator exponent by one. Therefore the orbit reaches a signed ordinary integer after at most \(h\) odd departures. The sets of nonpositive and positive ordinary integers are both forward invariant. Give a site color one precisely when its eventual ordinary integer is nonpositive. Evaluating \((2a,2b)\) doubles \(X\), and evaluating \((3a,3b+1)\) at an odd source sends \(X\) to \(3X+1\). Thus this is a single compatible field across *all* slopes and edges.

At every grade \(v\ge-d\) the chart has the exact signed step \(F(a,b)=\mathbf 1_{ac+b\le0}\) on every dyadic refinement. Taking \(d\) arbitrarily large allows any prescribed finite collection of grades to have this same step. Nevertheless \(c,z_3\) differ, so their marked interface is nontorsion. The finite-variation classification requires infinite variation on dyadic refinements of some lower-grade compact interval. A concrete grade and a uniform sparsity estimate follow.

## A visible accumulation and a uniform count

Take \(c=0,z_3=1\). At grade \(v=-2\) write \(a=2^k/9\) for large \(k\). Negative sites have \(X=-m/9\) with \(m\equiv 2^k\pmod9\). After removing initial factors of two, let \(s\) be the positive odd part of \(m\). The first odd image is \(1-s/3\). If \(s=1\) it is positive. If \(s\ge5\) it is negative with denominator three, and its next odd image is a nonpositive integer. The case \(3\mid s\) conflicts with the ternary residue. Thus negative wrong-sign sites are exactly the powers \(m=2^e\) with \(e\equiv k\pmod6\). The wrong-sign normalized positions \(r=b/a\) over all refinements are precisely
\[
                         -64^j,\qquad j\in\mathbb Z.
\]
In particular take \(r_j=-64^{-j}\) with \(j\to+\infty\). Between \(r_{j-1}\) and \(r_j\) lies the correctly signed point \(-19\cdot64^{-j}\), because 19 is one modulo nine. Any finite collection can be placed on one sufficiently fine chart by dyadic lifting. This gives unbounded variation in \([-1,0]\), adjacent to a top-grade Heaviside interface with no bridge at all.

For *each* fixed ternary grade and *every* interval of \(R\) consecutive sites in *any* dyadic chart at that grade, the number of changes satisfies
\[
                         O_h\big((1+\log(2+R))^h\big).                 \tag{1}
\]
To see this, positive \(X\) always stays positive. For negative \(X=-m/3^h\) that ultimately reaches a positive integer, write \(m_0=m\) and let \(e_j=v_2(m_j)\) while the current state is negative. Its next odd departure has sign opposite that of
\[
                      m_{j+1}=2^{-e_j}m_j-3^{h-j-1}.
\]
At the first crossing \(j=t-1\), the odd part \(s=2^{-e_{t-1}}m_{t-1}\) satisfies \(1\le s<3^{h-t}\), with \(1\le t\le h\). Zero cannot subsequently become positive. Expanding backwards gives
\[
     m=\sum_{i=0}^{t-2}3^{h-i-1}2^{e_0+\cdots+e_i}
                       +s2^{e_0+\cdots+e_{t-1}}.
\]
In particular \(m\) is a sum of at most \(h\) powers of two with coefficients in a finite positive set depending only on \(h\). Modulo \(2^K\) its possible residues number \(O_h((K+1)^h)\), since for each term one may retain an exponent \(0\le e<K\) or omit a term divisible by \(2^K\). An interval of \(R\) sites corresponds to an interval of numerators of length at most \(3^h R\). Taking \(2^K>3^h(R+2)\) bounds its number of wrong-sign sites by the same polylogarithm. Each can contribute at most two extra edges beyond the one possible sign transition. This proves \(1\), including \(h=0\) where the step has at most one change.

There is also a single upper-Banach-density modulus *across all grades*. Write \(\delta_m\) for the Haar fraction of binary source residues for which the adjacent pair has not counted-fused by shortcut date \(m\). A residue certified to fuse gives an equality of affine maps of the lifted binary source parameter. The parity cylinders and that equality apply literally to \(X,X+1\) in \(\mathbb Z[1/3]\). Their signed eventual-integer colors consequently agree. An interval of \(R\) consecutive sites in any chart runs through complete binary residue blocks with at most \(2^m\) leftover sites. Its boundary fraction is at most \(\delta_m+2^m/R\), independently of \(a,b,z_3,c,h\). The known \(\delta_m=O((1+m)^{-1/2})\) gives a common modulus tending to zero, for example by taking \(m=\lfloor(\log_2 R)/2\rfloor\). The fixed-grade bound (1) can be much sharper. [Counted adjacent synchronization, as specified in Weaver 124](https://rstation.ai/problems/collatz/papers/124)

The top grades display ordered interfaces. Global infinite variation still occurs, on extremely sparse hierarchical sets. This obstructs deriving positive boundary density solely from the formal chart identities, an ordered interface in arbitrarily many fixed grades, and the unbounded-cluster conclusion. Realization by a complete *positive* basin remains unproved.

## The real correction on general chart fields

There is a related intrinsic first integral requiring no rationality of \(z_2\). For \(x\in\mathbb Z_2\), let \(i_1<i_2<\cdots\) be its odd departure dates on the shortcut clock, starting at date zero. Write the nonnegative extended real
\[
                      A(x)=\sum_{j\ge1}\frac{2^{i_j}}{3^j}.
\]
The sum ends at the last odd departure if there are finitely many. Comparing dates gives \(A(2x)=2A(x)\) and \(A(3x+1)=3A(x)-1\) for odd \(x\), with the usual interpretation of infinity. Hence
\[
                       M(a,b)=\frac{b+A(az_2+b)}a
\]
is unchanged by every admissible edge. Thresholds of \(M\) give formal invariant fields. In the rational model above, \(X+A(X)\le0\) is equivalent to eventual nonpositivity. The partial sums of \(A(X)\) are the normalized affine offsets of successive shortcut words, so this inequality holds exactly when every shortcut iterate is nonpositive. A positive iterate stays positive and forces the corresponding finite partial sum to violate the inequality. The signed rational construction is consequently the special threshold \(M\le-c\). No identification of any general complete ordinary basin with a threshold of this first integral is used.
