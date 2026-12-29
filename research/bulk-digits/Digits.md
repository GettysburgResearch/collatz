# One intermediate bit read through time

**PROPOSED.** Use the single-trajectory setting of
[Rotation](Rotation.md), in particular its height hypothesis
at $b+\eta$. Let $0<a<b$ be fixed. In the numeral of $x_i$ put
$$
            b_d(i)=\lfloor2^d m_i\rfloor\bmod2,\qquad d\ge1 .
$$
Depth one is just below the leading one. Pad missing digits by
zeros. The theorem does not presume any low-bit randomness.
The allowed strip of depths on every simple odd trajectory of
length $N$ includes
$$
   a\log_2 N\le d\le b\log_2 N,\qquad 0<a<b<50/47 ,
$$
with the part beyond $b=1$ using the proposed interval compression.
The assertion concerns moving positions in the numeral, not
departure parities or a fixed distance from the units bit.

## 1. A logarithmic run of successive readings

There exist $c,c'>0$ depending only on the fixed parameters such
that for $L\le c\log_2 N$ and every $d$ in the strip, uniformly
for intervals $J\subset[0,N-L+1)$, $I\subset[0,1)$ and
**arbitrary** $E\subset\{0,1\}^L$,
$$
 \frac1N\#\{i\in J:\theta_i\in I,\
        (b_d(i),b_d(i+1),\ldots,b_d(i+L-1))\in E\}
     =\frac{|J\cap\mathbb Z|}N\, |I|\,\frac{|E|}{2^L}
                         +O(N^{-c'}).                            \tag{1}
$$
We can also take $c'>c$ by shrinking $c$.
In particular **each** run of $L$ specified bits occurs
$(1+o(1))N2^{-L}$ times on the whole segment. This is a law
across starts in **time** on one ordinary trajectory. It applies
even if no bound is put on its initial integer. The constants in
the logarithmic length assertion can be very small.

There is a reading rule covering more patterns. From the first
$L$ dates choose any sites $(j,d')$ with $0\le j<L$ and
$|d'-d|\le L$. On a phase cell where the numbers
$$
        r_j=\lfloor\theta_i+j\log_2 3\rfloor
$$
are fixed, require the integers $r_j-d'$ for the selected
sites to be pairwise distinct. If this holds on every cell in
$I$, (1) holds with the chosen sites in any fixed order and
$2^L$ on the right replaced by $2^{\#\text{sites}}$.
The number of sites is $O(L)$ by distinctness. A single
horizontal row of consecutive bits also qualifies. For the
vertical column in (1), $r_j$ increases strictly, by 1 or 2.

## 2. A uniform fine coordinate

Write $D=d+L$ and $R=4L+3$. Then $0\le r_j+D-d'<R$
for all chosen sites. Take $c$ small compared with $a$ and
$\eta$. Apply Rotation (1) with a slightly wider frequency
range, for instance $[N^{a/2},N^{b+\eta/3}]$, and the height
parameter decreased to $\eta/2$. For the joint tests of
$i\in J,\theta_i\in I$ and
$$
                     Y_i=\{2^{D-R} m_i\}\in U
$$
we obtain
$$
       \frac1N\#\{i\in J:\theta_i\in I,\ Y_i\in U\}
          =\frac{|J\cap\mathbb Z|}N |I|\,|U|+O(N^{-\nu})         \tag{2}
$$
uniformly for intervals $U$, with fixed $\nu>0$ independent of
small enough $c$. Indeed the frequencies $h 2^{D-R}$,
$1\le h\le N^{\eta/6}$, lie in the enlarged range.
Apply the elementary Erdős–Turán discrepancy inequality for
the measure restricted by $J,I$, and Rotation (2) for its total
mass. One may also obtain (2) by smoothing the indicator
above and below on scale $N^{-\eta/12}$ and truncating its
Fourier series.

## 3. Why the bits are independent

Discard starts within $L$ dates of a low state at cost
$O(L N^{-\eta})$ in proportion. The true unwrapped phase after
$j$ odd steps differs from $\theta_i+j\log_2 3$ by at most
$O(LN^{-b-\eta})$. Outside intervals of this radius about
the $O(L)$ phase cuts, the actual floors agree with $r_j$.
The lost mass is power small by Rotation (2). On each cell,
$$
        m_{i+j}=\frac{3^j}{2^{r_j}}m_i+O(L N^{-b-\eta}).
$$
After scaling at any selected depth the error is $O(2^LLN^{-\eta})$.
The ideal bit on the cell is
$$
           \lfloor 3^j 2^{R-s_j} Y_i\rfloor\bmod2,
                        \qquad s_j=r_j+D-d'.                    \tag{3}
$$
Indeed the integer discarded in taking the fractional part of
$Y_i$ has an even coefficient. If several sites use the same
date, use the corresponding $s_j$ for each.

For uniform $Y\in[0,1)$ condition on $\{2^R Y\}$. The integer
$\lfloor2^R Y\rfloor$ is then a string of $R$ independent fair
bits. In (3) its bit at position $s_j$ from the right is used
once with odd coefficient $3^j$. Everything else affecting the
answer is determined by lower bits and the conditioned fraction.
Consequently the selected outputs are independent fair bits by
revealing input bits in increasing order. This step uses the
distinctness of the positions.

Each test in (3) has at most $1+3^L2^R$ cuts on the $Y$ circle.
The union for all tests partitions the circle into $2^{O(L)}$
intervals, even for an arbitrary Boolean function of the answers.
The intervals on which the small scaling error can change a bit
have total length $O(2^L L^2 N^{-\eta})$, since for one test the
scaled uniform variable lies within distance $\epsilon$ of an
integer with probability at most $2\epsilon$. Apply (2) on all
these intervals and on all the phase cells. The total error is
$2^{O(L)}$ times a fixed negative power of $N$. Choosing $c$
sufficiently small proves both assertions.

## 4. Spatial frequencies on almost all rows

For each fixed finite list of words, on all but $o(N)$ rows
every subinterval of the displayed depth strip of length at least
$\epsilon\log_2 N$ has the corresponding fair word frequencies
up to $o(1)$, for every fixed $\epsilon>0$. For fixed positive
error tolerance the exceptional fraction even has a power saving.

To see this, take a sufficiently fine fixed grid of subintervals
of length comparable to $\log N$ but shorter than $c\log_2 N$.
Use the horizontal version on each such cell. On a uniform word
the failure probability for a fixed tolerance is exponentially
small in the cell length by grouping occurrences by starting
position modulo the word length and applying a binomial tail
bound. Sum over cells and words, then allow partial cells and
boundary-crossing occurrences at the endpoints of the grid.
Refining the fixed grid and sending the tolerance to zero proves
the assertion.

In particular if $N^{B-o(1)}\le x_i\le N^{B+o(1)}$ throughout
a sequence of segments with fixed $B>0$, almost every entire
numeral has all fixed word frequencies tending to the fair
values. For each fixed tolerance discard narrow strips at both
ends and use the result with $a$ small and $b$ just below $B$.
For example this applies to primitive cycles with bounded
peak-to-minimum ratio, by passing to subsequences where the
log of the minimum divided by $\log N$ converges, using
[Occupancy §4](../cycle-pressure/Occupancy.md) or the weaker
classical polynomial bound of [Orbits §3](../cycle-count-dec29/Orbits.md).
It would give adjacent and distance-three disagreement frequencies
$1/2+o(1)$ in this regime. These conclusions complement
[rStation 292, distinct rows][292], whose fair component applies
to more general height profiles. As [rStation 170][170] points
out, uniform interior binary digits by themselves do not force
unbiased temporal parity at the low end.

[292]: https://rstation.ai/problems/collatz/papers/292
[170]: https://rstation.ai/problems/collatz/papers/170

## Finite controls

[Bits.lean](Bits.lean) proves that a separate odd multiplier and
integer offset at each position give a permutation when reading
the corresponding bit. In (3) the offset is the integer part of
the multiplied fractional tail. Complete untested positions by
the identity. This gives the finite uniform count, independently
of any equidistribution theorem. The [Python tests](check.py)
exercise 112 conditional laws on 28 angular cells and 501 masks.
The estimates for exponential sums are written arguments only.

    lean Bits.lean
    python -B check.py

[Patterns](Patterns.md) treats arithmetic progressions and Gowers
cubes of dates on the same trajectory.
