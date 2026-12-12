# Moving the crossing level up the escape trajectory

**PROPOSED written result.** This is the other side of
[CROSSING](CROSSING.md). For the shortcut T write $q_n$
for the number of odd departures in n steps. Put
$$
     \nu=\tfrac12\log(4/3),\quad a=\tfrac12\log3,\quad
     c=\nu/a,\quad R=(4/3)^{n/2}\qquad(n\text{ even})
$$
and use the ratio-three crossing statistic $D_n(X)$ of
CROSSING (1). We take a positive real sequence $H=H_n\to\infty$.
This is the hard cutoff $X=HR$, even if it follows a level
at which an escape spends a positive fraction of its time.
The only external analytic input for the main result is
Tao's Proposition 7.3 via [TAO](../harmonic/TAO.md)
and [CELLS](../bit/CELLS.md).

## 1. Conclusions

For every such sequence,
$$
                  \limsup D_n(HR)\le\nu.                         \tag{1}
$$
Here are more specific implications, with $d_\infty$ the
logarithmic density of escaping starts.

* If $H^{1-\eta}=o(\sqrt n)$ for a fixed
  $0<\eta<1-H_2(\log_3 2)$, then
  $$
             D_n(HR)\longrightarrow \nu(1-d_\infty).             \tag{2}
  $$
  One may take $H=n^{.526}$. With the additional translated
  interval input of [FLOOR](../slopes/FLOOR.md) one may use
  $\eta=.06538$. For a fixed positive H, (2) was proved in
  [LEVEL](LEVEL.md).
* If $\log H/\sqrt n\to\infty$, then $D_n(HR)\to\nu$.
* For each fixed $b>0$ one has
  $$
        \boxed{\displaystyle
          \liminf D_n(R e^{b\sqrt n})<\nu
            \quad\Longleftrightarrow\quad
            \text{some escaping x has }
               \limsup_j\frac{\log T^j x}{j}>0 .}                 \tag{3}
  $$
  This uses no hypothesis of regular growth on any path.
* Suppose in addition that the rates
  $\lambda_C=\lim_j j^{-1}\log T^j x$ exist on all escaping
  components C. With $d_C$ their logarithmic densities, when
  $\log H/\sqrt n\to b>0$ finite,
  $$
       D_n(HR)\longrightarrow
       \nu\left(1-\sum_{\substack{C\ {\rm escaping}\\\lambda_C>0}}
          d_C\exp\left[-\tfrac12
                \left(\frac{b(\nu+\lambda_C)}{a\lambda_C}\right)^2\right]
                       \right).                                  \tag{4}
  $$
  Thus one ratio-three test at variable b would recover the
  positive growth rates and their combined masses, by Laplace
  uniqueness as in CROSSING. We do not establish existence of
  these rates or of any escaping start.

Compare [PROFILE (10)](../harmonic/PROFILE.md) and
[the sharp cutoff law](../bit/SHARP.md) for occupation tests
without the $\sqrt n$ amplification here. The main points below
are control of the discrete derivative of the heat approximation
and positivity after grouping successive visits above the level.

## 2. A formula with positive contributions subtracted

Use the strict roots
$$
   \mathcal E=\{y\ge3:y\text{ escapes},\
                     q_i(y)\ge11i/20\text{ for every }i\ge1\}.
$$
Write $r_j=2q_j(y)-j$ and use $U\in[c_*,1]$ with
$c_*=e^{-9}$, integrated against the reciprocal strict measure
$\Lambda_y$ of CELLS, as in CROSSING. Put
$$
 \begin{gathered}
    b_0=(\log H-\log(yU))/a,\quad b_j=b_0+c j,\quad
    F_j=\mathbf1_{\{r_j>b_j\}},\qquad W(v)=e^{-v^2/(2n)},\\
    L_n(y,U)=\sum_{j\ge0}W(r_j)(F_{j+1}-F_j),\quad
    A_n(y,U)=\sum_{j\ge1}[W(b_{j-1})-W(b_j)]F_j .
 \end{gathered}
