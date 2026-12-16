# One orbit, two directions of time

**Draft research. Collatz remains OPEN.** The proposed arguments below are grouped by the inference they would need for closure. A hypothesis about an escaping positive integer means one fixed trajectory. An estimate on a full residue system is a separate kind of statement. All documents use the shortcut map $T(x)=(3^{x\bmod 2}x+(x\bmod 2))/2$ unless odd departure dates are specified. See the [parent packet](../README.md) for the comparison papers and the initial joint tensor.

## Can one ordinary integer lie in exceptional cylinders at every scale?

[Inverse](dual/INVERSE.md) assigns an endpoint $z$ the largest possible incoming multiplicative gain $D(z)$. On positive integers, $D(z)\le z$. For each escaping component its positive cluster value of $D(z)/z$ is the reciprocal of the smallest corrected height in the component. There are no other positive cluster values. In particular **excluding escape is equivalent to proving $D(z)=o(z)$**.

For a Haar-random ternary endpoint, [Law](dual/LAW.md) gives $\Pr(D>s)\sim c/s^2$ with $0<c\le1$. The conditional ternary distribution has dimension $\frac83\log_3 2-1$. The proposed proof first controls all overlaps on a stopped family of words by combining the real correction, binary launch class and ternary endpoint class. A telescoping integral then identifies the limiting constant. The zeroth Fourier term at scale $s$ is small even when summed over $O(s)$ integer endpoints. A single positive integer in a very deep cylinder can still survive. [Inverse §5](dual/INVERSE.md) states the precise outstanding nonzero-frequency estimate.

[Edge](rigid/EDGE.md) reads the same ordinary trajectory from a signed Fourier test on an interval adjacent to zero. It also proves that the corrected real height is finite on every escape. [Tile](rigid/TILE.md) recovers the odd states by dividing an interval endpoint by its width in a volume-one fundamental domain in $\mathbb R\times\mathbb Z_2$. The central binary fiber must land on a **fixed** negative ordinary integer for a positive escape.

## How much rank is forced by the integer trajectory?

Form the cube $A(i,j,k)=T^{i+j+k}(X)$ of side $n$ with $N=3n-3$. Different primes may use unrelated fits and erase different cells. The statements have different regimes.

| Regime | Proposed consequence |
| --- | --- |
| Fixed escape, all prime-power layers | [Grid](audit/GRID.md) changes the erasure cost of the [profile comparison](../PROFILE.md) to cubic in the comparison width. The characteristic-zero slice-rank lower bound becomes $\gg\min(\sqrt n,\epsilon^{-1/3})$. |
| Fixed positive integer launch | [Fixed](audit/FIXED.md) identifies the least bounded rank allowing vanishing mean error and linear total log precision, along any unbounded subsequence admitting such fits. It equals the eventual primitive cycle's Fourier support size and is infinite on escape. Rank two is equivalent to reaching 1. |
| Varying $X$, $N/\log_2 X\to c>1$ finite | [Local](dual/LOCAL.md), [Seam](dual/SEAM.md) and [No floor](audit/NO_FLOOR.md) force rank $\gg\min(N^{1/4},\epsilon^{-1/16})$ at linear total log precision, even for descending paths. The final varying-launch argument uses the classical $p$-adic Subspace Theorem via [Compression](bridge/COMPRESSION.md). |
| Exact fits at primes dividing a single state | [Unshifted](bridge/UNSHIFTED.md) proposes a square-root log-precision bound at fixed rank on sufficiently long segments staying above launch, using a second determinant on the discrepancy dates. See its exact hypotheses. |

The central direction still missing is **an upper bound** on the cost of describing an orbit when it avoids descent. [Fixed §2](audit/FIXED.md) gives a changing family of long finite non-descents where the desired existence of bounded-rank fits fails. This rules out an inference from short finite floors alone.

## Complementary ways to test an escape or a cycle

* [Root](orbit/ROOT.md) stores the odd clock in one polynomial and bounds the degree of the factor carrying the contact at three in the binary completion. [Forest](orbit/FOREST.md) and [Exceptions](orbit/EXCEPTIONS.md) treat a separate conditional approach.
* [Critical](renewal/CRITICAL.md), [Collision](renewal/COLLISION.md) and [Window](renewal/WINDOW.md) bound translated interval counts and finite labelled images. Window distinguishes its effective constants from previously reported larger asymptotic gains.
* [Translates](circle/TRANSLATES.md) strengthens the [pair constraint](../CYCLE.md) for squarefree periods with three prime factors and gives rational controls. [Matches](circle/MATCHES.md) and [Moving](circle/MOVING.md) use the Subspace Theorem to limit long matching runs on distinct trajectories.

No positive cycle of unknown period is excluded by the escape criterion. No formal proof or all-depth computation is claimed. Scripts with names beginning with check_ are finite tests of the accompanying statements.
