# Selecting three arbitrary continuations in linear time

**PROPOSED, computer-assisted.** Use the ordinary positive shortcut $T(2z)=z$, $T(2z+1)=3z+2$. Let $Q_k$ count odd departures up to but excluding time $k$. A row with $k$ steps and count $q$ preserves all its parities on adding $2^k H$ to an input and adds $3^q H$ to its output. Hence one can set any common output anchor to any desired binary precision, by solving for $H$ with odd-denominator arithmetic.

**Three-way selector.** Put $p=(0,-3,-9)$. For each $h\ge1$ there are common $K,S=O(h)$ such that for **any three** residues $Y_i\bmod 2^h$ one can choose an anchor $A\bmod 2^{K+h}$ with

$$
           Q_K(A+p_i)=S,\qquad T^K(A+p_i)\equiv Y_i\pmod{2^h}
                 \quad (i=0,1,2).
$$

Use any sufficiently large positive lift of $A$. Moreover $A$ can be computed in deterministic logarithmic space from the targets and unary precision. The constants in this existence proof are large. The three input offsets are fixed **before** specifying the desired output words. The common clock and count can be fixed before that too.

This extends the two-point difference method in [PR 249](https://github.com/GettysburgResearch/collatz/blob/c47976b92804bc5cba8504d6ce9405892adf6564/research/circuit-memory-20261220/WIRE.md) by combining it with an interpolation step related to [PR 248](https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/collective/WRITES.md). The main finite input is a covering calculation along a thin set of **pairs** of integer differences. All proof details needed here are given below.

## 1. Difference calculus

A word of $k$ departures with $q$ ones at positions $0\le j_1<\cdots<j_q<k$ has constant $C=\sum_i 2^{j_i}3^{q-i}$. With $B=2^k,M=3^q$ it acts by $(Mx+C)/B$ exactly when $Mx+C\equiv0\bmod B$. Indeed a first wrong parity introduces an uncancellable power of two in the reduced denominator. Also $0\le C< M2^{k-q}$ by moving all ones as late as possible.

Three simultaneous words of equal $k,q$ move offsets $(0,D,E)$ to $(0,d,e)$ exactly when

$$
             MD=Bd+C_0-C_1,\qquad ME=Be+C_0-C_2.              \tag{1}
$$

Choose the first input $x\equiv-C_0/M\bmod B$. Equation (1) makes the other two words legal on $x+D,x+E$. Whole sequences of such transitions concatenate by the common lift. The construction uses one anchor for all three possible labels. Distinct output offsets force distinct input offsets.

## 2. Exact placement on a line

**Claim.** Starting with $p$, any triple $(0,-2n,n)$, $n\ne0$, is attainable in $O(1+\log(1+|n|))$ steps with one count on the three paths. Attainability here means exact integer differences, with free common lift.

Write $r=d+2e$. Call a pair eligible if $0<|r|\le13$ and $0,d,e$ do not exhaust the classes modulo three. In the reachability assertion require all three integers distinct. The mod-three restriction is necessary for a common positive count since the final values then all avoid zero modulo three. The thin strip keeps only one large coordinate.

First enter this strip **backwards** from the requested triple. Use $k=3,q=1$, $C_1=C_2$, and $\delta=C_1-C_0\equiv8n\bmod3$ with $C_i\in\{1,2,4\}$. Then $E=(8n-\delta)/3$ and $D+2E=-\delta$. For $3\mid n$ take $\delta=3$. Otherwise use either $1,-2$ or $-1,2$ as appropriate. The choices within the applicable pair shift $E$ by one with $D+2E$ unchanged modulo three. Only one class of $E$ can exhaust all three residues for this fixed nonzero transverse residue, so one choice works.

The following finite claims are checked by [strip.cpp](strip.cpp).

1. Every distinct eligible triple with $|e|\le2$ is reachable from $p$. The program takes the forward closure inside $|d|,|e|\le80$ using 11 steps at a time. It tests all 2048 anchor residues with the count equality requirement.
2. Every distinct eligible triple with $2<|e|\le27000$ has a predecessor by (1) which is eligible and has $|E|<|e|$. This is a direct check on signed integers.
3. For every eligible $(r,e)$ in residue arithmetic, some block $(k,q)$ from the list below has an eligible predecessor by (1). For this check no distinctness is required. Distinctness for the actual integer predecessor follows from (1) whenever the outputs are distinct.

$$
 (1,1),(3,2),(6,4),(9,6),(11,7),(14,9),(17,11),
 (19,12),(22,14),(25,16),(30,19),(33,21).
$$

For every listed block $M>B$ and $(M-B)27000>M2^{k-q}$. Thus for $|e|>27000$,

$$
       |E|\le (B/M)|e|+2^{k-q}< |e|.
$$

Above 54000 the ratio is at most $(1+B/M)/2$, uniformly below one on this finite list. Below that threshold strict integer decrease suffices. This proves the claim by induction. There is no search to unbounded depth in the finite check.

### How the covering check works

For fixed $r$, adding $3^q u$ to $e$ changes the predecessor by $(-2Bu,Bu)$ and keeps $D+2E$ fixed. Thus whether specific word constants work, including eligibility of the predecessor, depends only on $e\bmod 3^{q+1}$. Start with all allowed classes modulo 3. For each successive exponent extend **every surviving class by every digit** up to the next required modulus. Discard a class only on finding a witness. Up to $q=16$, `Direct` handles the three last digits together. It buckets $C$ by residue modulo $M$, tests $C_1\equiv C_0+Bd$ and $C_2\equiv C_0+Be$, then forms the exact quotients in (1). A mask records which of the three lifts passed. At $q=16$ there are 8230 surviving classes. Length 30 and count 19 leave 13 classes modulo $3^{20}$. They have 39 low parts modulo $3^{21}$, each with three more lifts at count 21.

For the longer words and the finite range, `Split` factors (1) into two successive blocks. Here is the lookup in detail.

* For the physically first block with parameters $B,M$, enumerate $C_0,C_1,C_2$ and the desired incoming $r_0$ in the strip. The intermediate transverse coordinate must be $t=(M r_0+C_1+2C_2-3C_0)/B$. Keep integer $|t|\le300$. The intermediate second offset $p$ obeys $Bp\equiv C_2-C_0\bmod M$. For each of its three lifts modulo $3M$ store an eligible incoming witness with second offset $(Bp+C_0-C_2)/M$, if found. The table need retain only one witness. Shifting $p$ by $3M u$ adds $3Bu$ to that incoming coordinate.
* Search the physically last block backwards by (1), again bucketing constants. Its candidate pair at the join has coordinates $(t,p)$ in the transverse notation. Consult the previous table. For signed targets in the finite check apply the actual lift at the join and require strict decrease. For the infinite part eligibility alone suffices because the **combined** block satisfies the size estimate. Splits, the bound 300, and keeping just one witness may miss solutions. They cannot certify a false transition.

The program asserts both remaining lists are empty. All shifts use bounded integer arithmetic. The largest class modulus is $3^{22}$ and combined powers at most $2^{33}$ are used only for the size test. In a split the large coordinate is first reduced modulo the last block's ternary power. The last block has at most 22 steps and 13 ones in the splits used. Its unreduced lift is at most $3^{10}$ times its binary scale in magnitude, apart from the signed finite correction. Word generation uses 64-bit signed integers.

## 3. Turn the line into arbitrary triples

Let $\Delta z=z_1+2z_2-3z_0$. For blocks with $B=128,M=243$, take all 21 choices of $C$ from seven steps and five ones. For the $21^3$ triples let $V$ consist of $\Delta C$. [selector.py](selector.py) verifies three facts.

* $|v|\le1899$ for all $v\in V$.
* $V$ covers every residue modulo 243.
* Starting at defect zero, two applications of $d\mapsto(243d+v)/128$ with integral intermediate value reach every integer in $[-28,28]$.

Take representatives of the requested $Y_i$ in $[0,2^h)$ and start backwards with $d=\Delta Y$. Choose $v\equiv128d\bmod243$ and set $d\gets(128d-v)/243$. After $2h+6$ steps the absolute value is at most 28, since $|\Delta Y|<3\cdot2^h$, $(128/243)^2<1/2$ and the geometric error is at most $1899/115$. Prepend the two base blocks. For the combined constants $C_i^*$, length $l=7(2h+8)$ and count $s=5(2h+8)$ this gives $\Delta C^*=2^l\Delta Y$ by concatenation.

Now prescribe the input residues for these three words by

$$
          X_i=3^{-s}(2^l Y_i-C_i^*)\pmod{2^{l+h}} .
$$

These words are legal by §1. Since $\Delta X=0$ in this ring, the three inputs have the form $X_0+(0,-2n,n)$ there. Take $1\le n\le2^{l+h}$ representing $X_2-X_0$, including the full modulus in the zero case. Section 2 places these offsets in linear time and the common lift supplies $X_0$. This proves the interpolation assertion even for coincident target residues.

## 4. Common clock and uniformity

The following loops restore the offsets $p$ exactly. The four numbers are length, count, initial anchor and final anchor. Directly test each anchor plus the three offsets.

$$
          (18,11,2034,1379),\quad(18,10,167904,37829),\quad
          (19,11,53680,18146).
$$

Let $U=O(h)$ be a common integer upper bound on the unpadded length (also on the count). For example choose $J$ with $((1+\max B/M)/2)^J\le1/2$ for the §2 list. A bound is $U=l+3+33[J(l+h+3)+54000]+11\cdot161^2$. The initial backwards move gives $|E|\le 2^{l+h+2}$, the finite descent uses blocks of length at most 33 and the initial closure has at most $161^2$ vertices. For unpadded totals $k,q$, prepend $q$ loops of the second type, $U-k$ of the third and $U+k-q$ of the first. These are $2U$ loops. The final totals are $K=37U,S=22U$.

For the space bound we use [Hesse, Allender and Barrington on uniform division and iterated multiplication](https://doi.org/10.1016/S0022-0000(02)00025-9). Its constant-depth arithmetic circuits can be evaluated one bit at a time in logarithmic space. Modular inverses of $3^s$ modulo $2^b$ also follow by powering the finite geometric sum for $3^{-1}$ with ratio $-2$, truncating after $b$ terms.

The only long *dependent* searches are the two backwards scans. The defect scan tracks a bounded integer correction to $\lfloor128^j\Delta Y/243^j\rfloor$, by the geometric bound in §3. The placement scan tracks $r$, the accumulated lengths $a,b$, and a bounded integer correction to $\lfloor 2^a E_{\rm start}/3^b\rfloor$, with $E_{\rm start}$ the coordinate after the first backwards move. Indeed the correction before rounding stays below 27000 by the block inequalities in §2. At each step recompute the indicated floor as needed, choose the first valid row by deterministic finite search, and recompute the bounded correction for the next step. The finite tail can be hardwired or searched with constant space. The proof uses arbitrarily large absolute constants, independent of $h$.

To read a chosen word at any index, replay its scan with counters. Concatenated constants are sums of word constants multiplied by powers of two and three at those indexed lengths. Compute those sums and inverses by the same arithmetic result. In particular the first scan gives random access to the bits of $n$ for the second. The number of nested scans and arithmetic layers in this description is constant. This yields a logspace transducer for the anchor.

## 5. Application and boundary

The 42-step pair in [CELLS](CELLS.md) followed by the 17-step collapse in [CONE](CONE.md) produces exactly $p_{v(1+u)}$ relative to an arbitrary anchor. Consequently the three continuations can be chosen by **two previously computed Rule 110 outputs**. For an additional common term $H$ at the end, add $2^K3^{-S}H$ to the selector input. No raw input has to be consulted by an external device during the orbit.

This is one three-way choice with precision cost proportional to the following program. Repeating that cost at each of many stored choices can still give exponential total size. No unbounded parallel Rule 110 simulation or P-hardness conclusion follows.
