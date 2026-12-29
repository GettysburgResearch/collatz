# A ninefold crossing persists through arbitrarily long legal windows

**Explore · PROPOSED theorem with a finite certificate.** We tried
to exclude a reversal of the order of two normalized odd states by
following the pair forwards and backwards. The ratio nine already
arises for such reversals in [Rotation §1][prior] and the
multiple-clock argument in [Sheets][sheets]. We show that the
extreme pair is compatible with arbitrarily long windows of
**ordinary positive integer dynamics on both sides**, attaining
the exact ratio bound including its additive constant. This
refutes a local approach to strengthening that bound. We do not
join the two tracks.

## 1. Result

Let $S(x)=(3x+1)/2^{v_2(3x+1)}$ on positive odd integers.
A reversal compares $x$ with $z=2^d x+v$ where $v>0$ is odd,
$d\ge1$, and $3v+1<2^d$. In other words $z>2^d x$ but
$3z+1<2^d(3x+1)$. Then $d\ge3$ and
$$
                     \max(z,S^2 z)\ge 9x+2 .
$$
For $d=3$ one has $v=1$, $Sz=6x+1$ and $S^2z=9x+2$.
For $d\ge4$ the first term already suffices.

For every pair of integers $h\ge0,\ b\ge2$, set $N=h+b$.
There is an odd $M$ with
$$
            1024(N+1)3^N\le M\le 1026(N+1)3^N
$$
and two lists $(x_i),(y_i)$ at dates $-h\le i\le b$ such that

* each list follows $S$, and the $2(N+1)$ states are distinct,
  positive, odd and prime to three,
* $x_0=M,\ y_0=8M+1,\ y_2=9M+2$ and **every state** belongs to
  $[M,9M+2]$,
* there are levels $0\le l_i,m_i\le3$ for which
  $D_i=2^{m_i}y_i-2^{l_i}x_i$ is nonzero at every date,
  $|D_i|\le10$, and $D_0=1,\ D_1=-2$.

The comparison length satisfies $N\sim\log_3 M$. The proof
gives a full arithmetic progression for each fixed window, with
the same conclusions apart from the displayed upper bound on $M$.

## 2. The integer graph

Let $\gamma=\log_2 3$, $p_i=\lfloor i\gamma\rfloor$,
$a_i=p_{i+1}-p_i$ and $c_i=3^i2^{-p_i}$ for **all** integer dates.
Use the desired recursions
$$
 2^{a_i}X_{i+1}=3X_i+2^{l_i},\qquad
 2^{a_i}Y_{i+1}=3Y_i+2^{m_i},
 \qquad X_i=2^{l_i}x_i,\quad Y_i=2^{m_i}y_i .
$$
Level zero is allowed exactly for $i=2$ or $a_{i-2}=a_{i-1}=2$.
This is the condition $\{i\gamma\}\le 2\gamma-3$.
Indeed the two preceding steps sum to four precisely in the
strict case, and equality holds just at 2. Levels 1 through 3
are always allowed.

A state $(D,l,m)$ requires $D\ne0$, with $v_2(D)>l$ when
$l=m$, and $v_2(D)=\min(l,m)$ otherwise. This is exactly the
condition for two integers $X,Y=X+D$ with the required
valuations. To step forward from $(D,l,m)$ to $(E,r,s)$ require
$$
    2^{a_i}E=3D+2^m-2^l,\qquad
     r\ge l+1-a_i,\qquad s\ge m+1-a_i .                            \tag{1}
$$
A backward step reverses (1). These inequalities will ensure that
the odd gaps are positive. The central state is $(1,3,0)$.

The following finite calculation certifies compatible paths of
every length from this state, with $|D|\le10$ forward and
$|D|\le8$ backward. It is the first check in
[check_flip.py](check_flip.py), using only integer operations.

1. Attach to each step the pair consisting of its exponent $a_i$
   and the minimum permitted level at its destination. In reverse
   the exponent on $i+1\to i$ is still $a_i$. Apply the first two
   forward moves directly, including the level-zero exception at 2.
   There is no exceptional move in reverse.
