# A state resists prediction from a growing grid of distant visits

**Explore · PROPOSED, unconditional.** Use [Pencils P1](Pencils.md)
and [Dilation §3](Dilation.md). A low-degree relation through a
large fraction of the paired prime factors forces rational ratios.
On a grid these ratios live in a group of rank at most the
**dimension** of the grid, even when its side lengths tend to
infinity. A few prime coordinates can distinguish its elements.
An elementary counting argument then gives a positive fraction of
states whose prime vectors cannot be predicted, even with real
coefficients chosen separately at every date.

## 1. One step size

Write $v(x)=(v_p(x))_p$ for prime exponents, and
$\|v\|_S=\sum_{p\notin S}|v_p|\log p$. Logs without a base are
natural. Use $2^{a_i}x_{i+1}=3x_i+1$ on positive odd states.
Consider either of the following.

* On a primitive cycle of length $N$ sample a uniform date $i$
  modulo $N$. Set $U=\log\min x_i$.
* On any fixed escaping trajectory sample $N\le i<2N$ uniformly,
  and put $U=\min_{N\le j\le 3N}\log x_j$.

Take $U\to\infty$. In the second case distinctness implies this
as $N\to\infty$. In the first case $N\gg U$ by
$0<B-N\log_2 3\ll N e^{-U}$ for the total clock $B\le2N$
and $2^B-3^N\ge1$. In the second case $N\gg U$ by
$x_j\le2^j x_0$.

**F1.** Let $1\le R\le U^{1/25}$ be an integer and $h$ any
step of additive order greater than $R$ on the cycle, or a positive
integer with $hR\le c N$ on the escape. There are absolute constants
$c,b>0$ such that, for every prescribed set $S$ of at most
$U^{1/4}$ primes, on at least a proportion $b$ of the dates,
$$
  \boxed{\displaystyle
   \inf_{t\in\mathbb R^R}
       \left\|v(x_i)-\sum_{j=1}^R t_j v(x_{i+jh})\right\|_S
                    \ge(1-o(1))\log x_i .}                       \tag{1}
$$
The estimate is uniform in the grid, step and deleted primes.
The set of dates can depend on those choices. On those dates
every nonzero integer power of $x_i$, multiplied by **any**
product of powers of the indicated future states and any rational
$S$-unit, has log height at least
$(1/2-o(1))\log x_i$ times the magnitude of that power.
In particular no multiplicative recurrence, even one with a
different unrestricted list of exponents at each date and a
nonzero leading exponent, can fit all but $o(N)$ dates.

For example on a cycle this excludes annihilators on any progression
of at most $1+\lfloor U^{1/25}\rfloor$ consecutive multiples of
a shift, with no condition on the factorization of the period.

## 2. Grids and a rank estimate

Fix $d\ge1$. For $a\in\{0,\ldots,R\}^d$ set $s_a=a\cdot h$ with
an integer vector $h$ of step sizes, and assume $R^d\le U^{1/25}$.
Work modulo $N$ on a cycle. On an escape use positive steps.

**F2.** Suppose the positions are distinct and on an escape
$\max_a s_a\le N/2$. For every fixed $\eta>0$ there is a
$b_{d,\eta}>0$ such that on at least $1-\eta$ of the dates we can
retain at least $b_{d,\eta}(R+1)^d$ positions $A$ with
$$
   \left\|\sum_{a\in A}t_a v(x_{i+s_a})\right\|_S
      \ge(1-o(1))\sum_{a\in A}|t_a|\log x_{i+s_a}                 \tag{2}
$$
for **all** real coefficients. Thus even the single-date rational
rank has a linear lower bound on this scale. With constants
depending on $d$ only, (1) also holds with all nonzero grid
positions as predictors, provided the distinctness and range
conditions hold on the enlarged grid of side $L_d R$, where
$L_d$ is a sufficiently large fixed integer. For this conclusion
we use the original unexpanded grid as the predictors.

## 3. A common set of prime coordinates

Use either grid (including the enlargement when needed) and write
$m$ for its number of sites, so $m=O_d(U^{1/25})$ for a fixed
enlargement. Use
$$
       \delta=1/(m\log U),\qquad \rho=1/(m^2\log U).
$$
The average combined gaps on any two arms are absolutely bounded
by summing the log identity through $3N$ from the original launch
on an escape, and by $B\le2N$ on a cycle. Hence P1 applies, since
$\delta^{-16}\rho^{-2}=m^{20}(\log U)^{18}=o(U)$. Except on
$o(1)$ of the dates, **every pair** either has overlap below
$\delta$ or is in a ratio $q$ with $h(q)\le D_0=C_0/\rho$
for a sufficiently large absolute $C_0$. Only this paragraph
uses P1. Here and in this proof $h(q)$ with a rational argument
denotes log height, distinct from the step vector.

Collect all the latter short ratios occurring anywhere in the grid
on **any** date, recording their displacement $e=a'-a$.
By [Dilation §3](Dilation.md), with $\alpha=B/N$ on the cycle
and $\alpha=\log_2 3$ on the escape,
$$
             \|\log_2 q-\alpha(e\cdot h)\|_{\mathbb R/\mathbb Z}
                                 \ll \exp(-c_0 U).                \tag{3}
