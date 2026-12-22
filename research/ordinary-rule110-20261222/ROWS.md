# Two ordinary Rule 110 generations with changing affine encodings

**PROPOSED.** We ask whether one can replace the constant-size [cone](CONE.md) by a whole row, then use a fresh affine encoding at each generation. The answer is negative for the following interface, even with shared overlapping cells, arbitrary collective behavior inside the blocks, and input-dependent odd counts and runtimes. The second generation is tested **only on reachable rows**. This matters because Rule 110 has forbidden words.

Write $F$ for Rule 110 applied to consecutive triples, deleting one cell at each end, and use the positive ordinary shortcut $T$. All bit positions below start at zero. Let $x$ run over all words of length $16w$. Suppose a single positive launch and two successive blocks of lengths in $[1,K]$ give at their boundaries the residues

$$
               E_0(x),\qquad E_1(Fx),\qquad E_2(F^2x)
$$

modulo $2^{P+2K},2^{P+K},2^P$ respectively. Each $E_i$ is a constant plus an arbitrary weighted sum of its row bits. Only $E_2$ must distinguish rows, and only on the terminal test set below. Require

$$
                       2^{P-1}>10(3/2)^{2K}.
$$

Then $w=O(\log(K+1))$. The coefficients need not be efficiently computable. The simulation may even choose both block lengths separately per launch. The terminal precision assumption describes a computation that still has room to continue. It is stronger than the single final parity in the P-hardness question.

This uses the multiplier-minimum method of [PR 248, MASKS](https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/last/memory/MASKS.md). There are no separately supplied control masks, exponent labels or fixed-count assumptions here. The proof reconstructs the required tests from actual Rule 110 rows and uses dense subsets for clocks and counts. No external estimates are required.

## 1. The two tests

A bar denotes complementation. Checking four cases gives

$$
  (0,1,\bar a,b,\bar b,1,0)\ \mapsto\ (1,\overline{a\oplus b},1,1,1).
$$

Independently in each 16-site tile put this seven-site test starting at $j-1$, filling the rest with zeros. Use the same $j$ throughout, one of $7,8,10,11$. For $j=11$ the last fixed zero is site zero of the next tile, or is dropped at the right end of the entire word. This affects no tested variable output. Only the output site $j$ in each tile varies, with the XOR complemented. The two outside bits at either end of the test are fixed.

For a different experiment concatenate the following 16-site words, with independent bits $s,z$ per tile.

$$
\begin{aligned}
 &(1,1,1,0,z,0,\bar z,s\lor z,s,0,\bar s,s,s,1,0,0)\\
 &\mapsto (0,1,z,z,\bar z,1,z,s,\bar s,1,s,\bar s,1,0)\\
 &\mapsto (1,0,1,1,1,s\oplus z,1,1,1,1,1,1).
\end{aligned}
$$

At seams the two extra first-round outputs are fixed because the last and first two input sites are fixed. The four extra second-round outputs are fixed because those seam entries and the two entries at each end of the displayed middle row are fixed. [tiles.py](tiles.py) checks both tables and three adjacent tiles.

Hence in the second experiment the middle encoding has the form $L(z)+D(s)$ where

$$
 D(s)=\sum_{j\in J}\sigma_j D_j(s),\qquad
 D_j(s)=\sum_i d_{ij}s_i,\qquad J=(7,8,10,11),
 \quad \sigma=(1,-1,1,-1).
$$

Here $d_{ij}$ is the coefficient of tile $i$, site $j$ in $E_1$. The final encoding is an injective affine function of $s\oplus z$. The first test lets us control the **same** four lists of coefficients without needing the input of the second test to be affine in $s,z$.

## 2. Selecting far-apart controls

Use at most $C=(K+1)^2$ colors for a block's length and odd count. The following elementary observation will be used twice. Given a set of rows $Y$ and controls $a\in\{0,1\}^n$, color each pair with at most $L$ colors. If $2^{-n/8}\le 1/(2L)$, there are controls $a,a'$ of distance at least $n/4$ receiving equal colors on at least $|Y|/(2L)$ rows. For a random independent pair the expected fraction of agreements is at least $1/L$ by Cauchy–Schwarz. The chance of smaller distance is at most $2^{n/4}(3/4)^n\le 2^{-n/8}$ by averaging two to the negative distance. This proves the observation.

Use $Y=\{0,1\}^w$ for the strings $b$ of the first experiment and $a$ for the controls. Bundle the four colors, one per $j$, giving $L=C^4$. Take $a,a'$ as above, with difference support $I$ of size $m\ge w/4$. On a fraction at least $1/(2L)$ of the rows the two controls agree in color at every site test. Fix $b$ off $I$ by averaging, and fix the vector of common colors by pigeonholing. A set of at least $2^m/(2L^2)$ choices on $I$ remains. On $I$ set $s=a\oplus b$ and set $s=0$ elsewhere. Denote this set of strings by $S$.

