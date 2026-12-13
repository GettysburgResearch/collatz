# All normalized higher moments for an expanding bias

**PROPOSED written results.** This uses the barrier theorem
and sharp endpoint in [ENDPOINT](ENDPOINT.md), with their inputs.
We remove the auxiliary moment condition from
[PR 232, DYNAMICS_BOUNDARY][B] for
$-\log_2(1-\log_3 2)<r<2$. The critical curve itself
has an explicit divergence rate.

## 1. Statement

Use the notation of [DYNAMICS_BOUNDARY][B]. Put
$$
 L_g=3\cdot2^{-g},\qquad
 R_b=\tfrac13\sum_{g\ge1} L_g^b
          =\frac{3^{b-1}}{2^b-1},\qquad
 d_0=-\log_2(1-\log_3 2).
$$
Suppose $d_0<r<2$ and set
$a=R_r^{1/r},\ D_g=L_g/a,\ \pi_g=D_g^r/3$.
For a word w of n gaps use $D_w$ for the product,
$B_w$ for its ternary image cylinder. Define
$$
      W_{s,n}=\sum_{|w|=n} D_w^s \mathbf1_{B_w}.
$$
Write t for the smaller root of $R_b=a^b$.
Then $1<t<r$. Indeed $\log R_b$ is strictly convex with
minimum at $d_0$ and zeros at 1 and 2. At r its derivative
is positive while $\log a<0$, so $\log R_b-b\log a$
is negative immediately to the left of r and positive at 1.

For $0<s<r$ the following are the three regimes.
$$
 \boxed{\begin{array}{ll}
  s<t &: \displaystyle\int W_{s,n}^{r/s}\,dm
                            \ \ge (R_s/a^s)^{rn/s},\\
  s=t &: \displaystyle\int W_{s,n}^{r/s}\,dm\sim K n,\\
  t<s<r &: \displaystyle
           1\le \int W_{s,n}^{r/s}\,dm\uparrow C_{r,s}<\infty .
 \end{array}}                                                     \tag{1}
$$
Here K is the positive constant of ENDPOINT at
$p=1-2^{-t},\ v=r/t$. Indeed $\pi$ has geometric bias
$\theta=1-2^{-r}>\log_3 2$ and
$D_g^t=3p(1-p)^{g-1}$. Hence $1<v<2$ and the hypotheses
(1) of ENDPOINT all hold. This proves the middle case.
Jensen gives the first case since the mean of $W_{s,n}$
is $(R_s/a^s)^n$. The last case is proved below. For the
original trit row at bias $1-2^{-s}$, the multiplier for
passing from that density to $W_{s,n}$ is $(R_s/a^s)^n$.

## 2. Uniform bound on the upper branch

Use the root decomposition in ENDPOINT §§2–3 at the stated
t and a fixed barrier $\beta$ as chosen there. Use the
same roots and strict words also for s near t, but replace
their product weights $D_w^t$ by $D_w^s$. Write $U_{s,j}$
for the sum on roots of j gaps with their cylinder indicators
and $G_{s,j}$ for the corresponding sum on restricted words,
those with at most $\beta i$ ones through each i bits from
the output backwards.

For $s\ge t$ sufficiently near t,
$$
                     \|U_{s,j}\|_{r/s}\ll_s1.                    \tag{2}
$$
In the V-group argument of ENDPOINT §3 the individual powers
of the weights after integration still give exactly
$\pi$-probability. The geometric ratios at fixed j are now
$2^{-s}$, and $r/s\le v<2$. The second moment of $1+V$
on roots under $\pi$ is unchanged. This proves (2).

For $s>t$ sufficiently near t we claim
$$
                  \|G_{s,j}\|_{r/s}\ll_s e^{-c_s j},
                             \qquad c_s>0.                       \tag{3}
$$
The barrier theorem gives a uniform $L^u$ bound on $G_{t,j}$
for some $u>v$. Write $l(w)$ for the total physical length.
Under the geometric-p law $D_w^t/3^j$ the log of $D_w$ has
strictly negative mean per gap. Indeed this mean is the
derivative of $\log R_b-b\log a$ at t. Choose a constant
b strictly between $\log_2(3/a)$ and $1/p$.
On $l(w)\ge bj$ we have $D_w^{s-t}\le e^{-c(s-t)j}$.
On the remaining words the contribution to $G_{t,j}$ has
1-norm exponentially small by a binomial bound. Interpolation
with $L^u$ gives exponential decay in $L^v$ there. Since
$D_w^{s-t}\le D_1^{(s-t)j}$, this decay persists for
$s>t$ sufficiently near t. This proves (3).

Now cut as in ENDPOINT §2, at a maximum of the score
from the outer end. For each j the $r/s$-norm of the term
with outer root length j is bounded by
$\|U_{s,j}\|_{r/s}\|G_{s,n-j}\|_{r/s}$. Indeed normalize
the sum over outer roots on each cylinder to a convex
combination of copies of the second factor. By (2)–(3)
the sum of these bounds is uniform in n. At fixed n and y,
$W_{s,n}(y)^{1/s}$ is nonincreasing in s by the sequence
norm inequality. Thus the estimate extends to **all**
$t<s<r$. Finally the integral in (1) is nondecreasing
in n by keeping separate powers in the one-gap expansion,
since $\sum D_g^r/3=1$. This proves (1).

## 3. Boundary application

The operator
$$
              P_s h(x)=\tfrac13\sum_g D_g^s h(F_g x),
                       \qquad F_g x=(3x+1)2^{-g}
$$
is the normalized one of [DYNAMICS_BOUNDARY][B]. In that
paper's range $d_0<r<2$ we can now assume just
$$
                         0<s<r,\qquad R_s<a^s.                  \tag{4}
$$
In particular $R_{r-(r/s-1)}<R_r$ is no longer needed.
The bound (1) holds on a neighborhood of each s satisfying
(4). That supplies the sole use in [DYNAMICS_BOUNDARY §1][B]
of the auxiliary strict moment condition. Explicitly,
with $q=r/s$ choose $\eta>0$ so small that
$b=r-s(q-1+\eta)=s-s\eta>t$. For an iid $\pi$ path and
its chronological prefix w of length j we have
$$
  \mathbb E_\pi
     [ (D_w^{-s} W_{s,j}(F_w x))^{q-1+\eta}]
     =\int W_{b,j}W_{s,j}^{q-1+\eta}\,dm\ll1
$$
by Hölder and (1). The inside before the power increases
with j by appending the same letter to all competitors.
Also $\mathbb E_\pi D_g^{-s(q-1+\eta)}=R_b/a^b<1$.
These give the moment bound (3) of that paper exactly
as there, by monotone convergence and summing the shifted
path contributions.

Consequently its §§2–5, with their hypotheses now supplied,
give the stated isomorphism for each $|\zeta|=1$ between
$L^{r/(r-s)}$ on the measurable set of path representatives
there and
$$
       \{h\in L^{r/(r-s),\infty}(m): P_s h=\zeta h\} .
$$
The identification of eigenfunctions in this corollary
uses those additional written arguments. It concerns
equivalence classes modulo Haar-null sets. No exclusion of
an ordinary escape follows here.

[B]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/grid/DYNAMICS_BOUNDARY.md
