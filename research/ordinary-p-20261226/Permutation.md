# One permutation separates the two prediction questions

**PROPOSED.** Here is a way to state the missing step using only the ordinary shortcut $T$. Construct a fixed length-preserving permutation $\Pi$ of binary strings. Consider the last output bit, with no promises on the input.

* For $\Pi$ this bit is equivalent to ordinary $F(X)=T^{\ell(X)}(X)\bmod2$ under deterministic logspace many-one reductions.
* For $\Pi^{-1}$ this bit is P-complete under the same reductions.

Thus a logspace many-one reduction from the inverse bit to the forward bit would settle ordinary prediction. It is **open** here. A generic appeal to the bijection would be invalid. The permutation combines a launch, a weighted sum of observations and one readout bit. It is not an iterate of $T$.

## Definition and invertibility

At lengths $10m+1$ where $m=tW$, $W=2t+1$, $t\ge1$, split the input as a $10m$-bit unsigned integer $x$ with leading zeros allowed, followed by a bit $b$. Otherwise act as the identity. Let $B=1024$, $\rho=B/81$ and

$$
e_i(x)=T^{10i+2}(x)\bmod2,\qquad 0\le i<m.
$$

One can always use the positive lift $x+B^m$ with the same observations. With odd inversion in the first coordinate define

$$
\Pi(x,b)=\left(
 x-86\sum_{i=0}^{m-1}\rho^{i+W}e_i(x)\bmod B^m,\quad
 b\oplus1\oplus e_{m-1}(x)\right).
$$

Each observation needs only the first $10i+3$ low bits. Its contribution starts at bit $10(i+W)+1$ or above. Given the first output coordinate, recover $x$ in order from the low end by adding contributions as soon as their observations are available. The first $W$ cells are already correct, and the next $W$ become correct in each round. This proves unique inversion in polynomial time. Then recover $b$ by the same XOR.

## Forward

For a positive $X$ choose the first $t$ with $d=10(m-1)+2\ge\ell(X)$. Set $x=2^{d-\ell(X)}X$ and $b=1$. The initial halvings give exactly $F(X)$ as the last output bit. Conversely, flip bit $d$ of $x$ if $b=0$. This flips the observation at date $d$ because the first $d$ departures stay fixed and the endpoint changes by an odd number. Apply [Neighbor §1](Neighbor.md) to the positive lift and date $d$ to get one ordinary $F$ query. Identity lengths use fixed instances $F(1)=0$ and $F(9)=1$.

## Inverse

Take a [Rule 110](https://mural.maynoothuniversity.ie/id/eprint/15737/) cone of width $W$ and time $t$. Use the ordinary 10-step table of [PR 254](https://github.com/GettysburgResearch/collatz/blob/b560e7e8f58e3c9765350f2f5e74a0ad222c03a3/research/ordinary-rule110-20261222/STREAM.md). For previous bits $a,b$ and current bit $c$, set $p=(0,-6,-7)$, $A=(441,355)$ and $v=A_c+p_{b(1+a)}$. Direct substitution in all eight cases gives

$$
T^{10}(v)=35+p_{c(1+b)},\qquad Q_{10}(v)=4,\qquad
T^2(v)\bmod2=1-R(a,b,c)
$$

with $R$ the Rule 110 bit. Adding $1024u$ adds $81u$ to the endpoint. For the first $W$ cells take $f_i$ from the input. Set every subsequent $f_i=1$. Supply the inverse problem with the pair

$$
\left(\sum_{i=0}^{m-1}\rho^i(A_{f_i}-35\rho)\bmod B^m,\quad 0\right).
$$

This is computable in logspace by the unrolled sum and [uniform arithmetic](https://doi.org/10.1016/S0022-0000(02)00025-9), using the geometric series for the inverse of 81. To identify the preimage, let $w$ be the computed stream in [SingleTap §2](SingleTap.md), beginning with the input and with $w_{i+W}=R(w_{i-2},w_{i-1},w_i)$. Consider the same sum with $w_i$ replacing $f_i$. This is a mathematical witness, never supplied by the reduction.

Under ordinary $T$ on this witness the cell identity gives $e_i=1-w_{i+W}$ by induction. The witness differs from the supplied sum by exactly $86\sum_i\rho^{i+W}e_i$ since $A_0-A_1=86$. Thus it is precisely the recovered $x$. The recovered tag is $1-e_{m-1}=w_{(t+1)W-1}$, the target bit. This proves inverse hardness. It uses full ordinary trajectories, with the hard work in **solving for the launch**.

Run **python3 -B check_permutation.py** for 200 cones through time seven and 280 two-way round trips. The 168 cones at times one through three are exhaustive.
