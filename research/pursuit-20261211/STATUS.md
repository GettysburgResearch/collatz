# Review guide for the eight-hour pass

**Collatz remains open.** We have neither a proof nor a counterexample. The [index](README.md) records the investigations, including weaker bounds superseded below. The first section here gives a formally checked result about every ordinary positive integer. The remaining sections describe proposed arguments for review. The Lean files associated with those notes verify particular steps. No priority claim is intended.

## Entry and return above powers of two

Use the shortcut map \(T\) and count steps with an odd input. From every positive start an odd state in \([2^k,(65/64)2^k)\) occurs within **167** such steps. On an orbit missing 1, **52** suffice starting anywhere. See [the two-sided minimum argument](arithmetic/SHORT_BAND.md) and [its Lean proof](arithmetic/ShortBand.lean).

On that hypothetical orbit one can then choose a return after **41 or 53** odd departures. The [return proof](descent/Direct63Return.lean) records the change in k exactly. If a is the total number of shortcut steps, the change is \(65-a\) or \(84-a\), respectively. The choices depend on the actual trajectory. To use `Direct63.convergence_of_drops`, prove that a finite string of these returns from each section point has negative total change or encounters the checked low range. **This premise remains open.** Small gaps between visits alone do not imply a drop.

Run `python3 research/pursuit-20261211/replay.py` from the repository root with Lean 4.36.0 on PATH to replay all the Lean files, including the finite check below 2048.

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
