# The whole set of one-edit choices

**Explore · PROPOSED.** This is a finite-tape limit with inputs
[Window](Window.md), [Optimal §§2–3](Optimal.md),
[Persistence §§2–3](Persistence.md) and their scalar and clock
estimates. For marks using a full integer see [Hindsight](Hindsight.md).
The new issue is that labels lying *between* the two extremal grades
can still give additional destinations.

## 1. Result and construction

Take a long fair tape. At most one violation may be spent by
division $\lfloor Hn\rfloor$, and then all choices continue ordinarily
to division $\lfloor Tn\rfloor$, for $0<H<T$. Include no violation.
Let $N_n$ count the distinct labels at the end, where a label specifies
both the grade and the state, equivalently the grade and the integer
offset in the unread quotient. Then there is a finite positive
integer-valued law $N(b)$ depending only on $b=H/T$ such that
$$
           N_n\Longrightarrow N(b),\qquad
           \mathbb E N_n\longrightarrow\mathbb E N(b).
                                                                    \tag{1}
$$
Moreover
$$
 \Pr(N(b)>1)=F(b)=\frac2\pi\big(\arcsin\sqrt b+\sqrt{b(1-b)}\big),
 \qquad \mathbb E(N(b)-2)_+=O(b^{3/2})\quad(b\downarrow0).         \tag{2}
$$
The second bound says that in the small-window limit, conditional
on any distinction surviving, exactly two labels remain outside
relative probability $O(b)$.

Here is a construction using finite systems of coalescing Brownian
motions, always of variance rate $1/4$. For the construction use
$T=1,H=b$ by scaling. Start with just the base at zero.

1. Split $[0,b]$ into $q$ equal intervals of length $d=b/q$.
   In each interval insert a new upper and a new lower comparison
   of the base. Use an inner mesh of $J$ equal pieces. At the
   first right endpoint of this mesh insert the comparisons at
   distance $J^{-1/4}\sqrt d$ above and below the current base.
2. Between consecutive mesh dates run **all** current positions
   by the coalescing Brownian transition, using fresh transitions.
   This means independent motions up to meeting, equal after
   meeting. At every later right endpoint within this interval,
   including its end, move the new upper comparison to the larger of
   its current value plus $J^{-2}\sqrt d$ and the base plus
   $J^{-1/4}\sqrt d$. Use the reflected minimum for the new lower
   comparison. These resets affect the new pair alone, even if a
   comparison has met another position.
3. Retain each pair at the end of its interval with **no more**
   resets for that pair. Run the positions after $b$ in the
   same coalescing system up to 1. Count distinct final positions,
   including the base. Take $J\to\infty$ first, then $q\to\infty$.

The first limit gives a law $N_q(b)$ on at most $2q+1$ labels.
Its error in expected count and in total variation from $N(b)$
is at most
$$
                 C\left(\frac b{1-b}\right)^{3/2} q^{-1/2}        \tag{3}
$$
when $b/q\le(1-b)/2$. We give no rate here for the inner limit.
The Brownian transitions only concern grades. The proof that the
**integer** labels are counted correctly needs the erasure steps
below.

## 2. Ordinary evolution of a finite list

We record the precise finite-list transition used in the construction.
Let finitely many incoming labels have centered grades converging
on scale $\sqrt n$ and polynomial residuals for the common prediction
in Window (3). Use a fresh tape for a fixed positive duration in
units of $n$. The centered grades converge jointly, including as
paths, to coalescing Brownian motions from the given scaled inputs.
At a fixed positive observation time the partition into equal
**labels** converges jointly to the partition into equal Brownian
values. These conclusions hold for arbitrary sequences of entering
prefixes under the stated bounds.

For two labels, before a first tie, the unequal clock is half
the elapsed time up to $o_{\Pr}(n)$ by [Collisions (6)][coll].
The proof uses only the slope at positive gaps, hence is uniform in
integer displacements. Independent fair signs on matches and mismatches,
as in [Rotation §2][rot], give the independent Brownian pair until
meeting. More explicitly, extend each queue by independent signs
after stopping. Up to the tie the centered sum of the two arms
moves by a fair sign on matches, and their difference by a fair sign
on mismatches. Their two time changes differ from half the elapsed
time by $o_{\Pr}(n)$ and the tie is the first zero of the moving gap.
Brownian first passage from a positive gap is continuous under path
approximation almost surely, by immediate crossing. For zero limiting
gap use the first-tie bound of Persistence (3). At a tie the observed
offset difference is polynomial outside vanishing probability, by the
ordinary residual moments. [Pair (P)][pair] then gives exact merger
within $n^{1/3}$ further divisions with probability tending to one,
if available. The delay before joining is negligible on the grade
scale. After joining the marginal continuation uses fresh digits.
In particular the first tie and the partition at positive dates have
the asserted joint limits. A first meeting at a prescribed positive
time has probability zero.

