# A stronger adjacent-carry estimate and a translated interval exponent

**PROPOSED written theorem with a rational certificate.** We use
[PR234, KERNEL](https://github.com/GettysburgResearch/collatz/blob/1aec311038e8e896d6873e11f5689331ed4f4aeb/research/integer-fibres-20261212/bands/KERNEL.md)
and [CARRY_MARGIN](https://github.com/GettysburgResearch/collatz/blob/1aec311038e8e896d6873e11f5689331ed4f4aeb/research/integer-fibres-20261212/bands/CARRY_MARGIN.md)
at the linked revision, with the p-adic Subspace Theorem input
of KERNEL §2. In their notation we can take
\[
                 \boxed{g=0.06440,\qquad \varepsilon=10^{-7}.}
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

## 3. The initial gain with the original cut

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
factors. This proves (1) with \(g=.06426\) before the next change.

## 4. Shorten the last word when the middle word has small carry

All logs in this section are binary. Use KERNEL §1, with
\(\alpha=\log_3 2,\ \gamma=1/\alpha\). Its cut gives initial
words P and U of lengths \(p,u\) with \(p+u=L\), grades \(a,b\),
and \(v=\lceil\gamma a\rceil\). Thus
\(a=\alpha v+O(1),\ b=\alpha p+O(1),\ p,u\ge L/3\)
for large L. Keep that cut but **change the number of bits tested
after U**. Set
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
offset. We check the multiplicities on these shorter residues.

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

Now choose \(z_1=.64616289,\ z_2=.61584517\) in the formulas
of §3. We have
\[
      \log N_P\le pA_1-aB_1,\qquad
      \log N_U\le uA_2-bB_2-E_*/36 .
\]
For the latter, under independent bits of bias \(z_2\) each U
of grade b has probability \(2^{-uA_2+bB_2}\).
The exponential moment of \((\gamma q(S)-|S|)/36\) to base two
on the fixed suffix of the given length is at most one since
\(1-z_2+z_2\,3^{1/36}<2^{1/36}\).
This proves the bound by Markov's inequality.

Compared with the linear upper bound in §3 evaluated at these
new \(z_i\), we save at least
\[
 e\big(\log\Lambda-\alpha\log d-(1-\lambda)\big)
                +\lambda E_*/36
       \ \ge\ r(v-u)-O(1),\qquad r=\lambda/36 .
\]
Indeed the coefficient of e exceeds r and \(e+E_*\ge v-u-1\).
As \(u=L-p\), add r to the L coefficient and subtract r from
each of the p and v coefficients. The resulting upper bounds
in billionths are \(935598826,-12,-8\), respectively. Hence
the exponent is strictly below .93560 before restoring the
subexponential factors, proving (1) as stated.

## 5. Verification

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
calculations also check the suffix tilt using integer powers,
both sets of logarithmic estimates and the coefficient of e.
They do not certify the imported analytic arguments.
