# Linear observation time suffices at every fixed complexity target

**PROPOSED written strengthening of [the complexity theorem](README.md).**
Use one parity bit per step of the ordinary shortcut map. Given an integer \(C\ge1\), put
\[
 K=4096(C+1),\quad R=4(C+1),\quad p=K\lfloor n/3\rfloor,\quad
 N=R(p+2n),\quad b=\lfloor n/4\rfloor .
\]
For all sufficiently large n depending on C, take **any** positive start \(x\le 2^b\). If the first N states, indexed from 0 through \(N-1\), are pairwise distinct, then the first N parity bits contain **more than Cn distinct factors of length n**.

This gives a linear observation horizon in n for each fixed C, even if the trajectory has grown very slowly. It also applies to simple initial portions of eventually periodic trajectories. The onset is ineffective. The proof needs the same written number-theoretic inputs as [the complexity theorem](README.md).

## The height alternative

The high-window proof in the preceding note works for the present b in place of \(b_0\). Indeed for p-step windows at this threshold the normalized log height of the start tends to
\[
                  \delta=\lim b/p=3/(4K)>0.
\]
In the carry argument the strict loss is now \(\delta\). The final impossible inequality is \(1\le\delta+(\log_2 3)/4\). All constants and the number of source intervals remain bounded in terms of C. Therefore, if there is a window of p consecutive states above \(2^b\), beginning immediately after a crossing from at most \(2^b\), the conclusion follows.

Suppose there is no such window. Divide the N positions into R successive intervals of length \(p+2n\). Among positions 0 through p of each interval there is a state at most \(2^b\). Otherwise take the last crossing into the high region prior to that interval, using that the initial x is low. There are at least p high states after the crossing, contrary to the supposition.

In each interval select the first \(\lfloor n/2\rfloor\) states starting with one such low visit. A step grows the state by at most two as a factor. Thus all selected states are below \(2^n\), and every associated n-bit factor fits in the same interval. Equal length-n parity words give the same affine carry and odd count, so their starting states are congruent modulo \(2^n\). This follows by subtracting the two affine equations and using coprimality of three and two. No two of the selected factors can coincide by simplicity. Their number \(R\lfloor n/2\rfloor\) exceeds Cn for \(n\ge3\).

## Consequences

* On an escaping trajectory from a fixed start, one can search for the required diversity entirely within its first \(R(K/3+2)n\) steps, rounding up. No time-to-height estimate is assumed.
* In any sequence of primitive cycles with least odd values s and raw periods H, suppose \(n\to\infty,\ \log_2 s=o(n)\) and \(n=o(H)\). The ratio of the number of distinct length-n cyclic parity factors to n tends to infinity. For each C the initial segment from s eventually fits within the simple lap and meets the start bound.

[Prefix.lean](Prefix.lean) checks the finite alternative. Its theorem `Climb.prefix_alternative` has general parameters and gives actual occurrence positions witnessing pairwise distinct factors, or a high window with a bounded initial value. It uses [Climb.lean](Climb.lean) and stock Lean 4.36.0. The number-theoretic exclusion of a low-complexity high window remains outside Lean.
