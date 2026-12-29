# Counting scattered returns near the height of a launch

**Explore · PROPOSED.** We use the local box costs from
[Boxes §§3–4](../escape-dec29/Boxes.md) and the classical
finite-place Subspace Theorem as in [Omission §4](../tilted-compression/Omission.md).
The changes are a projection argument for the **differences**
of two words, and a recursion that spends only a specified
number of coordinates. In particular we count original
launches even if several have the same terminal state.

## 1. Result

Use $T(2u)=u,\ T(2u+1)=3u+2$ and binary logarithms.
Sample the $2^L$ launches $x=u+D z$, $0\le z<2^L$,
where $u\ge1$ is arbitrary and $D$ is odd of size $2^{O(L)}$
supported on a fixed finite set of primes. Fix
$$
                       C>b>569/126=4.515873\ldots .
$$
There is a $\delta>0$ such that at most $O(2^{.9079L})$
launches have the following property. Before the first drop
below $x2^{-\delta L}$ and through time $\lfloor CL\rfloor$,
the trajectory spends at least $bL$ dates at heights at most
$x2^{\delta L}$. Equivalently one can use **some**
$N\le CL$ and require
$$
    \min_{j\le N} T^j x\ge x2^{-\delta L},\qquad
    \#\{0\le j\le N:T^j x\le x2^{\delta L}\}\ge bL .             \tag{1}
$$
For instance one can count dates at heights in $[x,2x]$
before first strict descent in the first $100L$ steps,
requiring at least $4.52L$ such dates. The times can have
arbitrary gaps. There is no upper height restriction during
the gaps. Uniformity is in the location of the progression.
The proof gives no effective $\delta$ or onset.

An equivalent version for the proof uses
$\Delta_j=\gamma J_j-j$, where $\gamma=\log 3$ and $J_j$
counts odd departures. Require $\Delta_j\ge-\delta L$
through $N$, and at least $bL$ dates with $\Delta_j\le\delta L$.
This version implies the physical statement upon shrinking
$\delta$. Indeed discard at most $2^{L/2}$ small starts,
and on the remaining paths in (1) the sum of logarithmic
corrections is $O_C(L 2^{-L/2+\delta L})$.

## 2. A counting lemma for coordinate projections

Let $\mathcal F\subseteq\prod_{i=1}^m A_i$ be a nonempty
finite family, $A_i\subset\mathbb Z$ finite, and $B$ a
positive integer. Suppose that on *any* $B$ coordinates
the projection restricted to $\mathcal F$ and the projection
restricted to its **set of differences** $\mathcal F-\mathcal F$
have fibers of size at most $K\ge1$. Multiplicities of a
difference as a pair do not enter this hypothesis. The
property persists under passing to a subset and then
projecting to a smaller list of at least $B$ coordinates.

Use the functions $P_0(A)=\log |A|$ and the recursion of
[Boxes (1)](../escape-dec29/Boxes.md), with choices
$s_0=2,3,3,5,7$ in that order. Write $\tau_j$ for the value
at step $j$ and put $L_0=1$, $L_j=L_{j-1}+1-\tau_j$.
For clarity, at each step we need just
$$
 \begin{aligned}
  2P_j(A)&=(1-\tau_j)\log|A|+R_j(A),\\
  \sum_{d:A[d]\ne\varnothing} 2^{P_{j-1}(A[d])/\tau_j}
          &\le 2^{R_j(A)/\tau_j},\qquad
                         A[d]=\{a\in A:a-d\in A\}.
 \end{aligned}                                                    \tag{2}
$$
The second inequality is Hölder applied to the box counts.
Take $B$ a multiple of 630. All the $\tau_j B$ are integers:
$$
       (\tau_1,\ldots,\tau_5)
           =(1/2,1/3,5/18,19/90,17/105),\qquad L_5=569/126.
$$
Then whenever $m\ge L_j B$,
$$
          \log|\mathcal F|
             \le {B\over m}\sum_{i=1}^m P_j(A_i)+O_j(\log K).      \tag{3}
