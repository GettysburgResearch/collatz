# Exact whole-tree cover decisions at every simple date by forward parity jumps

**PROPOSED finite algorithm and written complexity theorem.** Let `T` be the positive shortcut map. For a fixed positive seed `x`, its true length-`N` parity word `w`, a positive target `b`, and a nonnegative integer budget `s`, the question is whether some true path from any positive `y` ends at `b` and has a word within `s` ordinary unit edits of `w`. There is no prescribed comparison depth. Set `s=min(s,N)` for the global search because the empty word is available.

Let `a` be the grade of `w`. All candidates are in the exact interval

\[
 1\le y\le Y=\left\lfloor b3^s\frac{2^N}{3^a}\right\rfloor. \tag{1}
\]

After preprocessing the native prefix, each **specified** candidate can be tested over all lengths `N−s,…,N+s` using `O((s+1)^2)` integer operations, independent of the horizon in this arithmetic model. The entire decision and recovery of a comparison source and length therefore cost

\[
 O\big(N+1+(s+1)^2Y\big) \tag{2}
\]

such operations. Constructing the successful comparison word from this source and length takes at most `N+s` further positive shortcut steps. Full alignment columns can then be reconstructed from the two known words by ordinary string dynamic programming. This optional last operation is outside (2). Arithmetic operand sizes are `O(N+s+log(x+1)+log(b+1))` bits. The native arrays use `O(N+1)` integer entries and the per-candidate search uses `O(s+1)` more. Complexity here counts operations on these integers, not bit operations on fixed-size machine words.

At **every date with distinct native departure states**, the actual candidate cap satisfies

\[
 Y\le bKx\,3^s/x_N \tag{3}
\]

for an absolute constant `K`. The harmonic argument alone gives the fully elementary substitute `K=N+1`. A short octave-packing calculation gives an absolute effective value as well. Thus (2) makes all these finite queries polynomial in `N` for fixed `x,b` and `s≤A log(N+1)` with any fixed `A`. No height record is required; the heights in the *middle* of the native or comparison word can be exponentially larger than its endpoints. The reverse automaton has different resource bounds, including a record-time bound uniform in the native initial value.

## Why the forward candidate interval suffices

The nominal forward multiplier of a word of length `m` and grade `k` is `3^k/2^m`. An edited column perturbs the nominal multiplier by a factor at most 3 in either direction, and the true comparator's nonlinear corrections are at least 1. Therefore `b≥y (3^a/2^N) 3^(−s)`. This familiar seed cap was used for a finite enumeration in [PR226](https://github.com/GettysburgResearch/collatz/blob/659b2cd58306ef98ba78571a73402f7da55d4107/reports/astra-unbounded-20261130/explorer_a/CRITICAL_RECORD_CHECK.md). On the native arm `2^N/3^a=(x/x_N)∏(1+1/(3x_i))` with the product over its odd departures. Distinctness gives (3) from the [elementary octave packing and source/clock tradeoff](../explorer_a/CHEAP_DATES_FORCE_STANDARD_BASIN_PEAKS.md); see also [the earlier elementary packing packet](https://github.com/GettysburgResearch/collatz/blob/aa6868996f6f30b12d91c367f7c6edcfd93784b2/research/astra-unconventional-20261126/boundary/TILTED_TRACE.md). The sharper translated-window theorem used in [PR224](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_b/ORDINARY_EDIT_DISTANCE_TO_INVERSE_TREES.md) is [Weaver P28 v3, Theorem 1](https://rstation.ai/problems/collatz/papers/28/v3).

For an explicit elementary constant in (3), keep the two exponential terms separate in the cited packing proof. The contribution of octave `[2^j,2^(j+1))` to the reciprocal sum over **all** departures is at most

\[
 j2^{-j}+3r_1^j+r_2^j,\qquad
 r_1=3^{3/5}/2,\quad r_2=(5/4)(2/3)^{3/5}.
\]

Indeed low-grade `j`-step images lie below `3·3^(3j/5)`. High-grade sources are bounded by the binomial moment at tilt `3/2`. Images `j` steps later from the nonterminal dates are distinct. Comparing fifth powers gives `r_1<29/30` and `r_2<50/51`. Adding the singleton octave `{1}` and the geometric sums gives total reciprocal load strictly less than `1+2+3·29+50=140`. Thus `K=exp(140/3)` suffices, with no external numerical computation. The algorithm uses the exact rational expression (1), not this large uniform constant.

## Constant-arithmetic longest common extensions

Precompute the true states `x_i`, grades `q_i` for the first `i` native bits, and the powers of 3 through `3^a`. At an aligned pair `(i,j)`, suppose `z=T^j(y)` is known. The common parity prefix starting at `x_i,z` has length

\[
 l=\min(N-i,v_2(z-x_i)), \tag{4}
\]

using infinity at zero. Indeed two ordinary starts agree in their first `l` parities exactly when their difference is divisible by `2^l`. One can prove this by one-step induction: matching even or odd branches reduce the binary valuation by one, since their homogeneous numerator factors are odd. The comparison state after any `0≤h≤l` steps of this agreement is

\[
 x_{i+h}+3^{q_{i+h}-q_i}\big((z-x_i)/2^h\big). \tag{5}
\]

