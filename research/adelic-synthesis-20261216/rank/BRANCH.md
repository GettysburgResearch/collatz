# Reading parity from any growing modulus, with a rank bound

**Proposed theorem.** This uses the finite progression and covering
argument of [Binary](../BINARY.md), extending it to *heights* over
arbitrary moduli. It gives a single global approximate period of
the binary word. A mixture of words of different densities would
not suffice to obtain this conclusion. No growth or occupancy
hypothesis on heights is required.

Use the positive shortcut trajectory
$$
        2x_{t+1}=3^{u_t}x_t+u_t,\qquad u_t=x_t\bmod2.
$$
Take N states and the open table $A(i,j,t)=x_{t+i+j}$ with
$0\le i,j<m$, $m=\lfloor bN\rfloor$, $0<b<1/2$ fixed,
$0\le t\le N-2m$. Alternatively use a full cycle of N dates
with all three indices of length N and cyclic subscripts. Suppose
a rational tensor Z of slice rank at most r agrees with A
modulo $M\to\infty$ outside a fraction $\epsilon\to0$ of cells.
Agreement means difference in $M\mathbb Z$. All exceptional entries
may be arbitrary rationals. Let
$$
             d=3r+1,\qquad K=2^d,\qquad l=K+1 .
$$
Then the parity word is within $o(N)$ edits of one periodic word
of period at most $\operatorname{lcm}(1,\dots,K)$ in the open case,
and at most $K^2$ dividing N in the circular case.

In particular these ranks must diverge on any family of primitive
cycles of diverging length, **for any growing moduli** with vanishing
error fractions. The same applies to distinct-state segments with
$\log(x_{N-1}/x_0)=o(N)$. For prefixes of a fixed escaping orbit
any bounded-rank subsequence admits a further subsequence with
$$
   N^{-1}\log x_{N-1}\longrightarrow (a/c)\log3-\log2>0
$$
for a rational $a/c$ of bounded denominator. Positive exponential
escape of this kind is not excluded by this theorem.

## 1. Losing an ambiguous residue costs vanishing density

Choose a prime power $P=p^k$ dividing M with P maximal. Then
$P\to\infty$ since integers with all prime powers bounded form
a finite set. Let $Q=p^{\lceil k/(d+1)\rceil}\ge P^{1/(d+1)}$.
Call a date ambiguous if $Q\mid2x_t+1$. Ambiguous dates have
spacing tending to infinity. For two such dates at distance h,
write $2^h x_{t+h}=3^a x_t+C$ by iteration. Here a counts the ones
and $0\le C\le3^h-2^h$ by induction. Then
$$
                       Q\mid -3^a+2C+2^h .
$$
For $h\ge1$ this integer is odd and nonzero, with absolute value
at most $3^{h+1}$. Thus the number of ambiguous dates is
$O(N/\log Q+1)$. For a cycle this uses the same argument on a
periodic extension. The prime may vary and need not be two.

## 2. A small number of parity rows on every arithmetic progression

Use two translated lists of l consecutive multiples of h on the
first two axes. Their combined addresses are $c+jh$,
$0\le j\le2l-2$ for a fixed c. Keep dates t for which every
cell of both the t and $t+1$ lag squares agrees, and every observed
$x_{c+jh+t}$ is unambiguous. In the open case only consider dates
with valid indices. On these date columns form the two height tables
$$
               H_j(t)=x_{c+jh+t},\qquad H_j(t+1)=x_{c+jh+t+1}.
$$
Regard the two tables as one horizontal concatenation. Modulo P
the rows are contained in the span of at most $3r$ vectors, over
$\mathbb Z/P$. Indeed the restriction of Z to these lag lists
and the union of the two date lists is integral on every entry.
Use the integer decomposition of [Triangle §2](TRIANGLE.md).
The two integer spaces annihilating its first and second singled-out
vectors are saturated and have ranks at least $l-r$. Modulo p
their polynomial products have at least $2l-2r-1$ independent
coefficient vectors, by the increasing-degree argument in
[Odometer §1](ODOMETER.md). Their coefficient matrix thus has a
minor of this size invertible modulo P. Each corresponding
combination of the $2l-1$ height rows lies in the span of the at
most r singled-out date vectors modulo P. Solving for the pivot
rows proves the claim. Pulling back the dates into two lists
can repeat dates and preserves that bound.

Consider now the rows of
$$
     B_j(t)=2H_j(t+1)-H_j(t),\qquad
     C_j(t)=2H_j(t)+1 .
