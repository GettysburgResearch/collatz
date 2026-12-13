# What transfers from the polynomial twin-prime proof?

**Exploratory proposals, 13 December 2026. Collatz remains open.**
All paths here concern the ordinary positive shortcut map
$T(2v)=v,\ T(2v+1)=3v+2$. A component consists of starts whose
trajectories eventually meet, allowing different dates.

[Jared Duker Lichtman's note](https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf)
([announcement](https://x.com/jdlichtman/status/2131998035693674899))
gives a shorter proof of a Sawin–Shusterman theorem. The setting
is polynomials over a finite field of odd characteristic p and
size $q>(600ep)^2$. It treats nonzero differences uniformly
in the allowed degree range, with a Goldbach variant. It does
not settle either prime problem over the integers. None of the
proposed Collatz deductions uses a transfer of its finite-field
theorem to integer primes or invokes Deligne for a Collatz sum.

Lichtman splits the divisor identity into two ranges. For short
divisors he calculates the same difference of progression counts
by two trace formulas. One controls the size of the remaining
eigenvalues and one controls how many contribute. For long divisors
holding derivatives fixed leaves free coefficients in characteristic
p and permits the use of character sums. Here we try changing
representations of signed counts, separating factors by size
and isolating the dependence that survives fixing a parity prefix.

## Closest to a resolution

1. **Can a short signed sum have a persistent positive bias?**
   [SPLIT](kernel/SPLIT.md) separates Fourier frequencies of the
   last parity by the power of three dividing the centered index.
   [SHELLS](kernel/SHELLS.md) bounds each whole class.
   [THIN](kernel/THIN.md) and [PROFILE](kernel/PROFILE.md)
   give a finite test in which the number of terms may grow
   arbitrarily slowly and a one-sided criterion at zero for
   a continuous primitive of the Wren–Weaver Fourier profile.
   The missing estimate is cancellation in the specified signed
   combination. A bound for the energy on random translates
   does not supply it.
2. **How many neighbors give different answers?** Take x uniform
   on $[X,2X)$, $L=\log_2 X$, $\mu=1-\tfrac12\log_2 3$. Run x
   and $x+1$ for $\lceil5L\rceil$ steps. [BOUNDARY](neighbors/BOUNDARY.md)
   proposes that the fraction with just one arrival at 1 is
   $$
         (4\sqrt{\mu/\pi}\ H(1)p(1-p)+o(1))/\sqrt L
   $$
   where p is the ordinary density reaching 1 and $H(1)\ge1$ is
   a binary displacement constant. A subsequence with smaller
   order would suffice. The formula at 5 has a strictly positive
   coefficient even if Collatz holds. Thus estimates common to
   all fixed targets have a genuine limitation.
   [ROW](neighbors/ROW.md) explains how to pass from rare
   prefixes to actual terminal states. [PARTITIONS](neighbors/PARTITIONS.md)
   treats every fixed number of distinct first-arrival times.
3. **Can one eliminate an extra pole?** [Two trace formulas](poles/README.md)
   give a global comparison of ternary histories with positive
   cycles. [INVERSION](poles/INVERSION.md) proposes monotone
   recovery of a cycle slope's density from residues at nonzero
   frequencies. Estimating these residues directly and controlling
   possible escape are separate issues.

## A fixed sum, a fixed shift and prime factors

* For positive starts adding to N, [opposite/README](opposite/README.md)
  gives the proposed sharp lattice criterion for uniformity
  of clock sums and differences. For the ordinary arrival time,
  even a modulus much smaller than $\sqrt{\log N}$ can fail
  through a rational approximation. This statement conditions
  on both arrivals and does not prove either arrival.
* [AFFINE](meetings/AFFINE.md) and [FREE](meetings/FREE.md)
  give meeting tests for $(x,5x)$ or $(x,N+1-x)$, including
  a test separating periodic and escaping contributions.
  [GOWERS](meetings/GOWERS.md) studies multiplicative weights.
* The proposed [prime sieve](primes/SHARP.md) gives consecutive
  primes within 246 of each other in **every** component, even
  inside a longer interval whose starts have already merged.
  This uses Polymath's sieve framework and the estimates in
  [TRANSFER](primes/TRANSFER.md). The [integer certificate](primes/check_246.py)
  tests a finite inequality. There is no conclusion about a
  specified gap, including gap two. Even a hypothetical exceptional
  component would have the stated supply.
* [PRIVATE](divisors/PRIVATE.md) and [SATURATION](divisors/SATURATION.md)
  separate primes that occur in only one member of a list of
  affine values. [POWERS](divisors/POWERS.md) examines perfect
  powers on a single path. [RANK](fields/RANK.md) and
  [MEET](fields/MEET.md) study square classes and characters at
  a shared prime. Sampling a prime and averaging over starting
  inputs are distinct from controlling a fixed integer orbit.

All asymptotic statements are written arguments with the named
dependencies in the individual notes. Exact computations check
their specified finite claims. The earlier [guide](README.md)
covers the one-bit test, the harmonic current and the other
approaches on this branch.