$$
The test $F_j$ is precisely that the homogeneous coordinate
$yU\exp(a r_j-\nu j)$ exceeds H. For $y\le H$ we have
$b_0\ge0$. We claim
$$
 \begin{split}
     D_n(HR)&=\nu-
        \sum_{\substack{y\in\mathcal E\\y\le H}}
                \frac1y\int L_n(y,U)\,d\Lambda_y(U)+o(1),\\
       0\le A_n(y,U)&\le L_n(y,U)
                   \le c^{-1} A_n(y,U)+O(n^{-1/2})
                       \qquad(y\in\mathcal E,\ y\le H).            \tag{5}
 \end{split}
$$
All $L_n$ have bounded absolute value even without $y\le H$,
by summation by parts and $r_j\ge j/10$. Also
$\sum_{y\in\mathcal E}\|\Lambda_y\|/y=\nu d_\infty$
by CROSSING (4).

To prove the second line, partition the dates with $F_j=1$
into successive runs $u<j\le v$, possibly with $v=\infty$.
We have $F_0=0$. On a finite run the A contribution is
$W(b_u)-W(b_v)$ and the L contribution is $W(r_u)-W(r_v)$.
The endpoints obey
$$
 b_u-(1-c)<r_u\le b_u,\qquad b_v<r_v\le b_v+1+c .
$$
These follow by the entering up-step and departing down-step.
Also $r_u\ge0$. Therefore $[r_u,r_v]$ contains $[b_u,b_v]$
and has length at most $v-u=(b_v-b_u)/c$.
Integrate $g=-W'\ge0$ over the two intervals. The larger
integral is at most $1/c$ times the smaller plus
$2\int_{r_u}^{r_v}|g'|$. Indeed the extra length is at most
two, and the supremum of g on the larger interval is bounded
by its mean on the smaller plus the indicated variation.
The enlarged intervals have bounded overlap, since the
inner intervals are disjoint except at possible ends and have
length at least c, with extension at each end at most two.
Thus the total variation cost is $O(n^{-1/2})$.
For the final infinite run the difference is bounded by
$2\|g\|_\infty=O(n^{-1/2})$. This proves the comparison.

## 3. The early part of the first-maximum cut

Use $\beta=11/20$ and the first-maximum decomposition of
CELLS §1. The crossing strips have $x/R>2H/3$, so
$T^nx>2$ for large n. At each suffix date j with endpoint
condition in CELLS (2), the score is $F_j-F_{j+1}$,
using these same indicator formulas also at nonescaping y.
In the scaled sum the leading strict coefficient is $W(r_j)$.
For $j<i(y)=\lfloor\log_2 y\rfloor$ the error in that
replacement summed over all y,j is $O(n^{-1/2})$, even
for H growing arbitrarily. Indeed the support condition
$$
       \log(yU)+q_j(y)\log3-j\log2
               \in(\log H-\log(3/2),\log H+\log2]
$$
restricts to $O(1+j)$ octaves for each j. Within each
the mask $q_j(y)\ge\beta j$ has harmonic mass $O(e^{-c_1 j})$
by complete parity periods. Apply CELLS (3) on the
actual test intervals. The same argument gives an
exponentially summable majorant in j for the leading term.

For fixed j let $M_j$ be the event $q_i\ge\beta i$ for
all $i\le j$ on fair bits. By CELLS (1),(4), the integral
may use $U=1$ and weight $A(y)$ with total $o(1)$ error
as $H\to\infty$. Indeed $yU$ differs from y by $O(1)$,
so only $O_j(1)$ endpoints are affected, all at height
comparable to H. The mass error per y is $O(1/y^2)$ after
including $1/y$. The bounded function $A(y)$ is the uniform
limit of functions periodic on powers of three.
Write $\overline A$ for its mean. At fixed j the
conditions $j<i(y)$ and $T^j y>2$ hold automatically for
large H. On each parity cylinder through the next departure
the signed harmonic length is
$\log2-(q_{j+1}-q_j)\log3$, since the two cutoffs differ
by this signed log increment. The weight $W(r_j)$ tends
to one. By the Chinese remainder theorem and ordinary
harmonic summation on progressions, the limit for this j
is $\overline A\,\Pr(M_j)\nu$.

