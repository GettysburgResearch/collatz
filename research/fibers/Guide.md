# Multiplicity, decoding and ordinary mergers

**Explore · PROPOSED.** Continuation of [PR 266 at the base revision][base].
Written mathematical arguments, with source-qualified steps and
finite replays. Neither escape nor nontrivial cycles are ruled out.

Use the ordinary shortcut $T(x)=(3^e x+e)/2$ with $e=x\bmod2$.
The number of odd departures in $m$ dates is the grade $Q_m$.
A parity word determines a residue $r<2^m$ and an affine map
$$
                 T^m(2^m B+r)=3^{Q_m}B+z .
$$
Its **multiplicity** $M_m$ counts all words with this same
grade and constant. Three different experiments matter.

| Experiment | Main result | Limitation |
| --- | --- | --- |
| Ordinary launches, grade prescribed in a box | [Coalescence](Coalescence.md) and [Profile](Profile.md) count identical grade and endpoint pairs at later times | Exponentially rare inputs can remain isolated |
| Random chronological parities | [Threshold](Threshold.md) gives the sharp critical power moment, [Drift][drift] and [Tree][tree] cross into negative drift | A prescribed positive seed need not sample this law |
| A random backward address | [Guesswork](Guesswork.md) identifies the rank including all ties with a fiber size and [Returns](Returns.md) classifies persistent affine overlap | The single-address and uniform positive-orbit questions remain open |

Two thresholds are different. In bits, write $\gamma=\log_2 3$,
$\nu=1-\gamma/2$, and let $H_2$ be binary entropy.

* $\tau=0.6090897679\ldots$ solves $H_2(\tau)=\gamma\tau$
  in the interior. This is the change in the entropy ceiling.
* $\alpha=0.6309297535\ldots=1/\gamma$ is zero mean log drift.
  The elementary estimates across $\alpha$ give an open interval,
  with no numerical lower endpoint asserted.

## 1. Results on ordinary inputs

Start in **any** translated dyadic box
$B2^m\le X<(B+1)2^m$ with $B$ a nonnegative integer. Fix the
parities outside a consecutive interval of length proportional
to $m$ and fix the number of ones inside, with proportion in
a compact subinterval of $(0,1)$. Write $N$ for the number of
such inputs and $K$ for the common total grade. At date
$$
                    m+\lfloor\gamma K/\nu\rfloor
$$
a fraction tending to one have $N2^{-o(m)}$
partners of the same grade at both dates with **the identical
final state**. More precisely for each fixed $\epsilon>0$,
the lower bound is $N2^{-\epsilon m}$ with a fixed exponential
exception rate depending on the accuracy. One can take $B$
arbitrarily large since the proof cancels the common high
part after separating by final grade. See [Coalescence](Coalescence.md).

For the full interval, $K/m\to p\le\tau$ with $p>0$,
[Profile](Profile.md) gives the log number of such partners
at **every** intermediate date $m+t$ in bits,
$$
              \log_2 N-\gamma K+\nu t+o(m).
$$
For $K=\lceil\alpha m\rceil$ the missing quantity instead is
the size of an ordinary leading-bit cell inside the given
grade. At this grade we can restrict to words whose multiplier
remains above one through $m$. Initially, at date $m$,
even their unrestricted multiplicity has bounded mean.
At the specified later date a fraction tending to one have
$2^{(H_2(\alpha)+o(1))m}$ partners surviving through $m$.
The first bound uses the ballot comparison, the second uses
the entropy argument. An entire merged class could go on
to miss 1 together.

The entropy input runs from [Windows][win] through [Later][later]
and [Erasure][erase] to [Height][height]. See the
[ordinary escape guide][eg] for the exact dependencies including
the finite-place Subspace Theorem, restrictions on conditional
entropy, and trit component analysis. [Return][return] constructs
an exact repetition showing the danger of treating a sublinear
erasure as if it occupied a fixed fraction of the clock.

[Progressions](Progressions.md) takes a different route directly
on **every** sufficiently high segment of an odd orbit. A common
time step separates short relations among binary mantissas
even allowing polynomially high, bounded-degree algebraic
coefficients chosen after seeing the path. Among $N$ consecutive
distinct odd states, one step works on all but $O(\sqrt N)$
windows of a suitable power length. This uses [Lags](Lags.md),
which projects a counting estimate onto exponents, with the
external approximation and positive-minimum inputs cited there.
The allowable window can be much shorter than a cycle.

## 2. Multiplicity and reverse search

