# Distinct gaps at each date and the cost of late arrivals

**Explore · PROPOSED, source-qualified.** We combine [Dates](Dates.md)
and [Envelope](Envelope.md), with their inputs. The full support
has a sharp lower limit at every date. Large positive excess can
only be produced by trajectories that take unusually long relative
to their starting height. We quantify that statement in both
directions without assuming a bound on their lengths.

## 1. Results

Fix $b\ge1$ as in [Support](Support.md). Put
$$
  S_m(g,\psi)=\sqrt m\int_{\{K_m^b>0\}}g(t)
                  \psi(K_m^b(t)/\sqrt m)\,dt,\qquad
  S(g,\psi)=\nu P_g\int_0^\infty\psi(s)\frac{4s e^{-s^2}}{\sqrt\pi}\,ds.
$$
Use bounded continuous $g,\psi$ on $[0,b],[0,\infty)$ respectively.
As before $g(t)=1/t$ is allowed on removing the possible witness
$x=1$. Write $\rho=1-\tfrac12\log_2 3$, $\nu=\rho\log 2$.

1. **Every date with a linear time cutoff.** At date $m$ count
   only witnesses with $x\ge 2^{\epsilon m}$, for **any** fixed
   $0<\epsilon<\rho$. With this count used in both places in
   $S_m$, the resulting $S_m^\epsilon$ satisfies
   $$
                         S_m^\epsilon(g,\psi)\to S(g,\psi).       \tag{1}
   $$
   For example one may retain exactly launches with
   $m\le5\log_2 x$. This gives $2\nu p_1/\sqrt\pi$ for
   $b=4$, $g(t)=1/t$, $\psi=1$, where $p_1$ is the unknown
   natural density reaching 1.
2. **All witnesses.** On $[M,2M)$ with uniform counting probability,
   $S_m(g,\psi)-S(g,\psi)$ tends to zero in weak $L^2$.

In particular convergence holds in $L^p$ for $1\le p<2$,
   and after discarding a set of dates of natural density zero.
   For $g,\psi\ge0$,
   $$
                  \liminf_{m\to\infty}S_m(g,\psi)=S(g,\psi).      \tag{2}
   $$
3. **The price of an exceptional trajectory.** Write
   $S_m=S_m(1,1), S=S(1,1)$. Then there is $c_b>0$ such that
   for any sequence of hits with $m=\tau_b(x)\to\infty$,
   $$
                   \liminf(S_m-S-c_b\sqrt m/x)\ \ge\ 0.          \tag{3}
   $$
   Thus ordinary pointwise convergence of $S_m$ would imply
   $\tau_b(x)=o(x^2)$ along **all** successful launches.
   A uniform boundedness result already implies $O(x^2)$.
   We also give sufficient conditions in §5. Neither time
   bound is proved here.

## 2. The contribution from one last record

Use $\mathcal Y,l_y$ as in [Dates §2](Dates.md). Ignore the
finite set of dates coming from starts $x\le L$, increasing
$L$ as in [Envelope](Envelope.md). For $y\in\mathcal Y$ write
$$
      A_y=2^{-l_y}3^{Q_{l_y}(y)},\qquad
      c'_b/y\le A_y\le b/y
$$
by the simple-path bound in [Support §1](Support.md).
The union of gaps from this terminal at date $m\ge l_y$ is
exactly
$$
                  A_y\mathcal S_{m-l_y,y}.                        \tag{4}
$$
Indeed the strict record at $y$ is above the cutoff, so
no earlier visit to $b$ occurred. Conversely every such
prefix followed by the terminal path has that last record.
The grade adds across the cut and the real gap rescales by
$A_y$. The same reasoning covers a record of length zero.

Set
$$
   R_l(m)=\mathbf1_{m\ge l}\sqrt{\frac m{1+m-l}}
   \quad\text{(defined as zero when $m<l$)} .
