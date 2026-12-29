# Carrying one direction through the split at a high phase

**Explore · PROPOSED, source-qualified.** This extends
[Cubes §4](Cubes.md) to a wider strip, using the recursion
and box inequality of [Boxes §§1,3](Boxes.md). It uses the same
classical finite-place Subspace Theorem and the same further
external input for the application to cycles.

Let $x_i$ be $k$ successive distinct odd states of ordinary
positive integer Collatz, with $2^{g_i}x_{i+1}=3x_i+1$.
Use binary logs throughout, $\gamma=\log 3$. If $M\to\infty$ and
$$
       \#\{i:x_i\notin[M,(11/2)M]\}=o(k),
$$
then
$$
                  \limsup\frac{\log k}{\log M}<.4995 .             \tag{1}
$$
In fact there exist fixed $L\in\mathbb N$ and $\delta>0$ such
that with $N=\lceil\log_3 M\rceil$, for all large $M$, at most
$M^{.49945}$ odd starts **in the strip** have at most
$\delta LN$ exceptions to the strip in the next $2LN$ odd steps.
There is no nonmerger or common-trajectory hypothesis in this
version.

Consequently there is a **positive lower limit of the fraction
of odd states above $11/2$ times the odd minimum** along any
sequence of primitive positive cycles with odd periods tending
to infinity. Here we use $\mu(\gamma)=2$ from the sources
in Cubes §5, with the application there unchanged. The statement
remains compatible with sufficiently frequent higher excursions.
We give a stronger moving-window consequence in §5.

## 1. The paired calendar

Put
$$
 \begin{aligned}
     u&=2-\gamma,\quad d=2\gamma-3,\quad a=u-2d,\\
     v&=\log(11/8),\qquad w=v-u .
 \end{aligned}
$$
Then $0<w<a$, $2a<d$ and $u<v<1-u$. Use the phase
$\theta_i$ and height $h_i$ of Cubes (10), i.e.
$\log(x_i/M)=h_i+\theta_i$, $0\le\theta_i<1$. In the
reference rotation by $1-u$ write $S$ for one date with
exponent 2 and $P$ for the pair of exponents $1,2$.
The consecutive groups $S P^r$ start at phases $u+z$ with
$0\le z<d$, $r=3$ for $z<a$ and $r=2$ otherwise.
The next $z$ is $z-a\bmod d$, by the calculation in Cubes §4.
As $2a<d$, every length-seven group is preceded by a
length-five group, apart from end fragments.

Inside the strip, the height maxima permitted by the reference
phase are 2 through phase $v$ and 1 above it, setting aside
phases near the cuts as in Cubes. In each pair $P$ the maxima
are therefore $2,1$ since its first phase is below $u$ and
its second is at least $1-u$. The initial $S$ allows maximum
1, except in the length-seven group when $z<w$, where it
allows 2. Combine every length-seven group with its predecessor.
The resulting three types and frequencies per date are

| type | exponents | maximum on second $S$ | frequency |
|---|---|---:|---:|
| single | $S P^2$ | — | $d-2a$ |
| pair 0 | $S P^2 S P^3$ | 1 | $a-w$ |
| pair 1 | $S P^2 S P^3$ | 2 | $w$ |

This follows by uniform equidistribution of the reference
rotation. Every type begins with maximum 1. For an
exponent word $(a_j)$ keep the restrictions
$h_{j+1}\le h_j+a_j-1$ **throughout the type**, including
the split between the two groups of a pair.

For the start count it suffices to consider $o(N)$ exceptions
in $2LN$ odd steps. Failure for every $\delta>0$ would give a
sequence of this form at each fixed $L$. There is some common
good endpoint between $LN$ and $2LN$ after retaining at least
a $1/(LN+1)$ fraction of the starts. Use the trajectories up to
this endpoint, with $x_0$ good also. Every internal value lies
in $[M^{1-o(1)},M^{1+o(1)}]$, since a run of exceptions has
length $o(N)$ and upward growth per step is at most two.
This controls the phase error even on low excursions.

Use phase intervals of length $1/N$ and record exponents,
exceptional positions and their heights. For each run of $l$
exceptional positions include the preceding and following
good heights and record the $l+1$ nonnegative integers
$1+h_i-h_{i+1}$ on the intervening edges. Their sum is at most
$l+3$ by telescoping, so this costs $O(l)$ bits. Freeze heights
on whole types containing an exception, any phase within
$1/N+M^{-1+o(1)}$ of the cuts $0,u,v$ or an end fragment.
These changes to Cubes §4 still cost $o(N)$ bits in total
by uniform rotation discrepancy and bounded type length.
Keep a common class of at least $2^{-o(N)}$ times the original
count.

