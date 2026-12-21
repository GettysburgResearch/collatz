# When a Boolean computation decides the first Collatz descent

**Research note · 20 December 2026 · Proposed argument**

A modification of Tristan Stérin’s permutation construction turns a circuit’s output into a large separation in height. The very same specially encoded inputs admit a parallel shortcut. Section 6 gives a separate parallel construction for typical inputs. None of these claims assumes the Collatz conjecture or establishes the long-term behavior of all orbits.

The reductions below are nonuniform. The proof is written mathematics with finite checks. I have not formalized these extensions in Lean or Rocq, and make no claim of priority.

## 1. Precisely which prediction problem?

Use the shortcut map $T(x)=x/2$ for even $x$ and $T(x)=(3x+1)/2$ for odd $x$. Let $L$ be the binary length of the positive integer $X$, with no leading zeros, and put

$$
\tau(X)=\min\{j\ge 1:T^j(X)<X\},
$$

with value $+\infty$ when the set is empty.

**Proposed result.** Deciding $\tau(X)\le L$ is $\mathrm{NC}^1$-hard under nonuniform $\mathrm{TC}^0$ many-one reductions. In fact the reduction produces only the following two types of inputs, with $t=L-1$.

| Final program state | First descent | Height at step $t$ |
|---|---|---|
| 0 | $\tau(X)=t$ | $X/2<T^t(X)<4X/5$ |
| 1 | $\tau(X)>t+\lfloor L/5\rfloor$ | $T^t(X)>2^{L/5}X$ |

All positive times before $t$ give heights strictly above $X$. The separation also makes even very coarse multiplicative approximation at that time hard with one query and a threshold comparison. For example an approximation within a factor $2^{\lfloor L/12\rfloor}$ distinguishes the cases by comparison with $2^{\lfloor L/12\rfloor} X$.

Here $\mathrm{NC}^1$ uses polynomial-size, logarithmic-depth Boolean circuits of bounded fan-in. The encoder uses polynomial-size, constant-depth threshold circuits, with constants allowed to depend on the source family and input length. The output length is polynomial in the original circuit input length. No separation between complexity classes is assumed.

## 2. The finite input from Stérin

Barrington’s theorem gives a polynomial-length list of even permutations on five symbols. Each instruction depends on at most one input bit. The product, applied in order to 0, ends at either 0 or 1 according to the Boolean answer. Negate the original Boolean predicate if necessary so that state 0 represents acceptance.

