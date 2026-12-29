# Which short intervals carry a terminal grade test?

**Explore · PROPOSED, written proof.** This is a probability lemma
for [Slopes](Slopes.md). Use independent nondecreasing random maps
on a fixed interval of time $[0,T]$, one map on each cell of a
finite equal partition of mesh $w$. A map acts on the real line.
At any finite list of deterministic inputs its outputs have the law
of coalescing Brownian motions run for time $w$, variance rate
$\sigma^2>0$. Particles move independently up to meeting and
coincide thereafter. In the application $\sigma^2=1/4$ and the
inputs are centered odd counts divided by $\sqrt{\log N}$ for
the positive shortcut $T(2n)=n$, $T(2n+1)=3n+2$. In the proof
below $T$ denotes a duration only.

This is a calculation with finite product spaces of random maps,
in the spirit of Tsirelson's [spectral measures][noise].
It uses elementary Brownian calculus, with no identification
of a limiting random closed set. For the independent-in-time maps
needed here see [Slopes §2](Slopes.md).

## 1. Statement

For the composition $F$ in chronological order use the centered
test $Y=\mathbf1_{F(x)\le z}-\Pr(F(x)\le z)$, for fixed real $x,z$.
Decompose $Y=\sum_D Y_D$ orthogonally over subsets of the partition.
Use the product of averaging operators in coordinates outside $D$
and identity minus averaging in each coordinate of $D$.
Write $\pi(D)=\mathbb E Y_D^2$. The empty set gets no mass.
We represent $D$ by the left endpoints of its selected cells.
For nonempty $D$ write $e=\min D$.

We claim that $\pi$ can be lifted to a finite measure on $(D,t)$
with $e\le t\le e+w$. For each $0<\epsilon<T/2$ the mass at
$t\notin[\epsilon,T-\epsilon]$ is $O(\sqrt\epsilon)$.
On the remaining interval the lifted measure is dominated by
$C_\epsilon\,dt\,\mathbb P_t(dD)$ for probability laws satisfying
the following estimates. The constants do not depend on $w$.
Time distances below are to the right of $t$.

1. For a union of consecutive cells at distances $a$ through
   $b$ with $0<a<b\le T-t$, the probability of selecting none is
$$
                       \frac2\pi\arcsin\sqrt{a/b}.                \tag{1}
