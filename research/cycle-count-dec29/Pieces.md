# Trimming periodic pieces to preserve a nonzero subsum

**PROPOSED.** The signed congruence in [General §4](General.md)
gives the stronger $10/9$ exponent for arbitrary short-period pieces
and for shifts, extending the $12/11$ entry of [Rates](Rates.md).
Use the ordinary positive shortcut and logs to base two as in
[Orbits](Orbits.md). A period of a finite string is a positive
integer at most its length, with equal bits at all internal pairs
at that shift.

## 1. One interval

Fix $d$ sufficiently large. Outside $O(d^9)$ powers of two $M$,
uniformly in the positive integer $y$ with $\log y\le 3M/4$
and distinct states $y,Ty,\ldots,T^M y$, the first $M$ parities
have the following property. In any partition into $l\le d$ pieces
of periods $p_i$, write $D$ for the least common multiple of the
absolute integers $2^{p_i}-3^{k_i}$, where $k_i$ counts ones in
the initial period of piece $i$. Then
$$
                      \sum_i p_i+d\log D>M/10^4 .                  \tag{1}
$$
In particular they cannot all have periods at most $M/(10^6 d^2)$,
since $\log D\le2\sum_i p_i$.

Assume the contrary and $M\ge2^{d^2}$. For a piece of period $p$
set $L_p=20p+10\log M$ (integral). Remove its last $L_p$ bits,
or the entire piece if it has no more bits. Call the nonempty retained
strings blocks $B$. The other bits are grouped into maximal gaps $G$.
Their total length $R$ satisfies
$$
                     R\le20\sum_i p_i+10d\log M.                   \tag{2}
$$
A gap can be empty at the start and there can be no blocks. Use
only nonempty strings below.

For a block from a piece of period $p$, use the rational fixed point
$a_B$ of the first $p$ bits of that **piece** and its image $e_B$
under the block. Both denominators divide $D$ and both rationals
have absolute value at most $2^{2p}$. Indeed $e_B$ is the fixed
point for the phase-rotated period. For any rotation the numerator
is bounded by $3^p$ and the absolute denominator by $3^p$, by the
word formula in [Closing](Closing.md).

At **both** boundary dates $i$ of $B$, the real state $x_i=T^iy$
and the corresponding rational $c_i=a_B$ or $e_B$ have at least
$L_p$ identical future branch bits. If they were equal, the next
$p$ bits would give a state repetition since $L_p\ge p$.
Subtracting the two affine formulas for the next $L_p$ steps gives
$$
                    |x_i-c_i|\ge 2^{L_p-2p}.
$$
Indeed the difference is divisible by $2^{L_p}$ after multiplication
by the odd denominator of the period, since the initial and final
rational reference states have that common denominator before
reduction. Thus $x_i\ge 2^{L_p-2p-1}$.

## 2. The unrolled relation

Write $q$ for the total odd count, $q_i$ for the count through the
first $i$ bits, and $U_i=2^i3^{q-q_i}$. For each block let $i,j$
be its start and end dates. Then
$$
 2^M x_M = 3^q y
     + \sum_{G=[i,j)} 2^i3^{q-q_j}N(G)
     + \sum_{B=[i,j)} (U_j e_B-U_i a_B).                           \tag{3}
$$
This is concatenation, using the reference trajectories to write
the block offsets exactly. Gap terms are nonnegative. A block
endpoint contribution $U_i c_i$ satisfies
$$
 \frac{|U_i c_i|}{3^q y}
   = \frac{|c_i|}{x_i}
         \prod_{\substack{0\le t<i\\ x_t\ {\rm odd}}}
              (1+1/(3x_t))
   \le 2^{4p+1-L_p}\exp((1+\ln M)/3),
$$
since the positive states are distinct. There are at most $2d$
such contributions, so their total magnitude is less than $3^q y$.
In particular **every subsum containing the first term is nonzero**.
Without trimming, very small actual boundary states could spoil this
step.

Multiply (3) by $D$ and omit zero terms. At most $3d+2$ terms remain
on the right with exponents between zero and $M$ and first binary
exponent zero. Their coefficient log cost is at most
$$
          \log y+(3d+2)\log D +2R+4\sum_i p_i < 9M/10
$$
by (2) and failure of (1). Use the signed congruence in
[General §4](General.md) with margin $1/10$ and dimension bound
$3d+2$. This proves the claim.

## 3. Summing the windows

Use [Orbits §2](Orbits.md) unchanged with $j_0$ as given there
and replace the exceptional count by $O(d^9)$. Every nonexceptional
window requires more than $d$ pieces even at the old smaller
period cap $M/(10^6d^3)$. Thus, for a fixed positive escape and
$0<\delta<1$ fixed, any decomposition of the first $F$ bits into
pieces of periods at most $F^{1-\delta}$ requires
$\gg(\delta\log F)^{10/9}$ internal cuts, for all sufficiently
large $F$ depending on the launch and $\delta$. The same lower
bound holds for the number of disagreements at every shift
$p\le F^{1-\delta}$. In the finite estimate take
$d=\lfloor c(\delta\lfloor\log F\rfloor)^{1/9}\rfloor$.

On a primitive cycle of least shortcut period $P$, launch at its
minimum, take $F=P-1$ and use $\log y=O(\log P)$ from Orbits §3.
The same proof gives $\gg(\delta\log P)^{10/9}$ cyclic disagreements
for each $1\le p\le P^{1-\delta}$, for sufficiently large $P$.
The threshold for $j_0$ grows by at most $O(\log\log P)$, which
does not change the estimate. This also recovers the local-minimum
bound from the case $p=1$. No restriction is imposed on shifts
near a fixed positive fraction of $P$.
