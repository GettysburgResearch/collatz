# Ordinary first visits at exact clocks near the top of the inverse interval

**Explore · PROPOSED, source-qualified.** Combine
[OptimalSupply §1](../exceptions/OptimalSupply.md) with
[ExactAdjustment §1](../eliminate/ExactAdjustment.md). The
analytic and external dependencies of OptimalSupply are inherited,
in particular [Blocks](../exceptions/Blocks.md) and the
[return rule](../exceptions/Returns.md). This argument uses no relaxed moves.

## 1. A uniform lower bound

The ordinary shortcut is $T(2v)=v,\ T(2v+1)=3v+2$. One shortcut
costs one division, with one additional raw operation at each
odd departure. Throughout,
$$
 H(a)=a\log a-(a-1)\log(a-1),\quad H(a_*)=\log3,\quad
 \gamma=\log_2 3<a_*=1.64179412077\ldots .
$$
Unsubscripted logarithms are natural.

**Proposition.** Fix $a>a_*$ and $\varepsilon>0$. There exist
$C_0,\eta>0$ such that for every sufficiently large integer $n$,
for **all** integers
$$
          r\ge0,\qquad t\ge r+an,\qquad 1\le M\le\eta n^{1/\gamma},
$$
every residue $s\bmod M$ and every positive $y$ prime to three,
there are at least
$$
                \exp(n(H(a)-\log3-\varepsilon))                  \tag{1}
$$
distinct positive $w\equiv s\bmod M$ with the following properties.

* The **first** visit to $y$ takes exactly $t$ ordinary shortcuts,
  exactly $n$ of them odd. Its unshortened first visit takes $t+n$
  raw operations. The target may be even.
* Writing $Q=2^t/3^n$, the launch satisfies
  $$
             2^{-r-C_0}\le y-w/Q\le2^{-r}.                       \tag{2}
  $$

The threshold in $n$ is ineffective. In particular $r$ can be
arbitrarily large with $n$ fixed beyond this threshold. The
thickness scale in (2) then decays exponentially **relative** to
$Q$, while the absolute scale $2^{-r}Q$ still grows exponentially
in $n$. The endpoints selected for different $y$ can differ.

## 2. Schedules

List the positions of the odd departures in **reverse** order
of the shortcuts, counting from one,
$1\le S_1<\cdots<S_n\le t$. Set $S_0=0$. Inverting
$g_j=S_j-S_{j-1}$ shortcuts applies $g_j-1$ doublings and one
inverse odd shortcut, giving $I_{g_j}(u)=(2^{g_j}u-1)/3$.
There are $t-S_n$ remaining doublings. Thus
$$
       w=Q(y-F),\qquad F=\sum_{j=1}^n 3^{j-1}2^{-S_j}.           \tag{3}
$$
For a fixed schedule, integrality requires exactly one class of
$y\bmod3^n$, automatically prime to three when $n\ge1$.
It suffices as well. Divisibility of the final numerator by
$3^n$ implies divisibility at each inverse odd step by reducing
modulo successive powers of three, as two is a unit. Each
integral inverse odd step is odd and positive from a positive
input. Subsequent odd inversions force unit status at every
earlier odd inversion. At fixed $t,y$ distinct schedules give
distinct $w$ by forward determinism.

## 3. Construction

Choose small $\delta>0$ so that $a-3\delta>a_*$ and
$H(a-2\delta)-\delta>H(a)-\varepsilon/2$. Decrease $\delta$
further if needed for a strictly positive rate. By OptimalSupply
choose a fixed $L$ so that from every ternary unit and at every
length $l\ge L$ there are at least
$$
             \exp(l(H(a-2\delta)-\log3-\delta))
$$
legal inverse gap words of total between $(a-3\delta)l$ and
$(a-\delta)l$, ending in units.

