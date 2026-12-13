# A short-divisor majorant with small fluctuations after averaging

**PROPOSED written estimate.** Keep $\ell=\log N$ natural,
$N=2^L$. On integers $x\asymp N$ take the k smooth divisor
weights $\lambda_{F_i}(x+h_i)$ of [CELLWEIGHT](CELLWEIGHT.md)
with distinct fixed shifts. Let $a=2$ or 4. For every
fixed $0<\kappa<1/10$ there is a nonnegative function
$V$ on the integers, majorizing
$$
                 \ell^k\prod_{i=1}^k|\lambda_{F_i}(x+h_i)|^a      \tag{1}
$$
on this range, with an expansion
$$
   V(x)=\sum_{d\le N^\kappa}\sum_{b\bmod d}
                      c_{d,b}\mathbf1_{x=b\bmod d},
                       \qquad c_{d,b}\in\mathbb R ,
$$
supported on odd d. With $\tau$ denoting divisor count,
$$
 \begin{split}
   \sum_b|c_{d,b}|&\ll_\kappa \ell^k\tau(d)^{C_\kappa},\\
   A_V=\sum_{d,b}c_{d,b}/d&\ll_\kappa1,\qquad
          B_V=\sum_{d,b}|c_{d,b}|/d\ll_\kappa\ell^{4k}.           \tag{2}
 \end{split}
$$
Implicit constants here and below can also depend on
the fixed shifts, functions, k and comparison constants.
The exponent $4k$ in the final bound is independent of
$\kappa$. We will also allow fixed positive linear combinations
of such majorants and all their translates.

For $H=\lfloor\exp(L^{3/4})\rfloor$, put
$V_H(x)=H^{-1}\sum_{v=0}^{H-1}V(x-v)$ without wrapping.
For any interval I of N integers, with normalized norms,
$$
                 \boxed{\displaystyle
          \|V_H-A_V\|_{L^2(I)}\ll_\kappa H^{-1/2}
                                            \ell^{O_\kappa(1)} .} \tag{3}
$$
Thus one can work with a bounded weight up to an
exponentially small **mean** error. We do not require a
pointwise short-interval bound at length H. The proof
uses the constructions in [LOCAL](../primes/LOCAL.md)
and CELLWEIGHT, recorded here as a global majorant
for use with a rare event in [EVERY](EVERY.md).

## 1. Construction

We use [CELLWEIGHT §§2–3](CELLWEIGHT.md) without a prefix
or a cell. Write $P(x)=\prod_i(x+h_i)$.
There, Fourier inversion and Hölder over the individual
transforms majorize (1) up to a constant by a positive
integral, with factor $\ell^k$, of
$$
              \prod_{\substack{p\mid P(x)\\p>p_0}}
                         \min(2^a,(T\log p/\ell)^a)
$$
where $T=1+\max|t_i|$ and the integration weight has
all fixed polynomial moments in T finite. The cutoff
$p_0>2k$ exceeds all pairwise absolute shift differences.

Take $z=N^{\xi/T}$ as there with $\xi=\xi(k,\kappa)>0$
sufficiently small. For each T increase the outside
constant as needed and replace the last product by
$$
 \left(\sum_{\substack{u\le N^{\kappa/4}\ {\rm squarefree}\\
                   p\mid u\Rightarrow p>\max(p_0,z)}}
                  C_2^{\omega(u)}\mathbf1_{u\mid P(x)}\right)
 \mathbb E_{\mathcal S}\left[
                   \left(\sum_{b\mid P(x)}z_b\right)^2\right].   \tag{4}
$$
Here $\omega$ counts distinct prime factors. The sum over
u covers $16^r$ up to a constant for the r prime factors
above $\max(p_0,z)$ by taking their first
$\lfloor\kappa r/(8k)\rfloor$ in increasing order, as in
CELLWEIGHT. For $p_0<p\le z$ include p independently in
$\mathcal S$ with probability $1-(T\log p/\ell)^a$.
The coefficients $z_b$ are the Selberg coefficients
of CELLWEIGHT §2 for this set, supported on squarefree
integers built from it and at most $N^{\kappa/8}$.
The square is at least one on avoidance of all roots
for $\mathcal S$, since $z_1=1$. The probability of
avoidance at a given x gives the small-prime portion
of the product exactly. This proves the required
inequality and nonnegativity of the integral built from (4)
everywhere.

