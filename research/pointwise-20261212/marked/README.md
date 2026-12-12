# A bound in every translated interval

**Lean checked.** Use the positive shortcut map $T$ with $T(2n)=n$ and $T(2n+1)=3n+2$. Fix any forward-invariant set $B$ on which $T$ is injective. For example take every cycle together with one simple forward ray in each infinite component. Write $B_d$ for the starts reaching $B$ with at most $d$ odd departures, with no bound on intervening even steps. Mark $x$ if it can reach $B_d$ without ever going below $x$ through that visit.

Write $k=64t$ for $t\ge1$, $A=4060000000000000000$ and $V(k,d)=\sum_{i=0}^d\binom{k}{i}$. In every interval $[b,b+2^k)$ of natural numbers the count of marked starts is at most

$$
 k+1+A^t+3 A^t(39t+1)(k+1)^3 V(k,d).
$$

See [Window.lean](Window.lean), theorem `Kepler.Marked.uniform_near`. This includes the case of histories with a growing allowance $d$. For fixed $d$ the bound saves a power since $A<2^{64}$. The condition on the minimum is essential. Even if all orbits hit $B$, the bound need not control the number of all starts drawn to it.

The files come from the work on [PR 231](https://github.com/GettysburgResearch/collatz/tree/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler). Marked is unchanged. Uniform and Window are surviving revisions outside that checkout. They factor the proof into a high-count cutoff, a bound on distinct pairs consisting of endpoint and odd count, and a bound for histories of low odd count. These three files form their own import root. Do not combine the two versions of Uniform in a single build.

## Replay

Use Lean 4.36.0 and Mathlib commit `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. In this directory in an environment with Mathlib and its dependencies on LEAN_PATH run

```sh
export LEAN_PATH=.:"$LEAN_PATH"
lean -o Marked.olean Marked.lean
lean -o Uniform.olean Uniform.lean
lean -o Window.olean Window.lean
```

All three commands succeeded in an isolated directory. The printed axioms of `uniform_near` were `propext`, `Classical.choice` and `Quot.sound`. The deeper asymptotic claims in the earlier [history note](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/LABELS.md) have additional inputs and are outside this replay.
