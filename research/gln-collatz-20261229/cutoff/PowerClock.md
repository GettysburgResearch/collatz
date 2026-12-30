# A normal elapsed time independent of the remaining ternary address

**Explore · PROPOSED · source-qualified.** We prove (P3) of
[Powers](Powers.md) from [PowerGrid](PowerGrid.md). We use
the limiting-map argument of [PR 230, Flow §§1, 3–4][flow]
and the binary merger bound [PR 248, Pair (P)][pair].
This is a different sampling law from the ordinary integer
progression of Flow. We describe the transfer, in particular
why its order and approximation hypotheses hold and how to
handle the end of the conditional range. No independence of
the entire parity word from its remaining denominator is used.

## 1. Real offsets and common binary input

Use either sampling law in PowerGrid §1, including an arbitrary
sequence of conditioning units in the conditional case. Let
$0<t_*<2(1-\beta)$ and use dates $n_u=\lfloor ud\rfloor$.
With $x=p_s/Q$ we claim that the finite-dimensional laws of
$$
               (Q_{n_u}(x)-n_u/2)/\sqrt d,\quad 0\le u\le t_*,
                                                                    \tag{C1}
$$
converge to those of Brownian motion of variance rate $1/4$.
Here $Q_n(x)$ is the number of odd departures by n steps.
The claim includes moving sample dates with the specified
distinct fixed positive limits. Also, on this time range
the real states are bounded by a fixed power of d with
probability tending to one.

Fix a short interval $[u,v]$ of positive length at most
$\lambda$ from PowerGrid, $\ell=n_v-n_u$. At its start consider
all inputs
$$
      R(n_u,g)+c,\qquad |g-n_u/2|\le K\sqrt d,\quad
      c\in\mathbb Z,\quad |c|\le d^B
$$
with initial grade g, for fixed positive K and B. At zero
only the original arm of grade zero is needed. Negative
formal arms are allowed. For $g_0$ the least prospective
grade write $R_0=R(n_u,g_0)$ and let E be the grade range.
Each input at grade $g_0+i$ is
$$
               3^i R_0-\lfloor3^i R_0\rfloor+c .
$$
By (G1), for all grade calculations we can take $R_0$ to
have uniform low $\ell$ binary digits, independent of
$\lfloor3^E R_0\rfloor$, at cost $o(1)$ in total variation.
This is precisely the affine family used in Flow §3 with a
minus sign in front of the floors. Every arm has a fair
parity tape under this comparison law since the slopes are
odd. A conjunction of such calculations on strictly
separated intervals of small total length has the independent
comparison law up to vanishing total variation.

Uniformly through all these arms and dates, the resulting real
states have polynomial magnitude with probability approaching
one. Bound the initial magnitude by $1+d^B$ and substitute
the actual parity sequence into the affine updates on that
upper envelope. The conditional expected square root of the
next bound is at most $\chi$ times the present square root
plus one with $\chi=(1+\sqrt3)/(2\sqrt2)<1$. A polynomial
union bound and Markov suffice. This event can be certified
from the grid data alone. It replaces the offset bound (6)
of Flow, since every prospective representative at a new cut
belongs to $(0,1)$.

## 2. Order on the scale of the fluctuations

For every fixed $\eta>0$, with probability tending to one all
pairs with initial grade gap at least $\eta\sqrt d$ end in the
same order up to $1+d^{1/3}$ units of grade. Here and below
grade includes the registered initial value.

Work under the fair comparison, conditioning only on the floor
data. Burn $b=\lfloor d/\log^2 d\rfloor$ bits. All grades have
moved by $b/2+o_{\Pr}(\sqrt d)$ simultaneously, by the binomial
tail and the polynomial size of the family. Thus all pairs
in question are still in order at the burn.

There are $O_K(\log d)$ surviving distinct labels in expectation
at b. To see this directly, center the affine arms at
$R_0-\theta$ for $\theta=3^{-E}\lfloor3^E R_0\rfloor$.
Their initial signed residuals are
$3^i\theta-\lfloor3^i R_0\rfloor+c$, bounded by $1+d^B$.
Use the packing calculation of [Lifts §2](Lifts.md).
The residuals evolve by the same affine updates. At each fixed
grade their differences are integers and labels with the same
residual have merged. The initial total cost is polynomial,
and the grade span increases by at most one per step. Thus
after $O_B(\log d)$ bits the expected sum of label costs is
$O_K(\sqrt d)$ by the recurrence there. Sort at that date
and use the adjacent pair estimate on the remaining bits
through b. This bounds the expected label count by
$1+O_K(\sqrt{d/b})$. Only the difference of the two
residuals after scaling by a power of three is needed for
the pair estimate, and the common center cancels exactly.

Except with vanishing probability there are at most
$(\log d)^2$ labels at the burn. For each surviving pair run
to the first grade tie. At the tie the two affine functions
of the unread binary stream have the same odd slope.
Their difference is an integer observed at the tie. The
polynomial state bound of §1 implies a polynomial bound on
that difference. Whenever the observed difference meets
this bound and at least $\lceil d^{1/3}\rceil$ steps remain,
[Pair (P)][pair] gives conditional probability of failure to
merge within that many steps $O(\sqrt{\log d}/d^{1/6})$.
Apply this at the stopping time without conditioning on a
future good event. Summing over the pairs costs $o(1)$.
Ties later than this can reverse the order by at most
$\lceil d^{1/3}\rceil$ units. Reversal requires a tie,
so this proves the order claim. Failure with too large
a difference at a tie was already covered by the polynomial
bound.

