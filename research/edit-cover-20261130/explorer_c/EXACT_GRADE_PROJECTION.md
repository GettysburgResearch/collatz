# The sharp grade projection of ordinary inverse-tree edit distance

**PROPOSED written theorem.** Use the positive shortcut map `T(n)=n/2` on even inputs and `T(n)=(3n+1)/2` on odd inputs. The language `L_b` contains the raw parity words of every positive ordinary trajectory ending at `b`, including the empty word and all possible depths. Distance is the minimum ordinary unit-cost Levenshtein distance to `L_b`. All logarithms below are natural. The proof is elementary.

For integers `N≥0` and `0≤q≤N`, define

\[
 M_b(N)=\max_{T^Ny=b} Q_N(y),\qquad
 E_b(N,q)=\min_{|w|=N,\ |w|_1=q} d(w,L_b),
\]

where `Q_N` counts odd departures. There is at least the ancestor `2^N b` and every ancestor is at most `2^N b`, so the maximum exists.

## Exact grade envelope

\[
 \boxed{E_b(N,q)=(q-M_b(N))_+.} \tag{1}
\]

In particular `d(1^N,L_b)=N−M_b(N)`. Every binary word in this minimization has a positive ordinary finite realization. Different choices of horizon or arrangement can use different initial integers.

First align `1^N` to any positive comparator word `v` of length `m` and grade `k`. If `m≤N`, their distance is `N−k`: match all `k` ones, substitute for the `m−k` zeros, and delete the remaining `N−m` symbols. If `m≥N`, the distance is `m−min(k,N)`. This follows by preserving as many as possible of the `N` ones while inserting the required `m−N` bits, with any shortfall of ones paid by substitutions. For the matching lower bound when `m≤N`, each original one not copied must be deleted or substituted. When `m≥N`, every output zero must be inserted or substituted, and the length difference requires at least `m−N` edits.

For `m≤N` prepend `N−m` zeros to `v` by doubling its initial state backwards. For `m≥N`, take its final `N` bits. Both constructions are genuine depth-`N` paths to `b`. Thus `k≤M_b(N)` in the first case and `k−(m−N)≤M_b(N)` in the second. The displayed distances are at least `N−M_b(N)` in either case. Equality is attained by any word realizing the maximum at depth `N`. By the triangle inequality from `1^N`, every length-`N` word of grade `q` now has distance at least `q−M_b(N)`.

To attain (1) for `q≤M_b(N)`, take a maximizing depth-`N` word, remove letters from its beginning until exactly `q` ones remain, and prepend enough zeros to restore length `N`. At `q>M_b(N)` flip any `q−M_b(N)` zeros in a maximizing word. The new binary word has the required grade and an explicit comparison at cost exactly the lower bound. Finite realization follows by parity coding: each prescribed binary word specifies a residue class modulo `2^N`, via inversion of its successive affine branches modulo descending powers of two. A positive representative exists, including the all-zero word.

## The asymptotic grade ceiling equals an extremal first-hit statistic

Specialize to `b=1`. For each ordinary `y` in the standard basin write `τ(y)=min{t:T^t(y)=1}`. Define

\[
 \Gamma=\limsup_{y\to\infty,\ \tau(y)<\infty}\frac{\tau(y)}{\log y},
 \qquad \rho=\frac{\log 2}{\log3},\quad
 \chi=\limsup_{N\to\infty}\frac{M_1(N)}{N}.
\]

Powers of two give `Γ≥1/log 2`. Allow `Γ=∞` and set `1/∞=0`. Then

\[
 \boxed{\chi=\max\!\left(\tfrac12,\rho-\frac1{\Gamma\log3}\right).} \tag{2}
\]

At a first hit, put `t=τ(y)>0`, `a=Q_t(y)` and let `C` be the product of `1+1/(3u)` over odd departures before this hit. Multiplying the shortcut step formulas gives

\[
 \log y=t\log2-a\log3-\log C,\qquad 1\le C\le t+1.
\]

For the upper bound, the positive departure heights are distinct before first hit. Their product is bounded by sorting the occupied odd heights increasingly as `u_j≥j` and using `∏(1+1/j)≤t+1`. Thus `log C/t→0` as `t→∞`. A first-hit time tends to infinity along any sequence `y→∞`, since `y≤2^t`. Conversely, unbounded first-hit times force unbounded starting values because finite sets contain only finitely many first hits. Taking upper limits of `a/t` over first-hit words gives the second entry of the maximum in (2).

A word ending at 1 consists of its initial first-hit word followed by whole laps `10` starting at 1. Thus its grade ratio is a length-weighted mean of the first-hit grade ratio and `1/2`. If first-hit times are bounded in a sequence with total lengths growing, their contribution vanishes. Otherwise the eventual upper bound is the maximum in (2), using the first-hit formula. Conversely one may use arbitrarily many pure cycle laps and all first-hit words. This proves (2).

For a fixed ordinary source `x` let `D_x(N)=d(w_N(x),L_1)`. Then

\[
 \liminf_{N\to\infty}D_x(N)/N\ \ge\
 \left(\liminf_{N\to\infty} Q_N(x)/N-\chi\right)_+. \tag{3}
\]

For any escaping ordinary source the first term inside parentheses is at least `ρ`, since its positive departures are all distinct and `T^N(x)≥1` yields `Q_N(x) log3≥N log2−log x−log(N+1)`. Hence if `Γ<∞`, all escaping seeds would have an all-date linear lower rate of at least `min(ρ−1/2,1/(Γ log3))`. Conversely, a single escaping seed admitting even a subsequence of sublinear covers forces `Γ=∞`. These are conditional assertions. Neither the value of `Γ` nor a universal upper cover is determined. For a periodic seed, (3) instead uses its actual period grade divided by its period length.

## Scope and comparison

Applegate–Lagarias identify the relation between ones-ratio and first stopping at 1 when studying a lower bound on total stopping times. Their terminology is *total stopping time*. The first-hit formula above is a direct multiplication and we need no numerical extremal certificate. Equation (1) treats the full Levenshtein language over all depths and is sharp end to end when the order of the queried word is free. For one fixed native word, throwing away its order can only supply the lower bound, even in a grade layer where (1) is zero. [Applegate and Lagarias, *Lower bounds for the total stopping time of 3x+1 iterates*, Mathematics of Computation 72 (2003)](https://arxiv.org/abs/math/0103054).

The whole-tree distance and record-time separation are from [PR224 at its frozen source](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_b/ORDINARY_EDIT_DISTANCE_TO_INVERSE_TREES.md). The separate [PR226 changing-source theorem](https://github.com/GettysburgResearch/collatz/blob/659b2cd58306ef98ba78571a73402f7da55d4107/research/astra-unbounded-20261130/explorer_a/CONVERGENT_RECORDS_FAR_FROM_THE_TREE.md) constructs many convergent critical bounded-record sources with large actual distance. It addresses an extremum in the opposite direction within a restricted trajectory family. No general priority claim is made.
