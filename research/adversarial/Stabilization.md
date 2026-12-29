# A limiting fiber law above multiplier four

**Proposed.** Let $a\ge5$ be odd, additive constant 1. Couple the
uniform word of each length $k$ by reading initial segments of one
infinite fair sequence in chronological order. Let $M_k$ be the
multiplicity of its map. Use the rates $P(q)$, transition $q_c>1$
and derivative $t_c>0$ in [Multiplicity](Multiplicity.md).
Then there is an almost surely finite positive integer $M_\infty$
such that

$$
 M_k\uparrow M_\infty,\qquad
 \lim_{x\to\infty}\frac{\log\Pr(M_\infty\ge x)}{\log x}=1-q_c .
 \tag{1}
$$

In particular nearly every word eventually has constant multiplicity.
For every $q<q_c$ (even negative), summing over occupied maps,

$$
 2^{-k}\sum m^q \longrightarrow \mathbb E M_\infty^{q-1}
 \in(0,\infty). \tag{2}
$$

For $q>q_c$ the expectation is infinite. It is infinite also at
$q_c$ for $a=5,7$. The constant $\kappa_a$ of
[Silva §5.2](https://hexagonmath.org/pdf/2612.10637v1) equals
$\mathbb E(1/M_\infty)$, and the map entropy under a uniform word
is $k\log2-\mathbb E\log M_\infty+o(1)$. We do not obtain a
convergence rate for $\kappa_a$.

## 1. Bounded moments by a cut

Appending a common suffix preserves equal maps, so $M_k$ is
nondecreasing. For $1<q<q_c$ we prove
$\sup_k\mathbb E M_k^{q-1}<\infty$.

Fix $\log_a2<\beta<1/2$. For a word with prefix grades $h_j$,
cut at the **last maximum** of $\beta j-h_j$ for $0\le j\le k$.
The cut prefix has grade $i\le\beta j$. Every nonempty prefix
of the remaining suffix $v$ has grade strictly above $\beta$
times its length. Consequently

$$
 0\le B_v/a^{h(v)}\le a^{-1}\sum_{b\ge0}(2a^{-\beta})^b .
$$

At fixed length and grade, $B_v$ determines $v$ by successive
lowest binary digits. Thus for each residue of $B_v$ modulo
$a^{h(v)}$ at most a constant $C$ of these suffixes are possible.

Let $m^{j,i}$ count representatives with specified cut and prefix
grade inside each final map. At a fixed final map, $h(v)$ is
known. Reducing $B_{uv}=a^{h(v)}B_u+2^jB_v$ modulo $a^{h(v)}$
leaves at most $C$ possible suffixes. For each one the required
prefix class is determined. Conversely at fixed suffix, different
prefix classes give distinct final maps. Therefore

$$
 \|m^{j,i}\|_q^q
 \le C^{q-1}2^{k-j}\sum_z m_{j,i}(z)^q .
$$

By Hölder interpolate the sum on the right between order 1,
bounded by $\exp(jH_2(\beta))$, and order $q_c$, bounded by
$\exp(j\log2+o(j))$ by Multiplicity (1). Since $H_2(\beta)<\log2$,
this yields $2^{-k/q}\|m^{j,i}\|_q\ll e^{-c j}$ for some $c>0$
uniformly. Sum the norms over $j,i$ by the triangle inequality.
There are at most $j+1$ choices of $i$ at a given $j$. This proves
the bound since
$\mathbb E M_k^{q-1}=2^{-k}\sum m^q$.

Monotone convergence gives almost sure finiteness and (2) for
$q>1$ below the transition. For $q\le1$ apply bounded convergence.
The entropy assertion follows by the chain rule and integrability
of the logarithm. Above $q_c$ the exponential rate already forces
divergence.

## 2. Matching tail and a critical lower bound

For the upper tail exponent in (1) use Markov with $q\uparrow q_c$.
For the reverse fix $0<t<t_c$, $k=\lceil(\log x)/t\rceil$. At
least $e^{tk}$ words occur at each map counted in Multiplicity (3).
Since $J(t)=\log2-q_c t$,

$$
 \Pr(M_\infty\ge x)\ge\Pr(M_k\ge e^{tk})
 \ge \exp((1-q_c)tk+o(k)).
$$

At $q=q_c$ put $p=x_q$. Then $p<\beta$ since
$H_2(p)>p\log a$ and $H_2(p)\le\log2$. In fact

$$
 \mathbb E M_k^{q-1}\gg_a \sum_{j=1}^k j^{(1-q)/2}. \tag{3}
$$

For each sufficiently large $j$ and $|i-jp|\le\sqrt j$ a positive
fraction of grade-$i$ prefixes end at their maximum of $\beta t-h_t$.
Here is the rotation argument. Reverse the letters and repeat
periodically, assigning steps $\beta$ and $\beta-1$ to zeros and
ones. The partial sums $S_t$ increase by $D=\beta j-i\gg j$
per period. Their future minima $L_t=\min_{b\ge t} S_b$ increase
by the same amount per period and have individual increments at
most $\beta$. Each strict increase has $S_t=L_t$, so the rotation
starting just after these $t$ steps stays positive in every nonempty
partial sum. At least $D/\beta$ rotations work counting positions.
Use rotation invariance of the uniform word at this grade and
reverse back.

Independently the fair suffix stays strictly above grade fraction
$\beta$ at all positive lengths with probability bounded below
uniformly. Prescribe enough initial ones and apply the exponential
tail sum from [Memory §3](Memory.md) to the rest. These two events
put the cut exactly at $j$, so contributions from different $j$
are disjoint.

If $b_z$ counts the selected prefixes at a given prefix map, each
such input has $M_k\ge b_z$ by common extension. Its contribution,
summed over prefix maps and the allowed suffixes at this $j,i$,
is at least

$$
 c\,2^{-j}\sum_z b_z^q
 \gg 2^{-j}\binom ji^q a^{(1-q)i}
 =\Pr(\operatorname{Bin}(j,p)=i)^q .
$$

Here we used Jensen on at most $a^i$ classes and
$\phi(q)=\log2$. Stirling gives $\gg j^{-q/2}$ for each such
$i$. Summing proves (3), absorbing finitely many small indices.
For $a=5,7$, $(1+a^{-2/3})^3>2$, so $q_c<3$ and the series
diverges. The argument leaves the exact critical moment open for
$a\ge9$.
