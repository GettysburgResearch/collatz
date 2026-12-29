# Counting additive cubes of Collatz offsets

**Explore · PROPOSED, source-qualified.** We give a restriction on
integer trajectories and, with one further input, a lower bound
on the ratio of the largest to the smallest odd state of a large
cycle. The argument applies at any fixed number of iterations
to arbitrary bounded digit alphabets. In particular it permits two
digits to have the same residue modulo three.

Use binary logs throughout and set $\gamma=\log_2 3$. Let $x_i$
be consecutive odd states of ordinary Collatz on the positive
integers, so $2^{g_i}x_{i+1}=3x_i+1$ with $g_i\ge1$ and $x_{i+1}$
odd. For $M\to\infty$ take $k$ distinct successive odd states with
$$
 x_i\ge M,\qquad
 \#\{i:x_i>(81/16)M\}=o(k).
$$
We prove
$$
                   \limsup\frac{\log k}{\log M}<0.4985 .            \tag{1}
$$
Thus in every sequence of primitive positive cycles with odd
periods $k\to\infty$ and minima $M$, the **lower limit of the
fraction of odd states above $(81/16)M$ is positive**, using
$\mu(\log_2 3)=2$ as in §5. The count (1) uses only the classical
finite-place Subspace Theorem as an external arithmetic input.

The approach extends the recursive restriction of alphabets in
[PR 234, Fourfold §1][four]. Its short-window arithmetic test is
also used in [PR 233, Axes §2][axes]. There, a difference at one
date determines digits of differences in the past. Here that can
fail on the first step. We keep **integer differences at the
boundaries of growing blocks**. This costs a negligible number
of bits and recovers exact signed offsets throughout, one block
at a time. A new iteration of the counting argument leads to
additive cubes of increasing dimension. We include the proof.
The phase grouping in §4 continues the winding calculation of
[PR 229, Prefix Spread][prefix] past the fourfold range.

## 1. A general bound for families of integer paths

For a finite nonempty set $A$ in an additive group write
$$
 A[d]=\{a\in A:a-d\in A\},\qquad
 C_j(A)=\#\{(a,h_1,\ldots,h_j):
          a+\omega\cdot h\in A\text{ for all }\omega\in\{0,1\}^j\}.
$$
Directions can repeat or vanish. Thus $C_1(A)=|A|^2$ and
$\sum_d C_j(A[d])=C_{j+1}(A)$. We use $C_j$ first in the
integers and later in finite cyclic groups.

Start a sequence of functions with $P_0(A)=\log|A|$. From
$P=P_i$ define $P'=P_{i+1}$ by
$$
 \begin{aligned}
 P(A)&=\alpha\log|A|+\sum_{j\ge2}\beta_j\log C_j(A),
       &\tau&=\alpha/2+\sum_{j\ge2}\beta_j,\\
 2P'(A)&=(1-\tau)\log|A|+R(A),
       &R(A)&=(\alpha/2)\log C_2(A)+\sum_{j\ge2}\beta_j\log C_{j+1}(A).
 \end{aligned}                                                     \tag{2}
$$
Only finitely many terms occur at each stage. The coefficients
are nonnegative and $0<\tau<1$, since the sum of the new coefficients
is $1/2$. For every $A$ we have by Hölder
$$
                \sum_{d:A[d]\ne\varnothing} 2^{P(A[d])/\tau}
                                    \le 2^{R(A)/\tau}.              \tag{3}
$$
Use weights $\alpha/(2\tau)$ on $|A[d]|^2$ and $\beta_j/\tau$
on $C_j(A[d])$.

Fix $C>1$ and an integer $L>0$. A family on $I$ of $LN$ consecutive
departure dates, for a large integer $N$, consists of $m$ paths of
integers bounded in magnitude by $C3^N$, including the endpoint.
At each date all states across paths are distinct. The paths obey
$$
   2^{a_i} X_{i+1}=3 X_i+b_i,\qquad |b_i|\le C,
   \quad a_i\in\{1,2\},\quad
   \left|\sum_{i\in J} a_i-\gamma |J|\right|\le C                   \tag{4}
