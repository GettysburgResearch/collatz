# A 0.906 upper exponent for long balanced families

**Proposed numerical refinement.** This uses the proof in [PR 264, Boxes §§1–3](https://github.com/GettysburgResearch/collatz/blob/bd700a4590ac5459c702c9c3e4fbab1235836bed/research/escape-dec29/Boxes.md), including the finite-place Subspace Theorem used there. The numerical work here supplies new certified parameters for that argument, with an independent integer implementation of the local sums. This is separate from the unconditional finite rank lemmas in this folder.

Let $T(x)=(3^e x+e)/2$, $e=x\bmod2$, on nonnegative integers. Let $J_j(x)$ count odd departures among the first $j$ steps, $\gamma=\log_2 3$. Logs are binary.

**Consequence.** For some fixed integer $L$ and some $\epsilon>0$, in every interval of $m$ consecutive nonnegative integers with $m$ sufficiently large, at most $m^{0.906}$ starts satisfy
$$
                 |\gamma J_j(x)-j|\le \epsilon N
           \qquad (0\le j\le LN),\qquad N=\lceil\log m\rceil .
$$
In particular $k$ distinct consecutive states on either clock, all but $o(k)$ in $[M,M^{1+o(1)}]$ as $M\to\infty$, satisfy
$$
                        \limsup\frac{\log k}{\log M}\le0.906 .
$$
The argument going from the local cost to each conclusion is identical to Boxes, with the strict margin below replacing the one there. The earlier stated exponent was $0.908$. The proof is asymptotic and gives no usable verification threshold. It leaves a large gap to $1/2$ and to controlling a single escaping path.

## 1. The coefficients

Write $Z_0(A)=|A|$. For $r\ge1$ let $Z_{r,s}(A)$ count all ordered choices of $s$ origins and $r$ common directions with all $s2^r$ Boolean-box entries in $A$, allowing coincidences. At the end of $d$ steps use a potential
$$
           P(A)=c_0\log|A|+\sum_{r=1}^d c_r\log Z_{r,s_r}(A).
$$
For the ordinary choices in Boxes (1) the final coefficients have a convenient triangular description. They satisfy
$$
               s_j c_j+\sum_{r>j}c_r=2^{-\min(j+1,d)}
                    \qquad(0\le j\le d),\qquad s_0=1.           \tag{1}
$$
Indeed insert the indices $s_d,\ldots,s_1$ in that order, starting with the singleton potential. At each insertion the old non-singleton coefficients are halved and shift one slot right. The old singleton $a$ contributes $a/(2s)$ to the new slot 1. The new total of coefficients is $1/2$. This proves (1) by transporting the slot equations, starting from total 1. In a search over many choices of $s$ for each depth, one can use one nonnegative variable $c_{r,s}$ per candidate and the same linear constraints (1), summed over the candidates in each slot. This relaxation was used for searching. The displayed certificate uses exactly one choice per slot and the original recurrence.

For the local binary tilt define
$$
  Z_{r,s,\ell}(t)=
  \sum_{h\in(\mathbb Z/2^\ell)^r}
  \left(\sum_{x\bmod 2^\ell}
     t^{\sum_{\omega\in\{0,1\}^r}J_\ell([x+\omega\cdot h]_{2^\ell})}
  \right)^s.
$$
Here brackets give the least residue. By Boxes (5) the limiting local cost per bit at depth $r$ is at most
$$
                 C_r=\frac{\log Z_{r,s,\ell}(t)}{\ell}
                         -\frac{2^r s}{\gamma}\log t .         \tag{2}
$$
The singleton uses $C_0=\log(1+t)-(\log t)/\gamma$. All tilts exceed one. The inequality (2) is for blocks of weight fraction $1/\gamma+o(1)$ and is the limiting estimate as the synchronized block size in Boxes tends to infinity. It is not an assertion about every word of the small numerical length $\ell$.

| $r$ | $s$ | $\ell$ | $t$ | $c_r$ | upper bound on $C_r$ |
|---:|---:|---:|---:|---:|---:|
|0|1| |12/7|2441/5760|0.949957|
|1|8|22|163/100|143/5760|8.229854|
|2|5|12|147/100|53/2880|6.149867|
|3|3|10|135/100|17/1152|5.117433|
|4|3|8|121/100|5/768|5.787743|
|5|2|7|115/100|1/256|5.720719|
|6|2|6|108/100|1/128|6.438215|

The exact arithmetic in the supplied check gives $\sum c_r C_r <0.905913$ using outward bounds. Thus $0.906$ has a positive margin, sufficient for the choice of all the fixed constants in Boxes. This improves the constant only.

## 2. Reproduction

From this directory, with a C++17 compiler, GMP and Python 3, run

```sh
g++ -std=c++17 -O3 -Wall -Wextra box_costs.cpp -lgmpxx -lgmp -o /tmp/box_costs
/tmp/box_costs > /tmp/box_costs.txt
cmp /tmp/box_costs.txt box_costs.txt
python3 verify_pressure.py /tmp/box_costs.txt
```

The [C++ source](box_costs.cpp) computes integer upper moments and can take an optional single depth as argument. Leave assertions enabled. The [stored output](box_costs.txt) has one row per non-singleton term with fields $r,s,\ell,p,q,B,U$, giving the tilt $p/q$ and $Z_{r,s,\ell}\le U2^{-B}$. The [Python check](verify_pressure.py) can run alone on the stored output, in which case it checks just the arithmetic following the moment computation. The integer-only upper value for the weighted cost is
$$
   \frac{1984902081145832105355255149}{2191052161009152000000000000}.
$$

* For depth one, $2^{22}$ shifts and $2^{22}$ origins are handled at once by multiplying two integers. Take $a_x=\lceil2^{20}t^{J_\ell(x)}\rceil$. Store the polynomial $\sum a_x z^x$ at $z=2^{96}$ and multiply by its reversal. Every coefficient is below $2^{96}$ by the checked bound $2^\ell(\max a_x)^2$, so there are no carries between coefficients. Folding the two appropriate coefficients gives the cyclic autocorrelation at each shift. Raise it to the eighth power, sum and divide by $2^{320}$ for the upper bound.
* For the remaining depths, enumerate weakly increasing absolute directions up to $2^{\ell-1}$. The multiplicity accounts for permutations with repeated entries and independent changes of sign except for zero and the half turn. Reversing a direction is absorbed by translating the origin. The inner terms use $\lceil 2^b t^u\rceil$, with $u$ the sum of the $2^r$ counts, and the denominator is $2^{bs}$. The code checks the 64-bit inner sum bound before the loop. The outer powers and sums use GMP.
* The Python code bounds each log through a rational series for $\ln x$ at $(x-1)/(x+1)$ after power-of-two normalization to $1\le x\le2$. It checks the slot identities separately. Decimal output is for readability only.

## 3. Other variants tried

A possible extension of (1) groups several independent lower-dimensional boxes on the **same** new outer direction. At a pairing step, for a multiset of old counts $Z_j$ this introduces a term $\sum_h\prod_j Z_j(A\cap(A+h))$. The cost equations count nodes at each depth, with final origins included as nodes. Hölder permits splitting a previous coefficient over several such groups provided all coefficients are used and the total new Hölder weight is below one. It is necessary to prove an appropriate local tilt comparison for the chosen grouped shapes. At the single-bit level, a product of nonnegative exponential tilts of linear Boolean forms is maximized over additive constants by aligning all the favored bits, by expansion into binary characters with nonnegative coefficients after centering the favored bit. In that model the tested mixed chains gave no improvement over ordinary boxes. A comparison on longer chunks with independent affine changes at different leaves is a separate question. The numerical bound in this file uses none of these grouped variants.

A second open possibility is to apply the pressure argument also to the family of differences, after partitioning by local intersection sizes. The differences are already divisible at the frozen future. A new freezing step needs simultaneous recovery with **both** that old divisibility and the new frozen readings. The rank formulas in [PR 266, Windows](https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/exclude-cycles/Windows.md) are relevant, but the alphabet and coefficient optimization for such a two-sided recursion remain open.
