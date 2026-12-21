# How long can an incoming path affect the output?

**Proposed research, 21 December 2026.** All results in this directory are written arguments or finite checks. None of them closes Collatz. Use $T(2x)=x$, $T(2x+1)=3x+2$. We observe the pair $(Q_n,T^n)$ of the odd departure count in $n$ steps and the exact state. That pair also determines all later states.

## Main results

1. **[Sharp](SHARP.md)** gives a proposed sharp threshold for forgetting a prescribed launch class modulo $3^a$. Uniformly in the class and the translation of a block of $3^a2^n$ integers, the TV distance from the ordinary pair law tends to zero when $a/n$ stays strictly below $\log_3 2-1/2$. Above it the support obstruction gives distance tending to one on the block starting at one. The lower and upper limits use fixed margins. At equality there is only a lower bound. The comparison uses [Pair](../logspace_audit/PAIR.md) and the p-adic Subspace Theorem. It does not rely on other PRs' limiting laws.
2. **[Late](LATE.md)** removes the full-block requirement. In an interval of length $H$ it suffices that $\log_2 M<\mu n<\log_2 H$ with linear margins, $\mu=1-(\log_2 3)/2$, for any prescribed class modulo an odd $M$ supported on fixed primes, even allowing an extra factor $2^{o(n)}$. The proof uses the proposed [progression theorem in PR 230](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md) on shorter cells before their critical time. [Kernel](KERNEL.md) computes the full transition law in this range with an additional trit mixing input.
3. **[Cutoff](CUTOFF.md)** measures the dependence of an entire sampled incoming path on the later count and future, comparing it with a sample from the ordinary endpoint population. At threshold $G(y)>Y^{1/25}$ on odd $y\in[Y,2Y)$, without additional prefix information, the limiting TV switches from one to zero across $0.60705866\ldots\log_2Y$ steps. In this example Sharp suffices for the upper comparison, with [Clock](../strike/CLOCK.md) and its dependencies for the selected sample. This comparison uses a product with the **ordinary** future law.
4. **[Unrestricted](UNRESTRICTED.md)** constructs odd moduli of size $2^{dn}$ retaining information for every $\mu/2<d<\mu$, even on a full block. **[Typical](TYPICAL.md)** proves that for each fixed tolerance the exceptional fraction is exponentially small for all $0<d<\mu$. These results leave the worst case below $\mu/2$ open.

The key proof in Sharp is about the whole Fourier mass near rational frequencies. Sparse path representations forced by simultaneous real and 3-adic concentration are incompatible with those frequencies by the Subspace Theorem. The damping parameter in §3 handles interference of paths. Keeping separate count indicators would incur a growing loss. The proof first keeps only finitely many count bins and recovers the exact count by coupling over a short final interval.

### Relevance to the unresolved normalization

[Bridge](../signed/BRIDGE.md) requires a lower bound on one weighted first-arrival row. The proposed [octave comparison](balance/OCTAVE.md) relates any missing mass to an upper test on one finite octave without the earlier logarithmic multiplier in the exceptional term. [Rows](balance/ROWS.md) gives deterministic and randomized approximation methods for the finite rows, including off-center ones. The analytic estimates behind these two notes use PR 251. A small finite error for a row does not control its limiting normalization.

As a scope correction, [Color §8](../strike/COLOR.md) and [PR 246, Flux §1](https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/FLUX.md) give the same reciprocal trit test for escape. The two derivations do not constitute two independent obstacles to escape. Even a one-point exceptional set can carry a positive fraction of the quantity in [Extremes](../strike/EXTREMES.md). A vanishing TV error on the ordinary scale cannot discard it in such a weighted comparison.

## Single trajectories

* [Mantissa](flux/MANTISSA.md) gives sparse bit tests of a uniformly sampled date together with middle digits of an odd state on **one** long block of distinct states. Even some simple, explicit finite paths satisfy the tests. The conditional polynomial-growth conclusions have additional hypotheses.
* [Phase](orbit/PHASE.md) bounds mistakes of finite-state parity predictors with learned real thresholds on an escape. [Returns](orbit/RETURNS.md) refines the asymptotic rate for fixed machines. [Covers](orbit/COVERS.md) gives quantitative counts outside a phase cover of consecutive odd pairs.

## Is ordinary bounded first descent P-complete?

We use $G_{\rm drop}(X)=[\exists\,1\le j\le\ell(X):T^jX<X]$ on positive integers in binary. Here $\ell$ denotes bit length. This decision bit is separate from the sum of incoming weights above. Direct iteration is polynomial time, since at each step bit length increases by at most one. The same applies to a supplied unary time bound. The P-hardness direction is open.

* [Pulse](memory/PULSE.md) and [Selectors](memory/SELECTORS.md) give P-complete reversible source problems. The first includes a physical 17-step implementation on four states. The proof of P-completeness is for the circuit source problems. The small implementation does not extend the proof to ordinary first descent.
* [Masks](memory/MASKS.md) treats **moving**, fully nonlinear descriptions of memory. Even two independently programmable XOR layers force $2^w\le10^5(K+1)^{18}$ for $w$ wires and $K$ steps per layer under the interface in §1. Two placements of the controls give short ordinary integer differences from congruences. A swap across a median must pass through a small prefix multiplier. States are then crowded at a common time and count. The inputs and outputs are precise at the scales specified in the theorem.
* [Robust](memory/ROBUST.md) treats exact ordinary states on almost all input triples, requiring neither exponent labels nor an assumption on counts. It uses equality of actual states at the two cuts. [Reuse](memory/REUSE.md) covers reusable gate alphabets via an affine action on fractional parts of rational periodic points.
* [Alternate](pbridge/ALTERNATE.md) gives a two-query test of a proposed exact endpoint at bounded count discrepancy and a family of parallel tests in general. It includes the first counterexample to the unshifted alternating test at discrepancy 26. These are verifiers for a given candidate.

A reduction to a single decision bit can avoid all these interfaces. For instance, it could let different histories with the same logical data have unrelated physical states, only requiring agreement at the final threshold. No simulation of such general computations is established here.

## Finite checks

Run these with Python 3 from this directory.

~~~sh
python3 -B check_sharp.py
python3 -B check_unrestricted.py
python3 -B balance/check_octave.py
python3 -B balance/rows.py
python3 -B orbit/check_phase.py
python3 -B orbit/check_returns.py
python3 -B orbit/check_covers.py
python3 -B flux/check_mantissa.py
python3 -B memory/check_memory.py
python3 -B memory/check_masks.py
python3 -B pbridge/check_alternate.py
~~~

The first checks the Fourier recurrence numerically and all 65,536 eight-step lifted paths exactly, together with 1,441 coefficient comparisons, 8,192 bin transports, 5,688 class transformations and stationarity at four trits. The second includes seeded samples at $n=1280$ and a geometric path at $n=50000$. The remaining scripts check finite formulas in their companion notes. No asymptotic statement here is Lean-verified.