1. [Pressure](Pressure.md) computes the log moments, the maximum
   and the upper tail at each fixed grade fraction for every odd
   multiplier $a\ge3$. Its common tangent uses low grade first,
   hence does not prove sharpness under a prefix survival barrier.
   It uses the proposed Rényi argument in [Composite][composite]
   and records prior results on multiplicity, including
   [Silva §8][silva].
2. [Zero drift](ZeroDrift.md) and [Restart](Restart.md) control
   new collisions by testing the change in the displacement
   during long shared stretches. [Positive][positive] uses both
   orientations to obtain positive moments. [Threshold](Threshold.md)
   combines the dyadic argument with the pressure at the critical
   moment. Its lower bound uses an elementary first crossing.
3. [Drift][drift] accounts for long runs even at unequal grades.
   At each of a sequence of shrinking scales a local comparison
   recovers the affine discrepancy. [Tree][tree] then decodes a
   word from the places where this fails. The resulting positive
   power moment and last-change tail hold even at some fixed
   biases below $\alpha$. [Continuity][cont] proves continuity
   of the moment threshold at $\alpha$ and smoothness of the
   moments below threshold. [Bridge][bridge] gives all-order
   expansions at prescribed grades. [Sparse][sparse] and
   [Rates][rates] use additional arithmetic estimates for
   stronger exponents.
4. [Guesswork](Guesswork.md) uses an exact identity. Order
   histories of $h$ gaps given their $h$ trits by posterior
   probability. Padding a shorter candidate at the inner end
   with zeros gives a sibling of the true chronological word.
   This identifies the rank inclusive of ties with $M_n$ at
   the physical clock $n$. At bias $\alpha$, the limiting ranks
   have tail $z^{-\beta+o(1)}$ for
   $\beta=0.1234383446\ldots$, but the mean number of guesses at
   depth $h$ grows as $(1.3652303186\ldots)^{h+o(h)}$.
   On one actual infinite gap tape, the maximum rank at
   depths in $[h,2h)$ is almost surely $h^{1/\beta+o(1)}$.
   Reversing the gap order at each depth preserves individual
   rank laws, not their joint law.

## 3. Which transformations preserve common mass?

Use $Z=\sum_{j\ge1}3^{j-1}2^{-g_1-\cdots-g_j}$ on the
3-adic integers for independent positive geometric gaps of
bias $p$. Overlap means the mass of the greatest common
submeasure.

* For $p>\tau$, [Moving](Moving.md) tests arbitrary slopes at
  each precision and [Nonlinear](Nonlinear.md) extends the test
  to moving bounded-degree polynomials. At the best offset,
  subexponential overlap requires and suffices that the
  nonconstant part be $3^r2^d X$ coefficientwise through
  $h-o(h)$ trits, $r+|d|=o(h)$ with $r\ge0$. A fixed nonlinear
  irreducible plane curve costs exponentially even under both
  translations and arbitrary dependence of the tapes with
  dominated marginals. [Offsets](Offsets.md) gives the
  deterministic sparse-pair criterion for a prescribed offset.
* Near $\alpha$, [Recovery](Recovery.md) gives a bounded limit
  for the entropy loss of all $h$ gaps given $h$ trits. The
  probability of failing to recover the first $h-r$ gaps
  is at most $Ce^{-c\log^2 r}$. Its simultaneous affine estimate
  uses only equal **bit** windows inside two independent-law
  marginals, with no padding loss at unequal clocks.
  [Returns](Returns.md) uses this in place of a positive real
  drift assumption. Persistent common mass of moving affine
  isometries is equivalent to agreement with a bounded binary
  prefix replacement through $h-O(1)$ trits. The finite list
  step in its proof needs only the bounded conditional entropy.

## 4. Cycles and surviving ambiguities

[Pair trace][pair], [Gaussian trace][gauss] and [Spectral][spec]
treat paired trit sums modulo the full closing denominator on
bounded-ratio calendars. In particular two independent trit
words give order-uniform point masses at every residue under
the stated pinning assumptions. A **single** word in the
exceptional closing class remains an obstruction.
[Residue][res] bounds the number of possible odd starts for
a prescribed residue itinerary by $M^{.4999}$ in a subpower
strip, with moduli $2,5,10$ excluded.

[Follower](Follower.md) and [Strict](Strict.md) extend the
strict inverse count through $.50665$ under the cited inputs.
[Packets][pack] gives necessary conditions for equality in a
related inverse bound. [Cascade][cascade] exhibits a multiscale
mask that survives the deterministic partition tests. The
trit sumset constraint still requires arithmetic information.