For completeness, for a finite list take any joint subsequential
path limit, also recording all pairwise tie times truncated at the
horizon. Tightness follows from the individual centered binomial
walks. Every pair has the law just derived and stays together after
its first contact. The scaled predictable cross variation for each
pair through time $t$ converges jointly to $(t-\tau_{ij})_+/4$,
where $\tau_{ij}$ is that first contact time. Indeed before the
tie use the mismatch clock, after merger every increment agrees,
and the delay is negligible. Each diagonal converges to $t/4$.
These are also the brackets in the joint limiting filtration:
test the discrete martingale and product-minus-bracket identities
against bounded continuous functions of finitely many earlier path
values and pass to the limit by the uniform fourth moment bounds
for the centered increments summed on the diffusive scale. The
limiting brackets are continuous functions of time adapted to
the limiting paths. Up to the next collision of distinct groups,
one representative per group therefore has independent Brownian
increments stopped at the collision, by the Brownian martingale
characterization. One can append independent motions after that stop
to apply the characterization. Repeat conditionally from the stop
with the coincident groups identified. There are only finitely many
mergers. This characterizes the joint law, including equal initial
grades, and pairwise partition convergence determines the full
partition. All assertions are uniform on compact scaled ranges by
subsequences. The limiting transition is continuous in its entering
positions at positive times, including the partition law, by the
same stopped-pair argument or by coupling nearby starts and using
their vanishing nonmeeting probability.

## 3. Approximating all births in one interval

Use arbitrary $H,T$ for the discrete proof. Partition the editable
portion into $q$ intervals of scaled duration $d=H/q$, rounding
dates down to integers. For one such interval ending at $t\le H$,
consider all alternatives **born in that interval** together with
the base. A birth is the single violation. At $t$ select a minimum
and maximum grade of this family from the prefix, breaking ties
deterministically. Continue them ordinarily to $T$. Let $N_I$ be
the number of distinct terminal labels from the whole family in
this interval, and $L_I$ the number from the two selections alone.

First,
$$
                    \Pr(N_I\ge2,\ L_I=1)\to0                     \tag{4}
$$
for each fixed interval. Conditional on its incoming base prefix,
the base state has fresh digits, and the family is exactly the
one-edit window of Persistence (1) through duration $T-t+d$.
Thus $\Pr(N_I\ge2)$ tends to $F(d/(T-t+d))$. At the end of the
birth interval, the scaled span converges to $\sqrt d\,D_1$ by
Optimal (1), with $D_1$ of the Maxwell law in Persistence §1.
The selected pair has polynomial residuals outside vanishing error
by the moment union over the possible birth dates. Thus
Persistence (3) or §2 above gives the very same limiting probability
for $L_I=2$. Subtraction proves (4).

Next for $d\le(T-H)/2$ we have
$$
    \limsup_n\mathbb E (N_I-2)_+
                             \le C\big(d/(T-H)\big)^{3/2}.         \tag{5}
