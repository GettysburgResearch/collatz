# A fixed-rank criterion using the gcd of return defects

**PROPOSED equivalence.** On arbitrary ordinary shortcut segments,
the existence of bounded-rank modular fits of linear total log precision
and vanishing mean error is equivalent to a condition on one short-period
word and a bounded list of integers. The forward direction uses the
elementary part of [Seam](../dual/SEAM.md). The converse directly
constructs rational fits. Neither direction uses an external theorem.

## 1. Statement

Use $N=3n-3\to\infty$, $x_0=X\ge1$ and
$$
       2x_{t+1}=3^{u_t}x_t+u_t,\quad u_t=x_t\bmod 2,\quad
       A(i,j,k)=x_{i+j+k}\quad (0\le i,j,k<n).
$$
The launch may vary freely, with no floor, growth or distinctness
assumption. For any word w on a departure interval $[s,t)$ denote
its affine map by
$$
        F^w_{s,t}(z)=
          (3^{q^w_{s,t}}z+C^w_{s,t})/2^{t-s}.
$$
Here q counts ones, and the intercept is integral.

The following are equivalent along a sequence of such segments.

1. For some fixed $r\ge1$ and $\eta>0$, each segment admits fits
   in the models of [Budget §1](../../BUDGET.md) of rank at most r
   at prime powers $p^{a_p}$, one per prime, with
   $W=\sum_p a_p\log p\ge\eta N$ and weighted mean failed fraction
   $\epsilon=o(1)$ using weights $a_p\log p/W$.
2. There is a periodic binary word v of bounded period P, possibly
   varying by segment, and an interior $[a,b)$ with
   $a+N-b=o(N)$. Within this interior the true bits agree with v
   except inside boundedly many disjoint blocks $[s_i,t_i)$ of
   total length $o(N)$. Each block starts with a wrong bit.
   If any blocks are used, the integers
   $$
       D_i=2^{t_i-s_i}x_{t_i}
               -3^{q^v_{s_i,t_i}}x_{s_i}-C^v_{s_i,t_i}              \tag{1}
   $$
   satisfy $\log\gcd_i |D_i|\gg N$. With no blocks there is
   no divisibility condition.

In the first implication, with blocks present, one can choose a
common divisor of the $D_i$ dividing the original combined modulus
with log at least $W-o(W)$. The constants in the two versions may
differ. The bounded period follows from bounded rank and is not
assumed for growing-rank versions of Seam.

## 2. From fits to integers

Run [Seam §§2–6](../dual/SEAM.md) with fixed $l=r+1$.
For clarity the following scales replace its growing-rank choice.
Take
$$
   B=\min\{\sqrt N,\epsilon^{-1/8}\},\qquad
   m=\lfloor N/B\rfloor,\quad \zeta=1/B ,
$$
using $B=\sqrt N$ at zero error. Then $m\to\infty$, $m=o(N)$
and the unusable fraction on any consecutive m-subcube is
$O(B^4\epsilon)=o(1)$. The integer obstruction to a common
algebraic seed there has log size $O_r(m)=o(N)$. The bounded
collection of cells used to produce it costs $O_r(\zeta)W=o(W)$.
The same local determinant argument and scalarization give a
complex recurrence of dimension at most r, missing $o(m)$ dates
on the indicated local interval. These bounds are uniform over
the subcubes.

By [Alignment §2](../../rank/ALIGN.md) the recurrence admits a
periodic branch choice of period bounded in terms of r. Briefly,
the two branch factors have at most $r+1$ frequencies. Record
all equalities between products of two frequencies as relations
of an additive group on at most r generators, with frequency 1
represented by zero. There are only finitely many presentations
for that r. An integer killing torsion in all of them makes the
group-algebra product a product in a domain on each residue
progression. One factor vanishes on that progression, giving
the bounded period. This uniform conclusion uses the relations
between *pairs* of frequencies, beyond a choice of period for
one specific sequence. The zero recurrence takes the all-zero word.

The overlap argument of Seam §3 gives the same globally indexed
word v on every subcube, since the two candidate words agree
through a run of length $\gg m$ and have bounded periods. Each
wrong bit on $[3m,N-3m)$ lies in a shortest block of wrong bits
and any intervening matches of length $o(m)$ inside its local
window. The window contains buffers of length at least $m/9$
of correct bits on both sides. Here one takes the span from the
first wrong bit in the window through the last, as in Seam §4.
All wrong dates of the central interval within distance $m/8$
of the chosen bit belong to the same span since the window can
be centered with this much room. Their own spans coincide for
large m by the $o(m)$ bound and the buffers.

