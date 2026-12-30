# Several ordinary futures from one sample

**Explore · PROPOSED · source-qualified.** This strengthens
[Ordinary](Ordinary.md) and [Separation §1](Separation.md)
to a comparison in **joint** total variation, including
exact integer endpoints. The distinction from tests on
separate marginals is necessary for [Curves](Curves.md).

## 1. The vector comparison

Put $d=\log_2 N$, $1\le r\le(\log d)^{2/5}$.
Take all large N. Each coordinate is
$x_i=A_i+v_i$ with $A_i$ an arbitrary positive integer
and $0\le v_i<N$. The reference law is independent uniform
coordinates. Suppose the sampled law satisfies
$$
  \max_{k\in(\mathbb Z/N)^r\setminus\{0\}}
       |\mathbb E\, e(k\cdot v/N)|\le N^{-\delta}                \tag{J1}
$$
for any fixed $0<\delta<1/10$. Set $\kappa=\delta/r$
and use $t_*$ of Ordinary at this $\kappa$.
Then the laws of
$$
                \big(Q_{t_*}(x_i),T^{t_*}x_i\big)_{i\le r}        \tag{J2}
$$
differ in sum norm by $O_\delta(\exp(-c_\delta d^{1/25}))$.
We may include the intermediate **cut data** of Ordinary,
as well as every first visit below $N^{\kappa/20}$,
its time and grade (infinity on misses), and any observation
of all the later trajectories. The assertion for first visits
allows an error from starts that got there before $t_*$.

## 2. Proof

Use the same retained sequences in each coordinate as in
Ordinary §§1–2. The number of blocks per coordinate is
$K=O(1/\kappa)$ and the total number is
$J=rK=O_\delta((\log d)^{4/5})$.
The height caps reset with each coordinate. The total
logarithm of the number of retained vector sequences
is $d^{1/25+o(1)}$ as an upper bound, since $J$ and
$8^K$ are $d^{o(1)}$. Under the independent law, after
union over all coordinates, the truncation cost is
$O_\delta(\exp(-c_\delta d^{1/25}))$ by Separation §1.
Every individual binary and fractional marginal estimate
transfers as in Ordinary §3 since (J1) contains the
individual bounds at exponent $\kappa$.

Order all J tests, for example first by coordinate, then
by block. Take equally spaced exponents strictly between
$1/13$ and $1/7$, with gaps $\gg1/J$ including at the
ends. Write $s_i=\lfloor d^{\xi_i}\rfloor$ for the parameter
called $r_i$ in (O6). Successive values have ratios
at least $\exp(c_\delta(\log d)^{1/5})$.
At $\rho=\kappa/100$ we have
$\sum_{j<i}s_j\log d=o(\rho^2 s_i)$.
Thus the product error of the ordered replacements
is $O_\delta(\exp(-c_\delta d^{1/13}))$ as in Separation.
Each step uses just an unconditional marginal approximation,
supremum bounds on previous polynomials and the bound one
on future indicators. In particular this calculation does
not use independence in the sampled law.

On one prescribed vector sequence, **any** joint test
of absolute value at most one on (J2) is a table on at most
$(2+N^{.12\kappa})^r$ rectangles. Each rectangle is a
product of intervals so the Fourier cost of this test
is at most $N^{.12\delta+o(1)}$. All the block polynomials
together have cost at most
$N^{5r\rho+o(1)}=N^{.05\delta+o(1)}$ since the total
time is at most $5rd$ and the error terms of (O6) sum to
$o(d)$. The cost of the product is below $N^{\delta/2}$.
Apply (J1), sum over sequences and compare their total
masses as before. Finally use the early-visit estimate
of Ordinary in each coordinate. This proves the assertion.

Using the **same** time and $\kappa$ for a fixed upper bound
R on r is allowed for every smaller r, by adjoining independent
coordinates. This is useful for moments involving repetitions.
