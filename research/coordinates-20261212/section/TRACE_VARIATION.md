# Variation in depth on the entire rational grid

**PROPOSED written theorem.** The bound here uses the
one-more-trit argument in [MARKED](MARKED.md), hence Tao's
white point estimate. It is independent of (S). For the
identification of the limiting defect with escape, use (S)
as in [FREQUENCIES](FREQUENCIES.md).

Use $q\ge1$ prime to six. On positive odd numerators over q,
write $X_q$ for the grid, including nonreduced fractions.
Let $\mathcal V$, c, $c_i$, $\ell_i$, g and $C_d(q)$ be
as in [SURVIVAL](SURVIVAL.md). In particular $g(v)=G(v)/v$
is a function only of the real argument. Use the whole
terminal loss vector
$$
 D_d(y)=(1-c(y))\mathcal V^d g(y)
       =F^{[d]}(y,y)=\frac{K^{[d]}(y,y)}{y(3y+1)},\qquad
 C_d(q)=q^{-1}\sum_{y\in X_q}D_d(y)-\nu .
$$
The stationary real cutoff in $K^{[d]}$ is important.
Put $T=\lfloor(\log_2 q)/8\rfloor$. For every fixed $A>0$
we obtain
$$
 \boxed{\quad
  \frac1q\sum_{d\ge T}\sum_{y\in X_q}
                   |D_{d+1}(y)-D_d(y)|
       +\sup_{d\ge0}|C_d(q)|
       +\sum_{d\ge0}|C_{d+1}(q)-C_d(q)|
                  \ll_A (1+\log q)^{-A} .\quad}                 \tag{1}
$$
No aggregation of the terminal losses is required in the
first term. It allows an independent test function of
absolute value one at each depth and each terminal point.

There is a comparison to continuum integration retaining
almost $\log_3 q$ trits. For $h\ge0$, let $\phi(v,z)$ use h
trits, with supremum and real total variation each at most
one **separately** on each trit cylinder. Put
$$
 B_d(\phi)=\frac1q\sum_{y\in X_q}D_d(y)\phi(y,y)
        -\frac12\int F^{[d]}(v,z)\phi(v,z)\,dv\,dz .
$$
Uniformly for $0\le h\le\log_3 q$ we have
$$
 \boxed{\quad
  \sup_d\sup_\phi |B_d(\phi)|
       +\sum_{d\ge0}\sup_\phi|B_{d+1}(\phi)-B_d(\phi)|
     \ll_A (1+\log q)^{-A}+\frac{3^h(1+\log q)^2}{q}.
                    \quad}                                      \tag{2}
$$
In particular this is superpolynomial in inverse log q
for $h\le(1-\epsilon)\log_3 q$ at any fixed $\epsilon>0$.

## 1. The change in one step

Let $b=\mathcal V g-g$. It is bounded uniformly over all
the grids, since $K^{[1]}(y,y)\le3G(y)\le6y$. For $y\ge1$,
$$
      b(y)=\frac{\rho_1(y)-1}{y}+O(y^{-3/2}),                    \tag{3}
$$
by the square-root moment of the stationary series and
the single trit test. This estimate is uniform in q.
The difference at date d is the image of b by d odd
transitions, with loss $\ell_d(x)$ at $S^d x$ for each
input x. For all large $X=2^m$, (7) of SURVIVAL at $j=0$
with its direct proof in §§2–3 and (3) give
$$
 \sum_{d\ge0}\sum_{y\in X_q}
  \left|\sum_{\substack{x\in X_q\cap[X,2X)\\S^d x=y}}
                                  b(x)\ell_d(x)\right|
                    \ll_A q m^{-A}.                            \tag{4}
$$
No source construction is used at $j=0$. In (3) the
remainder costs $O(q/\sqrt X)$ by $\sum_d\ell_d\le1$.
The bounded initial segment likewise costs $O(q)$.
This proves finite total variation on every grid.

## 2. Removing the first source octaves at late dates

