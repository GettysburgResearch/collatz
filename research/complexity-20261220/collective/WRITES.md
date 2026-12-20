# Direct interpolation of a nonlinear gate

**PROPOSED, 20 December 2026.** The construction uses the same shortcut $T(2n)=n$, $T(2n+1)=3n+2$ as [Terminal](TERMINAL.md). Each evaluation is on one positive integer. The four columns below specify the same encoder on four possible inputs. No second orbit or change to the seed during execution is needed.

For *any* table $Y_{00},Y_{10},Y_{01},Y_{11}$ of desired residues modulo $2^h$, there are coefficients $a,b,c$ giving a single affine launch

$$
    X(x,y)\equiv a+bx+cy\pmod{2^{K+h}},\qquad
    T^K(X(x,y))\equiv Y_{xy}\pmod{2^h},
$$

with the same odd count $S$ on all four inputs and

$$
 K=10(1+\lceil3h/8\rceil),\qquad S=8K/10.                    \tag{1}
$$

Choose any positive representative. A variant with $K\le 15h/4+38$ allows the **four target words to be supplied as data** to a constant-depth polynomial-size threshold encoder. The clock is independent of their values. The construction pays for the mixed difference of the table directly. In particular it needs no prior program producing an adjacent pair.

The comparison is with [PR 249, WIRE §§1–5](https://github.com/GettysburgResearch/collatz/blob/c47976b92804bc5cba8504d6ce9405892adf6564/research/circuit-memory-20261220/WIRE.md). Its two-point writer routes an already computed bit starting at adjacent offsets. Here we control four inputs subject to one additive relation and use the extra freedom to compute a gate during the write. The two specifications differ. The underlying difference-alphabet idea and the parallel band method come from WIRE.

### A twelve-step example

For arbitrary bits $x,y,z,t$, launch

$$
 X=11337+6063(x+y)-1536(z+t).
$$

Then $Q_{12}=8$ and $T^{12}(X)\equiv2xy-zt\pmod4$. This is an injective encoding of **both** ANDs with no extra raw leakage in the two-bit residue.

For $s=0,1,2$ the inputs $73+431s$ give $107,728,1333$ respectively after nine steps with count six, a mixed difference of $-16$. Put $s=x+y$, $u=z+t$. The launch adds $512(22+11s-3u)$ to this first input, hence adds $729(22+11s-3u)$ to its output. Modulo 32 the resulting state is $-15-43u-16xy$. For the next three steps, $1+5u$ gives $2,8,13$ with count two. The shift from $1+5u$ is $8(-2-6u-2xy)$ modulo 32, giving an output shift of $9(-2-6u-2xy)$ modulo four. This proves the formula. The Lean theorem `CollectiveGate.twoProducts` independently checks all inputs by kernel reduction.

## 1. A mixed-difference alphabet

For $k$ departures with $q$ ones at dates $0\le t_1<\cdots<t_q<k$, put $B=2^k$, $M=3^q$. The word acts as $(Mu+C)/B$, where

$$
             C=\sum_{i=1}^q 2^{t_i}3^{q-i}.
$$

Its exact input class is $Mu+C\equiv0\pmod B$. Indeed an incorrect parity creates a nonintegral dyadic intermediate which no continuation with odd multipliers and division by two can return to an integer. Denote the set of these word constants by $\mathcal C_{k,q}$. Write $\Delta W=W_{00}-W_{10}-W_{01}+W_{11}$. The available four-column effects are

$$
 \mathcal D_{k,q}=\mathcal C_{k,q}+\mathcal C_{k,q}
                       -\mathcal C_{k,q}-\mathcal C_{k,q}.
$$

A sequence of blocks can move a formal mixed difference from $e$ to $d$ in a block precisely by using $Bd-Me=\Delta C$. Start this recurrence at zero. Let $B_*=2^K,M_*=3^S$ be the products and $C_*(v)$ the concatenated word constants for the four inputs $v$. Appending a block replaces $C_*$ by $M C_*+B_* C$, using the old $B_*$. Thus when the recurrence ends at $d$,

$$
                        \Delta C_*=B_*d.
$$

Choose $d\equiv\Delta Y\pmod{2^h}$ with $|d|\le2^h$. Set

$$
     X_v\equiv M_*^{-1}(B_*Y_v-C_*(v))\pmod{B_*2^h}.           \tag{2}
$$

The words are legal and the outputs correct by integrality. Equation (2) has zero mixed difference modulo the entire input precision. Hence the four seeds have exactly the required affine description. This also proves compatibility of every intermediate block. Adding a common term $H$ to the output table simply adds $M_*^{-1} B_* H$ to the seed modulo the same precision.

## 2. A small alphabet for (1)

[The checks](check_collective.py) enumerate the following finite inputs using only integers.

| $k,q$ | Number of constants | Number of mixed differences | Residues modulo $M$ |
|---|---:|---:|---:|
| $10,8$ | 45 | 42,321 | 6,561 |
| $8,6$ | 28 | 5,663 | 729 |

For $10,8$ put $B=1024$, $M=6561$. Then $\max_{v\in\mathcal D}|v|=37830$, and $Bj\in\mathcal D$ for $|j|\le10$. Given a target $d$, choose any $u\in\mathcal D$ congruent to $Bd$ modulo $M$. Its predecessor $e=(Bd-u)/M$ satisfies

$$
 |e|\le (B/M)|d|+37830/M.
$$

Since $(M/B)^3>2^8$, after $\lceil3h/8\rceil$ such steps the absolute value is at most $1+37830/(M-B)<8$. The initial block reaches it from zero. This proves (1). Using the smallest $n$ with $(M/B)^n\ge 2^h$ instead gives $K\le h/\log_2(3^{4/5}/2)+20$.

### A faster sequential variant

A larger finite check in the same script gives $|\mathcal C_{17,14}|=680$, exactly 64,907 pair sums modulo $M=3^{14}$, and **every** residue in $\mathcal D_{17,14}$ modulo $M$. The check marks differences of pair sums by rotating a circular bitset, then tests any remaining holes directly against the whole pair-sum set. A witness is obtainable by storing a constant pair for each sum and looking for two sums at the required separation.

Take $B=2^{17}$. Here $2(\max\mathcal C-\min\mathcal C)<15(M-B)$. The same argument with $n$ least such that $(M/B)^n\ge2^h$ leaves a target of magnitude at most 16. One backward $10,8$ block takes this inside $[-10,10]$ since $16\cdot1024+37830<10\cdot6561$. An initial $10,8$ block reaches that predecessor. This gives

$$
 K=17n+20\le \frac{h}{(14/17)\log_2 3-1}+37 .
$$

The larger alphabet is checked for the difference cover, bounds and individual four-arm examples. The sample three-gate layer uses (1).

## 3. A parallel choice of the four columns

Use $10,8$ for the first $1+n$ blocks and $8,6$ for the last. Let $n$ be the smallest even integer at least $\max(2,3h/8)$. Take $J=\{-2,-1,0,1,2\}$. These two tests are exhaustive in the script.

1. For $-1024<u<6561$ the Boolean matrix
   $E_u(i,j)=[u+1024j-6561i\in\mathcal D_{10,8}]$ on $J$ has at least three rows with at least three ones, and at least three columns with at least three ones.
2. For $0\le v<729$, at least four $i\in J$ satisfy $v-729i\in\mathcal D_{8,6}$.

Write $256d=729y_n+v$ with $0\le v<729$. Put $y_j=\lfloor(B/M)^{n-j}y_n\rfloor$. The floor errors put $u_j=B y_j-M y_{j-1}$ in the range of the first test. Choose actual intermediate values $y_j+i_j$ with $i_j\in J$ at dates $0$ through $n$. The transition from $j-1$ to $j$ is exactly the matrix $E_{u_j}$. At zero all choices are reachable by the initial block since $|y_0|\le2$.

Choose even dates independently, using a good incoming column and a good outgoing row at interior even dates. Such choices exist by $3+3>5$. Use just a good outgoing row at zero and a good incoming column compatible with the last block at $n$, possible by $3+4>5$. At each odd date independently join the two neighbors by the first test. The final block reaches $d$ exactly.

The local tables are constant. The floors and (2) use integer addition, iterated multiplication and division on polynomially many bits, in uniform $\mathrm{TC}^0$ by [Hesse, Allender and Barrington](https://doi.org/10.1016/S0022-0000(02)00025-9). The inverse of $3$ modulo $2^m$ is $\sum_{j<m}(-2)^j$ modulo that modulus. Take the appropriate power to invert $M_*$. Each concatenated constant is the sum of its local constants times earlier powers of two and later powers of three. All tables can choose the first witness in a fixed order. This works for arbitrary target data, independently of the bits selecting the table entry.

### A separate formal check

[Gate.lean](Gate.lean) proves a smaller four-step alphabet version in Lean. The four constants are $19,23,29,38$ at count three. Their mixed differences have magnitude at most 38 and cover every residue modulo 27. Two backward blocks carry $|d|\le2^{h+1}+4$ inside $|e|\le 2^h+4$, and three starting blocks reach all values from $-5$ to $5$. The theorem `CollectiveGate.positiveTargets` covers all four target residues with a positive affine seed, clock $8h+12$ and count $6h+9$. It first reduces the mixed difference modulo $2^h$ by changing one representative. The corollary `CollectiveGate.andGate` writes a single AND times any signed integer modulo $2^h$. The larger alphabets and serial compilation are outside this formal check.

## 4. Serial circuits and a layer with overlapping raw reads

Start a backward compilation with a requested output parity, precision 1. For the last remaining two-input Boolean gate $f(x,y)$, suppose the suffix requires $H+d f(x,y)$ at its entrance, with $H$ affine in the other available values and possibly in $x,y$ themselves. Use (2) for the table $d f$, then add the common coefficient transport of $H$. Here the transport identity holds for each individual column, so the value of $H$ may depend on that column. The new residue is affine in all remaining values, regardless of fan-out. Eliminate gates in reverse topological order. Repeated operands can be identified after taking the full two-input table.

For $g$ gates, (1) gives $h_{\rm new}\le(19/4)h+20$ and total precision $O((19/4)^g)$. The larger alphabet of §2 improves this to $O(\gamma^g)$ with $\gamma=1+1/((14/17)\log_2 3-1)<4.28$. This is **exponential**. For a layer of $w$ independent AND gates with requested register $\sum_{i<w}2^i x_i y_i$, start at $h=w$ to obtain $O(w\gamma^w)$ steps. With one marked interval per pair and no simultaneous marked steps, [Interleaving](INTERLEAVING.md) gives an asymptotic base of at least 2.71 rounded to two decimals.

Arbitrarily many one-party reads can be inserted at any cuts by solving $(3X+C)/4$ backwards with $C=1$ or $2$ according to a literal. This adds only affine terms. In the finite example the first and last rounds each read **every raw bit**. In between, three successive joint writes compute the three ANDs. Every raw influence interval spans the body, and a single marked interval per pair suffices in the joint test. All 64 launches have 1,998 bits, take 1,994 steps to the register, and give the correct low three bits. This is a small constructive check of the difference between raw and joint timing.

## 5. An analytic limit with more inputs

There is an exact higher-order version with a changed interface. For $r$ bits use the full alternating difference
$\Delta_r W=\sum_{v\in\{0,1\}^r}(-1)^{r-|v|}W_v$, where $|v|$ is Hamming weight. Require $\Delta_r X=0$ modulo the input precision. Equivalently the input is a sum of functions each missing at least one coordinate, by Boolean Möbius expansion. For $r>2$ this **allows nonlinear preprocessing of proper subsets**. It includes a product of $r$ independent controls as a target gate. Formula (2) still applies with $\Delta_r$ in place of $\Delta$.

Let $P=2^{r-1}$. There are $P$ positive and $P$ negative columns. In a $k$-step block with $k-1$ odd departures the consecutive gaps between the $k$ increasing constants are

$$
                  d_j=2^{k-2-j}3^j,\quad 0\le j\le k-2 .
$$

Indeed moving the sole even departure one step exchanges the order of an odd and an even, giving a unit local numerator difference multiplied by the earlier twos and later threes. Each signed gap costs one pair of columns.

Write $M=3^{k-1}$, $B=2^k$. For any integer $u$, successively choose digits $a_j\in\{-1,0,1\}$ to make $\sum_{i\le j}a_i d_i\equiv u\pmod{3^{j+1}}$. This is possible since $d_j/3^j$ is a unit modulo three. The resulting sum $v$ costs at most $k-1$ pairs and has $|v|\le\sum d_j=M-2^{k-1}$. Correct the remaining multiple $u-v$ of $M$ by using $3|(u-v)/M|$ copies of the largest signed gap $M/3$. Unused column pairs can cancel exactly.

Two consequences are useful.

* **Fixed arity, near the isolated-delay rate.** For fixed $r\ge4$, take $k=P-2$. Every $|u|\le M$ is available since at most three extra pairs are needed. For $|d|\le2^h$, choose $n$ least positive with $(M/B)^n>2^{h+1}$. Round $(B/M)^{n-i}d$ to nearest integers $e_i$ for $0\le i\le n$. Then $e_0=0$, $e_n=d$ and $|Be_i-Me_{i-1}|\le(B+M)/2<M$. Each transition can be chosen independently. The total length is at most $(h+1)/(\log_2(3)(1-1/k)-1)+k$. For independent $r$-input product gates with an additive register of outputs the backward substitution stays a sum of proper-subset functions within each group. The exponential base bound for this layer therefore tends to $1+1/\log_2(3/2)$ as $r$ grows. In this **common-count, isolated write** model the same lower base holds for each fixed $r$. Use $\Delta_r$ on each group's face in [Interleaving (3)](INTERLEAVING.md) with nonzero mixed output and common counts. The coefficient bound becomes $P3^{k_j}$ in place of $2\cdot3^{k_j}$, which contributes only a constant in the proof for fixed $r,f$.
* **Growing arity, one block.** If $P\ge2k+6$ and $2^h B\le PM/8$, a single block suffices. Apply the digit construction to $u=B d$. It uses fewer than $k-1+3(P/8+1)\le P$ pairs. Thus for $r=\lceil\log_2(h+1)\rceil+5$ and sufficiently large $h$, a length $k=(h-r)/\log_2(3/2)+O(1)$ suffices. The table and the sequential algorithm are polynomial size in $h$. This is within a bounded additive term of the real growth limit for this interface. Indeed for a target with $\Delta_r Y\equiv 2^{h-1}\pmod{2^h}$, choose lifts making $\Delta_r X=0$ over the integers. Common count cancels the input term, so $2^{h-1}\le|\Delta_r T^K X|\le P((3/2)^K-1)$ by the intercept bound. The latter follows by omitting every even halving in the intercept recurrence.

The higher-order statement has a substantive cost in what the encoder may know. It does not yield an affine circuit simulation for growing arity. Even the direct binary gate compiler still pays for the remaining precision at each serial write. An efficient route beyond this would need overlapping joint interactions, or a representation whose correctness is confined to the histories actually reached.