Reserve one first gap and $J=J(M,s)$ final odd inversions
from ExactAdjustment. In the middle put $N=n-1-J$ letters,
where $J=O(\log^3(2M))=o(n)$ uniformly. Partition $N$ into
blocks of length $L$ and a last block of length in $[L,2L)$.
Use the preceding supply in each block from the current state.
If $S'_i$ counts total gaps within the middle through letter $i$,
then
$$
       S'_i\ge(a-3\delta)(i-2L),\qquad
       \sum_{i=1}^N 3^{i-1}2^{-S'_i}\le K
$$
for a fixed $K$, by the geometric series since $a-3\delta>\gamma$.

Take the first gap $g$ in $[r+D,r+D+5]$ for a fixed large
integer $D$ with $2^D>2+3K$. Each such interval has two
choices giving an odd unit $z_1=I_g(y)$, by the order of two
modulo nine. Choose one outside the ordinary forward orbit
of $y$. Indeed any candidate on that orbit makes $y$ periodic
and must be the last odd departure before $y$ in its cycle,
since the intervening shortcut states are even. This determines
at most one candidate. Equivalently one can exclude the raw
forward orbit, since every odd state of the raw orbit is also a
shortcut state. The last segment from $z_1$ visits $y$ for the
first time at its end, with intervening raw states strictly
larger than $y$. No earlier visit is possible on any trajectory
coming through $z_1$, even on the raw clock.

Execute the middle from $z_1$ to an odd unit $z$. The remaining
budget $S=t-g-S'_N$ is at least $\delta n-D-5$, hence at least
$C M^\gamma$ by taking $\eta$ sufficiently small. Apply
ExactAdjustment to $z$ at this exact $S$. Its schedule with $J$
odd inversions contributes at most
$\sum_{j=1}^J3^{j-1}2^{-j}<(3/2)^J$ in its own normalization.
Consequently (3) gives
$$
   2^{-g}\le F\le
   2^{-g}\left(1+3K+3\cdot3^N 2^{-S'_N}(3/2)^J\right).
$$
The final term in parentheses tends to zero uniformly, so (2)
holds with $C_0=D+5$. The different middles give distinct
schedules since the first $1+N$ positions recover the middle
word. Multiplying the block counts proves (1).

## 4. Sharpness across targets

For the upper estimate discard the lower cut in (2), the
residue and the first-visit condition. Since $F\ge2^{-S_1}$,
a necessary condition is $S_1\ge r$. Hence there are at most
$\binom{t-r+1}{n}$ possible schedules, taking the binomial as
zero when the nonnegative upper argument is too small. On the
ternary integers with probability Haar measure the expected
count of integral schedules is at most
$$
                     3^{-n}\binom{t-r+1}{n}.                    \tag{4}
$$
On any interval of at least $3^n$ consecutive positive targets,
the mean is at most twice (4), by counting one residue per
schedule. Restricting to units changes these bounds by only a
constant factor.

* If $t-r=\lceil an\rceil$, $a>a_*$, (1) and (4) give matching
  exponential rates $H(a)-\log3$ for almost all targets.
  More precisely the proportion of unit targets exceeding this
  rate by any fixed positive amount is exponentially small,
  uniformly over the indicated integer intervals. For Haar
  units use integrality of schedules in place of positive
  first visits. The lower bound for (2) transfers by taking a
  positive representative modulo $3^n$. The upper bound follows
  almost surely by Markov and Borel–Cantelli for any prescribed
  sequence $r=r_n$. Here (2) means the real inequality for $F$.
* If $t-r=a_*n+O(1)$, Stirling bounds (4) by $O(n^{-1/2})$.
  Even one such schedule is then exceptional. Below
  $(a_*-\delta)n$ the proportion is exponentially small for
  each fixed $\delta>0$.

This gives no matching upper bound at $y=1$, which is a
specific target, or at a sequence of targets chosen adversarially.

## 5. Placement in a size interval

In [Coefficient §1](../exceptions/Coefficient.md) the octave
conclusion holds also for even positive unit targets and all
$M\le c_0(\log X)^{1/\gamma}$, with a sufficiently small fixed
$c_0>0$ depending on the strict margins there. Moreover $n,t$
can be fixed for the entire octave construction, independently
of $y,M,s$.

Indeed, fix $a>a_*$ and write $g(a)=a\log2-\log3$.
Select integers $n=(\log X)/g(a)+O(1)$ and $t=an+O(1)$ with
$$
          \log_2 X+1/4\le t-n\gamma\le \log_2 X+3/4 .
$$
This is possible because $\gamma$ is irrational and a fixed
finite segment of its rotation is a $1/8$-net on the circle.
Apply §1 at any fixed $a'\in(a_*,a)$ sufficiently close to
$a$, with $r=4$. Then
$Xy\le Q(y-1/16)\le w<Qy<2Xy$. The ratios
$t/\log(w/y)$ and $(t+n)/\log(w/y)$ tend uniformly to
$a/g(a)$ and $(a+1)/g(a)$. Taking $a'$ close and
$\varepsilon$ small yields each count exponent strictly below
$(H(a)-\log3)/g(a)$ in $X$. This proves the stated strengthening.

The proof selects inverse starts. Convergence or descent for
every prescribed positive forward start remains open.

## 6. Bounded checks

Run `python3 -B check_exact.py` in this directory. The replay checks
16,369 schedules and 32,738 positive lifts, 910 band counts,
88,035 first visits on both clocks (including even targets)
and 5,000 rotation placements. These are consistency checks.
No finite part of that script proves the uniform lower bound.

## 7. Improved congruence range

[ShortAdjustment](../eliminate/ShortAdjustment.md) leaves
$J=O(\log^3(2M))$ and suffices for the proof in §3 whenever
$M\le c n/\log^3(2n)$ for small fixed $c>0$. Indeed the remaining
budget is then at least the improved threshold. The normalization
bound in §3 did not require a special size guarantee on the
adjustment. The schedule identity alone bounds its contribution.
Accordingly §5 permits $M\le c'\log X/(\log\log X)^3$ as well.

The further improvement in [Orders](../eliminate/Orders.md)
permits every fixed $\kappa<2(1+\gamma)/(3\gamma)$, about
$1.08728$, for $M\le n^\kappa$ in §1 and
$M\le(\log X)^\kappa$ in §5. Choose $\beta$ in Orders with
$\beta\kappa<1$. Then the adjustment costs $o(n)$ shortcuts
and $O(\log^3(2n))$ odd departures. The rest of the proof
is unchanged. The earlier ranges are retained to show the
lighter hypotheses sufficient for each conclusion.

The split in [Mixed](Mixed.md) and the randomized offsets of
[Offsets](Offsets.md) raise this to every fixed $\kappa<3/2$,
using exactly the same substitution with $2/3<\beta<1/\kappa$
for positive $\kappa$. The offset choices can be fixed in the
adjustment before the target and shortcut clock are given.
