# A finite binary four-sum rate below .432977

An integer-vector \(B_4\) code is a set whose unordered four-word multisets have distinct sums, allowing repetitions. For a binary \(B_4\) code of length \(k\ge1\) and size \(M\),
\[
             \log_2M\le .432977k+2\log_2(k+2)+5 .
\]
A related count for the native tag triangle improves the four-sum coding slope through the physical ratio 3.42, conditional on proving integer four-sum uniqueness in that strip. The [finite path bound](BINARY_FOUR_SUM_PATH_BOUND.md) uses a different argument with coefficient .44464. The prefix-pair method follows the even-order split studied by Gabrys, Pattabiraman and Milenkovic, and uses Gu's Fourier convexity bound on a multiset of prefixes. The argument below retains the possibility that the two positive and negative pairs share a codeword. [Gabrys, Pattabiraman and Milenkovic, Theorem 14](https://arxiv.org/abs/2110.02352) · [Gu, Proposition 3.8](https://arxiv.org/abs/1809.07364)

## Equal prefix sums and intersecting pairs

Select any prefix coordinates; their order is free. Let the suffix consist of \(b\) binary coordinates, and let \(h\) be the total number of coordinates of either type, where a triangle counts as one. Partition the words by the multiplicity of their individual prefix in the original code, into dyadic ranges \([L,2L)\). There are at most \(1+\lfloor\log_2 M\rfloor\) such ranges. In the binary-only case this is at most \(k+1\). With triangles put \(k\) equal to the number of ordinary binary slots, counting each triangle as two, so that the same bound holds. Keep a range of size \(m\ge M/(k+1)\). Every nonempty individual prefix class in this subcode has size between \(L\) and \(2L\), since whole classes were retained together.

Let \(m_p\) count ordered word pairs with prefix sum \(p\), and let \(N=\sum_p m_p^2\). Their equal-prefix quadruples are the ordered choices \((x,y,z,w)\) for which the prefix of \(x+y-z-w\) vanishes. A quadruple overlaps if \(\{x,y\}\cap\{z,w\}\ne\varnothing\). For given \((x,y)\) of prefix sum \(p\), there are at most \(8L\) overlapping ordered choices \((z,w)\). Once a shared position and its word are specified, its mate lies in one individual prefix class. Also \(m_p\ge L^2\) for each nonempty bucket, by pairing its two contributing prefix classes, allowing repeated words.

Under the uniform measure on the \(N\) quadruples, write \(\pi\) for the overlap probability. Let \(K=\max(2,k)\). If \(L\ge8K\), each bucket has overlap fraction at most \(8/L\le1/K\). Otherwise the total number of overlapping quadruples is at most \(8Lm^2\le64Km^2\). Consequently either \(N\le64K^2m^2\), or \(\pi\le1/K\).

For every disjoint quadruple its signed suffix difference \(D=x+y-z-w\) determines both unordered signed pairs. Indeed any competing disjoint quadruple has the same full signed difference since the prefix is zero. Four-sum uniqueness equates the two signed word multisets, and their positive and negative parts have disjoint support. Thus at most four ordered disjoint quadruples give any one \(D\). In the low-overlap case,
\[
 \log_2N\le H(D)+1+2+4\pi\log_2m\le H(D)+7.
\]

## The entropy of one suffix difference

Conditional on \(p\), the pairs \((x,y)\) and \((z,w)\) are independent and uniform in the same bucket. Each suffix digit is the difference of independent samples from some common distribution \((p_0,p_1,p_2)\) on \(\{0,1,2\}\). Hence its unconditional law is a mixture of such autocorrelations.

Use weights \((144,183,346,183,144)/1000\) for digits \(-2,-1,0,1,2\), and set \(h_j=-\log_2w_j\), where \(j\) denotes the absolute digit. Put \(t=p_1\), \(v=h_1-h_0\), \(w=h_2-h_0\). The expected negative logarithm of the weight of the difference is
\[
 h_0+2t(1-t)v+2p_0p_2w
 \le h_0+2t(1-t)v+\tfrac12(1-t)^2w<\nu=2.231634.
\]
The last bound follows by maximizing the concave quadratic. The same bound holds for every mixture and therefore for its Shannon entropy by nonnegativity of relative entropy. Subadditivity yields \(H(D)\le\nu b\).

## Prefix collisions, optimization and the physical application