## 3. The map argument

We give the steps to identify precisely the use of [Flow][flow].
On every short interval let the map at rational input z give
the final grade from $R(n_u,g)$ alone, with
$g=\lfloor n_u/2+z\sqrt d\rfloor$, centered at $n_v/2$
and divided by $\sqrt d$. Use only $z=0$ at $u=0$.
Take a countable set of endpoints containing the cuts of
interest, closed under rational subdivisions and interior
trimmings. The normal marginals $N(z,(v-u)/4)$ in the limit
follow by the grid lemma and the parity bijection. On any
subsequence one can extract a joint weak limit of the
countable family by tightness and diagonal selection.
Use a Skorokhod coupling and a further subsequence on which
the high-probability state and order estimates hold eventually
for each fixed choice of the countable parameters. As in
Flow §4, the discrete inputs may be restored conditionally
on their array. The estimates need only countably many
choices of K, B and $\eta$.

1. Each limit map is nondecreasing by §2. Rational brackets
   have expected output gap equal to their input gap. Thus
   extension by right limits gives a map almost surely continuous
   at every **fixed** input. For strictly separated intervals
   of total length at most $\lambda$ the maps are independent
   by (G1).
2. Trimming short pieces at each end changes a map value at
   fixed input by a quantity tending to zero in probability as
   the discarded lengths vanish. Indeed on its fair marginal
   tape the centered grade changes on both removed pieces are
   $O_{\Pr}(\sqrt{\text{length}})$ in the normalized units.
   At the new start the actual state has the required fractional
   part and polynomial offset by §1. If the initial centered
   change is at most $\eta$, compare by §2 on the trimmed
   interval with the original input shifted by $\pm 2\eta$.
   The limiting expected bracket width is $4\eta$. First send
   the lengths to zero and then $\eta$ to zero. This gives
   independence for touching intervals of small total length.
3. The same bracket comparison proves composition under any
   of the chosen subdivisions of a short interval. At a cut
   the actual state has fractional part $R(n,g)$ with g its
   actual registered grade, by the exact numerator identity.
   Its integer offset is polynomial. Rational brackets enclosing
   its limiting normalized grade thus bound the following output
   in the limit. The next map is independent of the incoming
   limit, hence continuous there almost surely. Shrinking the
   brackets gives equality. The argument applies to any fixed
   finite subdivision since its total length is small.

These are the hypotheses of [Flow §1][flow]. That argument
gives independence of maps on any finite list with disjoint
interiors, regardless of total length. In brief, subdivide
each interval into r pieces. Resampling one submap changes
a fixed bounded Lipschitz test of finitely many evaluations
in squared mean by $O(r^{-1/2})$, using the normal increment
and preservation of expected absolute distances under all
later independent increasing maps. Orthogonal product
expansion on each interval then has vanishing squared tail
above degree $r^{3/4}$. Products of these truncated expansions,
including their second moments, use only small total length
in each monomial. Independence there gives the product norms
needed to telescope the substitutions by Cauchy–Schwarz.
This proves independence by letting r grow, exactly as in
Flow §1.

Finally compose through a fixed partition with each length
strictly less than $\lambda$. The same rational brackets work
at these random inputs by the resulting independence. The
polynomial state estimate propagates through finitely many
pieces, increasing its exponent if necessary. Each centered
limiting increment is independent of the past with the stated
normal law. This proves (C1) on every subsequence. Using
moving endpoints with distinct limiting positions and their
same rational subdivisions leaves all the strict gaps and
length inequalities in the grid argument valid. This proves
the moving-date version as well.

## 4. The last conditional date

Set $u_*=2(1-\alpha)$ as in Powers. In the conditional law
we have (C1) only **strictly before** $u_*$. Fix $w\in\mathbb R$
and take $N=\lfloor2h+w\sqrt d\rfloor$. Write
$B_n=(Q_n(x)-n/2)/\sqrt d$. We claim that the finite measure
of U weighted by $\mathbf1_{B_N\le z}$ differs in sum norm
by $o(1)$ from $u_m$ times the CDF of $N(0,u_*/4)$ at z.

Indeed take $n'=\lfloor(u_*-\xi)d\rfloor$ for fixed small
$\xi>0$. At $n'$ this claim with variance $(u_*-\xi)/4$
holds **uniformly** by conditional (C1). Otherwise select
offending units and use (C1) on that sequence. The outer
law of U differs from uniform by $O(3^m/H)$ since 2 generates
the unit group. Replacing $B_{n'}$ by $B_N$ costs in sum norm
at most the unconditional probability of a disagreement,
bounded by
$$
    \Pr(|B_N-B_{n'}|>\eta)+\Pr(|B_{n'}-z|\le\eta).
$$
**Unconditional** (C1) applies here since $u_*<2$.
The first term has limiting upper bound $\xi/(4\eta^2)$,
the second $O_\alpha(\eta)$. Let $\xi\downarrow0$ and then
$\eta\downarrow0$. This proves the claim, also with a threshold
tending to z by continuity.


The event $t\le N$ is $Q_{N+1}(x)\ge h+1$, because the
state at t is the next odd state. Apply the claim at $N+1$
and the centered threshold tending to $-w/2$. This gives
(P3) for half-lines and hence intervals, with variance
$4(u_*/4)=2(1-\alpha)$. Since $t/d\to u_*<2$ in probability,
the unconditional polynomial state bound through any fixed
fraction strictly between $u_*$ and 2 also bounds the state
at t with probability approaching one.

[flow]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md
[pair]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/PAIR.md
