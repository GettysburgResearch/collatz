# Intervention windows and exceptional starts

**Explore · PROPOSED.** These are written arguments, with the
probabilistic and arithmetic inputs identified where used. There
is no proof here of ordinary Collatz or of a universal one-edit
bound. The finite calculations below do not certify limit theorems.

## Ordinary first hitting times

[Coefficient](Coefficient.md) proposes polynomial families of
terminating positive integers in every sufficiently large octave
with shortcut stopping time greater than $c\log n$ for any
$c<41.67764765565\ldots$. Logs in this claim are natural.
For example, at $c=41.53$ the proposed count in $[X,2X)$ is at
least $X^{0.0048}$ in each residue class modulo each fixed
modulus. This is a lower bound on selected families.

* [Blocks](Blocks.md) uses a law with constant gap total per
  block. The Fourier proof depends on [Errors](Errors.md) and
  [Packing](Packing.md), adapting [Cheng, Fang, Ma and Zhang](https://arxiv.org/html/2612.33422v1)
  and invoking the Subspace Theorem.
* [OptimalSupply](OptimalSupply.md) uses this law and
  [Returns](Returns.md) for counts from every supplied target.
  Returns provides a separate proof of the needed part of
  [Weaver 128 v1](https://rstation.ai/problems/collatz/papers/128).
  The matching upper
  bound on the optimal odd fraction holds almost surely under
  Haar. Its applicability to a fixed integer such as one is open.
* [Residues](Residues.md) supplies the congruences separately.
  Removing the congruences needs only the elementary lift by
  doubling. Thresholds in these first-hit results are ineffective.
* [Ergodic](Ergodic.md) bounds counts under empirical constraints
  and identifies the conditional entropy of stationary gap
  processes. [Generic](Generic.md) gives matching dimension
  bounds and one nested path of ordinary ancestors attaining
  the limiting ratio.
* [Dichotomy](Dichotomy.md) gives a test for unbounded first-hit
  ratios inside one basin. They are unbounded exactly when a
  slow tail above the typical clock has upper counting exponent
  one. The note keeps infinite times separate.
* [Moderate](Moderate.md) obtains the fast-side first-visit
  exponent and gives the leading quadratic coefficient on the
  slow side. The slow estimate needs bounded first-visit ratios
  for a fixed target. With a moving floor the estimates in §6
  are unconditional under the earlier inverse-count inputs.
* [Profile](Profile.md) obtains the corresponding empirical
  parity frequencies and log heights. §§5–6 include infinite
  times at target one. A positive limiting excess of early odds
  on the slow tail would imply universal logarithmic convergence.
* [Records](Records.md) gives the exact counting exponent
  for large downward parity deviations at any time up to
  first visit, including trajectories that fail to reach one.
  Jointly testing such a deviation and a missed deadline gives
  a second criterion for universal logarithmic convergence.
  Section 6 gives a two-branch rate for lower reference slopes.
  Its fair-bit branch extends beyond one bit length.
* [Curvature](Curvature.md) calculates the fixed-target count
  spectrum on the fast side. It gives the quadratic term at the fair tilt under the
  bounded-time hypothesis, with a different spectrum if that
  hypothesis fails.
* [Information](Information.md) bounds conditional information
  fluctuations for independent additive digits. Its application
  to geometric gaps still needs a variance estimate for the
  block totals. No full-region absolute continuity is asserted.

## Two different questions

The ordinary shortcut is $T(x)=(3^e x+e)/2$ with $e=x\bmod2$.
Time counts divisions. The grade counts all $3x+1$ operations.
At a division whose ordinary output would be $w$, spending a
violation replaces that output by $9w+2$ and adds two to the grade.
The term *label* on a finite tape means both grade and state.
The term *mark* refers to a Boolean property such as eventual
arrival at 5. If two paths merge above a fixed threshold they
agree on a mark invariant there. Distinct finite labels can still
have identical marks.

| Objective | Where to start | Scope |
|---|---|---|
| How much can early edits change? | [Window](Window.md) | All budgets, all fair prefix lengths |
| Can a target be chosen? | [Destinations](Destinations.md) | Three regimes below one bit length |
| When is one edit enough for almost every launch? | [Arrival](Arrival.md), [Resistance](Resistance.md) | A cutoff at $1/\alpha$ divisions per free bit, where $\alpha=1-\tfrac12\log_2 3$ |
| Can repeated sparse edits beat the single-edit threshold? | [Adaptive](Adaptive.md) | All finite adaptive paths, with the stated stopping rule |
| How much does full hindsight gain? | [Optimal](Optimal.md), [Hindsight](Hindsight.md), [Long](Long.md) | Exact proposed probabilities, with different information available |
| How many choices actually survive? | [Choices](Choices.md), [Count](Count.md), [Tail](Tail.md) | Entire one-edit family on a finite tape |

## Fair binary tape

Take the first $n$ bits uniformly and allow at most $K$ violations
through division $h\le n$. Continue ordinarily. Let $P$ be the
probability that some choice still has a different label from the
base at $n$. The existence event uses the entire tape.

* [Window](Window.md) gives $P\asymp\min(1,(\sqrt{hK}+K)/\sqrt n)$.
  It controls the cost of all distinct labels at once.
* [Arcsine §2](Arcsine.md) and [Optimal §§2–3](Optimal.md) give
  two explicit trials attaining both one-edit grade extrema to
  leading order. Their joint limiting gap law gives a Maxwell span.
  [Layers](Layers.md) obtains the multiple-budget analogue using
  reflected Brownian motions. For one violation and $h\to\infty$,
  [Persistence](Persistence.md) gives the relative asymptotic
  $P\sim(2/\pi)(\arcsin\sqrt{h/n}+\sqrt{h(n-h)}/n)$.
  It also gives a formula for any fixed $K$.
* [Brownian](Brownian.md) supplies a many-layer mean estimate.
  [Growing](Growing.md) passes from fixed-dimensional limits to
  $1\ll K\ll h$. The upper and lower grade gains have sharp scale
  $\sqrt{hK}$ with coefficient one. [Scaling](Scaling.md) gives
  the resulting persistence equivalent
  $P\sim\operatorname{erf}(2\sqrt{hK/n})$ in this regime.
* [Choices](Choices.md) treats the **number** of one-edit labels,
  including the base. When $h/n\to b\in(0,1)$ it has limiting law
  $N(b)$. [Count](Count.md) calculates the mean by a three-motion
  collision integral. [Rate](Rate.md) gives concentration and an
  exponent for its generating function near $b=1$.
  [Half](Half.md) calculates the exponent at argument $1/2$.
  [Tail](Tail.md) and [Collapse](Collapse.md) return to the actual
  tape: the expected number besides the base is asymptotic to
  $(3\sqrt3/(2\pi))\log(n/(n-h+1))$ for $h/n\to1$. The probability
  of no difference is $((n-h)/n)^{3/2+o(1)}$ if $n-h\to\infty$ too.

These arguments depend on the scalar pair estimates and clock
proofs pinned in the notes. They do not need angular mixing, a
natural density of visits, or a conjecture about divergent orbits.

## Actual destination marks

Now sample a positive integer uniformly in $[2^n,2^{n+1})$.
These statements are **SOURCE-QUALIFIED** in addition to relying
on the indicated finite-tape arguments. Particularly important
inputs are the long-record comparison and angular averaging of
[PR 248](https://github.com/GettysburgResearch/collatz/pull/248)
and their uses in [PR 252](https://github.com/GettysburgResearch/collatz/pull/252).
The claims about fixed target densities and a counterexample
implying positive failure density use the further renewal input.

* For selection using only the first $h$ bits, see
  [Arcsine §§3–5](Arcsine.md), [Optimal §4](Optimal.md),
  [Layers §4](Layers.md) and [Scaling §3](Scaling.md).
* For unrestricted hindsight and one edit by division $Hn$,
  [Hindsight](Hindsight.md) and [Long](Long.md) give a limiting
  probability $1-(1-p)\mathbb E(1-p)^{N(\alpha H)-1}$ of being
  able to reach a target of ordinary visit density $p$ for
  $0<H<1/\alpha$. The independent colors in this expression arise
  from angular averaging at an earlier octave. The actual labels
  on a finite binary tape have no presumed independent marks.
  [Rate §1](Rate.md) describes the decay of the limiting resistance
  as $H$ subsequently tends to $1/\alpha$. Its order of limits
  matters.
* [Arrival](Arrival.md) uses the amplification in
  [PR 264](https://github.com/GettysburgResearch/collatz/pull/264)
  for moving floors and rare sites. [Adaptive](Adaptive.md) treats
  convergent and divergent site schedules. Its §5 and Arcsine §5
  give tests for ordinary Collatz under the named inputs. The
  required vanishing or coverage is still open.

## Ordinary escape without a density hypothesis

* [Rivals](Rivals.md) compares an actual escaping trajectory with
  the permanent score winners at equal shortcut times. On every
  tail at least a third of the winners’ normalized gain comes from
  odd launches no larger than the corresponding actual launch.
  Replacing that actual path by successive class minima gives a
  different alternative involving equal-count mergers.
* [Coincidence](Coincidence.md) improves the sufficient lower speed
  in [PR 252, Contact](https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/CONTACT.md)
  from $0.0566416\ldots$ to $0.0363216\ldots$ bits per shortcut
  for the least unit launch and the permanent optimum to coincide
  at positive lower density. The threshold concerns the least unit
  launches in the successive classes. No such speed bound is known.
* [Both](Both.md) imposes the same speed threshold and obtains
  simultaneous integer and score minima on **both** clocks, at
  equal shortcut time and at equal odd depth. It uses the extra
  restrictions that a negative launch stays negative and a smaller
  odd-phase launch can be pulled back along two odd steps.

## Counting launches on a hypothetical escape

[Lags](Lags.md) extends the proposed [PR 248, Fourier (20)](https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/strike/FOURIER.md)
from small speeds to the full possible range and to simultaneous
clock constraints. Write $\lambda$ for the lower growth in bits
per odd phase of the least odd unit there. With
$\gamma=\log_2 3$, $\sigma=\gamma-\lambda$ and $s$ solving
$2^{\sigma s}=3(2^s-1)$, the proposed upper counting exponents are
$s$ at fixed odd phase and $s\sigma/\gamma$ at fixed shortcut
index. The matching limsup bounds use different inputs.

* [Cone](Cone.md) proves the uniform inverse estimate used in
  the upper bound, using the trit argument from PR 248.
* [Supply](Supply.md) proves the needed absolute continuity by
  a carry entropy estimate. The lower word counts additionally
  use the supplied-state theorem of Weaver 127 v1.
* If the fixed odd-phase exponent is below $0.8983392\ldots$,
  the speed hypothesis in Both follows. An exponent of one is
  possible in the formula and does not imply positive density.

## Checks and points for review

Run the following commands in this directory. They use only Python's
standard library and write no output files.

~~~sh
python -B check_window.py
python -B check_adaptive.py
python -B check_layers.py
python -B check_count.py
python -B check_half.py
python -B check_rivals.py
python -B check_lags.py
python -B check_blocks.py
python -B check_residues.py
python -B check_profile.py
~~~

The first compares raw paths, packed labels and affine lifts. The
second checks the live-tree representation. The third replays
the multilevel comparisons and their reflection inequalities under
both per-division caps. The fourth checks the closed mean against
a numerical quadrature of the unsimplified collision density.
The fifth checks the finite lattice color identity by exact fractions.
The sixth checks finite inverse trees and the 17-step scalar comparison.
The seventh checks inverse gap words, trit laws and truncated heights.
The next two check finite Fourier paths, legal source windows,
the coefficient intervals and the congruence construction.
The last checks forward cuts, clipped gap weights, path reversal
and the tail-rate identities.

Priority review points are simultaneous order and movement in
[Layers §3](Layers.md), the uniform block estimate in
[Growing §§2–4](Growing.md), the rare-event estimates in
[Tail §§3–4](Tail.md), and the substitution of actual selected
states by fixed prospective starts in [Long §§2–4](Long.md).
No fixed-size tape check certifies those uniform estimates.
