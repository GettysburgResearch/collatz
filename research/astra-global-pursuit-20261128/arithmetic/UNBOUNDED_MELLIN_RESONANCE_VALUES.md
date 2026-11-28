# Genuine forward comparability forces unbounded resonant numerators

At every starting date on a positive escaping orbit, the [centered Mellin numerator](POSITIVE_CUBIC_AND_MELLIN_FLUX.md) satisfies
\[
                   \sup_{k\in\mathbb Z}|B_t(1+2\pi i k/\log3)|=\infty.          \tag{1}
\]
This uses synchronous fusion on true ordinary exponent families in addition to the [translated packing and Carleson upper](TERNARY_PULSE_ENERGY_BAND.md). Merely knowing that an angular density is unbounded would not prove (1): Fourier coefficients of order \(1/|k|\) permit logarithmic singularities.

## A single forward ray inside a prescribed ternary tower

Let \(P\) be the set of states of a fixed nonperiodic forward orbit. For fixed integers \(A>0,b\) the set
\[
           E=\{j\ge0:(A3^j+b)/4\text{ is an integer in }P\}
\]
has upper Banach density zero. To prove this, let \(h>0\) be any fixed even number and put \(u_j=(A3^j+b)/4\). Then \(u_{j+h}=3^h u_j+c\) with the fixed integer \(c=b(1-3^h)/4\). If both sites are in \(P\) they are distinct, and can never merge at equal elapsed times: further states of the same nonperiodic path at different dates stay distinct.

For a Haar binary input \(u\), the pair \((u,3^hu+c)\) with the second branch's formal grade \(h\) has counted synchronous fusion almost surely, by the [native scalar fusion bound, Paper 124](https://rstation.ai/problems/collatz/papers/124). Its success by a fixed \(l\) is a union of whole binary classes modulo \(2^l\). Counted fusion of a positive member gives actual equal-time equality. Among any \(K\) consecutive exponent indices, each integral class \(u_j\bmod 2^l\) occurs at most \(C_A(1+K/2^l)\) times. Indeed it prescribes \(A3^j\bmod 2^{l+2}\); after removing the fixed power of two from \(A\), use the order \(2^{m-2}\) of three modulo \(2^m\), \(m\ge3\). This is the same physical exponent sampling as in [the fixed-cofactor joins](EXPONENT_SAMPLED_TRIPLING.md). First take \(K\to\infty\) at fixed \(l,h\), then \(l\to\infty\). It follows that \(E\cap(E-h)\) has upper Banach density zero for every such \(h\). For any \(M\), the sets \(E,E-2,\ldots,E-2(M-1)\) therefore have pairwise overlaps of upper Banach density zero. In intervals nearly maximizing the density of \(E\), their counts differ only by bounded endpoint errors. Their union has density at most one, giving upper Banach density at most \(1/M\). This proves the claim.

When \(A\) is odd and \(|b|\le b_0\), the tower count on any \(K\)-point exponent interval is \(O_{b_0}(K/(\log(2+K))^{1/6})\), uniformly even in \(A\). Indeed the residue count has absolute constant for odd \(A\). Take \(l=\lfloor\log_2 K\rfloor\). Lemma 2 in Paper 124 bounds each fixed even separation's overlap fraction by \(O_{b_0}((1+h)/\sqrt l)\), because \(|c|3^{-h}\le b_0/4\). Bonferroni on the \(M\) shifted sets used above gives the original interval fraction at most \(1/M+O_{b_0}(M^2/\sqrt l+M/K)\), including the bounded translation of each interval endpoint. Choose \(M\asymp l^{1/6}\). For exponents producing nonpositive values, the membership criterion in \(P\) removes them automatically.

## Visible jumps at rational ternary endpoints

Remove the initial term and use the tail density \(P_t\) of the energy-band theorem. Rotate the angle by the same fixed factor two as there, use significand \(1<y<3\), and write \(g(y)=P_t(\theta(y))/y\), where \(\theta(y)=\log(y/2)\bmod\log3\). Each occupied ternary pulse is now a positive constant times a cell indicator. The constant is at most two; for every sufficiently late contributing site it is at least \(1/3\), since its angular height is at least one throughout its own cell. The same remains true when the fixed tail starts earlier.

