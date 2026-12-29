# Sparse signed chains with separated valuations

**PROPOSED, written proof.** This version of [Scales](Scales.md)
targets the signed witnesses from [Tao's black triangles](Fourier.md).
Logs are binary.

Fix $0<\delta,\kappa<1$. For all sufficiently large $d$, at most
$O_{\delta,\kappa}(d^{12})$ powers of two $M$ admit **any** list of
$2\le l\le d$ nonzero integers
$$
 x_i=2^{A_i}3^{B_i}g_i,\qquad A_i,B_i\ge0,\quad g_i\in\mathbb Z,
$$
such that, for $H=\max_i|x_i|$ and $s=\sum_i x_i$,
$$
 \begin{aligned}
    &H\le 2^M,\qquad 0<|s|\prod_i |g_i|\le2^{-\delta M}H,\\
    &|v_2(x_i)-v_2(x_j)|\ge\kappa M/d\quad(i\ne j).
 \end{aligned}                                                     \tag{1}
$$
The same holds with $v_3$ in the second line. Neither monotonicity
of the exponents nor exact extraction of the prime factors is required.

## Proof

Assume $M\ge2^{d^2}$ and choose $a$ with $|x_a|=H$. Use the
unimodular matrix $F$ that replaces row $a$ by the row sum. Work
in the coordinates of $Fx$ and take the lattice
$$
       \Lambda=F\,\operatorname{diag}(2^{A_i}3^{B_i})\mathbb Z^l .
$$
Write $h_i=|(Fx)_i|$ and $L(z)=\max_i |z_i|/h_i$ on $\Lambda$.
The witness has norm one. The determinant minus the box normalization
in logarithms is
$$
  \sum_i(A_i+B_i\log3)-\sum_i\log h_i
     =\log H-\log |s|-\sum_i\log |g_i|\ge\delta M .
$$
The logarithms of successive minima satisfy
$-M\le\ell_1\le0$, $\ell_l\le M$ by the displayed basis,
and their sum lies between this determinant expression minus $\log(l!)$
and the expression itself, by Minkowski's second theorem.
As in [Positive §2](Positive.md), there is a gap from $\ell_k$
to $\ell_{k+1}$ of size at least $gM$, $g=\delta/(4d^2)$,
with $\ell_{k+1}>0$. The space of the first $k$ basis directions
chosen at the successive minima contains $Fx$.

Every proper rational space containing $Fx$ has height at least
$2^{\kappa M/d}/l$. Indeed choose independent rows of a matrix
of basis columns for the space and one more row. Cofactor expansion
on these rows, dividing by the gcd of **all** maximal minors,
gives a nonzero integral linear dependence on the coordinates
of $Fx$ with each coefficient bounded by the space's Euclidean
projective height. Transforming by $F$ gives such a dependence
on the $x_i$ with at most an extra factor $l$. But if all nonzero
coefficients had magnitudes below $2^{\kappa M/d}$, the nonzero
term with smallest original valuation would retain strictly smaller
valuation than the others, contradicting the dependence. The same
argument works for either prime.

Use [Gap §§2–3](Gap.md) on the lattice vectors, with
$u_i=\log h_i$ and $r=l-k$. At infinity the original coordinates
are already those of $F$. At 2 and 3 use the exterior changes
induced by $F^{-1}$, so the weights on rows are $-A_i$ and
$-B_i\log3$ respectively. The minors of each change and its inverse
at the original $l$-dimensional level have absolute value at most one.
The real weights $u_i+\ell_{\pi^{-1}(i)}$ combine with the finite
weights to a total of at most zero. All weights are at most $2M$
in magnitude. The height lower bound above gives $\log H_2(T)\ge
\kappa M/(2d)$ for the exterior hyperplane.

This is exactly the variable-dimension input of
[Positive §3](Positive.md), with the height lower bound there
replaced by the present one. The same auxiliary polynomial and
count of exceptional powers give the assertion. In particular
the count is for a union over dimensions, chains and positions
of the largest term. There is no count of possible rounded
systems of inequalities in this proof.