## 5. Three tempting shortcuts that fail

**Sparsity without the actual coefficients.** Compare
[Padé][pade] and [Deformation][deform]. Sparse positive terms
of individually subexponential height can already give
divisibility at the full depth. Fix $x>0$, take $N=m^2$ and
$Y_0=x+1$. Choose $1\le c_j\le2^m$ with $c_j\equiv-Y_j\bmod2^m$,
and put $Y_{j+1}=3^m(Y_j+c_j)/2^m$. All these are positive
integers. Then
$$
        x+1+\sum_{j=0}^{m-1}c_j(2/3)^{jm}
                   =(2/3)^N Y_m .
$$
This already uses only $O(\sqrt N)$ terms with log heights
$O(\sqrt N)$. A sparse-polynomial exclusion needs structure
such as the actual powers of three in the orbit coefficients.

**Shannon information on its own.** Replacing a law $\mu_L$
on $L$ trits by $(1-1/L)\mu_L+U_L/L$ with $U_L$ uniform
changes entropy by $O(1)$ and success probabilities by at
most $1/L$. Yet the divergence from $U_L$ to that mixture is
at most $\log L$. A list catching mass tending to one does
not by itself give exponential control of exceptional mass.
The local mismatch test in Drift is a separate input.

**Fixed sparse relations versus a whole orbit.** Progressions
permits each fixed number $R$ of terms. Its precision and
height exponents can deteriorate with $R$. A moment estimate
requiring $R\log H$ comparable with the bit length of the
minimum cannot freely increase $R$ after fixing a window.
Nor can one discard formal cancellations between monomials
with equal sums of dates.

For an explicit measure of the remaining single-orbit gap,
see [Individual][ind]. Along a hypothetical escape the
multiplicity itself stabilizes. Along a successful trajectory
it eventually grows exponentially. An iid stabilization
theorem therefore does not supply the growth needed on any
one prescribed positive seed.

## 6. Replays

Run the standard validator and its regression option from
the repository root. The following checkers are additional
standalone finite tests.

* [Guesswork](check_guesswork.py), [offsets](check_offsets.py),
  [progressions](check_progressions.py), [strict constants](check_strict.py)
  and [fiber identities](../cycle-obstruction/check_fibers.py).
* [Pair trace](../cycle-obstruction/check_pair_trace.py) and
  [residues](../cycle-obstruction/check_residue.py).
* The seven checks in the [escape guide][eg], including
  [coalescence](../escape-obstruction/check_coalescence.py).

None of these programs certifies a limiting argument or an
external theorem. The new notes here are written proofs for
review. They have not been formalized in Lean.

[base]: https://github.com/GettysburgResearch/collatz/tree/6b9e38d5092406737c7c5af83363c7b00fed3756
[silva]: https://hexagonmath.org/pdf/2612.10637v1
[composite]: ../adversarial/Composite.md
[ind]: ../adversarial/Individual.md
[eg]: ../escape-obstruction/README.md
[win]: ../escape-obstruction/Windows.md
[later]: ../escape-obstruction/Later.md
[erase]: ../escape-obstruction/Erasure.md
[height]: ../escape-obstruction/Height.md
[return]: ../escape-obstruction/Return.md
[cascade]: ../escape-obstruction/Cascade.md
[drift]: ../cycle-obstruction/Drift.md
[positive]: ../cycle-obstruction/Positive.md
[tree]: ../cycle-obstruction/Tree.md
[cont]: ../cycle-obstruction/Continuity.md
[bridge]: ../cycle-obstruction/Bridge.md
[sparse]: ../cycle-obstruction/Sparse.md
[rates]: ../cycle-obstruction/Rates.md
[pair]: ../cycle-obstruction/PairTrace.md
[gauss]: ../cycle-obstruction/GaussianTrace.md
[spec]: ../cycle-obstruction/Spectral.md
[res]: ../cycle-obstruction/Residue.md
[pack]: ../cycle-obstruction/Packets.md
[pade]: https://github.com/GettysburgResearch/collatz/blob/64c466af114788e4eee1691fd1bf4ca2a9862bb5/research/dec12_integral_orbits/tensor/PADE.md
[deform]: https://github.com/GettysburgResearch/collatz/blob/18e838f522013f6db986e6c15c8fb677d8e88745/research/dec12_integral_orbits/tensor/DEFORMATION.md