$$
Wait an additional $d$ units of ordinary time after the interval.
Let $N',M',D'$ denote the count, square-root cost, and grade span
at this intermediate date. Start the residual calculation afresh
at the base entering the birth interval. This is legitimate since
its state has a uniform tape on the remaining digits, and equality
of labels with the same grade is unchanged by the common incoming
affine map. By Window (6),(8) for a length of $dn+O(1)$ and
Window (4) on the wait,
$$
        \mathbb E N'=O(1),\qquad
        \mathbb E M'=O(\sqrt{dn}),\qquad
        \mathbb E(D')^3=O((dn)^{3/2}).
$$
For the last two bounds one may allow the edit anywhere in the
two consecutive intervals of combined duration $2d$.

Sort the intermediate labels by grade. The number of final labels
minus one is bounded above by the number of unmerged neighbor pairs.
Also, nonmerger of the two intermediate extreme labels implies at
least two final labels. Therefore, conditional on this prefix,
$\mathbb E(N_I-2)_+$ is at most the **sum** of the neighbor nonmerger
probabilities minus the nonmerger probability of the extreme pair.
When there is only one label take both terms zero.

Write $m=(T-t-d)n+O(1)$ for the remaining length. Apply the upper
and lower parts of Persistence (3) with tolerance $\eta$. The sum
of the additive numerators over neighbors costs
$O(\sqrt{\mathbb E N'\,\mathbb E M'})=O((dn)^{1/4})$ in expectation
by the normalized shift estimate in Persistence §4. Its contribution
after division by $\sqrt m$ vanishes for fixed $d,\eta$. Send
$\eta\downarrow0$ after the limit superior. Telescoping the neighbor
gaps, the remaining upper bound is at most the limiting upper mean of
$$
       \frac{2D'}{\sqrt{\pi m}}-\operatorname{erf}(D'/\sqrt m)
                     \le \frac{2}{3\sqrt\pi}(D'/\sqrt m)^3 .
$$
This proves (5). In particular, the hidden multiplicity costs a
*summable* error on refining the time partition.

Let $N_{n,q}$ count all the selected terminal labels over the $q$
intervals, also including the base. Each missed label must be missed
in at least one of the families containing it. Since
$N_I-L_I=(N_I-2)_++1_{\{N_I\ge2,L_I=1\}}$, (4) and (5) give
$$
      \limsup_n\mathbb E|N_n-N_{n,q}|
                       \le C\left(\frac H{T-H}\right)^{3/2}q^{-1/2}.
                                                                    \tag{6}
$$
This argument controls all dates, including those chosen after
reading the entire tape.

## 4. Why the finite construction gives the limit

For fixed $q,J$ use on the discrete tape the comparison paths
of [Optimal §3](Optimal.md) separately for each interval, anchored
at its ordinary entering base. Initialize and reset at the indicated
scaled gaps rounded up to integers. As there, a reset at division $u$
and grade $p$ takes state $\lfloor3^p2^{-u}x\rfloor$. Negative
proposed grades can be charged to a vanishing exception at fixed
meshes. These are auxiliary paths. After their interval let them
continue ordinarily. They and the base have tight centered grades
and polynomial residuals at all mesh times outside vanishing error
for the residual claim and arbitrarily small tails for the grade
claim. This follows by induction over the fixed mesh using fresh
marginal parities, the residual contraction and the reset formula.

The joint terminal partition of these artificial selections
converges to the one in §1 for fixed $q,J$. Apply the finite-list
transition of §2 between mesh points and the continuous reset
formulas on centered grades. The base and every previous comparison
are included in each transition. At the terminal partition test
there is a strictly positive duration after the last reset.
The conditional version of §2 justifies this induction even when
a reset acts at a grade chosen from the earlier observations.
Space rescaling by $\sqrt T$ gives precisely the construction at
$b=H/T$.

For each interval the artificial upper and lower grades at its
end differ from the actual selected extrema by $o_{\Pr}(\sqrt n)$
in the successive limits $n\to\infty$, $J\to\infty$. This is the
domination and equality of marginal limits in Optimal §3 applied
on the interval. In that argument the common entering residual
here is the ordinary base residual, with uniformly bounded
square-root moment. Alternatively reset relative to the prediction
from the entering base. For the full-launch prediction used here
the same proof applies: the small-window movement estimate uses
the entering moment, and all true and artificial states stay in
the polynomial-offset families of the approximate-order argument.
The common grade is translated by the incoming base grade.
The comparison motion laws are unchanged because of the odd
unread slopes.

The actual and artificial selections of each sign thus merge
exactly by $T$ with probability tending to one in these successive
limits. Indeed condition at the end of their interval. At grade
difference at most $\epsilon\sqrt n$ and polynomial residuals
the normalized displacement is polynomial, so [Pair (2)][pair]
with burn-in, or Persistence (3), gives a limiting upper nonmerger
probability $O(\epsilon/\sqrt{T-H})$. Send $\epsilon$ to zero.
A union over the fixed $q$ intervals proves that the terminal
partitions agree outside a vanishing error.

The triangle inequality now gives the existence of the $J$-limit
in §1 and convergence $N_{n,q}\Rightarrow N_q(b)$ for fixed $q$,
also of their means since the counts are bounded by $2q+1$.
Apply (6) to obtain the $q$-limit in total variation and in means,
with error (3). To see that the latter is the mean of the limiting
law, (6) also gives uniform integrability in the limit by
approximating by the bounded counts. This proves (1).
The first identity of (2) is Persistence (2). For the second use
(5) directly with $q=1$ and small $b$. No independence of the
different birth intervals' terminal labels has been postulated.

[pair]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/PAIR.md
[coll]: https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/COLLISIONS.md
[rot]: https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/ROTATION.md
