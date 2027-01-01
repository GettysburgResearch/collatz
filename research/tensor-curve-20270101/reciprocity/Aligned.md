# Integrating a shared weight threshold

**Explore · PROPOSED written refinement.** This note improves the
exceptional-scale count in [Columns](Columns.md) under a restriction
on the two sequences of exponents. It is useful for the marked
ternary character estimate. It does not impose the restriction on
ordinary Collatz parities.

## 1. Result

Keep the notation and hypotheses of [Columns §1](Columns.md) for
its signed sum bound (1). Suppose also that $b_a=0$ and, for a fixed $C>0$ and
some real $b_*$ allowed to vary with the data, that
$$
             \sum_{i\ne a}|b_i+t_i/2-b_*|\le C M.                 \tag{1}
$$
Then outside $O_{\delta,C}(d^7\log d)$ powers of two $M$ we have
the conclusion of Columns (1), simultaneously for all these data.

We use the proof in Columns, including its arithmetic inputs.
The improvement follows by working with the **same monomial
basis** for the real and ternary restrictions, and integrating
the dimension count over the threshold at two. We only need
concentration of the error in predicting the first two weights
from the third.

## 2. Small total deviations

Apply the shortening of Columns §2 to each offending tuple.
Whenever there is a hyperplane of height at most $2^{\eta M}$
through the shortened vector, eliminate one or more terms with
the indicated loss and continue. The indices $a,j$ are retained.
Each division by the common gcd subtracts the same constant from
$b_i+t_i/2$ across all surviving indices. Adjust $b_*$ by that
constant, so (1) is preserved. This gives the data of Columns §2.
All estimates below are uniform, allowing constants depending
on $C,\delta$.

In the shortened relation $\sum\log|z_i|=O(M)$ by the remaining
excess and size bounds. Also $\sum_i|\ell_i|=O(M)$. Indeed, if
the first $s$ log minima are negative, take a nonzero $s$-minor
of those columns on rows $I$. Its magnitude lies between
$\prod_{i\in I} U_i$ and
$s!\prod_{i\in I}|x_i|\,2^{\sum_{j\le s}\ell_j}$. This bounds
the total negative part. The total signed sum is bounded above
by the log determinant in the box, which is $O(M)$.

Write $\gamma=\log_2 3$ and $\alpha=\gamma/2\in(0,1)$.
Before the possible single-row replacements the finite weights
are $-t_i,-\gamma b_i$. Each replacement alters one entry by
$O(M)$. Consequently the following two vectors each differ
from a constant vector by $O(M)$ in $\ell^1$ norm,
$$
        e_3=c_3+\alpha c_2,\qquad
        e_\infty=c_\infty+(1-\alpha)c_2 .                          \tag{2}
$$
For the first use (1). For the second add the vectors and use
$c_{i\infty}=t_i+\gamma b_i+\log |z_i|+\ell_{\pi^{-1}(i)}$.
Both original entries of $c_v$ and the centered entries of (2)
are $O(M)$ in magnitude.

Since $b_a=0$ is preserved throughout shortening, the ternary row
change is the identity. This will let us count both restrictions in
(2) on the very same weight spaces.

## 3. Choice of scales and degrees

Use the notation of Columns §§3–6 with three changes to (6) and
the degrees. Take
$$
 t=\lceil C_0 d^3/g^2\rceil,\qquad
 M_{h+1}/M_h\ge4d^2 t^2/\epsilon,\qquad
 R_h=100m_h^2 p_h ,
$$
where $C_0$ is sufficiently large depending on $C,\delta$.
Retain $\log M_1>C_1 t\log d$ with $C_1$ sufficiently large
chosen last. We still have
$$
    R_h/R_{h+1}\ge4t^2/\epsilon,\qquad
    S\le100d^2 t L/M_1,\qquad M_h R_h=100m_h^2 L.
$$
The divisible-subspace proportion in Columns §3 remains at least
$1/2$ since its estimate uses only the individual dimension.

