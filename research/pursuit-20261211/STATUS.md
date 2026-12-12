# Review guide for the December 11–12 passes

**Collatz remains open.** We have neither a proof nor a counterexample. The [index](README.md) records the investigations, including weaker bounds superseded below. The entry and return section gives a formally checked result about every ordinary positive integer. Other sections distinguish proposed arguments from formally checked steps. The Lean files associated with those notes verify particular steps. No priority claim is intended.

## Entry and return above powers of two

Use the shortcut map \(T\) and count steps with an odd input. From every positive start an odd state in \([2^k,(65/64)2^k)\) occurs within **167** such steps. On an orbit missing 1, **52** suffice starting anywhere. See [the two-sided minimum argument](arithmetic/SHORT_BAND.md) and [its Lean proof](arithmetic/ShortBand.lean).

On that hypothetical orbit one can then choose a return after **41 or 53** odd departures. The [return proof](descent/Direct63Return.lean) records the change in k exactly. If a is the total number of shortcut steps, the change is \(65-a\) or \(84-a\), respectively. The choices depend on the actual trajectory. To use `Direct63.convergence_of_drops`, prove that a finite string of these returns from each section point has negative total change or encounters the checked low range. **This premise remains open.** Small gaps between visits alone do not imply a drop.

Run `python3 research/pursuit-20261211/replay.py` from the repository root with Lean 4.36.0 on PATH to replay all the Lean files, including the finite check below 2048.

## Second eight-hour pass

* **Recovering all clocks.** [Rotated clocks](measure/ROTATED_CLOCKS.md)
  proposes a rational table test for convergence. A single missed
  start forces a continuum of weak limit points. Equation (7)
  gives the open upper bound at fixed trit precision.
  [Lean](measure/RotatedClocks.lean) verifies the individual
  phase and integer lift arguments. The proposed separation of
  distinct mixtures uses [all ternary slopes](measure/TERNARY_RIGIDITY.md),
  [rational slopes](measure/AFFINE_CUTS.md), and at the zero-drift
  endpoint [critical records](measure/CRITICAL_RECORDS.md). These
  notes contain written probability arguments with specific
  algebraic identities checked in Lean.
* **Fixed real gaps.** [The positive side](weights/PHYSICAL.md)
  uses gaps in the support of the basin of 1 to detect either
  kind of exception by a nonnegative rational sum. Its limiting
  measure is proposed in writing. The lap obstruction is checked
  [in Lean](weights/Weights12Physical.lean).
* **Integer tests for inverse comparisons.** [The least ten
  ancestors](orbit/LOW_ANCESTORS.md) studies actual high endpoints
  at a given large odd count. All joining dates are allowed.
  The starts constructed there have subsequent descent.
  [The integer tail formula](measure/TRIT_CUT.md) gives a
  complementary conditional result for a putative escaping
  input, using [the maximum inverse tail](measure/MAX_TAIL.md).

* **The full convergence question.** [The gap test](measure/GATE.md)
  translates all-start arrival, and separately logarithmic time, into
  finite exclusions with explicit bounds. [Lean](measure/Gate.lean)
  checks both equivalences. Proving the required exclusion over all
  input scales is the missing step. The proposed moment estimates
  in §2 of the note rely on the analytic results below.
* **Escape and competitors.** [All clocks](measure/ALL_CLOCKS.md)
  allows arbitrary odd counts and joining dates, starting from
  [shorter paths](orbit/CLOCKS.md). Formula (4) bounds the union
  of exceptional ternary classes without a factor for the length
  of observation. In the written argument the binary series K
  converges exactly on ordinary escaping trajectories. The
  formal survival theorem uses independently chosen binary
  and ternary inputs. The positive-integer pairing is essential.
  [Lean](measure/AllClocks.lean) checks the integer comparisons.
  [The clock spectrum](orbit/SPECTRUM.md) uses two estimates from
  PRs 230 and 231. Only §6 of All clocks relies on those inputs.
* **The analytic approach.** [An invariant distribution](weights/BALANCE.md)
  gives the two endpoint tests and [the square sum](weights/PROFILE_ENERGY.md)
  controls the primitive Fourier coefficients in aggregate. Neither
  determines the individual positive endpoint. [A discrete
  count](weights/PAIR_CHECK.md) is checked independently of the
  analytic estimates. [The isolated grid](weights/MESH.md)
  distinguishes the critical denominator from nearby shifts.
* **Cycles.** [Order](orbit/ORDER.md) and [unequal rank
  intervals](independent/Independent12Sign.md) impose finite
  geometric restrictions at exactly fourfold spread. In conjunction
  with entropy, [coding a triple](measure/TRIPLE_CODES.md) gives a
  written upper period exponent below 0.434 without the Subspace
  Theorem. [The previous argument](descent/DIRECTIONS.md)
  using that theorem still gives the stronger exponent below
  0.397. An exponent strictly below one third would suffice here
  with the logarithm ratio input in Parity rank.

Refer to the [index](README.md) for the separate results and to the
[PR description](https://github.com/GettysburgResearch/collatz/pull/229)
for the commit of the most recent complete replay.

## A counting target for full convergence

For each binary word w of length \(n=128j\) in chronological order put
\[
 B_w=\sum_{i=0}^{n-1}w_i2^i3^{\sum_{k>i}w_k},\qquad
 D_w=(B_w-2^n)3^{-j}\bmod 2^{n+1}.
\]
Take the least nonnegative residue. In \(I_j=[j2^{126j},2j2^{126j})\) let \(p_j\) be the fraction of integers hit by at least one \(D_w\).

[Runs](arithmetic/RUNS.md) proposes \(p_j=O(j^{-1/2})\) and an equivalence between full convergence and \(\liminf\sqrt j\,p_j=0\). Thus the missing improvement may be on a subsequence. A failure would require a common interval of order \(\sqrt j\) consecutive weights for a fraction of order \(1/\sqrt j\) of the targets. At each such target, one exact integer offset and one suffix of length \(112j\) would realize the whole interval.

[Individual weights](arithmetic/SLICE.md) locates the peaks responsible for this obstruction. The next concrete target is an independent upper estimate
\[
 \max_{64.1j\le q\le64.6j}
 \#\{w:|w|_1=q,\ D_w\in I_j\}=o(|I_j|/\sqrt j)
\]
along a subsequence. A bound at the current big-O scale allows the entire proposed contribution from an exceptional start.

### Where to audit first

1. Check the shifted square sum in [Profile §4](symbolic/Symbolic63Profile.md), particularly (10a) and the external renewal estimates. Follow it through [Octave](arithmetic/OCTAVE.md) to the [real density](arithmetic/DENSITY.md). The argument needs pointwise positivity even at individual integers.
2. Review the transfer to [integer sections](symbolic/Symbolic63Singular.md) and [finite residues](symbolic/Symbolic63Residual.md). Check errors after the short interval normalization. [Tubes](arithmetic/TUBES.md) supplies the counted neighbor input used by Runs.
3. For a separate test, [terminal parity](pointwise/Pointwise63Critical.md) proposes that it suffices to obtain a lower limit at most one half for the fraction of odd outputs after n steps on \([X,3X)\), \(X=(2/\sqrt3)^n\). That inequality is also open.

## Cycles

[Prefix spread](descent/PREFIX_SPREAD.md) proposes that for fixed \(R<4\), every sufficiently large nontrivial cycle with minimum s would have more than \(s^{0.0136}\) odd states above \(Rs\). Check the external inputs in [Parity rank](descent/PARITY_RANK.md). [The endpoint analysis](descent/SEAM.md) explains the obstruction at 4. Excluding cycles alone would still leave escape to infinity.