$$
On the escape the same dyadic counting proof as for a cycle works
on the specified interval. The full shortcut path has no repeats,
so the sum of reciprocals over its states of size at least $e^U$
is $O(\exp(-c_0U))$. Only odd states between the indicated dates
enter (3). The estimates do not require uniform growth along the tail.

Any two such ratios for the same displacement coincide. More
generally if $\sum_j n_j e_j=0$ with $\sum |n_j|=O_d(m)$ and
integer coefficients, then $\prod_j q_j^{n_j}=1$. Indeed the
product has log height $O_d(mD_0)=o(U)$ and by (3) its log
base two differs from an integer by $O_d(m\exp(-c_0 U))$.
A positive rational of log height $o(U)$ cannot lie that close
in log to a power of two unless equal, by clearing denominators.
All ratios have valuation zero at two.

Thus the ratios have rational multiplicative rank at most $d$.
Choose independent displacement columns spanning all the recorded
ones. Express each further column in that basis using a nonsingular
minor. Clearing denominators gives a relation of the indicated size
since the absolute minors are $O_d((L_d R)^d)=O_d(m)$.
This proves the rank bound and includes uniqueness at each
displacement. There are $O_d(m)$ displacements, so there is a
single set $P$ of $O_d(mD_0)$ primes supporting all these ratios.
Moreover some $P_0\subset P$ of size at most $d$ detects the
whole multiplicative group they generate. Take pivot rows in
their valuation matrix over the rationals. All primes in $P$
are at least five.

## 4. Identical or separated after deletion

At a given date form a graph on the grid by joining each pair in
a short ratio. Within any connected component the valuations
outside $P$ agree **exactly**, irrespective of how many edges
are needed. Outside $o(1)$ of the dates, positions from distinct
components have overlap at most $\delta$ by §3.

Discarding all primes in $P\cup S$ costs $o(1)$ of each position's
log height simultaneously outside $o(1)$ of the dates. Here is a
uniform tail estimate to justify this and the counts below. On
the original span of dates, or a translate thereof in range, for
each $p\ge5$ and $T>0$,
$$
   \Pr\big(v_p(x_i)\log p\ge T\big)\le 1/N+C_1/T.                \tag{4}
$$
Indeed for two successive occurrences of the condition separated
by $j$ odd steps and $l$ divisions, their common prime power
divides the positive offset of size at most $3^j2^l$. Sum over
disjoint intervals and use the gap bound. For the shorter span
of starting dates of length $\lfloor N/2\rfloor$ used below
the same estimate holds with $3/N$ and an enlarged absolute
constant. Primes two and three cost nothing. Since
$|P\cup S|=O_d(U^{1/4})$, take $T=U^{2/3}$ and a union bound
over all sites and these primes. This proves the assertion.

For any representatives, one from each of any number of components,
(2) now follows by assigning each prime outside $P\cup S$ to a
representative with largest entry **after normalizing** the
entry by that representative's log height. Each representative
loses at most $(m-1)\delta$ of its normalized mass to others
in addition to the discarded primes. At each prime use the reverse
triangle inequality for the assigned entry against the others.
The total relative loss is at most twice the lost fraction.
Since coefficients in a component can first be added after
deletion of $P$, this argument is uniform even for unbounded
coefficients. In particular a singleton in the prediction grid
cannot be approximated by its other sites, to the precision in (1).

## 5. Enough components, and enough exposed endpoints

Call a site good if all its valuations at $P_0$ are below an
integer $T_d$. By (4), choosing $T_d$ sufficiently large in
terms of $d,\eta$, at least half the sites are good except with
probability at most $\eta/2$. Within a component no two good
sites have the same list of valuations at $P_0$. Otherwise the
quotient would be one by detection, contradicting distinct states.
Thus a component has at most $T_d^d$ good sites. This proves
(2) with $b_{d,\eta}=1/(2T_d^d)$ for large $U$, including the
$o(1)$ exceptional dates.

For (1) take $\eta=1/4$ in this argument, allowing the shorter
span in (4). On an escape start the enlarged grid at an anchor
in $[N,N+\lfloor N/2\rfloor)$, so all grid positions still
lie in $[N,2N)$. On a cycle use all anchors. All preceding
exceptional proportions remain $o(1)$. At each successful anchor
take the lexicographically last site of every component on the
enlarged grid. There are at least $m/(2T_d^d)$ of them. Fewer
than $m/(4T_d^d)$ sites lie within the final $R$ layers on any
axis in total if $L_d>4dT_d^d$. Each remaining selected site
is a singleton in the grid of side $R$ based there. Its own
component contains no lexicographically later site, and other
components are separated. It therefore satisfies (1) for the
predictors based there. Counting pairs of anchor and site, any
date is counted at most $m$ times, proving a positive proportion
depending only on $d$.

For $d=1$ on an escape take $c=1/(2L_1)$. On a cycle the only
case of F1 still to consider is when the order $l$ of the step
satisfies $R<l\le L_1 R$. On the original grid multiply (3)
by $l$. The phase term becomes an integer, and $lD_0=o(U)$,
so $q^l$ is a power of two and $q=1$. No two distinct positions
can be in a short ratio. All components are singletons outside
the negligible errors already bounded. This proves F1.

The result controls remote prediction with step sizes as large
as the period itself. It supplies no recurrence in the opposite
direction. An escaping path could remain unpredictable at every
large scale. The proof does not apply to arbitrary growing
supports of unbounded grid dimension.