Subtract the reference member's $2^{2-h_i}x_i$ at each date as
in Cubes. The resulting states are integral, by backward
iteration from the good endpoint, with bounded integral digits
since exceptional heights are frozen. They obey Cubes (4)
with common exponents and magnitude $O(3^N)$. A shared
terminal state forces initial states to differ by $O_L(N)$,
using the gap estimate in Cubes §2. The initial states are
distinct integers by their original odd parts, so keep one
per terminal state for another loss factor $2^{o(N)}$.
A shared intermediate state would give a shared original
odd state, by taking odd parts before reference subtraction,
and hence a shared terminal state. We can now truncate to
exactly $LN$ departures with distinct states throughout.
Freeze any additional end fragment at this cut.

## 2. Costs per type

Apply Cubes (5) to consecutive blocks of length at most
$\lceil\sqrt N\rceil$ formed from whole types, now with the
six iterations of Boxes (1) using $s_0=2,2,2,2,2,3$ in order.
The proof in Cubes §2 uses only its Hölder bound (3), which
holds verbatim by Boxes (2), and bounded cost per date.
The costs involve the logs of
$$
            |A|,\quad B_{1,3}(A),\quad
               B_{2,2}(A),B_{3,2}(A),\ldots,B_{6,2}(A)           \tag{2}
$$
with coefficients
$$
       (1109/3072,\ 341/6144,\ 85/2048,\ 21/1024,\
                          5/512,\ 1/256,\ 1/128).
$$
Here $B_{r,s}$ counts $s$ origins with the same $r$ binary
directions, and $B_{r,2}=C_{r+1}$ in the notation of Cubes.

For each type with exponent sum $b$ form all offsets $Z$ by
starting at $(z,q)=(0,1)$ and updating at each date with
exponent $a_j$ by
$$
        (z,q)\mapsto(3z+q2^{2-h_j},\,q2^{a_j}).
$$
Every such $Z$ is even, since the initial height is at most 1
and the initial exponent is 2. Use the set
$$
                  \{ Z/2\bmod 2^b\} .                            \tag{3}
$$
Keeping this extra bit is useful even for the single group.

All type offsets are distinct modulo the indicated power
after division, checked below. The count terms in (2) for
each full block are bounded by the products of the
corresponding terms for (3) on its unfrozen types. Indeed
translate away reference and fixed contributions. Divide
out the common factor 2 before applying the proof of
Cubes (9), since every remaining contribution is even.
At a given type after fixing earlier types, the residues
of its vertex offsets must satisfy the defining linear
relations of a box with prescribed right sides. For example
the origin in each row and the directions read in the first
row determine every other entry of a box. Prescribing errors
in these relations gives either no array or a translate of
the set of boxes. The box inequality in Boxes §3 for
translates of one indicator bounds the number by that for
zero errors. Proceed from the earliest to the latest type.

## 3. Finite bounds for a pair

We detail the calculation to avoid enumerating high-dimensional
boxes in the set of several thousand offsets for a pair.
The singleton and $B_{1,3}$ terms can be counted directly,
the latter by summing cubes of the difference multiplicities.

Write $e=0,1$ for the type of pair and put
$$
                m=2^{8-e},\qquad n=2^{11+e}.
$$
The group (3) is now cyclic modulo $mn$. Its permitted set
has the form
$$
                \{ X+m Y:X\in U,\ Y\in V_{i(X)}\}.                \tag{4}
$$
Here the integers $X=3^7 Z_1/2$ are from the length-five
group, with $i(X)=e$ times its final height. They are
distinct modulo $m$. The $Y=Z_2/2^{1-e}$ are from the
length-seven group with initial height at most $1+i(X)$.
This accounts for the transition across the split.
The elements of each $V_i$ are distinct modulo $n$.
All those checks are included in the script.

For $r=3,\ldots,6$ project a $B_{r,2}$ array modulo $m$.
For each resulting box from $U$ the possible arrays from
the upper sets $V_{i(X)}$ satisfy translated box equations
modulo $n$, after subtracting the actual integer lifts $X$.
By the box inequality their number is at most the geometric
mean over vertices of $B_{r,2}(V_{i(X)})$, hence at most
the arithmetic mean. Summing this latter bound gives
$$
            (D-P) B_{r,2}(V_0)+P B_{r,2}(V_1),                   \tag{5}
