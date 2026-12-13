# Independent integer landings under multiplicative constraints

**PROPOSED written theorem, source-qualified.** The extra input
besides [CURVATURE](CURVATURE.md) is [SIGNED (7)](SIGNED.md)
with its hypotheses. Use $G_n=(\mathbb Z/3^n)^\times$,
$X_n(u)$ the unique odd numerator representative of u over
$3^n$ in $(0,2]$, $Y_n(u)=S^n X_n(u)$ the positive odd
integer landing, with the same T and S as CURVATURE. This
time do **not** divide the trit address by the clock. Let
$\pi_*$ be the limiting landing law in [LAW](LAW.md).

## 1. Three factors with a prescribed product

For **every** choice $a_n\in G_n$ choose independent uniform
$u,v\in G_n$ and put $w=a_n/(uv)$. Then
$$
         \boxed{\displaystyle
          \mathcal L(Y_n(u),Y_n(v),Y_n(w))
                      \longrightarrow\pi_*^{\otimes3}}           \tag{1}
$$
in total variation, uniformly in $a_n$. No averaging of $a_n$
or of the depth n is needed. There is the same conclusion
for the geometric progression $u,uv,uv^2$.

Write $\eta_n$ for the single-input law. The distance to the
**current** product $\eta_n^{\otimes3}$ is
$O_A((\log(2+n))^{-A})$ for any fixed A. No a priori information
about the components of the landing integers is needed, so
one can subsequently ask which of the three reach 1.

## 2. All nonconstant multiplicative coefficients

Let $H_n(u)=f(Y_n(u))$ with $|f|\le1$, and use normalized
Fourier averages on the trit unit group. Uniformly in f,
$$
        \max_{\chi\ne1}|\widehat H_n(\chi)|
                            \ll_A (\log(2+n))^{-A}.               \tag{2}
$$
For a character of conductor $3^r$, $r\ge1$, apply CURVATURE
when $n-r\le r/100$. Otherwise set $h=\lfloor r/100\rfloor$.
For large r, SIGNED (7) at the initial density
$\frac12 1_{(0,2]}$ expresses the coefficient, up to
$O_A(r^{-A})$, as its value at $r+h$ times a multiplier
of modulus at most one. Use CURVATURE there. Consequently
at any level $n\ge r$ the coefficient is $O_A((1+r)^{-A})$.
If $r<\frac14\log_3 n$, use SIGNED again with
$h=\lfloor n/3\rfloor$. The squared modulus of the one-step
multiplier is $1/(5-4\cos\theta)$ for
$\chi(2)=e^{i\theta}$. The generator property gives distance
to $2\pi\mathbb Z$ at least $2\pi/(2\cdot3^{r-1})$.
Thus its $n-r-h$ power has modulus at most
$\exp(-c n/9^r)$, proving (2).

The proof makes a distinction between Y and the pair of
Y with the **exact time**. For a general time mark the
long average in SIGNED need not give the multiplier above.
In [PRODUCTS](PRODUCTS.md) the time was used to change
the address itself.

## 3. From the estimate to the joint law

For three bounded landing tests $|f_i|\le1$ write $H_i=f_i\circ Y_n$.
For the first assertion, finite Fourier inversion gives
$$
   \mathbb E H_1(u)H_2(v)H_3(a_n/(uv))
              =\sum_\chi\chi(a_n)
                 \widehat H_1(\chi)\widehat H_2(\chi)\widehat H_3(\chi).
$$
The constant term is the product of the marginal expectations.
For the remainder apply (2) once and Cauchy–Schwarz and Parseval
to the other two factors. For the second assertion the matching
frequencies in the three factors are $\chi,\chi^{-2},\chi$.
The squaring map has fibres of size at most two. Thus use (2)
on the first factor and the same argument with a cost of at
most $\sqrt2$ on the other two. This includes the quadratic
character, for which the middle factor is constant.

Finally $\eta_n([R,\infty))\ll1/R$ uniformly by the compact
initial grid domination and exact stationary grid push in
[TRIADIC §2](../sampling/TRIADIC.md), using the quadratic
envelope on f there. Choose $R=(\log(2+n))^{A+1}$ and test
the at most $R^3$ atoms within this cutoff using a larger
exponent in (2). The omitted marginals cost $O(1/R)$ under
either law. This gives the TV assertion. The marginal convergence
to $\pi_*$ gives (1).

In particular, fixing **even one** product in (1), the chance
of three failures converges to the cube of the stationary
failure probability. This detects every failure since
$\pi_*$ has positive mass at every odd integer by the
single-gap argument of PRODUCTS §2. We do not prove that
the joint probability goes to zero at a chosen product.