2. For the remaining moves generate all regular windows of length
   $n=5$ forward or $n=3$ backward. If the current phase is
   $\theta$, the exponent at relative index $i$ uses
   $\lfloor\theta+(i+1)\gamma\rfloor-\lfloor\theta+i\gamma\rfloor$.
   The regular minimum level uses the two preceding exponents.
   Thus the possible window changes are at
   $\{-j\gamma\}$ for $-1\le j\le n$ forward, or
   $-n-2\le j\le0$ backward. All functions are right continuous.
   Evaluate at these cuts by starting at date $-j$ and using
   $p_i$, computed by bit lengths of integer powers of three.
3. Start with the reached set and the actual next window. At
   each vertex $(A,w)$ obtain $B$ by taking **all** transitions
   from $A$ using the first letter of $w$. Check $B\ne\varnothing$.
   Continue to $(B,v)$ for all windows $v$ overlapping $w$ in
   its last $n-1$ letters. Explore the finite reachable graph
   until no new vertices remain.

| Direction | Regular windows | Reached vertices | Empty outgoing sets |
|---|---:|---:|---:|
| Forward | 7 | 29 | 0 |
| Backward | 6 | 45 | 0 |

The overlap rule permits extra sequences. In particular it
includes the actual calendar. The nonempty sets therefore give
arbitrarily long finite tracks in both directions. Choose a
path through dates $-h-1$ to $b$, with one spare date on the
left. The two directions meet at the same specified state.

## 3. Realization by positive integers

Put $X_0=8M$, $Y_i=X_i+D_i$. The two affine recursions hold
together as soon as the first holds, by (1). Choose $X_b$ modulo
16 with the required two valuations, possible by the state test.
Carry this residue back to date 0. At each step
$$
             X_i=(2^{a_i}X_{i+1}-2^{l_i})/3
$$
and likewise for $Y$. The inequalities of (1) give the exact
valuations at the preceding date because the two terms in
each numerator have different valuations. The known modulus
gains $a_i$ binary digits. At 0 this yields one odd class of
$M$ modulo $2^{p_b+1}$. Forward from 0 every member realizes
the prescribed binary data. Carrying the actual integers at 0
back to the spare date in the binary integers gives the same
valuation conclusion there and at all intervening dates.

Independently prescribe $X_0$ modulo $3^{h+1}$ by starting
$X_{-h-1}=0$ **for this congruence only**, applying the first
recursion forward, and dividing the result by 8 to obtain
$M\bmod3^{h+1}$. This guarantees integral backward divisions
through the spare date for the actual $X_0$. As $D_i$ is
integral the second track is integral too. All dates after the
spare one are units modulo three by the recursions. Combine
both congruences by the Chinese remainder theorem. The period
is at most $6\cdot3^N$. Take the first $M$ above or at the
lower bound in §1. Since $N\ge2$ this is within the upper bound.

For the real bounds, $X_{i+1}/c_{i+1}-X_i/c_i=2^{l_i}/(3c_i)$.
Consequently each $x_i$ or $y_i$ in the requested window has form
$$
       M\,2^{3-l}c_i+e,\qquad |e|\le 6N+10 ,
$$
using its own level $l$. Every coefficient lies in $[1,9]$ by
the level rule. Equality with 1 is possible only at date 0,
level 3. Equality with 9 requires date 2 and level 0. There the
first track has level at least two by (1), and the second has
$y_2=9M+2$ by the first two odd updates from $y_0=8M+1$.
All odd updates really are $S$ since the two sides have the
required valuations with strictly positive gaps.

Distinct coefficients are separated by at least $1/(9\cdot3^N)$.
In fact for different dates the later divided by the earlier is
$3^j/2^k$ with $1\le j\le N$ and $2^k\le9\cdot3^N$.
Equal dates with unequal levels differ by at least a factor of
two. These separations, multiplied by $M$, exceed twice the error
bound. At equal dates with the same level use $D_i\ne0$.
This proves the interval and distinctness claims.

The replay also constructs the integers and checks both lists
directly, including $h=b=400$ with $M$ of binary length 1288.
This is a pair of finite histories. An occurrence at two dates of
one path requires a connection between them, and periodicity
also requires closure of that path. Neither is supplied by these
congruences.

[prior]: https://github.com/GettysburgResearch/collatz/blob/05c8732e693bb895d5c89522d2fff9411940f9e7/research/orbit-arithmetic-20261212/law/ROTATION.md
[sheets]: https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/returns/SHEETS.md