$$

For $j=0$ project to a uniform set of $B$ coordinates and
average the log bound. For the induction write $\tau=\tau_j$.
Fix $S$ of size $(1-\tau)B$ and let $O$ be its complement.
If $M_d$ counts ordered pairs in the family with vector
difference $d$, Cauchy on the fibers at $S$ gives
$$
       |\mathcal F|^2\le
          \prod_{i\in S}|A_i|\ \sum_{d:d_S=0} M_d.                \tag{4}
$$
For each represented $d$ with $d_S=0$, first members belong
to $A_i[d_i]$ at every coordinate. The first member determines
the second given $d$. Project the first members to $O$, losing
a factor at most $K$ since $|O|\ge L_{j-1}B\ge B$. By induction
$$
     \log M_d\le {B\over |O|}\sum_{i\in O}P_{j-1}(A_i[d_i])
                                                    +O_j(\log K).
$$
The first term equals the expectation over a uniform
$T\subset O$ of size $\tau B$ of
$\sum_{i\in T}P_{j-1}(A_i[d_i])/\tau$. For each fixed $T$,
the values $d_T$ determine $d$ up to $K$ choices by the
difference hypothesis on $S\cup T$. Sum the geometric means
over $d$, bounding by the geometric mean of sums by Hölder.
Equation (2) then gives
$$
     \log\sum_{d:d_S=0}M_d
       \le \mathbb E_T\sum_{i\in T} R_j(A_i)/\tau +O_j(\log K)
       ={B\over |O|}\sum_{i\in O} R_j(A_i)+O_j(\log K).
$$
Insert this in (4), average in $S$ and use (2) to get (3).
The proof uses no consecutive-coordinate assumption.

## 3. Producing a common list of blocks

Suppose the $\Delta$ version fails. We could then take
$L\to\infty$, tolerances tending to zero and families of
size at least $2^{.9079L}$ fulfilling that test. Freeze
$N$ and the odd counts on a grid of spacing
$\lceil\sqrt L\rceil$, including $N$, at cost $2^{o(L)}$.
After passing to a subsequence $N/L\to T\in[b,C]$.
The linearly interpolated functions $\Delta_{\lfloor tL\rfloor}/L$,
extended constantly past $N/L$, have a common uniform limit
$F$ on $[0,T]$ along a further subsequence. This follows
from their bounded slopes and the shared grid counts.
Then $F\ge0$, $F(0)=0$, and the closed set
$$
                         Z=\{t\in[0,T]:F(t)=0\}
$$
has Lebesgue measure at least $b$. For the last conclusion,
cover each qualifying date by its unit grid cell of length
$1/L$. Up to $o(1)$ length they are all in
$\{F\le\epsilon\}$ for every fixed $\epsilon>0$ eventually.
Use continuity of measure from above.

Choose a sufficiently large but **fixed** multiple $B$ of
630. Translation continuity in $L^1$ implies
$|Z\cap(Z-1/B)|>569/126$. Hence on a grid with step $1/B$
and suitable shift there are at least $m=L_5 B$ elementary
intervals having both endpoints in $Z$. Indeed the mean
number is $B|Z\cap(Z-1/B)|$ over a uniform shift in one
mesh interval. We can choose the selected endpoints strictly
inside $(0,T)$ since the bad boundary shifts have measure
zero. Use exactly $m$ such intervals. Round their endpoints
down in units of $1/L$. Stop at the last right endpoint $N'$
in integer dates. Retain the $m$ selected intervals, filling
in any gaps from zero to $N'$ by additional single pieces.
They partition the prefix, sharing only endpoints. Freeze
the odd counts through all endpoints at polynomial cost.

For **every** piece $i$, gap or retained, of length $\ell_i$
and weight $q_i$,
$$
      \gamma q_i=\ell_i+o(L),\qquad
      \Delta_{\rm end}-\min_{\rm piece}\Delta=o(L).