Choose a random row degree vector $b_{hi}'$ by dimension as in
Columns §3, independently across blocks. For $v=2,3,\infty$ write
$$
 Z_v=\sum_{h,i} c_{hiv}(b_{hi}'-r_hR_h/m_h),\qquad
 W=Z_2,\quad E_3=Z_3+\alpha W,\quad
 E_\infty=Z_\infty+(1-\alpha) W.
$$
This is a coupling of the numerical weights. The actual spaces
at two may be in a different basis. The law of $W$ still counts
their dimensions since the row change is invertible.

The residuals $E_v$ have mean zero. The variance in one block
for either residual is at most
$$
       O(R_h^2/m_h)\ O(M_h^2)=O(d^3 L^2).                         \tag{3}
$$
In fact the first factor bounds the scalar in Columns (5),
since $R_h\ge m_h$. The second bounds the sum of squared centered
coefficients by (2). Thus
$$
 D=\max\left(0,\frac{E_3}{\alpha},
                    \frac{E_\infty}{1-\alpha}\right)
    \quad\text{satisfies}\quad
     \mathbb E D\ll \sqrt{t d^3}\,L\le u/2,\qquad
     u=gtL/100,
$$
for the stated choice of $C_0$.

## 4. Integrating the dimension bound

For a real parameter $s$ impose these upper bounds on the centered
weight of every monomial in its expansion at the specified place,
$$
  \begin{array}{c|ccc}
       v & 2 & 3 & \infty\\\hline
       \text{upper bound} &s+u &-\alpha s&-(1-\alpha)s .
  \end{array}                                                      \tag{4}
$$
The binary subspace has relative dimension $\Pr(W\le s+u)$.
The intersection for the other two places has relative dimension
at least $\Pr(W-D\ge s)$, using the common basis there.
Consequently the intersection of all three has relative dimension
at least
$$
        f(s)=\Pr(W\le s+u)+\Pr(W-D\ge s)-1.
$$
We can take $A=C_2 d^3 t L$ for a sufficiently large constant
so $W-u$ and $W-D$ lie in $[-A,A]$ always. Indeed each block
has total degree $r_h R_h$ and weights $O(M_h)$. Integrating
the two indicator functions, even if their intervals are disjoint,
gives
$$
       \int_{-A}^A f(s)\,ds=u-\mathbb E D\ge u/2 .
$$
Some $s$ therefore has $f(s)\ge u/(4A)$. We need no bound on
individual atoms or on the variance of $W$.

Also impose the first-column condition of Columns §4. It costs
at most $4/t$ in relative dimension, so the final relative
dimension is at least $\xi=u/(8A)\gg g/d^3$ for large $d$.
The same pigeonhole argument gives the polynomial with
$$
           \log\|P\|_1=O(\xi^{-1}d\log(d) S).
$$
In detail use $U=(4D_0 H)^{\lceil2/\xi\rceil}$ for basis size
$D_0$ and equation bound $H$ in Columns §4. Each independent
equation takes at most $2D_0 H U+1<U^{1+\xi/2}$ values and
there are at most $(1-\xi)D_0$ equations. Their total number of
value lists is less than $(U+1)^{D_0}$.

## 5. Completion and limits

Apply the nonvanishing argument in Columns §5. In the height test
the lower log bound is now $100\eta m_h^2 L\ge100\eta L$.
The upper bound acquires at most a polynomial factor in $d$
since $1/\xi=O(d^3/g)$. The same choice of scale threshold with
large enough $C_1$ still suffices, by the factor $M_1^{-1}$ in
$S/L$. In the product formula the centered upper bounds in (4)
sum to $u$, below the previous $3u$. The discount is unchanged,
the derivative cost is no larger, and any polynomial factor
in the coefficient cost remains admissible. This again gives a
contradiction. The ratio and initial thresholds now exclude at
most $O_{\delta,C}(t\log d)=O_{\delta,C}(d^7\log d)$ dyadic
positions by the greedy count in Columns §6.

This argument uses arithmetic alignment (1) and $b_a=0$.
For arbitrary signed sums the simultaneous real and ternary
restriction need not have this dimension. In particular no
improvement to Columns (2) for arbitrary parities follows here.
