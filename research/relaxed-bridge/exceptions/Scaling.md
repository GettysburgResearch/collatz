# Scaling limits for growing budgets

**Explore · PROPOSED.** §§1–2 concern only fresh digits. They use
[Window](Window.md), [Persistence](Persistence.md) and the proposed
sharp estimate [Growing](Growing.md). §3 on destination marks is
**SOURCE-QUALIFIED** and uses [Arcsine §3](Arcsine.md), including
its cited dependencies. Here $K\to\infty$ and $1\le h\le n$.

## 1. Three grade scales

Use the extrema $P_K^\pm$ of [Growing](Growing.md) at division $h$,
the ordinary grade $Q_h$, the span $D=P_K^+-P_K^-$, and
$W=\max(P_K^+-Q_h,Q_h-P_K^-)$. The following equivalents hold in
probability and in each fixed finite moment, meaning convergence
of the ratios to one. Use all schedules with up to $K$ violations.

| Regime | Equivalent for $D$ | Equivalent for $W$ |
|---|---:|---:|
| $K=o(h)$ | $2\sqrt{hK}$ | $\sqrt{hK}$ |
| $K/h\to r\in(0,\infty)$ | $h(v_+(r)-v_-(r))$ | $h\max(v_+(r)-1/2,1/2-v_-(r))$ |
| $h=o(K)$ | $2K$ | $2K$ |

The first line follows from Growing (1) and the ordinary variance
and binomial tails. For the last, spending all $K$ at the final
division gives excess $2K$, and all grades are in $[0,h+2K]$.
In the middle define
$$
 v_+(r)=\sup_{l\ge1}\mathbb E P^+_{\lfloor rl\rfloor}(l)/l,\qquad
 v_-(r)=\inf_{l\ge1}\mathbb E P^-_{\lfloor rl\rfloor}(l)/l .
$$
Here the argument in parentheses is the horizon. These mean
velocities are finite. For an exact budget $\lfloor rh\rfloor$
the normalized expected extrema converge to these velocities.
Indeed one can concatenate best choices on blocks of any fixed
length $l$, allowing $\lfloor rl\rfloor$ violations per block
and using the fresh unread tape at each new start. The normalized
score of these choices tends in probability and mean to the
corresponding $l$-block expectation divided by $l$. This proves the
mean assertion and also the attainable sides in probability.
Since the normalized grades are bounded, the other sides follow
from convergence of means by taking $l$ arbitrarily close to the
supremum or infimum in value.

The upper velocity is concave and the lower convex. To mix two
ratios, use a fraction of the horizon for each and concatenate.
Round the first duration toward the smaller weighted total budget,
so the sum of the two floored budgets does not exceed the prescribed
one. The limiting weighted average follows, hence both functions
are continuous on $(0,\infty)$. Monotonicity in the budget now
allows $K/h\to r$ by squeezing. Also $v_+(r)\ge1/2+2r$ by the
final-division choice and $v_-(r)\le1/2$. As $r\downarrow0$,
$$
          v_\pm(r)=1/2\ \pm(1+o(1))\sqrt r .
$$
Otherwise one could choose a violating sequence $r\to0$, then
$h$ large enough at each $r$ for $rh\to\infty$ and mean errors
$o(\sqrt r)$, contradicting Growing (1).

## 2. Persistence at the two ends

Let $P(n,h,K)$ be the probability that **some** allowed schedule
does not merge with the ordinary arm in state and grade by division
$n\ge h$, with no edits after $h$. In the first and last regimes
of §1, if $d$ denotes the displayed equivalent for $D$, then
$$
                  \boxed{P(n,h,K)\sim\operatorname{erf}(d/\sqrt n).} \tag{1}
$$
In particular $1\ll K\ll h$ gives $\operatorname{erf}(2\sqrt{hK/n})$
to relative error tending to zero. The first regime still permits
the restriction to at most one edit per division.

