# Quantitative loss of the landing in a randomly shifted angle

**Explore · PROPOSED · source-qualified.** We apply
[Angular (A2)](Angular.md) on the canonical odd integer section of
[PR 239, Angle §1][angle]. This gives rates in the wide-window
regime of [Triadic (4)][triadic] and [Drift §4][drift].
The small-window recovery and the Brownian transition come from
PR 239. The point of the calculation here is to track dependence
on the **entire** label and allow displacements chosen from it.

## 1. The shifted section

Let $D=3^n$, $n\ge2$. Sample a positive odd integer p prime to
three with mass $3f(p/D)/D$, using the stationary real density f
of [Triadic §2][triadic]. Put
$$
       Y=A_n(p),\qquad A=2^{-t}p\bmod D,\qquad t=L_n(p/D),
$$
with the notation of [Band](Band.md) and $L_n$ the time of n
next-odd steps. Write u for uniform probability on the ternary
unit group $U_n$. We use the following inputs of Triadic and
[Mesh jumps §1][mesh], with their dependencies.
* $Y$ has law $\pi_*$ independent of n, with
  $\pi_*(y)\le 3f(y)\ll(1+y)^{-2}$.
* $\mathbb E|t-2n|\ll\sqrt n$.
* Replacing p by $[p]_n$ gives the same final integer except
  with probability $O(n^{-1/2})$. The restriction to units
  costs at most a factor of $3/2$ in the unrestricted estimate.

Let s be independent uniform on $0,\ldots,H-1$, and set
$$
          e(n,H)=\sqrt n/H+(1+\log n)^{-1/50}.
$$
For **any** choice of units $c_y\in U_n$,
$$
 \boxed{\ \|\mathcal L(c_Y 2^s A,Y)-u\otimes\pi_*\|_{\rm TV}
                                 \ll e(n,H)^{1/3}.\ }             \tag{R1}
$$
In particular the estimate on the sum of individual errors
persists if each label chooses a different starting time or a
different direction on the same length interval. This follows
by separate permutations on each row, so we prove it with
$c_y=1$. The exponent of the logarithm is small. For bounded
n a full revolution also gives exact uniformity.

## 2. Replacing the initial density

Changing t to $2n$ costs $O(\sqrt n/H)$ in total variation,
by comparing the two intervals conditional on p. Discard the
resulting global rotation. By the preceding estimates replace
Y by $Y_0(z)=A_n([z]_n)$ at $z=p\bmod D$.

The density of z relative to u is
$$
        g(z)=2\sum_{j>0\ {\rm odd},\ j\equiv z\bmod D} f(j/D).
$$
By [PR 237, Mismatch (2)][mismatch] it has the form
$$
    g(z)=1+2(\theta(2z)-\theta(z)),\qquad
    \theta(z)=\Theta(-[2^{-1}z]_n/D)
$$
for a bounded periodic function $\Theta$. Indeed the sum is
the odd periodization at $-[2^{-1}z]_n/D$, since D is odd
and f vanishes on the nonpositive axis.

For z uniform, $Y_0(2z)=Y_0(z)$ except with probability
$O(n^{-1/2})$. Before reduction this is equality by stripping
initial twos. When reduction is needed the two inputs differ
by one on the rational grid. Use the counted binary agreement
bound of [Mesh jumps §1][mesh] on the numerators $2[z]_n-D$.
These are distinct in $[1,D]$, and a full block of $2^n$
consecutive numerators sees all binary classes. Bounding the
partial block by a complete one proves the claim.

Consequently the measure with vector density
$(g-1)\delta_{Y_0}$ differs in sum norm by $O(n^{-1/2})$ from
twice the difference of $(\theta\delta_{Y_0})(2z)$ and
$(\theta\delta_{Y_0})(z)$. The latter telescopes under the H
rotations at cost $O(1/H)$. We can therefore take z uniform
and also conclude that the law $\rho$ of $Y_0$ under u differs
from $\pi_*$ by $O(n^{-1/2})$ in total variation, by taking the
label marginal before the clock replacement or just integrating
this difference.

