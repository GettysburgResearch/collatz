# Forward orbits and high Fourier moments

These are **proposed** research arguments. The finite statements
in the Lean files have been checked separately. No universal
descent theorem is claimed.

## Pointwise statements

- [SAMPLES](SAMPLES.md) proves that every fixed positive
  trajectory has at least a constant times the square of the
  logarithm in even shortcut steps. The elementary proof counts
  simultaneous approximations and propagates one short integer
  relation. [EvenSquare.lean](EvenSquare.lean) verifies the bound
  for ordinary parities, with its full build in
  [SAMPLES §5](SAMPLES.md#5-verified-lean-statement).

- [NET](NET.md) obstructs concentration of the even dates
  in a narrow arc modulo any real period between
  \(512(k+\log N)\) and \(2^{-20}N\) for k such dates in
  a single late interval. Sums of \(O(\log^2 N)\) differences
  of those dates approximate every point of \([-N,N]\) to
  \(O(k+\log N)\). For nearest powers of \(3/2\) the accuracy
  is \(O(\log N)\).

- [WEIGHT](WEIGHT.md) deals with the odd-step valuations
  \(1+u_i\). The sum of their logarithms is bounded below by
  a constant times \((\log n)^2\), with a complete formal proof
  in [Weight.lean](Weight.lean). If all valuations up to n are
  at most \(n^{1-\delta}\) for fixed \(\delta>0\), the number
  of interrupted odd steps also satisfies this lower bound,
  with a constant depending on \(\delta\).

- [ENDPOINT](ENDPOINT.md) controls the sum of distances of
  \((2/3)^s(1+T^N(x))\) from integers using the locations of
  even departures on the actual trajectory. This gives a lower
  bound for the Fourier transform of a fixed biased Bernoulli
  convolution at that endpoint. [LOG_DECAY](LOG_DECAY.md)
  gives a uniform upper bound that beats every inverse power
  of the logarithm for this real convolution. A power upper bound
  there remains open.
- [LOCAL](LOCAL.md) improves a polynomial obstruction for
  exponentially growing trajectories. If the corrected height is
  algebraic of degree d, then \(r_n/n^{1/(d+2)}\to\infty\) for
  the number of even departures through n odd steps. Removing
  the algebraicity hypothesis is open. See also the independent
  unconditional bound for the number of interrupted runs
  in [SPANS](../section/SPANS.md).

## Positive entropy and arithmetic

- [CORRECTION](CORRECTION.md) computes the entropy dimension
  of the real correction for ergodic parity tapes of positive
  entropy h and positive drift \(d=p\log3-\log2\).
  It equals \(\min(1,h/d)\) even under arbitrary dependence.
  The known past can be included in the conditioning.
- [RAJCHMAN](RAJCHMAN.md) proves real Fourier decay of that
  law for every \(h,d>0\), including the range \(h<d\).
  [RECURRENT_SCALE](RECURRENT_SCALE.md) gives the passage from
  full entropy dimension of a signed sum to decay at every high
  frequency. [PREDICTION](PREDICTION.md) determines the threshold
  \(\log|t|/d\) for predicting the phase at frequency t from
  the next parity bits and the whole past.
- Suppose the parity frequencies of one actual trajectory
  converge to such an ergodic law. For an integer multiplier a
  tending to infinity after the limit over dates,
  [RAJCHMAN §8](RAJCHMAN.md#8-ordinary-integer-multipliers) gives
  equidistribution of its multiplied corrected heights at
  every fixed modulus. Therefore the upper fraction of dates
  admitting a start of exactly that height with bounded
  displacement tends to zero. [THIN_WIDTH](THIN_WIDTH.md)
  allows a positive power of a in place of the fixed bound
  when the entropy dimension is sufficiently large. Neither
  conclusion proves the assumed parity law for any integer.
- [TRIT_TAILS](TRIT_TAILS.md) and [SHIFTS](SHIFTS.md) give
  alternative arguments under additional hypotheses for
  powers of three.
- [ALTERNATING](ALTERNATING.md) shows that a stationary
  ergodic ternary digit law with positive entropy forces
  full dyadic entropy dimension of the carry obtained by
  multiplying by three. Thus for any fixed base-three normal
  real H, only a zero-density set of grades k can give a
  corrected height \(3^kH\) with bounded displacement.
- [AUXILIARY](AUXILIARY.md) shows that every positive-entropy
  ergodic parity limit of an ordinary shortcut trajectory
  has full entropy dimension at arbitrary moduli prime to
  six. Under an erasure condition the residue law given the
  entire tape is translation invariant above a fixed finite
  modulus. For iid parity it is independent Haar.

## Exact counts

- [GRADES](GRADES.md) gives a binomial local limit for
  first arrivals at a fixed odd unit target, resolved by both
  time and number of odd departures. It also gives an analogous
  signed array on each nonrepeating component. It uses the
  marked trit comparison and a separate input for positivity.
- [MINIMA](MINIMA.md) determines the limsup exponential rate
  of the number of starts in a synchronized row by the lower
  growth rate of the minimum heights in later rows. This uses
  the entropy bounds in PR 231. The finite rank and diameter
  statements are verified in [Minimum.lean](Minimum.lean).
- [WIDTH](WIDTH.md) gives the exponential count in windows of
  displacement from a synchronized height, for the range of
  inverse frequencies from zero through one half. It also
  describes the empirical parity on paths attaining the
  overall exponent, under the entropy inputs indicated there.
- [TRANSFER](TRANSFER.md) proves that each fixed synchronized
  row contains only finitely many of the translates
  \(3^h(z+1)-1\) of a fixed integer z. It gives an exact
  transfer rule on regular intervals and the pairing of
  successive translates. See [Transfer.lean](Transfer.lean).
- [TWO_LISTS](TWO_LISTS.md) gives a lower bound uniform over
  targets for actual arrivals at every central grade with
  bias \(h(p)>2p\log3\). In particular, for each nonrepeating
  orbit there would be at least \(H^{0.35416}\) starts of
  each sufficiently large corrected height \(H=\xi(x)3^k\)
  which eventually meet it at the **same time**.
- [OVERSHOOT](OVERSHOOT.md) gives mixing in total variation
  through a positive power of extra trits when
  \(h(p)>p\log3\). Both TWO_LISTS and OVERSHOOT
  are conditional on the indicated arguments of PR 231.
  This total variation result alone gives no pointwise floor.

## Probabilistic statements

The [two laws](PRESSURE.md) are the dyadic shortcut starting
residue with sign reversed and its ternary counterpart in reverse
time. The common bias p is the one-bit probability of an odd
departure. Put \(\alpha=\log_3 2\). The number n below is the
exponent of the order of a character. All moment bounds require
a sufficiently large fixed real power r depending on p.

| Regime | Result for the sum of r-th powers of the moduli at order \(d^n\) |
|---|---|
| All \(0<p<1\) | [ALL](ALL.md) gives \(O(n^{-c r})\) without a Subspace Theorem. [CLOCK](CLOCK.md) gives \(O_r(n^{-(r-1)/2})\). |
| \(d=2,\ p>\alpha\) or \(d=3,\ p<\alpha\) | [SUM](SUM.md) beats every inverse power of n for a single fixed r. |
| \(d=2,\ p<\alpha,\ p\ne1/2\) or \(d=3,\ p>\alpha\) | [RESONANCE](RESONANCE.md) gives a matching lower bound. [PEAKS](PEAKS.md) gives the exact limiting constant after multiplication by \(n^{(r-1)/2}\). |
| \(p=\alpha\) | [CRITICAL](CRITICAL.md) gives an individual bound \(n^{-1+o(1)}\), hence \(n^{-r+O_p(1)}\) for the moment. |
| \(d=2,\ p=1/2\) | Every nontrivial coefficient is zero by the parity-word bijection. |

For sufficiently many independent copies with arbitrary unit
multipliers, these imply a continuous density and uniform relative
error from Haar measure exponentially small in the number of
copies, even at individual residues of arbitrarily large depth.
There is no established transfer of these estimates to the
specified residue of a single ordinary trajectory.

### Dependencies

1. [CARRY](CARRY.md) obtains a strict gain on **exact** rational
   four-word sums under a finite drift test. [PRESSURE](PRESSURE.md)
   relates exact rational energies at a common grade to the
   exponential rate of the congruence energies. [HIGH](HIGH.md)
   proves a strict saving at exact targets with many independent
   arms under real contraction. These are separate from the
   summability arguments.
2. [SPARSE](SPARSE.md) supplies the arithmetic input to
   [SUM](SUM.md). [MASK](MASK.md) supplies the mixed-pair
   occupation argument for [ALL](ALL.md).
3. [BRIDGE](BRIDGE.md) modifies the estimates in ALL and MASK
   after conditioning on total clock time. It uses the arithmetic
   separation in [SEPARATION](SEPARATION.md).
4. [REAL](REAL.md) uses the arithmetic lemma of SEPARATION for a
   real Fourier bound. RESONANCE uses REAL and SUM to control
   the tails of a line sum over solenoid characters.
5. [CLOCK](CLOCK.md) uses the quantitative version of SEPARATION
   and BRIDGE. [REVERSE](REVERSE.md) uses SEPARATION with the
   prime roles exchanged. [CRITICAL](CRITICAL.md) combines
   REVERSE with the centered clock walk, BRIDGE and CLOCK.
6. [PEAKS](PEAKS.md) uses CLOCK, the bridge gap test and RESONANCE
   to localize the large frequencies and sum their limiting profile.

### Checks

In addition to the five-file build in [SAMPLES §5](SAMPLES.md#5-verified-lean-statement)
with [Weight.lean](Weight.lean) and [Rectangle.lean](Rectangle.lean),
then [Minimum.lean](Minimum.lean),
from this directory run **lean -DwarningAsError=true** on
[Endpoint.lean](Endpoint.lean), [Forced.lean](Forced.lean), [Reverse.lean](Reverse.lean),
[Transfer.lean](Transfer.lean),
[Alternating.lean](Alternating.lean) and [ThinWidth.lean](ThinWidth.lean)
separately, with Lean 4.36.0 and the imports indicated there.
Use **python -B** on each check script. The arithmetic checks
concern finite identities and bounds only.

| Check | Scope |
|---|---|
| [check_endpoint.py](check_endpoint.py) | Shifted endpoint identity and integer exceptions |
| [check_carry.py](check_carry.py) | Four-arm drift certificates at block lengths 1 and 5 |
| [check_sum.py](check_sum.py) | Paired lifts, masks and first disagreements |
| [check_forced.py](check_forced.py) | Reverse lifts and forced-gap congruences |
| [check_resonance.py](check_resonance.py) | Rational reversal and phase identity, with floating samples of the local limit |
| [check_reverse.py](check_reverse.py) | Terminal jumps to small phases and congruences at reverse cuts |
| [check_grades.py](check_grades.py) | First-hit source, exact arrivals, split lists and primitive extra-trit lifts |
| [check_transfer.py](check_transfer.py) | Rational transfer, pairing and the small fall counts |
| [check_alternating.py](check_alternating.py) | Prefix bijection at fixed counts, signed compositions, real ends and alternating paths |
