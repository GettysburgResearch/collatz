# Recovering the translation on a short internal block

**Explore · PROPOSED.** Use [Zero drift](ZeroDrift.md) for notation
and its §§2–4 for preliminary estimates. Here we allow far greater
losses on both paths. A second consequence is that at zero drift
the **last change of multiplicity** has a stretched exponential
tail. We also allow polynomially costly conditioning of the driver
without imposing any such conditioning on its rivals.

## 1. A fresh collision estimate with near-linear loss allowance

Fix any nonfair iid bias $0<p<1$ and odd $a\ge3$. Write $E(k,R)$
for the event that the random chronological word has a rival in
its map fiber with different last letter and that **both** words
have loss at most $R$ on every interval. For each fixed
$0<\epsilon<1/2$,
$$
 \Pr(E(k,R))\le \exp(-c_\epsilon k\log k/R)
 \qquad
 \left(\sqrt{k\log k}\le R\le k^{1-\epsilon}\right). \tag{1}
$$
As usual constants can depend on the fixed bias and multiplier
and assertions are for sufficiently large $k$.

A second bound that reaches larger losses is
$$
 \Pr(E(k,c_0 k/\log^2 k))\le \exp(-c_1\log^2 k)                 \tag{2}
$$
for some positive $c_0,c_1$.

Why restarting helps can be seen directly at an equal-grade date.
The integer translation there is bounded by $k2^R$, even if the
states are 2-adic. Observe a short block of driver letters and
describe **only the mismatch positions**. That determines the
translation. When mismatches are already sparse this description
can be much shorter than specifying the integer at the beginning
of the orbit.

## 2. The uniform restart bound

Put
$$
 B=\lceil R+\log_2 k\rceil+3,\qquad
 \rho=2\sqrt{p(1-p)},\qquad \lambda=\tfrac12|\log(p/(1-p))|.
$$
Fix $T\ge\log^2 k$, $T\le R$. Except with probability $O(e^{-cT})$
all rivals witnessing $E(k,R)$ satisfy the following bounds
simultaneously, with a fixed sufficiently large constant $A$.

1. There are at most $AR$ total mismatches. At most $AR\log k$
   dates are matched at unequal grades.
2. At **every** equal-grade start $i\le k-B$, if the next $B$
   letters contain $s$ mismatches, there are at most
   $A(s\log k+T)$ mismatches after $i+B$.
3. At the same restart run the tests of §4 of Zero drift greedily
   from $i+B$ with cutoff $L\ge k^{\epsilon/2}$. Among any first
   $N\ge A_\epsilon(s+T/\log k)$ completed tests, fewer than half
   are sparse.
   In this clause use sufficiently small fixed $b=b(\epsilon)$
   for the threshold $b\log k$ of a sparse test. Clause 3 is
   needed only for (1).

For 1, union over all $|d|\le k2^R$ in §3 of Zero drift.
For the matched dates at unequal grades, first bound mismatches
by $A'R$ and then use the disjoint interval argument with total
length $AR\log k$ and at most $A'R+1$ intervals. Take $A$ large
relative to $A'$. The resulting errors are exponentially small
in $R$ or smaller.

For 2, at each deterministic $i$ observe just the $B$ driver
letters starting there. For any specified $s$-element subset
of the positions, flip these letters to get the proposed rival
block. Its input residue minus the driver's residue specifies
the translation $D_i$ modulo $2^B$. By Zero drift (5) this
specifies the signed integer uniquely, or is impossible.
The grade difference at $i+B$ has absolute value at most $s$.
The continuation is determined from the future driver tape
and this block, since the rival state at the start of the block
equals the driver state plus the specified integer.

Conditional on the block, the subsequent mismatch indicators
are predictable as before. If the grades align at the end with
$n$ further mismatches, the martingale for those mismatches has
value at least $\rho^{-n}\exp(-\lambda s)$, since mismatched
ones and zeros differ in count by at most $s$. This proves 2
after summing over at most $k$ starts, $k+1$ sizes and $k^s$
choices per size. We never condition on the chosen block
actually corresponding to a rival.

