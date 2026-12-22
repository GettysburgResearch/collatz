# A single positive affine launch for prediction and first descent

**PROPOSED.** Use $T(2z)=z$, $T(2z+1)=3z+2$ on positive integers. Put $n=\ell(X)$, the number of binary digits of $X$. The two questions are

$$
  F(X)=T^n(X)\bmod 2,\qquad
  G(X)=[\exists\,i\in[1,n]\colon T^i X<X].
$$

A binary formula of depth $D$ with $m$ leaf occurrences has a realization of the following form. Fix any integer $h\ge0$. For a constant $n$ across assignments, the **actual positive integer** supplied to both questions is

$$
    X(x)=a+\sum_i d_i x_i,\quad
    a,d_i\in\mathbb Z,\quad d_i\ge0,\quad
    \sum_i d_i\le2^{n-h-6}.
$$

There is no reduction modulo a power of two after evaluating this expression. Both answers equal the formula value $f(x)$. Every step before the deadline stays strictly above $X$. At time $n$,

$$
 \begin{cases}
 X/2<T^nX<4X/5 & f=1,\\
 T^nX> 2^{n/5}X & f=0.
 \end{cases}
$$

The bound is $n\le 2^{O(D+1)}(1+h+\log(m+1))$. For logarithmic-depth formulas and polynomial $h$ this is polynomial. This makes the launch monotone in every variable even for a highly nonmonotone Boolean function. It does **not** make the digits of $X$ monotone or make them projections. Repeated occurrences of one variable are allowed. The binary formula can use any fan-in-two Boolean gates by constant-depth expansion into ANDs and NOTs.

**SOURCE-QUALIFIED corollary using [Anthropic note 160](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000160-circuit-size-to-depth/README.md).** If its size-to-depth theorem holds as stated, any $t$-gate fan-in-two circuit, with arbitrary sharing, can be realized by the same two ordinary questions on one such affine launch with

$$
                 n\le (1+h)2^{O(t^{3/4}\log^2(t+2))}.
$$

Indeed substitute its depth bound and $m\le 2^D$. The statement is nonuniform. It improves the exponential-in-gate-count simulation scale for general circuits. The depth conversion may use exponentially large formulas. A subexponential launch still gives no P-hardness reduction. The formula construction below does not require note 160.

## 1. The program format

The word constant for $k$ steps with $q$ odd departures at dates $i_1<\cdots<i_q$ starting from zero is

$$
 C=\sum_{j=1}^q 2^{i_j}3^{q-j}.
$$

Write $B=2^k,M=3^q$. The action is $(MX+C)/B$. For any prescribed endpoint $Y$ with odd denominator one can take $X=(BY-C)/M$. The word is legal. A first incorrect parity would introduce an uncancellable factor of two in the reduced denominator. Odd-denominator calculations specify actual positive launches to any required precision. An input increment $2^k H$ preserves the departures and adds $3^q H$ at output.

A clean bit program has clock $k$, common count $q$, a launch affine over the odd-denominator rationals in its leaf bits and endpoint $Z+b$ for either value $b$ of its Boolean function. The terminal reference $Z$ is free. Changing it by $H$ changes the launch by $2^k3^{-q}H$. When chaining rows, the displacement $d$ from a reference goes to $v$ if the constants of the two words satisfy

$$
                       Bv=Md+C_1-C_0 .                        \tag{1}
$$

