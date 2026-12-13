# A charge for missing intervals in variable-height trajectories

**Proposed written theorems.** Use binary logs, $\gamma=\log 3$
and $c=\gamma-1$. Consider two integer trajectories indexed by
$a=1,2$, with arbitrary binary exponents and integer terms
$$
    2v^a_{j+1}=3^{e^a_j}v^a_j+k^a_j,\qquad
                    q^a_j=\sum_{h<j}e^a_h .
$$
The main example is the shortcut Collatz map $T$ with
$e_j=v_j\bmod 2$ and $k_j=e_j$. Other examples include integer
quotients by a power of two with rounding. In particular
**the branch need not be the parity of the integer being observed.**

Let $L\to\infty$, assume $O(L)$ steps, $|v^a_0|\le 2^{O(L)}$
and $|k^a_j|\le 2^{o(L)}$ uniformly. Take a fixed number J of
nonempty read intervals
$$
       [s_i,t_i),\quad n_i=t_i-s_i,\quad
              0\le s_1<t_1\le s_2<\cdots\le s_J<t_J .
$$
Require the cumulative odd counts at all interval boundaries
to coincide between the two paths. Require **only** equality
of the following integer for the two paths on each read interval,
where $q_i=q^1_{s_i}=q^2_{s_i}$ hereafter denotes the common
boundary count with the interval as subscript.
$$
 C_i^a=2^{n_i}v^a_{t_i}-3^{q^a_{t_i}-q_i}v^a_{s_i}
     =\sum_{s_i\le j<t_i} 2^{j-s_i}3^{q^a_{t_i}-q^a_{j+1}} k^a_j .
$$
For the ordinary path a common parity word on each interval suffices.
For the gap preceding interval i put
$$
 D_i=\max_{a=1,2}\ \max_{t_{i-1}\le j\le s_i}
             \{\gamma(q_i-q^a_j)-(s_i-j)\}\ge 0
                     \qquad (2\le i\le J).
$$
This is the largest log multiplier of a final part of that gap.
If $v^1_{s_i}\ne v^2_{s_i}$ at all the readings then
$$
 \boxed{\displaystyle
   \sum_{i=1}^J n_i\le \log |v^1_{s_1}-v^2_{s_1}|
                             +\sum_{i=2}^J D_i+o(L).}              \tag{1}
$$
The error is uniform in the sequential sense with the fixed
bounds indicated. In particular a gap which never finishes above
any earlier point in its *affine* log height costs nothing.
The length or variation inside a read interval contributes
**no** error beyond the stated $o(L)$.

