# Analytic tests, sparse comparison and the nominal spectrum

**Explore · proposed written arguments.** These notes treat
ordinary positive Collatz under $T(2m)=m,T(2m+1)=3m+2$.
The conclusion that every positive integer reaches 1
remains **open**. Citations in each note identify inputs,
including other written proposals. No proof here has been
formalized in Lean. The source-repository background and
the arithmetic separation question are in the
[parent packet](../README.md).

## 1. First result to check

For a Boolean invariant label F let p be its ordinary
natural mean. Take the periodic one-trit profile $P_F$ of
[PR 239, Nominal][nominal]. It arises by retaining the
displayed number of odd steps on a rational grid of
denominator $3^d$ and testing one input trit near the
transition in launch length. Put $\gamma=\log_2 3$ and
$K=2\sqrt{(1-\gamma/2)/\pi}$. The proposed formula is
$$
  \boxed{\quad
    \frac1{\sqrt M}\!
    \sum_{1\le|n|<2^M} n^2|\widehat P_F(n)|^2
                         \delta_{n\gamma\bmod1}
       \ \Longrightarrow\
          \frac{(\ln 2)^2}{4\pi^2}\, K\,p(1-p)\,du .\quad}
$$
Here du is Lebesgue probability on the circle. This
specifies the leading constant and the distribution
over **all** rotation angles. For the success label
any single failure implies $0<p<1$ on the density inputs.
Thus a little-oh improvement over $\sqrt M$ for the
total derivative power, even just along one subsequence,
would imply ordinary Collatz. We have no such improvement.

Read the following in order for this formula.

1. [Window](Window.md) localizes each octave of the raw
   renewal residual in the Fourier band index. On short
   blocks the trit comparison and the probability of
   failure of a counted merge are both retained.
2. [Spectrum](Spectrum.md) uses the fixed-chart result of
   [PR 251, Local law][local] to compute limiting
   correlations at each pair of dilation factors.
   Sections 3–5 give a universal positive spectral measure
   with a direct proof that its mass is nonzero. A key
   input is the exact binomial sum (S6).
3. [Nominal](Nominal.md) changes the observed function to
   the stationary real interpolation. Two dyadic differences
   restore the local bounds and preserve the relevant
   harmonic samples up to a square-summable error.
4. [Flat](Flat.md) evaluates the resulting measure. The
   real affine density equation leaves just a primitive
   trit and a dyadic difference. Prescribing the trit
   raises both grades in the binary comparison by one,
   leaving their limiting gap unchanged. This kills the
   nonconstant Fourier coefficients. Section 4 evaluates
   the remaining mass by a test on the integer plane.

The weak limit above does not need the next four notes.

5. [Dilation](Dilation.md) takes the two-pair block
   estimate of PR 230 as an additional input and proves
   Hölder regularity for the raw residual density. It also
   gives the summability estimates for both signals used
   in the uniform local calculation.
6. [Rotation arcs](RotationArcs.md) gives a local version
   uniform in the center of a shrinking rotation arc,
   including slowly shrinking arcs and some scales
   narrower than $1/\sqrt M$. It includes the low-end
   correction from an individual fixed harmonic.
   For comparison see [PR 239, Wider][wider] on the
   derivative growth exponent and polynomial shrinking
   arcs near zero.
7. [Translation matrices](Gram.md) treats all translated
   derivative samples simultaneously. It gives the
   limiting smallest eigenvalue for a growing list and
   separates the contribution of individual harmonics
   in operator norm at the critical size.
8. [Labels](Labels.md) extends the weak limit uniformly
   to **all** pairs of bounded complex invariant marks.
   The matrix of covariances on the countable set of
   components converges in trace norm on every arc.
   This uses the first four notes and the three-class
   bound of Local law. Section 5 adds the inputs of
   Rotation arcs to allow a different label at every
   date in the translation estimate above.

## 2. Comparing actual future laws