$$
where $D=B_{r,2}(U\bmod m)$ and $P$ is its count marked by
$i(X)=1$ at the first vertex. Indeed each vertex has the
same distribution by reversing cube directions. The counts
use the subset recursion from Cubes.

### A sharper estimate for the two-direction term

For $B_{2,2}$ keep the carry of one direction. Write the
corresponding full difference as $d+mt$ with $0\le d<m$
and $t\bmod n$. Each permitted lower pair satisfies
$$
        X-X'=d+mc,\qquad
        Y\in V_{i(X)}\cap (t-c+V_{i(X')})\pmod n.                 \tag{6}
$$
At given $d$, the residue of $X$ determines $X'$.
Let $E_{ij}(s)$ be $C_2$ of $V_i\cap (s+V_j)$ modulo $n$.

For fixed $d,t$, the two-direction term counts a $C_2$ in
the set of first members of these full pairs, by the subset
recursion. Project this $C_2$ modulo $m$. For each lower
parallelogram of first members the count of upper completions
is at most
$$
                 \prod_{\text{four vertices}}
                 E_{i(X),i(X')}(t-c)^{1/4} .                    \tag{7}
$$
Indeed the upper coordinates lie in the four sets in (6)
and have prescribed alternating sum modulo $n$. Apply the
box inequality after translating one of the four sets.
Sum (7) over all lower parallelograms, $t$ and $d$. This
retains the differences of the carries $c$ between vertices
even when all $V_i$ are identical. The script rounds the
fourth roots upwards on a mesh of step $1/10000$. For
efficiency it groups parallelograms by the multiset of
triples $(i(X),i(X'),c\bmod n)$, up to a common translation
in the last coordinate, which is absorbed in the sum over $t$.

## 4. Result

Use the dot product of the coefficients in §2 with the logs
of the seven bounds on the counts for each type. With type
costs $p_*,p_0,p_1$, the window bound gives
$$
       \limsup\frac{\log(\text{start count})}{\log M}
         \le \frac{(d-2a)p_*+(a-w)p_0+w p_1}{\gamma}+\eta,
       \qquad
       \frac{(d-2a)p_*+(a-w)p_0+w p_1}{\gamma}<.49944 .
$$
Here the tolerance $\eta$ in Cubes (5) can be taken arbitrarily
small, using the group frequencies for each resulting fixed
$L$. The script [check_width.py](check_width.py) verifies
the finite counts or upper bounds, the coefficients and
the last strict inequality with integer and rational
arithmetic. Run with Python 3. It does not check the
asymptotic arguments or external inputs. The upper bound on the
quotient from that calculation is below .499418.

Choosing $\eta$ small enough proves the claimed start count.
For (1) we need only consider $k/N\to\infty$. Then $k-o(k)$
starts among the $k$ states are good, have $2LN$ successors
in the segment and at most $\delta LN$ exceptions among them,
by averaging. They are distinct, proving (1).

## 5. Moving-window consequence

On a primitive cycle of odd minimum $M$, all but $o(k)$
positions have **at least $\delta LN$ odd states above
$(11/2)M$** in their next $4LN$ odd positions, as $k\to\infty$.
Indeed a violating window contains a good position among its
first $LN$ dates (take $\delta<1$). That position is counted
by the start estimate, with at most $LN$ possible original
windows per position. The bound $LN M^{.49945}=o(k)$ uses
$M\le k^{2+o(1)}$ from Cubes §5.

More generally fix $1<F<11/2$. In all but $o(k)$ windows
of $6LN$ odd positions, **every** band $[R,FR]$ with
$M\le R\le M^{1.001}$ misses at least $\delta LN$ positions.
Cover each such band by one of $O_F(\log M)$ bands
$[Q,(11/2)Q]$ with lower edges $Q=M((11/2)/F)^j\le M^{1.001}$,
taking the largest such $Q\le R$. If a window has fewer
exceptions than stated, the same choice of a good position
works, using $\lceil\log_3 Q\rceil\in[N,2N]$ for large $M$.
Thus the number of violating windows is
$O_F(N^2 M^{1.001\cdot .49945})=o(k)$.
This permits a new band to be chosen for each window.
It does not exclude repeated oscillation across a wider
fixed strip.