In fact $\overline A\sum_{j\ge0}\Pr(M_j)=1$.
The trit average of the strict normalized row at date t
is the probability that every nonempty suffix of t fair
bits has odd fraction below $\beta$, by [TAO §4](../harmonic/TAO.md).
These probabilities tend to $\overline A$. Cutting a fair
n-word at its first maximum of $\beta i-q_i$ gives exactly
the sum over j of this strict probability at $n-j$ times
$\Pr(M_j)$. Now use the exponential tail of $M_j$.
Thus the early part tends to $\nu$.

## 4. The late part and the derivative of the heat approximation

For $j\ge i(y)$ the eligible y have summable $1/y$ by
CELLS §3. The absolute value of each root's total scaled
contribution is $O(1/y)$ by CELLS (3), summing its errors
and using bounded variation of $W(r_j)$ on the initial
interval of admissible j. For each fixed y a finite
admissible interval contributes nothing as $H\to\infty$.
Neither does a path eventually on a cycle, since then
$\log(yU)+a r_j-\nu j$ is bounded above. Thus we need
only prove the formula at each fixed escaping y with
unlimited admissibility.

There can be order $\sqrt n$ visits to a moving strip,
so the error estimate per interval in CELLS (3) alone
would not suffice. Use the exact heat expansion from
[CELLS (5)](../bit/CELLS.md). Denote its signed input
measures at date l and grade v by $E_{l,v}$, including
the initial row at zero, and use
$\|E\|_{\rm int}=\sup_I|E(I)|$ over intervals.
These measures obey, for every P,
$$
  \sum_{0\le v\le l}\|E_{l,v}\|_{\rm int}\ll_P(1+l)^{-P},
                    \qquad \sum_{l,v}E_{l,v}(I)=\Lambda_y(I).     \tag{6}
$$
The normalized recurrence is an identity on measures.
For the bound in this order of supremum and sum, use
CELLS (5) per grade and spend one more power of l.
All measures may be restricted to $[c_*,1]$.

For $0\le j\le J=\lfloor10n/11\rfloor$, the multiplier
in the scaled expansion is
$$
        P_j=\sqrt{\pi n/2}\,
                 \pi_{n-j-l}(n/2-q_j(y)-v),
      \qquad \pi_t(k)=2^{-t}\binom tk
$$
with zero off the possible dates and grades. For fixed l,v,
we have
$$
       \|P_j-W(r_j)\|_\infty+
          \sum_{j<J}
            |(P_{j+1}-P_j)-(W(r_{j+1})-W(r_j))|=o(1),             \tag{7}
$$
and the left side is bounded by $C(1+l)^2$ for all l.
Indeed, putting $t=n-j-l>0$ and $e=q_{j+1}-q_j$ gives
the exact binomial identity
$$
              P_{j+1}-P_j=(2e-1)\frac{l-2v-r_j}{t}P_j.
$$
On $j\le K\sqrt n$ for fixed K,l, the binomial local limit
gives $P_j=W(r_j)+O_{K,l}(n^{-1/2})$. Thus the first
differences agree up to $O_{K,l}(n^{-1})$ by the derivative
of W and $r_{j+1}-r_j=2e-1$. Beyond $K\sqrt n$ both
total variations are $O(e^{-c_2 K^2})$ for large n at
fixed K,l by $r_j\ge j/10$ and the Gaussian binomial
bound. For the all-l bound, when $l\le n/22$ the
multipliers are bounded, and for $j\ge20l$ the same
Gaussian estimate bounds their variations by
$O((1+j)e^{-c_3j^2/n}/n)$ per step. When $l>n/22$
the trivial $O(n^{3/2})$ bound for the variation suffices.
This proves (7).

