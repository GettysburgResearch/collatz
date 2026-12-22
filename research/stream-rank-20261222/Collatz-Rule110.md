# Streaming two generations of Rule 110 in ordinary Collatz

**Research note · 22 December 2026 · Proposed, for review**

The finite construction below is independent of the analytic Collatz papers. It extends [PR 254, STREAM](https://github.com/GettysburgResearch/collatz/blob/b560e7e8f58e3c9765350f2f5e74a0ad222c03a3/research/ordinary-rule110-20261222/STREAM.md). A second argument limits the same design at growing depth. Neither argument establishes P-hardness or excludes P-hardness for the ordinary map.

## 1. Two overlapping rows on one trajectory

Use $T(2z)=z,\ T(2z+1)=3z+2$. For a bit string $x_0,\ldots,x_{n-1}$ let $F(x)$ take all consecutive triples through Rule 110, dropping two cells per generation. Thus $R(a,b,c)$ is bit $4a+2b+c$ of 110 counting from the least significant bit.

**Claim.** One positive launch $X$, specified by an affine residue in the raw bits, satisfies

$$
 T^{49j+4}(X)\bmod2=F(x)_{j-2}\quad(2\le j<n),
$$
$$
 T^{49j+8}(X)\bmod2=F^2(x)_{j-4}\quad(4\le j<n).
$$

Each slot has 26 odd departures. No operation intervenes between steps. Every first-row answer participates in its successive overlapping second-row updates where those updates exist. The state keeps the information needed for this reuse, without preserving every output as a separate bit. A second construction uses 48 steps, with the two readings in reverse chronological order inside each slot.

### The seven states

At each level encode the previous two bits $a,b$ by $s=b(1+a)$. The next output on bit $c$ is $f_s(c)$ where $(f_0,f_1,f_2)=(c,1,1-c)$. The replacement state is $c(1+[s\ne0])$.

Start with state $00$. On input $c$ and state $s=(r,t)$ compute

$$
 u=f_r(c),\qquad v=f_t(u),\qquad
 s'=\big(c(1+[r\ne0]),\,u(1+[t\ne0])\big).
$$

This is a description of the truth table, never a step required of the launch encoder. The seven reachable states and their offsets $p_s$ are below. The two output digits are $uv$.

| State | Offset | Next on 0 | Output on 0 | Next on 1 | Output on 1 |
|---|---:|---|---|---|---|
| 00 | 0 | 00 | 00 | 11 | 11 |
| 01 | −18 | 00 | 01 | 12 | 11 |
| 02 | −15 | 00 | 01 | 12 | 10 |
| 11 | 2159 | 02 | 11 | 22 | 11 |
| 12 | 2173 | 02 | 10 | 22 | 10 |
| 20 | 2171 | 01 | 11 | 20 | 00 |
| 22 | 2174 | 02 | 10 | 20 | 01 |

All seven can occur after eight bits. Their second-output responses to the four possible two-bit continuations are pairwise distinguishable. Thus seven states are necessary even for emitting the second row alone in this synchronized, deterministic, left-to-right model. The accompanying program checks these finite claims.

### Certificate

| $c$ | $A_c$ | $B_c$ |
|---|---:|---:|
| 0 | 463870501968277 | 2094496270184 |
| 1 | 390223750879638 | 1761961983513 |

For all 14 cases direct integer iteration gives

$$
 T^{49}(A_c+p_s)=B_c+p_{s'},\qquad Q_{49}(A_c+p_s)=26,
$$

with parities $u,v$ at dates 4 and 8. Here $Q_k$ counts odd inputs to the first $k$ steps. These equalities are the entire computational certificate. To find it, I first searched for pairs of translated seven-point sets giving the requested parities and mergers. The first 19 steps collapse the possibilities to three labels for input 0 and four for input 1. Two different paths of equal total clock and odd count route those labels back to the requisite offsets. After composition only the displayed constants matter.

### Proof for every width

Adding $2^k H$ to a launch with $q$ odd departures preserves the first $k$ parities and adds $3^q H$ to the endpoint. This follows step by step from the two branches of $T$. Set $\rho=2^{49}/3^{26}$. Choose $h\ge0$ and a desired terminal anchor $Z$ modulo $2^h$. Take the positive representative in $[1,2^{49n+h}]$ of

$$
 X \equiv \sum_{j=0}^{n-1}\rho^j(A_{x_j}-\rho B_{x_j})+\rho^n Z
       \pmod{2^{49n+h}}.
$$

Invert only odd denominators. Equivalently start with $z_n=Z$ and set $z_j=A_{x_j}+\rho(z_{j+1}-B_{x_j})$ at precision $49(n-j)+h$. The actual residue at time $49j$ is $z_j+p_{s_j}$ at that precision, by induction using the lift identity. This proves both observations and leaves $Z+p_{s_n}$ at precision $h$. Since each of $A_c,B_c$ is a function of one bit, the residue is affine in the raw input. Reading the bits in the encoder never requires computing a row. The closed formula also gives a logspace description using uniform iterated multiplication and division, with the inverse of an odd power of three obtained from a truncated geometric series for $1/3$ and powering.

For example, input **0011010011** gives **11111011**, then **000111**. The final valid second-row bit is directly at time $49(n-1)+8$. The six-step length adjustment of [PR 254, FOLD](https://github.com/GettysburgResearch/collatz/blob/b560e7e8f58e3c9765350f2f5e74a0ad222c03a3/research/ordinary-rule110-20261222/FOLD.md) can place an individual observation at the binary-length deadline. That adjustment only needs the residue through the chosen observation. The unadjusted statement concerns the whole sampled trace.

### Independent 48-step variant

In the same state order take $p=(0,5,6,437,435,446,444)$, $A=(152618288242449,61673812221726)$ and $B=(4134668198885,1670840060963)$. Now $(k,q)=(48,27)$ and the first- and second-row observation dates within a slot are 14 and 1 respectively. The same 14 tests and induction apply with $\rho=2^{48}/3^{27}$. The earlier second-row reading is possible because the block computes both functions of the entering state and raw bit.

## 2. Why growing depth costs exponentially many steps in this design

**Proposed theorem.** Encode $d$ generations by the canonical vector of $d$ three-valued states from §1, updating it by feeding each level's output to the next. Suppose each reachable state $s$ has a fixed integer offset $p_s$, with no additional history, and for each raw bit $c$ there are integer anchors $A_c,B_c$ such that on all transitions

$$
 T^k(A_c+p_s)=B_c+p_{\delta(s,c)},\qquad Q_k(A_c+p_s)=q.
$$

Here $k\ge1,q$ are fixed for the design at that depth. Assume positive block inputs and that identical offsets give identical future last-row responses under any common continuation, as holds for a fixed observation schedule. No injectivity, linearity of the state encoding, or size bound on the anchors is required. Then

$$
                      k\ge 2^{\Omega(d)} .
$$

This is a restriction on a particular family of streaming constructions. It allows arbitrary nonlinear offsets for the canonical state. It does require exact resetting to those offsets. History-dependent auxiliary memory, changing block formats, observation of just one final answer, and arbitrary logspace reductions are outside the theorem.

### 2.1 Many periodic histories remain distinguishable

Align a shrinking row with its input by indexing each emitted bit by the rightmost input used. On this alignment one generation takes the previous two positions and the current one. Put

$$
 A=\mathtt{00110001},\qquad B=\mathtt{1111000100110001}.
$$

For each $a,b\in\{A,B\}$ direct evaluation gives $F^4(ab)=(ab)[6:-2]$, with the slice deleting six leading and two trailing bits. Every window of nine bits in a concatenation meets at most two tiles. Thus on bi-infinite concatenations four generations reproduce the tape delayed by two positions. The family is shift invariant when arbitrary starting phases are allowed. Consequently $4m$ generations delay by $2m$.

Take $m=\lceil d/4\rceil$ and $r=\lfloor(2m-6)/16\rfloor-1$, considering only large $d$. Form periodic tapes of common period length $L=16(r+1)$ by starting with $AA$ and then making $r$ independent choices of $AA$ or $B$. They are $2^r$ distinct aligned tapes. At a cut just before the next bit, evaluate the canonical state on the entire past. It depends only on the last $2d$ bits, hence is reachable from zero initialization and is periodic in the cut.

**At every fixed phase, at most 24 tapes can have any one offset.** Group tapes by current tile and location in that tile (at most $8+16$ groups). Within a group supply the same continuation by completing the current tile and appending copies of $A$. Equal offsets force equal future depth-$d$ outputs. Applying $4m-d\le3$ more local levels to these future outputs forces equality at depth $4m$ after at most six warmup dates. The delay identity therefore recovers the last $2m-6$ past bits, at least one whole period. The two tapes must agree. The use of periodic histories here involves no infinite Collatz input.

### 2.2 A short collision suppresses the input displacement

Write $a=3^q/2^k$ and $D_c=a A_c-B_c$. A single transition satisfies

$$
             p'=a p + D_c + e,\qquad e\ge0.
$$

For a fixed word of $\ell$ bits concatenate the local paths of $K=\ell k$ steps. At slot boundaries add the prescribed translation $A_{\rm next}-B_{\rm previous}$ for this calculation. Those translations only describe the finite offset identities. They do not modify the orbit used in §1. Set $m_i=3^{Q_i}/2^i$, where counts are concatenated, and $\lambda=\min_{0\le i\le K}m_i$. Expanding the recurrence gives

$$
 p_{\rm end}=a^\ell p_{\rm start}
       +\sum_{j=0}^{\ell-1}a^{\ell-1-j}D_{c_j}+E,
 \quad 0\le E=\frac{a^\ell}{2}\sum_{i=0}^{K-1}
             \frac{\epsilon_i}{m_{i+1}}\le\frac{a^\ell K}{2\lambda},
$$

where $\epsilon_i$ is the departure parity. At a date of minimum multiplier the accumulated parity correction is at most $K/2$. The contributions of the boundary translations at an intermediate date are fixed by the word, the date, and the odd count there, because all complete slots have the same count.

Take any subfamily, and let $D$ be the maximum over phases of its diameter in offsets. If $D=0$ there are at most 24 members. Otherwise take a word of length at most five whose ending offsets have multiplicity at most 24 in the tested subfamily. For any $H\ge1$, at most

$$
                  24(K+1)^2(H+K+2)
$$

members have $\lambda\le H/D$. Indeed group them by a minimizing date and odd count. Their integer values there lie in an interval of length at most $H+K/2$ by the preceding expansion. Each value determines the final offset by determinism under the common remaining word, so represents at most 24 members. Every other path has $E\le a^\ell K D/(2H)$. This argument adapts the minimum-multiplier count in [PR 254, ROWS §4](https://github.com/GettysburgResearch/collatz/blob/b560e7e8f58e3c9765350f2f5e74a0ad222c03a3/research/ordinary-rule110-20261222/ROWS.md).

The fixed $AA$ at the start of every period contains **0100110** at zero-based position six. Replace it with **0111010**. Both have first row **10111** and the same two leading and two trailing bits. Starting just after the common leading 01, the two five-bit continuations **00110** and **11010** thus leave identical canonical states for every entering history in this family. Indeed the raw trailing pair agrees, the five first-level outputs agree, and all higher states evolve identically. The common ending state is the original periodic one. Each continuation therefore has ending multiplicity at most 24.

Put $C_H=24(5k+1)^2(H+5k+2)$. If the family has more than $2C_H$ members, one member avoids the exceptional set for both paths. Subtracting the two five-bit identities for that member gives

$$
 |a^2(a^2+a-1)(D_1-D_0)|\le 5k a^5 D/H.                 \tag{1}
$$

### 2.3 The diameter must shrink

There is a fixed polynomial $P(k)\ge1$ with

$$
 \frac{a^2}{|a^2+a-1|}\le P(k),\qquad
 \frac{a}{|a-1|}\le P(k).
$$

Indeed outside $[1/4,2]$ the ratios are bounded. Inside that interval use the standard fixed-algebraic-numbers consequence of [Matveev's theorem on linear forms in logarithms](https://doi.org/10.1070/IM2000v064n06ABEH000314) for $3^q 2^{-k}/\alpha-1$ with $\alpha=1$ and $(\sqrt5-1)/2$. Neither product equals one, by unique factorization and irrationality respectively. All numbers are fixed and exponents are bounded by $k+1$. This is the only external number-theoretic estimate of §2.

Choose $H=\lceil 24 k P(k)^2\rceil$. At each phase group members by the next raw bit and discard those failing the one-slot minimum test above. The ending multiplicity in each group is at most 24 by §2.1. At most $2LC_H$ members are discarded across all phases. For each remaining path, (1) yields

$$
 |p_{t+1}-a p_t-D_0|\le (5P(k)+1/2)kaD/H.
$$

For any two remaining members, writing $\Delta_t$ for their signed offset difference, this implies

$$
 |\Delta_{t+1}-a\Delta_t|\le |1-a|D/2 .
$$

Choose a phase of maximum absolute difference for this pair, using periodicity. If $a<1$, apply the estimate to the incoming transition, and if $a>1$ to the outgoing one. Either way the pair's maximum is at most $D/2$. The new family's diameter has halved.

Initially $D\le 2dk\,2^{2dk}$, because feeding $2d$ common zeros resets the canonical state. Subtract the two expanded formulas with this word and use $\lambda\ge2^{-2dk}$. Repeat the deletion argument while the size exceeds $2C_H$ and $D\ge1$. After $O(dk+1)$ rounds integer offsets force diameter zero if the process has not already stopped. Hence

$$
 2^r\le 24+2C_H+O((dk+1)LC_H)=\operatorname{poly}(d,k).
$$

Since $r=\Omega(d)$ this proves the stated exponential lower bound. The exponent is ineffective for design purposes because the logarithm estimate has large constants.

## 3. Interpretation and checks

The 49-step construction executes an arbitrarily long stream, with depth fixed at two. The proof in §2 shows why optimizing larger tables of precisely this kind cannot give polynomial cost for polynomial depth. A way forward would have to relax at least one hypothesis, for instance by retaining history beyond the canonical state, or by computing a single final observable without a full row stream.

Run **python collatz_rule110.py** in the same folder. It checks both local certificates, the seven-state distinction, the delay and collision words, and full launches. The extra three-generation shift check in the program is a separate small example. Neither the exhaustive local calculations nor the sampled trajectories verify the whole argument in §2. The asymptotic proof is a proposal for independent review.

The initial prompt was a comparison with Anthropic's [#139](https://github.com/anthropics/crypto-notes/tree/main/notes/000139-p-needs-superlinear-circuits), [#160](https://github.com/anthropics/crypto-notes/tree/main/notes/000160-circuit-size-to-depth) and [#191](https://github.com/anthropics/crypto-notes/tree/main/notes/000191-matrix-mortality-undecidable). Their questions about moving and reusing information motivated this test. The local tables and the lower-bound argument above are separate calculations. No theorem from those three notes is used.
