# Simultaneous comparison for the whole power list

**Explore · PROPOSED · source-qualified.** This upgrades
[Long powers](LongPowers.md) to the **full vector**, with
the same range of ordinary powers. The extra input is a
second smoothing at a different precision, applied only to
the grouped second moments in [Five groups](FiveGroups.md).
It would cost too much in the final comparison. This uses
the inputs there and in [Moving powers](MovingPowers.md)
and [Moments](Moments.md).

## 1. Statement

Use the notation of Long powers. Let
$$
 n=\log_2 X,\quad D=\lfloor n^{.0003}\rfloor,\quad
 \epsilon=n^{-.0014},\quad \kappa=n^{-.004},\quad N_a=(4X)^a,
 \quad t_a=\left\lfloor(1-\kappa/10)\log_2 N_a/\lambda\right\rfloor .
$$
Let V be uniform integral, U uniform real on $[X,2X)$, and
$J_a$ mutually independent uniforms on $[0,X^{-\epsilon}]$,
independent of U. Form $Y_a=\lfloor U^a(1+J_a)\rfloor$.
Then the two experiments
$$
                  (V^a)_{1\le a\le D},\qquad
                  (Y_a)_{1\le a\le D}
$$
give laws differing by
$$
             \boxed{\qquad O(n^{-.0001})\qquad}                 \tag{V7}
$$
in sum norm for the joint observations of **all** exact
states and grades at their respective dates $t_a$, all
subsequent trajectories and the first visits of each arm to
every target below $N_a^{\kappa/20}$ with times and grades.

For labels as in Moving powers (M6), the entire vector on
V can thus be coupled with D iid ordinary labels with
expected Hamming distance $o(D)$ and $o(1)$ error at each
coordinate, uniformly. The error in (V7) compares finite
experiments. A rate to limiting label probabilities, or
total variation convergence of the entire label word to
the iid law, is **not asserted**.

## 2. Two character estimates

As before put $W_a=V^a+B_a$ with independent discrete
shifts over the first $\lfloor X^\epsilon\rfloor$
nonnegative integers. Introduce an auxiliary $Z_a$ defined
like $Y_a$ with the larger jitter of range $[0,2^{-n^{.995}}]$.
For any law L of an integral D-vector write
$\widehat L(\beta)=\mathbb E e(\beta\cdot L)$ using the
same letter for a sample. Then
$$
 \sup_\beta|\widehat W-\widehat Y|\le2^{-n^{.9978}},\qquad
 \sup_\beta|\widehat Y-\widehat Z|\le2^{-n^{.9945}}.              \tag{V6}
$$
The first bound is the three ranges of Long powers §2,
which already used the full D in all losses in the character
estimate. The shifted comparison needs no valuation cutoff
here. The valuation cutoff will be used to remove the shifts.

For the second, reduce each frequency to $[-1/2,1/2]$.
If any $|\beta_a|>2^{-n^{.995}/2}$ use the conditional
interval sum for both laws. Its length before rounding
is at least $X^{1-\epsilon}$, so this case costs
$O(2^{n^{.995}/2}X^{-1+\epsilon})$. Otherwise rounding
costs $O(D2^{-n^{.995}/2})$. At
$T_0=\max X^a|\beta_a|<2^{n^{.995}/4}$ use U itself for
both laws, with phase difference at most
$2D2^D T_0\,2^{-n^{.995}}$.
Above this threshold apply the integral calculation from
Moving powers §2 with $\epsilon$ there replaced by $n^{-.005}$
and each jitter fixed. Indeed the derivative sublevel loss
is at most $2^{-n^{.995}/(512 D)}$ since
$D\log(2D)=o(n^{.995}/D)$. The good pieces together cost
$O(D 2^{n^{.995}/256}/T_0)$ by integration by parts.
These costs suffice as $.995-.0003>.9945$.

## 3. Grouping the observations across all powers

Use the construction of Five groups. In each arm take
nearly equal block lengths $\ell_j\sim n^{.994}$ through
$t_a$, keeping (O3) and (G4). This gives a **total** of
$K=O(n^{.0066})$ blocks since $\sum_a\log_2 N_a=O(n^{1.0006})$.
There are $\exp(O(n^{.0116}))$ retained sequences. Under Y,
the marginal cost of discarded paths on all arms together
is $O(\exp(-c n^{.002}))$ as in Five groups §2. Indeed
the auxiliary truncation is independent of the block choices,
the marginal density bound is $C4^D$, and for (O3) the
binomial exponent is now of order $n^{.986}$. Positive-time
slopes at cuts are at most $2^{-.20s}$ at date s, so all
binary errors are still negligible.

