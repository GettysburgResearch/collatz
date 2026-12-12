# Linear observation time suffices at every fixed complexity target

**PROPOSED finite-prefix version of [the complexity theorem](README.md).** See also [Weaver, Paper 173](https://rstation.ai/problems/collatz/papers/173) for the earlier global conclusion and a finite result at the starting height.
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

## The precise arithmetic input to Lean

[Bridge.lean](Bridge.lean) combines the [dictionary construction](Symbolic63Dictionary.md), the affine estimates in [Climb.lean](Climb.lean), and the alternative in [Prefix.lean](Prefix.lean). The main conditional theorem is **Climb.superlinear_of_clock**. Its only arithmetic hypothesis is
\[
       \forall C\ge1\ \exists n_0\ \forall n\ge n_0,\quad
                               \texttt{Climb.Clock}\ C\ n.
\]
At the parameters p, b above, this property concerns each X with \(X\le 2^{b+1}\) whose first p states are above \(2^b\). Take **any** list D of at most 3K subintervals of that p-bit word and a concatenation of at most 32K copies of entries in D giving the entire word. Then for some integer \(K_0\le 2^{\lfloor p/4\rfloor}\),
\[
                 2^p\le X K_0\prod_{W\in D}\max(1,C(W)).
\]
The hypothesis imposes no upper bound on the combined dictionary length, nor on the number of distinct factors. Unused and empty entries are permitted.

The written [high-run inequality](README.md#the-cost-of-a-copied-binary-word) supplies exactly this input. In a putative countersequence, stabilize the number of entries, the plan of copies and the zero-carry positions. Empty entries and zero carries may be discarded from the affine expansion. All source entries are physical subintervals, overlapping or otherwise, so their lengths are at most p individually. The last support estimate there gives \(1\le h(X)+\sum_{W\in D} h(\max(1,C(W)))\), before any length bound is applied. This yields \(\log_2 K_0=o(p)\) by rounding the quotient up to a positive integer, a contradiction. The positive gap used to reach that estimate is now \(3/(4K)\).

The Lean conclusion uses the actual bits of the orbit and counts distinct length-n factors by deduplicating a list. The theorem proves the stated horizon for every sufficiently large n on every unbounded positive orbit, **conditional on this arithmetic input**. It has no separate covering hypothesis.
