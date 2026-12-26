# Extracting rows of an open stream with variable clocks and odd counts

**Explore · PROPOSED.** Use the ordinary shortcut $T(2x)=x$,
$T(2x+1)=3x+2$ on positive integers. This note extends
[PR 262, Padding](https://github.com/GettysburgResearch/collatz/blob/f0bcae4e0281b881a22882d7c38528a6263d797c/research/ordinary-p-20261226/Padding.md).
It applies to the open stream, where the previous two bits can come
from the preceding row. Repeating the input need not give exact
repetitions in later rows.

Here the physical time and number of odd departures used for a
logical bit can **both** depend on its value. From ordinary launches
alone we recover the full affine composition of each unknown row.
When both symbol multipliers expand, or both contract, we also read
the individual bits in deterministic logarithmic space. Thus a
logspace implementation of these complete streams would imply L = P.
This is a restriction on proposed reductions, with no conclusion
about the complexity of arbitrary ordinary prediction.

## 1. Stream model

Initialize a binary stream $b_i$ with an arbitrary odd width $W$ of
input bits and use $b_{-2}=b_{-1}=0$. Extend by
$$
 b_{i+W}=R(b_{i-2},b_{i-1},b_i),
$$
where $R(a,b,c)$ is bit $4a+2b+c$ of 110 (low bit numbered zero).
An encoder must supply a positive ordinary launch for at least
$\lfloor W/2\rfloor$ complete rows, each of $W$ logical bits. All
high digits past the required precision are free.

At an entrance with register $s$ and bit $b$, suppose the ordinary
orbit has the form
$$
 T^{k_b}(A_b+p_s+2^{k_b}v)=Y_b+p_{s'}+3^{q_b}v,\qquad
 Q_{k_b}(A_b+p_s+2^{k_b}v)=q_b,
$$
where $Q_k$ counts odd departures, $k_b\ge1$, and all parameters
are fixed integers. The entrance must have this residue modulo
$2^{k_b}$, the register updates deterministically and its initial
value is known. No periodicity, invertibility or erasure assumption
on the register is required. One case is a fixed departure word per
symbol, with no register. Put
$$
 z_b=2^{k_b}/3^{q_b},\qquad F_b(y)=A_b-z_bY_b+z_b y.
$$
Let $a$ be the fixed point of $F_0$ and $d=F_1(a)-a$. We require
$d\ne0$. Both have odd denominator. In coordinates $y=a+du$ the
inverse affine operations are exactly
$$
                    u\longmapsto b+z_b u.
$$
Hence for a word $w$ of $S$ bits define
$$
 D(w)=\sum_{j<S} w_j\prod_{i<j}z_{w_i},\qquad
 L(w)=\prod_{j<S}z_{w_j}.
$$
The normalized inverse operation is $u\mapsto D(w)+L(w)u$.
This follows by subtracting the current register from each state and
back-substituting. On any physical launch $X$ realizing $w$ as an
initial segment, $(X-p_{s_0}-a)/d$ agrees with $D(w)$ modulo
$2^{\sum_j k_{w_j}-e}$, where $e=v_2(d)$. Indeed the endpoint
contributes $L(w)$ times a rational of valuation at least $-e$.
The initial clock and all later physical clocks can be unknown.

## 2. Two padding experiments

Take a [Rule 110 prediction](https://mural.maynoothuniversity.ie/id/eprint/15737/)
cone of length $2t+1$ with $t\ge1$. Pad on the right with zeros to
$S=4t+3$. The first $t+1$ rows of the right-moving evolution on zeros
fit inside these $S$ sites with two trailing zeros, since influence
travels at most two sites per update. The target is site $2t$ of row
$t$. If the input is zero, the answer is known. Otherwise the first
one persists, because $R(0,0,1)=1$, and every row is nonzero.

Run one experiment with a single copy of this $S$-site input and
another with two adjacent copies. Append a further $m$ blank sites.
In each experiment the extra sites stay blank and the first $t+1$
rows are one or two copies of the same unknown words $w_h$ of length
$S$. This includes the two seam sites, by the blank margins in the
preceding paragraph. Choose $m$ separately for each experiment so
that $W$ is odd.

Write $D_h=D(w_h)$, $L_h=L(w_h)$, $P_h=\prod_{j<h}L_j$. As functions
of $u=z_0^m$, the two normalized launches have the forms
$$
 \sum_{h=0}^t C_h u^h,\qquad \sum_{h=0}^t E_h u^h,
 \qquad C_h=P_h D_h,\qquad E_h=P_h^2(1+L_h)D_h
$$
up to terms of valuation at least $(t+1)k_0m-e$. The factors
$P_h,L_h$ need not be known for this interpolation. The second
experiment matters because the ratio
$$
                 E_h/C_h=P_h+P_{h+1}
$$
reveals the **unknown cumulative scaling**. Since $P_0=1$, each
$P_h$ is a signed alternating sum of the preceding ratios and a
constant. The denominators here are nonzero by positivity. This
recovers every $D_h=C_h/P_h$ and $L_h=P_{h+1}/P_h$ by a fixed
number of stages of arithmetic.

For precision, let $K=\max(k_0,k_1)$ and $H=2KS(t+1)$. In each
experiment take the first $t+1$ admissible $m$ starting at
$4H+e+4$. To recover the coefficient of degree $h$, use Lagrange
interpolation on only the first $h+1$ samples, discarding higher
powers as errors of valuation at least $(h+1)k_0 m-e$. At sample
$m_i$ the denominator for the leading coefficient has valuation
$$
 v_i=\sum_{j\ne i} k_0\min(m_i,m_j)\le h k_0m_i.
$$
Thus the sum after division is known modulo $2^{4H+4}$. Compute
with a common extra factor $2^{\max v_i}$, inverting only odd
parts, then shift back after summation. Multiplying a recovered
coefficient by $3^H$ gives an integer in $[0,H6^H]$, since each
term uses at most $H$ bits of clock and $H$ odd steps. Reduction
modulo $2^{4H+4}$ therefore gives the exact integer. This proves
the extraction for **all** choices of drift signs.

## 3. Reading the bits in either direction

For a packed row $D=D(w)$ with $z_0,z_1>1$, write
$z_b=p^{r_b}/m_b$ with $p=2,r_b=k_b,m_b=3^{q_b}$. For
$z_0,z_1<1$ instead take
$$
          D'=z_1D/L(w)
             =\sum_{j<S} w_j\prod_{j<i<S} z_{w_i}^{-1}.
$$
The equality holds since a nonzero term has $w_j=1$. This packs
the **reversed** word with bases $z_b^{-1}=3^{q_b}/2^{k_b}>1$.
Now use $p=3,r_b=q_b,m_b=2^{k_b}$. In both cases $r_b\ge1$.

Denote the chosen orientation by $c_0,\ldots,c_{S-1}$, its packing
by $V$, and its bases by $Z_b=p^{r_b}/m_b$. Take $v_0$ to be the
representative of $V$ modulo $p^{KS}$. Read and update by
$$
     c_i=v_i\bmod p,\qquad
     v_{i+1}=m_{c_i}(v_i-c_i)/p^{r_{c_i}} .
$$
These are exact integer divisions by induction on the packing, losing
$r_{c_i}$ digits of precision at each step. Instead of storing the
large integer $v_i$, write $J_i=\prod_{j<i}Z_{c_j}$ and use
$$
  0\le v_0/J_i-v_i
    =\sum_{j<i}c_j\prod_{j\le l<i} Z_{c_l}^{-1}
    \le 1/(\min_b Z_b-1).
$$
Keep the counts of each letter, and $\lfloor v_0/J_i\rfloor-v_i$.
Each next residue and next correction is computable on demand by
exact arithmetic on the approximating floors and the small stored
correction. This takes deterministic logarithmic work space.
More generally a polynomial upper bound on the displayed sum
throughout **one** chosen orientation suffices, if all $r_b\ge1$.

All formulas in §2 and the floors in §3 use a constant number of
levels of polynomial-bit sums, products and quotients, which have
[uniform logspace implementations](https://doi.org/10.1016/S0022-0000(02)00025-9).
For an odd inverse modulo $2^r$ use the geometric series in $1-u$.
For powers of two inverted modulo $3^r$ use powers of $(3^r+1)/2$.
A logspace computation with read-only access to the launches can
therefore recover the answer. Only $2(t+1)$ launches are required,
all specified before inspecting any answers. With a deterministic
logspace encoder this would put Rule 110 prediction in L, implying
L = P under the stated P-completeness result.

## 4. Scope

Neither same-sign restriction is needed to extract the two rational
parameters of every row. Reading arbitrary **mixed** drift rows from
them remains open here. With the literal one-bit departure code,
$z_0=2,z_1=2/3$, recovering an arbitrary packed row by ordinary
iteration is exactly the type of dependence the reduction was trying
to avoid. The argument also leaves width-dependent encodings and
single-answer simulations open. No complexity separation is claimed.

Run `python3 -B check_open_streams.py` here for direct checks on
ordinary launches. This is an integer replay of the arithmetic,
not a test of the workspace bound.

The replay checks 40 nonzero cones per code, exhaustive through time
two, and 230 ordinary launches per code. It recovers 115 affine maps
per code and all 115 rows in each same-sign case. For the mixed
one-bit code only the affine maps are checked.
