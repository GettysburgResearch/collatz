# A common large spacing and a diffusive difference of exponents

**PROPOSED written extension.** This is the step used *after conditioning
on a rare binary prefix* in [BOUNDARY](BOUNDARY.md). We detail the
dependence on other research proposals. In PR 230, use
[FLOW](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md),
[JOINT](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/JOINT.md),
[SEPARATION](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/SEPARATION.md),
[COALESCENCE](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/COALESCENCE.md)
and [SPECTRUM](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/SPECTRUM.md)
including their cited inputs, in particular the Subspace Theorem.
SEPARATION §1 treats several sublinear exponents or exponents
with distinct linear limits. The case needed here has **one common
positive linear limit**, with intercepts aligned much more closely
than the spacing.

Let $V\to\infty$, $m=\log_2 V$ and v uniform integral on $[V,2V)$.
Let a be odd positive, $\log_2 a/m\to A<\infty$, the part of a
outside a fixed set of primes being $2^{o(m)}$. Put
$$
 W=av+r,\quad |r|\le C a,\qquad X_i=3^{d_i}W+c_i,
 \quad d_i\ge0,\quad d_i/\sqrt m\to u_i,\quad
 \log(2+|c_i|)=o(m).
$$
All powers and offsets are integral. The list is fixed in length.
Write $\gamma=\log_2 3,\ \mu=1-\gamma/2,\ M=\log_2(aV)$.
Let $T(2x)=x,\ T(2x+1)=3x+2$,
$Q_t(x)$ count odd departures up to but excluding t.
Take a fixed finite coloring f invariant above a fixed bound, of
ordinary probabilities p. Include in f if desired the indicator
of ever hitting a fixed odd b. Denote the first such time by t
and the odd departures before it by q, recording both only on hits.

Run coalescing Brownian motions $Z_i$ from $u_i$, with variance rate
$1/4$, through $s_*=(1+A)/\mu$. On the distinct surviving positions
put independent colors of law p. Then the following converge jointly.

* The colors of the $X_i$ converge to those colors, repeated on a
  cluster.
* On hits the two normalized clocks
  $$
      \frac{\mu(d_i+q_i)-M/2}{\sqrt m},
      \qquad
      \frac{\mu t_i-M}{\gamma\sqrt m}
  $$
  both converge to $Z_i(s_*)$.
* On joint hits, equality of the two exact times, and equality
  of the two exact effective counts $d_i+q_i$, both converge to
  membership of one cluster. In fact for the common cluster the
  arms have already met with equal effective counts at the **same
  date** above the color cutoff.

The assertion about the cluster means that the comparison in the
proof realizes this event with error tending to zero. All assertions
hold also on any fixed subinterval of $[V,2V)$ of length comparable
to V, and with a bounded continuous macroscopic density by subdivision.

## 1. Before contraction

On every fixed horizon $0<s<s_*$, the interpolated trajectories
$$
 \frac{d_i+Q_j(X_i)-j/2}{\sqrt m},\qquad 0\le j\le sm
$$
converge jointly to the indicated coalescing paths. Marginal tightness
and an error at most $m^D$ in each actual state from $3^{Q_j}2^{-j}X_i$
through the whole horizon, with probability tending to one, are
JOINT (1),(2) with one arm of slope $3^{d_i}a$. For every fixed
$\epsilon>0$, on $j\ge\epsilon m$ this expression differs from
$3^{Q_j+d_i}2^{-j}W$ by $2^{-\mu j+o_{\Pr}(m)}$ or less, by tightness.
Only this later comparison discards $c_i$. At date zero it can
exceed any fixed polynomial.

Use one prospective grid for W at every fixed positive starting
time, including every total grade within $K\sqrt m$ of half the
date and every additive error bounded by a fixed power of m.
This is exactly FLOW (3),(5) with spacing a, translated to start
at the first v, changing from natural logs to bits. For a subinterval
of v of length $2^{\rho m+o(m)}$ the same argument applies through s
provided $\rho>0$ and $\mu s<\rho+A$. In particular it works for
the cells used below. At a common date use the least menu grade
and record the fractional trits up to the grade spread. Conditional
on these trits the arms have the form
$3^e w+\lfloor3^e\theta\rfloor+c$, with a common uniform binary
record w in the comparison. Here $e=O(\sqrt m)$, and c is a
polynomially bounded menu offset. Thus COALESCENCE §1 gives the
coalescing transition for any finite list of evaluations. The
small-total-time independence on separated intervals is FLOW (3)
itself. In particular it needs no independence of two grids at
the same date.

For precision, apply the monotone-map argument on positive dates
only. FLOW (6),(7) give the simultaneous residual and order estimates
for exactly these menus. Hence the inward cuts, composition and
low-degree projection of FLOW §§1,4 apply unchanged to the **one**
collection of maps. To start at $\epsilon$ bracket each limiting
initial value within $2\epsilon^{1/4}$ to $3\epsilon^{1/4}$ on either
side. The actual normalized grades at that time are within
$\epsilon^{1/4}$ of their starts with probability tending to one
in the successive limits, by marginal tightness and continuity.
The residual comparison above holds there. Use the rational outer
comparisons of COALESCENCE §1 at successive cuts. Expected limiting
bracket widths remain at most $6\epsilon^{1/4}$ by monotonicity,
independence of successive limiting maps and preservation of means.
Let $\epsilon$ decrease. This proves the joint assertion, without
conditioning the maps on the unknown first piece.