Assume q large, take $0<\eta=1/100$ and
$X_0=2^{\lfloor\eta T\rfloor}$. For $x<X_0$ the sum of all
later losses from date T is at most $c_T(x)$. If the
first $T-1$ complete gaps have total at least $1.9(T-1)$,
the term for the T-th odd departure in
$$
  c_T(x)=\frac{x}{x+\sum_{i=1}^T 2^{t_{i-1}}3^{-i}}
$$
alone gives $c_T(x)\ll X_0 2^{-(1.9-\log_2 3)T}$;
$t_i$ counts all divisions through gap i. The exceptional
fraction of numerators up to $qX_0$ is
$O(2^{-c_0 T})$ for an absolute $c_0>0$. Indeed it is
decided in at most $2T+1$ bits, with the first bit odd.
Every remaining bit in a full period is fair by the
shortcut parity bijection on numerators with odd increment
q. The elementary binomial upper tail applies. Incomplete
periods can be absorbed by counting full covering periods,
since $q\ge2^{8T}$.

On the exceptions sum the bound $|b(x)|\ll(1+x)^{-1}$
instead of its supremum. Apply the same covering-period
argument separately to $0<x\le1$ and to each octave up
to $X_0$. Thus their contribution is
$O(q(1+T)2^{-c_0 T})$. On the other inputs the preceding
bound for $c_T$ is exponentially small. For $x\ge X_0$
sum (4) with an arbitrarily large exponent. This proves
the first term in (1).

## 3. Quadrature before the cut

For any d and $j=\max(d,h)$, the sampling discrepancy
satisfies
$$
          \sup_\phi |B_d(\phi)|\ll
                       3^j(1+\log q)/q .                         \tag{5}
$$
For the integral on $0<v<1/q$ use
$\int K^{[d]}(v,z)\,dz=G(v)\le2v$; there are no sampled
points there. On the rest, group odd numerator samples
according to their j trits, so the spacing is $2\cdot3^j/q$.
On an octave $[U,2U)$ the supremum plus total variation
of the integrand on each cylinder is bounded by a constant
times
$$
                   K^{[d]}(2U,z)/(U(3U+1)).
$$
Use monotonicity of the cumulative and the reciprocal
kernel separately, including the assumed variation of
the test. Averaging the bound over cylinders costs
$O(1)$ for $U\le1$ and $O(U^{-2})$ for $U>1$.
The progression estimate with this variation, summed
over octaves from $1/q$, proves (5).

Use (5) through $d=\max(T,h)$. Thereafter the continuum
integral no longer changes, by trit conditioning.
The first term of (1) controls all remaining changes,
so summing (5) and using $3^T\le q^{1/4}$ gives (2).
Taking the constant test and $h=0$ finishes (1).

## 4. Harmonic weights in the Dirichlet series

Write $P(s)$ for the Euler product
$\prod_{p\ge5}(1-p^{-s})^{-1}$ when $\Re s>1$.
At every real t,
$$
 \lim_{d\to\infty}\sum_{(q,6)=1}q^{-1-it} C_d(q)
      =-P(2+it)\sum_{(r,6)=1}\frac{\Delta^\circ(r)}{r^{2+it}} .  \tag{6}
$$
Here $\Delta^\circ(r)$ is the primitive escape deficit of
DENOMINATORS (10). The convergence is uniform with every
fixed number of derivatives in t. In fact the sum over d
of the uniform norms of successive differences of any
one derivative is finite.

To prove this use (1) with exponent exceeding the derivative
order plus two, then the fixed-q limit
$-\Delta(q)/q$ and $\Delta(q)=\sum_{r\mid q}\Delta^\circ(r)$.
All rearrangements at these weights are absolute, using
nonnegativity of primitive deficits. The right side extends
analytically into $\Im t<1-H_2(\log_3 2)$ by the entropy
bound on $\Delta(q)$ in RATIONAL_FLUX. At $t=0$ it is
strictly negative exactly if a positive odd rational escapes,
where removing factors of three in the denominator just
requires a finite number of initial odd transitions.

The additional factor $1/q$ in (6) is essential to this
proof. The unweighted prime trace involves mass at much
larger denominators. We have not proved that its limit
vanishes.
