# From logspace to first descent, with a gap in height

**PROPOSED.** This proof uses the finite switch construction specified below. The proof of that input is separate. Its inspiration is the [draft posted by Tristan Stérin](../sources/computation.md) on Collatz parity. The forest construction, height readout, protection from early mergers and decoder given here are separate arguments. No claim of priority or formal verification is intended.

We use $T(2z)=z,\ T(2z+1)=3z+2$ and ordinary positive inputs written in binary without leading zeros. Write $\ell=\ell(X)$ for bit length and $\tau(X)=\min\{j\ge1:T^j(X)<X\}$, allowing infinity.

## Result

Subject to the switch lemma, deciding $\tau(X)\le\ell$ is **L-hard under nonuniform TC⁰ many-one reductions**. For every source language the output length is polynomial in the input length. The map distinguishes the following two cases, with $t=\ell-1$.

| Answer | First descent | Height |
|---|---|---|
| Yes | $\tau=t$ | $X/2<T^t(X)<4X/5$ |
| No | $\tau>t+\lfloor\ell/5\rfloor$ | $T^t(X)>2^{\ell/5}X$ |

In both cases every positive time before $t$ is strictly above $X$. The result holds for the decision question on the ordinary clock as well, with different padding. Section 5 gives a variant avoiding large families of smaller partners through a linear fraction of the trajectory. Section 6 gives a matching **advice** upper bound on the encoded family.

