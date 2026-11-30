# What an algebraic homogeneous height would force on one escaping trajectory

**PROPOSED written theorem using Schlickewei's subspace theorem.** As in [the physical defect note](REAL_DEFECT_ATOMS_ON_ONE_ESCAPE.md), consider one fixed positive ordinary escaping source, its odd states \(x_i\), cumulative divisions \(A_i\ge i\), homogeneous height \(\alpha=H(x_0)>0\), and its real defect \(d_i=3^i2^{-A_i}\alpha-x_i>1\). The assumption that \(\alpha\) is algebraic is **additional**. We derive an obstruction for actual states and moving rational translations even when the exponents are unbounded. Algebraicity is invariant throughout the component, since any two corrected heights there differ by a product of integral powers of two and three.

Let \(S\) be any fixed finite set of primes containing 2 and 3. For an integer \(u\ne0\), put \([u]_S=\prod_{p\in S}p^{v_p(|u|)}\) and \(u^{(S)}=|u|/[u]_S\). Choose after seeing the trajectory any integers \(a_i,b_i\) with \(b_i\ge1\), \(\log(1+|a_i|+b_i)=o(i)\). At dates with \(m_i=b_i x_i+a_i\ne0\) put
\[
                E_i=\frac{b_i|a_i-b_i d_i|}{[m_i]_S[b_i]_S}.
\]
For algebraic \(\alpha\), for every \(\epsilon>0\) we have \(E_i>e^{-\epsilon i}\) at all sufficiently late such dates. The same assertion holds along an arbitrary subsequence on which the coefficient-size condition holds. In particular observing an exponential saving infinitely often would prove \(\alpha\) transcendental; this conclusion concerns the homogeneous height, not the integrality of the actual positive source.

### Proof and cancellation at the three places

Use the nonzero integer vector \((P_i,Q_i)=(2^{A_i}m_i,b_i3^i)\). At infinity take the independent linear forms \((X-\alpha Y,Y)\), and at each \(p\in S\) the coordinate forms \((X,Y)\). The product of all their absolute values at the vector is **exactly** \(E_i\), because
\[
 P_i-\alpha Q_i=2^{A_i}(a_i-b_i d_i),\quad
 \prod_{p\in S}|P_iQ_i|_p=\frac{2^{-A_i}3^{-i}}{[m_i]_S[b_i]_S}.
\]
There is a constant \(C\) with \(\max(|P_i|,Q_i)\le e^{Ci}\): \(x_i+1\le(3/2)^i(x_0+1)\) and \(2^{A_i}\le3^i\alpha\), since \(H_i\ge1\). If \(E_i\le e^{-\epsilon i}\) infinitely often, the integer-vector form of the \(S\)-adic Subspace Theorem puts these vectors in a finite union of rational lines. If using its primitive-vector form, division by the common gcd does not increase either the product (the scale factor is the square of the gcd away from \(S\)) or the height. No line with a finite nonzero ratio can contain infinitely many original vectors because
\[
      v_2(P_i/Q_i)=A_i+v_2(m_i)-v_2(b_i)\ge i-o(i)\to\infty.
\]
The two coordinate lines are excluded by nonzero coordinates. This proves the assertion. The forms are fixed within the argument; the arbitrary rational translations occur only in the integer vectors. [H. P. Schlickewei, *On linear forms with algebraic coefficients and Diophantine equations*, J. Number Theory 9 (1977)](https://doi.org/10.1016/0022-314X(77)90073-7) · [Statement in integer-vector form](https://pub.math.leidenuniv.nl/~evertsejh/02-stieltjes.pdf)

### Consequence at positive lower speed

Suppose \(v=\liminf_i i^{-1}\log x_i>0\). For each \(0<w<v\) every sufficiently late \(x_j\ge e^{wj}\), hence the defining product of \(H_i/x_i\) gives
\[
                   d_i/x_i=O_w(e^{-wi}).
\]
In particular \(m_i\ne0\) eventually and \(|a_i-b_i d_i|/|m_i|\le e^{-vi+o(i)}\) in the limsup logarithmic sense. Since \(E_i=b_i^{(S)}m_i^{(S)} |a_i-b_i d_i|/|m_i|\), the previous result implies
\[
                     \liminf_i\frac{\log m_i^{(S)}}i\ \ge v.       \tag{1}
\]
If the speed \(i^{-1}\log x_i\to v>0\) actually exists, then \(\log |m_i|/i\to v\), so
\[
                         \log[m_i]_S=o(i).                            \tag{2}
\]
Thus at constant positive speed and algebraic height every subexponentially specified affine form in the actual state has subexponential smooth part, even choosing the affine form anew at every date. The choice \(a_i=1,b_i=1\) controls long runs of valuation-one steps, via the binary valuation of \(x_i+1\). The choice \(a_i=0,b_i=1\) controls prime powers in the state itself. A prime set changing with the date is outside the theorem.

For a concrete comparison with symbolic recurrence, take any earlier dates \(s_i=o(i)\). The affine form \(m_i=x_i-x_{s_i}\) meets the hypotheses, since \(x_{s_i}+1\le(x_0+1)(3/2)^{s_i}\). The number of consecutive raw shortcut parity bits which agree at these two starting states is exactly \(v_2(m_i)\): each identical branch lowers the valuation of the difference by one, until the first differing parity. Equation (2) bounds that length by \(o(i)\). Likewise any signed rational shadow \(u_i/b_i\) of odd denominator and logarithmic height \(o(i)\) matches the raw history beginning at odd date \(i\) for at most \(o(i)\) bits, unless the two starting values coincide. For \(b_ix_i-u_i=0\) coincidence is eventually impossible at positive speed and sublinear height. Thus a proportional raw shadow infinitely often under these speed and height-size hypotheses implies transcendence of the corrected height.

The physical source remains ordinary in every case. **OPEN.** A hypothetical escape need not have constant positive speed or an algebraic corrected height. Even with both properties no result forces one of its true moving affine forms to violate (1) or (2). Distinct fixed-component ancestors cannot be substituted for dates on this same trajectory.
