# One delayed addition implements the Rule 110 feedback

**Explore · PROPOSED.** P-completeness under deterministic logspace many-one reductions for two binary-length questions on a modified shortcut map. The unmodified questions remain open. We give the reduction, a finite certificate and a control experiment on exactly the same inputs.

## 1. How much of the rule changes?

Write $\ell(x)$ for bit length. Starting at $X>0$, let $F$ ask whether the state after $N=\ell(X)$ updates is odd. Let $G$ ask whether any state at dates $1,\ldots,N$ is strictly below $X$.

**Claim.** There is a single function $C(n)$ of bit length, computable from unary $n$ in deterministic logspace, for which **both questions are P-complete** on the fixed autonomous map

$$
U(x)=T(x)+[x\equiv9\pmod {32}]C(\ell(x)),\qquad
T(x)=\begin{cases}x/2 & x\text{ even},\\(3x+1)/2 & x\text{ odd}.\end{cases}
$$

The same addition is used for the entire simulated computation. There is one delay for each row width. No circuit, input bits or truth table for an arbitrarily wired graph go into the coefficient. All information about the initial cells is in $X$. On these same inputs **ordinary** $T$ gives $F=G=1$ regardless of the answer.

A second version takes the width $L$ in unary. It needs only a **power of two** for the delayed addition if the $+1$ in the odd rule is also rescaled. We prove both by the same construction. The width is an explicit parameter in this second version.