For 3 use the same enumeration. For any specified block and
pattern, (6) of Zero drift holds with right side $k^{-c_\epsilon}$
since the binomial atom is now $O(k^{-\epsilon/4})$. Thus the
probability of completing at least $N$ tests with half or more
of the first $N$ sparse is at most $2^N k^{-c_\epsilon N/2}$.
Sum this geometric tail and use the same union as for 2.

## 3. Iteration

Use $J$ disjoint consecutive segments of length
$H=\lfloor k/(2J)\rfloor$ in the first half. They will have
$H\ge 8B$ and $AR(1+\log k)\le H/4$. Let $m_j$ count mismatches
from the end of segment $j$ to the end of the word, with $m_0$
the full count. In segment $j$ there are at least $H/2$ equal-grade
starts with the full block contained in that segment, by clause 1.
Summing the number of mismatches in those blocks counts each
mismatch at most $B$ times. Thus we can choose a restart with
$$
 s_j\le 2 B m_{j-1}/H,\qquad
 m_j\le A(s_j\log k+T)\le \theta m_{j-1}+AT,\qquad
 \theta=2AB\log k/H. \tag{3}
$$
In particular no stopping-time assumption on the favorable
restart is necessary.

For (1), take fixed $J>4/\epsilon+2$ and
$T=\xi k\log k/R$, with $\xi>0$ small. The segment inequalities
hold for large $k$, and $\theta\le k^{-\epsilon/2}$. Thus
$m_{J-1}\le 3AT$ by iteration, and $s_J\log k\le T$.
From the last restart block end onward there are at most $2AT$
mismatches and at least $k/2$ letters. At most $AR\log k=o(k)$
dates are matched at unequal grades, and equal-grade agreement
stretches shorter than $k^{\epsilon/2}$ account for at most
$(2AT+1)k^{\epsilon/2}=o(k)$ dates. Thus at least $k/3$ dates
are in long equal-grade agreements, each of length at most $2R$
by Zero drift (5). The greedy scan there completes at least
$N=\lfloor k/(20R)\rfloor$ tests. For sufficiently small $\xi$,
$$
 N\ge A_\epsilon(s_J+T/\log k),\qquad 2AT < (N/2)b\log k.
$$
This contradicts clause 3, proving (1).

For (2) take $R=c_0 k/\log^2 k$, $T=\log^2 k$,
$J=\lceil 5\log k\rceil$. Take $c_0$ sufficiently small that the
segment inequalities hold and $\theta\le 1/2$. Then $m_J\le3AT$.
In the final half at least $k/3$ dates are agreements at equal
grades, by clause 1. They can cover at most $(3AT+1)2R$ dates.
Reducing $c_0$ makes this impossible.

## 4. The iid critical law

Now take $p=1/\gamma$ and
$R=(k^2\log k)^{1/3}$. By the maximal inequality of Zero drift,
the chance a single loss exceeds $R$ is $O(e^{-cR^2/k})$.
Combine with (1), taking for example $\epsilon=1/4$. At each
length $k$, mark a word if its loss exceeds $R$ or if it has
a fresh collision with both losses at most $R$. Then

$$
 \Pr(\text{marked at } k)\ll e^{-c f(k)},\qquad
 f(k)=k^{1/3}(\log k)^{2/3}. \tag{4}
$$
For a uniform sibling of a length-$k$ word with a different last
letter, at least one of the two is marked. Sampling first the word
and then a uniform sibling (with replacement), both marginals
are the same. Thus
$$
 \mathbb E(1-M_{k-1}/M_k)\ll e^{-c f(k)}. \tag{5}
$$
The possible imbalance in this pair matters. One new rival of
a very numerous family would have a tiny chance to be sampled.
We bound the family size separately.