For the proof reduce by subsequences to a limit of $d/\sqrt n$.
If infinite, choose the extremal pair at $h$. With probability
tending to one it cannot tie in the remaining steps by the
fair-sign maximal inequality. Otherwise $h=o(n)$ and $K=o(n)$.
Continue the whole family ordinarily for $l=\lceil C K\rceil$ more
divisions with $C$ sufficiently large and fixed. Using Window (8) once on the full
length $h$ with budget $K$ gives expected square-root cost
$\mathbb E M_h\le e^{C_1 K}\sqrt h$. Ordinary residual
contraction, Window (5), then gives
$$
                \mathbb E M_{h+l}=O(d)
$$
because the expected span at every intervening date is at most
$\mathbb E D+l=O(d)$.

At $h+l$ the span $D'$ still satisfies $D'/d\to1$ in probability
and in second moment. For $K=o(h)$ the change is at most $l=o(d)$.
For $h=o(K)$ use the deterministic number
$\binom{K+h}h=\exp(o(K))$ of schedules and the ordinary binomial
bound on each extension conditional on the first $h$ bits.
The maximum centered movement is $o_{\Pr}(K)$, and is bounded
by $l=O(K)$. This argument does not cover the middle regime.

For a strictly positive finite limit of $d/\sqrt n$ repeat the
proof of Persistence §3 from $h+l$. Here are the uniformity details.
Outside arbitrarily small probability all entering grades are in
a fixed centered range on scale $\sqrt n$, since they include the
ordinary grade and the span is tight there. All residuals are
polynomial with high probability by the displayed bound on $M$.
Use an outer upper comparison at an extra $\lceil\epsilon\sqrt n\rceil$
grades beyond the maximum. On the lower side a proposed grade can
be negative since $h+l$ may be small. To avoid this, continue first
for $r=\lfloor\delta n\rfloor$ more ordinary steps. As in Persistence
§4 the expected maximum centered movement is at most
$$
   C\sqrt r\big(1+\log(1+d/\sqrt r)\big),
$$
from the expected span and cost bounds. This is $o_{\delta\downarrow0}
(\sqrt n)$ in the successive limits. The expected cost after the
additional steps is $O(d+\sqrt r)$ by Window (8) on cells of width
$\lceil\sqrt r\rceil$ and the incoming bounds. At this new date
both outer grades are positive with high probability at fixed
$\delta$ since the ordinary grade is $\delta n/2+o_{\Pr}(n)$ and
the span is tight. Compare as in Persistence §3, reserving another
$\delta n$ steps at the end for exact erasure. Approximate order
applies to the polynomial-offset family and (3) of Persistence to
the outer pair. The possible error from replacing the new span
by $D'$ tends to zero with $\delta$ by the movement bound and the
Lipschitz error function. Sending $\delta,\epsilon$ to zero gives
the upper estimate in (1). The actual extreme pair at $h+l$ gives
the lower estimate directly by no tie.

For $d=o(\sqrt n)$ use the relative argument of Persistence §4 with
its $h$ there replaced as a **scale** by $d^2$. In detail, after
$l$ take another $r=\lceil\delta d^2\rceil$ ordinary steps.
The same movement bound gives expected span change
$O(\sqrt r(1+\log(1+d/\sqrt r)))$. The expected remaining count
is $O_\delta(1)$ by Window (4) and expected cost $O_\delta(d)$ by
Window (8) as above. The total expected additive numerators from
Persistence (3) in the neighbor sum are $O_\delta(\sqrt d)=o(d)$
by Cauchy–Schwarz. Its leading terms are bounded by the resulting
span times $(1+\eta)2/\sqrt{\pi(n-h-l-r)}$. The lower bound again
uses the pair at $h+l$, with $D'/d\to1$ in second moment.
Let $\delta,\eta$ decrease to zero. This gives (1) in the final
regime of the ratio $d/\sqrt n$.

## 3. A rule observing only a low prefix

