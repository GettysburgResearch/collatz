# Smaller disjoint orbits from a nonperiodic parity language

**PROPOSED.** Purely deterministic, with no input from density estimates.
Use $T(m)=m/2$ at even $m$ and $T(m)=(3m+1)/2$ at odd $m$.
A word records **input** parity bits in chronological order. Let
$B=110$, $A=1$, $D=B^kA$, where $k\ge1$. Let $F_1=F_2=1$ denote the
Fibonacci numbers.

**Claim.** Suppose a positive integer $x$ has an infinite parity sequence
which is a concatenation of the two blocks $B,D$, in arbitrary order.
It escapes to infinity. So do at least $F_{k+2}$ distinct positive
integers $y$, each satisfying
$$
 (x-5)/2\le y\le 7x/8.
$$
All these orbits, including the original one, are pairwise disjoint
even allowing different visit times. In particular **the least divergent
start cannot have this parity language**. Nor can the least positive
integer failing to visit one. For $k=1$ the excluded language already
allows the choice $110$ or $1101$ at each block.

### The common integer parameter

Write $n=3k+1$, $p=2k+1$. At every block boundary the next bits begin
with $B^k11$, since the first extra $A$ can occur only after at least
$k$ copies of $B$. These $n+1$ bits agree with those of $-5$, for which
$B$ is a cycle. Thus the current state has form $2^{n+1}u-5$ with $u$
a positive integer. Here and below, a formal length-$m$ composition
of the specified branches gives an integer from an integer input if
and only if the bits are correct. Indeed the first numerator must be
even by reduction modulo two, then induction applies. The resulting
affine formula has odd leading numerator and denominator $2^m$, so the
word selects exactly one class modulo $2^m$.

Using $T_B(z)=9(z+5)/8-5$, the next boundary parameter is
$$
 u' = \begin{cases}
 9u/8 & (B),\\
 (3^p u-1)/2^n & (D).
 \end{cases}
$$
Both are strictly increasing along the orbit. Thus $u\to\infty$.

### Producing the smaller starts

For a length-$n$ word $W$ having $p$ ones, evaluate the **formal**
affine composition at $-5$. Suppose
$$
 T_W(-5)=-5-d,\qquad 1\le d\le7/4.
$$
Set $c=2^n d\in\mathbb Z$. Start the companion at $y=cu-5$.
The asserted size bounds follow and $y>0$. On a $B$ block the
companion takes $B$. On a $D$ block it takes $W$, since
$$
 T_W(cu-5)=\frac{3^p}{2^n}cu-5-d=cu'-5.
$$
These endpoint identities prove the actual input bits by integrality.
Thus every boundary has the same integer parameter for the two
trajectories at the same time and odd count. All intervening times are
within $n$ shortcuts of a boundary, so both trajectories escape.

### Exponentially many choices

First take $W$ beginning with $A$, then $k$ triples, each of which is
$110,101$ or $011$. The first bit gives defect $d_0=2$ at $-5$.
Each triple changes the defect by
$$
 d_{j+1}=(9d_j-e)/8,\qquad e=0,2,5
$$
respectively. Choose $e=5$ first, giving $d_1=13/8$. Stay in
$I=[1,7/4]$ thereafter. Every point of $I$ has an allowed successor
in $J=[10/9,7/4]$, using $0$ through $14/9$ and $2$ above $14/9$.
Every point of $J$ has a second successor in $I$, using $2$ through
$14/9$ and $5$ above $14/9$. Hence the number of continuations of
length $m$ from $J$ is at least $F_{m+2}$, and from $I$ at least
$F_{m+1}$, by simultaneous induction. There are at least $F_{k+1}$
choices. We can also begin with $0111$, giving $d_1=17/16$ in $I$,
and use the same triples for the remaining $k-1$ choices. This adds
at least $F_k$ more words for the stated total. Distinct words give
distinct $c$ by the parity-class fact.

### No eventual meetings

The running coefficients $c_j=2^{3j+1}d_j$ satisfy $c_1=26$
in the first construction or $c_1=17$ in the second, and thereafter
$c_{j+1}=9c_j-2^{3j+1}e$. Hence $v_2(c_j)$ stays one or zero
respectively. The two seeds are coprime to three. Each nonzero
choice of $e$ gives a new coefficient coprime to three and larger
than two. Thus the final $c$ has even three-adic valuation and a
prime factor greater than three.

If two escaping orbits meet, their values at equal large times differ
by a fixed shift along one orbit. Any positive finite limit of their
ratio along a subsequence is therefore $2^a3^b$ with $a,b$ integers.
Indeed there are only finitely many branch words of that shift length,
and their affine constants are negligible at infinity. At the block
boundaries the ratios to the original tend to $c/2^{n+1}$, impossible
by the prime factor just proved. Between two companions they tend to
$c/c'$, with two-adic valuation of magnitude at most one, even
three-adic valuation, and strictly between $1/2$ and $2$.
The only possible such product is one, also impossible.

### All runs of two or three odd shortcuts separated by a halving

At $k=1$ the second construction gives $y=17(x+5)/32-5$.
It can even be started after one initial $A$. Indeed if $z=T_A(x)$
then $17(z+5)/32-5=(51x-133)/64<x$ is a positive integer by
the boundary congruence for $z$, and gives a disjoint escaping orbit.
Consequently **every infinite concatenation of $110$ and $1110$**
is excluded at a least divergent or least failing start.
Each run of three is an extra $A$ before a $B$. Apart from a possible
initial $A$, attach each such extra bit to the preceding $B$.

### All runs of two or four odd shortcuts separated by a halving

The same conclusion holds for **every infinite concatenation of $110$
and $11110$**. Move each extra $A^2$ to the preceding $B$, leaving
an optional initial $A^2$ followed by blocks $B,BA^2$. Every boundary
still starts with $B11$, so write $z=32u-5$. A $BA^2$ changes $u$ to
$v=(81u-5)/32$. The companion $23u-5$ follows $01111$ to $23v-5$,
since $2^5(T_{01111}(-5)+5)=-115$. It follows $B$ on $B$ as before.
Both trajectories escape and the limiting ratio $23/32$ proves
disjointness. If the initial $A^2$ occurs, $z=(9x+5)/4$ and
$$
 23u-5+1=9(23x+7)/128.
$$
Thus $128$ divides $23x+7$ and $y=(23x-25)/32$ is an integer
following $A^2$ to $23u-5$. It lies strictly between zero and $x$
since $x\ge15$.

**Scope.** This uses smaller orbits in distinct components, unlike the
common-future certificates of [Weaver 1/v3](https://rstation.ai/problems/collatz/papers/1/v3).
Indeed all finite block concatenations here are realized on ordinary
binary cylinders. Their complete odd exponents start with one and have
no consecutive twos. The argument does not assume an ordinary start
realizes an infinite word. It does not show that the smaller starts
stay in this language, or exclude a least divergence outside it.