Make just **five** groups. Group h contains all blocks
numbered h modulo five **within each arm**, using all arms.
In (G6) choose
$$
 \rho=n^{-.007},\qquad r_h=\lfloor n^{\xi_h}\rfloor,\qquad
 \xi_h=.030+.024(h-1),\qquad 1\le h\le5
$$
and the same precision $\lfloor n^{1/4}\rfloor$ as in
Five groups. Then (G5) and (G6) hold within each arm, with
$\eta=\exp(-c n^{\xi_h-.014})$ for group h. Indeed
$r_h\le n^{.126}$ and $\ell_j/r_h^4\gg r_h^2$, while
the decay of positive-time slopes suffices for the
supremum and precision errors in (G6). The separation ratio
is unchanged, since the block lengths are asymptotically
equal and $\kappa\to0$.

For a given group we need the upper bound (G7) on the
product of squared moduli over **any subset**, with at most
one factor replaced by the squared difference from the exact
indicator. We first prove this for Z, conditionally on U.

The coordinates are now independent. Each is uniform before
rounding over an interval of length
$$
             L_a=U^a 2^{-n^{.995}}\ge N_a 4^{-D}2^{-n^{.995}}.
$$
For an arm apply (G6) and the partition proof of (G7) on the
integer interval covering its support. Replace $N_a$ in the
boundary calculation by $L_a$, with an extra $1+O(1/L_a)$
from rounding, since each point has mass at most $1/L_a$.
For each prescribed starting slope b,
$$
      L_a b\ge 4^{-D} 2^{-n^{.995}}N_a^{.08\kappa}
                                        \ge 2^{.07n^{.996}}
$$
eventually. Thus the boundary terms, including supremum
costs $\exp(O(Kr_h\log n))$, are $O(\exp(-c n^{.994}))$
by (G5). Multiplying the conditional bounds across the arms
and then integrating proves (G7) with additive error
$O(\exp(-c n^{.994}))$.

Each product tested here has log Fourier cost on the product
of the original cyclic intervals at most
$$
 O\left(\rho\sum_a\log_2 N_a+
      K(n^{1/4}+n^{.126}\log n)+n^{.994}\right)=O(n^{.994}).
$$
The final term allows **one** exact binary test as in
Five groups §4, and the first term costs $O(n^{.9936})$.
Consequently both bounds in (V6) apply with room to spare.
This proves the same upper on Y and W. The telescoping
proof of (G8) now applies to each of the five groups on
both laws.

## 4. Comparing the output laws

For each retained sequence replace the products in order
$1,\ldots,5$. The previous supremum cost has logarithm
$O(n^{.0066+\xi_{h-1}}\log n)=o(n^{\xi_h-.014})$
at steps h above one. Hence the total error for a given
sequence is $O(\exp(-c n^{.016}))$, with the first group's
exponent $.016>.0116$. This allows any bounded table of
the exact terminal vector as a final multiplier of modulus
at most one. Its logarithmic Fourier cost satisfies
$$
       O\left(\kappa\sum_a\log_2 N_a+D\log n\right)
                              =O(n^{.9966})
$$
by [Joint](Joint.md), using the terminal slope bounds (O4).
Now use only the **first** comparison in (V6). This proves
the comparison on all retained sequences by summation,
and transfers discarded mass by testing one. The early visit
truncation follows as in Five groups §4.

Finally, by the individual merger bound of Moving powers §3
and a union bound, the cost from W back to the original
V powers is
$$
 O(1/n+D^2(1+D\log n)/\sqrt n+D^2\sqrt\epsilon)
                     =O(n^{-.0001}).
$$
This proves (V7). The assertion on labels follows by
the coupling in Moving powers §5, uniformly since the log
smoothing widths in (M6) still have $\epsilon\to0$ and
$n\epsilon\to\infty$. The deadline modification from Long
powers works with the same $o(1)$ per-coordinate error.

In this proof Z is used **only for grouped second moments**.
A direct comparison of terminal tables with Z would ask the
second bound in (V6) to cover logarithmic costs of order
$n^{.9966}$ and would lose the estimate. The narrower jitter
of Y conversely would not justify the displayed lower bound
on $L_a b$ in §3.