The proof of the transfer applies to a much simpler device too. Three of [Stérin's five-label blocks](../descent/Collatz_first_descent.md) already give the NC¹ version without the polynomial-width switch lemma.

## 1. A reversible program with only literal controls

Take a deterministic logspace decider on $n$ bits. It has polynomially many configurations, including head positions, and a halting run cannot repeat one. Unroll for this many dates. Put one vertex per dated configuration and add two extra sinks A and R. A nonterminal configuration at an early date points to its successor at the next date. Halting configurations point to their answer sink. Give any remaining last-date configuration an edge to R. The actual run is unchanged. Each edge is selected by a constant or a single input literal, since all machine state except the scanned input bit is in the vertex. Duplicate choices of the same edge may be consolidated.

The selected undirected edges form a forest with two components. The graph is acyclic as a directed graph, and each vertex has one eventual sink. An undirected cycle would require every vertex on it to use its sole outgoing edge along that cycle, impossible. The start vertex $s$ belongs to A's component exactly upon acceptance.

On a vertex register perform the transpositions of the selected edges in a fixed order. Their product $P$ has one permutation cycle on each tree. In fact each edge joins two previously separate components, and transposing a point from each splices their two permutation cycles into one.

Let $V$ be the total number of vertices. Start at $s$ with counter zero modulo $V+1$ and an output bit zero. Repeat $V$ times the operation of applying $P$ and adding one to the counter if the new vertex is A. This counts between one and $V$ visits on acceptance and none on rejection. Flip the output bit exactly for counter zero, then undo all walk and counter operations without touching that bit. The final register is $(s,0,e)$ with $e=0$ for acceptance and $e=1$ otherwise.

The whole register has $2V(V+1)$ possible values. Give the two designated ones indices 0 and 1. Each operation is a constant permutation or a fixed list of transpositions controlled by literals. Expand a transposition $(i,j)$, $i<j$, by walking the point at $i$ along the adjacent edges up to $j$ and then walking back on all those edges except the last one. Copies of a controlled swap use the same literal. This costs polynomially many adjacent switches on polynomially many labels. The same reasoning works for logspace with polynomial advice, where advice queries are constants after fixing the input length.

## 2. Exact input required from the switch lemma

Here is the full interface used below. All residue computations of rationals with odd denominator use the inverse of that denominator. The identities can equivalently be read modulo arbitrary powers of two with the usual loss of one bit per step.

For the program in §1, let $K\ge1$ be its polynomial physical length. A TC⁰-computable residue $B$ (to polynomially many bits) encodes its instructions. There are fixed constants $b_0,b_1\in\mathbb Z[1/3]$ and $0\le s_0\le s_1\le K$ such that for the actual output $e$,

$$
 T^K(B+2^K H)=b_e+3^{s_e}H.                                      \tag{1}
$$

The two forms are distinct and $\delta=b_1-3^{s_1-s_0}b_0$ is an ordinary integer of absolute value at most $3^K$. All constants except $B$ are independent of which literals are true. Only residues of the constants to polynomial precision are needed in the encoding.

To see how this follows from [the switch construction](PHYSICAL.md), use initial records $3^{iD}H_0$, start at label 0 and write the successive substitutions as $H_j=r_j+2^{k_j}H_{j+1}$. Thus $B=\sum_j 2^{t_j}r_j$, where $t_j$ counts the bits before chunk $j$. Each $r_j$ is fixed or selected from two constants by one literal. At the end the record at each position is the same for every switch setting. Each of positions 0 and 1 can receive the initial label 0 under some settings, allowing the physical switches to be varied independently. For example, append an adjacent switch of 0 and 1 fixed off in the actual program. The exponents in those positions therefore count actual odd departures from label 0 for some settings, and are at most $K$. The final exponents are ordered with a positive gap in the polynomial-width construction.

For clarity, in any one history the terminal records at positions 0 and 1 arise from initial records $3^{i_j D} H_0$. Let $u_j$ be their odd counts. Then $s_j=i_j D+u_j$, and
$$
 b_j=2^{-K}3^{s_j} B + E_j,\qquad
 0\le E_j\le(3/2)^{u_j}-1,\qquad 2^K E_j\in\mathbb Z .
$$
The last bound follows by accumulating the additive $1/2$ at odd steps and ignoring any later halvings for an upper bound. In $\delta$ the terms in $B$ cancel. It is both dyadic and in $\mathbb Z[1/3]$, hence integral. Since $0\le u_j\le s_j$, both nonnegative terms in $E_1-3^{s_1-s_0}E_0$ are bounded by $3^{s_1}\le3^K$.

For the constant-width version one can instead take $K=59q$, $s_0=s_1=34q$, $b_0=0,b_1=1$ using the exact rational backward anchor (replace modular reduction by equality in the unrolled sum) of the [earlier note](../descent/Collatz_first_descent.md). Here $q$ counts fixed-length instructions and the final continuation is normalized as in (1).

## 3. Convert the answer into many forced parities

We explain the terminal mechanism first. Let $d=s_1-s_0$. If $\delta\ne0$, impose $b_0+3^{s_0}H\equiv0\bmod 2^p$. Then the other output is $\delta\bmod 2^p$. Put $\epsilon=0$.

If $\delta=0$, distinctness gives $d>0$. Put $\epsilon=1$ and impose $b_0+3^{s_0}H\equiv-1/3\bmod 2^{p+1}$. Both outputs are odd, and one shortcut sends them to $0$ and $(1-3^d)/2$ modulo $2^p$. In either case there is a fixed choice of $H$ to $p+\epsilon$ bits. The resulting residues are zero and a **nonzero signed integer** $\Delta$ with $|\Delta|\le3^K$.

Why does this help without knowing the future of $\Delta$? No nonzero integer maps to zero. If $u$ of the first $p$ departures of $\Delta$ are odd, the even branch divides magnitude by two and the odd branch increases magnitude by at most a factor two. Hence
$$
 1\le |T^p(\Delta)|\le 2^{2u-p}|\Delta|.                        \tag{2}
$$
Choosing $p$ substantially larger than the bit length of $|\Delta|$ forces many odd departures. This observation does not assume anything about convergence, including for positive $\Delta$.

We also prepend two fixed steps to control the end of the initial ascent. Let $U=B+2^K H$. Set
$$
 m=K+2+\epsilon,\quad s=1+s_0+\epsilon,\quad
 p\ge32m,\quad M=2^{m+p},\quad
 Y_* = 2(2U-1)/3\bmod M .                                          \tag{3}
$$
The two steps from $Y_*$ have parities even, odd and give $U$ modulo $2^{K+\epsilon+p}$. In particular $Y_*\equiv2\bmod4$. Thus the first $m$ steps from any positive lift of $Y_*$ have $s$ or $s+d$ odd departures and the next $p$ departures are those of 0 or $\Delta$. By (2), since $|\Delta|<2^{2m}$, in the latter case
$$
                        2u\ge p-2m.                              \tag{4}
$$

## 4. The ordinary seed and first crossing

Let $r$ be the smallest nonnegative integer for which
$$
 R=3^{r+s}/2^{r+m+p}\ge1/2 .
$$
We have $1/2\le R<3/4$, since the initial ratio is below $1/2$ and each increment multiplies it by $3/2$. Also $r\le 2(m+p)$ since $9>8$. Take
$$
 q\equiv3^{-r}(Y_*+1)\pmod M,\quad M\le q<2M,\quad
 X=2^r q-1,\quad t=r+m+p .
$$
Here $q$ is odd, so $M<q<2M$ and $\ell=t+1$. The first $r$ steps strictly increase the seed to $3^r q-1\equiv Y_*\bmod M$. Throughout the following $m$ steps even the lower bound $(3/2)^r2^{-m}X$ exceeds $X$, because the ratio is $2^p R/3^s>1$. At the end of those $m$ steps the state exceeds $2^p RX$, strictly due to the additive term in the ascent. Consequently every time from 1 through $t-1$ is above $X$.

On acceptance the final $p$ steps are halvings. For a path with $v$ odd steps the total additive effect is at most $(3/2)^v-1$, as in §2. Thus
$$
 RX<T^t(X)<RX+(3/2)^t\le (R+(3/4)^t)X<4X/5 .
$$
On rejection,
$$
 T^t(X)>3^{d+u}RX>2^{\ell/5}X .
$$
Indeed $\ell\le 3(p+m)+1$ and $3^{15}>2^{23}$ give the claim for $p=32m$, since $u\ge15m$ and $\ell\le100m$. For larger $p$, each two extra steps add at least one to the lower bound on $u$, while the upper bound on $\ell/5$ rises by $6/5<\log_2 3$. At the first extra step round (4) up. Even $\lfloor\ell/5\rfloor$ subsequent halvings cannot cause descent.

All choices affecting the length are fixed before the input bits are known. Modular inverses by fixed odd numbers and the residues of $H$ and the $r_j$ are advice. Selecting constants, summing polynomially many polynomial-bit numbers, multiplying by constants and extracting bits are in nonuniform TC⁰. See [Hesse, Allender and Barrington](https://people.cs.rutgers.edu/~allender/papers/division.pdf) for the arithmetic operations. Thus the encoding does not evaluate the underlying program.

**Ordinary clock.** If the odd operation and its first halving are separate, increase the high part of $q$ by replacing $M$ with $2^{r+s}M$ in its representative interval, keeping the residue unchanged. Equivalently add $(2^{r+s}-1)M$ to $q$. Now the length is $\ell+r+s$ and the same proof applies up to shortcut $t$. On acceptance the first ordinary descent occurs at $t+r+s$. On rejection the ordinary time for $t$ shortcuts is at least $t+r+s$. Every inserted odd image exceeds its source. The strict survival through shortcut $t+1$ therefore suffices to reject on the ordinary clock too.

## 5. Protecting the early orbit from smaller competitors

Set $p=32m$. Take the residue $z=X\bmod2^t$ and change the seed to
$$
 X'=2^t(2^{10m-1}+a)+z,\qquad 0\le a<3^{5m},\qquad X'\equiv1\pmod {3^{5m}} .
$$
This is feasible by the coprime moduli and can be done by TC⁰ arithmetic with constants. Since $3^{5m}<2^{8m}$, the bit length $L=t+10m$ is fixed. All $t$ departure parities remain identical. The height estimates continue to hold relative to $X'$, including the rejection bound $T^t(X')>2^{22m}X'$. As $L\le109m$, acceptance gives descent at $L-10m$ and rejection gives survival beyond $L+\lfloor L/10\rfloor$.

In both cases $v_2(X'+1)=r$ and $3^r(X'+1)/2^r\equiv3\bmod4$ by (3). The immediate favorable exit of [PR 125](../sources/mergers.md) is disabled. Moreover $3^5<2^8$ in the inequality for $R$ gives $3r>157m-5$, hence $r\ge51m$. Apply [PR 196's two-anchor barrier](https://github.com/GettysburgResearch/collatz/blob/27d03cfe902660e06604eb55bb28ca3d2754ff48/research/astra-orbit-cycle-20261124/mergers/TWO_ANCHOR_MERGERS.md#L9-L18). For every $0<y<X'$ meeting the orbit at time $0\le i\le r+1$, at any competitor clock, the competitor must use at least
$$
                     \min(i,r)+5m+1
$$
odd steps. This last conclusion uses that proposed prior theorem. The hardness and height gap do not depend on it. There may be more expensive meetings, or cheap ones later. No part of the reduction claims to generate a least counterexample.

## 6. Recovering a program without executing its trajectory

Suppose the physical construction has one variable bit per controlled swap. Write its encoding
$$
 B=B_*+\sum_j z_j 2^{t_j}3^{-a_j},\qquad z_j\in\{0,1\},
$$
where $t_j<K$ are increasing positions and $a_j$ are nondecreasing exponents. Let
$$
 2^{t_{j+1}-t_j}\ge16\cdot 3^{a_{j+1}-a_j}.
$$
Given an encoded seed, invert the initial ascent by $Y=3^r((X+1)/2^r)-1$ and obtain $U=(3Y+2)/4$. For swap $j$ reduce $3^{a_j}(U-B_*)$ modulo $2^{t_j+1}$. Later contributions vanish. Earlier terms are nonnegative integers of total size at most $2^{t_j}\sum_{h\ge1}16^{-h}<2^{t_j}$. The bit at position $t_j$ is exactly $z_j$.

These independent bit extractions have nonuniform TC⁰ circuits. A logspace machine with polynomial advice then follows the selected swaps, storing only its label, the date and scratch space to evaluate a constant-depth threshold circuit by counting inputs recursively. The result on the promise of a valid encoding is in L/poly. To distinguish source lengths in a fixed reduction, take $p$ to be an increasing polynomial large enough that the resulting $t$ strictly increases with source length. For example $t=\lceil ((m+p)\log_2 3-s\log_2 3-1)/(\log_2 3-1)\rceil$ by the definition of $r$. Choose successive increments of $p$ larger than an upper bound for the previous $m$, possible with polynomial growth. The protected version in §5 instead works with the source parameters supplied or with additional padding and adjusted constants.

For a single complete promise family, use the fixed logspace problem of reachability in a directed graph of outdegree one. It is L-hard even under projections with constants by the configuration graph construction in §1. Give each sink a self-loop for this outdegree-one input format, omitting those loops when forming the forest. With nonuniform reductions the same argument applies to L/poly. Thus under the switch and spacing hypotheses the particular promise problem is complete for L/poly under nonuniform TC⁰ reductions. This upper bound does not apply to arbitrary seeds.

The distinction is important. The reduction produces instances for which the exact transient can encode a logspace answer, yet that answer is accessible through the underlying switches. It gives no sequential time lower bound.
