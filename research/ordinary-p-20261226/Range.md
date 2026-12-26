# A monotone range problem equivalent to ordinary parity

**Proposed.** Write $T(x)=x/2$ on evens, $(3x+1)/2$ on odds. Let $\ell(x)$ be binary length and $Q_s(x)$ count odd departures in the first $s$ steps. Define on positive integers
$$
 d(u)=\lfloor4\ell(u)/5\rfloor,\qquad
 J(u)=u+[T^{d(u)}(u)\ge2^{d(u)}].
$$
This fixed nondecreasing function has successive differences in $\{0,1,2\}$. Membership in its range is equivalent under deterministic logspace truth-table reductions to the ordinary bit $F(x)=T^{\ell(x)}(x)\bmod2$. The observation compares endpoint size to a threshold. There is no change to the trajectory.

For the easy direction only $h,h-1$ can witness membership of $h$, omitting zero. Recover every departure bit up to their deadlines by nonadaptive ordinary parity queries as in [Displacement §2](Displacement.md), then recover both endpoints by the affine sum in logspace.

For the converse, fix positive binary $z$, unary $s\ge1$ and $1\le r\le s$. We give a single range query testing $Q_s(z)<r$. Put $L=4(s+1)$ and let $N$ be the first multiple of four at least $L$ such that
$$
 Z=3^{(N-L)/2+r}/2^{3N/4}\ge2.
$$
Increasing $N$ by four multiplies $Z$ by $9/8$. At $N=3L$ we have $Z\le(243/512)^{L/4}<1$. Thus $3L+4\le N=O(L)$ and $2\le Z<9/4$.

Set $m=N-L$, $b=N/4+L$. Choose an integer $y$ with
$$
 \tfrac34 2^b\le y<\tfrac78 2^b,\qquad
 1+3^{m/2}y\equiv 2^{L-s}z\pmod{2^L}.
$$
The interval contains a full residue system and the multiplier is odd. All choices are deterministic logspace by uniform integer arithmetic, using the first representative from the lower endpoint. The inverse of an odd $a$ modulo $2^L$ is the sum of $(1-a)^j$ for $0\le j<L$.

Set $h=1+2^m y$. Both $h,h-1$ have length $5N/4$. In $m$ steps the former follows the parity of the cycle through 1 to $Y=1+3^{m/2}y$, the latter halves to $y$. The last $L$ steps on $Y$ start with $L-s$ even departures, then match $z$ for $s$ steps. Writing $q=Q_s(z)$,
$$
 T^N(h)/2^N=3^{q-r}Z(y/2^b)+(3^q/2^L+E)/2^N,
 \qquad 0\le E\le(3/2)^L-1.
$$
The error is below $1/4$. The main term is at least $3/2$ for $q\ge r$ and at most $21/32$ otherwise. Meanwhile $T^N(h-1)\le(3/2)^L(y+1)\le(3/2)^L2^b<2^N$. Thus the predecessor never fills the possible gap at $h$, and $h\in J(\mathbb N_{>0})$ iff $q<r$.

All queries are independent. Recover the counts for $s=\ell(z),\ell(z)+1$ and subtract to obtain $F(z)$. This does not prove P-hardness or replace the batch by a single many-one query for $F$.

## Robustness and a single length readout

In fact the additive error is at most $2(3/16)^L<1/32$. Thus the tested endpoint is always below $(11/16)2^N$ or at least $(3/2)2^N$. Equality $Q_s(z)=r$ is equivalent to the endpoint having **exactly $N+1$ bits**, since the main term at equality is below $63/32$ and for $q>r$ it is at least $9/2$.

Fixing just $r=1$ suffices to recover the whole count from a **single** endpoint bit length. For each possible count $q$, put $A_q=3^{q-1}Zy/2^b$. The endpoint divided by $2^N$ lies in $[A_q,A_q+1/32]$. We have $A_0\ge1/2$ and $A_{q+1}=3A_q>2(A_q+1/32)$. No two of these intervals can intersect the same dyadic bin. Enumerate $q=0,\ldots,s$ and find the unique interval intersecting the bin given by the length. These are logspace comparisons of rationals of polynomial bit length. Two such length queries suffice for the ordinary parity bit.

**Replay.** Run **python3 -B check_range.py** for 8,194 threshold queries covering every residue through $s=9$.