Choose the left endpoint \(a=(4n+1)3^{-j}\) of any sufficiently late pulse in the interior of \((1,3)\). A right endpoint of an occupied pulse cannot equal \(a\): the numerators at left endpoints are odd and those at right endpoints even, while every change of depth multiplies by a power of three. Compare the consecutive triadic cells \(Q_N^-=[a-3^{-N},a)\) and \(Q_N^+=[a,a+3^{-N})\), for large \(N>j\). All occupied ancestors of depth below \(N\) either give the same mean on both cells or start at \(a\). Thus their right-minus-left mean difference is at least \(1/3\).

Fix \(L\). Any occupied cell of depth \(N+l\), \(0\le l\le L\), inside either comparison cell has left grid numerator \(4m+1=(4n+1)3^{N+l-j}+d\) for one of finitely many integers \(|d|\le3^L\). The preceding tower restriction shows that all these possibilities together occur only on a set of \(N\)'s of upper Banach density zero. Descendants at relative depths \(l>L\) contribute at most \(C3^{-(1-\eta)L}\) to the mean of \(g\) on each cell, by the depthwise translated packing bound. Choose fixed \(L\) so large that this error is below \(1/12\). Consequently, outside an exceptional set of resolutions of upper Banach density zero, the right mean exceeds the left mean by at least \(1/4\). This argument works simultaneously at any prescribed finite list of the indicated endpoints, since the union of finitely many exceptional sets has the same zero-density property. There are infinitely many distinct such inner endpoints by the dense rotation of late ordinary pulse positions.

## The Fourier obstruction

Suppose \(B_t(1+i\tau_k)\) were bounded over integer \(k\). Its explicit initial term has modulus \(h_t\) there. The tail coefficients in the energy-band theorem would therefore satisfy \(|c_t(k)|\ll_t(1+|k|)^{-1}\). Parseval and \(|e^{i\tau_k u}-1|\ll\min(1,|ku|)\) give
\[
                 \|P_t(\cdot+u)-P_t\|_2^2\ll_t |u|.
\]
After integrating over \(|u|\le C r\), the double integral of squared differences at angular separations at most \(C r\) is \(O_t(r^2)\) for every fixed \(C\). The same upper holds on the significand interval for \(g\) at \(|y-y'|\le2r\). The change of coordinate and its inverse have bounded derivative. Division by \(y\) incurs an additional bound \(O(r^3\|P_t\|_2^2)\) under the double integral.

Choose \(m\) distinct late left endpoints. At arbitrarily large common good resolutions \(N\), set \(r=3^{-N}\) and make all their comparison pairs disjoint. Each rectangle \(Q_N^-\times Q_N^+\) contributes at least \(r^2/16\) to that double integral by the squared mean difference. Their sum is at least \(m r^2/16\). Since the asserted upper has no dependence on \(m\), letting \(m\) increase is a contradiction. This proves (1).

In fact the running **mean square** is unbounded:
\[
       \limsup_{K\to\infty}\frac1K\sum_{1\le |k|\le K}|B_t(1+i\tau_k)|^2=\infty .
\]
Otherwise the bounded initial term would give the same bounded mean-square estimate for \((1+i\tau_k)c_t(k)\). For \(|k|\le1/|u|\) its contribution to \(\|P_t(\cdot+u)-P_t\|_2^2\) is \(O_t(u^2/|u|)\). At larger \(|k|\), the contribution from each dyadic block \(K<|k|\le2K\) is \(O_t(1/K)\), again summing to \(O_t(|u|)\). This supplies precisely the upper already contradicted by the many isolated jumps.

No independent bound on the numerators in (1) follows from the fractional physical moment: the latter only bounds the size of the integral kernel by a growing power of the Mellin frequency. The finite middle-band energy and unbounded individual numerator values can hold simultaneously.

A calibration for any direction-independent upper is the actual backward even ray at one, consisting of the sites \(n=2^m\), \(m\ge0\). Assign the positive pulse weight \(1/n\) at each such site. Their wrapped left endpoints have dense tails by irrational rotation, their heights stay between two and three, and their translated count in length \(L\) is \(O(1+\log(2+L))\). Their tower membership has upper Banach density zero as well: at a fixed positive exponent separation \(h\), two solutions would give \(4(2^{s'}-3^h2^s)=(1-3^h)b\). For fixed nonzero \(b\) divisibility by \(2^{\min(s,s')}\) forbids arbitrarily large solutions, while for \(b=0\) multiplicative independence forbids the pair. The finite-shift union argument applies again. All the pulse-endpoint and Fourier mean-square conclusions thus apply to this positive residual measure although every one of its sites reaches one. It lacks the forward escape transport and its initial-source normalization.