The next two sections give a small alternative to the general four-point compression in [PR 254, FOLD](https://github.com/GettysburgResearch/collatz/blob/b560e7e8f58e3c9765350f2f5e74a0ad222c03a3/research/ordinary-rule110-20261222/FOLD.md). Only one particular family of triples is needed.

## 2. An AND that always preserves one adjacent pair

Given clean programs for $a,b$, run the first. Let $k,q$ denote the clock and count of the second. Choose $16\le z\le31$ with $3^qz\equiv15\bmod16$. Change the first bit's displacement from $1$ to $2^k z$ using the wire below. Running the second program then yields the offset $pa+b$ where $p=3^qz=15+16j$. At common anchor 2 use the four-step identities

$$
   (2,3,17,18)\longmapsto(2,2,10,11),\qquad Q_4=2.
$$

The shift $16j$ in the last two inputs adds $9j$ to their outputs. Relative to 2 the labels are now $0,d,d+1$ with $d=8+9j$. Label 0 represents the entire branch $a=0$, while $d,d+1$ represent $a=1$ with $b=0,1$. Send these labels to $0,0,1$ as follows.

For $2\le l\le11$, $1\le u<l$, $B=2^l>M=3^u$, take word constants $c_0,c_1,c_1+B-M$ of this common type. The move on labels is

$$
       (0,d,d+1)\longmapsto(0,v,v+1),\qquad
                        v=(Md+c_1-c_0)/B .
$$

Use the following finite inputs from [launch.py](launch.py), function **triple_data**.

* For every $d\bmod 2^{11}$ there is a move with integral $v$ and $|c_1-c_0|\le\min(12(B-M),13M-1)$.
* On the integers $0,\ldots,12$ backward reachability from 0 using any integral moves inside this range covers all 13 states.

For $d>12$ the first move gives $v>0$ and $v-12\le(M/B)(d-12)$, so after $O(1+\log d)$ moves the small table applies. Thus $0,d,d+1$ can be reduced while keeping the last two labels adjacent at every step. If needed, negation uses (1) with $k=6,q=2,(C_0,C_1)=(80,7)$ for $1\to-1$, increasing the zero-input reference outcome by one for the Boolean complement.

**The wire.** This uses [PR 249, WIRE](https://github.com/GettysburgResearch/collatz/blob/c47976b92804bc5cba8504d6ce9405892adf6564/research/circuit-memory-20261220/WIRE.md) with the smaller block $k=14,q=9$. Differences $C_1-C_0$ cover every residue modulo $M$, their absolute values are less than $200(M-B)$, and all integers in $[-200,200]$ are reachable from 1 in at most six blocks. These tests are replayed in **wire_data**. Choose a predecessor by (1) backwards from any desired $v$. When $|v|>200$ the excess over 200 contracts geometrically with factor $B/M<1$, so one reaches the finite table. The cost for $2^kz$ in the AND construction is $O(1+k)$.

Combining the children costs $k_a+O(1+k_b)$ including their runs. The same leaf clock and count in every instance of a given leaf allow the wiring, clocks and counts of the whole tree to be fixed before the particular leaf displacements are specified.

## 3. A choice of small input coefficients after the clock is fixed

Let $H=128m\,2^h$ after the constant-depth gate expansion. Each leaf has an independently choosable initial displacement $d$ with $1\le|d|\le H$. It must reach displacement $+1$ with the same clock and count for every choice. For positive $d>1$ do the following.

* Unless $d\equiv2\bmod4$, use $k=2,q=1$ with constants from $\{1,2\}$ to take $v$ nearest to $3d/4$.
* For $d\equiv2\bmod4$, use $k=3,q=1$ with difference $\pm2$ between 2 and 4 to take $v$ nearest to $3d/8$.

In either case (1) gives $1\le v\le4d/5$. To equalize the totals let $R$ bound the number of these moves and $S$ bound the number of longer moves, both $O(1+\log H)$. One may take both bounds to be $4\lceil\log_2 H\rceil$. If $r$ moves, $s$ longer, were used, add $S-s$ loops of type $(5,2)$ with constants $(5,28)$ and $R-r+2s$ loops of type $(2,1)$ with constants $(1,2)$. The totals are $Q=R+2S$ odds and $2Q+S$ steps. For negative $d$ exchange the two words in every move to end at $-1$. Finish by a common $(8,3)$ row type using $(19,248)$ for $1\to1$ or $(46,329)$ for $-1\to1$.

Suppose the entire body clock is $k$, count $q$. The tree recurrence gives the asserted size bound for $k$. Prepend the ascent in §4, whose total clock and count depend only on $k,q$. Let $n$ be the deadline there, $N=2^{n+1}$. For each leaf occurrence let $a,b$ be the number of physical steps and odd departures from the start of the **entire** program up to its entry. By backwards translation its contribution to the initial launch modulo $N$ is

$$
                 \alpha d x_i,\qquad
                 \alpha=2^a3^{-b}\pmod N .
$$

The choice of $d$ changes some reference constants but no other leaf coefficient. Among $0,\alpha,\ldots,H\alpha$ modulo $N$ two lie in one of $H$ equal intervals. Take their difference in the orientation yielding a nonnegative representative $v\le N/H$, using a signed $d$ as above. Then $\alpha d\equiv v\bmod N$. Occurrences of each variable contribute additively. Their total across all variables is at most $N/(128\cdot 2^h)$.

For existence the pigeonhole argument suffices. For polynomially bounded $H$, scanning all choices is polynomial work. For arbitrarily large $H$ the same selection can be made with the Euclidean algorithm by approximating $\alpha/N$ by a convergent of denominator at most $H$ with the next denominator above $H$, or by the exact ratio if possible. The replay uses the small sequential search. For the height bound it is sufficient to know a choice exists.

## 4. One deadline with two matching answers

The following padding works for **any** clean bit program. Fix $p\ge2k+10$ and let $r$ be the smallest nonnegative integer giving

$$
 n=8+r+k+p+1,\qquad
 R=3^{6+r+q}/2^n\ge1/2 .
$$

Thus $1/2\le R<3/4$ and $r\le2(k+p+9)$. Increasing $p$ by one increases $r$ by either one or two. Starting at $2k+10$, increase $p$ until $n+1$ is $17,18$ or $19$ modulo 486. The jumps in $n$ are at most three, so fewer than 490 extra steps in $p$ suffice.

Set the terminal reference of the body to $2^{p+1}-1$ and let $W$ be its required input at that reference. A prefix of eight steps with six odds and constant $C$, followed by $r$ odd steps, requires the overall seed

$$
 X\equiv 3^{-6}\left[2^8\left(2^r 3^{-r}(W+1)-1\right)-C\right]\pmod{N},\qquad N=2^{n+1}.
$$

**Placing the constant term.** Consider precisely the eight-step words with six odds for which every positive prefix multiplier is above one. The twelve constants are enumerated in **starts**. The largest circular gaps among $2^{-j}C\bmod729$ in ascending order are

| $j$ | 17 | 18 | 19 |
|---|---:|---:|---:|
| Gap | 117 | 118 | 114 |

Since $2^{486}\equiv1\bmod729$, the ratios $(-3^{-6}C\bmod N)/N$ modulo one are these same points divided by 729, perturbed by $-C/(729N)$. This follows on multiplying the numerator congruence by 729. The perturbations have absolute value below $2^8/N$. Hence the largest gap is less than $3/16$ at the stated lengths. Translating by the fixed remainder of the constant term, choose $C$ so that the constant representative $a$ of $X$ is in $[9N/32,15N/32]$. The small coefficients in §3 are unaffected. Thus the **unreduced** affine integer is in $[N/4,N/2)$ and has exactly $n$ digits.

**The two endings.** At the end of the body the actual residue modulo $2^{p+2}$ is $2^{p+1}-1+f$. In the accepting case the last $p+1$ departures are even and the final parity is 1. In the rejecting case all are odd and the final parity is that of $3^{p+1}-1$, namely 0.

The eight-step prefix always increases relative to launch at every date. The subsequent odd run increases height. During the body even the smallest multiplier from launch is at least $2^{p+1}R/3^q>1$. On acceptance every date before the last remains above launch, since the penultimate multiplier is $2R\ge1$ and the additive term is positive. The final value exceeds $RX$ and is below $RX+(3/2)^n$ by summing the additive effects of the odd steps. As $X\ge 2^{n-1}$ this is below $4X/5$ at the lengths used. On rejection the final height exceeds $3^{p+1}RX>2^{n/5}X$ using $n\le3(k+p+9)$ and $p\ge2k+10$. This proves all assertions.

## 5. Implementation and limits

Run **python3 -B launch.py**. It exhausts the finite inputs used above and checks the actual positive affine launches at every shortcut on every assignment of five small formulas, with $h=0$. It includes negation, AND, a repeated variable, and NAND followed by AND. No lookup is performed during an orbit. This is a proof by construction with finite inputs checked in Python. It has not been formally verified.

The coefficient choice is an existence statement about each fixed Boolean function and its chosen formula. In a polynomial-size realization the coefficients and constant can serve as advice, and evaluating the affine launch is in nonuniform $\mathrm{TC}^0$ by standard [integer arithmetic](https://doi.org/10.1016/S0022-0000(02)00025-9). In the general circuit corollary the launch itself can be superpolynomial in the circuit size. An efficient general sharing construction is still missing.
