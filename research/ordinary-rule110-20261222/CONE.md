# From three independent parents to a second generation

**PROPOSED.** Two generations at a single site can be compiled as an affine launch in the original bits with the three parent cells *computed on the orbit*. The second generation uses the three results without reloading any raw bits in its decoder. The running time is 164 steps of the ordinary shortcut, with exactly 97 odd departures. [Replay](cone.py) uses only [cells.py](cells.py). All arithmetic statements follow from the tables below and the lift in [CELLS](CELLS.md).

Let $s,t,r$ be scores of three arbitrary triples with Rule 110 outputs $u,v,w$. The triples can overlap. The first two scores go into the 42-step block. This leaves offset $-27u-v$ from a common anchor, with 25 odd departures. The function of the remaining variable $w$ now has only three possibilities.

| $m=v(1+u)$ | Meaning | $R(u,v,w)$ |
|---:|---|---|
| 0 | $v=0$ | $w$ |
| 1 | $v=1,u=0$ | 1 |
| 2 | $v=1,u=1$ | $1-w$ |

For each row below, direct iteration of the three values $x,x+d_1,x+d_2$ for $k$ steps gives $y,y+e_1,y+e_2$ respectively, with $q$ odd departures on each. These states are indexed by $m=0,1,2$.

| $k$ | $q$ | $x$ | $y$ | $(d_1,d_2)$ | $(e_1,e_2)$ |
|---:|---:|---:|---:|---|---|
| 14 | 9 | 10910 | 13112 | $(-3,-9)$ | $(-7,9)$ |
| 14 | 9 | 6262 | 7532 | $(-7,9)$ | $(-16,3)$ |
| 12 | 8 | 143 | 233 | $(-16,3)$ | $(-28,9)$ |
| 12 | 9 | 2715 | 13054 | $(-28,9)$ | $(-137,67)$ |
| 13 | 9 | 6198 | 14899 | $(-137,67)$ | $(-320,160)$ |
| 12 | 8 | 1567 | 2512 | $(-320,160)$ | $(-512,256)$ |

To enter the table use

$$
 T^{17}(7243-27u-v)=1093-3v-6uv,\qquad Q_{17}=9 .
$$

This merges the two histories when $v=0$. The table makes the surviving offsets multiples of 256. Write them as $256D_m$ with $D=(0,-2,1)$. That lets the third independent eight-step cell operate, leaving offset $27D_m-w$ from the next anchor. To finish, test the six values in

$$
 T^{20}(660313+27D_m-w)=4133-R(u,v,w),\qquad Q_{20}=8 .
$$

In particular no mask is needed to erase higher-order terms of the decoder.

## One input, chosen before the first step

Given a terminal anchor $A$ at precision $h$ bits, read the rows backwards. For each row replace the current anchor by $x+2^k3^{-q}(A-y)$ modulo $2^{k+h}$ and increment $h$ by $k$. Use the two variable anchors $181-s,181-t$ from [CELLS](CELLS.md) in the first pair and $181-r$ at the third input. The remaining row anchors are the fixed integers above and in CELLS. Each time, the forward lift leaves the next anchor plus the appropriate new offset. Only $s,t,r$ enter the construction, and only affinely. A positive representative at precision $164+h$ gives the answer $A-R(u,v,w)\bmod 2^h$. The replay checks 32 bits of continuation on all 512 assignments, and separately the five-bit sliding case at one bit.

## Finding the transfers

For a length $k$, count $q$ word with ones at positions $t_1<\cdots<t_q$, take $C=\sum_{i=1}^q 2^{t_i}3^{q-i}$. The word is valid exactly on $3^q x+C\equiv 0\pmod{2^k}$ by the odd multipliers in the remaining steps. Given outgoing offsets $e_i$, group word constants by their residues modulo $3^q$. Pick a reference $C_0$, and two choices $C_i\equiv C_0+2^k e_i\bmod 3^q$. The incoming offsets are $(2^k e_i+C_0-C_i)/3^q$. The common anchor is $-3^{-q}C_0\bmod 2^k$. This is a simultaneous version of the two-column method of [WIRE](https://github.com/GettysburgResearch/collatz/blob/c47976b92804bc5cba8504d6ce9405892adf6564/research/circuit-memory-20261220/WIRE.md). Search backwards from a suitable decoder, preferring small offsets. The short table is the whole certificate, independent of search choices.

**Open.** A new branch of this computation cannot simply be substituted for the eight-step cell without changing its neighboring transfers. Hiding an offset for 164 steps already needs a multiple of $2^{164}$, and its subsequent scaling involves $3^{97}$. Direct expansion of the Rule 110 tree also repeats shared cells. Neither a polynomial compiler for unbounded time nor hardness of ordinary prediction follows from the table.