## 3. Passing to all labels

Write $q_y(a)=H^{-1}\sum_{0\le s<H}1_{Y_0(2^{-s}a)=y}$.
Take b to be independent fair signs on the labels in (A2)
and average the bound. Orthogonality gives
$$
              \sum_y\|q_y-\rho(y)\|_2^2\ll e(n,H).
$$
Thus for $y\le B$ the sum of the first norms is
$O(\sqrt{B e(n,H)})$ by Cauchy–Schwarz. The tail costs at most
$2\rho(y>B)\ll 1/B+n^{-1/2}$. Take $B$ of order $e(n,H)^{-1/3}$
when $e(n,H)\le1$. This proves (R1).

## 4. Different lengths and the clock defect

Let $p_y$ be the density of $(A,Y=y)$ relative to u in the first
coordinate, so $\int p_y=\pi_*(y)$. Use $R g(a)=g(a/2)$.
For integers $b_y$ with $|b_y|\le 2N+\log_2 y$, take any intervals
$I_y$ of $|b_y|$ consecutive integers and any signs $\sigma_y$.
Then
$$
 \left\|\sum_y\left|\frac{\sigma_y}N
       \sum_{s\in I_y} R^s(p_y-\pi_*(y))\right|\right\|_1
                   \ll e(n,N)^{1/3}.                              \tag{R2}
$$
To see this, discard positions past $2N$ in each interval at
cost $O(1/N)$ by the log moment. Split each remaining length
in binary. At length H, at most one block per label occurs.
By (R1) all their contributions cost $O(H e(n,H)^{1/3}/N)$.
Sum over powers of two through $2N$ by the geometric series.
This argument even permits intervals starting at different
points for different y.

For the clock defect take $b_y=2N-L_N(y)$, $I_y$ the integer
interval between zero and $b_y$, including the lesser endpoint
and excluding the greater. Take $\sigma_y$ the sign of $b_y$.
The signed sum before the inner absolute values is exactly
$G_{N,n}$ of [Drift (5)][drift]. For $N\ge\sqrt n$, (8) there
bounds the fourth norm of the contributions with shifts
$|s|\le 2N$ by a constant, by positivity. Outside this range a
contributing label satisfies $y\ge 2^{|s|}$, since
$-\log_2 y\le b_y\le N$. By the bound on $\|p_n^D\|_2$
in Drift §2 the tail thus costs $O(n^{1/4}2^{-N/2}/N)$ in
second norm. Interpolate the first and fourth norms on the
truncation. We obtain
$$
          \boxed{\quad \|G_{N,n}\|_2\ll e(n,N)^{1/9} .\quad}      \tag{R3}
$$
Likewise taking $b_y=L_N(y)$ and $I_y=[1,L_N(y)]$ with **negative**
shifts and normalization $1/(2N)$ gives the centered quantities
in Triadic (4). Indeed for each x in its (2), the unit angle is
$2^{-L_n(x)}3^n x$ and the observed a is that angle divided by
$2^s$ at $s=t-L_n(x)$. The fourth norm of their absolute sum on
$|s|\le 2N$ is bounded by the same argument. In the remaining
tail use $y\ge 2^{|s|-2N}$, so its second norm is
$O(n^{1/4}/N)$, absorbed in the rate. This gives the same
second-norm rate for (4) with all labels retained.

The mean $m_N=\sum_y\pi_*(y)(2N-L_N(y))/N$ is subtracted in
$G_{N,n}$. A rate for the centered quantity in this range does
not transfer to its mean or across the transition $n\asymp N^2$.
For example the proof of (R2) would also work with $b_y=N$
for every y.

[angle]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/flow/ANGLE.md
[triadic]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/TRIADIC.md
[drift]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/flow/DRIFT.md
[mesh]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/pointwise/Pointwise63MeshJumps.md
[mismatch]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/kernel/MISMATCH.md