$$
By Envelope (1),(5) the scaled length of (4) is at most
$C_b R_{l_y}(m)/y$, and is also at least $c_b R_{l_y}(m)/y$
for a unit $y$. These bounds are for individual sets. Distinct
terminal sets may overlap.

## 3. Keeping the linear deadline

The contribution to $S_m^\epsilon$ from **any** witnesses at
a given terminal is bounded in absolute value by a constant
times the scaled length above. If $h=m-l_y\ge\epsilon m/2$
this costs $O_{b,\epsilon,g,\psi}(1/y)$. If $h<\epsilon m/2$,
an included launch forces $y\ge x/2^h\ge2^{\epsilon m/2}$.
Thus this second range costs in all
$$
   O_{b,g,\psi}\left(\sqrt m\sum_{\mathcal Y,\ y\ge2^{\epsilon m/2}}
                                      1/y\right)=o(1)
$$
by [Flux (3)][rec]. The first range is summably bounded, so
for upper bounds on sets of gaps one can retain only finitely
many terminals with arbitrarily small error.

For a fixed such $y$ the strict prefix length $h=m-l_y$
tends to infinity. By Envelope §1 discard grades beyond
$A\sqrt h$ from $h/2$ with arbitrarily small scaled cost
for $A$ large. On the remaining range all strict witnesses
have $\log_2 x=\rho h+O_{A,y}(\sqrt h)>\epsilon m$. Moreover
all members of their classes from Envelope §6 supply strict
witnesses in a range enlarged by $O(\sqrt h)$ and thus also
meet the deadline. Hence by Envelope §§5–6 the scaled length
of gaps with positive retained multiplicity at most
$\eta\sqrt m$ vanishes in the iterated limit $m\to\infty$,
$\eta\downarrow0$.

For tests vanishing near zero (1) now follows directly from
[Dates (1)](Dates.md), dividing $\psi(s)$ by $s$. Indeed
deleting witnesses below the cutoff changes the multiplicity
by $o(1)$ in unscaled $L^1(dt)$ by Dates (2) and marked
sampling. Thus for Lipschitz $\psi$ vanishing near zero,
the change to $S_m$ is $o(1)$ by the Lipschitz bound after
scaling. For continuous tests use uniform approximation on
compact sets, with tail above $D$ costing $O(1/D)$ by the
bounded weighted first moment. Restore the small multiplicities
using the previous paragraph. This proves (1). Without any
deletion, cutoff from below in the test and positivity give
the lower limit bound in (2), since the limiting density in
multiplicity has no atom at zero.

## 4. The full sequence

At all gaps where no witness is deleted the two tests have
exactly the same value, including their supports. Put
$E_m$ equal to $\sqrt m$ times the length of the union of
gaps of **deleted** witnesses. For fixed $y$, its contribution
is $o(1)$ by the same grade tail and central estimates as in
§3. Its contribution is always bounded by
$C_b R_{l_y}(m)/y$.

For any subset $D$ of the dates in $[M,2M)$,
$$
                 \sum_{m\in D}R_l(m)\ll\sqrt{M|D|}
$$
uniformly in $l$, by summing the largest possible terms.
Consequently
$$
    \sup_{\varnothing\ne D\subset [M,2M)}
        \frac{\sum_{m\in D} E_m}{\sqrt{M|D|}}\longrightarrow0 .  \tag{5}
$$
Indeed restrict first to finitely many terminals, then use
the summable $1/y$ bound for the rest. This is the weak
$L^2$ assertion for the error, since
$|S_m-S_m^\epsilon|\le 2\|g\|_\infty\|\psi\|_\infty E_m$
with tests understood.

Taking $D$ a superlevel set gives an $o(1)/t^2$ bound
on its relative size at level $t>0$. Integrating this bound
capped at one gives the $L^p$ assertions. On dyadic blocks
choose thresholds tending to zero slowly enough that the
exceptional relative sizes also go to zero. Their union has
natural density zero by geometric summation. This supplies
the opposite inequality in (2).

## 5. Late spikes

