# Delayed disagreements of two Haar parity tapes

**PROPOSED written results.** Use \(T(2u)=u,\ T(2u+1)=3u+2\),
and draw \(x\) with Haar binary law. For an integer displacement
\(h=2^a g>0\), \(g\) odd, let \(H_n\) be the expected absolute
difference of the two odd counts from \(x,x+h\) in \(n\) steps,
and \(V_n\) their expected Hamming distance. They first disagree
at date \(a\), counting dates from zero.

* [G3 and G4](RELEASE.md) give the sharp uniform time scale for
  independent Brownian fluctuations after the common prefix.
  At every growing \(k=o(\sqrt a)\), uniformly in the odd part,
  \(H_{a+k}\sim\sqrt{k/\pi}\) and \(V_{a+k}\sim k/2\).
  At any fixed positive multiple of \(\sqrt a\), suitable choices
  of the odd part give strict deficits. Above this scale the ratios
  can even tend to zero. The arithmetic step bounds how often
  \(g3^q\) lies near a multiple of \(2^p\) over long intervals of
  exponents, uniformly in \(g\).
* [G1 and G2](DEFECT_CAPACITY.md) give two-sided order for both
  statistics at **every** \(n,h\) from the carry dates of the
  rounded sequence \(h(3/4)^j\). The capacity formula for the
  infinite-horizon \(H\) is already in PR 232 CARRIES. Here each
  interval has a precise start and is cut at the observation date.
  In particular the finite first steps and the entire Hamming sum
  are included. G2 bounds the remaining launch mass deep in a
  carry-free interval.
* [G5](ORIENTATION.md) bounds the simultaneous count fluctuation
  weighted by the absolute gap. This removes the logarithmic factor
  even for the full two-count lattice in [FUSION](../probe/FUSION.md)
  via the ineffective input of G1.

The proofs cite proposed inputs at the exact pins in the notes.
There is no Lean formalization here. The lower and diffusion
estimates invoke the p-adic Subspace Theorem and are ineffective.
The first pointwise obstacle is that the common low prefix is
sampled, making its grade binomial. No analogous averaging over
the prescribed prefix of a fixed ordinary input has been established.
These estimates do not rule out ordinary escape or cycles.

## Finite diagnostics

Run from this directory with Python 3.11 or later using
`python -OB check_capacity.py`. The script checks integer carry identities
and the drift and Hamming identities on small complete binary
cubes. It computes the deterministic capacities in floating
point with a checked equilibrium residual. For long isolated
carries it checks the arithmetic of the vertical line used in
the finite lower bound. One run gave the following results.

~~~text
horizon-shift pairs 20480 active 18434
sample H/capacity range 0.853553 1.466797
sample V/Abel range 0.63481 1.0
isolated lines 85 odd release dates 34 grade checks 3805
~~~

These sample ranges do not bound the asymptotic constants.