Take $x$ uniform in $[2^n,2^{n+1})$ and $h\le(1-\epsilon)n$ for
fixed $\epsilon>0$. Suppose $K=o(n)$. The chooser sees **only**
the low $h$ bits, selects a schedule through division $h$, and
then both arms follow the ordinary dynamics. Use a Boolean mark $f$
of natural mean $p$, invariant above a fixed cutoff. Put
$\alpha=1-\tfrac12\log_2 3$. For either specified direction of a
mark change, in **all three** regimes of §1 the supremum probability
over such rules is
$$
              \boxed{p(1-p)\operatorname{erf}(\sqrt\alpha\, w/\sqrt n)
                              +o(1),}                              \tag{2}
$$
where $w$ is the equivalent for $W$. Here the error is additive.
Taking the extreme with larger absolute grade difference achieves
this estimate. In particular unlimited growth of $w/\sqrt n$
gives limiting probability $p(1-p)$ per direction for this kind
of selection. Seeing the entire input is a genuinely different
optimization.

Condition on the prefix. The remaining $m=n-h$ bits give the two
states in [Arcsine §3](Arcsine.md), with smaller grade $a$ and
difference $g$. Uniformly over the choices we have
$$
      a=h/2+o_{\Pr}(n),\qquad g=o_{\Pr}(n),\qquad
                \log(2+|c-3^g b|)=o_{\Pr}(n).
$$
Indeed the first two follow from §1. For the last use the residual
identity in Arcsine §4 and $\mathbb E M_h\le e^{C K}\sqrt h$
as above. A residual of size $\exp(\eta n)$ on even one arm has
vanishing probability for each $\eta>0$. The offsets divided by
their respective powers of three are bounded by the same geometric
sum argument as there regardless of the number of multiplications.

For $g/\sqrt m$ in a compact set apply Arcsine (6). The same
two-arm comparison gives independent marks when
$g/\sqrt m\to\infty$, $g=o(m)$. We detail the latter extension
to indicate the precise source input. Apply the separate centering
of [Slabs §2][slabs] on the **single common** affine record of
[Arcsine §3](Arcsine.md). The prediction uses $3^a W_0+b$ for
the common input, where $W_0$ is the high word. The residual term
from $c-3^g b$ is exponentially suppressed at each positive cut
as in Arcsine. For the two prospective ranges the total grade
spread is now $g+O(\sqrt m)=o(m)$. The record resolution therefore
changes by $2^{o(m)}$ in the one-strip affine comparison of
[Separated §2][sep], preserving each fixed exponential slack in
the frequency bounds and the floor rounding. Near-order and cost
estimates are used separately in the two $O(\sqrt m)$ ranges.
A tie on a fresh strip has vanishing probability by the maximal
bound. The unequal clock of [Collisions §3][coll] still applies
since the new starting gap is $o(m)$ and its size enters the
occupation estimate only through a logarithm. Thus the pair of
separately centered evaluations has independent Brownian increments
in the limit. Composition and localization use the same two
brackets as in Arcsine. At octave $B=\lfloor\kappa m\rfloor$
the centers of the two crossing clocks differ by
$g\log_2(3)/\alpha=o(m)$, so path tightness allows the same
scaled cut. Use separate bins about the crossing grade centers
as in Slabs §2. The limiting separately centered joint law has
a density, and the angular averages there are uniform over the
origins of the two intervals. This gives independent marks.

By subsequences the conditional change probability for **every**
rule is consequently
$$
   p(1-p)\operatorname{erf}
          \left(\frac{\sqrt\alpha\,g}{\sqrt{n-\alpha h}}\right)
             +o_{L^1}(1).
$$
The error is uniform in the rule, as the entering restrictions
hold simultaneously in probability. Optimize by taking $g=W$.
If $w/\sqrt n$ is bounded we necessarily have $h=o(n)$ here
because $K\to\infty$. If $w/\sqrt n\to\infty$ both arguments
of the error function tend to infinity in probability. This
proves (2) by §1 and subsequences.

For the first regime the choice rule can again be restricted to
at most one violation per division. For the last two, the
velocities and final-division example here allow simultaneous
edits. Nothing in (2) asserts that a particular prescribed
integer has two possible marks.

[slabs]: https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/SLABS.md
[sep]: https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/SEPARATED.md
[coll]: https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/COLLISIONS.md
