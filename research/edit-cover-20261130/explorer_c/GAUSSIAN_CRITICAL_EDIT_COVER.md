# Gaussian ordinary cover law on the critical clock

**Written theorem with explicit external distributional inputs.** Put

\[
 L=\log X,\quad \nu=\log2-\tfrac12\log3,\quad H=L/\nu,
 \quad \lambda=1-\nu/\log2=\frac{\log3}{2\log2}.
\]

Take an integer uniformly in the ordinary octave `[X,2X)` and follow its positive shortcut trajectory. Let `τ` be the actual first visit to 1, possibly infinite, and `D_x(N)` the full ordinary edit distance from its first `N` parities to the words of all positive paths ending at 1. Write `h` for the natural density of the basin of 1, and `v>0` for the variance coefficient of Leen’s first-hit normal law on that basin. For each fixed real `t`, choose `N=floor(H+t sqrt(vL))`. For **every** integer radius `s=s(X)≥1` with

\[
                \lambda^s\sqrt L\longrightarrow\infty,\tag{1}
\]

one has the following approximation as an event on actual starts and its probability consequence:

\[
 \Pr\big(\{D_x(N)\le s\}\mathbin{\triangle}\{\tau(x)\le N\}\big)\longrightarrow0,
 \qquad \Pr(D_x(N)\le s)\longrightarrow h\Phi(t).\tag{2}
\]

In particular radius one suffices for the complete limiting curve. Condition (1) allows a radius within an arbitrary additively diverging amount below `log(log X)/(2 log(2 log2/log3))`. No source basin or terminal clock is revealed to the finite edit test. Every comparison in its event uses an actual positive path ending exactly at 1. All limiting probabilities concern **changing integer starts**. The scalar `h` is undetermined here.

## A deterministic contraction for an alignment with no physical meeting

Let `x_i=T^i(x)`, `0≤i≤N`, and put

\[
 E=\max\!\left(0,\max_{0\le i\le N}\{\log x_i-\nu(H-i)_+\}\right)
   +\sum_{\substack{i<N\\x_i\ {\rm odd}}}\log\bigl(1+1/(3x_i)\bigr).
 \tag{3}
\]

Consider an alignment costing at most `s` against a positive trajectory `y_j`, of arbitrary depth `m`, with `y_m=1`. At every alignment vertex `(i,j)`, the ratio between the nominal multipliers of the two suffixes lies in `[3^{-s},3^s]` because matches preserve them and each edit changes the ratio by a factor between `1/3` and `3`. Positivity on the comparison side gives

\[
 y_j\le 3^s x_i\, x_N^{-1}
     \prod_{k=i,\ x_k\,\mathrm{odd}}^{N-1}(1+1/(3x_k)).\tag{4}
\]

Suppose that no aligned vertex has `x_i=y_j`. A matching run of length `l` beginning here has `2^l | x_i-y_j`, by the finite parity code. Thus `l log2 ≤ log(max(x_i,y_j)) ≤ ν(H-i)_+ + E+s log3`. If `R=(H-i)_+`, every such run, followed by at most one charged column, leaves

\[
              R'\ge\lambda R-B,\qquad B=1+(E+s\log3)/\log2.\tag{5}
\]

Decompose into at most `s+1` runs, allowing zero runs between consecutive edits and one final run. Iteration gives

\[
                (H-N)_+\ge \lambda^{s+1}H-B/(1-\lambda).\tag{6}
\]

This implication uses no stochastic inputs. If any aligned vertex is a meeting, the native path reaches 1 in at most `i+m-j≤N+s` steps, by determinism and the suffix length imbalance bound. Conversely `τ≤N+s` gives `D_x(N)≤s`: if the first arrival is still ahead, append precisely the missing `τ−N` native steps; if it has occurred, end at the current 1 or append one native step from 2. This uses `s≥1` and the standard cycle specifically. Thus, outside the no-meeting exception, the entire event equals the finite certificate `τ≤N+s`.

## Fixed radii need only the 2024 trajectory envelope

For any **fixed** `s≥1` and every deterministic date `N=H+o(L)`, one already has

\[
 \Pr\big(\{D_x(N)\le s\}\mathbin{\triangle}\{\tau(x)\le N+s\}\big)\longrightarrow0.\tag{7a}
\]