The proof uses the [rational Subspace Theorem with finite
places, Evertse–Ferretti §1.1](https://math.leidenuniv.nl/reports/files/2010-17.pdf#page=2).
In particular it gives no rate when J grows. The related
[PR 234, Interior §4](https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/bands/INTERIOR.md)
works with readings of rounded states at comparable heights
and a floor for the whole segment. See also
[PR 234, Short Blocks §1](https://github.com/GettysburgResearch/collatz/blob/85e0e791ee2021a2570f1882660a49d38cb4b568/research/integer-fibres-20261212/cycles/SHORT_BLOCKS.md)
and [linear spread](RANK_SPREAD.md). Here we attach the cost at
infinity to the **immediately preceding gap** even when there
has been a rank loss. This permits arbitrary oscillations of the
heights. Sections 2 and 3 give a local restriction on information
and §4 applies the estimate to [negative periodic readings](READ_EXITS.md).

## 1. Pair separation

Let $Q=q_J$ and take the integer vector of nonzero entries
$$
       z_i=2^{s_i}3^{Q-q_i}(v^1_{s_i}-v^2_{s_i}).
$$
It has size $2^{O(L)}$. Equality of $C_i$ and of the boundary
counts gives $2^{n_i}\mid v^1_{s_i}-v^2_{s_i}$. Thus
$$
                |z_i|_2\le 2^{-t_i},\qquad
                |z_i|_3\le 3^{-Q+q_i}.
$$
On each path $2^j3^{-q^a_j}v^a_j$ has increment
$2^j3^{-q^a_{j+1}} k^a_j$. Its total increment on a read
interval is identical for both paths. In particular the
subtraction of adjacent vector entries leaves only the two gap
sums, and hence
$$
       |z_i-z_{i-1}|\le 2^{s_i}3^{Q-q_i}2^{D_i+o(L)} .            \tag{2}
$$
This holds automatically on a gap of length zero.

Suppose (1) fails by a fixed positive multiple of L along a
sequence. Take a rational subspace of least dimension d containing
infinitely many of its vectors, passing to that subsequence.
Form E and F by taking greedy bases of the coordinate linear
forms on this space, E in order and F in reverse order. None
of these J forms is zero on the space. One has
$$
          \sum_{i\in F}t_i-\sum_{i\in E}s_i
                                \ge\sum_i n_i .                  \tag{3}
$$
Indeed each unit of the gap immediately preceding i contributes
the sum of the ranks on $[1,i)$ and $[i,J]$ minus d,
which is nonnegative. Each unit inside interval i contributes
the sum of the ranks on $[1,i]$ and $[i,J]$ minus d, which is
at least one since the i-th form belongs to both spans.

At 2 use F, and at 3 use E. At infinity take the first
coordinate and $z_i-z_{i-1}$ for every $i\in E$ except 1.
This really is a basis. Even if $i-1\notin E$, the previous
coordinate is in the span of the earlier E forms. These are
fixed rational bases, with integer inputs in E coordinates.
The log of the product of absolute values is at most
$$
  \log|v^1_{s_1}-v^2_{s_1}|+
    \sum_{i\in E\setminus\{1\}}D_i+
    \sum_{i\in E}s_i-\sum_{i\in F}t_i+o(L).
$$
By (3) and the assumed failure it is below $-\delta L$ for
some fixed $\delta>0$. This contradicts minimality by the
Subspace Theorem. Indeed vectors of size at most $2^{O(L)}$
with that product bound lie in finitely many proper rational
subspaces, with bounded vectors harmless if $d>1$. At $d=1$
use the product formula directly. This proves (1).

## 2. A local information restriction

Take one path of N steps as above, $L=\log N$, integer readings
$|v_j|\le 2^{B L+o(L)}$ with B fixed. Assume each possible
value of $v_j$ occurs on at most $2^{o(L)}$ dates. Apart from
the path length, keep the bounds on $e_j,k_j$. For example take
N distinct consecutive shortcut departures bounded by $N^B$,
allowing the actual next state too.

Fix $\lambda>0$, set $n=\lfloor\lambda L\rfloor$, and for each
length n block beginning at j form the record
$$
      R_j=\left(q_{j+n}-q_j,\ 2^n v_{j+n}
                         -3^{q_{j+n}-q_j}v_j\right).
$$
Set $I_j=-\log\Pr(R=R_j)$ using a uniformly sampled complete
block. Use $D_j$ in this section for the largest log multiplier
on any final part of the **whole** block beginning at j, including
its empty suffix. Then with expectation over the same j we have
$$
 \boxed{\displaystyle
     \mathbb E\min\left((B+\lambda)\frac{I_j}{n},
                                      1+\frac{D_j}{n}\right)
                                                \ge 1-o(1).}     \tag{4}
$$
One can replace $I_j$ by any code price determined by $R_j$
with $\sum_R 2^{-I(R)}\le1$, allowing infinite prices.
For example in the shortcut case use any code on the whole
parity word, which determines and is determined by the record.
For the converse, the record gives the residue of $v_j$ modulo
$2^n$, which determines that word. More generally one may use
a code on any refinement of the record.

The clipping in (4) matters. For instance, suppose in an
iterated limit $N\to\infty$, $\lambda\downarrow0$ the mean
$D_j/n$ tends to zero. Then for every $\epsilon>0$ the fraction
of dates with $I_j/n\le 1/B-\epsilon$ tends to zero. Indeed the
negative contribution to the expectation of the minimum minus
one must be paid by the positive part, at most $D_j/n$. More
generally only the dates with positive terminal ascent can pay
for low information on other dates.

**Proof.** Fix $\zeta>0$ and a positive integer K, all independent
of N. For any list of K consecutive nonoverlapping n-blocks,
read a block if
$$
               n-(B+\lambda)I_j\ge -D_j .
$$
Write $W_j$ for n if read, $-D_j$ otherwise. Starting at the
first block make a cut as soon as the sum of the W's since the
previous cut (or since the start) first reaches $(B+\zeta)L$.
Start adding afresh after each cut. A completed part has sum
at most $(B+\zeta+\lambda)L$ and the remainder has sum less
than $(B+\zeta)L$.

For each completed part record the read set, all block counts
and all $D_j$ as well as the chosen readings. All except the
readings cost $O_K(\log L)$ bits, as a $D_j$ can be specified by
a length and an odd count. Include the number of blocks as well.
For any two matching lists, the gap price in (1) is at most the
sum of the $D_j$ on the unread blocks. In fact any suffix of
a concatenation uses at most one suffix from each block, and
the block maxima agree between the lists. Thus (1) would give
$$
              (B+\zeta)L\le B L+o(L)
$$
unless some read starts have equal v. In particular a fixed
list has at most $K 2^{o(L)}$ possible initial dates. Compare
all of them to one representative, and use the multiplicity
bound on v at the common offset of an equality. The contradiction
is uniform because K is fixed.

The products of code weights over any fixed read set sum to at
most one over its records. Consequently for $0<\tau<1$ the
number of possible initial dates of completed parts costing
less than $(1-\tau)L$ in read prices is at most
$2^{(1-\tau)L+o(L)}$. For fixed K these dates are negligible
even after taking all possible offsets of a part within a list.

Take a uniform launch of the K blocks. Apart from that negligible
event, if there are u completed parts,
$$
 \sum_{j\text{ in list}}W_j\le
   u(B+\zeta+\lambda)L+(B+\zeta)L,\qquad
 \sum_{j\text{ read}} I_j\ge u(1-\tau)L.
$$
On subtracting $(B+\lambda)$ times the read price, the left
side becomes the sum of
$\max(n-(B+\lambda)I_j,-D_j)$. Every such maximum lies in
$[-cn,n]$, so the exceptional lists cost $o(Kn)$ in expectation.
Since $u\le Kn/((B+\zeta)L)$, division by Kn gives
$$
 \frac{\mathbb E\max(n-(B+\lambda)I_j,-D_j)}{n}
  \le \frac{\zeta+(B+\lambda)\tau}{B+\zeta}
                  +\frac{(B+\zeta)L}{Kn}+o(1).
$$
In passing to one uniform block we used that each fixed position
in the list has distribution within $O_K(n/N)$ in total variation
of uniform. Let N grow, then K grow, then $\zeta,\tau$ decrease
to zero. This proves (4).

## 3. Examples on physical paths

Consider again N consecutive distinct ordinary shortcut
departures $x_j\le N^B$. Let $M_j$ count odd departures
in the complete length n block at j. Use any events $A_j$
specified by including the parity word in a list of size
$2^{o(n)}$. Equation (4), with only these words assigned
finite price $o(n)$, gives
$$
 \Pr(A_j)\le\frac1n\mathbb E(1_{A_j^c} D_j)+o(1),\qquad
 \mathbb E\left[1_{A_j}(1+cM_j/n)\right]
                                    \le c/\gamma+o(1).           \tag{5}
$$
Indeed $D_j\le c M_j$, and $\mathbb E M_j/n=1/\gamma+o(1)$
by telescoping the log trajectory. The actual extra log terms
are bounded by a constant times $\sum 1/x_j=O(\log N)$.
For example the fraction of all-one blocks of any fixed
length $\lfloor\lambda\log N\rfloor$ is at most
$c/\gamma^2+o(1)$. The first inequality is often much sharper.

Here is a version locating cheap observations without specifying
a parity list. Let $D$ be a positive odd integer, let $b=o(L)$
be a nonnegative integer, and write
$$
       D x_j=2^b V_j+r_j,\qquad -2^{b-1}\le r_j<2^{b-1}.
$$
Then $2V_{j+1}=3^{e_j}V_j+k_j$ with
$$
                  k_j=(3^{e_j}r_j+D e_j-2r_{j+1})/2^b .
$$
The integers $k_j$ are bounded in terms of D and each $V_j$
is used at most $1+2^b$ times. Hence (4) applies with this
same B to codes of the $k_j$ with the exponents, or to their
aggregate integer and total odd count in each n-block.
For the latter record give price $O(\log n)$ to records with
aggregate zero and infinite price to others. This proves the
first inequality in (5) for the event of zero aggregate,
including the possibility of cancellation within a block.

For a version with small but nonzero numbers of changes, suppose
$0\le r\le1/2$ and let $A_j$ be the event of at most $rn$
nonzero k's, with $|k|\le K$ for an integer $K\ge1$. Given their
positions and values we need only the odd counts between those
positions to determine the aggregate, including enough counts
to know the odd total and each remaining odd count just after a
nonzero k. For t such positions choose a nonincreasing list
of $t+1$ counts in $[0,n]$, including the initial total.
There are at most $\binom{n+t+1}{t+1}$ choices. Thus these records
can be covered at cost $(F(r)+o(1))n$ with
$$
 F(r)=h_2(r)+r\log(2K)+(1+r)h_2(r/(1+r)),
$$
where $h_2$ is binary entropy in bits. If $A_j$ is not determined
by the aggregate alone, use the record of the positions, values
and counts as the refinement, giving other outcomes infinite
price. So
$$
 [1-(B+\lambda)F(r)]\Pr(A_j)
      \le \frac1n\mathbb E(1_{A_j^c}D_j)+o(1).                    \tag{6}
$$
This applies also to D or b varying with N whenever K remains
bounded and the height and multiplicity hypotheses hold.

## 4. A consequence for prescribed binary words

[Read exits](READ_EXITS.md) uses (5) to rule out a finite upper
bound on the number of exits per $\log N$ dates in the negative
periodic alternative. Combined with the expanding rational
recurrence theorem this strengthens the fixed-width frequency
bound in that alternative. The argument still permits paths of
every sufficiently large fixed polynomial height exponent.

## 5. Formal scope

With Lean 4.36.0 and Mathlib,
~~~sh
lean -DwarningAsError=true Readings.lean
~~~
checks [Readings.lean](Readings.lean). The statements
`finite_places`, `gap_residual` and `correction_bound`
give the finite arithmetic of §1. The scalar case of
`binary_gain` in [RankSpread.lean](RankSpread.lean) gives (3)
from the rank inequalities, with initial gap $s_1$.
The statements `clipped_prefix` and `cut_estimate` check the
clipping identity and the deterministic bound in §2 in integer
units. For the cut bound take H equal to the score threshold,
and e equal to H plus the block length less the minimum scaled
fee of a paid part. The finite inequality follows also for real
prices by rational approximation, preserving the order of all
the finitely many interval comparisons. Equivalently the
written proof in §2 is already in real units. The Subspace
Theorem argument, code counts and limiting arguments remain
written.
