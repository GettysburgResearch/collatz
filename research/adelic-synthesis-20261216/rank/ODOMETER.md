# A fixed residue obstruction without a length exponent

**Proposed written theorem, independent of the analytic inputs in the
other notes.** Only compactness, basic measure theory and irrationality
of $\log_2 3$ are used. This gives a second way to connect arithmetic
tensor cost and the angular dynamics of an individual orbit. It applies
at fixed digit positions and even to very slowly growing numbers of
observations. The approximation here is by exact agreement on most
entries, without the bounded RMS perturbations in [Hankel](HANKEL.md).

Suppose $N,X\to\infty$ at arbitrary rates, with N consecutive positive
odd states $x_t$, and
$$
       \sum_{t<N} 1/x_t\le N/X,\qquad
           \#\{t<N:x_t\le C X\}\ge\rho N.                        \tag{1}
$$
The states need not be distinct. Take $m\to\infty$ with $m=o(N)$.
Use $A(i,j,t)=x_{t+i+j}$ for $0\le i,j<m$, $0\le t\le N-2m$.
On a cycle one may instead take $m\le N$ with all N dates and
cyclic indices. For a positive integer s let $A_s$ be the residues
of A modulo $2^s$.

**Theorem.** Let $r_s$ be *any* prescribed finite rank bound for
each s. For some fixed $s_0,\delta>0$ depending on $C,\rho$ and
the bound list, all sufficiently large tables have some $s\le s_0$
on which every rational tensor of slice rank $\le r_s$ fails on
at least a $\delta$ fraction of cells. A success at one cell means
the entry minus $A_s$ belongs to $2^s\mathbb Z$. The unsuccessful
cells can be arbitrary rationals.

The same conclusion holds for a list of binary slice rank bounds
on the **individual bits** of A. In particular if $q\to\infty$,
any rational tensor agreeing with A modulo $2^q$ outside a vanishing
fraction of cells must have rational slice rank tending to infinity.
These statements make no assumption on how many different network
terms single out each of the three sides.

## 1. A finite Hankel fact over a residue ring

Fix s. Suppose a cube with l lag choices on each side and an arbitrary
number of dates has an exactly agreeing rational tensor of slice rank
at most r modulo $2^s$. Its entries are necessarily integers. By the
saturated-basis argument of [Triangle §2](TRIANGLE.md), it has an
integer decomposition with at most r singled-out vectors per leg.
Alternatively for a binary table over $\mathbb F_2$ use the given
decomposition directly and take $s=1$ in this calculation.

The lags in the cube are consecutive. Write $H_k$ for the row vector
of observed residues at combined lag k across its dates,
$0\le k\le 2l-2$. In the two lag spaces take integer vectors killing
the corresponding singled-out vectors exactly over $\mathbb Z$.
Each kernel is saturated and has rank at least $l-r$, hence its
reduction modulo two has dimension at least $l-r$. In the binary
case take the two kernels over $\mathbb F_2$. Treat the lag vectors
as coefficient lists of polynomials. The products of the two kernels
span at least $2l-2r-1$ dimensions modulo two when $l>r$. Indeed
choose bases with strictly increasing degrees in each kernel. Pair
the first basis in increasing order with the lowest-degree element
of the second, then the last element of the first with the remaining
elements of the second. The degrees strictly increase throughout.

Contracting the tensor against such a pair shows that the corresponding
linear combination of the $H_k$ belongs to the span of the r singled-
out date vectors over $\mathbb Z/2^s$. The coefficient rows contain
a square minor of size $2l-2r-1$ with odd determinant, invertible
modulo $2^s$. Solving gives
$$
      \#\{H_0,\ldots,H_{2l-2}\}\le 2^{3rs}.                       \tag{2}
$$
All rows lie in the span of at most $2r$ free rows and r date vectors.
This also proves (2) for a single binary digit with s set to one.