For $n\ge2$, in each fiber the number of words with loss at most
$R_n=(n^2\log n)^{1/3}$ at length $n$ is at most $1+n2^{R_n}$
by (3) of Zero drift, since their input residues are distinct and
lie in an interval of that length. Thus, for a large fixed $D$,
$$
 \Pr(\log M_n>D R_n)\ll e^{-c f(n)}. \tag{6}
$$
Indeed the exceptional losses have this bound already, and the
fraction of small-loss words in each large fiber is at most
$(1+n2^{R_n})e^{-D R_n}$. Also $1-M_n/M_\infty$ is bounded by
the sum of the relative increments in (5) over $k>n$, by
telescoping or by the product inequality. So (6) also holds for
$M_\infty$ on enlarging $D$. Throughout, summing polynomial factors
times such stretched exponential bounds only reduces $c$.

Choose $n=\lfloor d\sqrt{k\log k}\rfloor$ for a sufficiently
small fixed $d>0$, so that $D R_n\le c f(k)/2$ for the $c$ in
(5). On $\log M_k\le D R_n$, any change at $k$ costs at least
$e^{-D R_n}$ in (5). By (6) for $M_\infty$ this proves, after
summing over all later dates,

$$
 \Pr(M_\infty>M_k)\ll
   \exp(-c k^{1/6}(\log k)^{5/6}). \tag{7}
$$
In particular all positive moments of the stabilization date
and all moments of $\log M_\infty$ exist. For the Shannon entropy
of the map, writing $H$ for binary entropy in nats,
$$
 H(h,z)= k H(p)-\mathbb E\log M_\infty+O(e^{-c f(k)}).
$$
Indeed the conditional law on the fiber is uniform and
$\log(M_j/M_{j-1})\le (1+j\log 2)(1-M_{j-1}/M_j)$.
Sum (5). This controls logarithmic moments and makes no assertion
of positive power moments for $M_\infty$.

## 5. Conditioning the driver

The event that $M_j>M_{j-1}$ depends only on the first $j$ letters.
Given any sequence of laws on length-$k$ driver words with prefix
probabilities bounded by $C(j+1)^D$ times the iid critical ones,
uniformly for $j\le k$, (7) therefore gives
$$
 \Pr(M_k>M_n)\ll_{C,D} \exp(-c n^{1/6}(\log n)^{5/6}).
 \tag{8}
$$
Here $M$ always counts the **unrestricted** siblings. No symmetry
assumption on the new law is needed. If these laws converge on fixed
cylinders, their $M_k$ distributions converge in total variation to
that of the stabilized multiplicity under the limiting law, by
first fixing $n$ and then using (8). All moments of the last change
date and of log multiplicity converge too, since $\log M_k$ is at
most $\log 2$ times the last change date, with date 0 if unchanged.

For example the central bridges of Zero drift satisfy this condition.
The first $j\le k/2$ letters have bounded density and at later times
$O(\sqrt k)=O(\sqrt j)$ suffices. The same applies to the ordinary
multiplier-survival cone laws of [Ballot][ballot] via the polynomial
prefix comparison there, used also in [Clusters][clusters].
For those laws one must use their conditioned cylinder limit
instead of the independent one.

In more detail, Ballot (1) gives the early comparison, and
in its §1 the terminal density is bounded by $1/Z_k=O(k^{3/2})$
since $S_k>0$. Thus among **uniformly selected** ordinary words
whose running log multiplier stays positive, the full fiber almost
always stabilizes early, even counting rivals which leave the cone
and even with no bound on their distance from the driver.
A single ordinary input remains outside the reach of this comparison.

[ballot]: https://github.com/GettysburgResearch/collatz/blob/9effe1e0aacad5297cbeed8cc3c8c730f4c9a31f/research/ordinary-descent-20261212/path/BALLOT.md
[clusters]: https://github.com/GettysburgResearch/collatz/blob/9effe1e0aacad5297cbeed8cc3c8c730f4c9a31f/research/ordinary-descent-20261212/path/CLUSTERS.md
