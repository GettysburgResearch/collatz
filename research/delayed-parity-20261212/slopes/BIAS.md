# A stronger adjacent-carry estimate and a translated interval exponent

**PROPOSED written theorem with a rational certificate.** We use
[PR234, KERNEL](https://github.com/GettysburgResearch/collatz/blob/1aec311038e8e896d6873e11f5689331ed4f4aeb/research/integer-fibres-20261212/bands/KERNEL.md)
and [CARRY_MARGIN](https://github.com/GettysburgResearch/collatz/blob/1aec311038e8e896d6873e11f5689331ed4f4aeb/research/integer-fibres-20261212/bands/CARRY_MARGIN.md)
at the linked revision, with the p-adic Subspace Theorem input
of KERNEL §2. In their notation we can take
\[
                 \boxed{g=0.06500,\qquad \varepsilon=10^{-7}.}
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
Take
\[
 \lambda=.85745,\qquad p=1/\lambda,\qquad \kappa=p-1,\qquad
 \beta=.18795,\qquad C=1.0045 .
\]
All decimals here are exact. Set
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
       \le\frac{E(X)+E(Y)}{4C} .}                  \tag{2}
\]
The point is to keep both normalizing factors at the parent.
For either orientation \(\sigma=\pm1\),
\[
 S(X)S(Y)(1+\beta\sigma XY)
       \le\frac{1+\beta |XY|}{1+\kappa |XY|+.026873 |XY|^2}
       \le C.                                                      \tag{3}
\]
The first bound follows by Cauchy–Schwarz from the polynomial
lower bound for \(S(X)^{-2}\) below. The second follows from
\((\beta-C\kappa)^2<4C(.026873)(C-1)\).

To check sufficiency, in the averaged estimate of CARRY_MARGIN
§4 the two parentheses at each child are the left side of (2)
for its two biases. Their mean is multiplied by the unsigned
child weight \(w_{ij}\) of that note. These weights sum to
\(1+\beta\sigma XY\). Multiplication by \(S(X)S(Y)\) therefore
leaves at most \((E(X)+E(Y))/4\) by (3), exactly the term required
for the telescoping argument. The preceding determinant and
matrix steps (3), (5), (6) of that note are unchanged at the new
bias. The first-step estimate still uses \(1+\beta+1/2<2\).
This proves CARRY_MARGIN (1) and (2) with the new parameters.

## 2. Proof of the scalar inequality

Use rational polynomials
\[
 \begin{split}
 10^6P(x)&=26873x^2+9120x^3+4480x^4+2628x^5+1715x^6,\\
 10^6V(x)&=26873x^2+4651x^3+2983x^4+1761x^5+637x^6,\\
 10^6A(D)&=29861D-6676 .
 \end{split}
\]
We first have
\[
 S(X)^{-2}\ge1+\kappa x+P(x),\qquad E(X)\ge V(x).
\]
Indeed write \(S(X)^{-2}=(1+w)^s\) with \(s=2\lambda\) and
\(0\le w\le2^\kappa-1<1/8\), as \(\kappa<1/6\).
The even binomial coefficients are positive, so
\(w\ge w_6=\sum_{j=1}^6\binom p{2j}x^j\) by the series and
continuity. Taylor expansion through the cubic gives the lower bound
\[
  1+sw+\tfrac12 s(s-1)w^2(1+(s-2)w/3)\ge1+sw+.6057w^2
\]
because the fourth derivative is positive.
The first two polynomial checks in the certificate give
\[
 sw_6+.6057w_6^2-\kappa x-P(x)\ge0,\qquad
 P(x)-(1+\kappa x+P(x))V(x)\ge0.
\]
The latter gives the bound for E by its definition.

Next \(\beta c-\kappa\le A(D)\). Indeed \(R\ge(1-D)/(1-\beta^2D)\)
and the right side for \(2c^2\) is decreasing in R, with
derivative at most \(\beta^2-1/2\) for \(0<R<1\).
Substitute this lower bound for R. Since
\(\kappa+A(D)>0\), it suffices to verify
\[
 \begin{split}
 J(D)&=(2(\kappa+A(D))^2-\beta^2)(1-\beta^2D)-\beta^4(1-D)\ge0,\\
 J(D)^2&\ge\beta^4(1-\beta^2)D(1-\beta^2D-\beta^4(1-D)).
 \end{split}
\]
These are the next two polynomial checks.

Put \(r=z^2\). The left side of (2) is at most
\(S(z)^2(A(D)r-P(r)/2)\). It therefore suffices to prove
\[
 P(r)/2-A(D)r+\frac{(1+\kappa r+P(r))(V(x)+V(y))}
                            {4C}\ge0 .
\]
Write \(x=u+v,\ y=u-v\), so \(D=2u-u^2+v^2\).
Use the lower bound \(V(x)+V(y)\ge2V(u)+V''(u)v^2\)
since all omitted terms are nonnegative. The resulting
expression is affine in \(v^2\in[0,u^2]\). The last two checks
prove nonnegativity for \(v^2=0,u^2\) on \(0\le u,r\le1\).
This proves (2).

## 3. Shorten the last word when the middle word has small carry

All logs in this section are binary. Use KERNEL §1, with
\(\alpha=\log_3 2,\ \gamma=1/\alpha\). Its cut gives initial
words P and U of lengths \(p,u\) with \(p+u=L\), grades \(a,b\),
and \(v=\lceil\gamma a\rceil\). Thus
\(a=\alpha v+O(1),\ b=\alpha p+O(1),\ p,u\ge L/3\)
for large L. Keep that cut but **change the number of bits tested
after U**. Here p is a word length independent of the norm
exponent in §1. Set
\[
 E_*=\max_{S\ \mathrm{suffix\ of}\ U}(\gamma q(S)-|S|),\qquad
 w=\min(v,u+\lceil E_*\rceil),\qquad e=v-w .
\]
Here \(q(S)\) counts ones and the empty suffix is included.
In addition to \(p,a,b\), freeze one maximizing suffix length
and grade, costing polynomially many choices. The next w parity
bits have grade \(c'\ge\alpha(u-e-\varepsilon L)-O(1)\)
by the barrier at \(L+w\).

Reduce KERNEL (4) modulo \(2^w\) and keep its fixed additive
offset. The parity word of the sum has the required triangular
form for CARRY_MARGIN, by the binary lift in KERNEL §3.
We check the multiplicities on these shorter residues.

* The first function of P has multiplicity at most
  \(2^{e+\varepsilon L+o(L)}\), simply restoring the missing e
  bits before applying KERNEL §2.
* The function of U has multiplicity at most
  \(2^{2\varepsilon L+o(L)}\). Indeed the carry \(C_U\)
  is at most \(L2^{u+E_*}\) by bounding its individual terms.
  Together with KERNEL (3) this gives \(C_U\le L2^{w+\varepsilon L}\).
  In KERNEL §2 provide \(\lceil2\varepsilon L\rceil\) extra bits
  of \(B_*\) above bit length w. The difference J there is
  divisible by \(2^{u+w+\lceil2\varepsilon L\rceil}\), K by
  \(3^{a+b}=2^{p+v+O(1)}\). As before both have size at most
  \(2^{u+\gamma(a+b)+O(1)}\). If \(J-K\ne0\), its bound
  \(L2^{w+\varepsilon L}\) rules out a zero coordinate since
  \(w\le v\) and \(p,u\ge L/3\). The same three-place product
  is at most \(2^{-\varepsilon L+o(L)}\) and \(K/J\to1\),
  so the identical Subspace Theorem argument forces agreement.

Set \(d=(1+\beta)/(1-\beta)\) and
\(\Lambda=2^{2-2\lambda}/(1-\beta)\).
Write \(N_P,N_U\) for the numbers of distinct words in these
two lists. Apply the **function** inequality CARRY_MARGIN (2),
as strengthened in §§1–2 above, with the residue multiplicities
as the two functions. In counting norms each function of total
sum N and maximum M has \(1/\lambda\)-norm at most
\(N^\lambda M^{1-\lambda}\). The actual pairs still determine
their starts by their L bits. Thus the logarithm of their number is
at most
\[
 \lambda\log(N_P N_U)+(1-\lambda)e+3\varepsilon L
                +w\log\Lambda-c'\log d+o(L).
\]
We deliberately retain the old allowance for the
\(3\varepsilon L\) term. This uses the triangular parity
function of the sum on all w-bit pairs, even those not realized
by any actual start.

Choose \(z_1=.65170206,\ z_2=.61625565,\ t=9/80\).
Put \(A_i=-\log(1-z_i),\ B_i=\log(z_i/(1-z_i))\). We have
\[
      \log N_P\le pA_1-aB_1,\qquad
      \log N_U\le uA_2-bB_2-tE_* .
\]
For the latter, under independent bits of bias \(z_2\) each U
of grade b has probability \(2^{-uA_2+bB_2}\).
The exponential moment of \(t(\gamma q(S)-|S|)\) to base two
on the fixed suffix of the given length is at most one since
\(1-z_2+z_2\,3^t<2^t\).
This proves the bound by Markov's inequality.

Using \(w=v-e\) and the lower bound for \(c'\) gives a saving
over the unshortened expression with no suffix restriction of
\[
 e\big(\log\Lambda-\alpha\log d-(1-\lambda)\big)
                +\lambda t E_*
       \ \ge\ r(v-u)-O(1),\qquad r=\lambda t .
\]
Indeed the coefficient of e exceeds r and \(e+E_*\ge v-u-1\).
Substitute \(u=L-p\) and the formulas for \(a,b\). The log count
is bounded by \(C_L L+C_p p+C_v v+o(L)\), where
\[
 \begin{split}
 C_L&=\lambda A_2-\alpha\log d+(3+\alpha\log d)\varepsilon+r,\\
 C_p&=\lambda(A_1-A_2-\alpha B_2)+\alpha\log d-r,\\
 C_v&=\log\Lambda-\lambda\alpha B_1-r .
 \end{split}
\]
Upper bounds in billionths are \(934997459,-33,-22\), respectively.
The exponent is strictly below .935 before restoring the
subexponential factors, proving (1).

## 4. Verification

[The certificate](check_bias.py) uses rational arithmetic throughout.
On the unit interval it represents a degree at most n polynomial
in the basis \(\binom nj x^j(1-x)^{n-j}\) by interpolation at
\(i/n\), \(0\le i\le n\). Nonnegative coefficients certify a
lower bound of zero. If needed, subdivision at the midpoint by
de Casteljau's algorithm gives the coefficients on each half.
For two variables apply the same checks separately in the two
coordinates, using degree six in each. For logarithms the
certificate uses the odd power series in \((x-1)/(x+1)\)
through power 63 with a geometric bound on the tail. These
calculations also check the suffix tilt using integer powers,
the logarithmic estimates and the coefficient of e.
They do not certify the imported analytic arguments.
