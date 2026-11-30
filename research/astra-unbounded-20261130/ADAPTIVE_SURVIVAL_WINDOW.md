# The logarithmic window for selected ordinary-source couplings

**Source-qualified written consequence and matching early-coupling obstruction.**
The sharp simultaneous-family bound proved in
[PR222, growing blocks](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/GROWING_BLOCKS.md),
and independently reconstructed in
[Explorer A's note](explorer_a/SHARP_SIMULTANEOUS_COUNTED_FUSION.md),
improves the range of arbitrary source-dependent reference choices in
[Weaver 124 v1, Theorem 5](https://rstation.ai/problems/collatz/papers/124/v1).
Its fourth-power logarithmic condition becomes a first-power condition.
The obstruction below shows that this order cannot be enlarged for the
same conclusion with a vanishing fraction of the physical deadline used
for the coupling. It does **not** prove necessity for total variation of
the survival events alone.

Throughout, `T` is the shortcut map, the original source `x` is binary
Haar, and an effective count includes the specified initial count. Set
the lower trajectory to start at `x` with count zero. For an integer
`h >= 1`, the upper trajectories start at

\[
 y_c=3^{h+1}x+c,
 \qquad c_0\le c<c_0+D,
\]

with initial count `h+1`. Let `tau_c` be their first date at which the
upper-minus-lower effective count becomes one. Before this date the
height

\[
 H_c(j)=h+Q_j(y_c)-Q_j(x)
\]

is a nonnegative martingale with increments in `{-1,0,1}`, killed when it
hits zero. Its embedded mixed-step process is simple symmetric random
walk. These are the ordinary counted-pair identities of Duran and Leen,
as stated explicitly in [Weaver 13, pair-chain section](https://rstation.ai/problems/collatz/papers/13).
No independently rebuilt formalization of that imported scalar theory is
claimed here.

## Upper theorem: the entire selected reference range

Fix `0<a<=A<infinity` and a physical deadline
`a h^2 <= t <= A h^2`. Put

\[
 \ell=1+\log D,\qquad r=h/\ell.
\]

Let `c(x)` and `c'(x)` be any measurable choices from the stated interval,
including choices that use the entire source and future. When `r` is
sufficiently large in terms of `a,A`, both selected survival events have
positive probability and

\[
 \left\|\mathcal L(x\mid\tau_{c(x)}>t)
       -\mathcal L(x\mid\tau_{c'(x)}>t)\right\|_{\rm TV}
 \ll_{a,A}\frac{\sqrt{\log(2+r)}}r.                 \tag{1}
\]

More precisely, they admit a coupling on which the **actual source is
the same**, both selected upper trajectories have counted-fused by a
common deterministic date

\[
 b\asymp_a \frac{h^2}{\log(2+r)},\qquad b\le t/2,                 \tag{2}
\]

and neither lower-upper pair has yet exited, except with the error in
(1). Their complete subsequent states, effective counts, and first exit
records therefore agree. In the vanishing-error regime `log D=o(h)`,
this coupling date is `o(h^2)`.

The same finite assertion holds for a complete positive-integer block of
`2^R` sources with `R>=t`, provided all selected initial arms are positive.
Selectors can be arbitrary functions on that finite block. Equality of
the subsequent integer futures, including dates beyond `R`, follows
from the actual finite counted merger.

### The count-range estimate

Write `K_j` for the difference between the largest and smallest counts
within the upper family at date `j`; its initial counts are equal. It
is a nonnegative submartingale. Each extremal count increases by zero or
one, and the conditional expected range increment is nonnegative because
each individual next parity is fair. The sharp family tail gives

\[
 \Pr(\hbox{upper family not fused by }N)
       \ll \min(1,\ell/\sqrt{N+1}).
\]

At any deterministic date `j`, choose an arm of each extreme grade using
only the exposed prefix. Their future grade gap is a symmetric walk at
its mixed dates until it hits zero. Consequently, with `p_s(k)` the
simple-walk probability of avoiding zero for `s` steps from `k`,

\[
 \Pr(\hbox{upper family not fused by }j+s)\ge\mathbb E p_s(K_j).
\]

For fixed `j`, `K_j<=j`. Multiply by `sqrt(s)` and take `s` to infinity;
the usual finite-start reflection asymptotic gives
`E K_j << ell`. The submartingale maximal inequality, followed by an
increasing union of finite horizons, proves

\[
        \Pr(\sup_{j\ge0}K_j\ge u)\ll\min(1,\ell/u).             \tag{3}
\]

This is Weaver's range argument with PR222's sharp family input.
It does not exchange the family-size and clock limits.

### A single good event for all selectors

Use the fixed reference `c_0`. Take `b` to be the integer part of

\[
 \min\left(t/2,\;h^2/[64\log(2+r)]\right),
\]

enlarging the lower cutoff on `r` so that `b>=1`. Require that the upper
family has fused by `b`, that the baseline height stays above `h/2`
through `b`, and that the upper-family count range stays below `h/2`
through that date. Denote this common event by `G`. The sharp family
tail, (3), and the maximal bounded-increment inequality give

\[
 \Pr(G^c)\ll \frac{\ell}{\sqrt{b+1}}+\frac{\ell}{h}
                       +\exp[-h^2/(8b)]
          \ll_a \frac{\sqrt{\log(2+r)}}r.                         \tag{4}
\]

On `G`, every upper-minus-lower height is positive through `b`, and all
upper trajectories agree thereafter. Thus every survival test at `t`
has the same value, for every full-source selector. In particular each
selected event differs from the baseline event only inside `G^c`.
The baseline survival probability is bounded below by a positive constant
depending only on `A`: physical time has no more mixed moves than ticks,
so simple-walk survival from `h` through `A h^2` suffices. Formula (4)
then bounds the selected survival probabilities below as well. Normalize
their common mass on `G` to obtain (1) and the stated retained records.

For the finite version all decisions defining `G` and survival at `t`
use at most `R` bits. Project Haar sources to the unique ordinary source
in each residue class of the specified block. A successful counted
identity has equal affine slopes and offsets, so all positive lifts have
the identical complete future from `b` onward. No future beyond the
available bit budget is assigned an independent random law.

## A matching obstruction for an early, source-preserving coupling

Fix `0<delta<1/2`, let `m=floor(delta h)`, and take `D>=2^m`. For large
`h`, the reference interval contains a complete set of residues modulo
`2^m`. After reading `x mod 2^m`, choose two offsets `c_even(x)` and
`c_odd(x)` in its first `2^m` positions so that

\[
 3^{h+1}x+c_{\rm even}(x)\equiv0\pmod{2^m},\qquad
 3^{h+1}x+c_{\rm odd}(x)\equiv-1\pmod{2^m}.                 \tag{5}
\]

The first upper arm follows `m` even steps and the second follows `m`
odd steps. At each prefix date `j<=m`, their effective count difference
is exactly `j`. Their respective killed heights above the common lower
arm are at least `h-m`, so neither has exited by `m`.

Conditioning on those initial bits leaves the common high input Haar.
At date `m`, the two selected upper arms have grade gap `m`. Their
subsequent signed gap, stopped on first hitting zero, has bounded fair
increments. Therefore their own counted-fusion time `sigma` satisfies,
for `b>m`,

\[
                  \Pr(\sigma\le b)
                   \le 2\exp[-m^2/(2(b-m))].                    \tag{6}
\]

For `b<=m`, they have not fused. This bound is valid conditionally on
every initial cylinder and hence without conditioning. It requires no
physical-clock concentration theorem.

For each of the two selectors separately, the survival event
`B_i={tau_i>t}` has probability at least a fixed `c_{A,delta}>0` for
`t<=A h^2`. To see this after any initial cylinder, its remaining height
is at least `h-m`; the physical clock can only slow the embedded walk.
Simple-walk survival through `A h^2` therefore gives the uniform lower
bound.

Consider any coupling of the two selected conditional source laws on
`B_even` and `B_odd`. If it preserves the actual source and has their
upper trajectories agree in both state and effective count by `b`, its
successful source must belong to the event in (6). Its success
probability is consequently at most

\[
       c_{A,\delta}^{-1}\,2\exp[-m^2/(2(b-m))].                 \tag{7}
\]

If `b=o(h^2)`, this tends to zero. Thus a uniformly successful
source-preserving counted-future coupling at a vanishing fraction of the
deadline cannot hold for all selectors once their interval allows
`log D` of order `h`. The obstructing choices require only an initial
prefix of order `h`, rather than an unrestricted future oracle. This
matches the order of the sufficient window in (1)--(2).

Nothing in (6)--(7) asserts that the two *survival-conditioned source
distributions alone* stay apart in total variation. Their complete
selected counted futures are the additional retained information that
makes the obstruction immediate. The distinction is essential.

## Scope for ordinary Collatz arguments

Applying PR222's already established sharp bound removes the older
fourth-power loss in this full-source selection budget. An adaptive list of affine alternatives of size
`exp(o(h))` can now be coupled before a deadline of order `h^2` while
preserving the actual original source. This supplies an actual upper
counterpart to a growing-family obstruction, rather than assuming that
an adaptively selected offset is fresh.

It still does not control an arbitrary specified integer or allow
conditioning on an arbitrary rare invariant component without paying
for that conditioning. It also does not erase the physical grade at a
terminal low-height cut. These remain possible uses to investigate, not
conclusions of this note.

The [finite checker](check_adaptive_survival_window.py) verifies the
selected parity words and grade inequalities in (5) on complete small
binary cylinders with signed reference intervals. The probability
inequalities are written arguments using the explicitly named scalar
inputs, not Lean-compiled theorems.