For each block (1) is exactly the discrepancy of the two words
when both start at $x_{s_i}$. The intercept of a word has the
parity of its first bit, and the difference of the two multipliers
is even after clearing denominators. Thus every $D_i$ is odd and
nonzero. In [Seam §5](../dual/SEAM.md), $d\le2r$ is bounded,
the step $Q\asymp_r m$, and the excluded fraction of starting
triples is $o(1)$. The chosen witness costs only $O_r(\zeta)W$
in failed prime weight. Writing $M_0=\prod_p p^{a_p}$, the last
Smith order there gives
$$
           \log\gcd(M_0,|D_i|)
             \ge W-O_r(\zeta W)-O_r(m)=W-o(W).                   \tag{2}
$$
In particular a positive fraction of weight at two forbids
even one such block.

Two distinct central blocks at distance between $m/8$ and
$\rho N$ are excluded by [Seam §6](../dual/SEAM.md), for a fixed
sufficiently small $\rho=\rho(\eta)>0$. Indeed their defects
share an odd divisor of log $W-o(W)$. The size test of
[Return §3](../dual/RETURN.md) would make the second block
exponentially long in their separation, contradicting its
length $o(m)$. Equivalently apply that argument to the two
chosen wrong dates, whose separation differs from that of the
starts by $o(m)$. Partitioning the central interval into pieces
of length at most $\rho N$ therefore gives boundedly many blocks.
Allow $a$ to be the smaller of $3m$ and the earliest block start,
and $b$ the larger of $N-3m$ and the last block end, so no block
is cut. The new margin portions lie in those end blocks.

Finally sum the losses in (2) over these boundedly many blocks.
At every prime the loss of depth in the common gcd is the
maximum of the individual losses, bounded by their sum. Hence
$\log\gcd(M_0,|D_1|,\ldots,|D_k|)\ge W-o(W)$ for $k>0$.
This proves the necessary condition.

## 3. From integers to a single rational fit

Start the periodic affine trajectory y of v at $y_a=x_a$ and
extend it both ways over $\mathbb Q$. Its P-step multiplier
$\lambda=3^q/2^P$ is independent of the phase. The constant
term is periodic, so
$$
                       (S^P-1)(S^P-\lambda)y=0
$$
for the forward shift S. Thus its time-sum cube has rational
slice rank at most $2P$ by separating the first index using a
basis of shifts.

When blocks are present let $M=\gcd_i|D_i|$, necessarily odd.
After a the only possible denominators of y are powers of two.
Over every prime power dividing M, equality modulo that power
propagates through the matching branches. Across a whole exceptional
block, (1) propagates the same congruence between its endpoints.
Hence $y_t\equiv x_t\bmod M$ for all dates outside the margins
and the interiors of the blocks, in the rational sense prime
by prime. Each date occurs at most $n^2$ times in the n-cube.
Declaring all cells at the excluded $o(N)$ dates failed gives
error $o(1)$ even with the same mask at every prime. If there
are no blocks, the agreement on the interior is exact and any
combined weight may be chosen. This proves sufficiency.

## 4. Two controls with one short interruption

These examples contrast the actual integer condition with a
count of parity errors. Any word of N bits has an ordinary
realizer, since the affine numerator condition modulo $2^N$
fixes an initial residue and reduction at each earlier length
forces the prescribed initial branches.

**A two-bit swap can obstruct all such fits.** Take $v=1010\cdots$
and replace the pair $10$ at an even date near $N/2$ by $01$.
All other departures match. For this block the maps have the same
multiplier and intercepts 1 and 2. The defect is 1. Any bounded
period template admitted by §1 must be this same v, since it
agrees with v on a growing uninterrupted run. The two changes
must be in the same block or in adjacent blocks. In the latter case
merge the adjacent blocks without losing their common divisor by
composing the congruences. If the resulting block continues k
further correct bits beyond the swap,
its defect is $3^{q'}$ for $0\le q'\le k=o(N)$ by the affine
composition law. Thus the second condition fails. This word is
realized even by launches between $2^N$ and $2^{N+1}$.

**One odd step can be invisible.** Let $N=a+1+b$ with
$a,b\asymp N$. For an arbitrary odd modulus M of linear log size,
choose a positive z by
$$
           3z+1\equiv0\pmod{2^{b+1}},\qquad 2z+1\equiv0\pmod M .
$$
The Chinese remainder theorem applies and z is odd. With
$X=2^a z$ the bits are $0^a 1 0^b$, and the all-zero template
has defect $2z+1$ at the exceptional step. In fact
$x_t\equiv2^{-t}X\bmod M$ at every date and rank one suffices.

These are changing finite launches. No inference gives either
pattern on a fixed escaping orbit. The criterion isolates the
extra common divisibility needed for a periodic approximation to
work beyond a statement about the density of exceptional symbols.
