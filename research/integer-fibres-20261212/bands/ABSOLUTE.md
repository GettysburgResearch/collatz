# Fair words on short bands counted from the units bit

**PROPOSED written theorem using the iterated sumset theorem of
[PR 230, SUMPRODUCT §6](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/SUMPRODUCT.md).**
There is also a [second written proof of this input](https://github.com/GettysburgResearch/collatz/blob/340b1e0a636c82dc8d0db9bf4370b99844e1f7f5/research/pointwise-20261212/sums/SATURATION.md).
The results here are conditional on the validity of that proposed
theorem. They use [Rudolph's rigidity theorem](https://doi.org/10.1017/S0143385700005629)
for the circle.

All logs are binary. Take $T(2v)=v$, $T(2v+1)=3v+2$ and
$N$ consecutive **distinct positive** shortcut states $x_i$ with
$$
 \log x_i=L+o(L)\quad\text{uniformly},\qquad
 \log N=a L+o(L),\qquad 0<a\le 1,\qquad L\to\infty .
$$
Write $D=\log(\max_i x_i/\min_i x_i)=o(L)$. Number binary
positions from zero at the right. Choose **any** interval $[A,A+W)$
of integer positions with
$$
        A\ge0,\qquad W\to\infty,\qquad A+W\le(1-\eta)L
$$
for a fixed $0<\eta<1$. This is an absolute interval, common
to the states regardless of the positions of their leading ones.

* If $(D-A)_+=o(W)$, then for any fixed word w, its frequency
  within this band converges in probability to $2^{-|w|}$ on a
  uniformly sampled **odd** state. Read words from high to low.
  This holds in particular on any fixed-ratio height range with
  an arbitrarily slowly growing band, even if $A=0$.
* The same conclusion for **all** the indicated bands, with no
  comparison of A to D, holds if the local parity laws along the
  shortcut path converge to an ergodic stationary law.
* With neither extra hypothesis, the limiting digit distribution
  averaged over the band and odd states has a Haar component of
  mass at least $\alpha=\log_3 2$, in the precise sense below.

For example, if $A$ is bounded below by a fixed positive fraction
of L the first assertion always applies. A choice of one interval
per path is allowed throughout. No simultaneous conclusion over
every possible interval for a single sampled state is asserted.
The estimates concern growing bands and do not specify the law
at the units bit or the parity itinerary. Compare the leading
interval results in [SIMPLE](https://github.com/GettysburgResearch/collatz/blob/340b1e0a636c82dc8d0db9bf4370b99844e1f7f5/research/pointwise-20261212/rotation/SIMPLE.md)
and the measure setup of [tame_orbits, rStation 170](https://rstation.ai/problems/collatz/papers/170).

## 1. The limiting circle law

Use $\gamma=\log 3$ and $\delta=1-\alpha$. On every interval
of $s=O(L)$ steps within the path, the odd count q satisfies
$$
        |\gamma q-s|\le D+o(1).                                    \tag{1}
$$
Indeed the total correction to the multiplicative log formula is
$O(\sum_i 1/x_i)$. For the full path this may be $o(L)$ rather
than $o(1)$ when $a=1$, by the harmonic sum over distinct
integers in the height range. We only need (1) with $o(1)$
on intervals of $O(L)$ steps, where it follows directly from
the lower height bound. In particular the number of odd states
is $(\alpha+o(1))N$ in every case.

Sample an odd state i uniformly, and independently an integer
$b\in[A+1,A+W]$ uniformly. Pass to a weak limit $\mu$ of the
laws on the circle of
$$
                           z(i,b)=\{x_i/2^b\}.
$$
This law is invariant under doubling, by shifting b by one.
It is also invariant under tripling. Indeed if the next odd state
is at gap g, then $z(i+g,b-g)$ is within $2^{-b}$ of $3z(i,b)$
on the circle by the odd equation. The omitted last odd date
has vanishing mass, and the average g is bounded by (1) and
the odd count. Hence shifting b by the gap changes the average
of a bounded test by $O(1/W)$ times its sup norm. The phase
error tends to zero in probability.

Write m for Haar probability on the circle. By joint ergodic
decomposition, [Rudolph's theorem](https://doi.org/10.1017/S0143385700005629)
and affinity of entropy under invariant decompositions we have
$$
                 \mu=(1-z)m+z\nu,\qquad 0\le z\le1,                \tag{2}
$$
where $\nu$ has zero doubling entropy if $z>0$. We will prove
$z\le\delta$ in general and $z=0$ under either extra hypothesis.

When $\mu=m$, the corresponding digit statement holds in
probability over odd states. In fact the random empirical
probability
$W^{-1}\sum_b\delta_{z(i,b)}$ has every limiting distribution
supported on doubling-invariant measures, by telescoping on
continuous tests. Its barycenter is m. Ergodicity of m for
doubling makes it an extreme point, so this limiting distribution
is the point mass at m. A fixed binary word is tested by a
dyadic arc with m-null boundary. Ignoring the bounded number
of positions where the word would cross the band edge gives
the assertion.

## 2. Freezing readings at many endpoints

Suppose $z>0$. For each large integer u, a union of $2^{o(u)}$
open arcs of length at most $3\cdot 2^{-3u}$ has $\nu$-mass
$1-o(1)$. Indeed the dyadic partition at depth $3u$ has
entropy $o(u)$. Retain cells with information smaller than
$\epsilon_u u$ for $\epsilon_u\downarrow0$ sufficiently
slowly, and enlarge each retained cell to an open arc. This
works for atoms at dyadic endpoints too.

By weak convergence and a slow diagonal choice take $u\to\infty$,
$u=o(L)$, so this union has mass at least $z-o(1)$ in the
actual average. Discard $o(W)$ positions at the low end if
needed so $b\ge 3u$ throughout. Under the first extra hypothesis
we can also require $b\ge D+3u$ throughout the retained interval,
since $(D-A)_+=o(W)$. One retained b has at least
$(\alpha z-o(1))N$ **good** odd dates where $z(i,b)$ belongs
to the union. Fix this b. Set $M=2^b$ and take
$$
    x_i=M V_i+r_i,\qquad 0\le r_i<M,\qquad
    l=\lceil\log\max_i x_i\rceil+1-b.
$$
Then $l=L-b+o(L)\ge \eta L/2$ eventually.

For any fixed $0<d<z$, a positive fraction of length-l windows
of steps contain at least $\alpha d l$ good dates, by averaging
and losing only $O(L)$ boundary starts. In each such window
take consecutive blocks of u steps with a possible shorter
last block. If a block has at least two good departures, select
the interval of steps from its first good date up to but
excluding its last. Split the block there into one selected
and up to two other pieces. Other blocks stay in one piece.
The number of pieces is $O(l/u)$, each of length at most u.
The selected pieces contain at least $\alpha d l-o(L)$ odd
departures, since at most one good date per block is missed.

For a piece $[t,t+s)$ of odd count q let
$$
\begin{split}
 2^s x_{t+s}&=3^q x_t+C,\qquad
             0\le C,\qquad C+2^s\le 2^{s-q}3^q,\\
 K&=2^s V_{t+s}-3^q V_t,
       \qquad M K=3^q r_t+C-2^s r_{t+s}.                           \tag{3}
\end{split}
$$
The carry bound follows by induction. Appending an even step
leaves C fixed and doubles its upper budget. Appending an odd
step replaces C by $3C+2^s$ and triples the budget for $C+2^s$.

Freeze all piece boundaries, selection flags and grades q.
On selected pieces freeze K as well. There are $2^{o(L)}$
possible such records. For the selected K, record the two arcs
containing the endpoint remainders divided by M, splitting
wrapping arcs at zero. Each pair allows only $O(1)$ integers K,
since $(2^s+3^q)3\cdot 2^{-3u}=o(1)$ and
$C/M\le 3^u/M=o(1)$. Thus the cost is $o(u)$ per selected
piece. The other information costs $O(\log(2+u))$ per piece.

Consequently we obtain a family E of $2^{aL+o(L)}$ distinct
initial integers with one common record. We will use that
for every $\kappa>0$, some **fixed** integer j has
$$
                     |j E|\ge 2^{(1-\kappa)L}                     \tag{4}
$$
eventually, with $jE$ the integer sums of j members of E.
This is precisely the iterated sumset theorem cited at the
start when $0<a<1$. For $a=1$ it is immediate with $j=1$.

## 3. Counting the sums

Fix any positive integer j. For a tuple of j paths from E,
record the sum of the initial remainders and the sums of K
on the unselected pieces. These data determine the sum
of the initial V's modulo $2^l$. Indeed all the piece equations
for V add on the common clock, including the selected K's.
Subtract two realizations and concatenate. The coefficient
on the initial difference is odd. Since each initial V is
in $[0,2^l)$, at most j lifts suffice. The initial remainder
sum uses $b+O_j(1)$ bits.

In general each unselected piece needs at most
$s+(\gamma-1)q+O_j(1)$ bits for its sum of K's, by (3) and
$|K|\le 3\cdot 2^{s-q}3^q$. A selected piece saves at least
$\gamma q$ of this budget since $s\ge q$. Thus, by (1),
$$
 \log |j E|\le b+(1+(\gamma-1)\alpha)l
                -\gamma\alpha d l+o(L)
             = b+(1+\delta-d)l+o(L).                             \tag{5}
$$
If $z>\delta$, choose $d>\delta$. The right side is then
smaller than L by a fixed positive multiple of L for every
fixed j, contradicting (4). This proves the third assertion.

## 4. Real cells give the full Haar law

Suppose now that $b\ge D+3u$. We improve the price of every
unselected piece to $s+O_j(1)$ bits, at an additional cost
$O_j(1)$ per piece, including the selected ones.

Index the cuts from the window start. At a cut t let
$h_t=3^{q(t)}2^{-t}$ where $q(t)$ is the common preceding odd
count. With $h_*=\max_t h_t$ over cuts define
$$
             w_t=M h_t/h_* .
$$
Equation (1) gives $M 2^{-D-o(1)}\le w_t\le M$. On the current
piece set $P=2^s$, $Q=3^q$ and $w=w_t$, $w'=w_{t+s}$.
Then $Qw=P w'$ and $C\le P w'$ by (3), since
$w'\ge 2^{3u-o(1)}$. Partition sums of remainders at each
cut into half-open intervals of width $w_t$. The initial
interval is already known from the exact initial remainder sum.

Compare two tuples in one incoming interval, writing
$R,R',K_*,C_*$ for the differences of their sums of incoming
remainders, outgoing remainders, K's and C's respectively.
Then
$$
  P R'+M K_* = Q R+C_*,\qquad
       |R|\le w,\quad |R'|\le j M,\quad |C_*|\le j P w' .
$$
Hence $|K_*|\le(1+2j)P$ by $Qw=P w'\le P M$.
If $K_*=0$, we also have $|R'|\le(1+j)w'$.
Thus in forward order there are $O_j(2^s)$ choices of a
sum of K's when it is unknown, and once that sum is known,
only $O_j(1)$ choices for the outgoing interval. The latter
bound is essential when D grows. Paying for a fresh unrestricted
incoming interval on every piece could lose the saving.

The price becomes
$$
                \log |jE|\le b+l-\alpha d l+o(L).
$$
Here the selected lengths are at least their odd counts.
Any $d>0$ gives the contradiction to (4), proving the first
assertion.

## 5. A second route when the local clock is ergodic

Under the second extra hypothesis the limiting parity law has
mean $\alpha$. For a fixed positive integer u the average
over dates t of
$$
        R(t,u)=\max_{0\le v\le u}
              |\#\{i\in[t,t+v):x_i\ \text{odd}\}-\alpha v|
$$
converges to the expectation for the limiting law, omitting
incomplete windows. This expectation is $o(u)$ as $u\to\infty$
by the ergodic theorem, taking the maximum of partial errors
and using bounded convergence. Choose u in §2 slowly enough
to retain this estimate. This argument only requires that
almost every ergodic component have the same mean $\alpha$.

By averaging over window starts, the sum of $R(t,u)$ over
their full u-block starts is $o(L)$ for all but a vanishing
fraction of launches. Keep only such launches before freezing
the data. On a piece inside a full block starting at t, every
suffix count differs from $\alpha$ times its length by at most
$2R(t,u)$. Expanding C as the sum over odd dates gives
$$
                |K|\le (u+2)2^{s+2\gamma R(t,u)}.
$$
Indeed a term in C at offset i is $2^i$ times three to
the number of subsequent odd steps. The same bound controls
the two other terms of (3) after division by M. For each
window the total excess above s in these prices is $o(L)$,
including the $O(u)$ final short block. To apply a common
bound on each piece, freeze also the integer ceilings of the
block $R(t,u)$ values, at cost $o(L)$.

The count is now the same as at the end of §4, without using
the comparison of b to D. This proves the second assertion.

## Verification boundary

[Absolute.lean](Absolute.lean) proves the carry bound in (3) for
arbitrary binary words and the real cell comparison of §4.
Run `lean -DwarningAsError=true Absolute.lean` with Lean and
Mathlib 4.36.0. The command `python -OB check_absolute.py`
checks 32,767 binary words and 115,065 pair sums, including
1,252 branching input cells. The measure theory, entropy,
asymptotic counts and application of the cited sumset result
remain written mathematics.