$$
Each row of the horizontal concatenation $[B,C-B]$ is a common
linear transformation of the preceding row plus one fixed vector.
Hence all minors of order $d+1$ vanish modulo P, by factorization
through $d=3r+1$ coordinates. Yet at each cell exactly one of B
and $C-B$ is zero, and the other is C, according as the parity
is zero or one. More explicitly, $B=uC$, $C-B=(1-u)C$.
Every nonzero choice has p-valuation **strictly less** than
$k/(d+1)$ by the deletion in §1.

There are at most $2^d$ different parity rows. Otherwise take one
copy of each distinct row. Choose a column where two remaining
rows differ. Select a pivot row in the smaller class, retaining
the larger class for the next stage. Use B or $C-B$ at this
column so the pivot is C and the retained rows vanish there.
Starting with more than $2^d$ distinct rows permits $d+1$ such
steps. The resulting triangular minor has determinant of p-valuation
less than k, a contradiction. This argument does not divide by
nonunits.

## 3. One period on the whole segment

For the circular case take any $h\bmod N$. Choose the two offsets
uniformly. In expectation at most $2l^2\epsilon N$ dates lose
an agreement in the two squares, so fix offsets attaining this bound.
The ambiguity exclusions cost at most $(2l-1)O(N/\log Q+1)$ uniformly.
Thus two of the first $K+1$ parity rows agree off $o(N)$ dates,
uniformly in h. Translating back shows that for some $1\le e\le K$
$$
               \#\{t:u_{t+eh}\ne u_t\}=o(N).
$$
By [Binary §2](../BINARY.md) this implies the circular assertion.
In that argument the bound on the count need only be uniform in h
and $o(N)$, and the resulting edit fraction is
$O_r(\epsilon+1/\log Q+1/N)$.

For the open case use the covering in [Binary §3](../BINARY.md)
with this K and l. For completeness fix
$0<\eta<\min(b,1-2b)/100$, set $D=\operatorname{lcm}(1,\dots,K)$
and take $1\le h\le\eta N/(Dl)$.
On any interval $[a,c']$ of length at most $(N-2m)/2$ inside
$[10\eta N,N-10\eta N]$, choose offsets in $[0,m-1-Kh]$ so
every target date minus their sum and any $jh$, $0\le j\le K$,
belongs to $[0,N-2m-1]$. The allowed sums include
$$
   [c'-(N-2m-1),a-Kh]\cap[0,2(m-1-Kh)] .
$$
The interval margins give $\gg_{\eta,b}N^2$ offset pairs.
Averaging the number of bad square dates over those pairs costs
$O_{\eta,b,r}(\epsilon N)$, since each position in each lag list
translates the allowed offsets injectively into full lag pairs.
The ambiguity bound is uniform. Two parity rows agree on all
but $o(N)$ valid dates as above, implying
$u_{t+eh}=u_t$ off $o(N)$ exceptions on this target interval for
some $1\le e\le K$. Either of the compared rows can be aligned
to its target date by the choice of margins.

Cover $[12\eta N,N-12\eta N]$ by boundedly many intervals of
length at most $(N-2m)/4$, enlarging each to the right by
$\eta N$ before applying this step. Chain $D/e$ equalities in
each enlarged interval. This gives $u_{t+Dh}=u_t$ off $o(N)$
dates throughout the smaller interior, uniformly in h. Split
any positive multiple of D up to N into boundedly many such
shifts, using pairs within the smaller interior. Averaging over
equal-residue pairs yields $o(N)$ majority errors inside that
interior for fixed $\eta$. The excluded ends cost at most
$24\eta N+O(1)$ errors. Let $\eta$ decrease after taking the
limit to obtain a D-periodic approximation on the full segment.

## 4. Consequences

For distinct positive states the total logarithmic correction
is bounded by $\sum_t 1/(3x_t)=O(\log(N+1))$. Multiplication of
the shortcut recurrence shows that on an open segment
$$
       \log(x_{N-1}/x_0)=(\log3)\sum_{t<N}u_t-N\log2+O(\log(N+1)).
$$
On a primitive cycle the same relation has zero on the left,
using all N departures. Thus in both zero-drift cases the odd
density tends to $\log_3 2$, impossible for the approximating
words of bounded period. For a fixed launch on an escaping orbit
pass to a subsequence of one constant periodic density. The log
growth rate is nonnegative because the states are positive
integers, and cannot be zero by irrationality. This proves
all the claims.
