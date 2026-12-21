# Uniform tail bound on a finite simple segment

This is the compactness input for the unrestricted comparison. It follows the
dyadic counting idea of [#252, ESCAPE](https://github.com/GettysburgResearch/collatz/tree/38e099e37705d8034fb46dd2f848aefb5ed1349e/research/survival-mixing-20261220)
with a single integer moment instead of asymptotics. The bound holds uniformly
even when the segment has a periodic continuation. Notation is as in [CLOCK](CLOCK.md).

**Theorem.** If $E_i(y)$ for $0\le i<n$ are distinct and positive then for all $m\ge0$

$$
 \sum_{\substack{i<n\\E_i(y)\ge32^m}}\frac1{E_i(y)}
 \ \le\ 6000\left(\frac{243}{256}\right)^m.
$$

**Proof.** On every interval of length $2^k$ the sum of $2^{Q_k(x)}$ is $3^k$.
Indeed inputs $x$ and $x+2^k$ have the same count and their images after $k$
steps differ by $3^{Q_k(x)}$, by iterating the two affine branches.
Their next parities are opposite, giving the induction multiplier 3.

Count the dates with inputs $x<32^{m+1}$. Those with $Q_{5m}(x)\ge3m$
cost at least $8^m$ each in the moment at $k=5(m+1)$, so there are at most
$243^{m+1}/8^m$. For the others, $E_{5m}(x)<32\cdot 27^m$ by
[the integer upper bound](../winners/Align.lean) (theorem *below*). The
images are distinct except possibly at the last $5m$ dates, which can be
charged separately. Thus the whole count times $8^m$ is at most

$$
 243^{m+1}+(32\cdot 27^m+5m)8^m\le280\cdot243^m.
$$

On the shell starting at $32^m$, divide by $32^m$ and sum the geometric
bound over the remaining shells. The constant 6000 is rounded up.

[Packing.lean](Packing.lean) proves *tailBound* over the repository's shortcut
map and count in [Align.lean](../winners/Align.lean). Only a finite induction
up to the largest value visited is needed. The proof makes no assumption
about the eventual behavior of the orbit.
