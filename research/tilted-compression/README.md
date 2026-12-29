# Interval bounds, resonant strides and ordinary shadows

**Explore · PROPOSED.** Use the shortcut $T(2x)=x,\ T(2x+1)=3x+2$.
None of these results proves that a particular undecided positive
integer reaches one. The two groups of results use separate methods.

## Interval bounds

The strongest long-horizon result here is [Sixteen](Sixteen.md).
For an interval of $2^k$ starts, at most $O(2^{.90890 k})$
have $(\log_2 3)J_j-j\ge-10^{-7}k$ at every date through $180k$,
where $J_j$ counts odd departures. The same bound allows odd
polynomial strides of fixed prime support, with an additional
odd factor of size $2^{o(k)}$. The constants are ineffective.

* [Omission](Omission.md) gives the proof structure, including
  arbitrary omitted pieces, the prefix barrier, the stopping
  rule and the finite-place Subspace Theorem input. It compares
  with [LAYER][layer] on the earlier delayed-parity branch.
* [Octet](Octet.md) gives the channel substitution with a proof
  by hand up to small rational inequalities, obtaining $.90953$
  at $120k$. [Sixteen](Sixteen.md) substitutes a stronger finite
  inequality with an exhaustive stationary-point check.
* [Recycling](Recycling.md) gives a separate prefix cancellation
  in a stationary setting. Its price-one substitution is used in
  Omission. Its numerical strip exponent is superseded by Sixteen.
* [Tilt](Tilt.md) and [Three](Three.md) give a shorter $1.9k$
  deadline at exponent $.9298$ and a ternary channel. Three is
  also used in [Beyond](../excursions/Beyond.md).

## Strides and ordinary positive starts

* [Stride](Stride.md) programs a common tail after one complete
  parity period. Unrestricted odd strides already obstruct
  extending the strong barrier exponent and a uniform Brownian
  path comparison. See [Worst](../excursions/Worst.md) for the
  sharp pre-descent peak obstruction.
* [Shadow](Shadow.md) identifies a conditioned central grade on
  which every ordinary positive orbit occurs in the limiting
  sampling law. [Local](Local.md) gives a pointwise mass lower
  bound via a real affine subsolution. No regularity assumptions
  or other research results on the perpetuity are needed.
* [Marks](Marks.md) obtains a sample of the same shadow law in
  probability on a **single ordinary trajectory** launched
  uniformly on any interval of $2^N$ consecutive integers.
  The limiting fraction of marked windows with more than 55%
  odd departures vanishes exactly when Collatz holds. Establishing
  that vanishing without an assumption on the shadows is open.

## Arithmetic replay

From this directory, with Python 3.9+ and a C++17 compiler,
run the following commands:

```sh
python3 -B check.py
python3 -B octet.py
python3 -B hexadec.py
python3 -B program.py
c++ -std=c++17 -O3 lower.cpp -o /tmp/collatz-lower
/tmp/collatz-lower
```

The first three check the numerical inputs of the interval
proofs. The fourth tests only finite congruence instances and
overlaps. The last checks the subsolution by finite integer
inequalities. None mechanically verifies the analytic arguments.

[layer]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/tensor/LAYER.md
