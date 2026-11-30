# Two finite cover dates force an actual descent

**Elementary written theorem.** Fix a positive ordinary seed `x≥2`, an integer edit budget `s≥0` with `x≥2(s+1)`, and any integer `m≥log₂ x`. Define

\[
 H=2\{s+(s+1)[2s+\max(m,2s)]\}+1,\qquad
 j_*\in\mathop{\mathrm{argmax}}_{0\le j\le H} T^j x.\tag{1}
\]

If the two unrestricted positive-tree queries `D_x(H)≤s` and `D_x(j_*)≤s` are true, then the *actual native trajectory* either visits 1 by `H+s` or falls strictly below `x` by `H`. Here comparison paths can have arbitrary positive starts and any depths. No cap on comparator heights is part of the hypotheses. This is a sufficient finite test; neither the hypotheses nor a universal logarithmic upper bound have been established for every seed.

In particular any fixed `C>0` and a routine small-seed verification reduce a sufficient global conjecture to just **two specified queries** at each remaining seed, with `s=ceil(C log x)`, `m=ceil(log₂x)` and native lengths `O_C((log x)^2)`. If their answers are always affirmative then every seed converges, by induction on the ordinary positive integer. A single record query would not bound every matching run in the final word; the second query is at the end of the same horizon. The record may equal either endpoint, or may coincide with that second date.

## The short physical descent test

For a true path segment from `a` to `a'` let `G=3^q/2^k` be its nominal gain and `C=prod(1+1/(3z))` over its odd departures. Then `a'=a G C`. On an edit of either word its nominal gain changes by a factor between `1/3` and `3`. Write `x_i=T^i x` and `M=x_{j_*}`.

Suppose there is no native descent below `x` through date `H`. Every native subsegment in this interval has `C≤e^E`, `E=H/(3x)`. From a cover of the record at cost `s`, its comparator starts at an integer at least 1, has nonlinear factor at least 1, and ends at 1. Thus `M≤e^E 3^s x`. Take any cost-`s` cover of date `H`. At an aligned vertex `(i,j)` its comparison height satisfies `y_j≤e^E3^s x_i/x_H`, by applying the same nominal-gain argument to the suffix ending at 1. Since `x_H≥x`, every native and comparison height at those vertices is bounded by

\[
          e^{2E}3^s\max(x,3^s).\tag{2}
\]

If any aligned heights agree, the native trajectory subsequently reaches 1 by date `H+s` because the remaining two lengths differ by at most `s`. Otherwise, at the beginning of a matched run of length `l`, the nonzero integer difference is divisible by `2^l`. Its absolute value is at most (2). With `log₂3<2`, this gives

\[
 H\le s+(s+1)\left[2s+\max(m,2s)+\frac{2H}{3x\log2}\right].\tag{3}
\]

Indeed at most `s` native symbols belong to charged columns and the rest lie in at most `s+1` matching runs. By strict convexity of the reciprocal function, `log 2=∫₁² du/u>2/3`. Therefore the coefficient `2(s+1)/(3x log2)` is below `1/2` for `x≥2(s+1)`. Inequality (3) contradicts (1), proving the theorem. The argument accommodates a repeated state or a cycle without relying on any conjecture about it.

## What a uniform fixed-source potential would already imply

For an actual standard seed put `τ=τ₁(x)` and `F(x)=sup_{N≥0}D_x(N)`. This is a finite attained integer since `D_x(N)≤1` for every `N≥τ`. Let `K` be any universal correction bound on ordinary *simple* positive path segments, supplied by the elementary octave packing. In particular `K=exp(140/3)` suffices. Set `s=F(x)`. Then

\[
 \tau(x)\le 2s+1+(s+1)\bigl[\log_2 x+2s\log_2 3+2\log_2 K\bigr].\tag{4}
\]

For `τ≤s+1` this is immediate. Otherwise choose `N=τ−s−1`. The native path through `N` is simple. Every prefix of it has an ordinary comparator of cost at most `s`, so the record argument gives `x_i≤Kx3^s` for all `i≤N`. The comparator at date `N` has `y_j≤K3^s x_i/x_N≤K²x3^{2s}`. A physical meeting would force `τ≤N+s=τ−1`. Chopping at edits as above now gives (4). [Elementary simple-segment correction bound](../explorer_a/CHEAP_DATES_FORCE_STANDARD_BASIN_PEAKS.md) · [One explicit effective constant](ALL_DATE_FORWARD_PARITY_JUMPS.md).

In particular `F(x)=O(log(x+1))` across all positive seeds would imply convergence (by the known fate separation) and `τ(x)=O((log(x+1))²)` uniformly. On the standard basin the elementary converse comparison is `F(x)≤max(1,ceil(τ(x)/2))`: for `0≤N≤τ` one can delete the entire prefix or append its actual remaining native tail, and after the hit one edit suffices. Hence a uniform logarithmic bound on the total stopping time would suffice for this fixed-source potential. Inequality (4) also supplies an unconditional lower bound on the edit maximum of every particular *long but eventually terminating* source.
