# Exactly which dyadic prefix rays eventually have every counted edge

**Unconditional written theorem.** Use the positive shortcut map $T$, and let $Q_t(n)$ count the odd departures among its first $t$ steps. Write $a\simeq b$ when $T^ta=T^tb$ and $Q_t(a)=Q_t(b)$ for some finite $t$. The witness time may depend arbitrarily on the pair. Given any real $\alpha>0$, set $n_k=\lfloor2^k\alpha\rfloor$. Then
\[
 \bigl(\exists k_0\ \forall k\ge k_0:\ n_{k+1}\simeq2n_k\bigr)
 \quad\Longleftrightarrow\quad 3\alpha\in\mathbb Z[1/2].                 \tag{1}
\]
In particular every irrational ray has infinitely many genuine failures of counted fusion at its own successive prefixes. The theorem also excludes each rational ray whose reduced odd denominator differs from 1 and 3. Both the standard component and any hypothetical additional component are allowed. The [earlier irrational-address result](INDIVIDUAL_IRRATIONAL_CUTS.md) supplies banks of other matched sources across shoulders of a cut. The pair in (1) consists of the next prefix itself and the doubled previous prefix.

Write a *component* for an ordinary positive forward-orbit meeting class, with independent meeting clocks. Another consequence is quantitative. In **every** component $C$, for every integer $L\ge3$, there are arbitrarily far intervals $I$ of $R=2^L$ consecutive ordinary integers such that
\[
 \#\{n\in I\cap C: 2n+1\not\simeq2n\}\ \ge\ \frac{R}{8L}.          \tag{2}
\]
The corresponding upper bound in every length-$R$ interval is $O(R/\sqrt L)$, even for all components combined. Indeed the finite-horizon adjacent-pair survivor probability is $O(L^{-1/2})$ on complete $L$-bit blocks; restricting to the even starts $2n$ costs at most a constant. The input and its parity-cylinder realization are in [Weaver 124/v1, §2](https://rstation.ai/problems/collatz/papers/124/v1). A failure in (2) can occur even if the two ordinary orbits reach the same cycle.

## A finite target and a bounded number of odd departures

Suppose every edge is good beyond a date. Rescale the address by that power of two, writing $\beta$ for the rescaled address, $m=\lfloor\beta\rfloor\ge1$, and $x_i=\lfloor2^i\beta\rfloor$. Counted fusion is transitive by extending witnesses to a common time. It is preserved by doubling both inputs, by prepending an even step. Induction gives $x_i\simeq 2^i m$. In particular all the $x_i$ are in the component of $m$. We claim that their trajectories visit a fixed finite set of positive integers after uniformly bounded odd counts.

We use the uniform simple-orbit packing estimate. On a simple odd trajectory the sum of reciprocals of its distinct states above $M$ is bounded by a quantity $E(M)\to0$, uniformly in the trajectory. This also gives an absolute uniform reciprocal sum on all simple segments by adjoining the finite part. [Weaver 176/v1, §1 and references to Valbuena's packing](https://rstation.ai/problems/collatz/papers/176/v1)

If the component escapes, assign an integer odd date $J$ with $J(Tn)=J(n)+\mathbf1_{n\ {\rm odd}}$, by following sites to one chosen spine. With $U$ the odd accelerated map, define
\[
 \xi(n)=n\prod_{u\ {\rm odd\ on\ the\ future\ of}\ n}
        (1+1/(3u)),\qquad f(n)=n/\xi(n).
\]
The future includes the starting site when odd. The product is finite by packing. The exact laws are $\xi(2n)=2\xi(n)$ and $\xi(Tn)=3^{\mathbf1_{n\ {\rm odd}}}\xi(n)/2$. Thus counted fusion preserves $J$ and $\xi$, giving $J(x_i)=J(m)$ and $\xi(x_i)=2^i\xi(m)$. We need the strict bound $\xi(m)>m+1$. For odd $m$, let $S_j$ be the sum of its first $j$ Syracuse exponents, with $S_0=0$. Iteration of the forward affine identity gives
\[
 \xi(m)-m=\frac13\sum_{j\ge0}\frac{2^{S_j}}{3^j}>\frac13\sum_{j\ge0}(2/3)^j=1.
\]
For the equality, the finite affine rescaling of the $j$-th odd iterate equals $m$ times its finite outgoing product and tends to $\xi(m)$. Strictness follows because some exponent differs from one. Otherwise $U^j(m)+1=(3/2)^j(m+1)$ would make $2^j\mid m+1$ for every $j$. For an even $m$ the corrected difference is the odd core's difference multiplied by the removed power of two.

Consequently $f(x_i)\le(m+1)/\xi(m)<1$ for every $i$. An orbit avoiding all odd sites at most $M$ has $-\log f(x_i)\le E(M)/3$. For a fixed sufficiently large $M$, each $x_i$ therefore visits some odd $z\le M$. Its odd count to that point is $J(z)-J(m)$, uniformly bounded. This proves the claim in the escaping case.

If the component reaches a positive cycle, fix a cycle site $z$. Write $a,b$ for its shortcut period and odd count per period. Then $a-b\log_2 3>0$ by the product identity around the cycle and its strictly positive correction. For a visit to $z$ at clocks $t_x,q_x$, set $D(x)=bt_x-aq_x$. Later visits change the clocks by complete periods, so the definition is independent of the visit and is constant on counted fusions. By taking a visit after the initial $i$ halvings, $D(2^im)=D(m)+bi$. For $x=x_i$ use its first visit to $z$. Its pre-visit segment is simple even if it traverses some of the cycle. Packing bounds the following correction uniformly:
\[
 t_x=\log_2 x-\log_2 z+q_x\log_2 3+
        \sum_{u\ {\rm odd\ before}\ z}\log_2(1+1/(3u)).
\]
Substitution into $D(x_i)=D(m)+bi$ bounds $(a-b\log_2 3)q_{x_i}$, since $\log_2 x_i-i$ stays bounded. This proves the claim for every cyclic component.

## Rationality and the exact odd denominator

Suppose along an unbounded subsequence that $x_i=\lfloor2^i\beta\rfloor$ reaches bounded positive $z_i$ using bounded odd count $q_i$. Extract fixed $z,q$ and write $t_i$ for the shortcut clock. Since $3^q x_i\le2^{t_i}z\le4^q x_i$, the difference $t_i-i$ is bounded, hence is a fixed integer $d$ on a further subsequence. Let $s_1<\cdots<s_q<t_i$ be its odd positions, starting at position zero. The usual affine formula becomes
\[
 3^q\frac{x_i}{2^i}=2^dz-\sum_{r=1}^q3^{q-r}2^{s_r-i}.
\]
For each of the finitely many positions, extract once more so that $s_r-i\le d-1$ is constant or goes to minus infinity. Passage to the real limit gives $\beta\in\mathbb Z[1/6]$. In particular $\alpha=A/(2^\nu3^\mu)$ in reduced odd denominator, with $A,\nu,\mu$ nonnegative integers and $A>0$.

If $\mu\ge2$, two generates the units modulo $3^\mu$, so arbitrarily large $k$ have $2^{k-\nu}A\equiv1\pmod{3^\mu}$. The order is $2\cdot3^{\mu-1}$, for example by $v_3(4^{3^j}-1)=j+1$. On these dates $n_k=(2^{k-\nu}A-1)/3^\mu$ tends in the binary integers to $-1/3^\mu$. One odd shortcut sends that signed rational to the strictly positive $(1-3^{1-\mu})/2$. Every subsequent iterate is a strictly positive rational with odd denominator; it has infinitely many odd departures, since a nonzero positive rational cannot remain even under indefinitely many halvings. For any fixed clock $t$, all sufficiently late $n_k$ have its first $t$ parities and stay at least $2^{-t}n_k$ through that prefix. Thus they exceed every fixed odd-count budget before visiting a fixed bounded target set. This contradicts the preceding **all-dates** bound. Subsequence rationality alone would not justify this last step.

If $\mu=0$, all sufficiently late prefix doublings are equalities. If $\mu=1$, put $h=k-\nu$. For large $h$, either $3n_k+1=2^h A$ with $n_k$ odd, or $3n_k+2=2^h A$ with $n_k$ even and $n_k/2$ odd. The first case reaches $A$ by one odd step and halvings, the second by one halving, one odd step, and halvings. Both take precisely $h$ shortcut steps with odd count one. Therefore $2n_k$ and $n_{k+1}$ reach $A$ at the same clock $h+1$ and count one. This proves (1).

## A lower bound on failures in every ordinary component

Let $B_C=\{n\in C:2n+1\not\simeq2n\}$. On the entire rooted binary tree allow both children, except delete $n\to2n+1$ whenever $n\in B_C$. Descendants of a vertex in $C$ reached by surviving edges stay in $C$, and each such edge is counted-good. Every component contains arbitrarily far intervals of any prescribed finite length, by the complete finite-block construction with an eligible ternary-unit target in that component. [PR 146, affine rays, section “Two quantitative consequences”](https://github.com/GettysburgResearch/collatz/blob/68265b4b91690a71da4b3c2f741c97b1be93693e/research/upper-bit-mergers/AFFINE_RAYS.md)

Fix $L\ge3$ and assume for a contradiction that beyond a threshold every length-$R=2^L$ interval has fewer than $R/(8L)$ members of $B_C$. A macrostep appends $L$ bits. Call a vertex poor if fewer than $R/2$ of its $R$ macrochildren are reachable along undeleted paths. For any $R$ consecutive sufficiently large starting vertices, the fraction of their $R^2$ length-$L$ paths which use a deleted edge is at most $1/8$. At each position $h=0,\ldots,L-1$ the parent is uniform on the contiguous interval of $2^h R$ parents, partitionable into length-$R$ intervals. Sum the $L$ deletion probabilities. Therefore at most $R/4$ of those starting sites are poor.

Take a high run of $R$ consecutive sites in $C$ to find a nonpoor $v\in C$. Its $R$ macrochildren are themselves consecutive and high, so at most $R/4$ of them are poor. At least $R/2$ of them are reachable, giving at least $R/4\ge2$ reachable nonpoor children in $C$. Iterate this uniform branching to obtain uncountably many surviving binary rays from $v$. Removing the countably many ambiguous eventually-one expansions, these rays give uncountably many ordinary real addresses in $[v,v+1]$ at which every doubling edge is counted-good. Equation (1) allows only countably many, a contradiction. This proves (2).

The argument uses unrestricted eventual witnesses and positivity of the ordinary starting numbers. It does not supply a failed component merger, and a site occurring in a bad interval need not be on a specified exceptional orbit.

[Finite Lean proof](DyadicPrefixRays.lean) · [Local Lean 4.36.0 receipt](../../../reports/astra-open-horizon-20261129/explorer_a/dyadic-prefix-lean.txt). Six finite statements compile locally with Std, through the exact common witness for the third-denominator rays. The exclusion of all remaining addresses and the componentwise counting result are written proofs.