## 2. The clock and the marks

Take $0<\kappa<1/4$, $N=\lfloor\kappa m\rfloor$ and
$s_\kappa=(1+A-\kappa)/\mu$. The preceding convergence through
$s_\kappa$ holds in mean conditional bounded-Lipschitz distance
over cells of v of length $\lfloor2^{m-N-\sqrt m}\rfloor$.
Indeed stop a little earlier to make the subinterval inequality
strict, use convergence on every sequence of cells, and restore
the discarded ends by the unconditional modulus of continuity as
in JOINT §4.

Cross strictly below $2^N$ with the linear part $3^{Q_j}2^{-j}X_i$.
The crossing date divided by m approaches $s_\kappa$ by the path
estimate on a slightly larger horizon. The crossing step is even.
With $G_i=d_i+Q_j$ at this crossing,
$$
 j=M-N+\gamma G_i+O(1),\qquad
 \frac{\mu G_i-(M-N)/2}{\sqrt m}
     =\frac{d_i+Q_{\lfloor ms_\kappa\rfloor}
                  -\lfloor ms_\kappa\rfloor/2}{\sqrt m}+o_{\Pr}(1).
$$
For the second relation use tightness and the first relation.
Conditional convergence in mean is preserved under these errors.
The actual states are within a polynomial of $3^{G_i}2^{-j}W$.
The nominal real input $W+c_i3^{-d_i}$ differs from W by
$2^{o(m)}$ at most, contributing $2^{N-M+o(m)}$ at the landing.

Here are the details that allow reuse of SEPARATION §4 with a
general common spacing. The phases at the boundary now use
$\{\log_2 W+\gamma G\}$. The base phase has a bounded density in
its continuous version, discrepancy $O(1/V)$ against that version
on intervals, and variation $O(2^{-N-\sqrt m})$ within a v-cell.
Partition the range of $(G-(M-N)/(2\mu))/\sqrt m$ on a large
compact interval into bins of width at most $\eta$. For a cell
and a bin let $G_0$ be its first grade, $j_0$ the latest possible
crossing date and $z=\lfloor3^{G_0}2^{-j_0}W\rfloor$. Include the
one-step possibilities across a phase seam. For any fixed bin
there are boundedly many $j_0$, and the mass of each integer
anchor of size $Z\asymp 2^{N-O(1+\eta\sqrt m)}$ is $O(1/Z)$
at its scale, by counting v and $Z=o(V)$. Over the cell the real
anchor changes by $o(1)$. All possible states with their dates
in the bin therefore lie in the family
$$
       2^{j_0-j}3^{G-G_0}z+c,\qquad
       \log(2+|c|)=O(1+\eta\sqrt m+\log m).
$$
The two exponents are nonnegative and $O(1+\eta\sqrt m)$.
Peel $j_0-j$ dates to put them at the **same** date $j_0$.
The counted joining estimate in COALESCENCE §2 on the next
$\lfloor N/3\rfloor$ dates has failure probability
$O(\eta/\sqrt\kappa)+o(1)$ for the entire bin. Throughout this
comparison the states stay above every fixed cutoff by halving.
Failure of the common property on a cell forces failure for every
sampled anchor of the cell. The conditional bin probabilities
charge this error weighted by each bin probability as there,
first keeping the bins fixed. Thus a common bin has a common future,
including equal first times and equal effective counts on hits.

For a representative at one grade of a bin the mass at any given
landing integer is $O(2^{-N})$, by the same counting. COALESCENCE
(7),(8) give remaining odd count $N/(2\mu)+O_{\Pr}(\sqrt N)$ on
hits under this domination, with an additional $O(1+\eta\sqrt m)$
allowance to pass to any member. The raw date estimate follows
either the same way or from the simple-segment correction estimate
cited there, since $\log_2 X_i=M+\gamma d_i+O(1)$.
Send m to infinity, then $\eta$ to zero and $\kappa$ to zero.
Distinct final positions on a cluster partition have an absolutely
continuous joint sublaw. Consequently coincident clocks on distinct
positions cost vanishing probability.

Finally COALESCENCE §4 applies to the rounded limiting grades
centered at $(M-N)/(2\mu)$. Its box approximation uses the density
of the distinct positions and its continuity in sum norm as
$s_\kappa\uparrow s_*$. In each box the one-dimensional grade
weights have total variation $O(m^{-1/2})$ and width much larger
than $\sqrt N$ in the final limit. SPECTRUM (1) applies with
arbitrary center. Passing from continuous phase to sampled v for
any fixed product of representative marks costs $O(2^N/V)$
by interval discrepancy, since there are $O(2^N)$ intervals of
constancy. Bounded continuous-phase density suffices for the
$L^2$ estimate. This gives the claimed independent coloring and
finishes the proof.