If the globally bad fraction tends to zero, partition both lag ranges
into disjoint intervals of a **fixed** length $l>2^{3rs}+r$.
Take a pair of intervals with vanishing fraction of bad cells.
Discard each date containing any bad cell in this block, losing
$o(N)$ dates. Apply (2) to the remaining cube. Two distinct combined
lags now agree on every retained date. Translation back to the
original dates costs $O(m)=o(N)$ entries in the noncyclic case,
none on a full lap. Passing to a subsequence fixes a positive
integer $d_s\le 2l$ with
$$
     x_{t+d_s}=x_t\pmod {2^s}
                  \qquad\text{outside }o(N)\text{ dates}.         \tag{3}
$$
For individual bits obtain periods for those bits and take their
least common multiple through each fixed depth to obtain (3).

## 2. The angular factor forced on finite heights

Suppose the theorem fails. Choose a sequence of tables with error
tending to zero for every fixed depth simultaneously, then diagonalize
to fix (3) for all s. Form the empirical law of the shifted two-sided
sequences of
$$
           (x_t/X,\ x_t\text{ in }\mathbb Z_2)
              \in [0,\infty]\times\mathbb Z_2 .
$$
Pad a finite segment arbitrarily at its ends. Compactness of the
countable product gives a weak subsequential limit invariant under
the shift. Denote its coordinates by $(Y_t,z_t)$. By (1),
$Y_t>0$ almost surely (the fraction below $\epsilon$ is at most
$\epsilon$), and $\Pr(Y_t\le C)\ge\rho$. The inequality
$Y_{t+1}\le 3Y_t/2$ on finite heights implies that the event of
finite height is forward invariant modulo null sets, hence invariant
by stationarity. Restrict and normalize to this positive-mass event.

There $a_t=v_2(3z_t+1)$ is finite almost surely. Indeed on the
clopen condition $3z_t+1=0\bmod 2^k$ the limiting inequality is
$Y_{t+1}\le 3Y_t/2^k$, incompatible with $Y_{t+1}>0$ for all k
at finite $Y_t$. On the clopen conditions for a finite value of
$a_t$ the original affine equation gives exactly
$$
     L_{t+1}=L_t+\gamma-a_t,\qquad
     L_t=\log_2 Y_t,\quad \gamma=\log_2 3 .                        \tag{4}
$$
One may check each real-limit identity by restricting the two
heights to compact subintervals of $(0,\infty)$ and taking their
union. No uniform bound on $a_t$ or log moment is required.

Let $Z=(z_t)_{t\in\mathbb Z}$ and let $b(Z)$ be the lower median
of the conditional law of $L_0$ given Z. These are standard Borel
spaces, so a measurable version exists, finite almost surely.
Stationarity and the invertible shift S imply that the conditional
law of $L_1$ given Z is the law of $L_0$ given SZ. By (4) it is
the translate by $\gamma-a_0$ of the law given Z. Lower medians
commute with translations. Thus
$$
                   e^{2\pi i b(SZ)}=e^{2\pi i\gamma}e^{2\pi i b(Z)}.
                                                                       \tag{5}
$$
The irrational rotation occurs on the *residue process alone*,
even though the actual height coordinate was omitted.

## 3. Contradiction

For each s, (3) and stationarity make the entire residue process
modulo $2^s$ periodic with period $d_s$ almost surely. Project
the modulus-one function in (5) onto the sigma field of that
process. The projection commutes with shift, and its value is
fixed by shift to the power $d_s$. Since $e^{2\pi i d_s\gamma}\ne1$,
the projection is zero. These sigma fields increase to the full
sigma field of Z, contradicting convergence of the projections
in $L^2$ to the function of modulus one. This proves the theorem.

## Scope

The result also forbids approximation by uniformly periodic low
digit tables, with separate periods at every depth. It does not
put the whole angle in any *specified* finite number of low bits.
There is no positive lower bound on entropy from this argument.
A stationary symbolic encoding of an irrational rotation itself can
have entropy zero. A contradiction to Collatz would still need an
upper constraint on residue complexity, or a different argument.
