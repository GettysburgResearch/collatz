# Closing criteria: independent reconstruction and exact remaining gaps

This supplements [checkpoint 16](CHECKPOINT_16_REVIEW.md). The research window ended at 2026-11-30 07:43:43 UTC; the coordinator observed 07:43:48 UTC on the first closing clock read. The reviews and publication checks continued afterward. No full Collatz proof is claimed. The infinite statements below are written, source-qualified deductions, not newly kernel-verified theorems.

## 1. A certificate involving only finite trajectories of a prime and its square

Source: explorer B, d92a5dc6326e3bb17b48ae6727c63f5372195a2e, followed by timing addendum 47c0a9857034eb657d7e7023bfa85d3d38a4af17. [Complete manuscript](../../research/astra-unbounded-20261130/explorer_b/FINITE_CLOCK_CERTIFICATES_ON_PRIMES_AND_SQUARES.md).

For a prime p of binary length b, inspect the root through any h1 ≥ 5b and its square through any h2 ≥ 10b. Record the raw and odd clocks (t1,k1), (t2,k2) at the earliest observed minima. Success means the exactly rational quantity
\[
 D=2^{t_2-2t_1}3^{2k_1-k_2}
\]
is at most 3/2. No observed visit to one is required. The proposed equivalence is full convergence if and only if the upper prime-octave proportion of primes with some successful finite test is one. Under a counterexample, every sufficiently large octave instead contains a fixed positive proportion that fails every admissible pair of horizons, with D > 27/16.

The coordinator reconstructed both the finite clock gap and the fast-edge support needed to apply it. In the earlier stationary-support argument restrict actual prime-square edges to those whose true first global minima have already been reached by the floor horizons. At the selected fixed-scale folded bases, remove first-minimum clocks above 2μ log X, where μ = 1/(log 2 − (log 3)/2). The ordinary clock law makes the unselected exceptional proportion o(1); the circle marginal has bounded density relative to ordinary counting. All masks, test thresholds and positive retained masses are fixed first. Thus the o(1) loss is affordable even though that mass may be small. The indicator remains constant on integer base cells and does not increase their order of complexity.

The physical native cut is (d−β)μ log P + O(1), the short binary transport is at most η log₂ X, and the remaining base clock is at most 2μ log X. For fixed β,η < .01 the resulting coefficient is below 5d/log 2 for d=1,2. Early states stay above the fixed tested minima. The supported positive edges therefore reach those minima by the floor dates, without applying an unconditioned limit inside an unpriced rare event.

At a true first minimum m, its preceding path is simple and has input states greater than one. The cited finite-path residue bound gives 3m/4 < H ≤ m for H=x3^k/2^t. The clock expression is exactly H(p)^2/H(p²). If both converge, D < 4/3 at their true clocks. A positive stationary cycle in a nonstandard minimum component has a largest vertex i and an outgoing edge to j ≤ i. Then
\[
 D>\frac{9i^2}{16j}\ge\frac{9i}{16}\ge\frac{27}{16}.
\]
The restricted edges have stabilized their clocks before the floor, so this failure persists at every later horizon. A sequence of octaves whose obstructed fraction tends to zero would contradict the support construction on a subsequential stationary limit. This proves the claimed positive lower obstruction, conditional on the cited earlier support and clock inputs.

The coordinator independently ran the exact example in normal and optimized Python: p=167, horizons 40 and 80, minima 5 and 91, clocks (40,22) and (59,32), and D=531441/2097152. Neither inspected prefix reaches one. This replay certifies the example only.

## 2. External inputs and the optional enlarged threshold