For each input measure sum against
$E_{l,v}(F_j)-E_{l,v}(F_{j+1})$, where each indicator
is an interval test in U. By summation by parts, replacing
$P_j$ by $W(r_j)$ costs at most twice its interval norm
times the left side of (7). Use (6) and dominated convergence.
At this fixed y we may add the finitely many early j,
since they miss the level for large n, and extend the
Gaussian sum to infinity at exponentially small cost.
This gives the required contribution
$-y^{-1}\int L_n(y,U)\,d\Lambda_y(U)+o_y(1)$.
The summable bound over late roots allows the limit over
all y. Roots $y>H$ may then be omitted at cost $o(1)$.
This proves (5), hence (1).

## 5. Reading growth rates

For (2), at fixed y in $\mathcal E$ and $U\in[c_*,1]$,
$F_j=0$ implies $T^j y\le H/c_*^2$ by the product bound
on the simple orbit. Therefore there are $O(H^{1-\eta})$
such dates by the simple-path count in FLOOR, including
its elementary alternative for every
$\eta<1-H_2(\log_3 2)$. Write the sum defining $L_n$
by parts. Since $F_0=0$ eventually, replacing $F_j$
by one at all $j\ge1$ gives one, with error at most
$O(H^{1-\eta}/\sqrt n)$ by $\|W'\|_\infty\ll n^{-1/2}$.
Equation (2) follows by domination in (5).
When $\log H\gg\sqrt n$ with ratio tending to infinity,
$A_n\le W(b_0)\to0$ at each fixed y. This proves the
large-level claim.

Suppose $\log H/\sqrt n\to b>0$. At a fixed y having
rate $\lambda_C$, the function
$\log(yU)+a r_j-\nu j$ divided by $\sqrt n$ is
$\lambda_C j/\sqrt n+o(1)$ uniformly on $j\le K\sqrt n$
for each fixed K. This follows from the rate definition
and the bounded product correction, uniformly in U.
When $\lambda_C=0$, (5) gives zero limiting loss by
first restricting A to this range and then letting K
grow. Otherwise $F_j$ differs from the step at
$j/\sqrt n=b/\lambda_C$ on only $o(\sqrt n)$ dates in
this range. In the formula for $L_n$ by parts the cost
is $o(1)$, and the tail after $K\sqrt n$ is
$O(e^{-c_4 K^2})$ since $r_j\ge j/10$. The step contributes
$W(r_{j_0})$ at $j_0=b\sqrt n/\lambda_C+O(1)$, giving
exactly the exponential factor of (4). Every root in a
component has the same rate by a fixed time shift beyond
their first meeting. Sum using CROSSING (4), proving (4).

If no escaping path has positive upper rate, all rates
exist and are zero since the states are positive. Then (4)
gives the reverse implication of (3). For the forward
construction assume one component has positive upper rate.
Some $y\in\mathcal E$ in that component has $\|\Lambda_y\|>0$
by CROSSING (4) and the positive density of each component.
For the latter use [TAO §4](../harmonic/TAO.md) at any
ternary unit on the escape. Along a sequence of dates j
we have $\log T^j y\ge\delta j$ for some fixed $\delta>0$.
Choose even $n=(\delta j/(2b))^2+O(1)$. For
$j\le i\le j+\epsilon j$ with small fixed $\epsilon>0$,
we still have $T^i y\ge 2^{-(i-j)}T^j y$, so $F_i=1$
uniformly in U for large j. On this interval $A_n$ has
a fixed positive lower bound by telescoping its W differences,
because both scaled endpoints of $b_i/\sqrt n$ approach
distinct positive constants. Positivity in (5) then gives
a strict loss on the subsequence. This proves (3).
