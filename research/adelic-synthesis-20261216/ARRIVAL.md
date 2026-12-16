# What one prime divisor forces at its arrival date

**PROPOSED elementary lemma.** The divisibility information in [Floor](FLOOR.md) has a direct local effect on the *same shortcut cube*. A large halving count on arrival forces a full slice-rank subarray at every prime of the arriving odd state.

Suppose a shortcut orbit reaches an odd value $z_t=x_i$ after $a_i^-=a$ shortcut steps from the preceding odd value, with $2^a x_i=3x_{i-1}+1$. For any $p>3$ dividing $x_i$,
$$
    z_{t-a+1},\ldots,z_t\equiv0\pmod p,\qquad
    z_{t+1}\equiv 1/2\pmod p .
$$
The a values are $2^{a-1}x_i,\ldots,x_i$. Furthermore the odd predecessor is $-1/3\bmod p$. These identities hold at every precision $p^b\mid x_i$.

Fix $2\le l\le a+1$. Use the table $A_{ijk}=z_{i+j+k}$ on a cube of side n. Choose three starting indices in $[0,n-l]$ summing to $s=t+1-(l-1)$. Whenever such a choice exists, the consecutive l-cube there has **slice rank exactly l** over every field of characteristic p. Indeed its entries vanish for $i+j+k<l-1$ in translated indices and are all $1/2$ on the plane of equality. If there were fewer than l slices, write their numbers by singled-out leg as $r_1,r_2,r_3$. In the three annihilators take echelon bases with greatest-index pivots. The pivot sets omit at most $r_1,r_2,r_3$ indices. In the third set take its smallest pivot $c\le r_3$. Of the $l-c$ pairs summing to $l-1-c$, at most $r_1+r_2$ are forbidden on the first two legs. Choose an allowed pair. The three vectors annihilate all slices, but just their pivot triple can contribute and it contributes a nonzero scalar. This proves the lower bound. Slicing on one leg gives the upper bound.

## An error bound from multiple arrivals

For a fixed p choose a list of arrivals at distinct dates satisfying $a\ge l-1$, each with $p\mid x_i$. Suppose $l\le n/4$ and all their starting sums s lie in $[n/4,n/2]$. Write M for the count. Every rank less than l fit modulo p must have at least
$$
                  \frac{M n^2}{32 l^3}
$$
failed cells. For each s there are $\binom{s+2}{2}\ge n^2/32$ translated cubes because $s\le n-l$. Every such cube contains a failed cell. Each failed cell lies in at most $l^3$ of the cubes across all dates, since its three local coordinates determine the starting triple and hence the arrival. This proof also works for prime-power and rational fits of [Budget §1](BUDGET.md) by restricting to a successful box and reducing modulo p. At earlier dates one may instead use the exact count $\binom{s+2}{2}$ for $0\le s\le n-l$.

As a minimal example the shortcut trajectory starting at 7 begins with $7,11,17,26$. The prime 11 divides the second state. The side-two cube already has the maximum slice rank two modulo 11. Its two-by-two face beginning at 7 has determinant $7\cdot17-11^2=-2$.

This transfers an individual prime factor to a rank **lower** bound. It does not give low rank on the full table. In particular the short arrival argument cannot substitute for the missing upper construction in [Profile](PROFILE.md).
