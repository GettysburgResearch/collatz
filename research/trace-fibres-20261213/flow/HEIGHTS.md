# Independent grade processes on rows of exponentially different heights

**PROPOSED written theorem, source-qualified.** Use the scalar
map construction and low-degree argument of [PR 230, FLOW §§1–5][F]
and the tightness and localization arguments of [PR 230, JOINT][J],
with their stated inputs. Our extra arithmetic input is the
same classical rational p-adic Subspace Theorem used in FLOW §2.
We work with $T(2x)=x$, $T(2x+1)=3x+2$, including its extension
to rationals of odd denominator by binary congruence. The result
is used in [TRANSITION](TRANSITION.md).

## 1. The comparison

All logs are binary. Let $\gamma=\log_2 3,\ \mu=1-\gamma/2$.
Take $M\to\infty$, $V$ consecutive integers v with
$\log V/M\to l>0$, and finitely many starts
$$
    x_i(v)=3^{e_i}v+c_i>0,\qquad
    e_i\ge0\text{ integral},\quad e_i/M\to E_i
$$
where the finite $E_i$ are **pairwise distinct**. The translations
$c_i$ may vary arbitrarily over rationals of odd denominator.
Take uniform v. If
$$
               0<t_i<(l+\gamma E_i)/\mu
$$
then the linearly interpolated centered grade processes
$$
    \left(\frac{Q_j(x_i)-j/2}{\sqrt M}:0\le j/M\le t_i\right)_i
$$
converge jointly to independent Brownian motions of variance
rate $1/4$. Here $Q_j$ counts odd departures. With probability
tending to one all affine intercepts
$T^j x_i-3^{Q_j(x_i)}2^{-j} x_i$ in the indicated ranges
lie between 0 and $M^D$ for some fixed D.

The statement is uniform along arbitrary sequences of
translations. To reduce to integers, replace $c_i$ by a
sufficiently large positive integer congruent to it modulo
a power of two exceeding the binary observation precision.
Both the grades and the affine intercepts depend only on the
observed parity words. In particular this reduction needs no
comparison of the real sizes of the original and lifted starts.

We also need the following localization. If
$$
       l_0=\max_i(\mu t_i-\gamma E_i)\in(0,l),
$$
the joint limit is unchanged conditionally in expected
bounded-Lipschitz distance on any partition into intervals
of length at least $2^{(l_0-o(1))M}$ apart from a vanishing
fraction of the population. Indeed on shrinking every time
horizon by a fixed small amount the comparison applies uniformly
on each retained interval by subsequences. Extend these shorter
processes constantly. The average conditional cost of this
change is bounded by the unconditional cost, small by marginal
tightness in the successive limits. This is the localization
argument of JOINT §4.

## 2. An inequality for a fixed dependence

We give details because the slopes are arbitrary powers of the
**same** prime. For a finite list
$$
        Z_j=b_j 2^{u_j}3^{w_j},\qquad
  b_j\in\mathbb Z\setminus\{0\},\quad
  |u_j|+|w_j|+\log |b_j|=O(M)
$$
suppose there is a fixed rational linear relation with all
coefficients nonzero, on an infinite subsequence. Take a
sublist minimal for such a relation on any further infinite
subsequence. Put $B=\sum_j\log |b_j|$ on this sublist.
Then for each $p=2,3$,
$$
   (\max_j v_p(Z_j)-\min_j v_p(Z_j))\log p
                                      \le B+o(M).                 \tag{1}
$$
In fact take the independent list obtained by omitting a
coordinate of maximum p-order, after stabilizing the indices.
Use its coordinates at the three places, but at p replace
one of minimum p-order by the omitted coordinate via the
relation. The product of local absolute values is at most
$2^B$ times p to the negative of the displayed spread.
A fixed exponential saving is impossible: clear 2,3 denominators
by an S-unit, pass to primitive coordinates, and apply the
Subspace Theorem at height $2^{O(M)}$. A finite union of
proper subspaces would contradict minimality. In dimension
one use the product formula. Bounded primitive heights also
give only finitely many lines. This proves (1).

## 3. Independent arrays of short maps

