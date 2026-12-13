# A linear run-length test after any parity prefix

**PROPOSED elementary theorem.** Let $T$ divide even inputs by two
and send odd inputs to $(3x+1)/2$. Use actual input parities in
chronological order. Put $B=110$. Let $P$ be **any** finite bit
string, with $q$ ones and length $L$. Suppose a positive integer
$x$ has a parity sequence starting with $P$ and continuing as an
arbitrary infinite concatenation of
$$
                         B,\qquad B^k1 .
$$
If $k\ge17q/8+80$, then $x$ cannot be the least divergent start
or the least positive start that fails to visit one. More precisely,
counting $x$ itself there are at least
$$
         2^{\,a k-q/9-4},\qquad
         a=2/9-\log_2(9/8)>.052296,                              \tag{1}
$$
positive starts in $(x/2,x]$ with this **same initial string**
$P$, all escaping along pairwise disjoint orbits. This lower bound
is strictly greater than one. There is no bound on the number of
zeros in $P$.

[DISJOINT](DISJOINT.md) gives a stronger count for an empty prefix
and [TWO-INSERTIONS](TWO-INSERTIONS.md) treats a wider language for
sufficiently large $k$ depending on the prefix. Here the threshold
is explicit and linear in the odd count. The new step is a small
table of formal words that realizes a complete set of signed
differences, including signs of both kinds.

## 1. Many small positive changes at a negative cycle

In this proof $T_W$ denotes the formal composition for word $W$,
even at a point that does not have those bits. It is affine with
slope $3^{\#1}/2^{|W|}$. The point $-5$ is fixed by $T_B$.
Let $\beta=9/8$, $\lambda=\beta^9$, and put
$$
                   D=\{0,280848384,342248004,623096388\}.
$$
For each $d\in D-D$ there is a word $W_d$ of length 27 with
18 ones such that
$$
                       T_{W_d}(-5)+5=d/8^9 .
$$
The nine words and the entire finite check are in
[check_lift.py](check_lift.py). No nonzero $d$ is divisible by $8^9$.

Take $r=\lceil q/2\rceil$, $m=\lfloor(k-r)/9\rfloor$. The
$4^m$ numbers
$$
        \frac{1}{8^9}\sum_{i=0}^{m-1}d_i\lambda^i,\qquad d_i\in D
$$
are distinct. Otherwise clearing the denominator of $\lambda$ at
the highest differing coefficient forces $8^9$ to divide its
nonzero difference. The numbers lie between zero and
$\max D\cdot(\lambda^m-1)/(9^9-8^9)<2.5\lambda^m$.
Subdivide from zero into intervals of length $\beta^{-r}/4$.
There are at most $11\lambda^m\beta^r$ intervals. Choose a fullest
one and subtract its smallest element from each of its entries.

Each resulting difference $e$ is a change at $-5$ realized by
$m$ successive words $W_{d_i-d'_i}$ in decreasing order of $i$.
Prepend $k-r-9m$ copies of $B$ and append $r$ more copies of $B$.
The resulting word $V$ has the length and weight of $B^k$ and
$$
 g=T_V(-5)+5=\beta^r e,\qquad 0\le g\le1/4,\qquad
                 3^{2r}\mid 8^k g.
$$
In particular the dyadic rational $\mu=1-3g/4$ belongs to
$[13/16,1]$, has denominator dividing $Q=4\cdot8^k$, and
$\mu\equiv1\bmod 3^{2r+1}$. Appending the extra odd step gives
$$
                        T_{V1}(-5)+5=-2\mu .
$$
All these $\mu$ are distinct and include one.

## 2. Actual positive companions

At each boundary after $P$ the true state $z$ starts with $B^k11$,
hence $Q\mid z+5$ by comparison with $-5$. For a formal word of
length $j$, integrality of its endpoint from an integer input
implies legality of the word. Reduce the affine numerator modulo
two to force its first bit and repeat. In particular a prefix
specifies a single residue modulo $2^j$. As in DISJOINT the
integer $u=(z+5)/Q\ge1$ goes to $9u/8$ or
$(3^{2k+1}u-1)/2^{3k+1}$, strictly increasing. This proves escape.

At a boundary put $z'=\mu(z+5)-5$, an integer. On the block $B$
apply $B$ to $z'$ and on $B^k1$ apply $V1$. The slopes and
the evaluations at $-5$ give exactly the new companion value at
the next boundary. The endpoint integrality just proved ensures
all of these are actual shortcut steps.

For the first such $z$ write $z=3^q x/2^L+C$ with $C=T_P(0)$
formally. The associated start
$$
          y=x+(z'-z)2^L/3^q
$$
is integral by the congruence on $\mu$, and has prefix $P$.
To check its size, $0\le C\le(3/2)^q-1$ by omitting all even
steps in the formal evaluation. Also $z\ge Q-5>2C+5$, using
$k\ge17q/8+80$. Therefore
$$
           1-y/x=(1-\mu)(z+5)/(z-C)\le2(1-\mu)<1/2.
$$
All companions escape since the block lengths are bounded for
this fixed $k$. If two met, their limiting ratio along aligned
boundaries would be a product of integer powers of two and three,
by taking a fixed-length branch subsequence between the visits.
But the limiting ratio is a quotient of distinct $\mu$. It is
a unit at three and strictly between $1/2$ and $2$, so it cannot
be such a product.

Finally the binary log of the count is at least
$$
    2m-(9m+r)\log_2\beta-\log_2 11
       \ge a k-q/9-8a-1/9-\log_2 11>a k-q/9-4 .
$$
The script checks the numerical comparisons by integer powers.
The conclusion is conditional on the infinite word at one ordinary
start. It does not assert that any such start exists, or exclude
all escaping orbits in this language.
