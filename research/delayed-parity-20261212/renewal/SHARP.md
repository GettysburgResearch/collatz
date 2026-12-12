# Sharp maximum and moment growth for strict displacement laws

**PROPOSED written result.** We use the notation of [TAILS](TAILS.md),
with slope $11/20\le\beta<\log_3 2$, positive target z coprime
to three, and $\mu=\Lambda_z$ the limiting law of the
unnormalized displacement. Write $L=\log(2/\delta)$ and
$I_\delta(b)=[b-\delta,b+\delta]$. Uniformly in these z,
as $\delta$ tends to zero,
$$
 \boxed{\displaystyle
       \sup_b\mu(I_\delta(b))\asymp\delta L,\qquad
       \left\|b\mapsto\mu(I_\delta(b))\right\|_{L^p(\mu)}
          \asymp\delta\sqrt{L\min(p,L)}
                    \quad(1\le p<\infty).}                        \tag{1}
$$
The constants are independent of p. For a more precise statement,
for $1\le A\le c_0\sqrt L$ the lower tail bound
$$
        \mu\{b:\mu(I_\delta(b))\ge A\delta\sqrt L\}
                      \ge c_1 e^{-C_1 A^2}                       \tag{2}
$$
matches the exponential order of [TAILS (4)](TAILS.md).

Both (1) and (2) continue to hold for $\mu=\sqrt n B_{n,k}^z$,
provided $n\ge C_0 L^2$, $|k-n/2|\le\sqrt n$. Thus a single
date and a single grade suffice. The comparison constants
and $C_0$ may depend on $\beta$. The requirement on n here
keeps even a linear shift of the shorter grade inside the
central range on the remaining word.

We use [MERGERS](MERGERS.md) with its fixed-translation input,
[TAILS](TAILS.md) with [TAO](../harmonic/TAO.md), and
[PR 225, local progression laws (1)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md)
with exponent 4 and the stated inputs there. As in
[FOURIER §1](FOURIER.md), this last law compares uniform
integers on an interval of length N to those in any one
class modulo an odd $q\le N^{c_4}$. The joint law of state
and grade at date $\lfloor(\log_2 N)/4\rfloor$ has total
variation error $O((\log N)^{-4})$.

## 1. Lower estimates and concatenations

Write $a_t^z(h)=\|B_{t,h}^z\|$, and
$A(z)=\|\Lambda_z\|$. Uniformly on units,
$$
      A(z)\gg1,\qquad
      a_t^z(h)\gg_M t^{-1/2}
          \quad(|h-t/2|\le M\sqrt t,\ t\ge t_0(M))                \tag{3}
$$
for any fixed M. For $\beta=11/20$ this is [TAO §4](../harmonic/TAO.md)
and the elementary local binomial convolution. To recall the latter,
the signed errors in the unweighted normalized recurrence have
row mass in absolute value $O_N((1+t)^{-N})$ there, including
the deletion at low scores. At central grades the binomial kernel
from each fixed injected term, multiplied by $\sqrt t$, differs by
$o(1)$ from the same kernel from time zero, uniformly in the
indicated h. This follows from Stirling's formula. Terms from
dates between K and $t/2$ have total scaled cost $O(1/K)$ by
the binomial maximum, and later terms have cost $o(1)$.
The signed sum of all coefficients is the limiting mass.
This proves (3) by the central binomial lower bound. Increasing
$\beta$ includes every one of these strict cells, proving (3)
for the stated range.

Every strict segment from x to z of date t and grade h
has scale $R=R(t,h)$ and displacement $b_x=z-x/R$.
Prepending any strict segment ending at x gives a strict
segment at z since both total scores are positive on
nonempty segments. Its displacement is
$$
                 b_x+b'/R,\qquad 0\le b'\le C_\beta,             \tag{4}
$$
where $b'$ is that of the prepended piece. The mass
normalizations multiply. In the limiting measure this
contributes at least $c/R$ in $[b_x,b_x+C_\beta/R]$ for unit x.
More precisely use the whole strict row at x of date $n-t$
and then take $n\to\infty$ at the fixed segment. For the
lower bound on a closed set use weak convergence.
For the finite $\sqrt n B_{n,k}^z$ the same lower bound
holds when $t\le C L$ with fixed C, by using grade $k-h$
at the earlier row, with (3) and $n\ge C_0 L^2$ for
sufficiently large $C_0$.

At one fixed date t, distinct choices of x use disjoint
parts of each of these longer rows. We will also sum over
segments with $Y\le R<3Y$ at different dates. Their
concatenated counts have bounded multiplicity. Indeed for
any one counted start in the longer row, the cuts of the
prepended strict pieces are all strict record dates in its
path. If two such dates differ by r the scores increase
strictly, so the prefix log scales
$\gamma j+(\log3)D_j$ differ by at least $\gamma r$.
Since the suffix log scales are in an interval of length
$\log3$, the multiplicity is at most $1+(\log3)/\gamma$.
At the limit apply this bound before passing to the closed
union of all the indicated intervals at the fixed Y.

## 2. Supplying each low residue with strict arrivals