For $S_m$ with $g=\psi=1$ we can compare against a single
launch even **on top of** the baseline. The limiting measure
in gap space tested by $g\mapsto S(g,1)$ has no atoms. For
nonperiodic $b$ this follows from [PR 246, Diagonal (5),(7)][diag]
and [PR 252, Fibres §1][fib]. If $b$ belongs to a cycle,
partition starts outside the cycle by the last integer off
the cycle before entry. These are finitely many nonperiodic
predecessors. Each partition is its entire visiting set,
and the gap coordinate at the first visit to $b$ is just
the gap coordinate at the predecessor multiplied by the
fixed slope of the remaining segment. The finite starts on
the cycle have zero natural weight. Thus the same nonatomicity
holds in this case.

A hit $x$ at date $m$ supplies an interval with one endpoint
$a(x)$ and length $a(x)/x\ge c_b/x$. On any sequence in (3),
$x\to\infty$ since a bounded launch has only one first date.
Pass to a subsequence on which the endpoint converges to $t_0$.
Use (2) with a continuous test $0\le g\le1$ vanishing on a
neighborhood of $t_0$ and equal to one outside a slightly
larger neighborhood. For large indices the interval is
disjoint from that test. Adding its scaled length to the
lower bound and shrinking both neighborhoods proves (3)
by nonatomicity and subsequences.

For a unit $x>L$ one has more. Append the first visit of
$x$ to $b$ after all strict records into $x$ of length $h$.
As in (4) this gives
$$
          S_{m+h}\ge \frac{c_b\sqrt{m+h}}{x\sqrt{1+h}}
                                 \qquad (h\ge0)                   \tag{6}
$$
by Envelope (5). Terminal status of $x$ is unnecessary.
This shows why the exponent two in the weak norm is of
interest. If the conclusion for the full sequence strengthens
to strong $L^2$, then necessarily
$$
                   \log(2+\tau_b(x))=o(x^2)                       \tag{7}
$$
along hits. Indeed on $[m,2m)$ sum the squared excess for
$1\le 1+h\le c m/x^2$, choosing $c$ small enough to make
the lower bound in (6) exceed $2S+1$. After division by $m$
this costs at least a constant times
$x^{-2}\log(1+\lfloor c m/x^2\rfloor)$. This implies (7)
also when the displayed sum is empty. For nonunits, if no
odd departure precedes the first visit, $m\le\log_2 x$.
Otherwise after at most $1+\log_2 x$ steps one has a unit
of size at most $2x$ with the remaining first visit. The
same implication follows, also if the new unit stays bounded.
For strong $L^p$, $2<p<\infty$, the single date alone forces
$m=o(x^{2p/(p-2)})$ by dividing the $p$-th power of its
excess by $m$.

Here are sufficient conditions from (4). Each row in the
table is separate. A finite sum over the indicated last
records suffices for convergence to $S(g,\psi)$ in that
mode.

| Mode | Sufficient summability |
|---|---|
| Strong $L^2$ on $[M,2M)$ | $\sum_{\mathcal Y} y^{-1}\sqrt{\log(2+l_y)}<\infty$ |
| Strong $L^p$, $2<p<\infty$, on $[M,2M)$ | $\sum_{\mathcal Y} y^{-1}(1+l_y)^{1/2-1/p}<\infty$ |
| Every date | $\sum_{\mathcal Y} y^{-1}\sqrt{1+l_y}<\infty$ |

Indeed $R_l(m)$ has the indicated norm bound without the
$1/y$, uniformly in $M$, by summing powers of $1/(1+m-l)$
for $M/2\le l<2M$, and using $R_l=O(1)$ for $l<M/2$.
Apply the triangle inequality and dominated convergence to
the deleted-witness costs from §4. In particular **any**
polynomial bound on finite times implies strong $L^2$
by [Flux (3)][rec]. The necessity and sufficiency statements
here leave a gap. The weak estimate (5) needs none of these
additional assumptions.

[fib]: https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/FIBRES.md
[rec]: https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/records/FLUX.md
[diag]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/DIAGONAL.md
