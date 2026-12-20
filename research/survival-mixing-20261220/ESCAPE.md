# A permanent test at the minimum of a synchronous class

**PROPOSED conditional implication, ordinary integers.** This replaces the finite horizon in [Pairs](PAIRS.md) by a reciprocal sum on a hypothetical escape. The sum converges on every such escape by an elementary packing argument. Its size **relative to one specified minimum** is essential. We obtain a criterion for simultaneous permanent optimality and an exact way to measure how often the normalized sum is small. We cannot force the required residue at those dates.

Use the shortcut $T$ and odds-only notation of Pairs. Let $a$ have a nonrepeating positive orbit. Define
$$
 b_i=\min\{z>0:T^j z=T^{i+j}a\text{ for some }j\ge0\},\qquad
 C_i=\sum_{l\ge i} b_l^{-1},\qquad F_i=b_i C_i .
$$
These classes use **equal shortcut clocks**, distinct from the equal odd-depth phases in [PR 250, Slope §3](https://github.com/GettysburgResearch/collatz/blob/0975ce790877a59bfa4fed416fb190f0e9d79e0c/research/tate-20261220/winners/SLOPE.md). All assertions below concern this single escaping component. The argument is independent of the finite-word probabilities.

## 1. Convergence and frequency

The $b_i$ are distinct. A common representative at two indices, followed beyond both meeting times, would give a repetition. Further
$$
                 b_{i+j}\le T^j b_i,\qquad b_i\le 2 b_{i+1}
$$
by extending a meeting or prepending an even step. Thus we may count minima, even though a vector of minima need not itself follow the map.

For $b_i\in[2^{n-1},2^n)$, if the first $n$ steps from $b_i$ go below $2^{0.97 n}$, one of the next $n$ minima is below that bound. There are at most $n2^{0.97 n}$ such indices by distinctness. Otherwise the logarithmic correction is at most $n/(3\log(2)\,2^{0.97 n})$, so $Q_n(b_i)\ge (0.97n-o(1))/\lambda$ with $\lambda=\log_2 3$. Since $0.97/\lambda>0.61$, the parity permutation and binomial count give $O(2^{h_2(0.61)n})$ possibilities with $h_2(0.61)<0.97$. This proves
$$
      \#\{i:b_i\le X\}=O(X^{0.98}),\qquad
        \sum_{i:\ b_i\ge X}1/b_i=O(X^{-0.02}).                   \tag{1}
$$
The exponents were rounded for simplicity. In particular $C_i$ is finite and goes to zero.

Here is an exact frequency identity, using base-two logarithms. Put $\kappa=\log_2(3/2)$ and $\phi(F)=-\log_2(1-1/F)$ for $F>1$. Then
$$
 \liminf_{N\to\infty}\frac1N\sum_{i<N}\phi(F_i)
             =\liminf_{N\to\infty}\frac{\log_2 b_N}{N}=:\alpha.   \tag{2}
$$
Indeed the sum telescopes to $\log_2(C_0/C_N)$. Since $C_N\ge1/b_N$ this gives one inequality. If $\alpha>0$, every $0<\beta<\alpha$ gives $C_N=O_\beta(2^{-\beta N})$ by summing the eventual bound $b_j\ge2^{\beta j}$. The zero case is immediate. Also $b_{i+j}+1\le(3/2)^j(b_i+1)$, so $C_i\ge3/(b_i+1)$ and $\phi(F_i)\le\kappa+o(1)$. For any fixed $M>3$ with $\phi(M)<\alpha$, the indices with $F_i\le M$ therefore have lower density at least
$$
                         \frac{\alpha-\phi(M)}{\kappa-\phi(M)} .  \tag{3}
$$
At zero speed, (1) still gives summability, without a bounded-$F_i$ conclusion.

## 2. An all-time implication

Suppose at some such index
$$
 b_i=3^r u-1,\qquad r\ge2,\qquad 3\mid u,\qquad
             1+(b_i+1)(\exp(C_i/3)-1)\le(4/3)^r.                \tag{4}
$$
Set $y=2^r u-1$. Then $y$ is the least element of its own synchronous class and a **permanent intercept winner** among odd units. If also $y\equiv5\bmod9$, then $P(y)=(8y-1)/3>y$ is a permanent winner too. In fact $y$ stays strictly above its starting value after time zero, and no smaller positive integer can reach $T^s y$ in at most $s$ shortcuts at any date $s$.

**Proof.** Write $A=b_i$. Each alleged smaller simultaneous ancestor of $y$ advances after $r$ steps to a member of the class of $A$. But $T^r z+1\le(3/2)^r(z+1)<A+1$ for $z<y$, impossible. For every $j$ we also have $b_{i+j}>y$. To see this, apply the lower bound on the sum to the whole future from $i+j$.
$$
           C_i\ge C_{i+j}\ge 3/(b_{i+j}+1).
$$
Consequently $b_{i+j}+1>(A+1)(3/4)^r>(A+1)(2/3)^r=y+1$. This latter argument is the bound on $b_{i+j}$ we need. If $z<y$ arrives at $T^s y$ in $s-d$ steps, extend the meeting if necessary until $s\ge r$. For $d\le r$, $T^{r-d}z$ is in the class of $A$ and is less than $A$ by the same upper estimate. For $d>r$, $z$ is in the class with minimum $b_{i+d-r}>y$. These contradictions prove the exclusion. The first $r$ steps from $y$ grow strictly, and all later states exceed $y$ by the bound on future minima.

To prove permanent intercept optimality, if there were a loss, the alignment in Pairs §3 supplies a competitor $w$ with exponent deficit $j\ge0$ and $w<3^j y$ meeting $y$ at equal time. Extend that meeting to some date $r+m$. Use Pairs (5)–(6) with $h=0,\ R=r,\ a=A$ and put $W=T^r w$. All states $T^l W$ are in the synchronous classes with minima $b_{i+l}$, because the trajectories eventually agree. Thus now
$$
          \mathcal R(W)/W\le\exp(C_i/3)-1,\qquad
          3^d v_r\le1+(A+1)(\exp(C_i/3)-1)\le(4/3)^r .
$$
As in Pairs §2 the strict lower bound if $v_r$ has avoided 1 is incompatible with this. Otherwise $v_r=1,\ d>0$ and $W=(A+1)/3^d-1<A$, contradicting minimality. The same predecessor proof as in Pairs §3 applies, since a prefix of length $>r$ would give an excluded smaller arrival. This proves the result.

At dates with $F_i\le M$ the left side of (4) is at most $1+M/3+o(1)$ as $i$ tends to infinity. Thus **a fixed length** $r$ with $(4/3)^r>1+M/3$ suffices for all late such indices provided the indicated ternary condition holds. For example $M=6$ permits $r=4$. To select the descending pair one also needs $2^r u\equiv6\bmod9$.

## 3. Scope

This is one way a permanent pair would be forced from an escape with additional arithmetic information. It localizes the search at a synchronous minimum and relates it to future growth. It does **not** assert that a permanent pair implies this condition or that every escaping component must realize (4). The general existence of permanent pairs on a hypothetical bad component is a separate proposed result of [PR 251, Winner pairs §2–3](https://github.com/GettysburgResearch/collatz/blob/738ed839c92ed142c20a1fc18f43d1f605326298/research/inverse-circuits-20261220/Collatz-Winner-Pairs.md). Establishing (4) would further constrain which pairs one can search for. There is no independence assumption between the reciprocal sum and the trits of $b_i$. Even on an escape, proving bounded $F_i$ by (3) requires a speed hypothesis. The finite sampling theorems do not justify that hypothesis or independence for a specified orbit.

