# An explicit cycle clock from a single cubic

For integers \(u,v,w\), with \(H=\max(|u|,|v|)\ge1\), the following two effective inequalities hold:
\[
 |w+u\log 2+v\log 3|>2^{-170}H^{-4.59},\qquad
 |w+u\log 2+v\log 3|>2^{-26000}H^{-4.17}.
\]
Logarithms without a subscript are natural. The first proof uses an elementary factorial estimate and a finite integer calculation. The second also uses the published upper bound on the Chebyshev function \(\theta\) of Broadbent, Kadiri, Lumley, Ng and Wilk. Applied to the native product of a narrow positive Collatz cycle with \(p\) odd states and minimum \(s\), these give \(s<2^{175}p^{5.59}\) and \(s<2^{26005}p^{5.17}\) when the average native valuation is below 2.

The symmetric integral on the intervals \([35,40]\) and \([40,42]\) and its use for these logarithms are established methods. Woods and collaborators gave a stronger all-height theorem using a refined three-moment construction, common prime deletion and a large numerical bridge. We use their three-moment idea with only the cubic \(t(t-25)(t-49)\), a full least common multiple, and a separate proof of every estimate used here. The first displayed bound is sufficient for the order-six physical cycle argument. [Bondareva, Luchin and Salikhov, 2018](https://m.mathnet.ru/links/1d9b9977c1093c37b767dc2d807bd4a2/cheb619.pdf) · [Woods et al., §3.3 and appendix](https://doi.org/10.5281/zenodo.24706337) · [Integer replay](check_symmetric_cubic.py)

## The three rational forms

Put \(t=(x-35)^2,\ D=x(70-x)=1225-t,\ F(t)=t(t-25)(t-49)\). For \(j=0,1,2\) and any integer \(n\ge1\), integrate \(t^jF(t)^n/D^{2n+1}\) over the two intervals in order. Denote the integrals by \(I_{j1},I_{j2}\). Reflection \(x\mapsto70-x\) makes the partial fraction coefficients of \(1/x\) and \(1/(70-x)\) equal, say \(A_j\). Consequently
\[
 I_{ji}=A_j L_i+b_{ji},\qquad L_1=\log(4/3),\quad L_2=\log(9/8),\quad b_{ji}\in\mathbb Q .
\]
The rational remainder comes from endpoint evaluations of polynomial primitives and higher poles.

All the \(A_j,b_{ji}\) become integers after multiplication by
\[
 C=70\,2^n\operatorname{lcm}(1,\ldots,2n+3).
\]
Here are the details. The denominator polynomial has leading coefficient \(\pm1\), and the polynomial part of the quotient has integer coefficients and degree at most \(2n+2\). At the pole 0 the coefficient of \(x^{-h}\) is the coefficient of order \(2n+1-h\) in the Taylor expansion of the numerator divided by \((70-x)^{2n+1}\). At \(p=2,3,5,7\), substitute \(p^r X\) for \(x\), taking \(r=3,1,1,1\), respectively. The coefficient valuations of the resulting numerator are at least \(V_p=7n,2n,4n,4n\), respectively. This follows by multiplying the six linear factors with roots \(35,35,30,40,28,42\). The extra \(t^j\) is integral. Writing \(T=v_p(70)\), the denominator series has coefficients of valuation at least \(-(2n+1)T\) since \(r\ge T\). Undoing the substitution bounds the pole coefficient's valuation below by \(V_p-(2n+1)T-r(2n+1-h)\). After multiplication by \(70\,2^n\) this is at least \(r(h-1)\) at each of the four primes. This pays every endpoint power in a primitive because the endpoints and their reflections have valuations at most \(r\). At all other primes those endpoints and 70 are units. Reflection handles the other pole; the remaining primitive denominators \(h-1\) and the polynomial integration indices divide the stated least common multiple.

The three rows \((A_j,b_{j1},b_{j2})\) have rank three. A nonzero real polynomial \(Q\) of degree at most two annihilating both integrals must change sign inside each of the disjoint intervals \(0<t<25\) and \(25<t<49\), because the weight has constant strict sign in each. It therefore has degree two and a root in each. In \(z=x/(70-x)\), the residue at \(x=0\) of the corresponding differential is a nonzero constant times the coefficient of \(z^{2n}\) in
\[
 (1+z)^{4n-2d}
 \prod_{\rho}\big[(1225-\rho)(1+z^2)-2(1225+\rho)z\big],
 \qquad d=\deg(QF^n)=3n+2 ,
\]
where the product runs over the \(d\) roots with multiplicity. This follows by substituting \(x=70z/(1+z)\) in the differential. All roots lie in \([0,49]\). Replacing \(z\) by \(-z\) leaves the even coefficient unchanged, gives each quadratic strictly positive coefficients and gives the prefactor a power series with strictly positive coefficients. The residue cannot vanish. This proves independence of the rows with the two integral columns; subtracting \(A_j L_i\) preserves rank.

## Small integrals and the pole coefficient

On the entire physical interval \(0\le t\le49\),
\[
 250|F(t)|<(1225-t)^2.
\]
The replay divides the interval into 980 closed intervals of length \(1/20\). For each factor it uses its maximum absolute endpoint value and for the denominator its minimum. With the common scaling cleared, the smallest positive margin is \(19,119,380\). Since \(5\cdot49^2/1176<16\) and \(250^{25}>2^{199}\), one obtains \(|I_{ji}|<2^{4-7.96n}\).

For \(A_j\) use the Cauchy coefficient bound at radius 25 for the Taylor coefficient of degree \(2n\). Pair \(2n\) numerator factors \(x-v\) with \(2n\) copies of \(70-x\). For every \(28\le v\le42\) the ratio \(|(x-v)/(70-x)|\) on that circle is greatest at \(x=-25\), as follows by differentiating its square with respect to \(\cos(\arg x)\) and using \(25^2<70v\). All other numerator factors separately attain their maximum there. The last unpaired denominator has modulus at least 45. At \(t=3600\) the integer inequality \(F(3600)<2^{13}(25\cdot95)^2\) and \(60^4<2^{24}\) therefore give \(|A_j|<2^{24+13n}\).

## Two bounds for the full least common multiple

Write \(\psi(x)=\log\operatorname{lcm}(1,\ldots,\lfloor x\rfloor)\), with empty least common multiple one. We first prove \(\psi(x)\le1.11x\) at every nonnegative real \(x\). For \(x\le10^5\) the replay enumerates prime powers \(m\), multiplies the running least common multiple by their prime, and checks \(\operatorname{lcm}(1,\ldots,m)^5<2^{8m}\). Between prime powers the least common multiple is constant, and \(1.6\log 2<1.11\).

Let \(J(x)=\log\lfloor x\rfloor!\) and \(G(x)=J(x)-J(x/2)-J(x/3)-J(x/5)+J(x/30)\). A prime power \(m\le x\) contributes the logarithm of its prime times
\[
 B(k)= k-\lfloor k/2\rfloor-\lfloor k/3\rfloor-\lfloor k/5\rfloor+\lfloor k/30\rfloor,
 \qquad k=\lfloor x/m\rfloor.
\]
This coefficient is periodic modulo 30, lies in \(\{0,1\}\), and equals one at \(1\le k\le5\). Hence \(\psi(x)-\psi(x/6)\le G(x)\). Integral comparison gives \(|J(y)-(y\log y-y)|\le1+2\log(y+1)\) for \(y\ge0\), using \(0\log0=0\). Thus
\[
 G(x)\le \left(\tfrac12\log2+\tfrac13\log3+\tfrac15\log5-\tfrac1{30}\log30\right)x+5+10\log(x+1).
\]
The coefficient is below .922. For \(x\ge10^5\) the final term is at most \(.002x\), by monotonicity of the error divided by \(x\). Induction from \(x/6\) proves the stated \(1.11x\) since \(.924+1.11/6<1.11\).

For the second bound only, use the published inequality \(\theta(x)\le1.0001x\). Since \(\psi(x)=\sum_{a\ge1}\theta(x^{1/a})\) through \(a\le\log_2x\), we have
\[
 \psi(x)\le1.0001x+5.001\sqrt{x}\le1.002x+3400 .
\]
Indeed \(\log_2 x<4x^{1/6}\) for \(x\ge1\), by maximizing \((\log x)/x^{1/6}\). The remaining completion of the square is checked exactly. These inequalities also cover \(x<2\) directly. [Broadbent, Kadiri, Lumley, Ng and Wilk, Corollary 2.1](https://arxiv.org/abs/2002.11068)

## The determinant step

The two bounds on \(\psi\) give \(\log_2 C<c_0+cn\) with \((c_0,c)=(12,4.21)\) and \((4920,3.90)\), respectively. Write \(a=2u+3v,\ b=u+2v\). Then \(u\log2+v\log3=aL_1+bL_2\) and \(|a|+|b|\le8H\). Choose
\[
 n=\left\lceil\frac{\log_2 H+c_0+9}{7.96-c}\right\rceil .
\]
For each row \(|C(aI_{j1}+bI_{j2})|<1/2\). By rank, for some row the integer \(C(A_jw-a b_{j1}-b b_{j2})\) is nonzero. The triangle inequality gives \(|w+u\log2+v\log3|>1/(2C|A_j|)\). Inserting the bounds and rounding upward gives the two displayed losses and exponents. The checker verifies every final rational comparison.

For a cycle with total native valuation \(A<2p\), take \(u=A,v=-p,w=0\). Multiplication of its \(p\) odd edges gives \(0<A\log2-p\log3=\sum_x\log(1+1/(3x))<p/(3s)\). Since \(H<2p\), the claimed period inequalities follow directly.
