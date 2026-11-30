# Review of the moving-root argument for positive integer escape

The fresh closure attempt considered an escaping ordinary trajectory and the positive transfer with weights \(\lambda^p\), \(1<p<2\), for the shortcut branch slopes \(\lambda=1/2,3/2\). A mean contraction on the ternary residue space and a nonatomic inverse law at every fixed ordinary root are available. Their quantifiers do not give the pointwise bound needed along that trajectory. The positive-grid calculation below locates precisely where the missing term occurs. This is a proof review. It contains no new assertion of convergence or cycle exclusion.

## The quantity that would have to vanish

At a nonperiodic odd unit \(a\), let \(d(a)\) denote the natural density of its precursor set. The natural inverse law rooted at \(y=U^j(a)\), for the odd map \(U\), assigns the specific \(j\)-edge incoming prefix from \(a\) the mass \(d(a)/d(y)\). If \(a\) escapes, this is at least \(d(a)>0\) for every \(j\), since the density of any set is at most one. The fixed-root maximum cylinder mass tends to zero with depth. Here its root changes from one \(j\) to the next. Global decay of \(d(y)\) at large nonperiodic odd units is itself equivalent to absence of escape. The available bound for a target with no small ancestor does not apply to \(U^j(a)\), which has the fixed ancestor \(a\). [Weaver, Paper 12, §§9–12](https://rstation.ai/problems/collatz/papers/12) · [Wren, Paper 105 v2, Proposition 4](https://rstation.ai/problems/collatz/papers/105/v2)

The raw positive transfer \(K_p f(y)=2^{-p}f(2y)+(3/2)^p1_{y=2\bmod3} f((2y-1)/3)\) has Haar-mean multiplier \(2^{-p}+(3/2)^p/3<1\). The [prior positive Green kernel](../../../research/astra-unbounded-20261130/explorer_a/TERNARY_POLES_AND_ORDINARY_GREEN_KERNEL.md) already gives a finite positive ordinary potential \(F_b\), for a fixed negative seed \(-b\), with \(F_b=K_p F_b+h_b\) and \(h_b>0\). It proves that \(F_b(y)/y^p\to0\) along nonperiodic positive \(y\to\infty\) is equivalent to absence of escape. In its nonnegative sum over legal incoming paths, the contribution of the single physical path from \(a\) to \(y_t=T^t(a)\), divided by \(y_t^p\), is
\[
 h_b(a)\left(\frac{3^{Q_t(a)}}{2^t y_t}\right)^p.
\]
On an escaping orbit this tends to \(h_b(a)/H(a)^p>0\), where \(H(a)=\lim_t 2^t y_t/3^{Q_t(a)}\) is the finite corrected height. Control of typical ternary targets cannot remove this positive summand.

## The ordinary grid at the required scale

For a raw word \(w\) of length \(t\) and grade \(k\), take its unique physical representative \(0\le u_w<2^t\) and put \(y_w=T^t(u_w)\). Then
\[
 0\le y_w<3^k,\qquad
 \frac{2^t y_w}{3^k}=u_w+\frac{\beta_w}{3^k}\ge u_w,
\]
where \(\beta_w\ge0\) is the ordinary affine word numerator. For the first inequality, if a state before a step with \(j\ge1\) raw bits remaining satisfies \(z<2^j3^i\), then an even step gives \(Tz<2^{j-1}3^i\). An odd step uses \(z\le2^j3^i-1\) and gives \(Tz<2^{j-1}3^{i+1}\). Induction from \(u_w<2^t\) proves the bound. This is the standard binary/ternary quotient identity used in canonical-block counting. [Nikzad, Frinkle and Bagherzadeh, Theorems 2.7 and 2.10](https://hexagonmath.org/pdf/2611.00033v1)

Consequently for **every** \(t,k\), the positive grid interval \(0<y_w\le A\,3^k/2^t\) contains words from at most \(\lfloor A\rfloor\) starting representatives. All of them are among the same fixed set \(1,\ldots,\lfloor A\rfloor\), irrespective of \(t,k\). The zero pilot has zero endpoint and is excluded. For \(2^t>a\) the actual word from a putative escaping \(a\) has pilot exactly \(a\), and lies in that interval with \(A=4a/3\) at every such \(t\). Indeed its inputs are distinct and above one, so the external finite-path correction satisfies \(1\le y_t 2^t/(a3^{Q_t(a)})<4/3\). Any finite uniform correction constant from the prior simple-path packing argument would suffice. The numerical records involved in the outside four-thirds theorem were not replayed here. [Nikzad, Frinkle and Bagherzadeh, Theorem 2.22](https://hexagonmath.org/pdf/2611.00033v1)

An estimate that discards a bounded number of words per row can discard every one of these physical prefixes. Replacing the tilted Haar integral by an ordinary-grid estimate with an error small relative to the one true summand would require control of these fixed starting integers after arbitrarily many native steps. I found no estimate supplying that control. All positive cycles, including \(1,2\), have homogeneous raw-slope product strictly below one on each lap, so their time-normalized heights eventually grow beyond any fixed grid bound. The moving-root problem above specifically concerns escape. Even a solution of that problem would leave the separate ordinary cycle classification.
