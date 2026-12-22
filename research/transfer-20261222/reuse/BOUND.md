# What a Rule 110 stream has to keep after the logical state resets

**PROPOSED.** Use ordinary shortcut Collatz $T(2z)=z$, $T(2z+1)=3z+2$ with positive launches. $Q_t$ counts odd departures before time $t$. All claims concern finite simulations. P-hardness of ordinary prediction and bounded first descent remains open.

[PR 254, STREAM](https://github.com/GettysburgResearch/collatz/blob/b560e7e8f58e3c9765350f2f5e74a0ad222c03a3/research/ordinary-rule110-20261222/STREAM.md) realizes one row with a fixed integer offset for each state. A prior working note *Streaming two generations of Rule 110 in ordinary Collatz* gives 49 steps per input symbol for two rows and an exponential lower bound at growing depth for a fixed clock, count and exact canonical reset. Its delay tiles and the minimum-multiplier argument of [PR 254, ROWS §4](https://github.com/GettysburgResearch/collatz/blob/b560e7e8f58e3c9765350f2f5e74a0ad222c03a3/research/ordinary-rule110-20261222/ROWS.md) motivate this test. All details used here are proved below.

The new ingredient is a pair of inputs with exactly the same two changed positions as a delayed data bit, in a different context where those changes disappear after three Rule 110 updates. This forces a bound on the space occupied by the new data just when older data has to be erased.

## 1. Statement for a moving stream

For a finite binary input, each application of Rule 110 reads every consecutive triple $abc$, outputs bit $4a+2b+c$ of 110 (least significant first), and drops two cells. Align the output with $c$. A stream emits row $d$ at all valid sites, in order. Its logical state at a cut is the last two bits of each of rows $0,\ldots,d-1$. The compressed version $b(1+a)$ for a pair $ab$ is also allowed. We use only cuts with enough preceding input.

Allow a **different** integer code for each slot, with up to $G$ offsets per logical state. Offsets can carry arbitrary earlier history. In slot $j$ reading $c$, assume the local identities on the actual reachable histories

$$
 T^{k_j}(A_{j,c}+p)=B_{j,c}+p',\qquad Q_{k_j}(A_{j,c}+p)=q_j .
$$

Here $p,p'$ are the offsets before and after. The clocks and counts can change with the slot, with $k_j\ge 1$ and $0\le q_j\le k_j$. Require equal offsets at a cut to give identical future row-$d$ answers under the same remaining input. This is automatic with fixed within-slot observations. There is no injectivity assumption on the code. The slot tables and clocks may depend on the total input length.

**Claim.** Take $m=\lceil d/4\rceil\ge64$ and $r=\lfloor m/32\rfloor$. For a stream long enough for the tests in §3 (length $4d+256$ suffices), let $K$ be the total clock. Then

$$
             2^r\le 512\,G^2(K+1)^7 .
$$

Thus polynomially many physical steps require exponentially many possible offsets for some one logical state. The proof needs the bound on the number of offsets at just **two cuts**, on two specified families. It uses no lower bound on a linear form in logarithms and no periodicity of the encoding or of the clock.

This rules out one extension of the two-row construction to deep streams. It permits linear or greater numbers of extra history **bits** in a polynomial-size simulation, which can already encode exponentially many offsets. It says nothing by itself about single-output reductions.

## 2. An abstract lemma for replacing stored information

We use rationals with odd denominator as notation for consistent finite lifts. Parity is reduction modulo two. Any clock $K$ and output precision $h$ use a positive input representative modulo $2^{K+h}$. Adding $2^K H$ to the input preserves the first $K$ departures and adds $3^{Q_K}H$ at the output, by direct iteration. No change is made to an ordinary orbit while it runs. The lemma below uses exact equalities of rational representatives. Congruences at unspecified precision do not suffice.

Take $N$ old labels $e$, $N$ fresh labels $f$, and two different input contexts $j=0,1$. The starts are

$$
       X_j(e,f)=A_j+p_e+z_f ,
$$

where $p_e$ are integers and $A_j,z_f$ have odd denominator. The critical condition is **the same displacements** in the two contexts. Let $0<B<C\le K$ be two clocks and assume the following.

* At $B$ in either context, for each fixed $f$ the $N$ states are distinct as $e$ varies.
* At $B$ in context 0, for each fixed $e$, at most $G$ values occur across $f$.
* At $C$ in context 1, for each fixed $f$, at most $G$ values occur across $e$, and the sets for different $f$ are disjoint.
* At every $t>B$ in context 1, states with equal $Q_t$ differ by integers across all starts. This holds in particular for integer inputs, or if at $B$ the differences are integers and $Q_B$ is common.

There is no common-count requirement in the lemma apart from the stated spacing property. The conclusion is $N\le512\,G^2(K+1)^7$.

### Proof

Write $P=K+1$, $J=GP$, and suppose $N>512 J^2 P^5$. On one run put $m_i=3^{Q_i}/2^i$ and $\lambda_t=\min_{0\le i\le t}m_i$. With $\epsilon_i$ the departure parities,

$$
 T^t X=m_t (X+E_t),\qquad
 E_t=\tfrac12\sum_{i<t}\epsilon_i/m_{i+1}\in[0,K/(2\lambda_t)].
$$

At a minimizing date $u$ the additive error $m_u E_u$ lies in $[0,K/2]$. For fixed context and $f$, at fixed date and count the states differ by integers across $e$. Indeed differences are dyadic by the displayed formula and also have odd denominator. Through date $B$ they are distinct by determinism.

**Bound the fresh displacement.** In increasing order of the distinct $p_e$ let $D$ be the smallest span of $M=4P^3$ entries. Use a set of $M$ realizing it. For each $f$ in context 0, fewer than $2P^3$ of these entries have $\lambda_B\le1/D$. Group by minimizing date and count. In each group the states at the minimum lie in an interval of length at most $1+K/2$. There are at most $P^2$ groups, with fewer than $2P$ distinct points per group.

By averaging choose a single $e$ with more than half of the fresh labels avoiding this exception. Fix the count and the actual state at $B$ for that $e$, retaining a set $S$ of size at least $N/(2J)$. Subtracting the two normalized endpoint identities gives

$$
             |z_f-z_g|\le KD/2,\qquad f,g\in S .                \tag{1}
$$

This bound from the context where the changes are forgotten applies unchanged in context 1.

**Find a late contraction.** Fix $f\in S$ in context 1. Color the ordered old labels by state and count at $C$, with at most $J$ colors. There are at least $(N^2/J-N)/2$ unordered same-color pairs. Discard pairs less than $a=\lfloor N/(8J)\rfloor$ ranks apart, losing at most $Na$ pairs. At least $N^2/(4J)$ pairs remain. Place anchors at every $a$-th entry of the list, at most $16J$ anchors. Each retained pair spans an anchor and has distance $d_0\ge D$ since $a\ge M$.

For each such pair equal final counts and states force $d_0=|E_C-E'_C|$. On at least one of the runs $\lambda_C\le K/(2d_0)$. In particular $d_0\le K2^K$. Choose a witnessing run, a minimizing date $u$, and $\delta=2^\ell\le d_0<2\delta$ from at most $2P$ scales. The witnessing offset lies within $2\delta$ of a spanned anchor.

If $u\le B$, then at fixed anchor, scale, date and count the possible states for this $f$ lie in an interval of length at most

$$
          (K/(2\delta))4\delta+K/2 .
$$

There are at most $3P$ such old labels by spacing and distinguishability. Each labels at most $N$ pairs, so at most $96JP^4N<N^2/(4J)$ pairs can have an early witness. There is a witness with $u>B$ for each $f\in S$.

**Count all surviving fresh labels together.** Use one such witness per $f$. At fixed anchor, scale, date and count, equation (1) and $D\le d_0<2\delta$ give an interval for all the states of length at most

$$
          (K/(2\delta))(4\delta+K\delta)+K/2 .
$$

The late spacing hypothesis bounds the number of states by $4P^2$. Each state determines its fresh label since the remaining clock ends at disjoint sets at $C$. Thus $|S|\le128JP^5$. Together with $|S|\ge N/(2J)$ this contradicts the assumed size. This proves the lemma.

## 3. Two Rule 110 contexts with the same displacement

Let $A=\mathtt{00110001}$, $D=\mathtt{11110001}$, $U=\mathtt{11110111}$. Write $F$ for one shrinking Rule 110 update. We use two exact finite identities, both checked by [tiles.py](tiles.py).

1. For $a,b\in\{A,DA\}$, $F^4(ab)=(ab)[6:-2]$, dropping six leading and two trailing bits. Every length-nine window in a concatenation of these tiles meets at most two tiles. Thus four generations copy such a tape with delay two in our alignment. Arbitrary shifts are allowed. Iteration gives delay $L=2m$ at depth $4m$.
2. In the three blocks $DA,UA,UD$ the only possible differences are at positions $5,6,8,9$ from zero. For either preceding bit $b$ the strings $F^3(bDA),F^3(bUA),F^3(bUD)$ agree. Every potentially affected third-row site is at positions $5$ through $15$ in its block. Thus substitutions at arbitrarily many adjacent blocks leave the third and all higher rows unchanged. The last two bits in rows zero through two are the same after trailing fixed padding of length 16.

Each tape can be extended to the left and right by repeated $A$ for reasoning about the finite interior. A warmup of at least $2d$ raw bits suffices for the relevant logical states. On a valid tiling at a cut $t$ just before raw site $t$, the last pairs of rows below $d$ depend only on raw positions $t-L-6$ through $t-1$. Indeed row $4i+j$ for $0\le j<4$ reads $j$ updates of the tape delayed by $2i$. The earliest required position is at least $t-2-2(m-1)-6$. Conversely the next $L$ row-$d$ observations determine raw positions $t-L+6$ through $t-1$ by applying $4m-d\le3$ further updates to those observations. The same recovery of the underlying valid tape works with the replacements in item 2, since $d\ge3$.

For $r$ bits define ordinary and alternate packets of length $h=16r+32$. Both have prefix and suffix $AA$. At each inner position use

| Fresh bit | Ordinary | Alternate |
|---|---|---|
| 0 | $AA$ | $UA$ |
| 1 | $AD$ | $UD$ |

The ordinary packet lies in the valid tiling since each $D$ is followed by $A$. The alternate packet agrees after three generations with one using $DA$ throughout. Most importantly, changing the bit from zero to one adds exactly the same two ones, at positions 8 and 9 of either block.

After warmup by copies of $A$, feed an ordinary packet for $e$ and let $s$ be its end. Feed an alternate packet for $f$ in context 0, or an ordinary one for $f$ in context 1. Take the first cut at $s+h$, the second at $s+L+8$. Supply all remaining bits from repeated $A$, including at least $L$ after the second cut. For either context the first cut still distinguishes every $e$ from the next $L$ observations, since $2h\le L+18$. In context 0 its logical state for fixed $e$ is independent of $f$. At the second cut in context 1, the logical state has forgotten $e$ since $s+L+8-L-6>s$. The next $L$ observations recover every $f$ because the variable sites start after $s+14$. The stated length allowance follows by rounding warmup to a multiple of eight.

## 4. From the slot identities to the abstract starts

Use the physical steps between $s$ and the second cut, calling the two elapsed clocks $B,C$. Give the final offset a common anchor $Z$. Working backwards from there through the slots sets the required anchor before each slot by

$$
       Z_j=A_{j,c}+\frac{2^{k_j}}{3^{q_j}}(Z_{j+1}-B_{j,c}) .
$$

At $s$ this gives $A_j^*+p_e+z_f$ in context $j$, where $p_e$ is the offset for the old packet. Here $z_f$ is common because each individual symbol's contribution is affine in that symbol with coefficients independent of every other symbol. The two packets vary at precisely the same positions with the same signs. At the first cut the entire remaining raw suffix is common, so all states there differ by integers. Their common count supplies the late spacing of §2. At the second cut the final anchor is common. The recovery and forgetting in §3 now give exactly the other hypotheses of the lemma with $N=2^r$.

The only use of odd-denominator rationals is to concatenate the assumed slot identities exactly. This argument does not assume that future inputs to a streaming simulator can be changed during a Collatz trajectory. A construction giving only a final observable, without the stated slot identities, can avoid the conclusion.

### Replay and scope

Run **python3 -B tiles.py** in this directory. It exhausts the two finite identities, checks the paired displacements and tests the cut properties at depths 253 through 256 with two independently varying bits per packet. The counting proof is a written argument, without formal verification. The main unresolved question here is how to make use of the extra histories in an actual efficient reduction, or to bypass the entire row stream.