The coordinator reopened Nikzad–Frinkle–Bagherzadeh, [primary manuscript, Theorem 2.22](https://hexagonmath.org/pdf/2611.00033v1). Its statement applies to a finite nonrepeating shortcut path with all input states greater than one; the endpoint may equal one or repeat an earlier state. This is the precise hypothesis used above. The paper's finite record inputs, including its externally established height-delay and residue records, were not recomputed here. Its analytic proof was not formalized locally. Reliance on this source is explicit, including for the basic 3/2 certificate.

The optional threshold 2^70 additionally imports Bařina's published verification below 2^71. The coordinator retrieved the [published article](https://d-nb.info/1370796994/34) and the [author's verification project](https://pcbarina.fit.vut.cz/), rather than treating the computational floor as this pass's experiment. Under a hypothetical counterexample, i ≥ 2^71, so D > (9/16)2^71 > 2^70 on the obstructing edge. The exact comparison clears integer exponents; the displayed 70-bit logarithmic inequality is not implemented with floating point. The external large verification was not replayed.

The first-minimum clock inputs retain the source and verification qualifications in the earlier time-weighted native transfer manuscript. The coordinator's finite scripts and Lean roots do not verify those probability laws.

## 3. The square horizon is fixed; the boundary in timing is substantive

At a running minimum, H_h is the observed minimum divided by the accumulated physical residue. The former is nonincreasing and the latter is nondecreasing. Hence H_h is nonincreasing. In D=H_h1(p)^2/H_h2(p²), advancing the root can only improve the test and advancing the square can only worsen it. The smallest permitted square horizon is therefore optimal. Only one root horizon has to be searched.

The final addendum preserves the obstructing edge theorem when the square floor is moved to 2μ log p − A√log p for any fixed A>0. It transports the joint minimum/time label through the relative curved-grid comparison. The initial b-step transport contributes exactly one subtraction of b; subsequent counted mergers are at equal raw dates above the tested minimum and preserve its first arrival date. The ordinary centered clock window is imposed on the unselected reference marginal.

The grade shift is selected using the unused half of the b binary digits after a successful earlier merger mask. Conditional on the earlier word, those digits are fair. A fixed-width standardized binomial interval around b/2−W√log P has a fixed positive probability, even though that probability may be very small. W is fixed after the centered clock tolerance and before charging the final rare-mask mass. The exact cancellation is
\[
 b+\mu\log Z=\mu\log X+(J-b/2)\mu\log3 .
\]
This yields the desired fixed diffusive gain. Explorer C independently audited the timing addendum, including the single transport shift and the order of conditional choices, and reported no correction.

A much earlier cutoff, shifted by a sufficiently large constant times √(log p log log p), already makes the test succeed at high prime density without assuming convergence: the square is still exponentially high on that subpower scale, while the root has reached a polylogarithmic height. This uses the pinned parallel PR225 physical first-passage and grade estimates.

The two facts do not combine into closure. The positive obstructing fraction for a fixed A may deteriorate arbitrarily rapidly as A increases. No uniform relative tail estimate compares it with the growing-shift exceptional proportion. The baseline 5/10-bit theorem remains the simplest fully stated criterion.

## 4. Exact return rate at one prescribed ordinary total

Source: explorer C, 15f7fa146e3d31821dd4bfe72b0a4d22ff783ae7, with addenda 390e7953f87aabce3c538a4250f04f348fda6b69 and d7f8f454c9aa915163c27e849795f9175742807f. [Complete manuscript](../../research/astra-unbounded-20261130/explorer_c/EXACT_DATE_RETURN_RATE_RECOGNIZES_THE_ORDINARY_FATE.md).

For a fixed positive integer w, p_w(N) is the fraction of u modulo 2^N such that the three true length-N words from u,w−u,w have equal odd counts and their endpoints obey exact addition. The complementary representative can be negative. The definition is a conditional binary probability, not a claim to count only positive ordinary splits.

The theorem gives the dichotomy
\[
\begin{array}{ll}
w\text{ reaches one}: & p_w(N)\ge e^{-C_w\sqrt N}\quad\text{eventually at every specified date},\\
w\text{ misses one}: & p_w(N)\le e^{-cN}\quad\text{eventually}.
\end{array}
\]
Thus either the lower or upper nth-root limit being one recognizes convergence of this individual integer.

For the good direction, both conditional arms are individually Haar, so their grades have binomial marginals and their positive intercepts have uniformly bounded small-power moments. A union bound gives at least half the long prefixes with grade deficits O_w(√t) and bounded intercepts. Conditional independence of the two arms is unnecessary. The eleven-bit opposite-slope table supplies independent grades 4 through 7 for the two arms, while the total arm is fixed. Paired blocks let either arm gain 8 through 14 odds while the total gains exactly eleven. They close both deficits in O_w(√t) ticks.

At grade equality the two endpoints have an actual positive integer sum M. Its homogeneous term is at most the true total's state, hence at most two after its transient. Intercept growth makes log(2+M)=O_w(√t). Further eleven-tick blocks match the total's five or six odd departures and give M' < .356M+21. They contract into 1≤M≤65 in O_w(√t) ticks.

The finite ten-tick, five-odd carry graph sends every M in that interval to either cycle phase. The coordinator read and independently replayed the checker in normal and optimized Python. Both give at most four blocks to one and three to two. Three explicit padding words, with durations two, one and eleven, fill every remaining duration at least eleven while matching the total's actual phase and grade. Starting at t=⌊N−B_w√N⌋ therefore gives at least one N-bit extension of each good t-prefix. Distinct prefixes yield distinct extensions, proving the stated lower bound at every sufficiently large N.

For a bad total, each odd input is at least three, so
\[
1\le T^Nw\le w2^{-N}(10/3)^{Q_N(w)}.
\]
Its grade exceeds N/2 by a fixed linear amount eventually. One Haar arm's grade is binomial, and the elementary exponential-moment estimate gives the upper bound. Explorer B independently audited the complete good-side repair, exact padding, and bad-side bound, including the final addenda, and reported no correction.

## 5. An exact finite count and the remaining ordinary lower bound

For the actual total's grade g and carry C_w, let C_{N,g} be the set of carries of all N-bit words with g odd steps. Then
\[
2^Np_w(N)=\#\{(A,B)\in C_{N,g}^2:A+B=C_w\}.
\]
Fixed-grade carries distinguish the input residues even modulo 2^N: a carry A selects the unique residue −3^(−g)A. An exact carry sum selects complementary residues and gives literal endpoint addition. The converse follows by cancelling equal homogeneous terms. This is an ordinary integer representation count, not merely a congruence.

The preceding two-Haar-input recurrence gives infinitely many conditional returns for almost every binary total, by Fubini. Consequently ∑_N p_w(N)=∞ and limsup p_w(N)^(1/N)=1 for Haar-almost every total. No conclusion for every positive ordinary total follows from that null-set statement.

There is a sharper single-clock sufficient condition. For any fixed
\[
D>\bigl(\log2-\tfrac12\log(10/3)\bigr)^{-1}\approx10.97,
\]
take N=⌊D log X⌋. Every bad w in [X,2X] has a uniform linear excess in its grade and hence p_w(N)≤e^(−c_D N). A density-one subexponential lower bound at this single date on every large ordinary octave would exclude a nonstandard component: the cited ordinary fixed-target predecessor theorem gives any such component a fixed positive lower octave density. This lower bound is still open. Direct two-input comparison with uniform binary residues only supplies horizons with 2^N=o(X), far short of this ordinary clock.

## 6. Reciprocal pilots: the final simultaneous progression extension

Explorer A's af2ef7f244fee72e21723086beb3e639b586e626 extends the plateau theorem to any fixed finite degree list. For density-one denominator parameters m in every long interval, the actual pairs 3^(−md),3^((1−m)d) counted-merge while both are still nonintegral, for every listed d. Their first ordinary landing values therefore coincide. Restricting a cyclic binary rotation to the degree-d progression changes residue multiplicities by only a fixed d-dependent factor; a finite union bound is sufficient.

The signed linear pilot pair also counted-merges for density-one m. The required exceptional signed split at m=1 therefore cannot be recovered by intersecting those density-one supplies. Sparse first-integer changes still supply no uniform height or convergence bound. This qualification prevents the simultaneous pilot result from being mistaken for a proof of the finite dictionary's universal recurrence premise.

## 7. Final verification scope

The new exact prime example and fixed-sum cycle-repair outputs, source hashes and normal/optimized commands are in [the checkpoint 16 receipt](COORDINATOR_CHECKPOINT_16_REPLAY.json). The count remains 60 selected supporting arithmetic Lean roots, three universal signed roots, three separately attributed parallel square roots rebuilt locally, and one separately disclosed native-decision cover. None of the two closing asymptotic criteria, the binary recurrence theorem, or the uniform ordinary synthesis theorem is claimed kernel-verified.

All three explorer frontiers were committed by the end of the requested research window. The coordinator's final review, detached checkout gate, Git publication and readback are closing verification work. Full convergence remains open.