Take $Y\to\infty$, $m=\lfloor a\log Y\rfloor$ with a a
sufficiently small positive constant depending only on $\beta$.
For **every** residue $r\bmod 2^m$, we claim there are
$\gg Y/2^m$ triples $(x,t,h)$ with
$$
 \begin{gathered}
    x\equiv r\bmod 2^m,\quad 3\nmid x,\quad x>2,\quad
    x\in A_z(t,h),\quad t\ll\log Y,\\
    Y\le R(t,h)<3Y,\qquad \beta t-h>\beta m .                     \tag{5}
 \end{gathered}
$$
We count with the triples since uniqueness of a date for
a given x will not be needed.

Use $0\le r<2^m$, $v=T^m r$, $u=q_m(r)$ with $T(0)=0$.
For $x=2^m b+r$, $b\ge1$, the state at m is
$w=3^u b+v$. To impose $x\equiv1\bmod3$ we require one
class for w modulo $3^{u+1}$. Put $Y'=3^u2^{-m}Y$ and
$\nu=\log2-\tfrac12\log3$. For each integer
$$
       |s-\nu^{-1}\log Y'|\le\sqrt{\log Y'}
$$
take the unique integer l such that $Y'\le R(s,l)<3Y'$.
Then $s\asymp\log Y$ and $|l-s/2|\ll\sqrt s$ for small a,
so $\beta s-l\gg\log Y$. In particular
$t=m+s$, $h=u+l$ satisfy the last inequality of (5).
Thus **any** w in $A_z(s,l)$ from this class with $w>v$
gives a desired x. The first m strict inequalities hold
automatically from the last inequality in (5) and the
remaining ones hold by strictness of the suffix.

By (3), $\#A_z(s,l)\gg Y'/\sqrt s$. The cell lies in a
positive integer interval of length $O_\beta(Y')$. Partition
this interval into pieces of length
$N=\lfloor Y^{a_1}\rfloor$, extending the last, where $a_1>0$
is small independently of a once its preliminary smallness
has been fixed. Take $a_1$ small enough that
$N\le Y'$ and that the date $\lfloor(\log_2 N)/4\rfloor$
is before s with its maximum possible score strictly below
$\beta s-l$. Membership of the suffix cell is thus a test
of the joint state and count at that date. Next decrease a
to have $3^{m+1}\le N^{\min(c_4,1/2)}$ and $3^m\le Y^{1/4}$.
The progression comparison on each piece, and the bound
that the class population is between $N/(2\cdot3^{u+1})$
and $2N/3^{u+1}$, give a count in the class of at least
$$
       \frac{\#A_z(s,l)}{2\cdot 3^{u+1}}
           -O\left(\frac{Y'}{3^u}(\log Y)^{-4}\right)
         \gg \frac{Y'}{3^u\sqrt s} .
$$
Removing $w\le v$ costs $O(1)$ since $v\le2\cdot3^u$
by the affine formula. Indeed
$v/3^u=r/2^m+\sum_{i<m,\ T^i r\ {\rm odd}}
2^{-(m-i)}3^{-q_{i+1}(r)}\le2$.
This leaves the same lower bound, and $x\ge2^m>2$.
Summing over the $\gg\sqrt{\log Y}$ choices of s proves (5).

## 3. The lower tail and the moments

Let $2\le D\le c m$ be in the range of [MERGERS (1)](MERGERS.md).
Use (5) at the odd residues with score at least $(D-1)/2$.
We have $\gg Y e^{-C D^2/m}$ triples satisfying (5) and
this score. From each x in such a triple, take all joined
arms $w=3^d x+6b+2$ in the definition of that score,
with $2\le d\le D$. Each arm is a ternary unit. The arm
has the same state at m, first m grade $u-d$ if that of
x is u, and total grade $h-d$. Therefore the arm is
strict at z as well, since its final score is even larger
and all its suffixes after m are unchanged. Its date t
is unchanged and its scale is $3^dR$. Its displacement
satisfies $|b_w-b_x|\le1/R$.

Within this one triple the arms are distinct since $x>2$
and $0\le 6b+2\le3^d$. Thus (4) at the arms contributes
at least
$$
       \sum_{d=2}^D\frac{c\,\#\{\text{joined arms at }d\}}{3^dR}
                \gg D/Y
$$
in the closed interval $[b_x-1/Y,b_x+(1+C_\beta)/Y]$.
For the selected triples themselves, apply (4) with
the multiplicity bound to give mass at least
$c e^{-C D^2/m}$ to the union of $[b_x,b_x+C_\beta/Y]$.
At every point of that union a ball of radius
$(2+2C_\beta)/Y$ contains the entire nearby arm interval.
No disjointness of arms from **different** triples is
needed for the latter assertion.

Set $Y=(2+2C_\beta)/\delta$. Now $m\asymp L$. Take
$D=\lceil C' A\sqrt L\rceil$ with a large fixed $C'$
and $1\le A\le c_0\sqrt L$, taking $c_0$ sufficiently
small. This proves (2). Taking $A=c_0\sqrt L$ gives
the maximum in (1) using [TAILS (4)](TAILS.md) for its
upper bound. For the $L^p$ lower bound use (2) at
$A=\min(\sqrt p,c_0\sqrt L)$ and take p-th roots. The
upper bound follows by integrating the upper tail in TAILS,
using $\Gamma(1+p/2)^{1/p}\ll\sqrt p$, and also using
the maximum. This proves (1).