Let the prefix contain \(a\) binary positions and \(t\) native tag triangles; assume all triangle coordinates are placed there. Put \(r=\log_2(8/3)\), \(v=\log_2(27/5)\), \(A=ra+vt\). Pair-sum collision on the prefix, with four independent uniform words, has probability at least \(2^{-A}\). To see this, the collision probability for a probability measure on prefix vectors is the integral of its Fourier transform to the fourth absolute power on the coordinate torus. This is convex in the measure. Flipping a binary coordinate or permuting the symbols of a triangle preserves pair-sum equalities. Averaging over all these symmetries gives the uniform product measure and can only decrease collision probability. The one-factor probabilities are \(6/16=3/8\) and \((3+3\cdot4)/81=5/27\). This applies to the induced distribution with repeated prefixes.

It follows that \(m^4 2^{-A}\le N\). The two overlap cases above give
\[
 \log_2m\le\max\left\{\tfrac12 A+3+\log_2 K,\
                              \tfrac14(A+\nu b+7)\right\}.
\]
In the binary case take \(a=\lfloor\nu k/(r+\nu)\rfloor\), \(b=k-a\). The first slope is at most \(r\nu/[2(r+\nu)]\) and the second incurs at most \(\nu/4\) bits of rounding. Restoring the prefix-class factor gives the first assertion.

More generally let there be \(u\) singleton binary positions and \(t\) triangles. Provided \(vt\le\nu u\), take \(a=\lfloor(\nu u-vt)/(r+\nu)\rfloor\), \(b=u-a\). Writing \(k=u+2t\), the same estimate gives
\[
 \log_2 M\le .432977u+.744443t+2\log_2(k+2)+5 .
\]
The [native matched dates](BINARY_FOUR_SUM_PATH_BOUND.md) supply a triangle whenever two retained positions meet on a winding-one edge. At \(R=3.42\) take the octave parameter \(v_0=1/128\), let \(\alpha=A/p-1\), and retain all rows in a fixed interval starting at \(v_0-1/20000\) of width \(\theta=15\alpha-8\). This encloses the mixed interval since \(.77399<\log_2(3.42/2)<.77400\) and \(.77443<\theta<.77445\), allowing the whole rank window and discrepancy. In this wider strip three consecutive raw even inputs are impossible because the native valuations are at most three. Each three-bit raw block has at most seven options, and a word of \(b\) raw steps determines its initial integer modulo \(2^b\). Taking \(b\) a multiple of three with \(2^b>4s\) bounds \(p\le7(4s)^{\log_87}\), giving the required angle accuracy at the high heights. As before, \(W=\lfloor p/(\log_2p)^6\rfloor\).

For every starting phase the number of visits to an interval of length \(\{j\alpha\}\) in \(m\) dates differs from its mean by at most \(|j|\). Indeed \(1_{[1-u,1)}(x)-u=\{x\}-\{x+u\}\) at \(u=\{j\alpha\}\); summing the translated identity cancels all but the endpoints. Here the potential rows have width \(\theta=\{15\alpha\}\); matched starts have width \(\theta-\alpha=\{14\alpha\}\). Thus \(|k-m\theta|\le15\), \(|t-(m-1)(\theta-\alpha)|\le14\) hold simultaneously at every origin, with \(u=k-2t\). These bounds imply \(vt\le\nu u\) with ample margin when \(m\ge1000\). The rational replay checks the coding slope with these actual enlarged widths and finite endpoints.

Specifically at \(z=\log_2s>77,000,000\), take \(m=\lceil(z+5)/\log_23\rceil+2\) and \(l=\log_2p\). The source interval and verified continued-fraction prefix give \(l>33,554,432\), and a putative integer four-sum property on the window at even one starting origin would imply
\[
  l <6\log_2l+.432977 k-.121511 t+2\log_2(k+2)+5 .
\]
The lower bound \(l>(z-400)/5.0564\) from the [direct clock](../coordinator/SINGLE_PROFILE_CYCLE_CLOCK.md) exceeds this upper bound by more than 50,000 bits at the endpoint and increasingly thereafter. The [finite fourfold exclusion](LONG_EXACT_FOUR.md) covers smaller heights. Thus every hypothetical cycle of width at most 3.42 would have a genuinely nontrivial integer four-sum equality somewhere among the offsets at **each** spatial origin. This is the coding implication; the physical exclusion needs an independent argument preventing these equalities. The [rational replay](check_binary_four_sum_entropy.py) also includes a finite positive control in which non-disjoint differences repeat more than four times.
