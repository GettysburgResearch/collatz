# Delayed parity disagreements and moving dyadic supports

## Pairs of Haar parity tapes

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

### Finite diagnostics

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

## Moving dyadic supports

For these results apply arbitrary words of affine branches
\(F_b(x)=(3^b x+b)/2\). Write \(C_w\) for the slope,
\(D(y)=\sup\{C_w:y\in F_w\mathbb Z_3\}\), and \(D_k\) for
the same maximum up to length k. Put
\(\rho=\tfrac34\log3-\log2\), with natural logs.

* [G6](MAXIMAL_GAIN.md) gives an exact \(c_*A^{-2}\) tail
  equivalent for D in ternary Haar measure and a Gaussian
  transition for \(D_k\) on odd dyadic labels \(y=m/2^k\)
  in \([Y,8Y)\). The count with \(D_k(y)>bY\) is
  \(O_b(2^k/Y)\) for every \(b>0\). With **unrestricted** D,
  this bound for positive labels and every b is equivalent to
  boundedness of all positive orbits. Even \(Y=k\) suffices.
  No negative-orbit hypothesis is needed for this criterion.
* [G7](MOVING_TAIL.md) and [G9](FASTER_TAIL.md) count distinct
  outputs of exact denominator \(2^n\) above \(e^{\alpha n}\)
  from any fixed finite set of nonnegative seeds in exactly
  n steps. This is also the count for arbitrary lengths from
  an ordinary start with bounded orbit, using the whole finite
  orbit as seed set. For \(0<\alpha<\rho\) the equivalent is
  \[
       \frac{2^ne^{-\alpha n}}
           {4\rho\sqrt{\pi n(1-\alpha/\rho)}}.
  \]
  At \(\alpha=\rho\) the factor \(n^{-1/2}\) changes to
  \(n^{-1/4}\) with an explicit constant. Above it the count
  has a binomial large-deviation rate with a periodic profile
  up to the fastest possible exponential rate. The new input
  is a stretched exponential estimate for collisions of
  histories with distinct final bits at high output.
  G7 invokes PR 232 DYADIC_CORES with its dependencies.
* [G8](TENSOR_GRID.md), conditional on the pinned OpenAI
  preprint #0, gives a sharp asymptotic cost for representing
  equality of outputs on this grid, allowing simultaneous
  norm and divisibility errors. It also explains why the
  adelic comparison in #1 holds for every arbitrary partition
  of the history registers on this encoding. No part of G1–G7
  or G9 requires either preprint.

The first unresolved step here is a positive-label upper bound
once inverse words go beyond the denominator depth, equivalently
controlling ordinary sources beyond a fixed finite set.

Run `python -OB check_moving.py` for exact integer and rational
diagnostics. It compares inverse recursion with enumeration of
ternary cylinders and checks discrepancy bounds on finite signed
grids. It also checks the least-representative rule for distinct
outputs and affine comparison identities on actual collisions.
A run gave the following counts.

~~~text
maximal-gain residue tests 88572 signed grid tests 60
canonical prefix tests 30800 primitive collision pairs 267 unequal lengths 103 zero K tests 357
~~~

All are finite checks. In particular the small examples exercise
the identities in the collision proof at smaller cutoffs than the
asymptotic argument uses.
