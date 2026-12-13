# Matching words from arbitrary sequences of low factor complexity

**PROPOSED written theorem.** Use the positive odd map
$2^{a_i}x_{i+1}=3x_i+1$ and $\gamma=\log_2 3$. This is a
consequence of [SMOOTH](SMOOTH.md), with its classical inputs,
and an elementary separation argument related to
[TARGETS](TARGETS.md). We work on one fixed nonrepeating
positive odd trajectory throughout. The conclusions restrict
the possible words in its ordinary digits, without excluding
such a trajectory.

## 1. An arbitrary choice of comparison words

For each of finitely many bases $b\ge2$ take a collection
$\mathcal L_b$ of digit strings, finite or infinite. Let $p_b(m)$
be the number of distinct contiguous strings of m digits found
anywhere in the collection. Assume
$$
                              p_b(m)=o(m^2) .                      \tag{1}
$$
Fix $0<\delta<1$. Count a date if, in the ordinary unpadded
base-b numeral for $x_i$, some contiguous block of at least
$\delta\log_b x_i$ digits occurs in $\mathcal L_b$. Both
positions are arbitrary. There is no requirement that the
chosen block have a short period or approximate a rational
prefix.

All upper density and simultaneous avoidance conclusions in
[SMOOTH §1](SMOOTH.md) hold for these marks **without** the
added tolerance $\xi$, using $\delta>1/2$ for the last
conclusion there covering all bases together. For example,
for any finite list of bases coprime to three, the upper density
of dates marked in **any** of these bases satisfies
$$
                        \overline d\le
                        (1-\delta)(1-1/\gamma) .                  \tag{2}
$$
For a single base b it is at most
$$
                   \frac{(1-\delta)(1-1/\gamma)}
                             {1-c+c/\gamma},
          \qquad c=\log_b(3^{v_3(b)}).                             \tag{3}
$$

The comparisons in (1) include an arbitrary fixed sequence of
linear factor complexity, or a finite union of such sequences.
For instance they include the output digits of any fixed finite
automaton reading integer indices in a fixed radix from most
significant digit to least. Indeed at length m take the least
power P of the input radix at least m. In aligned index intervals
of length P, the output block has boundedly many types by the
automaton state on the common prefix, allowing separately the
initial interval from zero. Every m-block is determined by a
pair of consecutive types and an offset less than $P=O(m)$.
The output alphabet can use any of the tested bases.

The proof also permits arbitrary finite comparison strings
chosen **after seeing the path**, with total length
$o((\log x)^2)$ on each of the height ranges specified below.
In particular the strings can change with the range. No
independence of the choices is required.

## 2. A repeated block makes a rational approximation

Write $h_i=\log_2 x_i$, $E_i=\sum_{k<i}a_k$. Fix an auxiliary
$0<\epsilon<\delta$. For $\delta>1/2$ one may also require
$\delta-\epsilon>1/2$. Fix a base b. Apply the mark (3)
of SMOOTH at length parameter $\delta-\epsilon$ and any fixed
small denominator parameter $\eta>0$, choosing S to contain
the primes in b. Choose the tested prime and fraction interval
as needed for the corresponding conclusion there, including
the fraction for this b. Call these the rational marks in
this proof.

Take $M\le h_i<(1+\rho)M$ with $\rho>0$ sufficiently small
in terms of $\epsilon,\delta$, and put
$$
                   m=\left\lfloor
                     \frac{(\delta-\epsilon/3)M}{\log_2 b}
                            \right\rfloor .
$$
Thus $m\log_2 b\ge(\delta-\epsilon/2)h_i$ for large M.
Consider two readings of the same m-digit block w in rows
$i\le j$ of this range, with highest positions $F-1,F'-1$
respectively. Use $s=E_j-E_i$, $d=j-i$. Assume
$$
              s\le\theta M,\qquad
              |F-F'|\log_2 b\le 2\theta M                         \tag{4}
$$
for a sufficiently small fixed $\theta>0$. If the pairs
$(i,F),(j,F')$ are distinct then **both rows have rational
marks**.

Indeed put $z=w/b^m$ and $P=\lfloor x_i/b^F\rfloor$,
$P'=\lfloor x_j/b^{F'}\rfloor$. Each scaled state differs
from its integer part plus z by at most $b^{-m}$. By the
affine relation [TARGETS (3)](TARGETS.md), on setting
$3^d2^{-s}b^{F-F'}=u/v$ in lowest positive terms we have
$$
           |(u-v)z+uP-vP'|\le 2^{O(\theta M)+O(1)} b^{-m}.        \tag{5}
$$
Here $u,v\le 2^{O(\theta M)}$ by (4), and the scaled added
term is bounded by $3^d b^{-F'}\le3^{\theta M} b^{-m}$.
We have $u\ne v$. At equal dates the positions differ, and
for $d>0$, $2^s/3^d$ cannot be an integral power of b.

Thus z is within the right side of (5) of a rational of
denominator at most $2^{O(\theta M)}$. Add either integer
part to this rational and take respectively $B=b^F$ or
$B=b^{F'}$. The result is positive for large M since
$x_i/b^F,x_j/b^{F'}\ge 1/b$. Choosing $\theta$ small
compared with $\epsilon,\eta$ gives exactly SMOOTH (3)
on each date. The use of $\delta-\epsilon$ absorbs the
factor in (5).

## 3. The number of available distinct subwords

At each date with a comparison match and no rational mark,
choose a matching block, with highest position $F-1$. Partition
these choices by bins of width $\theta M$ in both E and
$F\log_2 b$. There are boundedly many position bins. In a
pair of bins take from each match its m-blocks starting at
offsets
$$
                       0\le r<\theta M/\log_2 b
$$
from the high end. Take $\theta<\epsilon/4$ to keep them
inside the chosen match. By (4)–(5) these readings are
**all distinct**, including within one date, since their
positions now differ by at most $2\theta M/\log_2 b$.
Every reading is present in the comparison collection.
Thus each occupied E bin has at most
$$
                        O_{b,\theta}(p_b(m)/M)=o(M)               \tag{6}
$$
such dates.

Sum over the height ranges with successive M in ratio
$1+\rho$. As in [TARGETS §4](TARGETS.md), the sum of lengths
of the occupied E bins is $O_\rho(N+h_0)$. To verify bounded
overlap now, at one point of the E axis a pair of occupied
bins with scale ratio greater than four would violate
$|h_j-h_i|\le |E_j-E_i|$ for their representative dates
if $\rho,\theta<1/8$. There are only boundedly many scales
in any factor-four range. Bounded heights contribute boundedly
many dates by distinctness. Hence (6) costs $o(N)$ in total.

The proof needs (1) only at the corresponding length m
inside each E and height bin, uniformly as M grows. One
may take a different comparison collection in every such
bin with a uniform $o(M^2)$ bound on that factor count.
In particular total length $o(M^2)$ of finite strings
suffices. One can impose this condition uniformly after
the path is known. For the height-only version in §1 one
may start with dyadic height ranges $[M,2M)$ and restrict
their collections to the finer ranges in this proof, taking
unions at the boundaries.

Apply the desired bounds from SMOOTH to the rational marks.
Sum the $o(N)$ errors over the finitely many bases. Let the
tolerance there and then $\epsilon$ tend to zero. This proves
§1. In the multiple-base conclusions the use of (6) separately
in each base introduces no multiplying factor in the limiting
density bound.