$$
for every interval $J\subseteq I$. The $a_i$ are common across
paths. Partition $I$ into consecutive blocks of length at most
$K=\lceil\sqrt N\rceil$ with $O(LN/K)$ blocks.
For each block $B$ prescribe an arbitrary finite nonempty set
$A_B$ of possible **integer offsets**
$$
   D_B(b)=\sum_{i\in B}3^{\#\{l\in B:l>i\}}
                             2^{\sum_{l\in B:l<i}a_l} b_i.
$$
Every actual offset must belong to this set. We can assume the
cardinalities are at most $2^{O_C(|B|)}$ by retaining only possible
offsets, since all costs are increasing. There is no assumption
that every choice can be used.

**Claim.** For any fixed $j$ and $\eta>0$, for all sufficiently
large fixed $L$,
$$
       \frac{\log m}{N}\le \frac1{LN}\sum_{B\subseteq I}P_j(A_B)
                                     +\eta+o(1) .                  \tag{5}
$$
Here the sum is over the blocks. All errors as $N\to\infty$ are
uniform in the family for fixed parameters and partition size
bound. Cutting a block at a window endpoint can be handled by
allowing every bounded digit there. All our costs on that block
are $O_{C,j}(K)$, which is negligible compared to $N$.

## 2. Arithmetic and counting proof

At $j=0$, the list of offsets covering any whole $N$-date interval
determines the final state modulo $3^N$ by (4). Here and below a
window may be expanded to the surrounding block endpoints.
There are $O_C(1)$ lifts, and states at that date are distinct.
Averaging the resulting log bounds over window starts gives (5)
with error $O_C(1/L)+o(1)$. Indeed each block is counted at most
$N+2K$ times among $(L-1)N+1$ windows.

Suppose (5) is known for $P$. Use a fixed $0<\epsilon<\tau/3$
and put
$$
    k_0=\lceil(1-\tau+\epsilon)N\rceil,\qquad
    n=\lceil(\tau+\epsilon)N\rceil .
$$
Take $L_0$ large enough for (5) at $P$, and now take $L$ much
larger than $L_0$. Use each date $t$ admitting the preceding
interval $I_t=[t-L_0N,t)$ and following interval $J_t=[t,t+k_0)$.
Cut blocks at these boundaries. Group paths by the offset list
on $J_t$. Every ordered pair within a group has difference at
date $t$ of the form
$$
       H=Qh,\qquad Q=2^{\sum_{i\in J_t}a_i}\asymp_C3^{k_0},
                           \qquad |h|\ll_C3^{N-k_0}.               \tag{6}
$$
Indeed $Q$ divides $3^{k_0} H$. Write $m_H$ for the number of
these pairs of difference $H$, over all groups.

### Recovering H in a short window

In any window of at least $n$ dates in $I_t$, the difference of
the two offsets over the whole window determines $H$ for all
sufficiently large $N$. To check this compare two pairs of
difference $H,H'$ with equal signed offsets there. At the right
endpoint of the window the difference between the two differences
is a multiple of $3^n$. Across the gap $G$ of $T$ dates from
there to $t$, equation (4) gives
$$
 V=2^{\sum_{i\in G}a_i} Q(h-h'),\qquad W=3^{T+n}w,\quad
 w\in\mathbb Z,\qquad |V-W|\ll_C(T+1)3^T .                         \tag{7}
$$
The error bound follows termwise in the gap, using (4).

If $h\ne h'$ along any unbounded sequence then $W/V\to1$,
but $V\ne W$ since $0<|h-h'|<3^n$. Use the
[finite-place Subspace Theorem][sub] with the forms $V,V-W$
at infinity and the two coordinates at 2 and at 3.
The product of their local absolute values is at most
$$
 |V|\,|V-W|\, 2^{-\sum_{i\in G} a_i}Q^{-1}3^{-T-n}
                \ll_C (T+1)3^{N-k_0-n}.
$$
This remains an upper bound after dividing by the common gcd
by the product formula. Since $T\le L_0 N$, the product is
exponentially small in $N$ while the height is at most exponential
for fixed $L_0$. Thus only finitely many rational lines can occur.
This contradicts the unequal ratios tending to one and proves
the recovery claim.

### Selecting boundary values

For each represented $H$ keep a largest class of pairs with the
same state differences at **all** block boundaries in $I_t$.
At any such boundary $T$ dates before $t$ the difference is
$$
          2^{\sum_{i\in G} a_i}3^{-T}H+O_C(T+1)
$$
by the same gap estimate. The number of choices per boundary is
$O_C(L_0N+1)$, so the total loss factor per $H$ is $2^{o(N)}$,
since $L_0$ is fixed and $K=\lceil\sqrt N\rceil$. In the retained
class each block has a fixed difference $d_B(H)$ of offsets by (4).
The first paths in these pairs are distinct since their values
at $t$ determine the second paths given $H$. Their offsets belong
to $A_B[d_B(H)]$, so the induction hypothesis gives
$$
 \log m_H\le \frac1{L_0}\sum_{B\subseteq I_t}
                     P(A_B[d_B(H)])+(\eta+o(1))N .                 \tag{8}
$$

Choose uniformly a window of $n$ consecutive dates inside $I_t$
and expand it to the surrounding block boundaries, giving $J$.
Each interior block, away from margins of $n+K$ dates, is included
with probability at least $\tau/L_0$. The omitted margins in
(8) cost $O_{C,j}(N/L_0)$ by bounded cost per unit length.
Consequently the block sum with its prefactor in (8) is at most
$$
   \mathbb E_J\sum_{B\subseteq J} P(A_B[d_B(H)])/\tau
                         +O_{C,j}(N/L_0).
$$
For fixed $J$ the list $(d_B(H))_{B\subseteq J}$ determines
the whole signed offset in the window and hence $H$ by (7).
By (3),
$$
 \sum_H \prod_{B\subseteq J} 2^{P(A_B[d_B(H)])/\tau}
                    \le \prod_{B\subseteq J}2^{R(A_B)/\tau}.
$$
Take the geometric mean over $J$, using Hölder to bound the sum
of the geometric means by the geometric mean of the sums.
Each block occurs in at most $n+2K$ windows. We obtain
$$
 \log\sum_H m_H\le \frac1{L_0}\sum_{B\subseteq I_t}R(A_B)
        +N\left(\eta+O_{C,j}(\epsilon+1/L_0)+o(1)\right).
$$

Finally $m^2\le(\prod_{B\subseteq J_t}|A_B|)\sum_H m_H$
by Cauchy. Take logs and average over $t$. Each block occurs
at most $k_0+2K$ times in the future and $L_0N+2K$ times in
the past. The cost of cutting blocks at the window edges is
$O_{C,j}(K)$ per date $t$. This gives
$$
 \frac{2\log m}N\le \frac1{LN}\sum_{B\subseteq I}
       ((1-\tau)\log|A_B|+R(A_B))
      +\eta+O_{C,j}(\epsilon+1/L_0+L_0/L)+o(1).
$$
Choose $\eta,\epsilon$ small, then $L_0$ large and then all
large fixed $L$. This proves (5) for $P'$.

## 3. Small groups inside the growing blocks

For a group of dates with common exponent total $b$, let $Z$ be
its allowed integer offsets, distinct modulo $2^b$. To bound
the costs in (5), we can use
$$
  |A_B|\le\prod_{\text{groups}} |Z|,\qquad
  C_j(A_B)\le\prod_{\text{groups}} C_j(Z\bmod 2^b) .                \tag{9}
$$
Here each $B$ is partitioned into such groups. Take $A_B$ to
consist of the actual offsets or a subset of the offsets formed
by the indicated products. The bounds also work for an arbitrary
number of frozen singleton dates, with one allowed digit per date.

To prove (9), an array of $2^j$ vertex values is an additive
cube exactly when each square face has alternating sum zero.
Choose a representation in group offsets for each full block
offset. Process groups from earliest to latest. At one group,
subtract the earlier contributions in every face equation and
divide through by the accumulated power of two. On reduction
modulo $2^b$, later contributions vanish and the coefficient of
this group is a unit. Thus all alternating face sums are prescribed
modulo $2^b$. If consistent, the arrays of residues with these
sums form a translate of the additive cubes. The number of these
arrays with entries from $Z\bmod2^b$ is at most the count for
the untranslated system.

Here is the inequality used in this last step. In a finite
abelian group average a product of functions $f_\omega(x+\omega
\cdot h)$ over all $x,h_1,\ldots,h_j$. Split by the last
coordinate and average over $h_j$. Conditioned on the remaining
directions this is a product of two averages over the base point,
one for each half. Cauchy bounds it by the geometric mean of
the same expressions with each half copied onto the other.
Continue through all directions to bound the initial expression
for nonnegative functions by the geometric mean of those with
one common function on every vertex. With translates of the
indicator of the residue set, all those final counts agree.
Distinctness within each group modulo $2^b$ now proves (9).

## 4. An application through $81/16$ times the odd minimum

Set
$$
    u=2-\gamma,\qquad d=2\gamma-3,\qquad a=u-2d.
$$
Thus $0<a<d<u$, $d=1-2u$ and
$81/16=2^{2+2d}$. Write
$$
 y_i=\log(x_i/M)=h_i+\theta_i,\qquad h_i=\lfloor y_i\rfloor,
 \qquad
 \epsilon_i=\log(1+1/(3x_i)).
$$
Then
$$
 \begin{aligned}
 a_i&=\lfloor\theta_i+\gamma+\epsilon_i\rfloor,&
 \theta_{i+1}&=\theta_i+\gamma+\epsilon_i-a_i,\\
 g_i&=a_i+h_i-h_{i+1},&
 h_{i+1}&\le h_i+a_i-1 .
 \end{aligned}                                                      \tag{10}
$$
The values $Y_i=2^{2-h_i}x_i$ lie in $[4M,8M)$ and satisfy
$2^{a_i}Y_{i+1}=3Y_i+2^{2-h_i}$. They can be dyadic rationals
on high dates, which we handle below.

Take $N=\lceil\log_3 M\rceil$, and $L$ any sufficiently large
fixed integer. When proving (1) we can suppose $k/N\to\infty$
along a violating sequence. For a proportion tending to one
of the length-$LN$ windows with endpoint included, both endpoints
are low (at most $(81/16)M$) and there are $o(N)$ high dates,
uniformly on those windows. This follows by averaging and
discarding windows above the square root of the exceptional
fraction, with the case of zero exceptions immediate.

Partition the starting phases into $N$ equal intervals.
Within each interval the phases follow a common reference
rotation by $1-u$ from the left endpoint to within
$1/N+O(LN/M)$ in circle distance by (10). Its exponents are 1
on $[0,u)$ and 2 elsewhere. At low dates possible heights are
0 or 1, with 2 allowed also for phases through $2d$. Record
the true exponents, the locations of high dates and the heights
there. This data and the initial phase interval cost $o(N)$
bits in all. Indeed the reference phases within shrinking
distance of the cuts $0,u,2d$ account for $o(N)$ dates
uniformly by irrational rotation, first using fixed small
neighborhoods. All other exponents agree with the reference.
A run of $l$ high dates begins at height at most 3 and thereafter
height increases by at most one in a step. Thus the increments
subtracted from one are nonnegative and have total at most
$l+3$, giving $2^{O(l)}$ choices per run. The positions cost
$o(N)$ bits by a binomial bound.

The reference rotation splits into groups starting at phase
$u+z$ with $0\le z<d$. Each has exponent word
$$
                 2(12)^r,\qquad
             r=3\ \text{if }z<a,\quad r=2\ \text{otherwise}.
$$
Indeed the successive pair starts have phases $z,z+d,\ldots$
while below $u$, each followed by a phase at least $1-u$.
The next group begins at the first phase $z+rd\ge u$,
which is below $u+d$. This covers the rotation up to bounded
end fragments, since the pairs starting below $u$ are
disjoint and all remaining dates have phase in $[u,u+d)$.
The group frequencies per date tend uniformly to $a$ for
$r=3$ and $d-a$ for $r=2$.

Freeze all heights on groups meeting a high date, an ambiguous
cut or an end fragment. This costs another $o(N)$ bits.
Keep one common class of windows of size $m\ge k2^{-o(N)}$.
Subtract the $Y_i$ of a reference window from the $Y_i$ in each
window. The resulting differences $X_i$ satisfy (4), with
bounded integral digits since all high dates are frozen.
They are integers at the final low endpoint and therefore
throughout by backward iteration, since they are dyadic and
three times a dyadic can be integral only when it is integral.
The states are distinct at each date because the odd part of
the original $Y_i$ identifies $x_i$. The discrepancy in (4)
is bounded by (10) and $LN/M=o(1)$. Absolute bounds such as
$C=20$ suffice.

Form the blocks of §1 by taking consecutive groups up to the
cap $K$. For an unfrozen group use all height choices allowed
by the inequalities in (10) within it. Height 2 is allowed
just at the first two pair starts. Explicitly the respective
lists of height maxima are
$$
               (1,2,1,2,1),\qquad (1,2,1,2,1,1,1).
$$
The digit at each date is $4/2^{h_i}$ up to the common
translation from the reference. The group offsets are distinct
modulo the corresponding power of two. This and the following
cube counts are small finite computations in the indicated cyclic
groups. A common translation does not change any count.

| $r$ | modulus | size | $C_2$ | $C_3$ | $C_4$ | $C_5$ | $C_6$ |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 2 | 256 | 30 | 8316 | 35140 | 110992 | 310392 | 828204 |
| 3 | 2048 | 90 | 119222 | 649836 | 2359134 | 6932820 | 18160230 |

Take the logs of the six count columns beginning with size
and their dot product $p_r$ with
$$
                   (341,85,42,20,8,16)/1024,
$$
the coefficients of $P_5$ in (2). By (9) we can sum the costs
over groups. Use (5), then let its tolerance go to zero, using
the stated frequencies for each fixed $L$. This gives
$$
       \limsup\frac{\log k}{\log M}
        \le\frac{(d-a)p_2+a p_3}{\gamma}<0.4985.
$$
The final inequality and table are checked by
[check_cubes.py](check_cubes.py), using integer powers for log
bounds and the subset recursion above for all cube counts. Run
the script with Python 3. It does not verify the asymptotic
arguments or external inputs.

## 5. Cycles and scope

For the cycle application use the irrationality exponent two
for $\gamma$, from the real curve-period result described in
[OpenAI Math 382][periods] and applied to prime logarithms in
[Huang][huang]. Indeed $\log_e 2$ and $\log_e 3$ are integrals
of $dz/z$ on the punctured line between algebraic endpoints.
Their ratio is irrational by unique factorization. We have not
replayed the cited external formalizations.

If $k$ is the least odd period and $M$ the odd minimum, then
$$
      0<\frac{\sum_i g_i}k-\gamma
               =\frac1k\sum_i\epsilon_i\ll 1/M.
$$
The exponent bound gives $M\le k^{2+o(1)}$ and the minima tend
to infinity by disjointness. Thus a subsequence with vanishing
fraction of high dates contradicts (1).

The result leaves cycles with frequent higher excursions open.
The general counting theorem applies to any other fixed strip
once its group costs are bounded. The proof has not shown that
these costs stay low enough as the strip widens. It gives no
bound on an escaping orbit at unbounded heights.

[four]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/cycles/Fourfold.md
[axes]: https://github.com/GettysburgResearch/collatz/blob/140a68d0e19838b859b0b738e0a7c66906487181/research/coordinates-20261212/returns/AXES.md
[prefix]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/descent/PREFIX_SPREAD.md
[sub]: https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf
[periods]: https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/docs/382.md
[huang]: https://arxiv.org/abs/2612.29229
