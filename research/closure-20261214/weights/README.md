# Weights, ordinary minima and Fourier moments

Exploratory **PROPOSED** results. The ordinary map throughout is
the shortcut $T(2x)=x,\ T(2x+1)=3x+2$. No exclusion of all
infinite escaping paths or extra cycles is claimed.

## Ordinary paths

* [RAYS](RAYS.md) gives a partial injection on positive integers
  with exactly one maximal infinite ray for each failing component.
  [DISCOUNT](DISCOUNT.md) gives a separate polynomial-time
  construction for escapes above a chosen positive growth threshold.
  Proving finiteness remains open.
* [FLOOR](FLOOR.md) starts at the least corrected height at each
  date of an escape. [RIGID](RIGID.md) proves that eventual
  separation of the zero increments by at least two ones is
  equivalent to eventual separation of even departures on a
  genuine integer trajectory. [BRANCH](BRANCH.md) identifies
  full finite levels in this regime.
* [STACK](STACK.md) puts the inverse tree of one for the negative
  shortcut inside positive levels at small width even without a
  trajectory realizing all the minima. Its critical series is
  the one in [ATOMS](../global/ATOMS.md). The convergence of
  that series remains open.
* [SPECTRUM](SPECTRUM.md) treats ordinary atomic measures.
  [RECORDS](RECORDS.md) and [UNDERCUT](UNDERCUT.md) compare
  winners with a fixed orbit, including ties. For related
  finite-height issues see [EXIT](EXIT.md), [PEAK_CHARGES](PEAK_CHARGES.md),
  [SPARSE_PEAKS](SPARSE_PEAKS.md) and [WIDE](WIDE.md).

## Fourier moments

At $p=1/3$ the following test works for every even $D\ge4$.
Take D independent Bernoulli-$p$ parity words of length n. Write
$2^n T^n x=3^q x+D_w$ on each word. The following are equivalent
under the inputs of the linked proofs.

1. The dyadic moment has zero exponential rate
   $A_D(p)$ in [ADDITIVE](../global/ADDITIVE.md).
2. At every n the probability that **all grades q agree** and
   the sums of the ordinary integers $D_w$ on both halves agree
   is at most $2^{-n}$.
3. The Fourier transform of the simultaneous real and trit
   intercept belongs to $L^d$ for every real $d>D$.

[LOOPS](LOOPS.md) gives the elementary equivalence of the
first two conditions and a two-sided finite pressure estimate.
[JOINT_POWER](JOINT_POWER.md) gives the third and determines the
sharp logarithmic weights at every such d. The conditions hold
for some finite D by [DYADIC](DYADIC.md). The case $D=6$ is open.

The analytical chain starts with [PACKETS](PACKETS.md), a
nonvanishing Gaussian profile at primitive dyadic frequencies.
[ENERGY](ENERGY.md) identifies every leading frequency, including
the shifts introduced by bias. [BOOTSTRAP](BOOTSTRAP.md) upgrades
a polynomial moment bound to the sharp asymptotic with leading
constant at all strictly higher powers. [EXCEPTIONAL](EXCEPTIONAL.md)
gives a separate concentration estimate at all powers above one.

For individual words see [SINGULAR](SINGULAR.md) on rational
affine coincidences of the two-coordinate law and
[RECOVERY](RECOVERY.md) on recovering the word from two
partial observations. Almost-everywhere statements on fibres
do not supply values at prescribed ordinary trit addresses.

The accompanying Python scripts check finite identities or
examples. They do not verify the analytical limits.

