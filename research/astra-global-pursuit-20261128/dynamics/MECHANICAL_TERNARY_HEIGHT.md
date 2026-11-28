# The critical mechanical address has exponential ordinary completion height

Let \(\gamma=\log_2 3\), \(S_i=2+\lceil i\gamma\rceil\) for \(i\ge1\), and
\[
 Y_*=\sum_{i\ge1}3^{i-1}2^{-S_i}\quad\hbox{in }\mathbb Z_3.
\]
This is the fixed root where the critical ceiling coefficients grow at least linearly in [GAIN_WALL_PROFILES.md](GAIN_WALL_PROFILES.md). Every signed integer \(v\equiv Y_*\pmod{3^m}\) satisfies, for all sufficiently large \(m\),
\[
                         |v|\gg 3^{m/2}.                              \tag{1}
\]
For fixed odd \(D>0\) coprime to three the same bound holds for \(|v|\), with the onset allowed to depend on \(D\), if \(v/D\equiv Y_*\pmod{3^m}\). The 3-adic number \(Y_*\) is transcendental over \(\mathbb Q\). These conclusions concern the specified mechanical obstruction.

## Periodic rational approximations from both sides

Let \(p/q,p'/q'\) be consecutive continued-fraction convergents of \(\gamma\), with \(q'>q\). Their cross determinant is a unit, and every rational strictly between them has reduced denominator at least \(q+q'\). If \(p/q>\gamma\), use \(F_i=\lceil ip/q\rceil,\ d=2\). If \(p/q<\gamma\), use \(F_i=\lfloor ip/q\rfloor,\ d=3\). Then
\[
                      S_i=d+F_i\qquad(1\le i<q+q').                  \tag{2}
\]
Indeed in the upper case a discrepancy requires an integer in \([i\gamma,ip/q)\). In the lower case it requires an integer in \((ip/q,i\gamma]\). Neither endpoint at \(i\gamma\) is integral. The endpoint conventions at integer multiples of \(q\) are the reason for the two choices of \(d\).

Since \(F_{i+q}=F_i+p\), the periodic affine sum evaluates in \(\mathbb Q_3\) to
\[
 R=\sum_{i\ge1}3^{i-1}2^{-d-F_i}
    =\frac{a}{b},\quad
 a=\sum_{i=1}^q3^{i-1}2^{p-F_i},\qquad b=2^d(2^p-3^q).             \tag{3}
\]
The final summand of \(a\) is odd and every earlier summand is even, since \(p/q>1\) after the initial convergents. In particular \(v_2(R)=-d\). Also \(3\nmid b\). Equation (2) gives \(v_3(Y_*-R)\ge q+q'-1\).

Every \(i\le q\) satisfies \(|F_i-i\gamma|\le2\) by the convergent error bound \(|p-q\gamma|<1/q'\). Thus \(a\asymp q3^q\), while \(0<|b|\ll 3^q/q'\) follows by subtracting \(3^q\) from \(2^p\). Consequently the usual reduced height is at most \(C q3^q\) and \(|R|\gg q q'\) in the real norm. These signs alternate, with \(R>0\) for the upper convergents.

## Integer exclusion at every depth

Choose the last convergent denominator \(q\le m/2\). Then \(q'>m/2\), and
\[
                 L=\min(m,q+q'-1)\ \ge\ q+m/2-1.
\]
The integer \(vb-Da\) is divisible by \(3^L\). It is nonzero since \(D\) is odd and \(v_2(R)<0\). Also \(D|a|\ll D q3^q=o(3^L)\) uniformly as \(m\to\infty\) for each fixed \(D\). Hence \(|v b|\ge3^L/2\) eventually. The upper bound on \(|b|\) gives the slightly stronger \(|v|\gg q'3^{m/2}\), and in particular (1). The extra initial offset \(2\) makes the exclusion of exact integer coincidences immediate for both signs.

## Transcendence

Write \(\varphi=(1+\sqrt5)/2\). The ratios of consecutive denominators have \(\limsup q'/q\ge\varphi\), from the recurrence \(r_{\mathrm{next}}\ge1+1/r\). Equations (2) and (3) show that for each \(\mu<1+\limsup q'/q\), infinitely many of these rationals of reduced height \(H\) satisfy
\[
                     |Y_*-R|_3 < H^{-\mu}.
\]
They include infinitely many distinct rationals since \(|R|\gg q q'\) at the real place. A fixed rational \(u/v\ne R\) has \(|u/v-R|_3\gg_{u,v} H(R)^{-1}\), by clearing reduced denominators and bounding the ordinary size of the nonzero numerator. This excludes rational \(Y_*\). The one-place 3-adic Roth theorem excludes algebraic irrational \(Y_*\), as \(1+\varphi>2\). The only transcendence input is [D. Ridout, *The p-adic generalization of the Thue–Siegel–Roth theorem*, Mathematika 5 (1958), 40–48](https://doi.org/10.1112/S0025579300001339).

The continued-fraction and periodic-word method is related to work on the forward **2-adic** Collatz parity conjugacy by [López and Stoll, Integers 9 (2009), A13](https://doi.org/10.1515/INTEG.2009.014) and to the recent [De Jesús preprint on transcendence of its Sturmian values](https://hexagonmath.org/2611.00108v2). The sum here is the ternary root of a backwards odd-gap word. Formula (1) uses the shifted word and gives a bound for all ordinary representatives at every depth. No frequency of occurrence on arbitrary escaping trajectories follows from this specialization.

There is also a positive-source precedent for the exponent \(1/2\) in (1). [Weaver 84/v1, Theorem 1](https://rstation.ai/problems/collatz/papers/84) proves \(x\ge 2^{N/2-7}\) for every positive integer realizing any length-\(N\) critical mechanical binary factor. Remove the initial extra inverse gap at \(Y_*\). The remaining reversed list is still a critical mechanical factor and its endpoints are comparable up to \(O(m)\), since all its partial gains are between fixed constants. Thus the positive unweighted lower \(\gg3^{m/2}\) also follows from that theorem. The present Farey estimate supplies the growing \(q'\) multiplier, signed fixed-denominator separation and a 3-adic transcendence conclusion. [FIXED_DENOMINATOR_MECHANICAL_BLOCKS.md](FIXED_DENOMINATOR_MECHANICAL_BLOCKS.md) treats arbitrary intercepts and both directions.