Fix $\tau>0$ below all the horizons, and use only intervals
starting at times at least $\tau$. Choose a sufficiently
small constant $\lambda>0$ depending on the margins, $\tau$,
l and the minimum nonzero separation of the $E_i$ when
there are several arms. For a fixed list of intervals
$[s_j,t_j']$ assigned to arms $i(j)$, assume
$$
       \sum_j(t_j'-s_j)\le\lambda.
$$
Intervals on the **same** arm have strictly positive intervening
gaps for now. Intervals on different arms need not be disjoint.
Write $a_j=\lfloor s_j M\rfloor$,
$h_j=\lfloor t_j'M\rfloor-a_j$, $g_j=a_j/2+O(\sqrt M)$
integral. At the lifted integer starts use the short grids of
FLOW §2: for each j keep the integer part of
$3^{g_j}2^{-a_j}x_{i(j)}$ modulo $2^{h_j}$, and its fractional
part through $O(\sqrt M)$ trits. We claim joint uniformity in
total variation, to $o(1)$.

The torus slopes are
$$
     \alpha_j=3^{e_{i(j)}+g_j}2^{-a_j-h_j}.
$$
Take $\xi>0$ such that the number of intervals times $\xi$
is below $\lambda$ and $\xi$ is below half every intervening
gap on the same arm. For nonempty support and integer
$0<|b_j|\le2^{h_j+\xi M}$ on that support, we first show
there is no fixed rational linear dependence along a
subsequence among $Z_j=b_j\alpha_j$.

Otherwise on a minimal sublist (1) applies with
$B\le (2\lambda+o(1))M$. The 2-orders differ from
$-s_j M$ by at most $(2\lambda+o(1))M$, so all the
$s_j$ in the sublist are within $7\lambda$. The 3-orders
differ from $(E_{i(j)}+s_j/2)M$ by at most
$(2\lambda+o(1))M$. Applying (1) also at three forces
all the $E_{i(j)}$ within $11\lambda$, hence equal by
choice of $\lambda$. On this one arm the 2-order ranges
$[-a_j-h_j,-a_j+\xi M]$ are separated by growing gaps.
A unique minimum rules out any fixed rational relation.

Even after including one nonzero integer $b_0$ of log size
$O(M)$ there is no such relation. Indeed a fixed combination
of the $Z_j$ equal to $b_0$ would allow replacing, at two,
any one participating coordinate by this combination.
The product over the three places of the resulting forms
is at most $2^{(2\lambda-\tau+\xi+o(1))M}$, since the
combination is integral at two and the omitted order is
at most $(-\tau+\xi+o(1))M$. Take $\lambda<\tau/10$.
The same Subspace Theorem argument would give a relation
among the $Z_j$ alone. This is why we start after time zero.

Let $m_0=\min(l,\min_i(l+\gamma E_i-\mu t_i))>0$.
For $\lambda<m_0/100$ these facts give
$$
       \left\|\sum_j b_j\alpha_j\right\|_{\mathbb R/\mathbb Z}
                             \ge 2^{(-l+m_0/4)M}.                \tag{2}
$$
Take $b_0$ nearest to the sum. As in FLOW §2 at infinity
replace $b_0$ by the difference if $b_0\ne0$, retaining
coordinates at 2 and 3. A violation gives local product
at most $2^{(-l+m_0/4+2\lambda+o(1))M}$. For $b_0=0$
replace one $Z_j$ instead. Divide the previous bound by
$|Z_j|\ge 2^{(-l+m_0-\lambda+o(1))M}$, still giving
exponential saving. Both alternatives are excluded by the
preceding independence. Fejér smoothing at the indicated
orders $2^{h_j+\xi M}$ now gives the claimed grid law as
in FLOW §2. The number of frequencies is at most
$2^{(2\lambda+o(1))M}$, and each nonconstant coefficient
is $O(2^{(-m_0/4+o(1))M})$ by (2) and a geometric sum.
Smearing by at most $2^{-h_j-\xi M/2}$ in each coordinate
fails with probability $o(1)$ and the uniform mass that
close to any cell boundary is $o(1)$ as well.

## 4. From grids to whole paths

Use the limiting nondecreasing grade maps of FLOW §§3–4
on each arm, scaling times by M. Each deterministic input
means an initial grade $a_j/2+z\sqrt M$ rounded to an integer.
A finite list at one start uses the grid at the least
grade and $O(\sqrt M)$ trits of the fractional part. Thus
§3 gives independence of the short maps on all arms for
small **total** duration. The separate marginal comparisons,
including order for macroscopic grade separations and
polynomial intercept errors, are exactly those of scalar
FLOW applied to the lifted starts. JOINT §3 gives marginal
tightness. Shrinking intervals from inside as in FLOW §4
allows adjacent endpoints on one arm. The low-degree
argument in FLOW §1 applies to the union of the interval
lists: its subdivision and expected absolute-gap identities
are marginal, and expansions use only sublists of arbitrarily
small total duration. Hence all short maps in any fixed
partition after $\tau$ are independent, including across arms.

To remove $\tau$ no independence from the initial segment is
needed. The true centered positions there lie in
$[-\tau^{1/4},\tau^{1/4}]$ with limiting probability
$1-O(\sqrt\tau)$ by the scalar marginal. Bracket them by
deterministic inputs $\pm2\tau^{1/4}$ on every arm. The
order comparison and polynomial offset bound of FLOW §§3–4
propagate these brackets along any fixed partition to the
desired finite observations. More explicitly, the bounding
trajectories are compositions of the independent limiting
maps at deterministic initial inputs. Each is almost surely
at a continuity point of the next map, by independence.
One may use rational brackets with a small extra margin at
each transition for all the intervening states by the
simultaneous order comparison, sending the margin down
to zero after the finite number of transitions. The expected
spread of the two bounding trajectories at every observation
is $4\tau^{1/4}$ by monotonicity and preservation of the
mean on deterministic inputs. The bounding motions starting
at the lower inputs are independent Brownian motions across
arms, started at those inputs at $\tau$. Sending $\tau$
down to zero proves the joint finite-dimensional law and
hence the assertion by marginal tightness.

[F]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md
[J]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/JOINT.md