Expand (4) before taking expectation and integration.
Each resulting modulus $d=u[b,b']$ is odd, squarefree
and $\le N^{\kappa/2}$. It has $k^{\omega(d)}$ roots
of P. There are at most $4^{\omega(d)}$ decompositions,
and $|z_b|\le\prod_{p\mid b}(1-k/p)^{-1}\le2^{\omega(b)}$.
This proves the coefficient bound of (2). For fixed T
and $\mathcal S$ the formal average factors exactly over
the u part and Selberg part by coprimality. As in
CELLWEIGHT §3 the formal average on the u side costs
at most a fixed polynomial in $1+T$, using the reciprocal
prime sum from $\max(p_0,z)$ to N. The expected formal
average of the square is
$O_{k,\kappa}((1+T)^k\ell^{-k})$ by the computation
of $1/G$ in CELLWEIGHT §§2–3. Taking absolute values in
its expansion instead costs $O_k(\ell^{3k})$ there.
Multiplication by $\ell^k$ and integration give all of
(2). In particular possible growth of the auxiliary
constant $C_2$ when $\kappa$ decreases only changes the
degree of the integrable polynomial in T.

## 2. Fourier estimate

Expand V in rational characters and group by reduced
fraction $b/r$. The constant term is $A_V$. For $r>1$
each coefficient has magnitude at most
$$
 \sum_{r\mid d}\frac1d\sum_a|c_{d,a}|
       \ll_\kappa \ell^{O_\kappa(1)}\tau(r)^{C_\kappa}/r .
$$
Here $\sum_{j\le N}\tau(j)^C/j\ll_C\ell^{O_C(1)}$
by Mertens. At each r the sum over $0<b<r$ of the
squares of the H-average multipliers is
$$
          \ll\sum_{1\le b\le r/2}
                       \min(1,r^2/(b H)^2)\ll r/H.
$$
Thus the sum of squared coefficients of $V_H-A_V$
is $\ll_\kappa \ell^{O_\kappa(1)}/H$. The distinct
frequencies are $N^{-2\kappa}$ separated. In their Gram
matrix on I the diagonal is one, and the absolute row
sums off the diagonal are $O(N^{2\kappa-1}\ell)$ by
the geometric bound and summing inverse distances.
This gives (3).

## 3. A uniform upper bound inside a rare event

Use the interval and terminal test F of [PREFIX](PREFIX.md)
with $\rho\ge L^{-D}$, here $I\subset[c N,CN]$ for
fixed $0<c<C$. Given $B>0$, choose
$P>D+B+4k+5$ first, then take $\kappa$ sufficiently small
for PREFIX (3). If $l\le\kappa L$ and $\mathcal A$ is
any event on binary classes modulo $2^l$, we have uniformly
over integer shifts v,
$$
  \mathbb E_{x\in I} F(x)\mathbf1_{\mathcal A}(x)V(x+v)
     \le A_V\, 2^{-l}\sum_{u\in\mathcal A} H_l(q(u))
                 + O_{\kappa,D,B}(\rho L^{-B}).                  \tag{5}
$$
In fact the same upper bound holds as an equality up to
the error. Apply PREFIX (3) to every term in the expansion,
translating the residue, and sum. The total error for
each binary class is at most
$O_\kappa(2^{-l} L^{-P}B_V)$, giving (5). One can decrease
$\kappa$ to accommodate both bounds, since the exponent
of $\ell$ in $B_V$ is independent of this choice.

For $l=\lfloor L^{1-\epsilon}\rfloor$ with fixed
$0<\epsilon<1$, the right side is
$$
        \ll_{\kappa,D,B,\epsilon}
                 \rho\big(\Pr_{x\in I}(\mathcal A)+L^{-B}\big)    \tag{6}
$$
by the bound $H_l(q)\le 2\rho$ on good classes and
the negligible binomial tail in PREFIX §2.
For $l=\lfloor L/\log L\rfloor$ the same right side
works with $\Pr(\mathcal A)$ replaced by
$\sqrt{\Pr(\mathcal A)}$. To see this, take
$R_0=\lfloor\kappa L\rfloor$ and use the convolution in
PREFIX §2 expressing $H_l(q)$ via $H_{R_0}(j)$.
Truncate to $|j-R_0/2|\le C_0\sqrt{L\log L}$, and
$|q-l/2|\le C_0\sqrt{l\log L}$ with $C_0=C_0(D,B,\kappa)$
large. The discarded terms in the **average over u**
cost $O(\rho L^{-B})$ by the ordinary binomial marginals.
On this range Stirling as in PREFIX (4) gives
$$
 \frac{\pi_{R_0-l}(j-q)}{\pi_{R_0}(j)}
              \ll_{C_0,\kappa}
                       \exp\big(C'_{C_0,\kappa}|q-l/2|/\sqrt l\big).
$$
Indeed the quadratic main-term difference has nonpositive
pure square terms and a cross term bounded by
$O_{\kappa,C_0}(\sqrt{(\log L)/L}\,|q-l/2|)$.
The exponential has a bounded second moment on the
binomial q by Hoeffding. Use Cauchy over u and
$\sum_j\pi_{R_0}(j)H_{R_0}(j)=\rho+O(L^{-P})$.
This proves the stated variant.
