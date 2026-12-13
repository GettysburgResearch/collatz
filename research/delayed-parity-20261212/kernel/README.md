# One parity, its ternary factors and the remaining signed sum

**PROPOSED written results. Collatz remains open.** Use
$T(2x)=x$, $T(2x+1)=3x+2$ and
$E_n(x)=2(T^nx\bmod2)-1$, positive at odd output.
The Fourier period is $2^{n+1}$. Factor **centered** odd
frequencies $h=3^dc$ with $(c,6)=1$ and put
$m=\lfloor\log_2|c|\rfloor$.

## What to read first

* [TRANSFER](TRANSFER.md) gives a binomial formula on every
  shifted ternary grid. Its (7) uses one sign at each of
  $1+\lfloor2\cdot4^d i/3^d\rfloor$, $0\le i<3^d$.
  The mean tends to zero if every positive integer reaches
  one and has positive lower limit if any fails.
  [NARROW](NARROW.md) allows exponentially shorter samples
  in the corresponding progression modulo $2^{2d+1}$.
  The common upper bound is unknown.
* [GLOBAL](GLOBAL.md) approximates the whole complex spectrum
  by $-\pi_{n-m}(d)G_c$. [EXPANSION](EXPANSION.md)
  gives all Taylor corrections. [SHARP](SHARP.md)
  reduces the total squared error and sum of absolute
  discrepancies of the masses to $O_\epsilon(n^{-1/2+\epsilon})$.
  Here $\pi_t$ is the fair
  binomial law, with zero extension, and $G_c$ are the
  Wren–Weaver constants. There is a version with arbitrary
  grade weights. [NORMAL](NORMAL.md) obtains a hypergeometric
  sampling rule, the joint Gaussian and arcsine fluctuations,
  and a cumulative profile energy formula, refined in
  SHARP to $2\sqrt{M/\pi}+O_\epsilon((1+M)^\epsilon)$.
* [WINDOWS](WINDOWS.md) gives the profile asymptotic on
  even $M^\delta$ consecutive octaves for every fixed
  $\delta>0$. [LOCAL](LOCAL.md) gives the law at a **single**
  valuation from $d\ge n^\delta$ through $d=n/2+O(\sqrt n)$,
  including the grade fluctuation of size $n^{1/4}$ there.
  [GRADE](GRADE.md) retains one specified grade and gives
  joint local limits on short windows.
* [SINGLE](SINGLE.md) gives the **single-octave**
  asymptotic $1/\sqrt{\pi m}$, its conditional grade
  fluctuation law and the finite mass formula at one pair
  $(d,m)$. Its (12) gives a discrete arcsine followed
  by a hypergeometric draw for those integer coordinates,
  with vanishing total variation error. The full law on
  the unfused event in
  FUSION is an additional input.
  [SPECTRUM](SPECTRUM.md) resolves the joint transition at
  $d=n/2+O(\sqrt n)$, including the grade given a frequency.
* [SPLIT](SPLIT.md) removes frequencies below a ternary
  divisibility threshold in the **signed** interval mean.
  This step was motivated by the short and long divisor split
  in [Lichtman](https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf).
  No polynomial-ring theorem is assumed.
  [FILTER](FILTER.md) and [SHELLS](SHELLS.md) give the
  expansion and a Gaussian bound for each exact valuation.
  [THIN](THIN.md) and [PROFILE](PROFILE.md) reduce the
  unresolved sign to arbitrarily slowly growing cofactor
  cutoffs. [PRIMITIVE](PRIMITIVE.md) removes all factors
  of three and gives a right-derivative criterion.
* [CLOCK](CLOCK.md) gives the joint elapsed time and odd
  endpoint through k odd steps at assigned denominator
  $3^r$, all $r\ge k$. [TILT](TILT.md) computes the
  large-endpoint bias. These are laws of sampled inputs.
  Large inverse families and good quadratic approximations
  still allow an exceptional individual orbit.

## Short proof routes

[MARKS](MARKS.md) retains a binary count in the stationary
real density. [GRIDS](GRIDS.md) samples it on ternary grids.
These use the real Fourier argument of
[FOURIER](../trace/FOURIER.md) and
[PR 229, DENSITY](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md)
with their inputs.

1. For the shifted grid use MARKS §§1–2, GRIDS §§1–2 and
   [TRANSLATES §1](TRANSLATES.md), then TRANSFER. Its
   first two formulas need only the stationary input.
   The last also compares a uniform real seed, by CLOCK §1
   using [PR 229, Conditioning (8)](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/symbolic/Symbolic63Conditioning.md),
   or by NARROW §1 using [FINITE](FINITE.md) and the classical
   Subspace Theorem. The latter route proves finite real
   Fourier cancellation up to $2^{(1-\epsilon)n}$ and
   explains the wider range of sample sizes.
2. For GLOBAL use the stationary estimates above with
   [TAO](../harmonic/TAO.md), [FUSION](../probe/FUSION.md),
   SPLIT and the doubling coboundary in
   [MISMATCH](MISMATCH.md). Then read [OCTAVES](OCTAVES.md),
   GLOBAL and NORMAL. For the stronger errors read
   EXPANSION and SHARP, then WINDOWS and LOCAL for the
   short ranges. Then see GRADE and SINGLE for further
   localization. This route does not use the uniform
   real seed comparison. The end-region formula in SPECTRUM
   uses additional correlation estimates as stated there.
3. For the signed test on the original interval start with
   SPLIT and FILTER. The one-sided lower bound in THIN §3
   uses positivity at each odd integer and an irrational
   rotation estimate. Squared Fourier mass alone cannot
   supply the upper bound on that particular interval.

## Controls

Run the eight local Python scripts with
```bash
for file in kernel/check_*.py; do python3 -B "$file" || exit 1; done
```
from the parent research directory. They test finite identities
including inverse labels across times, signs, Fourier phases,
binomial weights, transform inversion, affine pair reductions,
doubling correlations and denominator changes. The interpolation
and spectrum scripts also use floating point Fourier comparisons.
The limiting estimates and external analytic inputs are written
arguments. No Lean verification is claimed for these notes.
