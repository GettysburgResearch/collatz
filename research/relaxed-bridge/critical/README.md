# What survives when the relaxed moves are removed?

**Explore · PROPOSED, source-qualified.** This is the ordinary
Collatz follow-up to the [relaxed path packet](../README.md)
on [PR 265](https://github.com/GettysburgResearch/collatz/pull/265).
The positive-integer conjecture is **open**. Results below are
written arguments, with separate finite replays and no new Lean
coverage. Each note specifies its inputs. Conclusions relying
on earlier proposals require those results as well.

## 1. Three questions to read first

### How early can extra moves matter?

The [relaxed result](../Bridge.md) lets the player choose
$3x+1$ even at an even argument. Count such choices as edits.
Measure time in divisions. Ordinary motion then has the map
$T(x)=x/2$ for even $x$, $(3x+1)/2$ otherwise. An edited
slot with $r$ violations is $E^r(Tx)$ for $E(z)=9z+2$.

Let a schedule spend $k$ edits with last edit at slot $d$.
For a uniformly random low $n$-bit word, the probability
that **any** schedule with $k(d+k)\le B$ still differs from
ordinary motion in state or multiplication count at date $n$
is of order
$$
                      \min(1,\sqrt{B/n}),\qquad B\ge2.
$$
[Edits §4](Edits.md) takes the union over all choices of
both parameters. [Window](../exceptions/Window.md) handled
a common rectangular budget. The proof combines arriving
families of paths before estimating their final merger cost.

For almost every real $u\in[1,2)$ take the $m$ nested starts
$\lfloor 2^s u\rfloor$ for $m\le s<2m$. Even choosing all
schedules with full hindsight, with maximum product
$o(m/\log\log m)$, leaves all but $o(m)$ paths identical to
ordinary motion after the first $m/2$ slots, rounded down.
Thus if even one ordinary start fails, a positive fraction
of these starts admit **no repair** in that budget. Large
or late interventions are outside this conclusion.

### Can one finite experiment separate cycles and escape?

Observe the $m$ outputs of that same nested sample at date
$10m$, forming a histogram $\pi_m$ of exact integers. Let
$e$ be the natural density of starts that escape, meaning they
never repeat. For almost every $u$, [Speeds §§1,5](Speeds.md)
gives
$$
  \frac{H_2(\pi_m)}{\log_2 m}\to e,\qquad
  \sum_z\pi_m(z)^2\to L,\qquad
  L\le(1-e)^2/2 .
$$
Here $H_2$ denotes Shannon entropy in bits. An escaping
trajectory exists exactly when $e>0$. A nontrivial cycle
exists exactly when the inequality is strict, even in the
presence of escape. Neither limit has been evaluated.
[Output](Output.md) gives the full transition for a uniform
integer octave instead, with late entropy coefficient $e/2$.

The [replay](experiment.py) illustrates why these are
asymptotic statements. With seed 29 and $m=64$, four of
the 64 starts are still outside the two-cycle at date 640.
All four reach it by date 1200. No estimate on the unknown
limiting masses follows from these data.

### Where would a proof of ordinary convergence have to improve?

For example, the single scalar
$$
          B_n=\sum_{x=1}^{2^n} (2(T^n x\bmod2)-1)/x
$$
would suffice. [Parity](Parity.md) shows that
$\liminf B_n/n=0$ is equivalent to ordinary convergence,
and even boundedness along a subsequence forces all
first times to be $o(x)$ as $x\to\infty$.
[Centering](erase/Centering.md) compares $1+|B_n|$ to
one plus the **sum** through octave $n$ of the probabilities
of exceeding five steps per input bit. No successful-visit
conditioning is used there.

The main missing estimate is **sublinear growth of this
signed sum, at least along a subsequence**. Equidistribution
over a complete parity period only controls the far tail.
The remaining contribution in Parity (6) consists of
odd-heavy stretches with a common sign up to bounded error.
If $x$ were the least failure, it would be odd. The unit
$Tx\le2x$ would fail too. Follow its decreasing strict
records above 2 to a failing terminal $y\in[x,2x]$.
By [PR 251, Flux §§1–2][flux] that one terminal alone
would imply $1-p\gg1/x$, where $p$ is the success density.
In contrast the total terminal tail estimate there only
gives $1-p\ll x^{h_2(11/20)-1}(1+\log x)^{-3/2}$, with
$h_2$ binary entropy. Those bounds are compatible. The
observations do not contradict a least failure.

## 2. Proof map

| Topic | Notes | Review boundary |
|---|---|---|
| Transport of an ordinary population | [Mean](Mean.md), [Flux](Flux.md), [Arc](Arc.md), [Profile](Profile.md) | The split in Profile has bounded absolute error in total variation. Arc separates sublinear, linear and quadratic energy growth on each open arc. Both use earlier trit estimates. |
| Nested samples and edits | [Prefixes](Prefixes.md), [Hits](Hits.md), [empirical labels](erase/Prefixes.md), [clocks](erase/PrefixClocks.md), [Speeds](Speeds.md), [Edits](Edits.md) | The simultaneous clock proof needs the angular estimates of PR 248. A fixed prescribed expansion need not be typical. |
| Rare sets | [Sparse](Sparse.md) | The square-root quota criterion concerns all sets obeying given quotas, not a necessary condition for an individual set. |
| Joint real and ternary digits | [Maxwell](Maxwell.md), [Information](Information.md), [Right](Right.md) | At arbitrary relative precisions, doubling both adds half a bit of mutual information asymptotically. The generic cell law alone says nothing about a chosen integer. |
| Exact integer target | [Support](Support.md), [Dates](Dates.md), [Envelope](Envelope.md), [Exceptional](Exceptional.md), [Excess](erase/Excess.md) | PR 252's witness-weighted Maxwell law extends to every date. Counting distinct gaps instead leaves exactly the possible excess from a finite union of late intervals. The proof needs the single-class progression estimate of PR 225. |
| Selected starts, first visits, clock moments | [Ordinary proof guide](erase/README.md) | The arithmetic construction selects starts in a residue class. The repeated-block experiment detects failures by counting successes at late dates. Neither determines the fate of an arbitrary start. |
| Critical inverse counts | [Inverse proof guide](supply/README.md) | The critical entropy, derivative martingale and ladder-block statements concern specific sampling laws. The sign of the derivative limit is open. |

[flux]: https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/records/FLUX.md

## 3. Replay

Run from this directory with Python 3.10 or later.

~~~sh
python3 -B review.py
python3 -B experiment.py 64 --time 640 --speed 0 1
python3 -B experiment.py 64 --time 1200 --speed 0 1
~~~

The [runner](review.py) executes 21 bounded Python checks,
including [raw edits](check_edits.py), [record splits](check_records.py),
[overlaps and ranks](check_cells.py) and [the two observations](check_experiment.py).
These check finite identities and examples. They cannot verify
asymptotic estimates or any of the analytic inputs. The older
34-check replay and two separate Lean procedures are documented
in the [parent guide](../README.md).