$$
The second fact uses nonnegativity of $F$ throughout.
In particular the integer offset $D_i$ of the piece, defined
by $2^{\ell_i}x_{\rm end}=3^{q_i}x_{\rm start}+D_i$,
lies in $[0,2^{\ell_i+o(L)}]$ by summing its affine terms.
At a retained coordinate $\ell_i=L/B+O(1)$.

## 4. Why the projections work also for differences

Let $\mathcal F$ consist of the retained offset vectors
of these launches. With $s_i$ the starting date of a
piece and $r_i$ the cumulative count through its end,
every full vector (gaps included) satisfies
$$
                  u+Dz+\sum_i 2^{s_i}3^{-r_i}D_i
                                    =0\pmod {2^{N'}} .             \tag{5}
$$
The rational terms have odd denominators. The following
argument applies both to these vectors and to their pairwise
differences, using the difference of the two indices $z$ in
the second case. It proves that any $B$ selected coordinates
determine the **whole** vector, gaps included, to within
$2^{o(L)}$ possibilities in either set. It also bounds the
number of launches giving any one retained vector.

After the $B$ coordinates are specified, all remaining
coordinates have lengths totaling $N'-L+O_B(1)$. Their
integer values are bounded in modulus by $2^{\ell_i+o(L)}$.
In each remaining coordinate partition the possible
integers into consecutive bins with at most $2^{e_i}$ elements,
where $e_i=\max(0,\lfloor\ell_i-\zeta L\rfloor)$ for
any small fixed $\zeta>0$. At most
$2^{O_B(\zeta L)+o(L)}$ product bins suffice. We claim
uniqueness of the remaining coordinates in each product bin.
Indeed comparing two possible completions in a bin yields
$$
          Dv+\sum_i 2^{s_i}3^{-r_i}h_i=0\pmod{2^{N'}},
          \qquad |v|\le2^{L+1},\quad |h_i|<2^{e_i}.
$$
When any $h_i$ is nonzero the terms containing them have
distinct two-orders below $N'$, so no nonempty subset of
them sums to zero. Each nonempty subset with last index $j$
has $\sum e_i\le\gamma r_j-\zeta L+o(L)$ on it by the
endpoint counts and $e_j>0$. Also $\sum_i e_i\le
N'-L-\zeta L+O_B(1)$ over the unknown indices. Thus exactly
the two applications of [Omission §4](../tilted-compression/Omission.md)
(or [SEPARATED (4)][sep]) apply. At three each such partial
sum has norm at least $2^{\zeta L-o(L)}$, so none equals an
integer. At two the whole sum with $v\ne0$ has norm at least
$2^{-L-1-\sum e_i-o(L)}>2^{-N'}$, a contradiction. The case
$v=0$ follows immediately by two-orders. The stride is
absorbed at its fixed primes as there. The proof handles both
two-vector and four-vector differences without treating any
unobserved gap as a known digit.

On knowing the whole vector in (5), the index $z$ is
unique since $D$ is odd and $N'\ge L$. Letting $\zeta$
decrease to zero establishes the projection claims.

## 5. Summing the local costs

At a retained coordinate take $A_i$ to be the allowed
integer offsets at that length and grade. The local proof
in [Boxes §3](../escape-dec29/Boxes.md) uses only
$q_i/\ell_i\to1/\gamma$, fixed moment parameters and
$\ell_i\to\infty$. Thus by its checked table
$$
                    P_5(A_i)\le (.90789+o(1))\ell_i .
$$
Now (3) with $K=2^{o(L)}$ gives
$\log|\mathcal F|\le .90789L+o(L)$. Including the fiber
loss and all earlier choices contradicts the original
family size. This proves (1).

The conclusion leaves open a path which promptly rises
out of the band and does not return on this horizon. It
also permits individual long returns within it. No
pointwise stopping bound follows.

[sep]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/slopes/SEPARATED.md
