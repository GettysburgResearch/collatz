# A single first-descent bit certifies a hit of one

**PROPOSED with a Lean-checked core.** The shortcut is $T(2z)=z$, $T(2z+1)=3z+2$. Let $\tau(x)$ be the first time $T^j x=1$, allowing $j=0$, and infinity if absent. Let $G(X)$ ask whether any of the first $\ell(X)$ positive iterates is strictly below $X$, with $\ell$ the ordinary binary length. The two predicates concern different launches.

This uses the initial-ascent encoding of [PR 249, Equivalence](https://github.com/GettysburgResearch/collatz/blob/c47976b92804bc5cba8504d6ce9405892adf6564/research/circuit-memory-20261220/EQUIVALENCE.md). A fixed choice of the clock and a direct comparison of two positive trajectories give the following deterministic one-bit implication in both directions, with an uncertainty interval. This is separate from the [exact finite search using multiple queries](RECORDS.md).

## 1. The encoder and the gap

Write $2^k\le x<2^{k+1}$. Choose any integer $m\ge32$ with $2m\ge k$, and any high word $2^b\le H<2^{b+1}$ with $8b\le m$. Taking $H=1$ always works. Set
$$
 z=2^{2m-k}x,\qquad
 1\le u\le 2^{12m},\qquad 3^{4m}u\equiv z+1\pmod{2^{12m}},
 \qquad X=2^{4m}(u+2^{12m}H)-1.
$$
The positive residue $u$ is unique because 3 is odd. All parameters of the encoding are explicit, with no unknown orbit information required. The length is exactly $16m+b+1$.

**Theorem.** For each such choice, independently of the extra high digits,
$$
 \boxed{\quad[\tau(x)\le8m+k]\ \Longrightarrow\ G(X)=1\
             \Longrightarrow\ [\tau(x)\le10m+k+100].\quad}        \tag{1}
$$
In particular, for each **fixed** $x$ the following are equivalent.

* $x$ reaches 1.
* One permitted encoding has $G(X)=1$.
* For every sufficiently large $m$, **all** permitted high words give $G(X)=1$.

An infinite failure gives zero on the entire family from the start. A single zero need not certify anything beyond the lower time bound. The family changes with $m$ but the source $x$ does not.

The proof does not establish universal acceptance. For example it remains open whether an arbitrary fixed $x$ ever has a yes answer. It also does not claim a speedup by simulating the longer launch.

## 2. Why the intervals separate

Write $Z=T^{4m}X$. The first $4m$ steps are odd, with
$$
 Z+1=3^{4m}(u+2^{12m}H),\quad Z=z+2^{12m}J,\quad J\ge0,\qquad
 A X\le Z\le2AX,\qquad A=(3/2)^{4m}.
$$
For the next $12m$ steps $Z$ and $z$ have identical branch choices, and $Z_i=T^i Z\ge z_i=T^i z$. When the smaller state is at least 32, comparison on the same branch gives
$$
 \frac{96}{97}\frac{Z_i}{z_i}\le\frac{Z_{i+1}}{z_{i+1}}\le\frac{Z_i}{z_i}.
$$
The upper bound holds at every positive height.

If $z_i=1$ for some $i\le10m$, then $Z_i\le 2AX/z$. It has enough common steps left to follow $m$ laps of $1,2,1$. Each lap multiplies its difference from 1 by $3/4$. Since $z\ge4^m$,
$$
 Z_{i+2m}\le1+2(243/256)^m X<X .
$$
On the other side, if $z$ avoids 1 through $12m+100$, every $z_i$ through $12m$ is at least 32 by the finite check of small starts. Therefore throughout the copied interval
$$
 Z_i\ge 32(96/97)^{12m}AX/(2\cdot4^m)\ge 2^{b+1}X .
$$
For the last inequality use $81\cdot96^{12}/(64\cdot97^{12})>11/10$ and $(11/10)^8>2$. Even $b+1$ further halvings cannot give a strict drop. Finally, the padded source $z$ takes exactly $2m-k$ initial halvings to reach $x$, with no earlier hit. This proves (1).

[Signal.lean](../lean/Signal.lean) checks the natural-number inequalities and simulates the 32 small starts in the kernel. The theorem `signal` works for every positive launch satisfying the displayed length, ascent and copy conditions. The lemma `encode` supplies a code by lifting one bit at a time. Theorems `certificate` and `fixed_source` use existence of an accepting code at the indicated parameters. The modular uniqueness observation identifies that code with the explicit encoder. Each of the four printed axiom checks reported only `propext`, `Classical.choice` and `Quot.sound` in Lean 4.24.0. The statistical application below is outside Lean.

## 3. A precise question in approximation theory

Now take $n=2m$, $x$ uniform in $[2^n,2^{n+1})$, $H=1$, so $z=x$. Regard $g_n(x)=G(X)$ as a function of the **n free source bits**. The encoder is part of the mathematical definition of $g_n$. A bound in these coordinates does not automatically apply to probes of $X$. Equation (1) becomes
$$
       [\tau(x)\le 5n]\ \le\ g_n(x)\ \le\ [\tau(x)\le 6n+100].
$$

**Conditional on [the ordinary Walsh law](../landing/BINARY.md) and its specific inputs.** The tightness estimate in §5 there makes $g_n$ equal the eternal success label outside $o(1)$ of this octave. Consequently if $p$ is the natural success density, $V=p(1-p)$ and $Y$ is the Brownian zero-set variable of §1 there, then at every fixed $0\le\rho\le1$,
$$
 \lim_{m\to\infty}\inf_{\deg P\le\rho n}\mathbb E|g_n-P|^2
                  = V\Pr(Y>\rho).
$$
Under those inputs $V>0$ exactly when a counterexample exists, including a nontrivial cycle. The right side vanishes at $\rho=1/2$ regardless. At **any fixed** $\rho<1/2$, proving vanishing mean squared error even along one subsequence would imply Collatz. The challenge is an upper bound for this particular encoded observable. For instance an approximation argument that works for every invariant label would contradict the control label of hitting 5, on the same proposed inputs.

This is a statement about approximation under an explicit distribution and requires more than proving worst-case hardness. An approximant of high degree that is only efficient to evaluate need not imply the required degree estimate. At present the link does not supply the upper bound.

## 4. Replay

Run [check_signal.py](check_signal.py). It computes the modular encoder, then iterates the positive integers independently. Across 3,204 cases, 2,963 answers were yes and 241 were no. In 11 triples the exact first-drop date or its presence within the deadline depended on the selected high word. The implications in (1) held throughout.

| Source | First hit of 1 | First drop of encoding at $m=32$ | $m=48$ | $m=64$ | $m=96$ |
|---|---:|---:|---:|---:|---:|
| 27 | 70 | 306 | 428 | 550 | 796 |
| 837799 | 329 | beyond deadline | 674 | 796 | 1040 |
| $2^{64}-1$ | 554 | beyond deadline | beyond deadline | 975 | 1219 |

The table uses $H=1$. All dates count shortcuts.
