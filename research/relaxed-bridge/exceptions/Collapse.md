# When every one-edit alternative merges on the tape

**Explore · PROPOSED.** We prove the remaining direction of
[Tail (2)](Tail.md) using short comparisons from
[Optimal §3](Optimal.md) and [Window §§2–3](Window.md).
No assumption on eventual ordinary behavior is used.

Let $J_{n,h}$ be the number of labels besides the base at $n$,
after allowing one violation through $h$. In the shrinking-tail
regime
$$
        h/n\to1,\qquad n-h\to\infty,\qquad L=\log(n/(n-h)),
$$
one has
$$
           \boxed{\Pr(J_{n,h}=0)=\exp(-(3/2+o(1))L).}              \tag{1}
$$
The proof does not assert a constant prefactor. The upper estimate
is Tail (2), since adding one to $n-h$ changes $L$ by $o(1)$.
For the lower estimate we propagate a narrow band of grades at
successively smaller remaining times. The band contains **all**
earlier alternatives, without any restrictions on future birth dates
in the editable part.

## 1. One contraction

Fix a small $\lambda>0$ and a large $m$, and put $r=e^{-m}$.
Consider an interval with nominal remaining length $R$ at entrance
and $rR$ at exit. Its length is $(1-r)R+O(1)$, with bounded rounding.
The unread bits are fair. A list of entering labels includes the
ordinary base and every previous birth, all of which now continue
ordinarily. New births in the interval can occur only on the base.
Assume the entering grades are within $\lambda\sqrt R$ of the
base grade $p_0$ and their total square-root cost $M$ of Window §2
is at most $C_m\sqrt R$. The constant $C_m$ may be large, but
is fixed before $R\to\infty$. Labels use the common prediction of
Window (3), so all residuals at a given grade differ by integers.

There is a choice of $C_m\ge1$ such that for all sufficiently
large $R$, uniformly over the entering data, with probability
at least
$$
                           c_\lambda r^{3/2}                       \tag{2}
$$
the entire exit family is within grade distance
$\lambda\sqrt{rR}$ of the exit base and its cost is at most
$C_m\sqrt{rR}$. The constant $c_\lambda>0$ is independent of
large $m$. We prove first the grade assertion, for any fixed $C_m$.

### Comparison above and below

Divide the interval into $J$ equal pieces up to rounding. Use the
artificial comparisons of Optimal §3 with the following changes.
Let $\delta=J^{-1/4}$ and $\mu=J^{-2}$. At the first right endpoint
after $a$ steps, initialize the two comparison grades at
$$
            p_0+a/2\ \pm\ (\lambda+\delta)\sqrt R
$$
rounded outward. On later pieces evolve them ordinarily. At each
right endpoint reset the upper to the larger of its incoming grade
plus $\lceil\mu\sqrt R\rceil$ and the current base grade plus
$\lceil\delta\sqrt R\rceil$. The lower uses the reflected minimum.
Use the floor of the common prediction at each new grade. These
resets need only the prefix to specify the affine state.
For fixed $J$ the first proposed grades are positive for large $R$
even if $p_0=0$. Abandon on later negative proposals, which have
vanishing probability by tightness of centered increments.

In the limit $R\to\infty$ then $J\to\infty$, these comparisons bound
all grades at the end outward outside vanishing error. The following
checks the uniformity needed for arbitrary arriving lists.

* The first piece requires a movement bound for every earlier
  alternative. Split the entering labels into cells of width
  $W=\lceil\sqrt{R/J}\rceil$ and apply Window (6), even allowing
  one fresh edit per path within the piece. The sum of the initial
  factors is $O_{\lambda,C_m}(1+\sqrt J)$. Thus all centered
  movements are at most $\delta\sqrt R/4$ outside limiting upper
  error $C_{\lambda,C_m}(1+\sqrt J)e^{-cJ^{1/4}}$. The same is
  true for births in each later piece compared to the base at its
  left endpoint, including its own movement, by the same argument
  at the single base label. The latter's square-root cost has
  expectation $O(1+C_m\sqrt R)$ by ordinary contraction.
  These errors still vanish after the union over $J$ pieces.
* After initialization every earlier label continues ordinarily.
  At the next piece, an initial separation of $\mu\sqrt R/2$
  implies reversal of at most $o_{\Pr}(\sqrt R)$ simultaneously,
  by the fresh-tape near-order proof of Optimal §3. The new
  inflation restores the separation. New births are covered
  by the base-gap part of the reset since both centered movements
  on their piece have the preceding bound. Incoming centered
  grades relative to $p_0$ are tight on the $\sqrt R$ scale by
  Window (6) on the whole interval, using a bounded number of
  entering cells. Residuals are polynomial in $R$ by the moment
  union, since the initial cost and the number of possible births
  are polynomial in $R$. These estimates justify the use of
  near-order even if the absolute grade $p_0$ is very large.
  The proof there only needs a common positive-power family on
  an interval of grades of width $O(\sqrt R)$, with arbitrary
  fixed fractional coordinate at the lowest grade. It uses
  neither the magnitude nor the center of this grade interval.

