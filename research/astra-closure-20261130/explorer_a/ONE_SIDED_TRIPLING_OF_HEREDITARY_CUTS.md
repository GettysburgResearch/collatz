# Exact left endpoint transport at every scale of a tripled cut

**Priority.** Exact oriented tripling at every input zero, the explicit digits between such transfers, and failure of perpetual tripled persistence outside a terminal case were proved in PR182 and PR221. PR182 also gives inverse tripling at every third zero and explicit births between selected levels. The direct formulas below record the left endpoint's color at every sufficiently late scale and identify the other endpoint through the odd right anchor throughout each run. The one-sided isolation of bounded native grades is a separate arithmetic observation. [PR182, Sections 1–5](https://github.com/GettysburgResearch/collatz/blob/a30402b7849c437edf245974d9f436d1f105e08e/research/high-variance-closure-20261124/BOUNDARY_RAYS.md) · [PR221, exact ternary transport](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/wild/DYADIC_BOUNDARY_ADDRESSES.md).

**Written theorem.** Let an adjacent interval with opposite binary component marks have hereditary cut \(x\), as constructed in [the refinement theorem](HEREDITARY_COMPONENT_BOUNDARIES.md). Assume \(x\) is nondyadic, let \(n_j=\lfloor 2^j x\rfloor\), and call its original left and right endpoint marks \(L,R\). For **every sufficiently large** \(j\),
\[
                        f(\lfloor 2^j(3x)\rfloor)=L .
\]
At every sufficiently large \(j\) for which \(d_{j+1}=0\), the corresponding right endpoint also has its prescribed mark \(R\). In particular this happens infinitely often. The assertion includes the possibility that \(3x\) is dyadic.

Indeed the forbidden factor \(100\) implies that the digits have no consecutive zeros after the first one. Write \(b=d_{j+1}, c=d_{j+2}\). With \(r_j=\{2^jx\}\), tails beginning with zero lie in \([1/3,1/2)\) and tails beginning with one lie in \([2/3,1)\), by comparison with the alternating minimal tails. Thus
\[
        N_j=\lfloor2^j(3x)\rfloor=3n_j+1+b,\qquad
        N_{j+1}-2N_j=b+c-1.
\]
So the digits of the triple are one exactly at adjacent input ones. For \(b=1\), the original midpoint \(2n_j+1\) becomes a left endpoint with mark \(L\). Its mark equals \(f(3n_j+2)=f(N_j)\). For \(b=0\), the preceding digit is one, so \(n_j\) is odd. The odd branch then gives \(f(3n_j+1)=f(n_j)=L\). Also \(f(3n_j+2)\) is the mark of the old midpoint, now a right endpoint of mark \(R\). This proves both assertions. The corresponding estimates for the left mark never require the actual data to be typical in a binary cylinder.

More precisely, consider any sufficiently late run of ones, in the sense that \(d_{j+1}=1\). Trace back to the most recent preceding zero and let \(m\) be the odd right endpoint introduced at that zero. For some \(u\ge 0\) one has \(n_j+1=2^u m\), since every intervening one retains the right endpoint. Hence
\[
                       f(N_j+1)= f(3(n_j+1))=f(3m),\qquad f(m)=R.
\]
The only missing right-hand identity on this whole run is \(f(3m)=f(m)\). Distinct original zeroes can introduce different \(m\). If this identity holds at every sufficiently late such \(m\), the triple has true neighboring opposite endpoint marks forever after that date; its own floor path then is the unique hereditary path. Otherwise a missing right mark means \(f(3m)=L\), while \(f(3m+1)=f(m)=R\). Failure therefore supplies a new actual boundary on \([3m,3m+1]\), on the far side of the original scaled endpoint. Its own future cut can be different from \(3x\). This distinction prevents a direct invocation of the closed-set rigidity theorem for multiplication by two and three.

The local mark identities, the bit/carry algebra, and the right-run integer identity are formalized in [HereditaryTripling.lean](HereditaryTripling.lean). The hypotheses in its structure are the two equations for an ordinary invariant mark. [Fresh Lean 4.36.0 output](../../../reports/astra-closure-20261130/explorer_a/hereditary_tripling_lean.txt). The real expansion bounds and infinite hereditary conclusions are written arguments.

## Positive one-sided isolation at every fixed native grade bound

There is an arithmetic asymmetry between the two sides of any real cut. Suppose \(i\to\infty\), \(0\le r_i\le 2^i\), and \(r_i/2^i\to u\). If \(r_i/2^i>u\) throughout, then \(Q_i(r_i)\to\infty\), for **every** real \(u\). Without the strict one-sided inequality the same holds for every \(u\notin\mathbb Z[1/6]\). Here \(Q_i\) uses the true positive shortcut steps, with zero extended as a fixed point.

Otherwise pass to an infinite subsequence with common bounded grade \(g\). For the odd positions \(t_1<\cdots<t_g<i\) the exact physical identity is
\[
  \frac{r_i}{2^i}
       =3^{-g}\left(T^i r_i-\sum_{h=1}^g3^{g-h}2^{-(i-t_h)}\right).
\]
The integer endpoint is bounded in terms of \(g\): the homogeneous term is at most \(3^g\) and the added sum is at most \(\sum_{h=1}^g3^{g-h}\). Take it constant on a subsequence. For each of the finitely many \(h\), further arrange that \(i-t_h\) is eventually constant or tends to infinity. The limit on this subsequence is a dyadic rational divided by \(3^g\), and every term sufficiently far along the subsequence is **at most** that limit, since the omitted moving contributions are positive and subtracted. This proves the two assertions.

For example, at a nondyadic hereditary tail \(u\in(0,1)\), the right endpoints relative to the original source satisfy \(r_i=\lfloor2^i u\rfloor+1\). Their native grades escape to infinity whatever the arithmetic of \(u\). If \(u\notin\mathbb Z[1/6]\), so do the left grades. After \(i\) ticks the endpoints at an original source \(n\) are the literal affine representatives
\[
          3^{Q_i(r_i)} n+T^i r_i .
\]
Consequently an inherited boundary with such a tail produces opposite colors at arbitrarily high effective grades. In fact one can extract arbitrarily long lists with increasing grades and alternating colors, choosing successively far enough along one side or the other. For triadic or dyadic tails a bounded left grade can genuinely occur in the arithmetic: for \(u=1/3\) and \(i=2h\), the left endpoint \((4^h-1)/3\) has only one odd departure by date \(2h\) when \(h\ge1\).

A large alternating family at one base \(n\) does not yet rule out that base. A three-grade covariance calculation explains a possible next step and its limitation. For three arms on a common fresh binary lift let their effective grade increments be \(c_1,c_2,c_3\in\{0,1\}\), each fair and driven by the same new fair digit. Pointwise
\[
                (c_2-c_1)(c_3-c_2)\le 0.
\]
Thus the product of the two consecutive grade gaps is a supermartingale, and remains nonnegative up to their first contact when they start positively ordered. Equal grade alone does not establish state equality. Also future binary digits of the fixed ordinary \(n\) in the hereditary argument are prescribed. A many-arm estimate must control both issues and its selection and transfer costs before it could make the harmonic series over true births converge.