## 3. Short representatives at the middle

For a length $k$ and count $q$, write

$$
              2^k T^k X=3^q X+c,\qquad 0\le c<3^k.
$$

The bound follows by appending each parity $e$ via $c\gets3^e c+2^k e$. For one fixed site test take the difference across controls $a,a'$ and then across two retained rows $b,b'$. The input mixed difference vanishes modulo $2^{P+2K}$ by affineness. The length and count are the same in all four runs. On $I$ the first test flips exactly between the two complementary output bits. Thus

$$
       \pm 2^{k+1}(D_j(s)-D_j(s'))\equiv\Delta c\pmod{2^{P+K+k}},
       \qquad |\Delta c|<2\cdot3^k.
$$

In particular the right side is divisible by $2^{k+1}$. Fix a reference $s_0\in S$. Adding the four signed representatives yields integers $A_s$ with

$$
   D(s)-D(s_0)\equiv A_s\pmod{2^{P+K-1}},\qquad |A_s|\le4(3/2)^K.
$$

## 4. A second selection and a collapse

In the second experiment use rows $s\in S$ and controls $z$ supported on $I$. Apply §2 with $n=m,L=C$. Select controls $z,z'$ differing on $J'$ of size $r\ge m/4$. Among the rows where their colors agree, fix $s$ off $J'$ and the common color. The remaining set $U$ has

$$
                 |U|\ge 2^r/(4C^{10}).
$$

Both applications are valid for $w\ge 32\log_2(2C^4)$, which we may assume. Write $k,q$ for the common second-block data. For each fixed control we can replace every actual middle input on $U$ by $B_z+A_s$, using a sufficiently large common positive lift $B_z$ of $L(z)+D(s_0)$ and likewise for $z'$. The replacement agrees modulo $2^{P+K-1}$. It preserves all $k$ departures and the output modulo $2^{P-1}$.

Put $M=3^q/2^k$ and let $b_{v,s}=c_{v,s}/2^k$ on these replacement runs. For two rows $s,t\in U$ the final differences under the two controls are opposites, since $s,t$ agree outside $J'$ and every terminal variable in $J'$ is complemented. This is where affineness of the final code enters. Summing the two differences gives

$$
        2M(A_s-A_t)+\sum_{v=z,z'}(b_{v,s}-b_{v,t})=0.
$$

In fact the left side is an integer multiple of $2^{P-1}$. To bound it, the four-representative argument of §3 applies **directly to each pair** $s,t$, giving $|A_s-A_t|\le4(3/2)^K$ by uniqueness at the available precision. The absolute value of the displayed sum is at most $10(3/2)^{2K}$, proving equality.

Let $m_i=3^{Q_i}/2^i$ on any replacement run, and $\lambda=\min_{0\le i\le k}m_i$. Then

$$
                 b/M=\sum_{i<k} e_i/(2m_{i+1})\le K/(2\lambda).
$$

If $d=|A_s-A_t|>0$, at least one of the four runs has $\lambda\le K/d$ by the zero sum. For fixed control, at most two rows can have the same replacement state at any fixed date: the endpoints would agree modulo $2^{P-1}$ and the original terminal code is injective modulo $2^P$. This also bounds each multiplicity of $A_s$ by two.

For $|U|\ge8$, cut the sorted offsets at a median $h$. There are at least $|U|^2/16$ crossing pairs with one strictly on each side. Assign each a witnessing row and control, the date and odd count at its minimum, and a scale $\delta=2^j\le d<2\delta$. There are at most $K+4$ scales since $1\le d\le 4(3/2)^K$. For fixed choices the initial offsets are within $2\delta$ of $h$ and the minimum multiplier is at most $K/\delta$. At the minimum the additive part is in $[0,K/2]$ by the same prefix sum. Thus all these integer states occupy an interval of length at most $4K+K/2$. There are at most $12(K+1)$ witnessing rows, each paired with at most $|U|$ partners. Consequently

$$
         |U|\le 384(K+4)(K+1)^3,\qquad
         2^{w/16}\le 1536 C^{10}(K+4)(K+1)^3 .
$$

This proves the claim, including the small cases by the logarithmic alternative above.

## What to change in a positive construction

The argument needs the same middle coefficients across the two tests. A computation-specific encoding, a nonlinear mixing of adjacent bits, additional state retained from earlier rows, or a direct reduction to just the final bit can evade that hypothesis. The proof does not give a lower bound on ordinary Collatz prediction or exclude all Rule 110 simulations.