The organizing question was which characters can separate
terminal observations. The operational step is the
projection norm in [Sparse](Sparse.md), controlling
suprema independently of list size. It comes from counted
mergers and elementary Fourier analysis. It is also used in
[Ordinary](../cutoff/Ordinary.md) and subsequent comparisons
of the parent packet. No automorphy theorem is used.

| Note | Content |
|---|---|
| [Segments](Segments.md) and [Shift](Shift.md) | Elementary random strides and a quantitative weighted comparison in a shorter range of exponents |
| [Products](Products.md) | For $Q=3^d$ compare additive-character-close samples to the full unit cycle, retaining exact odd dates and integer landings. The rate in (D2) works on power-of-two segments of length at least $Q^\delta$ for every fixed positive $\delta$ |
| [Tall](Tall.md) | Center the prescribed drift to remove the size restriction on each fixed nonnegative integer offset |
| [Averages](Averages.md) | Transfer the weighted stationary average with an error saving all fixed powers of the log |
| [Power checks](PowerChecks.md) and [Block checks](BlockChecks.md) | Source and proof checks for the alternative short-orbit and alternating-block arguments |
| [Growth checks](GrowthChecks.md) | Joint laws, growing exponents and the corrected grouped height estimate, including the two-jitter calculation and the hidden prefix |

[Curvature](Curvature.md) uses the ordinary projection with
a launch-dependent endpoint test. It extends the rapid
inverse-log decay of [PR 246, Curvature][prior] to
higher derivatives, weak power-scale curvature and
simultaneous first visits. [Harmonics](Harmonics.md)
uses the same idea for pointwise estimates at every
clock twist and all frequency derivatives. Such upper
bounds on individual coefficients are compatible with
the power formula of §1.

## 3. Other tests and obstructions

| File | Question to pursue |
|---|---|
| [Mellin](Mellin.md) | Can one bound launch-phase variance at one fixed count twist? |
| [Zeros](Zeros.md) | Can one exclude complex count-polynomial zeros at distance of order $1/t$ from 1? |
| [Pressure](Pressure.md) and [Pinching](Pinching.md) | Can one prove regularity of the real moment exponent where failures would force both a jump in slope and a line of complex zeros? |
| [Aliases](Aliases.md) and [Normal](Normal.md) | Which arithmetic progression can carry the moving sine sum, and what does the corresponding count on a binary prefix detect? |
| [Conductors](Conductors.md) and [Crossover](Crossover.md) | What rates and sharp overlap are forced by the inverse-law equations at growing moduli? |
| [Directions](Directions.md) | Where do the comparisons lose the single launch or the needed direction of inequality? |

## 4. Finite replays

Run from this directory using Python 3 and the standard library.

```sh
for script in check_*.py; do
  python3 -B "$script" || exit 1
done
```

| Script | Coverage |
|---|---|
| [check_aliases.py](check_aliases.py) | 45,900 exterior counts including signed and zero arguments |
| [check_conductors.py](check_conductors.py) | 81 weighted transports, 81 clipping identities and 1,364 intercept and defect checks |
| [check_segments.py](check_segments.py) | Five parameter grids and three finite maximum total variation rows |
| [check_sparse.py](check_sparse.py) | 3,192 projected frequencies, 96 good edges and 22,585 chart updates, including floating Fourier checks |
| [check_spectrum.py](check_spectrum.py) | 144 signed windows, 30,613 chart cells, 39 binomial masses, 78 tangent tests and 84 auxiliary block sums |
| [check_zeros.py](check_zeros.py) | Strict valley at $t=9,k=6$ and two trit identities through cutoff 120 |

These are finite checks of identities and conventions.
They do not verify the limiting arguments or settle any
of the outstanding estimates.

[nominal]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/NOMINAL.md
[wider]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/WIDER.md
[local]: https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/LOCAL_LAW.md
[prior]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/further-20261216/sieve/CURVATURE.md