This event approximation uses **only** Inselmann’s Theorem 1.1 (2024) and the elementary deterministic argument above. It uses neither Gaussian clocks nor any minimum or basin-density theorem. Indeed, up to `floor(H)` the upper and lower in the simultaneous height envelope say `log x_i=L−νi+o_P(L)` uniformly; the theorem for the variable horizon `(log x)/ν` covers `floor(H)` throughout the octave. For any fixed `δ>0` the earlier segment `i≤(1−δ)H` therefore has exponentially large minimum with probability tending to one. Its sum of log corrections is `o(1)` there. The remaining `δH+o(L)+O(1)` departures cost at most this count times `log(4/3)`. Letting `δ` decrease to zero bounds the total correction by `o_P(L)`. If `N>H`, the remaining `o(L)` steps preserve the log-height upper excess `o_P(L)` by `x_{i+1}+1≤(3/2)(x_i+1)`. Thus `E=o_P(L)`. At a fixed radius the first term on the right of (6) is a positive constant times `L`, and its left side is `o(L)`. A no-meeting alignment consequently has vanishing probability, proving (7a). [Inselmann, *An approximation of the Collatz map and a lower bound for the average total stopping time*, Theorem 1.1](https://arxiv.org/abs/2402.03276v3).

## The ordinary height envelope through the critical date

We detail the external inputs because tightness on the critical scale is stronger than a first-order descent statement. Let `a(x)` be the global minimum, attained first at `τ_*`. We use the tight minimum law and upper centered pre-minimum height bound

\[
 a(x)=O_{\Pr}(1),\qquad
 \max_{0\le i\le\tau_*}\bigl(\log(x_i/x)+\nu i\bigr)=O_{\Pr}(\sqrt L).
 \tag{7}
\]

These conclusions of David Leen’s *Brownian motion in Collatz orbits* are specified explicitly in Weaver P215 §8 for ordinary uniform positive integers and transfer to our octave by bounded sampling weights. We also use the fixed-target conditional normal first-hit law as quoted in the proof of Corollary 8a there for proportional intervals, and Leen’s first-hit law on the basin of 1 as stated explicitly by Weaver P221. We inspected those precise restatements. We have not independently verified the source proofs of Leen’s preprints. [Weaver P215 v1, Corollary 8a and §8](https://rstation.ai/problems/collatz/papers/215/v1) · [Leen, *Brownian motion in Collatz orbits*, v2](https://doi.org/10.5281/zenodo.23269488) · [Weaver P221, *Finite reach-one certificates*](https://rstation.ai/problems/collatz/papers/221) · [Leen, *A Gaussian law for Collatz total stopping times*, Theorem 1.1](https://doi.org/10.5281/zenodo.23046896).

First, `(H−τ_*)_+=O_P(sqrt L)`. Indeed truncate `a(x)` to a fixed finite set by (7). For each fixed ternary-unit minimum `a`, the cell `a(x)=a` lies in the basin of `a` and its first visit is `τ_*`. A lower tail bound on the whole basin's conditional first-hit clock adds at most its unconditional mass; the fixed-target CLT centered at `H+O(1)` supplies tightness on the stated scale. If `3|a`, the only positive predecessors ever reaching `a` are `2^k a`, since an odd image is never divisible by 3. They have zero octave density. First discard a small tail of minima, then apply the finite collection of clock tail estimates; no conditioning independence is needed.

Through `τ_*`, (7) bounds the positive excess in (3) by `O_P(sqrt L)`, since `log x=L+O(1)`. Before this first minimum, departure states are distinct: any earlier repeat would put the future path on an already traversed cycle. For `j` distinct positive states their reciprocal sum is at most `1+log(j+1)`. Applied only to dates before `min(τ_*,N)`, this bounds their log corrections by `O(log(N+1))`. After the minimum and through `N`, there are at most `(N−τ_*)_+=O_P(sqrt L)` additional steps. Their corrections are each at most `log(4/3)`, and `x_{i+1}+1≤(3/2)(x_i+1)` bounds their log heights by `log(a+1)+O_P(sqrt L)`. This proves

\[
                             E=O_{\Pr}(\sqrt L).\tag{8}
\]

At the critical date `(H−N)_+=O_t(sqrt L)`. Condition (1) implies `s=O(log L)`, while `λ^{s+1}H/sqrt L→∞`. Hence (6) is incompatible with (8) except on a set of octave probability tending to zero. Every cheap alignment on the remaining starts has a meeting. For completeness a cover always attains its cost, since the possible integer costs form a nonempty set, including the cost of deleting the whole word.

Finally the octave mass of `N<τ≤N+s` tends to zero by the continuous normal conditional law and `s=o(sqrt L)`; the event `τ=∞` is outside this band. Leen’s theorem on ordinary starts gives octave mass of `τ≤N` tending to `h Φ(t)` by subtracting cumulative counts at both ends, squeezing the change `log x−L=O(1)` uniformly in the octave. This proves (2).

## Comparison with the adjacent clock results

The earlier [precritical and supercritical theorem](../explorer_b/ORDINARY_EDIT_CLOCK_TRANSITION.md) identifies linear separation below the clock and the limiting basin proportion above it. The independent [critical positive-population theorem](../explorer_b/CRITICAL_CLOCK_EDIT_POPULATIONS.md) constructs a positive proportion of actually terminating starts whose optimal distance at any prescribed central shift is of order `sqrt(log X)`, as well as a positive bounded-distance population. Its stronger conclusion about that separated population relies on different precursor-count inputs. Formula (2) describes the whole low-distance mass and identifies it with an observable finite first-hit event up to zero limiting probability. None of these theorems proves that `h=1` or supplies an all-date cover for each fixed seed.
