# A nonlinear lower bound before the many-cell regime

**PROPOSED.** This is a separate finite bound for [POSTERIOR §1](POSTERIOR.md). It works for arbitrary nonlinear channels, including different rules at different cells, with carries in the original cyclic group. It complements the entropy estimate there and the sharper affine laws in [ADAPTIVE](ADAPTIVE.md). It uses a large-spectrum argument of the type in Chang's lemma. We include the short proof and the translation estimate.

Use $d\ge3$ separate observations $Y_i$ of symbols in a finite abelian group A, independent conditional on inputs, with at most L values per observation. Take any fixed score in $[0,1]$ of the observations, and write $R(z)$ for the average score on uniform decompositions of z. Use natural logs and put $l=\ln L$. Suppose a set C of labels has
$$
                 R(0)-R(x-y)\ge\delta>0\qquad(x,y\in C,\ x\ne y).
$$
For actual direct sums with common-kernel perturbations use the block scores of POSTERIOR and subtract twice the total perturbation from the gap first. For [FLAGS](FLAGS.md) one can use its simple type counts and subtract the completeness losses of its (1).

Set $\tau=(\delta/(8L))^{2/(d-2)}$. For an absolute constant $C_0$ we have
$$
 \boxed{\displaystyle
       \ln |C|\ \le\ \frac{4l}{\tau}
              \ln\!\left(2+\frac{C_0 l}{\delta\tau}\right).}       \tag{1}
$$
For $A=\mathbb F_3^k$ the right side can be replaced by $(4l/\tau)\ln 3$. For fixed $\delta>0$ and $\ln |C|\asymp k$ this forces, in the cyclic case,
$$
       l\gg (d-2)\ln\left(1+\frac{k}{(d-2)\ln(2+k)}\right),         \tag{2}
$$
and on the vector space one may omit $\ln(2+k)$ inside the fraction. The constants in these consequences may depend on the gap and label rate. In particular already three arbitrary cells cost order **at least** $\log k$ bits at fixed gap, unlike the two-cell nonlinear construction of [ADAPTIVE §4](ADAPTIVE.md). For long sums use the sharper large-d entropy bound as well. These are necessary conditions, with a gap to the constructions.

## 1. What the posterior spectrum controls

Start with independent uniform $X_i$. For each character $\chi$ of A put
$$
 a_{i,\chi}(Y_i)=\mathbb E[\chi(X_i)\mid Y_i],\qquad
 s_\chi=\frac1d\sum_i\mathbb E |a_{i,\chi}|^2.
$$
We have $\sum_\chi s_\chi\le L$. Indeed by orthogonality at each output y the sum of squares is
$|A|\sum_x\Pr(X_i=x\mid y)^2\le1/\Pr(y)$ since the prior is uniform. Sum with the output weights. Character expansion of the event $\sum_i X_i=z$ yields the Fourier coefficients of R (up to character inversion) as the expectation of the score times $\prod_i a_{i,\chi}$. Thus
$$
                       |\widehat R(\chi)|\le s_\chi^{d/2}
$$
by independence, Cauchy–Schwarz and the arithmetic-geometric mean. Keep only $s_\chi\ge\tau$ to obtain P. Then $\|P-R\|_\infty\le L\tau^{(d-2)/2}=\delta/8$, so $\|P\|_\infty\le 2$. The total low-spectrum bound is where $d>2$ enters.

## 2. A small set generating the retained modes

Choose a maximal subset $\Lambda$ of the retained characters having no nonempty product with exponents in $\{0,\pm1\}$ equal to the trivial character. All retained characters are products of these using such exponents, by maximality. Let $r=|\Lambda|$. We claim $r\tau\le4l$.

For each i and fixed output y of positive probability use the probability density relative to uniform measure
$$
      Q_y(x)=\prod_{\chi\in\Lambda}
          \left(1+\tfrac12\operatorname{Re}
                       (\overline{a_{i,\chi}(y)}\,\chi(x))\right).
$$
It is positive and has integral one by the choice of $\Lambda$. Relative entropy of the posterior against uniform is at least the posterior expectation of $\ln Q_y$, by nonnegativity of relative entropy against $Q_y$. Each log factor contributes at least $|a_{i,\chi}(y)|^2/4$ since $\ln(1+t)\ge t-t^2$ on $[-1/2,1/2]$. Average over y and i. The mean mutual information is at most l, proving the claim.

In the vector case the map on labels given by the r characters has at most $3^r$ values. Equal images would force P to have equal values at zero and the difference, impossible. The general case requires an approximate version **without** a loss exponential in l.

## 3. Moving the argument of a bounded trigonometric sum

There is an absolute c such that, if $\|\arg\chi(z)/(2\pi)\|\le u<1/8$ for every frequency of P, then
$$
                  |P(z)-P(0)|\le c u\|P\|_\infty .               \tag{3}
$$
Here the norm on phases is distance to the nearest integer. To see this fix a smooth function $\phi$ supported in $(-2,2)$ equal to one on $[-1,1]$. Extend $(e^{2\pi i t}-1)\phi(t/u)$ periodically from $[-1/2,1/2]$. Its Fourier coefficients $c_j$ satisfy $|c_j|\ll\min(u^2,1/j^2)$ by integration and two integrations by parts. The second derivative has bounded integral because the undifferentiated exponential difference is $O(u)$ on the support. Thus $\sum_j|c_j|\ll u$. Applying this series to each phase gives $P(z)-P(0)=\sum_j c_jP(jz)$, proving (3).

If $r=0$ the gap already fails for two labels. Otherwise partition the r generator circles into intervals of length at most $u/r$ using $\lceil r/u\rceil$ bins each. Two labels in the same box give a difference z with every retained phase of size at most u. Taking $u=c'\delta$ sufficiently small contradicts the gap by (3) and the uniform approximation. Counting boxes proves (1).

For (2) write $x=4l/\tau$. The first bound implies $x\gg k/\ln(2+k)$, while $x\ll_\delta l\exp(2l/(d-2))$. Use $\ln(1+C t e^{2t})\ll_C t$ for $t\ge0$. In the vector case $x\gg k$ directly.

**Application.** Take $C=\{0,\ldots,3^k-1\}$ in the starting cyclic test. Under failure and the conductor input, perfect or near-perfect average completeness and $o(1)$ one-sided error give a fixed gap here. One does not have to assume the local sketches are affine or measure individual digits. Conversely (1) remains far from making the $k$-trit disclosure optimal at every intermediate d. It does not cover general degeneration after large-support perturbations by itself.
