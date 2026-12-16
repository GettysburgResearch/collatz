# Prime coordinates on separated marked dates

**PROPOSED written results.** Use the simple odd segment, linear total-clock bound, dense marked set and notation of [PC1](INCIDENCES.md). In this note logarithms are binary. Each exponent vector $v(x)=(v_\ell(x))_\ell$ has one coordinate per prime. Over characteristic $p>0$ read these integers modulo $p$. Over characteristic zero retain the full integers.

The main counting input is the projection argument of [PR 237, ORBIT §1](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/fields/ORBIT.md). It is included below, with a deletion of at most one row of data per selected prime to remove the initial height bound. The local gap argument in §3 is related to [CLASSES](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/divisors/CLASSES.md). See also [rStation 376](https://rstation.ai/problems/collatz/papers/376) on arbitrary dense samples and square classes. There is no requirement that the marked dates include adjacent states.

## PC2. Cosets

Let $U$ be any $r$-dimensional linear subspace of the valuation coordinate space over any field. If the marked vectors lie in a union of $q$ translates of $U$, then for every $\epsilon>0$
$$
    q\le N^{\beta-\epsilon}
       \quad\Longrightarrow\quad
    r\gg_{C,\delta,\epsilon}(\log N)^{3/2}\sqrt{\log\log N}           \tag{1}
$$
for sufficiently large $N$. Use any applicable row of the table.

| Input | Characteristic 2 | Characteristic 3 | Characteristic zero or $\ge5$ |
|---|---:|---:|---:|
| Elementary, §§1–3 here | $1/3$ | $1/2$ | $1/2$ |
| With the inputs to [PC1](INCIDENCES.md) | $4/7$ | $3/5$ | $2/3$ |

In particular the rank conclusion at $q=1$ is elementary and uniform over the fields. Deleting $d$ prime coordinates before making the cover costs at most $d$ in the lower bound for $r$, by restoring the corresponding coordinate directions.

## 1. A sparse projection

Fix $1\le r\le\log^2 N$ primes $S$, allowing selection after seeing the states, and put
$$
          B_r=\frac{r^{2/3}}{\log(2r)^{1/3}} .
$$
After removing at most $r$ dates, there are lossless binary descriptions of $v(x_i)|_S$ whose lengths sum to $O_C(N B_r)$. The descriptions are for this projection, with $S,N,r$ known. They do not require the decoder to know the orbit.

For $i<j$ put $A_{ij}=\sum_{i\le t<j}a_t$. Then
$$
 2^{A_{ij}}x_j=3^{j-i}x_i+P_{ij},\qquad
 P_{ij}=\sum_{t=i}^{j-1}3^{j-1-t}2^{A_{it}},\qquad
 0<P_{ij}<2^{3A_{ij}}.                                         \tag{2}
$$
Any prime power shared by the two states divides $P_{ij}$. For each $\ell\in S$, at most one date can have $v_\ell(x_i)>3CN$. Delete all these exceptional dates when charging the lengths. All comparisons of incidences can still use the original path.

### Magnitudes of nonzero entries

For a subset of $b$ primes all at least $2^w$ with $w\ge1$, count occurrences of $v_\ell(x_i)\ge t$. Group the dates in consecutive blocks of $h$ dates. First occurrences for each prime in each block cost at most $b(1+N/h)$. Charge every further occurrence to a pair in the same block sharing $\ell^t$. For each pair, at most $3A_{ij}/(tw)$ primes can be charged by (2). The sum of $A_{ij}$ over all within-block pairs is at most $h^2 C N$. Taking $h=\lceil(btw)^{1/3}\rceil$ for $b>0$ gives a mean count per date of
$$
                 O_C\big(b/N+b^{2/3}(tw)^{-1/3}\big).
$$
Use this separately below $\sqrt r$ and above or at it. There are at most $\sqrt r$ primes below the threshold. In the second group take $w=\max(1,\frac12\log r)$. The combined mean is
$O_C(r/N+B_r t^{-1/3})$. Sum over $t=1,2,4,\ldots$ up to $3CN$. The deleted dates need no descriptions. This pays for $O(1+\log v)$ bits at each positive entry $v$ of the remaining projections, by encoding its bit length in unary and then its binary digits. The $O_C(r\log(2N)/N)$ term is harmless for $r\le\log^2 N$.

### Which entries are nonzero?

Set $h_0=\lceil(r\log(2r))^{1/3}\rceil$, $h_j=2^j h_0$, and stop at the first $J$ with $h_J\ge B_r$. Then $h_J=O(B_r)$, with an absolute constant covering bounded $r$. Encode the next $h_J$ gaps in unary, padding by zeroes beyond the path. The mean cost is $O_C(B_r)$ since each gap is used at most $h_J$ times.

The decoder can now form the list of primes from $S$ dividing some $P_{i,i+d}$ for $1\le d\le h_j$ within the path. The size $m_{ij}$ of this list has mean
$$
              \overline m_j\ll_C h_j^2/\log(2h_j).
$$
Indeed the log of the product of the carries is at most $3h_j$ times the sum of the next $h_j$ gaps. Count primes below $h_j$ trivially and charge the others by $\log h_j$ when $h_j\ge2$. For $h_j=1$ the same estimate follows from the product bound.

For every prime dividing $x_i$ group it by the distance to its next occurrence on the path, allowing an infinite distance. Primes at distance at most $h_0$ belong to the first list by (2). Encode the subset by a bit mask, at mean cost $O_C(B_r)$. In the group $(h_{j-1},h_j]$, $1\le j\le J$, let $e_{ij}$ be the number to encode. Since the gaps between successive occurrences of a given prime sum to at most $N$,
$$
                \overline e_j\le r/h_{j-1}\ll B_r2^{-j}.
$$
Encode its size and the index of the subset of the $j$th list. For $e_{ij}>0$ the latter requires at most
$1+e_{ij}\log(\mathrm e m_{ij}/e_{ij})$ bits. By concavity, or Jensen with weights proportional to $e_{ij}$, the mean is at most
$$
       1+\overline e_j\log(\mathrm e\overline m_j/\overline e_j)
              \ll_C 1+(1+j)2^{-j} B_r.
$$
Here $\overline m_j\ll_C4^jB_r$ and the expression with zero mean count is interpreted by continuity. Size fields cost $O(\log^2(2r))=O(B_r)$ together. Primes with distance beyond $h_J$, including no return, have mean count at most $r/h_J+r/N$. Their indices in $S$ can be sent directly at mean cost $O(B_r)$ since $r\log(2r)=O(B_r^2)$. This proves the coding claim.

## 2. Passing from classes to cosets

Choose $r$ prime coordinates on which projection is injective on $U$, by selecting independent rows of a basis matrix. If $r=0$ use the empty projection and zero bits. For $r\le c(\log N)^{3/2}\sqrt{\log\log N}$, taking $c>0$ small enough gives $B_r\ll c^{2/3}\log N$ for large $N$ at the top of that range, with the same bound below it by monotonicity. By the coding claim and Markov's inequality at least $\delta N/2$ marked dates have codes of length at most $(\epsilon/3)\log N$. There are at most $2N^{\epsilon/3}$ such codes.

Within each translate the code determines the full vector over the field. In positive characteristic $p$ this determines $[x]_p$. In characteristic zero it determines $x$, hence also $[x]_4$. Thus at most $2qN^{\epsilon/3}$ corresponding classes occur on this dense subset. Apply [PC1](INCIDENCES.md) or the elementary bounds below to get (1).

## 3. Elementary alternatives

**PC3.** Under the hypotheses of [PC1](INCIDENCES.md), with no external arithmetic input, the number $Q$ of classes on the marked dates satisfies
$$
              Q\gg_{C,\delta}
              \begin{cases}
                 (N\log N)^{1/3} & k=2,\\
                 (N/\log N)^{1/2}& k\ge3.
              \end{cases}                                         \tag{3}
$$

As in §2 of PC1, pair the marked dates disjointly, now without imposing any radical condition. Pick one fixed intervening word of bounded clock accounting for $\gg_{C,\delta}N$ pairs. Write the affine relation as $cy=ax+b$ with fixed positive integers $a,b,c$. For class representatives $D,E$ a pair of these classes satisfies
$$
          x=D u^k,\qquad y=E v^k,\qquad
          aD u^k+b=cE v^k.                                        \tag{4}
$$
There are at most $Q^2$ choices of $D,E$.

### Exponents at least three

For fixed classes order the solutions by increasing $u$. Then $v$ and $u/v$ strictly increase by (4). For successive solutions write $\alpha=(cE/(aD))^{1/k}$. By the gap between fractions and the difference of $k$th powers,
$$
 \frac1{vv'}\le \frac{u'}{v'}-\frac uv
       <\alpha-\frac uv\le\frac{b}{k aD u^{k-1} v}.
$$
As $v\le((a+b)D)^{1/k}u$, this gives $u'/u>v'/v\gg_{a,b} u^{k-2}$. Once $u$ exceeds a fixed constant, $\log u$ therefore grows by a factor of at least $3/2$ at each new solution. The range of $\log x_i$ has length $O_C(N)$ by (2) or the one-step bounds, regardless of its starting level. The range of $\log u$ for one $D$ is no longer. Thus at most $O_{C,\delta}(\log(2N))$ solutions can occur per pair of classes, uniformly in $k\ge3$. This proves the second row.

### Reuse of one square class costs time

Fix one square class $D$. Split its occurrences into four groups according to the parity of the date $i$ and of the accumulated clock $A_{0i}$. If $i<j$ are in the same group, $L=A_{ij}$ and $j-i$ are even. The integers
$$
                 W=3^{j-i}x_i,\qquad W+P_{ij}=2^L x_j
$$
have the same square class. Write them as $D' z^2,D'(z')^2$ with $z'>z$. Thus $P_{ij}\ge D'(2z+1)>2\sqrt W$. By (2),
$$
                           \log x_i<6 A_{ij}.                       \tag{5}
$$
In particular if $\log x_0>8CN$ then every $\log x_i>6CN$, and $Q\ge\delta N/4$. Otherwise $\log x_i\le(8C+1)N$ everywhere. Charge each occurrence except the last in its group to the clock until the next occurrence there, and the last to this height bound. For each square class separately we have
$$
               \sum_{i:\,[x_i]_2=D}(1+\log x_i)\ll_C N.           \tag{6}
$$

### Combining the cost with the gaps for a pair

For fixed $D,E$ let $m_{DE}$ count the pairs in (4), now at $k=2$. In increasing order of $u$ discard the bounded number with $cE v^2<2b$. For the rest,
$$
 aD (u'v-uv')(u'v+uv')= b((v')^2-v^2),\qquad
               u\ge v\sqrt{cE/(2aD)}.
$$
Since $u'v-uv'\ge1$, these imply
$$
           v'/v-v/v'\ge \sqrt{acDE/2}/b.
$$
Consequently $\log(u'/u)>\log(v'/v)\gg_{a,b,c}1+\log D+\log E$. The constant is positive even when $D=E=1$, as $z-z^{-1}$ vanishes at $z=1$ and is strictly increasing for $z>0$.

Let $n_{DE}$ be the number of remaining pairs minus one, floored at zero. Summing the log heights of this increasing sequence gives
$$
  n_{DE}^2(1+\log D+\log E)\ll_{a,b,c}
            \sum_{\text{pairs with }D,E}(1+\log x).
$$
Sum over $D,E$ and apply (6) to the distinct source dates. This costs $O_{C,\delta}(NQ)$ on the right. Also
$$
        \sum_{D,E}\frac{1}{1+\log D+\log E}
                     \ll Q^2/\log(2Q),
$$
by separating out $D<\sqrt Q$ and using distinctness of the positive integer representatives. Cauchy–Schwarz now gives
$$
     N\ll_{C,\delta}\sum m_{DE}
       \ll_{C,\delta} Q^2+\left(\frac{NQ^3}{\log(2Q)}\right)^{1/2}.
$$
This first implies $Q\gg N^{1/3}$ and then $Q\gg (N\log N)^{1/3}$. It proves (3) and the elementary line of PC2.

All estimates concern the actual marked observations. They impose no upper constraint on the number of classes a hypothetical exceptional trajectory might use.
