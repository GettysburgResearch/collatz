# An exact ordinary launch for all rows would already compute Rule 110

**Explore · PROPOSED.** This is a conditional obstruction to removing the addition in [SingleTap](SingleTap.md). It also applies to the **expanding** ordinary cells of [PR 254, STREAM](https://github.com/GettysburgResearch/collatz/blob/b560e7e8f58e3c9765350f2f5e74a0ad222c03a3/research/ordinary-rule110-20261222/STREAM.md). The premise requires a uniform encoder for the specified complete sequence of cell entries. No assumption is made on the algebraic degree, running space of the *orbit*, or the terminal high bits.

**Result.** Suppose a deterministic logspace encoder can supply an ordinary launch for these cells on the full Rule 110 stream for every input width. Then **L = P**. More precisely, there is a deterministic logspace, nonadaptive decoder of the requested row from $t+1$ launches. The decoder never runs Collatz on those launches. Conversely if L = P, an encoder of the required kind exists.

The language asking for an indexed bit of the canonical **starting residue** in this task is P-complete under logspace truth-table reductions. The launch is specified by the requirement to encode the computed rows. This is a different problem from predicting the orbit of an explicitly supplied integer. The proof shows why substituting an exact ordinary tape for the delayed addition would put the hard computation in the encoder.

## 1. The interface

Fix a $k$-step cell with $q$ odd departures, $B=2^k$, $M=3^q$, $\rho=B/M$. At the entrance to cell $i$, with a register state $s_i$ and data bit $b_i$, the required residue is $A_{b_i}+p_{s_i}$ modulo $B$. For every permitted transition the ordinary shortcut satisfies

$$
T^k(A_{b_i}+p_{s_i}+Bv)=Y_{b_i}+p_{s_{i+1}}+Mv .
$$

Assume fixed integers for the anchors and registers, known initial state and
$\delta=M(A_1-A_0)-B(Y_1-Y_0)\ne0$. The examples below have $p_{s_0}=0$. No invertibility of the register transition is needed.

| Source | $k,q$ | $A_0,A_1$ | $Y_0,Y_1$ | $p$ |
|---|---|---|---|---|
| STREAM | 10,4 | 441,355 | 35,35 | 0,−6,−7 |
| STREAM | 17,11 | 131042,114342 | 177146,154561 | 0,−18,−14 |
| SingleTap, with ordinary updates | 17,8 | 26642,26399 | 1334,1334 | 0,−12,−13 |

Back substitution for $m$ consecutive cells forces the initial residue $X$ modulo $B^m$ to satisfy

$$
X-p_{s_0}-\frac{A_0-\rho Y_0}{1-\rho}
\equiv \frac{\delta}{M}\sum_{i=0}^{m-1}\rho^i b_i \pmod{B^m}. \tag{1}
$$

All fractions here have odd denominator. The continuation term and the excess of the infinite constant background vanish at this precision. Conversely the residue given by (1) realizes the entries, by the displayed transition. A fixed known prefix of departures before the cells is harmless since we can compute its affine endpoint from the launch.

For an arbitrary initial word of odd width $W$ put it in the first $W$ cells and require
$b_{i+W}=R(b_{i-2},b_{i-1},b_i)$, with negative positions zero and $R$ Rule 110. We only require entries through the first $(W-1)/2$ complete rows. Thus even the horizon tied to width in SingleTap suffices. This is a requirement on the **data supplied to** the fixed ordinary cells. Reading only the final Boolean answer, or using a different code or a selected set of widths, is outside this hypothesis.

## 2. Padding and interpolation

Given a Rule 110 cone of $2t+1$ bits, extend it on the right with zeros. In the right-moving convention of SingleTap, a nonzero can advance at most two sites per row. All rows $0,\ldots,t$ therefore fit in $S=4t+1$ sites. Two extra zeros on the right prevent any influence across the wrap. The bit of interest in row $t$ is at site $2t$.

Set $e=v_2(\delta)$ and take $t+1$ odd widths $W_i=W_0+2i$ with $W_0\ge3S+2+2e$ the first odd integer satisfying this bound. Each query supplies at least $t+1$ full rows. Write $u_{h,j}$ for site $j$ of row $h$, identical across these widths in the first $S$ positions. Define

$$
D_h=\sum_{j=0}^{S-1}u_{h,j}\rho^j,\qquad
P(z)=\sum_{h=0}^t D_h z^h,\qquad z_i=\rho^{W_i}.
$$

Subtract the known background in (1), divide out $2^e$ and multiply by the odd-denominator unit $M/(\delta/2^e)$. For $m=(t+1)W_i$ the result $V_i$ gives $P(z_i)$ modulo $2^{km-e}$. This much precision suffices to extract the top coefficient by Lagrange interpolation,

$$
D_t\equiv\sum_{i=0}^{t}\frac{V_i}{\prod_{j\ne i}(z_i-z_j)}
           \pmod {2^{kW_0-e}}. \tag{2}
$$

Indeed the denominator in term $i$ has valuation $d_i=k\sum_{j\ne i}\min(W_i,W_j)\le ktW_i$. Hence every individual *error* after division vanishes at the stated precision. The summands themselves need not be integral. Multiply the whole sum by $2^{\max d_i}$, retain that many extra bits during odd inversion and addition, then shift the sum back. Never round the individual terms.

Multiplication by $M^{S-1}$ now gives the exact nonnegative integer

$$
H=\sum_{j=0}^{S-1}u_{t,j}B^j M^{S-1-j}.
$$

In fact $H\le S\max(B,M)^{S-1}<2^{kW_0-e}$ because $M\le3^k<2^{2k}$. This use of padding is essential. Merely reading a low-precision residue of $D_t$ need not recover the full integer.

## 3. Recovering every cell by independent divisions

Let $A=\max(B,M)$, $D=\min(B,M)$. The integers are coprime and $A>D$. Compute
$v=H D^{1-S}\bmod A^S$ in the nonnegative convention. Its digits in the following expansion are the desired row in forward order if $B>M$ and reversed order if $M>B$.

$$
v\equiv\sum_{i=0}^{S-1} a_i (A/D)^i\pmod {A^S},\qquad a_i\in\{0,1\}.
$$

In particular $a_0=v\bmod A$. For every $i\ge1$ up to $S-1$ we have the **parallel formula**

$$
a_i=\left(D\left\lfloor\frac{vD^{i-1}}{A^i}\right\rfloor\right)\bmod A.
$$

To prove it set $v_0=v$, $v_{i+1}=D(v_i-a_i)/A$. The congruence forces $v_i\bmod A=a_i$. The real error $(D/A)^i v-v_i$ is nonnegative and strictly below $D/(A-D)$, by a geometric series. Since $1+D/(A-D)\le A$, adding this error to $v_i$ cannot change the quotient on division by $A$. This proves the formula, including the borderline case $A=D+1$.

All polynomial-bit powers, iterated products, sums and quotients here can be evaluated in deterministic logspace by [uniform arithmetic](https://doi.org/10.1016/S0022-0000(02)00025-9). For odd inverses modulo powers of 2 use the truncated geometric series. When $A$ is a power of 3 the only new inverse is that of $D=2^k$, obtained by powering $1/2=-\sum_{i\ge0}3^i$ at finite 3-adic precision. The row reconstruction is parallel even after including the interpolation. In particular the algorithm needs no adaptive queries to the encoder.

By [Rule 110 prediction completeness](https://mural.maynoothuniversity.ie/id/eprint/15737/), this proves the implication. In the converse direction the canonical bit problem is in P by direct simulation and (1). Under L = P compute those bits in logspace, adding $B^m$ to choose a positive lift. This also proves the stated truth-table completeness result. There is no many-one hardness claim for individual launch bits.

## 4. Checks and scope

Run **python3 -B check_padding.py**. The script verifies the three ordinary tables and the parallel formula for 3,072 small homogeneous integers. It recovers 52 complete rows per table, using exhaustive initial cones through time two and seeded tests through time five. For the short cases it actually runs the ordinary orbits at all queried widths. The tests construct the launches by first simulating Rule 110 in polynomial time.

In particular the expanding table cannot evade this obstruction by having large forward corrections. The reconstruction in §3 reads that case in the opposite direction. A remaining possibility for ordinary prediction is a different representation in which a change in the number of odd departures depends on the computed data and the resulting packed row no longer has form (1).