The starting point is the constant-weight cell method in [PR 254](https://github.com/GettysburgResearch/collatz/blob/b560e7e8f58e3c9765350f2f5e74a0ad222c03a3/research/ordinary-rule110-20261222/STREAM.md) and the length selector in [PR 261](https://github.com/GettysburgResearch/collatz/blob/bada10b5a007fd287f4854452b64a8fb04fce763/research/three-multipliers-20261226/LengthSelector.md). Here the arithmetic of the six cells is chosen so the **same five-bit event** detects precisely the zero outputs and has the same propagation weight in both cases. This removes the need to encode many independent delays.

## 2. What is being simulated?

Use the P-complete unary-time, single-cell prediction problem for Rule 110 from [Neary and Woods, ICALP 2006](https://mural.maynoothuniversity.ie/id/eprint/15737/1/DW_P-completeness.pdf). Only the $2t+1$ cells in the backward cone matter. The input can be trimmed or padded in logspace. Assume $t\ge1$ and put

$$
L=2t+1,\qquad J=tL+2t=L(L+1)/2-1,\qquad B=2^{17},\quad M=3^8,\quad \rho=B/M.
$$

Write $R(a,b,c)$ for bit $4a+2b+c$ of the number 110, numbering from zero at the least significant bit. Start a stream $w_0,\ldots,w_{L-1}$ with the input, set $w_{-2}=w_{-1}=0$, and extend it by

$$
w_{i+L}=R(w_{i-2},w_{i-1},w_i).
$$

At indices $hL+j$ with $2h\le j<L$ this is the $h$-th row at offset $j-h$ from the original left edge, by induction on $h$. The wraparound at the left is irrelevant and $w_J$ is the requested bit.

For the moment fix $L$. Use even division and the odd update

$$
x\longmapsto (3x+H)/2 + C[x\equiv9H\pmod {32}].
$$

With $z=17J+18$ use either of these two pairs.

| Version | $H$ | $C$ |
|---|---:|---:|
| I | $1$ | least nonnegative residue of $2^{17L-2}3^{6-8L}$ modulo $2^z$ |
| II | $3^{8L-6}$ | $2^{17L-2}$ |

In II, $H\equiv9\bmod32$ for odd $L$, hence the trigger is $17\bmod32$. In the coordinate $x/H$ both versions perform $T$ with the same correction $C/H$ modulo $2^z$ on residue 9. Rational expressions with odd denominator are reduced by odd inversion. A division by 2 consumes one bit of precision. The correction is divisible by $2^{17L-2}$, at least $2^{49}$.

## 3. Six ordinary trajectories

Let $a,b$ be the last two bits before the current bit $c$. Store $s=b(1+a)$, update it to $s'=c(1+[s\ne0])$, and put

$$
(p_0,p_1,p_2)=(0,-12,-13),\qquad (A_0,A_1)=(26642,26399),\qquad Y=1334.
$$

The following are chronological **departure** parities under ordinary $T$.

| $c$ | $s$ | 17 departures from $A_c+p_s$ | endpoint | $R$ |
|---|---|---|---|---|
| 0 | 0 | 01011101001100100 | 1334 | 0 |
| 0 | 1 | 01100010101101100 | 1334 | 1 |
| 0 | 2 | 10001010101101100 | 1334 | 1 |
| 1 | 0 | 11111010010000001 | 1322 | 1 |
| 1 | 1 | 11001101101100000 | 1321 | 1 |
| 1 | 2 | 01011101101100000 | 1321 | 0 |

Each has eight odd steps, so $T^{17}(A_c+p_s+Bv)=Y+p_{s'}+Mv$. In all 36 concatenations of two rows, the word 10111 starting in the first row occurs only at offset 1 of the two zero-output rows. That word is exactly the five departures of residue 9 modulo 32. Uniqueness follows by reversing the parity steps with odd denominators. The high correction never changes the next four departures.

Both zero-output rows begin even, odd. Adding $C/H$ just after their second update is equivalent to adding the following quantity to their entrance while keeping the first two steps unchanged.

$$
\frac43\,C/H\equiv 243\,\rho^L\pmod {2^z}.
$$

This is exactly the difference $A_0-A_1=243$ transported back by $L$ cells. Thus a zero output changes the default 1 at **one** future cell to 0.

## 4. The tape and the last bit

Define $e_i=w_i$ for $i<L$ and $e_i=1$ otherwise. With a terminal parameter $y$, write

$$
D(y)=\sum_{i=0}^{J-1}\rho^i(A_{e_i}-\rho Y)+\rho^J y.
$$

Enter the first cell at $D(y)$ modulo $2^{17J+17}$. To see the induction, at index $i$ add $p_s$ to the unused tape and include all already issued corrections with their indices shifted down by $i$. A zero output adds $243\rho^L$ at the entrance. The low cell now reads $A_{w_i}+p_s$ modulo $B$ because only the output from $i-L$ can have changed its default. The 17-step identity removes $A_{w_i}-\rho Y$, divides the tail by $\rho$ and replaces $p_s$ by $p_{s'}$. The shifts use only precision left after the elapsed steps. At the terminal entrance the residue is

$$
y+p_s+243(1-w_J)\pmod B.
$$

Outputs aimed past the terminal have at least a factor $B$ left. For rigor one may first run this procedure with only the prescribed additions, then compare its five-bit windows with the residue test. They agree whenever the window is contained in the cell stream, including all internal seams. The final four departures before the terminal may see an extra trigger. Even 20 further divisions cannot bring such an addition down to the observed bit. The same holds for additions inside the terminal.

**Read exactly 16 steps.** A seventeenth step could expose the first addition aimed beyond the terminal. For each $y\bmod B$ test all six starts $y+p_s+243(1-c)$, with $c=0,1$ and $s=0,1,2$. Let $m_j=3^{q_j}/2^j$ for the number $q_j$ of odd departures in the first $j$ steps from this start. Keep $y$ if in every case the parity after 16 steps is $c$ and

* for $c=1$ some $1\le j\le16$ has $m_j<1/21$,
* for $c=0$ every such $j$ has $m_j>1/17$.

There are **68** choices. Multiplying this set by any odd unit modulo $B$ gives a maximum circular gap at most $B/4$, with exactly two exceptions, 1053 and 130019, both of gap 32830. The exhaustive integer certificate is [check_tap.cpp](check_tap.cpp).

## 5. Achieving the actual bit length

Choose the first $r\in[8L^3,8L^3+35]$ admitting $h$ with

$$
d=r+8J,\quad 35/2\le P=3^d/2^h\le41/2,\qquad
W=H3^{-d}\bmod B\notin\{1053,130019\}.
$$

Indeed the first 12 multiples of $\log_2 3$ modulo one, starting with zero, have maximum circular gap below 0.10. Their sorted indices are $0,7,2,9,4,11,6,1,8,3,10,5$, verifiable with $1.58496<\log_2 3<1.58497$ or direct integer powers. The allowed interval has width $\log_2(41/35)>0.22$. Thus each dozen gives a candidate, and the 36 units are distinct by direct reduction of the powers of 3 modulo $B$. The code tests the ratio using integers.

Put $N=h+16$ and $u=h-r-17J$. We have $u\ge2$ from $h>1.5d-5$, $J\le L^2$ and $L\ge3$. Take the least nonnegative residue

$$
X=H\left(2^r3^{-r}(1+2^u D(y))-1\right)\bmod 2^{N+1}.
$$

Varying $y$ adds $2^h W y$ modulo $2^{N+1}$. The target interval $[2^{N-1},2^N)$ occupies one quarter of this circle, hence contains a choice by the gap check, including at equality since the interval is half open. Pick the first such good $y$.

In normalized coordinates the first $r$ departures are odd by the identity $T(v)+1=3(v+1)/2$ on odd $v$. Then $u$ even departures reach $D(y)$ with $17J+17$ bits left. No odd departure in this prefix can start 10111. It starts with 11 or ends the odd run immediately before at least two zeros. This proves the claimed parity at the deadline $r+u+17J+16=N$.

## 6. Descent at the same deadline

Ignore the additive terms temporarily and track the product of the actual step slopes. It increases through the odd prefix and decreases to $P\rho^J$ at the end of the even run. Each whole cell divides it by $\rho$, ending at $P$ just before the terminal. Within a cell every suffix has multiplier at most $3/2$ by the six traces. Hence at every positive date up to the terminal entrance the product exceeds one. In the terminal a no instance stays above $(35/2)/17>1$, while a yes instance reaches a product below $(41/2)/21=41/42$.

All additive terms are nonnegative. In the whole trajectory every state is at least $2^{-16}X$ by the preceding products. Thus the factor between the actual state divided by $X$ and its slope product is at most

$$
\exp\left(\frac{N(H+2C)2^{16}}{3\cdot 2^{N-1}}\right)<1.01.
$$

This follows by multiplying $1+(H+2C[\,\mathrm{trigger}\,])/(3x)$ over odd dates and using $1+a\le e^a$. For the numerical slack use $H+2C\le2^{17J+20}$ and $12L^3+12J+11<N<13L^3+13J+70$, so already $N-17J>12L^3-5L^2+11$ for $L\ge3$. The yes instance therefore descends and the no instance never does.

As a control, set $C=0$ **after** generating the input in version I. All cells from index $L$ on now read the default bit 1. The terminal receives $y+p_s$ for some $s$, a yes instance for both tests. The same height estimates apply.

## 7. One autonomous map and complexity

For version I denote the selected length by $N_L$. Define $C(n)$ to equal its version I coefficient when

$$
N_L-18\le n\le N_L+17J+30
$$

for some odd $L\ge3$, and zero elsewhere. These bands are disjoint. Between $L$ and $L+2$ the difference of $N_L$ values exceeds $1.5(48L^2-35)-1>17J+48$, by the formula for $d$ and the bounds on $P$.

The prefix is trigger free at every length. From the first cell through the final observation, the fixed-width trajectory lies within this band. The lower estimate is $2^{-16}X$. For the upper estimate, up to the terminal the slope product is at most $P2^{17J}$ since each remaining step has slope at least $1/2$. During the terminal it is at most $P(3/2)^{16}$. Multiply by the error factor above. Thus the autonomous and fixed-width runs coincide by induction.

The reduction uses polynomially many bits. The powers, divisions and sums are deterministic logspace computations by [Hesse, Allender and Barrington](https://doi.org/10.1016/S0022-0000(02)00025-9), with inverse powers of 3 obtained by powering the truncated geometric series for $1/(1+2)$. The formula for $D$ is an unrolled sum, independent of the computed stream. Only a constant number of clock and terminal choices are tested. For autonomous evaluation, trying odd $L\le n$ costs only logarithmic work space in unary $n$ by recomputation. On a band the coefficient has fewer than $n$ bits. Thus bit length grows by at most a constant per update and direct simulation is polynomial. The unary-width version also has polynomial growth in the combined input length. These observations complete membership and hardness for the two modified systems.

## 8. Reproduction

Run the following in this directory with assertions enabled.

~~~sh
g++ -std=c++17 -O3 -Wall -Wextra -pedantic check_tap.cpp -o /tmp/check_tap
/tmp/check_tap
python3 -B tap.py
~~~

The C++ loop tests all 131,072 terminal choices and 65,536 odd units. The Python script checks the six cells, all seams and suffix bounds, then compares both variants to direct Rule 110 evolution. It also runs the ordinary control for every version I launch. [Padding](Padding.md) examines changing the launch to compensate for the missing additions. Per variant it uses all 40 cones for times 1 and 2 combined, then four seeded samples per time for times 3 through 6. It checks the length band and iterates the cells and terminal directly. For the longer examples it evaluates the two prefix runs in closed form. Finite tests do not certify the asymptotic reduction or any unmodified hardness claim.