Stérin uses $d=(0,1,3,7,10)$ and realizes an instruction $g$ in 59 shortcut steps with exactly 34 odd departures from each of five starts. Write $B=2^{59}$ and $A=3^{34}$. It suffices to use three rows of [his table](https://tristan.st/computing_with_collatz/a5-constants.txt). The rightmost column can be recomputed from the first two.

| Images of 0,1,2,3,4 | $r_g$ | $w_g$ |
|---|---:|---:|
| 0,1,2,3,4 | 481830689072578523 | 13939505713147609 |
| 1,2,0,3,4 | 186625194282217882 | 5399122598275177 |
| 1,2,3,4,0 | 183098079513016552 | 5297082114779110 |

Direct iteration gives $T^{59}(r_g+d_i)=w_g+d_{g(i)}$. Adding $Bh$ preserves the 59 departure parities and adds $Ah$ to the output. Indeed after $j$ steps the difference is $2^{59-j}3^{s_j}h$ with $s_j$ the number of odd steps so far. Consequently

$$
T^{59}(r_g+Bh+d_i)=w_g+Ah+d_{g(i)}. \tag{1}
$$

These generators reach all 60 elements of $A_5$ in at most eight instructions by enumeration. Use the identity to pad each original instruction to eight, so the new length $m\ge 1$ is independent of the input bits. A constant program may also be padded. This finite replacement keeps every choice local to one input bit.

## 3. Use the final state to control many halvings

Choose $p=64m$. Require the anchor at the end of the program to be divisible by $2^p$. The actual output will be that anchor plus the final offset 0 or 1.

Start with $a=0$, $M=2^p$ and process the instructions from last to first. For each $g$ take the least nonnegative residue $h=(a-w_g)A^{-1}\bmod M$, then replace

$$
(a,M)\longleftarrow(r_g+Bh,BM).
$$

Inverses exist because $A$ is odd. Equation (1) shows by induction that any starting anchor congruent to the resulting $a$ modulo $M$ will do. At completion $M=2^{59m+p}$ and $0\le a<M$. In particular $a\ne M-1$, since its low 59 bits are one of the three listed residues.

For the initial ascent, choose the smallest nonnegative $r$ such that

$$
R=(3/2)^r (A/B)^m 2^{-p}\ge 1/2.
$$

Then $1/2\le R<3/4$, and $1\le r\le120m$ since $3^{154}>2^{243}$. Set

$$
u=((a+1)3^{-r})\bmod M,\qquad q=M+u,\qquad X=2^r q-1.
$$

We have $0<u<M$, so $X$ has exactly $L=r+59m+p+1$ bits. The first $r$ departures are odd, with $T^j(X)=3^j2^{r-j}q-1$ for $0\le j\le r$. Thus $T^r(X)=3^r q-1\equiv a\pmod M$. The next $59m$ steps execute the program. Write $Y=T^{r+59m}(X)$. It is congruent to the final state modulo $2^p$.

**Circuit cost.** If $g_1,\ldots,g_m$ are in forward order, the backward construction unrolls to

$$
a\equiv\sum_{j=1}^{m}(BA^{-1})^{j-1}(r_{g_j}-BA^{-1}w_{g_j})\pmod M.
$$

Take all inverses here modulo the final $M$. This expression follows by expanding one backward update modulo its enlarged modulus. For each position the two possible terms can be hardwired. Selection, iterated addition, multiplication by constants, low-bit extraction and shifts are in nonuniform $\mathrm{TC}^0$. The integer $r$ is fixed by $m$ and needs no input-dependent search. The reference Python implementation uses loops for convenience.

## 4. Proof of the gap

Every positive step in the initial ascent increases the current value. The multiplier ignoring additive corrections at the end of the program is $2^pR\ge2^{p-1}$. Earlier block boundaries have at least that multiplier since $A/B<1$. Inside a block at most 25 steps can reduce height, each by a factor two. Thus the entire program stays above $X$, even with the conservative lower bound $2^{p-1-25}X$.

For $1\le j<p$ the bound $T^j(Y)\ge 2^{-j}Y>X$ follows because $Y>2^{p-1}X$ strictly. The initial odd run already contributes a strictly positive additive term.

**State 0.** All $p$ final steps are halvings. For any shortcut path of length $t$ with $s$ odd departures, the difference between its endpoint and $3^s X/2^t$ lies between zero and $(3/2)^s-1$. To see this, the $j$th odd step counted backward contributes at most $3^{j-1}/2^j$. In this case $s=r+34m$, so

$$
RX<T^t(X)<RX+(3/2)^s\le RX+(3/4)^t X<4X/5.
$$

The last bounds use $X\ge2^t$, $s\le t$ and $t\ge123$. This is the first strict descent.

**State 1.** The $p$ low bits force the same $p$ departure parities as the starting value 1. Exactly $p/2$ are odd. Hence

$$
T^t(X)\ge3^{p/2}Y/2^p>3^{32m}X/2>2^{L/5}X.
$$

Indeed $3^{32}>2^{50}$ and $L\le243m+1\le244m$. Even an uninterrupted run of $\lfloor L/5\rfloor$ subsequent halvings leaves the orbit above $X$. This proves the table.

**Ordinary Collatz clock.** With $3x+1$ and the next halving counted separately, set $s=r+34m$ and replace only $q$ by $2^s M+u$. The bit length increases by $s$. The prefix and program insert exactly $s$ extra steps before $Y$, each intermediate odd image exceeding its source. In state 0, the next $p$ ordinary steps halve and the first descent is at the new length minus one. In state 1 there is no descent through the new length, since by then at most $p+1$ further shortcut steps have occurred, and any additional intermediate odd image is larger. This proves hardness of the same decision with the ordinary clock. The quantitative table above concerns the shortcut clock.

## 5. A parallel shortcut on the encoded family

On the promise of a valid encoded input for the shortcut construction, the decision itself is in nonuniform $\mathrm{NC}^1$. The program is recoverable from the starting integer. The bit length determines $m$ since $r$ is nondecreasing and $L$ strictly increasing in $m$. Compute $y_0=3^r((X+1)/2^r)-1$ directly. Let $y_j$ be the actual value after the next $j$ blocks and $z_j=(A/B)^j y_0$. The additive bound in Section 4 gives

$$
0\le y_j-z_j<\frac{(3/2)^{34}}{1-A/B}<2^{20}.
$$

For $0\le j<m$, equation (1) places $y_j\bmod B$ within 10 of $r_{g_{j+1}}$ on the circle modulo $B$. Thus $\lfloor z_j\rfloor\bmod B$ is within $2^{21}$ of that residue. The three residues have pairwise circular distance greater than $2^{22}$. Compute every estimate in parallel by multiplying by a hardwired integer and shifting. The closest residue recovers each instruction. Compose these constant-size permutations by a balanced binary tree of depth $O(\log L)$.

The encoded promise problem is therefore complete for nonuniform $\mathrm{NC}^1$ under the stated reductions. For unrestricted inputs Section 1 gives a lower bound only. The two conclusions are compatible. An $\mathrm{NC}^1$ lower bound does not require serial execution.

## 6. A separate parallel bound for typical starts

For any fixed positive integer $c$ there is a nonuniform polynomial-size, $O(\log^2 L)$-depth circuit which, on an $L$-bit input, returns all the first $L$ shortcut iterates or explicitly signals overflow. It gives exact answers whenever it succeeds. On uniform $L$-bit positive integers the fraction of overflows is $O(L^{-c})$.

For $y_j=T^j(X)$, put $s_j$ equal to the odd count before $j$ and $b_j=y_j-3^{s_j}X/2^j$. The state needed at time $j$ is

$$
(s_j,d_j),\qquad d_j=y_j-\lfloor3^{s_j}X/2^j\rfloor=\lceil b_j\rceil.
$$

Keep $0\le s_j\le j$ and $0\le d_j\le H=L^{c+2}$. For each possible state at each layer, reconstruct $y_j$ from the formula, take a shortcut step, and compute the next state or an absorbing overflow symbol. These tables have polynomial size and can be built concurrently. Invalid hypothetical states may go to overflow. The true initial state is $(0,0)$. A balanced composition tree computes any prefix of the tables in $O(\log^2 L)$ depth by using a polynomial-size multiplexer at each level. Duplicating the trees for all prefixes still has polynomial size.

The first $L-1$ parity bits are independent and fair because the first $k$ parities biject with residues modulo $2^k$. This bijection follows inductively since changing the next input bit flips the next parity by the odd multiplier in the shift identity. With $e_j=y_j\bmod 2$ we have

$$
b_{j+1}=3^{e_j} b_j/2 +e_j/2,\qquad b_0=0.
$$

Thus $\mathbb E b_j=j/4$ through $j=L-1$, and $\mathbb E b_L\le3(L-1)/8+1/2$. Summing and applying Markov's inequality bounds overflow probability by $(L+1)^2/(8H)$.

This construction also works deterministically for any polynomial horizon when every ratio of a later height to an earlier height within that horizon is polynomially bounded, with fixed exponents given in advance. Each additive contribution to $b_j$ is at most half of such a ratio, so a polynomial bound on $d_j$ suffices. Large excursions are an obstruction to this particular table construction. They do not imply a lower bound for other algorithms.

## 7. Verification and research use

Run the accompanying checker with Python 3.10 or later, with assertions enabled. It uses only integer arithmetic and the standard library. It verifies the three generators on all five offsets, their outputs and odd counts, generation of $A_5$, the numerical bounds, and the decoding and descent tests. It enumerates all words of lengths 1 through 7 over these generators, then 50 seeded samples up to length 50. Of 3,329 words, 1,244 end in state 0 or 1 and were tested for descent on both clocks. The remaining 2,085 test decoding only. The checks do not verify circuit complexity or unbounded quantifiers.

A separate replay from the full published table checked all 300 transitions and both clocks on all 1,464 one- and two-instruction words ending at 0 or 1. Use [the extended replay](replay_table.py) with the pinned CSV as described in [the source notes](../sources/computation.md). The three generators suffice for the argument, so the full table is unnecessary for the accompanying checker.

The reduction deliberately pays for its computation with a long increasing prefix and a long controlled suffix. It tells us little about a hypothetical orbit repeating this behavior indefinitely. A useful next test is whether complexity persists past the initial bits under a uniform restriction on the size of all intervening excursions. For the conjecture, the goal remains to force either descent or a meeting with a smaller positive launch, allowing different arrival times.

### Sources

- [Tristan Stérin, Collatz prediction is NC¹-hard, 7 December 2026](https://tristan.st/blog/computing_with_collatz). Source of the parity reduction, the 59-step construction, and the [Rocq development](https://github.com/tcosmo/computing_with_collatz/tree/main/NC1). The descent, decoding and typical-input arguments in this note are separate deductions.
- [David Barrington, Bounded-Width Polynomial-Size Branching Programs Recognize Exactly Those Languages in NC¹](https://people.cs.umass.edu/~barring/publications/bwbp.pdf). Source of the five-state program theorem.
- [William Hesse, Eric Allender and David Barrington, Uniform Constant-Depth Threshold Circuits for Division and Iterated Multiplication](https://people.cs.rutgers.edu/~allender/papers/division.pdf). Background on the circuit arithmetic.
