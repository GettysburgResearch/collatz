# A stronger adjacent-carry estimate and a translated interval exponent

**PROPOSED written theorem with a rational certificate.** We use
[PR234, KERNEL](https://github.com/GettysburgResearch/collatz/blob/1aec311038e8e896d6873e11f5689331ed4f4aeb/research/integer-fibres-20261212/bands/KERNEL.md)
and [CARRY_MARGIN](https://github.com/GettysburgResearch/collatz/blob/1aec311038e8e896d6873e11f5689331ed4f4aeb/research/integer-fibres-20261212/bands/CARRY_MARGIN.md)
at the linked revision, with the p-adic Subspace Theorem input
of KERNEL §2. In their notation we can take
\[
                 \boxed{g=0.06426,\qquad \varepsilon=10^{-7}.}
\]
In particular, for the positive shortcut T and any interval I of
\(2^L\) consecutive positive integers,
\[
  \#\{x\in I:(\log_2 3)\,q_i(x)\ge i-\varepsilon L
               \text{ for all }0\le i\le2L\}\ll 2^{(1-g)L},       \tag{1}
\]
where \(q_i\) counts odd departures. The implied constant is
ineffective. [FLOOR](FLOOR.md) uses the same g for the ordinary
minimum over all dates. This is a numerical improvement on the
previous \(g=0.06412\). We do not resolve pointwise descent.

## 1. The scalar change

Use the signed two-level matrix calculation of CARRY_MARGIN §§1–4.
We keep \(\lambda=7/8,\ p=8/7,\ \kappa=1/7\) and increase the
bias from .159 to \(\beta=.1614\). All decimals here are exact.
Set
\[
 S(X)=\left(\frac{(1+X)^p+(1-X)^p}{2}\right)^{-1/p},\quad
 U(X)=X S(X),\quad E(X)=1-S(X)^2-\kappa U(X)^2 .
\]
For a parent with biases \(X,Y\in[-1,1]\), write \(x=X^2,\ y=Y^2\),
\(D=x+y-xy\). With the signed matrix norm c of CARRY_MARGIN (6),
\[
 R=\frac{(1-x)(1-y)}{(1-\beta^2x)(1-\beta^2y)},\qquad
 2c^2=1+\beta^2R+\sqrt{(1-R)(1-\beta^4 R)} .
\]
We will use the following inequality for **every** child bias
\(-1\le z\le1\),
\[
 \boxed{\displaystyle
 (\beta c-\kappa)U(z)^2-E(z)/2
       \le\frac{E(X)+E(Y)}{4(1+\beta-\kappa)} .}                  \tag{2}
\]
The point is to keep both normalizing factors at the parent.
For either orientation \(\sigma=\pm1\),
\[
 S(X)S(Y)(1+\beta\sigma XY)
       \le\frac{1+\beta |XY|}{1+\kappa |XY|}
       \le 1+\beta-\kappa.                                        \tag{3}
\]
The first bound follows from \(S(X)^{-2}\ge1+\kappa X^2\)
proved below and the arithmetic-geometric mean inequality.

To check sufficiency, in the averaged estimate of CARRY_MARGIN
§4 the two parentheses at each child are the left side of (2)
for its two biases. Their mean is multiplied by the unsigned
child weight \(w_{ij}\) of that note. These weights sum to
\(1+\beta\sigma XY\). Multiplication by \(S(X)S(Y)\) therefore
leaves at most \((E(X)+E(Y))/4\) by (3), exactly the term required
for the telescoping argument. The preceding determinant and
matrix steps (3), (5), (6) of that note are unchanged at the new
bias. The first-step estimate still uses \(1+\beta+1/2<2\).
This proves CARRY_MARGIN (1) with the new parameters.

## 2. Proof of the scalar inequality

Use rational polynomials
\[
 \begin{split}
 P(x)&=.02325x^2+.0081x^3+.004x^4,\\
 V(x)&=.02325x^2+.00475x^3+.002x^4,\qquad
 A(D)=.026D-.00613 .
 \end{split}
\]
We first have
\[
 S(X)^{-2}\ge1+\kappa x+P(x),\qquad E(X)\ge V(x).
\]
Indeed write \(S(X)^{-2}=(1+w)^{7/4}\) with
\(0\le w\le2^{1/7}-1<1/8\). The even binomial coefficients are
positive, so \(w\ge w_4=\sum_{j=1}^4\binom{8/7}{2j}x^j\)
by the series and continuity. The cubic Taylor lower bound is
\(1+7w/4+21w^2/32-7w^3/128\ge 1+7w/4+.649w^2\).
The first two polynomial checks in the certificate give
\[
 7w_4/4+.649w_4^2-\kappa x-P(x)\ge0,\qquad
 P(x)-(1+\kappa x+P(x))V(x)\ge0.
\]
The latter gives the bound for E by its definition.

Next \(\beta c-\kappa\le A(D)\). Indeed \(R\ge(1-D)/(1-\beta^2D)\)
and \(1+\beta^2R+\sqrt{1-R}\) is decreasing. Substitute this
lower bound for R into that upper bound for \(2c^2\). Since
\(\kappa+A(D)>0\), it suffices to verify
\[
 \begin{split}
 J(D)&=(2(\kappa+A(D))^2-\beta^2)(1-\beta^2D)-\beta^4(1-D)\ge0,\\
 J(D)^2&\ge\beta^4(1-\beta^2)D(1-\beta^2D).
 \end{split}
\]
These are the next two polynomial checks.

Put \(r=z^2\). The left side of (2) is at most
\(S(z)^2(A(D)r-P(r)/2)\). It therefore suffices to prove
\[
 P(r)/2-A(D)r+\frac{(1+\kappa r)(V(x)+V(y))}
                            {4(1+\beta-\kappa)}\ge0 .
\]
Write \(x=u+v,\ y=u-v\), so \(D=2u-u^2+v^2\).
Use the lower bound \(V(x)+V(y)\ge2V(u)+V''(u)v^2\)
since the omitted quartic term is nonnegative. The resulting
expression is affine in \(v^2\in[0,u^2]\). The last two checks
prove nonnegativity for \(v^2=0,u^2\) on \(0\le u,r\le1\).
This proves (2).

## 3. Resulting exponent and verification

Use KERNEL §§1–2 unchanged. Its output parity word has the
required form of a triangular function of \(A+B+K\) modulo
\(2^v\), by the binary lift. In KERNEL §4 take
\[
 d=\frac{1+\beta}{1-\beta},\quad
 \Lambda=\frac{2^{2-2\lambda}}{1-\beta},\quad
 z_1=.6531088,\qquad z_2=.6232118.
\]
With \(a=\log_3 2,\ A_i=-\log_2(1-z_i),\
B_i=\log_2(z_i/(1-z_i))\), the three coefficients there satisfy
\[
 \begin{split}
 \lambda A_2-a\log_2 d+(3+a\log_2 d)\varepsilon&\le .935735616,\\
 \lambda(A_1-A_2-aB_2)+a\log_2 d&\le-.000001922,\\
 \log_2\Lambda-\lambda a B_1&\le-.000000469 .
 \end{split}
\]
This leaves strict slack at \(1-g=.93574\) for the subexponential
factors and proves (1).

[The certificate](check_bias.py) uses rational arithmetic throughout.
On the unit interval it represents a degree at most n polynomial
in the basis \(\binom nj x^j(1-x)^{n-j}\) by interpolation at
\(i/n\), \(0\le i\le n\). Nonnegative coefficients certify a
lower bound of zero. If needed, subdivision at the midpoint by
de Casteljau's algorithm gives the coefficients on each half.
For two variables apply the same checks separately in the two
coordinates, using degree four in each. For logarithms the
certificate uses the odd power series in \((x-1)/(x+1)\)
through power 63 with a geometric bound on the tail. These
calculations do not certify the imported analytic arguments.
