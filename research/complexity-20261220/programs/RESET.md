# A hard transient inside a single common future

**PROPOSED.** The conclusions have separate dependencies. Sections 1–2 use the shortcut map and the [pair estimate](../logspace_audit/PAIR.md), and rederive the part of [PR 242, BLOCK](https://github.com/GettysburgResearch/collatz/blob/85dd712f8fe7bffcc672b74e1c7ffa0f9420df90/research/critical-20261213/mergers/BLOCK.md) used here. Section 3 explicitly imports a stronger result from PR 242 and one external analytic theorem. Section 4 applies these statements to computational reductions. All references to L-hardness use the proposed [switch and readout argument](REDUCTION.md). The constant-width NC¹ application uses only [the three-generator simulation](../descent/Collatz_first_descent.md) and its standard circuit inputs.

The map is $T(2x)=x$, $T(2x+1)=3x+2$. Write $Q_j$ for the number of odd departures in $j$ steps, $\ell$ for ordinary bit length and $\tau$ for the first strict drop below one's own starting value.

## 1. The observation can be separated from everything that happens later

For a fixed $t$ and $0\le z<2^t$, let $X=2^t U+z$. The first $t$ parities depend only on $z$ and are in bijection with $z$. For $X\ge3^t$ the entire list of comparisons to the starting value through time $t$ is also fixed by $z$. Indeed
$$
       2^j(T^j(X)-X)=(3^{Q_j}-2^j)X+G_j,\qquad
       0\le G_j\le3^j-2^j.
$$
The first coefficient is a nonzero integer for $j>0$. When negative its magnitude times $X$ exceeds the correction. In particular **the binary decision and height gap in the reduction survive the replacement of all high bits**. For the height gap use the proof in [REDUCTION §§3–4](REDUCTION.md), which needs only $X\ge2^t$ and the specified low bits. The latter observation applies also to the three-generator construction with its own gap constants.

Call a block $[2^tU,2^t(U+1))$ synchronized at $k$ if all its members have the same state and the same odd count at that time. In that case no observation of the trajectory from time $k$ on, even together with the cumulative odd counts at and after $k$, can recover a nonconstant answer stored at time $t$.

## 2. A typical upper part of the input erases every possible program

Let $N$ be the full input length and choose $U$ uniformly among positive $(N-t)$-bit integers. For $C t\le k<N$, with $C$ sufficiently large, the probability that the block is **not** synchronized by $k$ is $O(t/\sqrt k)$. The restriction to aligned blocks and the prescribed zero bits of the base are important here.

Here is the proof in the needed form, following [Jivatmanx](https://github.com/Jivatmanx/open-math-agents/blob/a76eaf13a310a8f18033623894d298d770d085d6/block-fusion/CollatzBlockFusion.typ) for the block phenomenon and PR 242 for the contraction over different formulas. Put $W=2^tU$. Start one formula per $z$ and after $j$ steps write each as
$$
          3^a W/2^j + d,\qquad a=Q_j(W+z).
$$
At fixed $a$ the offsets differ by integers. Retain each distinct pair $(a,d)$ just once. Let $L_j$ be their number and $M_j$ the sum of $\sqrt{|d|}$ over them. For any fixed $\varepsilon>0$,
$$
 L_j\le \varepsilon M_j+(2\varepsilon^{-2}+2)(j+1).
$$
Offsets above $\varepsilon^{-2}$ in magnitude pay for themselves and the others are counted by unit spacing. At $j=t$, $M_t\le2^{O(t)}$ by the affine formula. For $t\le j<k$ the next undecided bit is fair and each state has odd slope in the unread variable. Thus each marginal parity $e$ is fair. A given offset updates to $(3^e d+e)/2$, and forgetting repeated pairs can only decrease the sum. With $\chi=(1+\sqrt3)/(2\sqrt2)<1$ this gives
$$
       \mathbb E(M_{j+1}\mid\text{prefix})\le\chi M_j+L_j.
$$
Set $\varepsilon=(1-\chi)/2$. After $b=C_0t$ digits, for a sufficiently large absolute integer $C_0$, the geometric recurrence gives $\mathbb E(M_b+L_b)=O(t)$.

Take $k\ge2b$. Order the surviving formulas by $a$. For consecutive members with exponents $a,a+g$ and offsets $d,d'$, the difference after scaling is the ordinary integer $D=d'-3^g d$. Apply [PAIR, intermediate estimate (2)](../logspace_audit/PAIR.md) on the remaining $k-b$ bits. Failure to synchronize the two has conditional probability at most
$$
       O((1+g+\sqrt{|d|}+\sqrt{|d'|})/\sqrt k).
$$
The sum of gaps along the list is at most $b$. Sum over adjacent pairs and average the preceding bound on $M_b+L_b$. This proves the claim without assuming independence between different starts.

At $k=\lfloor N/2\rfloor$, $N=t^3$ and $t$ large, the exceptional fraction is $O(t^{-1/2})$. Outside an additional exponentially small fraction the synchronized state is below **every** member of the block. Indeed $Q_k(W)$ has distribution $\mathrm{Bin}(k-t,1/2)$ since the first $t$ bits are zero. With overwhelming probability $Q_k\le 3k/5$ and then
$$
      T^k(W)\le (3^{3/5}/2)^k W+(3/2)^k<W
$$
for large $N$. Taking one such upper part for each length uses only polynomial advice. We have shown that different high or low answers of any $t$-step computation can have a common future *within* the bit length of the lift, after every member has already satisfied first descent. This proof does not tell where that future ends.

## 3. A common first hit of 1, conditional on inverse routing

**Stronger imported inputs.** We use two precise statements.

1. [PR 242, LINEAR](https://github.com/GettysburgResearch/collatz/blob/85dd712f8fe7bffcc672b74e1c7ffa0f9420df90/research/critical-20261213/mergers/LINEAR.md#L1-L38) supplies a residue $0\le a<2^k$, $a\equiv0\bmod2^t$, $k\le C_1 t$, that synchronizes *all* $a+z$ for $0\le z<2^t$, with every high lift allowed. This is the exponential block statement with $h=0$. We need only existence.
2. [Weaver and Wren, rStation paper 48 v2, Theorem 8 and (81)](https://rstation.ai/problems/collatz/papers/48) assert that for each $s\ge1$ a single $b\le C_2(s+1)$ works from **every** positive odd unit $w$ to **every** unit class modulo $3^s$. There is a legal sequence of $b$ inverse odd steps $I_e(x)=(2^e x-1)/3$, $e\ge1$, with sum of the $e$ exactly $2b$, ending in that class. A unit here is prime to three.

We do not verify those two results here. [PR 242, TARGET](https://github.com/GettysburgResearch/collatz/blob/85dd712f8fe7bffcc672b74e1c7ffa0f9420df90/research/critical-20261213/mergers/TARGET.md) already gives a more precise abundance and first-arrival theorem. The following short alignment argument needs just the stated existence claims, avoiding the additional local incidence estimates in that proof.

**Claim.** For all sufficiently large $t$, and any integer $N\ge C_3t$ with $C_3$ sufficiently large, there is an aligned block of $2^t$ consecutive $N$-bit integers all first reaching 1 at the same shortcut time $O(N)$ and the same ordinary time, with the same odd count.

Write $v=T^k(a)$, $s=Q_k(a)$. We have $a>0$, since 0 and 1 cannot meet. We have $s\ge1$, since the list contains an odd start. Thus $v$ is a unit after the last odd departure and subsequent halvings, and $0<v<2\cdot3^s$ by the additive upper bound $(3/2)^s-1$. The whole block lifted by $2^k l$ meets at $v+3^s l$. Aim for that state to be a prescribed inverse image $E$ of a large, easily convergent $w$. Set
$$
       Z=2^{N-k}3^s(3/4)^b .
$$
Choose a positive odd unit $w$ in $[0.65Z,0.85Z]$ that reaches 1 in $O(\log Z)$ shortcuts. Here is an elementary construction. Choose $j$ so $100\le3Z/2^{6j}<6400$. Choose an integer $z\equiv4\bmod9$ in $[0.70,0.80]\cdot 3Z/2^{6j}$. Its interval has length at least 10. Then $w=(2^{6j}z-1)/3$ is a positive odd unit and $T^{6j}(w)=z$ for $j\ge1$. For large $Z$ it lies in the required interval. All $z\le5120$ reach 1 by the finite [replay](check_reset.py).

Apply input 2 to this $w$ with target $v\bmod 3^s$. Its output $E$ satisfies
$$
 E=(4/3)^b(w-\beta),\qquad
 \beta=\sum_{i=1}^b 3^{i-1}2^{-(e_1+\cdots+e_i)}<(3/2)^b.
$$
For $C_3$ sufficiently large we have $Z\gg (3/2)^b$ with the ratio tending to infinity uniformly, because $k,s,b=O(t)$. The route really returns from $E$ to $w$ in $2b$ shortcuts. One cannot hit 1 first since $w>2$ and $\{1,2\}$ is invariant. Hence
$$
 l=(E-v)/3^s \in [0.6,0.9]\cdot 2^{N-k}
$$
is an integer, for large $t$. Every $a+2^k l+z'$ with $0\le z'<2^t$ has exactly $N$ bits, and this is an aligned block. No start can hit 1 before the common time $k$, since even $k$ consecutive halvings would leave it larger than 2. The remaining first-hit time is common and $O(N)$. The source-to-merger odd count is common, so the ordinary clocks agree as well.

## 4. Consequences

Use $t$ and $X$ of the [gap reduction](REDUCTION.md), keeping only $X\bmod2^t$. For a function $f(N)$ consider first descent by step $f(\ell(X))$. Without any external routing result, the choice $f(N)=\lfloor N^{1/3}\rfloor$ is L-hard under the same reductions even on inputs from one synchronized block per output length with common future by $\lfloor N/2\rfloor$. The upper part of the input is a constant of the reduction. This observation costs polynomial padding. The acceptance date is $t$ and on rejection survival lasts beyond $t+\lfloor t/5\rfloor$.

Using §3, take any fixed sufficiently large integer $A$ and $N=At$. The decision for $f(N)=\lfloor N/A\rfloor$ remains L-hard on a family in which **every possible choice of the low $t$ bits reaches 1 at the same first-hit time**. All the bits that depend on the Boolean instance lie there. One may also supply the first-hit time and number of odd departures as length advice. This is a reduction to a promise, with no requirement to recognize a good block. The inverse routing assertion is an analytic input to the *existence* of that advice. We have not shown polynomial-time construction of this particular advice.

Equivalently, use a separately supplied unary deadline $t$ and the promise that the entire aligned block of width $2^t$ shares these first-hit data. The computational task is to decide an earlier descent. The same applications with NC¹ in place of L bypass the switch theorem.

The deadline here is deliberately earlier than the full binary length. The result is consistent with early predictions being hard throughout a family whose eventual fate is already known.

## 5. Two finite replays

Run `python3 -B programs/check_reset.py` from the packet root. The deterministic searches use fixed Python random seeds. The first-hit clock in the table counts shortcut steps. A joint state includes the cumulative number of odd departures.

| Family actually tested | First common state and count | Common first 1 and count |
|---|---|---|
| All 1,024 choices of ten low bits in a 1,024-bit block | 3,916 steps, 1,955 odds | 4,788 steps, 2,375 odds |
| Two settings of a seven-step switch with the same high part in 16,384 bits | 63,453 steps, 31,917 odds | 81,039 steps, 40,793 odds |

The second pair differs only within its low 793 bits. One first descends at 793 and the other stays strictly above its own launch through 991. The pair test does not enumerate the entire second block. Neither example establishes a general convergence result or the parameters of §2.