For fixed $J$ these comparisons are ordinary coalescing transitions
between resets, by [Choices §2](Choices.md). At initialization
the base's centered change is $o_{\Pr}(\sqrt R)$ in the successive
limits, with a probability of exceeding $\delta\sqrt R/2$ that
vanishes by the maximal bound. Each later ordinary piece starts
with both comparisons separated from the base by at least
$\delta\sqrt R$, so the total limiting probability of any ties
within pieces is $O(J e^{-c\sqrt J})$. Thus the limiting gaps,
divided by $\sqrt R$, are the two reflections driven by
$W^+=B_+-B_0$ and $W^-=B_0-B_-$, with $B_+,B_0,B_-$ independent
Brownian motions of variance rate $1/4$, initially at zero,
and gaps initially $\lambda$. Indeed at mesh dates the reset rule
reflects the initial gap plus the summed ordinary gap increments
at height $\delta$, up to total scaled inflation $J\mu+o(1)$.
The grid becomes dense, the initial omitted time vanishes and
$\delta+J\mu\to0$, as in Optimal §3.

### A small terminal band

Write $T=1-r$ and $a=\lambda\sqrt r/2$. By reversing the driving
Brownian increments, the two final reflected gaps have joint law
$$
       \left(\max\{\sup_{0\le t\le T}W^\pm(t),
                                 \lambda+W^\pm(T)\}\right)_\pm .
$$
Both are below $a$ precisely in law when three independent Brownian
motions started at $-a,0,a$ stay strictly ordered and end with
both consecutive separations greater than $\lambda$. That
probability is at least $c'_\lambda a^3$ for all sufficiently small
$a$ and $1/2\le T\le1$. To see this, restrict the endpoints
$y_1,y_2,y_3$ to small fixed boxes about
$-2(1+\lambda),0,2(1+\lambda)$. On the ordered region the density
before collision is the determinant of the three Gaussian
transition densities, by reflection at a first collision. After
removing the row and column Gaussian factors, bounded below on
these boxes, the determinant has rows
$$
             \big(e^{-4a y_j/T}\big)_j,\quad
             (1)_j,\quad\big(e^{4a y_j/T}\big)_j .
$$
Multiplying column $j$ by $e^{4a y_j/T}$ gives a Vandermonde
determinant with all three differences bounded below by a constant
times $a$. This proves the estimate.

Use the open terminal band just described and the outward
domination. For fixed $m,C_m$ all approximation errors can be
made smaller than a fixed fraction of this probability by choosing
the mesh sufficiently fine and then $R$ large. The actual exit
gaps are then at most $\lambda\sqrt{rR}$ with probability at
least $2c_\lambda r^{3/2}$ for some fixed $c_\lambda>0$. This
probability bound does not deteriorate with the fixed cost cap
$C_m$, though the required $R$ can depend on it.

### Restoring the cost cap

For all sufficiently large $R$ the expected exit cost is at most
$C'_\lambda\sqrt R$ with constant independent of $C_m$ and $m$.
Indeed propagate the entering list for $\lceil C\log R\rceil$
steps, generously granting each label up to one new violation.
The weighted contraction Window (5) reduces the expected cost to
$O_\lambda(\sqrt R)$ for large $R$, since the initial cost term
decays geometrically and the span grows by at most the number of
steps plus two. For the rest grant another edit if needed for
an upper bound. The remaining length is comparable to $R$ uniformly
for $r\le1/2$. Split the labels at the cut into cells of width
comparable to $\sqrt R$ as in Window (8). Only boundedly many
cells are needed by the deterministic span bound. Sum (8) and
average over the initial cut to obtain the asserted expectation.
Choose $C_m$ so that $C'_\lambda/(C_m\sqrt r)\le c_\lambda r^{3/2}$.
Markov now gives (2). The argument chooses $C_m$ before the
mesh and the threshold for $R$.

## 2. Iteration and erasure

Fix $\lambda$ small, then $m$ large. Apply the contraction with
$R_i=n r^i$ at dates $\lfloor n-R_i\rfloor$, starting at zero
with the one label of residual zero. Use
$k=\lceil\log(n/(n-h))/m\rceil$ blocks, allowing all births
through the last right endpoint. This covers the original window.
The final remaining length is at least $r(n-h)$, tending to
infinity for fixed $m$, so every transition estimate is uniform
for sufficiently large $n$. The probability of satisfying all
the endpoint bounds is at least $(c_\lambda r^{3/2})^k$ by
conditioning at each cut.

At the last cut put $R=R_k$. The span is at most
$2\lambda\sqrt R$ and cost at most $C_m\sqrt R$. In the remaining
ordinary interval burn $\lceil C\log R\rceil$ steps. Ordinary
residual contraction reduces expected cost to
$O(\lambda\sqrt R+\log R)+o(\sqrt R)$, with absolute implied
constant, since the span grows by at most the burn length.
Use Window (4) on the remaining steps. The probability of any
distinction is at most $C''\lambda+o(1)$ with an absolute
constant, so the initial $\lambda$ can be chosen for merger
probability at least $1/2$ here. No future information has been
used to test the endpoint bounds.

We obtain
$$
                  \Pr(J_{n,h}=0)\ge\tfrac12(c_\lambda r^{3/2})^k .
$$
Taking logarithms and first sending $n$ to infinity at fixed
$m$, then $m$ to infinity, proves the required lower exponent.
The construction addresses the existence of a common continuation
in the trial family. It does not decide where that continuation
ultimately goes.
