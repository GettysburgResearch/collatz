# Distribution on the whole odd line above the critical slope

**Proposed written theorem.** Use the two independent stationary
copies, the odd target densities $J_{n,g}$, positive weights
$w=(3f-S_*f)/2$ of total mass $1/2$, the next-odd map S and
the elapsed shortcut length $L_g$ of
[LATE_ARRIVAL](LATE_ARRIVAL.md). Set
$\gamma=\log_2 3$, $\omega=2-\gamma$.
For a positive cycle C of S let p be the number of its states
and t the corresponding number of shortcut steps. Put
$$
     \lambda_C=t/p,\quad
     u_C=\frac1p\sum_{y\in C}\delta_y,\quad
     d_C=\operatorname{dens}\{x\ge1:x\text{ reaches }C\}.
$$
Here density is natural among all positive integers. On the positive
odd integers x let $\lambda(x)=\lambda_C$ for a path reaching C
and $\lambda(x)=\gamma$ on escaping paths. For a bounded interval
$I=[a,b)$ write $r_I(l)=|I\cap(-\infty,l)|$ and
$s_I(l)=|I|-r_I(l)$, using ordinary length.

For **every** fixed $\gamma<a<b$,
$$
 \boxed{\displaystyle
 \frac1g\sum_{n/g\in I}J_{n,g}
    =\sum_C\frac{\omega d_C}{2(\lambda_C-\gamma)}
                 r_I(\lambda_C) u_C
       +S_*^g\big(s_I(\lambda(\cdot)) w\big)
       +o_{\ell^1}(1).}                                         \tag{1}
$$
The first sum has only finitely many nonzero terms, even if
infinitely many positive cycles exist. The second term retains
the entire distribution along escaping orbits, with no assumption
on their speeds. One may sum over arbitrary sets of odd targets
depending on g. The two inputs are the negative-index clocks of
[EARLY_ARRIVAL](EARLY_ARRIVAL.md) and the positive-index Cesàro law
of LATE_ARRIVAL, with their stated dependencies.

For instance, let $\mathcal B$ denote the set of positive odd
integers missing 1, let d be the natural density of the standard
basin among all positive integers and take
$\log_2(10/3)<a<b<2$. Then
$$
 \boxed{\displaystyle
 \left\|\frac{1}{(b-a)g}\sum_{n/g\in I}J_{n,g}
       -\frac d2\delta_1-S_*^g(\mathbf1_{\mathcal B} w)
                       \right\|_1\longrightarrow0.}               \tag{2}
$$
Thus for every such interval the **same** moving
weights off 1 must be recovered, up to the indicated total mass.
In particular pointwise limits at each nonperiodic odd integer,
even all of them simultaneously in the sense of a supremum
over a fixed finite set, cannot identify that mass.

## 1. One uniform bound through a variable cycle

For odd departures $y=S^i x$ put $c(y)=\log_2(1+1/(3y))$.
For a simple prefix the sum of c over its departures is absolutely
bounded by the reciprocal estimate of EARLY_ARRIVAL (7). More
generally we have the uniform inequality
$$
           L_g(x)\le\lambda(x)g+\log_2 x-\log_2 S^g x+K,           \tag{3}
$$
for an absolute K. Indeed the exact formula has $\gamma g$
in place of $\lambda(x)g$ and the sum of all c in place of K.
If there is a repeated state, divide the path at entry to its
cycle, take as many complete laps as possible and a final
incomplete lap. The preperiod and incomplete lap together have
distinct departure states. Their contribution is bounded by the
same packing argument as for a simple path, or by applying it
separately to the two pieces. Each complete lap contributes
$t-\gamma p$, paying for the difference of slopes.

We have $0<\lambda_C-\gamma\le c(\min C)$ by multiplying once
around C. Thus only finitely many cycles have $\lambda_C\ge a$,
as each contains a different integer bounded in terms of
$a-\gamma$. All except $\{1\}$ have $\lambda_C\le\log_2(10/3)$.
For a fixed x reaching a cycle, $L_g(x)/g\to\lambda(x)$ by
periodicity. For x escaping we use only the upper bound (3).

## 2. The positive-index paths

In the stopped formula LATE_ARRIVAL (4) take first the summands
with $j=n-L_g(x)\ge0$. Before pushforward their weight at x is
$$
       \frac1g\sum_{\substack{0\le j<bg\\
                        ag\le j+L_g(x)<bg}} W_j(x).