So the entire matching run can be read in a fixed number of arithmetic and bit operations, even if it has thousands of symbols. The candidate trajectory outside the used alignments is not generated in the search.

## Furthest-reaching diagonals, including both terminal directions

Use the usual thresholded edit-distance wavefront (the furthest-reaching diagonal method of Landau and Vishkin), with the arithmetic extension above in place of a prepared text index. On diagonal `d=j−i`, let `F_e(d)` denote the maximum native index `0≤i≤N` such that `j=i+d≥0` and the two prefixes ending there have ordinary distance at most `e`. Store also the true comparator state at this `j`.

At layer zero extend `(0,0)` by (4). From layer `e−1`, allow staying put, a substitution, a deletion of one native letter, and an insertion of one comparator letter. For an operation consuming `(c,l)` native/comparator letters, the previous diagonal is `d+c−l`. If the stored predecessor is already at `N` and `c=1`, reduce its native index by one before the operation. Skip nonexistent or negative indices. Among the new positions on `d`, start at the greatest native index, then extend by (4) and (5). There are at most `2e+1` diagonals.

Two facts justify the maximum and the clipping. Along any fixed diagonal, the ordinary edit distance of prefixes is nondecreasing: in the standard three-neighbor recurrence the diagonal term at `(i+1,j+1)` is at least the cost at `(i,j)`, while each side neighbor is at most one *below* that cost and is charged one. Thus the downshift by one preserves the edit allowance. Any matching extension from a smaller feasible predecessor either stops before our chosen starting position or passes through it, after which the true words on this diagonal are identical for both proposals. An optimal alignment has a last charged column or is entirely matched, so the four proposals are complete.

A candidate succeeds if some diagonal reaches native index `N` with terminal comparator state **exactly `b`**. Every possible comparison depth with distance at most `s` is `N+d` for some `|d|≤s`; all are represented. Testing layers in increasing order gives the minimum cost for this candidate. Keeping the least cost over the full candidate interval gives the unrestricted answer. The program can shorten the interval if an incumbent has already lowered the remaining budget.

The clipped predecessor is the only place where the algorithm needs an earlier comparator state. Take `J=max(0,N−s−1)`. On first reaching raw comparator index `J` inside a chosen match, use (5) to obtain its actual state at `J`, then explicitly compute its short tail through `N+s`. If a single edit first reaches `J`, the same recording rule applies to the initial vertex of the following extension. From then on every requested one-step retreat from `i=N` lies within this cache, because its comparator index is `N+d−1≥J`. Until this window is first reached no retreat is needed. This costs at most `2s+2` cached values per candidate. It is important to retain the earlier physical height or recompute it: the inverse of the last comparator step need not be unique from its later height alone.

## Detected cycles at the original logarithmic scale

There is an all-date fixed-source polynomial conclusion also at repeated dates for the **original target 1 and budget `s≤3 ln(3) ln(N+1)`**. If a standard cycle has been reached, first check whether `3^a` divides `1−x_N`; this is the exact zero-edit criterion by (5) read backwards. Otherwise `x_N=2` costs exactly one by appending its native even step.

If the native prefix repeats and its eventual cycle misses `b`, let `U` be its preperiod, `P` the period, `h` its minimum and `k` its positive grade. Removing the preperiod turns any cost-`s` cover into a cover of the cycle tail of length `N−U` at cost `S=s+U`. Apply the elementary [PR224 matched-cycle run argument](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_b/ORDINARY_EDIT_DISTANCE_TO_INVERSE_TREES.md) using the following integer bound. With `Y` the larger of the two later heights at entry to a backwards matching run, and `r=P ln2/(k ln3)`, the run length is at most `P+r log₂Y`. After the run and one edit, the new log height is at most `P+1+r log₂Y`: insert the length bound into `log₂ Y+k log₂3+l(1−k log₂3/P)+1` and cancel `k log₂3`. The positive cycle product gives `1<r≤1+1/(3h ln3)<R=1+1/(3h)`. Neither arm can meet the other because the tail cycle misses `b`.

Initialize `u=ceil(log₂(max(b,max cycle)))` and `L=S`. Repeat `S+1` times: add `P+ceil(Ru)` to `L`, then replace `u` by `P+1+ceil(Ru)`. If `N−U>L` then every original alignment exceeds budget. This sufficient exclusion can be evaluated by rational integer arithmetic. For fixed cycle, `L=O_{cycle,b}((S+1)R^(S+1))`. For a nonstandard cycle with `b=1`, `h≥3` since 2 reaches 1, giving `R≤10/9`. Thus the displayed test eventually succeeds for `s≤3 ln3 ln(N+1)`, since `3 ln3 ln(10/9)<1`. A finite number of earlier cycles queries that fail this sufficient test can still be decided by the full exhaustive (1)–(2). This yields polynomial-in-`N` time **for each fixed positive `x`**, with no uniform onset or polynomial bound in the bit length of `x` claimed across unknown cycles. None of these finite decisions implies a universal positive covering answer.

[Implementation](parity_jump_cover.py) · [Independent replay](check_parity_jump_cover.py) · [Landau and Vishkin, *Fast Parallel and Serial Approximate String Matching*, Journal of Algorithms 10 (1989)](https://doi.org/10.1016/0196-6774(89)90010-2).
