# Simultaneous precision and average error on actual product matrices

**PROPOSED written corollary of [PRODUCTS](PRODUCTS.md).**
This argument is purely matrix theoretic. It works whenever
(1) of PRODUCTS holds for a sequence of Boolean matrices,
including the ordinary finite Collatz test in (2) there.
The key point in applying [RANK §§3–4](RANK.md) is to
obtain a witness on the chosen sample scale without relying
on bounded entries of arbitrary singular projections.

Let $0\le\delta<\sqrt{p(1-p)}$, and suppose
$$
              M=Z+G+L,\qquad \|L\|_F\le\delta\sqrt{mn},
        \qquad Z_{ij}\in2^{-b}\mathbb Z,\quad G_{ij}\in2^q\mathbb Z,
$$
with integers $b\ge0$ and $q\ge1$. Then for some constants
$c,c'>0$ and all sufficiently large X,
$$
  \boxed{\displaystyle
     R=\operatorname{rank}_{\mathbb Q} Z\ge
       c'\max\left\{\frac{\log X}{1+b},
              \frac q{q+b}\min(2^q,X^c)\right\}.}                  \tag{1}
$$
In particular for binary approximations to M with a fraction
$\le\delta^2$ of wrong entries, the rank **over $\mathbb F_2$**
is at least $c'\log X$. Indeed an r-dimensional binary row
space gives at most $2^r$ distinct rows, so the lift to zeroes
and ones has ordinary rank at most $2^r$. Apply PRODUCTS
directly. There is no claim of power-sized binary rank.

## 1. Truncating by singular value

Use normalized norms and singular values as in PRODUCTS.
Take any $w$ with $\delta^2<w<p(1-p)$. By the first part
of PRODUCTS (1) and subsequence contradiction, there is
$c>0$ such that for every large X, omitting the largest
$\lfloor X^c\rfloor$ singular values from $A=M-p$ leaves
squared energy at least w. Indeed the original squared energy
tends to $p(1-p)$, so failure at exponents decreasing to
zero would give a subpower list capturing nonvanishing energy.

For an integer $K\le X^c$, take D obtained from A by dropping
all singular terms of normalized singular value $>1/\sqrt K$.
There are at most K such terms. With averages on independent
uniform row and column indices, we have
$$
 \begin{aligned}
     w\le W&=\mathbb E|D|^2\le1,\qquad
       \mathbb E[DM]=W+O(K^{-1/2}),\\
     s_1(D)&\le K^{-1/2},\qquad
       \max_i\mathbb E_j |D_{ij}|^2,\quad
       \max_j\mathbb E_i |D_{ij}|^2\le1,\qquad
       \max_{i,j}|D_{ij}|\le1+\sqrt K .
 \end{aligned}                                                       \tag{2}
$$
Use real singular functions orthonormal under the probability
laws. Orthogonality gives $\mathbb E[DA]=W$, and the constant
function tests cost at most $K^{-1/2}$. The row and column
bounds hold also for the removed terms by orthogonal
projection. In more detail, for $A_{ij}=\sum s_l u_l(i)v_l(j)$,
$\sum s_l^2 u_l(i)^2\le1$ and $\sum s_l^2 v_l(j)^2\le1$.
On the removed terms $s_l\le\sqrt K s_l^2$. Cauchy–Schwarz
bounds their sum pointwise by $\sqrt K$, proving (2).

## 2. Restriction and minor

Sample K rows and K columns independently with replacement,
using subscript zero for restriction. Then
$$
 \begin{aligned}
   K^{-2}\|D_0\|_F^2&= W+o_{\Pr}(1),\\
   K^{-2}\langle D_0,M_0\rangle&= W+o_{\Pr}(1),\\
   \mathbb E\operatorname{tr}((D_0D_0^*)^2)&=O(K^3)
 \end{aligned}                                                       \tag{3}
$$
uniformly as K grows. Indeed both averages have variance
$O(1/K)$. Pairs sharing one slot use the row or column
second moment bounds, and the case sharing both costs
$K^{-2}\mathbb E|D|^4=O(1/K)$. In the trace, the terms
with four independent slots sum to at most
$K^4\sum_l s_l(D)^4\le K^3$. The possibilities of exactly
one repeated slot cost $O(K^3)$ by (2), and those of both
slots repeated cost at most $K^2\mathbb E|D|^4=O(K^3)$.

Choose fixed $\delta<\delta'<\sqrt w$. Markov gives positive
probability bounded away from zero of
$\|L_0\|_F\le\delta'K$. Thus for sufficiently large K one
can choose a sample with that property, both averages in
(3) within a sufficiently small fixed tolerance and the trace
at most a sufficiently large constant times $K^3$.
For $B_0=M_0-L_0$ this gives
$$
 |\langle D_0,B_0\rangle|\gg K^2,\qquad
 \|B_0\|_F\le (1+\delta')K,\qquad
 \operatorname{rank}B_0\gg K .
$$
For the first bound use $W-\delta'\sqrt W\ge w-\delta'\sqrt w$.
For the last use the projection and fourth-power trace inequality
in RANK §4.

Set $K=\lfloor\min(2^q,X^c)\rfloor$ for q sufficiently large.
The determinant on a nonzero minor of size
$s=\operatorname{rank}B_0$ is bounded below by
$2^{q(s-R)-bR}$ for $R\le s$ and above by
$((1+\delta')K/\sqrt s)^s$, as in RANK §4 and
[Minor.lean](Minor.lean). Since $\log_2 K\le q$, this gives
the second bound in (1). If $R>s$ that bound follows
immediately. Finally folding entries of Z by distance to
the even integers costs no more than $2^{(1+b)R}$ distinct
rows, by RANK §3, and gives error at most $\delta$.
PRODUCTS then gives the first bound, also covering small q.

The same reasoning applies for fixed-prediction experiments
with $0<p<1$ where the first part of PRODUCTS (1) holds.
In (2) of PRODUCTS, this nondegeneracy for the late cutoff
would itself amount to a counterexample. At the central
cutoff the ordinary positive density of success suffices.