$$
By LATE_ARRIVAL (6) one may replace $W_j$ by w at cost $o(1)$
in sum norm. For each fixed x the two partial sums have
error $o(g)$ even with varying endpoints, and all tails are
bounded by corresponding sums up to $bg$ without restrictions.
The resulting weight differs from $w(x)s_I(L_g(x)/g)$ by
$O(w(x)/g)$. At fixed x this tends to $w(x)s_I(\lambda(x))$,
since in the escape case (3) puts the argument eventually
below a. Summability and contraction under pushforward give
the second term of (1).

## 3. The negative-index paths

Put $\beta_r=W_{-r}$ for $r\ge1$. The expression is
$$
       \frac1g\sum_{r\ge1}\sum_{x\ {\rm odd}}
          \beta_r(x)\delta_{S^g x}
                           \mathbf1_{\{ag\le L_g(x)-r<bg\}} .     \tag{4}
$$
For $r>3g$ the event requires $Q_r(x)\le g$, negligible in
the summed bound of [TOTAL_ARRIVAL (6)](TOTAL_ARRIVAL.md).
For $1\le r\le3g$, consider any sequence $r/g\to v>0$. A
path with no repeated state through date g in odd steps
satisfies the stronger version of (3) with slope $\gamma$.
On all remaining paths ending outside the finite list of
cycles with $\lambda_C\ge a$, the slope in (3) is uniformly
less than a, by the finiteness argument applied halfway
between $\gamma$ and a. Consequently the contribution of
all targets outside that list tends to zero in sum norm,
by tightness of $x/2^r$ under $\beta_r$.

For each D on a listed cycle, use EARLY_ARRIVAL (4), (8).
Write $q(x)$ for the first odd count to reach D. The event
$S^g x=D$ requires a hit with $q(x)\le g$ and
$q(x)\equiv g\bmod p$. On such hits the normalized time
$(L_g(x)-r)/g$ concentrates at
$$
               \lambda_C-(\lambda_C-\gamma)v/\omega .
$$
When $v<\omega$ the mass of the hits in the given residue
class tends to $d_C/(2p)$ with or without $q(x)\le g$.
When $v>\omega$ the restricted mass tends to zero. Thus
except at finitely many v the inner measure in (4) tends
in sum norm to
$$
      \sum_{\lambda_C\ge a}\frac{d_C}2 u_C
          \mathbf1_{\{0<v<\omega,\
                \lambda_C-(\lambda_C-\gamma)v/\omega\in I\}} .
$$
This also treats equality $\lambda_C=a$ or b. Apply dominated
convergence to the norms of the errors for the step functions
$r=\lceil gv\rceil$ on $0<v\le3$, using bounded total mass.
The integral is the first term of (1), proving the assertion.

## 4. A consequence for scalar averages

Write $m_C=\sum_{x\ {\rm odd}:\ x\to C} f(x)$ and
$m_E=\sum_{x\ {\rm odd}:\ x\to\infty} f(x)$.
By invariance these are also the masses under w. On the open
half-line above $\gamma$ the limiting scalar density of lengths
is piecewise constant, given off its possible jumps by
$$
  H(l)=\frac12+\sum_{\lambda_C>l}
                 \left(\frac{\omega d_C}{2(\lambda_C-\gamma)}
                                    -m_C\right).                   \tag{5}
$$
This means that the sum of the left side in (1) over odd
targets tends to $\int_I H(l)\,dl$. The sum obtained by
first taking a limit over g on finite sets of targets need
not exist pointwise because of rotation on a cycle. But
averaging g once more, the weak limit tested against finitely
supported functions loses precisely $|I|m_E$ of mass. Indeed
each fixed escaping orbit leaves every finite set, and each
eventually periodic orbit gives its uniform cycle measure
under this last average. Apply dominated convergence using
summability of w.

By [DENSITY_GAP](DENSITY_GAP.md) all but finitely many possible
nonstandard cycles give positive individual coefficients in
(5), because $m_C\le C_0 d_C/Y_C$ where $Y_C$
is the minimum of the whole basin. These minima tend to
infinity along distinct cycles. No claim
about the signs for a finite exceptional set is needed for
(1)–(2). In particular, cancellation between different terms
of (5) is avoided by retaining the targets in (1). No
independent bound for their nonstandard mass is known here.
