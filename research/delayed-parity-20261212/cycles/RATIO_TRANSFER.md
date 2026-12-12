# A bound below 0.660 bits for every fixed nontrivial ratio

**PROPOSED, elementary written proof with an integer certificate.**
We count two folded tag words with a specified terminal 3-adic
discrepancy. The ratio can be arbitrarily close to a power of two
in the 3-adics. We give an asymptotic bound for each fixed ratio.
The estimate is uniform over all starting phases and terminal
discrepancies. Its starting length can depend on the ratio.

Let $\gamma=\log_2 3$ and take a positive rational q with
$v_3(q)=0$ which is not a power of two. In fact the same argument
works for distinct real and 3-adic parameters subject to the
nonresonance condition in §1. With $\delta=\log_2 q$, take any
real z and write
$$
 \begin{split}
  f_i&=\lfloor z+i\gamma\rfloor,\qquad
  f'_i=\lfloor z+\delta+i\gamma\rfloor,\qquad k_i=f'_i-f_i,\\
  b_i&=f_{i+1}-f_i,\qquad b'_i=f'_{i+1}-f'_i .
 \end{split}
$$
On $0\le i<n$ take two strings of bits $w,w'$. At each internal
edge with $b_i=1$ require $w_i\le w_{i+1}$, and likewise for
the second string using $b'_i$. Fix $D_n\in\mathbb Z_3$, the
3-adic integers. Count pairs for which we can solve
$$
        2^{b_i}D_{i+1}=3D_i+2^{k_i}(1+w'_i)-q(1+w_i)
$$
backwards with every $D_i\in\mathbb Z_3$. Then
$$
       \boxed{\displaystyle
                 \#\text{pairs}\le 2^{(0.660+o(1))n}.}             \tag{1}
$$
Only the terminal residue modulo $3^n$ enters this test. In
particular the result applies to 3-adically integral rational
discrepancies. Multiplying all the discrepancies by a common
3-adic unit and adjusting the right hand side is equivalent.

The count has two parts. A direct six-date congruence test works
away from one exceptional class. Near that class it is inefficient
to consider only short windows independently. We **retain the
exact value of a difference of two block carries** and postpone
the choice within its fibre. The choice affects a later residue
test after a fixed delay. An upper bound on the total weight of
the possibilities then uses several distinct residue classes at
once. This improves the single-bit estimate in [LAG](LAG.md).

## 1. Normalization and block identity

Replacing q by $2^j q$ adds j to all $k_i$ and multiplies all
discrepancies by $2^j$. Exchanging the two tracks, starting
the new first track at phase $z+\delta$, changes q to $1/q$
and $D_i$ to $-D_i/(q2^{k_i})$. This uses
$b'_i-b_i=k_{i+1}-k_i$. These are bijections of the tests.
Normalize so that
$$
                 0<\delta\le 1/2,\qquad k_i\in\{0,1\}.
$$
In what follows we only need the normalized 3-adic multiplier q
to be a unit distinct from 1. Put $r=v_3(q-1)<\infty$.

For a block of length l starting at i, and its first track
winding word u, define
$$
  C_u(w)=\sum_{j=0}^{l-1}3^{l-1-j}2^{f_{i+j}-f_i} w_{i+j}.
$$
Use only the $l-1$ internal edges for the tag restrictions on
this block. If v is the second winding word and $k=k_i$, put
$X=C_u(w)$, $Y=C_v(w')$. Both carry maps are injective modulo
$3^l$ by successive removal of the last bit. The constants
from the two all-one strings will be denoted by $c_0$, fixed
by the calendar and q. The equation over the whole block is
$$
 3^l D_i=2^{f_{i+l}-f_i}D_{i+l}+c_0+qX-2^kY .                      \tag{2}
$$
This uses the different winding words of the tracks in their
respective carries. Integrality of the left discrepancy is
equivalent to the residue test on the right, also ensuring
integrality at every internal date by reduction successively
modulo $3,3^2,\ldots$.

If $r<4$, partition from the terminal end into blocks of six.
For each block use
$$
 M_0(u,v,k;q)=\max_{a\bmod 3^6}
             \#\{(X,Y): qX-2^kY\equiv a\bmod 3^6\}.               \tag{3}
$$
Multiplying gives an upper bound up to a factor $4^6$ for
any incomplete block. We will average its logarithm in §3.

## 2. Postponing a choice of primary carry

Suppose $r\ge4$. Partition the dates in backwards reading order
into repeated segments of length r, each with the **same**
partition into blocks of lengths from 4 to 7. This is possible
by using fours and adding the remainder to one block. Discard
a final incomplete segment at cost at most $4^r$ by ignoring
its constraints. Thus shifting a block r dates further into
the backwards reading always preserves its length and boundaries
until the end.

For each block, separate
$$
         qX-2^kY=c+(q-1)X,\qquad c=X-2^kY\in\mathbb Z .
$$
Let $F(c)$ be the number of pairs giving that **exact** c.
There are $F(c)$ different values of X in its fibre, also
distinct modulo $3^l$, since fixing c and X fixes Y. At a block
we will select c, leaving X pending until the corresponding
block of the next segment. We drop restrictions across block
boundaries.

To verify this order of decisions, keep all the pending X's as
variables in (2). A block's contribution $(q-1)X$ to its left
discrepancy has a coefficient of 3-order $r-l$. The order drops
by the length of each subsequently processed block. Therefore
this variable does not affect any intervening residue test.
It contributes with a **unit coefficient** to the right side
of (2) at the corresponding block of the next segment, exactly
r dates later in the reading order. Any bits still pending after
that assignment have coefficient divisible by $3^l$ in this
test. This argument can equivalently be checked by expanding
(2) from the terminal end. It uses that the number of dates
strictly between a block and its scheduled block is $r-l$.

Fix $0<\theta<1$. Give each partial assignment weight
$\prod F(c)^\theta$ over the blocks currently pending. For the
block now being read, form
$$
 L_a=\sum_{c\equiv a\bmod 3^l} F(c)^\theta,\qquad
 L_{(1)}\ge L_{(2)}\ge\cdots\ge L_{(3^l)}
$$
in decreasing order. If the arriving pending block has t
possible X's, its assignments require **t different residues**
of c in the current block. This is because the incoming
coefficient is a unit and the incoming X's are distinct modulo
$3^l$. The common weight loses $t^\theta$ on assignment.
Consequently a bound for the ratio of the total new weight
to the old is
$$
      M_\theta(u,v,k)
              =\max_{1\le t\le3^l}\frac{\sum_{j=1}^t L_{(j)}}{t^\theta}.
                                                                    \tag{4}
$$
For the first segment use $t=1$. After the last segment, fully
specifying the remaining variables costs at most $4^r$, which
is independent of n. Thus the product of (4), up to a fixed
factor, bounds the count. The pending choices need not be
independent in the original word. This enumeration retains every
original solution and allows extra choices across the cuts.

## 3. Phase averages and integer verification

On every fixed block position in the repeated segmentation the
initial phase is uniformly distributed modulo one, uniformly in
the starting phase z. This is irrational rotation by $-r\gamma$
for the delayed test, or $-6\gamma$ in the direct test. For
each block length in use it suffices to bound
$$
              \frac1l\int_0^1\log_2 M(u,v,k)\,dz .                 \tag{5}
$$
Here u,v are the local words starting at z and $z+\delta$,
and $k=\lfloor z+\delta\rfloor$ for $0\le z<1$. The integrands
are bounded step functions with finitely many intervals, since
only $0\le j<l$ enters the carries and the internal edges.

The [integer certificate](check_ratio_transfer.py) uses
$\gamma_0=1584962/10^6$ with $0<\gamma-\gamma_0<10^{-6}$,
verified by integer powers. Replacing $\gamma$ by $\gamma_0$
in the **integral** affects the floors for the two words
on a set of measure at most $2\sum_{j<l} j\cdot10^{-6}$.
Both normalized log costs are in $[0,2]$ since the numerator
in (4) is at most the total number of pairs and at least one
fibre is nonempty. Thus the correction to (5) costs at most
$2l(l-1)10^{-6}\le 0.000084$. The equidistribution assertion
uses the original irrational rotation.

At $\gamma_0$, for fixed $\delta$ the cuts in z are
$-j\gamma_0$ and $-j\gamma_0-\delta$ modulo one for $0\le j<l$.
The integral is continuous piecewise affine in $\delta$ since
the word data between cuts do not change until two cuts meet.
Thus on each interval of constant $\theta$ test only the endpoints
and $j\gamma_0\bmod1$ for $|j|<l$ in the interval. This also
works for (3) with fixed q residue. In the direct test there are
477 units modulo 729 with $q\not\equiv1\bmod81$. The maximum
upper bound for (5) over them at $\gamma_0$, in millionths, is
654176. For (4) the certificate gives the following upper bounds,
also in millionths.

| l | $0\le\delta\le0.170$ | $0.170\le\delta\le0.245$ | $0.245\le\delta\le0.500$ |
|---|---:|---:|---:|
| $\theta$ | 0.75 | 0.76 | 0.79 |
| 4 | 658770 | 658989 | 658347 |
| 5 | 652536 | 646464 | 640005 |
| 6 | 649455 | 635263 | 628229 |
| 7 | 650228 | 629296 | 619117 |

The same $\theta$ works for every block length at the given
phase difference. The program bounds $2^{20}m^\theta$ from
above and below by consecutive integers using 100th powers.
It rounds numerator weights up and denominator weights down
in (4). Sorting upper bounds gives upper bounds on all the
largest-t sums. For any positive integer ratio $a/b\ge1$ it
bounds $4096\log_2(a/b)$ above by
$\operatorname{bitlength}(a^{4096})-\operatorname{bitlength}(b^{4096})+1$.
The remaining integrations have integer lengths in millionths.
With the clock correction every entry is strictly below 0.660
bits per date. This proves (1).

Run with Python 3.10 or newer via
`python -B check_ratio_transfer.py`. No floating point or
probabilistic test is used in the certificate.
