# Checkpoint fifteen: almost-everywhere real capture and native horizon profiles

The authorized pass remains active until **21:33:06 UTC**. This review
records a late change of mathematical setting and its exact limitation.
There is still no complete Collatz proof or counterexample.

## The published LSW map captures almost every source in [1,infinity)

Author sources `9098e401f6de15f8148ec88e46fc88b00e4b33e5` and
`960ac1fac3194e8716bcf1f3e802999e83949dbe` give
`analysis/LSW_REAL_INTEGER_CAPTURE.md` and its compact interval checker.
The coordinator reconstructed the complete written proof.

For the classical h=0 entire map, direct differentiation gives

`G'(x)=sin(pi x)[pi(x/2+1/4)+2 sin(pi x)]`.

The bracket is positive for `x>=1`, so every positive unit cell maps
monotonically onto its integer endpoint interval. Small complex disks
at every integer track the exact integer trajectory with a quadratic
recursion for the normalized error. The high-cell lower kernel from
the earlier work propagates a fixed positive amount of this capture
event to every cell.

On cells above the first one, the Schwarzian is negative. An interior
transition extends the entire inverse history over a three-cell interval.
An extremal-anchor switch has the same extension away from its anchor
and a square-root endpoint density. Both give a uniform positive
conditional probability of capture, regardless of history length.
The nested-cylinder proof treats both vanishing cylinder lengths and
persistent positive lengths. Infinitely many such transitions can
therefore occur outside capture only on a null set.

For a persistently aligned history, the outward endpoint map is strictly
convex and satisfies a uniform logarithmic elasticity greater than one.
Of any two surviving points on that history, the nearer point's distance
to its integer anchor contracts superexponentially relative to the other.
Integer heights grow at most exponentially, so the nearer point must
enter a trapping disk. At most one point per aligned history remains;
these histories and their finite pullbacks are countable.

The coordinator checked the endpoint estimates for all orientations,
including the smallest eligible odd and even cells. The remaining
cell `[1,2]` is invariant. Its exact interval checker proves the signs
needed to show that every point except the unique interior fixed point
is attracted to the endpoint cycle. The coordinator read the arithmetic
implementation, the alternating bounds for Machin's identity, the
Taylor remainder bounds, and the justified intersection with `[1,2]`,
then independently replayed all **1,000** rational subintervals:

| Interval assertion | Certified lower margin |
| --- | --- |
| `G^2(x)-x<0` on the left interior block | `20914385077 / 10^12` |
| `G^2(x)-x>0` on the right interior block | `21242424567 / 10^12` |
| `(G^2-id)'<0` at both endpoint blocks | `918339822464 / 10^12` |
| `(G^2-id)'>0` on the central block | `439418225582 / 10^12` |

This is an exact finite interval calculation supporting the compact-cell
step, not a Lean certificate for the infinite theorem.

Almost every source in `[1,infinity)` therefore enters one of the
ordinary integer disks. Its subsequent normalized error tends to zero
doubly exponentially. The real Julia slice there is null. Any wandering
Fatou component meeting this interval has an open real slice containing
a captured point; some iterate meets the disk of a positive integer.
That integer cannot be eventually periodic, because its cycle would
be superattracting and the component preperiodic. It must escape.

The converse, an escaping integer giving a wandering component, is the
original LSW result. The publisher abstract was read. For the exact map
and question, the coordinator also opened the full coauthor primary text,
[Schleicher, *Dynamics of Entire Functions*, Question 8.12 and Remark 8.13,
pages 333--334](https://www.math.stonybrook.edu/~bishop/classes/math627.S13/DynamicsEntireOverview.pdf).
The full 1999 article was not retrieved. No outside complex-dynamical
absence theorem is assumed. The source interval is `[1,infinity)`,
not all positive reals: zero has a separate attracting neighborhood.

This classifies capture without deciding the captured integer's fate.
It permits a positive-measure real basin for any hypothetical bad integer
component. Absorption of almost all this interval into `{1,2}` remains
the complete unresolved consumer.

## A shared real geometry can still permit escape

The coordinator's
[bounded perturbation control](../../research/astra-nine-hour-resolution-20261128/REAL_ABSORPTION_PERTURBATION_CONTROL.md)
adds `(1-cos(pi x))(1+sin(pi x/2))/4` to the LSW map. It adds exactly
one to the integer image at `n=1 mod 4`, and zero at the other integers.
Every positive odd integer then maps to a larger odd integer; all
positive integers escape after finitely many halvings.

The full-cell geometry, critical-point disks, leading normalized real
profile and negative high Schwarzian survive. The new exact derivative
formula proves monotonicity in every positive unit cell. The original
full-length binary parity-cylinder bijection does not survive. This
control identifies why the exact original arithmetic must be retained
in a proposed absorption argument. It is not a Collatz counterexample.

## One native endpoint remembers every fixed ordinary grade

Author source `21fc7ba98375e7e1c696ca9c42a96636ccc696d2` extends the
tilted Green note. The coordinator reconstructed the limit at the
critical edge as well as inside the half-plane.

If `y_i` is a native escaping ray indexed by its actual odd grade,
then for each fixed grade `b` and `Re(z)>=1`,

`K_z^(i-b)1(y_i) / y_i^z -> sum_(x in C_b) H(x)^(-z)`.

Division by the exact homogeneous height makes each row the sum over
the grade-`b` sources already merged into `y_i`. Those subsets increase
to the whole grade. The finite reciprocal-height rank mass supplies
absolute domination even at `Re(z)=1`, uniformly on compact subsets.
For real tilts, the corresponding residue-conditioned word laws,
identified by their ordinary positive sources, converge in total
variation to the fixed-grade Gibbs law.

The critical masses have zero forward limit and positive backward
Cesaro mean, so at least one adjacent grade difference is nonzero.
Escape therefore forces a linear normalized signed horizon difference
`K_1^k(1_(2 mod 3)-1_(0 mod 3))(y)` along a native sequence.
Its required ordinary cancellation upper remains unproved. Unsigned
Haar integrability or a pointwise fixed-root limit is not that estimate.

All default repository checks remain structural gates, separate from
the written reconstruction and finite replay recorded here. No new
Lean compilation is asserted.