$$
   For two such intervals $(a,b),(a',b')$ with $b'\le a/2$,
   joint avoidance is at most the product plus $C\sqrt{a'/a}$.
2. For $q$ disjoint intervals of whole cells not meeting $t$,
   with lengths $d_j$ and intervening gaps $g_j$ including
   the initial gap from $t$, in increasing order, the probability
   of selecting a cell in **each** is bounded by
$$
             C^q\prod_{j=1}^q\min(1,\sqrt{d_j/g_j}).             \tag{2}
$$
   Use one for the factor inside the product if $g_j=0$.

The auxiliary laws, not necessarily the original tests, have
these properties. In particular if one keeps only a submeasure
of some fixed positive mass of $\pi$, one can still find
a *common scale* with many supports exhibiting a gap
immediately after a short initial portion. We give the precise
deductions in §4.

## 2. Reversal and the auxiliary laws

Independently reverse the direction of each map by using its
monotone inverse $G(y)=\inf\{v:F_{\rm cell}(v)>y\}$, then read
the maps in reverse order. The inverse is finite at each fixed
argument by the Gaussian marginals and monotonicity. A threshold
test through a map reverses into the corresponding threshold
test through $G$. Equality at a deterministic boundary has
probability zero by the continuous marginals. At each successive
reversal the input and threshold are independent of the current
map, so the original event is, almost surely, that the reverse
path from $z$ ends at or above $x$.

Two reverse paths through a shared map also have the coalescing
law. Here is the check. Write $H$ for the centered Gaussian CDF
at variance $\sigma^2 w$. For $x_1<x_2$, $z_1<z_2$, put
$h_{ij}=H(z_j-x_i)$. Then
$$
 \Pr(G(z_1)>x_1,\ G(z_2)\le x_2)
     = h_{11}(1-h_{22})-h_{21}(1-h_{12}) .
$$
Indeed this is the forward event of outputs at $x_1,x_2$ lying
below $z_1$ and above $z_2$, respectively. Integrate the
independent Gaussian kernel minus its swap by reflection at
the first meeting. For coalescing motions from $z_1,z_2$ the
same reverse test has probability
$$
 (1-h_{22})-(1-h_{11})
          +(1-h_{11})h_{22}-(1-h_{12})h_{21},
$$
using the marginals and the reflected formula for outputs
below $x_1$ and above $x_2$. The expressions agree and
monotonicity covers the other ordering. Ties at the input
are automatic.

For any collection $E$ of whole cells, take two copies of
the maps shared outside $E$ and sampled independently in $E$.
Their test covariance is $\sum_{D:\ D\cap E=\varnothing}\pi(D)$,
by the projections in §1. Equivalently it is the covariance
of the terminal indicators of two processes $X,X'$ starting
at $z$ in reverse time. In shared intervals they are coalescing
Brownian motions and in independent intervals just independent
Brownian motions restarted from their current positions,
even if equal. The preceding check proves this description
at cell boundaries, so we can calculate with continuous paths
inside the cells.

Write $p_t$ for the centered Gaussian density of variance
$\sigma^2t$. Apply the martingale product identity to the
two conditional terminal probabilities at reverse date $s$.
Their spatial derivatives are $p_{T-s}(x-X_s)$ and the
corresponding expression for $X'_s$.
 The cross variation of
$X,X'$ is $\sigma^2\,ds$ when sharing and coincident, zero
otherwise. Hence, using $t=T-s$ in the **original** orientation,
$$
 \sum_{D:\ D\cap E=\varnothing}\pi(D)=
 \sigma^2\int_{t\notin E}
   \mathbb E\!\left[p_t(x-X_{T-t})^2
                     \mathbf1_{X_{T-t}=X'_{T-t}}\right]dt .      \tag{3}
$$
For example, stop strictly before the end and use bounded
martingale convergence. The integrand is bounded by
$\mathbb E p_t(x-X_{T-t})^2\le\|p_t\|_\infty p_T(x-z)$
which is integrable. This proves the asserted endpoint
bound for the following lift.

For each fixed interior $t$ outside partition cuts the integrand
with the indicated exclusion defines avoidance masses for a
**nonnegative** measure on sets $D$ containing the cell of $t$
and no cell strictly earlier in the original orientation.
To verify this, use just the reverse paths up to $T-t$.
Subdivide space into dyadic bins and sum the uncentered
product projection masses of the bin indicators at this
time, with weights $p_t(x-u)^2$ at the bin centers $u$.
Use the independent map on a shortened last cell of the
reverse path, or equivalently sample its one- and two-input
values from coalescing Brownian paths for that duration.
Only the case where this shortened cell is shared is needed.
Adjoin the cell of $t$ to every sampled subset. For $E$
avoiding this cell the resulting avoidance masses are the
weighted probabilities of equality of bins. They converge to
the integrand by bounded convergence. For $E$ containing
the cell the avoidance masses are zero. Since on a finite
partition all masses are determined by avoidance via
inclusion-exclusion, this proves nonnegativity. Equivalently
one may use a common pair of reverse inputs at the beginning
of the shortened cell with the appropriate shared transition.
Such a map for any shorter duration is also obtained by
Brownian rescaling of the given one-cell map.

Omit the weights in this construction for $\mathbb P_t$.
Its total mass is one, its avoidance probabilities are
the corresponding equality probabilities, and the weighted
measure is dominated **on each subset** by
$\|p_t\|_\infty^2\mathbb P_t$ by the finite-bin argument.
Multiplication by $\sigma^2\,dt$ now gives the lift in (3).

## 3. Avoiding and hitting intervals

The signed difference process in reverse time is Brownian
motion of variance rate $2\sigma^2$ on independent pieces,
and the same Brownian motion absorbed at zero on shared
pieces. On a single deleted interval of length $b-a$ the
difference went from zero to a centered normal. During the
following $a$ units of shared time it is absorbed with
probability (1), by reflection and the ratio of two independent
normals. For two separated deletions, the probability it has
been absorbed between the two is at most (1) for the farther
interval. On this event the second experiment starts at zero.
On nonabsorption the difference at the second restart has a
subprobability density at most $C/\sqrt{a}$ by the shared
length $\ge a/2$ and the killed Gaussian kernel. The same
bound holds at the end of the second deletion by convolution.
Integration against the probability of absorption in the
last $a'$ units costs $O(\sqrt{a'/a})$ by reflection.
This proves the joint estimate.

For (2) use inclusion-exclusion with the same difference
process. In reverse order each requested interval supplies
the signed kernel
$$
                (H_{d_j}-P_{d_j})H_{g_j}
$$
where $H$ is absorbed Brownian motion and $P$ unrestricted.
Indeed the two terms express sharing and deleting that interval.
Evaluate with test $\mathbf1_{\{0\}}$ at the end. On bounded
functions each displayed operator has sup norm at most
$C\min(1,\sqrt{d_j/g_j})$. Couple through the first hit of
zero in the first piece. On a hit the free motion at the end
of the piece has expected absolute displacement at most
$C\sqrt{d_j}$.
 Its probability of failing to hit again in the
shared gap is bounded by reflection. With no hit in the first
piece the two terms agree. Composition proves (2).

## 4. Consequences for submeasures

For either $\pi$ or its restriction lifted to
$\epsilon\le t\le T-\epsilon$, use $K=D-e$. The following
bounds apply on that interior, with constants allowed to
depend on $\epsilon$. In the conclusions about hits and
counts one may instead always use $\mathbb P_t$, with
absolute constants depending just on the displayed moment
order or separation fractions.

* If $w\le a\le b$, the count of mesh-$a$ bins meeting
  $K\cap[0,b]$ has $q$th moment $O_q((b/a)^{q/2})$ for
  every fixed positive integer $q$.
* If $w=o(a)$, $a/b\to0$, the probability under $\mathbb P_t$
  of meeting each of $q$ specified intervals of length $O(a)$
  at distances from zero and one another at least $c b$
  is $O_{q,c}((a/b)^{q/2})$. All estimates apply also when the
  intervals are chosen independently of the tested support.

Indeed enlarge a test in distances from $e$ to account for
$|e-t|\le w$, and round out to full cells. For the first
claim use a fixed number of residue classes of bins, e.g.
ten, to keep the enlarged intervals separated. The bin
containing the origin and its first few neighbors cost
a constant. In each residue class expand the moment, ordering
the distinct requested bin indices $i_1<\cdots<i_j$.
Their simultaneous hit probability is at most
$C_q\prod_l(1+i_l-i_{l-1})^{-1/2}$ with $i_0=0$, by (2).
Summing in the gaps proves the bound. The second claim
follows directly from (2).

Here is a common-scale assertion. Fix $\delta>0$ and a small
maximum distance $b_0<\epsilon/4$. For small $r>0$ use
$$
      J=\lceil r^{-1}\rceil,\qquad
      b_j=b_0 r^{5j},\quad a_j=r b_j,\qquad 1\le j\le J .
$$
Take $w$ sufficiently small after fixing $r$. Outside a
set of mass $o_{r\downarrow0}(1)$ in the interior lift,
at least $c J\sqrt r$ indices j satisfy
$$
                       K\cap[a_j,b_j]=\varnothing.                \tag{4}
$$
To see this under $\mathbb P_t$, use the avoidance of
whole-cell intervals containing the distances
$[a_j/2,2b_j]$ from $t$, rounding out. Their probabilities
are comparable to $\sqrt r$ by (1), and each avoidance implies
(4) when $w\ll a_J$. By the two-interval bound the variance
of the count is $O(J\sqrt r+J^2 r^{5/2})$. Chebyshev proves
the claim, hence also the statement with domination in §1.

In particular for any measure of mass $\ge\delta$ dominated
by the interior lift, there is an index with (4) on mass at
least $c_\delta\sqrt r$. It may depend on the measure.
The same conclusion holds for an event on pairs under any
coupling with this first marginal. No independence across
the two arms is assumed, and an individual prescribed index
could have no surviving mass at all.

[noise]: https://arxiv.org/abs/math/0301237
