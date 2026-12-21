# Which computations would matter for a fixed positive input?

Source review, 20 December 2026. Here $T$ halves even inputs and sends odd ones to $(3x+1)/2$. Write $L(x)$ for ordinary binary length. No external proof or Lean build has been certified here.

## Principia and the choice of certificate

The [Principia project](https://principia-math.com/projects/21101d29c1c16bddbe4be7f9951c8db5/humans) has a [public archive](https://github.com/PrincipiaMathOrg/collatz/tree/510467f1350a1c5076a11d21118dc9fefcee12b7) tied to the same project identifier. This review covers Anton Shakov's July–August campaign as archived on 11 November. The live human discussion was inaccessible. Do not infer coverage of later work.

- [Campaign digest, rounds 42 and 69](https://github.com/PrincipiaMathOrg/collatz/blob/510467f1350a1c5076a11d21118dc9fefcee12b7/campaign/rounds/RESULTS.md). Any $k$ departure bits can be realized by choosing a residue modulo $2^k$. This follows inductively because toggling the next seed bit changes the next state by an odd number. A search for arbitrarily long growing words with unrestricted seed length therefore has a trivial solution. For instance $T^j(2^k-1)=3^j2^{k-j}-1$ through $j=k$. For each fixed positive seed the high bits are eventually all zero. A search needs to enforce that boundary, and to follow the **same** seed across scales.
- [Research notes, adaptive jump](https://github.com/PrincipiaMathOrg/collatz/blob/510467f1350a1c5076a11d21118dc9fefcee12b7/RESEARCH_NOTES.md). The proposal is to iterate $J(x)=T^{L(x)}(x)$ a bounded number $B$ of times until it drops below the initial $x>1$. This is open. A useful distinction is that $L(Tx)\le L(x)+1$, so the first $B$ jumps use at most $(2^B-1)L(x)$ shortcuts in total. A drop at a jump endpoint implies a linear first-descent bound. A first descent somewhere inside a jump can be missed by its endpoint.
- [Round 67 of the digest](https://github.com/PrincipiaMathOrg/collatz/blob/510467f1350a1c5076a11d21118dc9fefcee12b7/campaign/rounds/RESULTS.md). Seek a positive summable weight $w$ on $X=\{3,4,\ldots\}$ satisfying $\sum_{x\in X:T(x)=y}w(x)\le w(y)$ for each $y\in X$. Deleting the $1,2$ cycle matters. On the full graph the two inequalities at 1 and 2 would give $w(1)\ge w(2)\ge w(1)+w(4)$.

Here is a direct check of the last criterion. Along a path staying in $X$, weights never decrease. Summability bounds the number of distinct states on that path, forcing a cycle. A cycle would have an odd member $a$ with $y=T(a)$, so $2y$ is an extra incoming predecessor. A cycle has only one predecessor of $y$ on itself. The positive weight from $2y$ forces a strict increase around the cycle, impossible. Conversely, assuming every orbit reaches $\{1,2\}$, let $h$ count the steps to that first entrance. Then $w(x)=q^{h(x)}$ works for $0<q<1/2$ since there are at most two predecessors per state. Level $r$ has size at most $2^{r+1}$, giving summability. A useful complexity target is a representation of $w$ whose local inequalities admit verification **without knowing** $h$.

## Busy Beaver and feedback

The [Busy Beaver wiki's Collatz-like examples](https://wiki.bbchallenge.org/wiki/Collatz-like) illustrate how to prove that a family of machine configurations returns to a similar configuration with a new integer parameter. In the Hydra example the first register evolves by $a\mapsto\lfloor3a/2\rfloor$ while the second tracks a parity-dependent balance. Halting depends on the balance. The first register alone does not implement $T$. The [generalized problem](https://wiki.bbchallenge.org/wiki/Generalized_Collatz_Function) also permits changing the branch rules.

A proposed simulation in ordinary Collatz should specify the following.

1. Encode a configuration as a **finite positive integer**. State exactly which set of configurations is invariant.
2. Prove a return rule under actual iterations with a positive integer step cost. The output must encode the next configuration without any further choices of input digits.
3. For a proposed counterexample, prove an infinite chain of returns that stays outside $\{1,2\}$. This set is forward invariant, so avoiding it at unbounded return times also rules out entry in between.

A simulation in the opposite direction, or a collection of simulations with a different seed for each deadline, does not meet these conditions.

## The three-body analogy and the time encoding

[Doron-Arad and Mossel, arXiv:2612.22767v1](https://arxiv.org/abs/2612.22767v1) report PSPACE-hardness of approximating distances for rational initial data, including planar collision-free instances at a fixed prediction time. Their reduction encodes logic into gravitational deflections. The discrete Collatz clock has a separate cost per iteration.

For positive $x$, consider the following two Boolean questions with a **binary** time input $t$.

| Question | A sufficient assumption for membership in P |
|---|---|
| Is $T^t(x)$ odd? | A universal polynomial in $L(x)$ bounding the first hit of 1 |
| For $x>1$, is there a $1\le j\le t$ with $T^j(x)<x$? | A universal polynomial in $L(x)$ bounding first descent |

Under the respective hypothesis one need only simulate through the earlier of the requested time and the polynomial deadline. After reaching 1 the phase follows from one bit of the remaining clock. The bit-length bound above makes every simulated operation polynomial cost. With unary time both questions are unconditionally in P. PSPACE-hardness under polynomial-time reductions for either binary-time question would therefore rule out the corresponding polynomial bound if $\mathrm{P}\ne\mathrm{PSPACE}$. Long finite transients would remain compatible with universal convergence. No such hardness is asserted here.
