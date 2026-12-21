# A larger lower bound on the number of minima

**PROPOSED written result, pending independent review.** Work with
the positive shortcut $T(2a)=a$, $T(2a+1)=3a+2$. All logs are
base two. For $N$ sufficiently large put
$$
                  f(N)=\left(\frac{\log\log N}{\log\log\log N}\right)^2.
$$
The following claims use the count in [Grid](GRID.md). No
hypothesis on the distribution of the parity bits is used.

* For a positive cycle of least period $P$ with $m$ local minima,
  $m\gg(\log P)f(P)$ as $P\to\infty$.
* On every escaping trajectory, with $b_i=T^i x\bmod 2$, and for
  each fixed $0<\delta<1$, for all sufficiently large $N$,
  $$
   \min_{1\le p\le N^{1-\delta}}
       \#\{0\le i<N-p:b_i\ne b_{i+p}\}\gg\delta(\log N)f(N).
  $$
  The implicit constant is absolute, the threshold can depend
  on $x,\delta$.
* All nontrivial positive cycles with at most $m$ local minima
  can be listed up to rotation in
  $\exp(O(m(\log\log m/\log m)^2))$ deterministic bit operations
  as $m\to\infty$.

These upper bounds on possible cycle lengths and orbit growth
are compatible with both nontrivial cycles and escape. In the
first claim the quotient by $\log P\log\log P$ goes to infinity
along any unbounded sequence of such periods.

## 1. A window with few periodic pieces

Use $K\ge16$, $L,E_K$ from Grid. A piece of period $p$ agrees at
all internal pairs at distance $p$, with $1\le p\le$ its length.
Suppose $M$ is dyadic, $1\le x\le2^{3M/4}$ and the states of $x$
through date $M$ are distinct. Suppose its $M$ parity bits are
split into at most $K$ pieces, each of period at most $M/L^2$.
Then **$M$ belongs to the exceptional set counted in Grid**.
This set works simultaneously for all starts, partitions and
periods.

Small $M<2^{L^{10}}$ are already counted. Otherwise at least one
piece meets $[\lceil9M/10\rceil,M)$ in at least $M/(16K)$
positions, by averaging. Truncate at the **end** of that piece,
at date $n$. Denote the retained pieces by $w_1,\ldots,w_d$,
their end dates by $t_i$, the cumulative odd counts by $Q_i$,
and write $q=Q_d$. Thus $n\ge9M/10$ and $t_i\le n-M/(16K)$
for $i<d$.

For each word $w$ evaluate its indicated affine branches over
the rationals. This gives $F_w(z)=(3^{q_w}z+C_w)/2^{|w|}$,
where $q_w$ counts its ones. All three integer coefficients
have magnitude at most $4^{|w|}$ by induction. If $u_i$ is the
initial period of $w_i$ of length $p_i$ and $v_i$ its terminal
remainder after full copies, set
$$
       a_i=\frac{C_{u_i}}{2^{p_i}-3^{q_{u_i}}},\qquad
       e_i=F_{v_i}(a_i).
$$
The denominator is nonzero. Since $F_{u_i}$ fixes $a_i$,
$F_{w_i}(a_i)=e_i$. The log of each reduced numerator magnitude
or denominator is at most $10p_i$, allowing zero. For instance
the initial fraction has height at most $4^{p_i}$ and the
remainder increases height by a factor at most $2\cdot4^{p_i}$.

Let $D$ be the product of the positive denominators of all
$a_i,e_i$. Transporting the difference from each anchor gives
$$
  2^n D(T^n x-e_d)
   =3^q D(x-a_1)+
     \sum_{i=1}^{d-1}2^{t_i}3^{q-Q_i}D(e_i-a_{i+1}).            \tag{1}
$$
If the left side vanished, injectivity of the final affine map
would force entry to $w_d$ at $a_d$. The first $p_d$ steps there
would return to that state, contrary to distinctness. This also
handles a final partial copy. The coefficients $D(e_i-a_{i+1})$
have log magnitudes at most $100K M/L^2\le B_0M$ and the first
coefficient $D(x-a_1)$ costs at most another $3M/4$ bits above
that bound. The left side is a nonzero multiple of $2^n$.
These are exactly the requirements of [Eliminate](ELIMINATE.md).
No lower bound on earlier run lengths or gaps between successive
cuts was needed.

## 2. Disjoint windows and cycles

Suppose the states through date $2^J$ are distinct. For any
positive integer shift $p$ there are at least
$$
 K\left(J-E_K-\left\lceil\max\big\{
     \log p+2\log L,\ \log(8\log(x+1))\big\}\right\rceil\right)   \tag{2}
$$
mismatches in the first $2^J$ parity bits. Indeed for integers
$j$ from the displayed ceiling to $J-1$ take $M=2^j$. We have
$p\le M/L^2$ and
$$
 \log(T^M x+1)\le M\log(3/2)+\log(x+1)<3M/4.
$$
Within $[M,2M)$ cut immediately before the later bit in each
mismatching pair. Every resulting piece has period at most $p$
(use its length if shorter). Fewer than $K$ mismatches would
force the size to be exceptional. The windows are disjoint.
The finite summation is also in [Cut.lean](../flux/Cut.lean).

For escape take $J=\lfloor\log N\rfloor$ and
$K=\lfloor c(\log J/\log\log J)^2\rfloor$ with $c>0$ sufficiently
small. By Grid, $E_K\le\sqrt J$ for all sufficiently large $J$
and $\log L=O(\log J)$. Hence (2) gives the claimed bound.

For a cycle launch at its minimum $x$ and use
$J=\lfloor\log(P-1)\rfloor$, $p=1$. The additional input
is Rhin's lower bound as quoted in
[Simons–de Weger, Lemma 12][Rhin] for nontrivial cycles.
Indeed multiplying the step ratios around the cycle gives,
for $q$ odd departures,
$$
 e^{-13.3(0.46057+\ln q)} < P\ln2-q\ln3
   =\sum_{\text{odd }v}\ln(1+1/(3v))\le q/(3x)
$$
in its stated range. Hence $\log(x+1)\le12+15\log P$ as in
[Explicit §3](../flux/EXPLICIT.md). There are $2m$ cyclic
switches. Thus explicitly
$$
 2m\ge K\left(J-E_K-\left\lceil\max\{2\log L,\
                         \log(8(12+15\log P))\}\right\rceil\right).
$$
Use the same $K$ as for escape.

## 3. Finite search

For any $K\ge16$, with $a=2\lceil\log L\rceil$, we obtain
$$
 J\le U_K=2(\lceil 2m/K\rceil+E_K+a+11)
$$
since $8(12+15\log P)\le216+120J\le2^{10+J/2}$.
Use the least $U_K$ over $16\le K\le m+16$. All these budgets
can be computed by integer arithmetic in polynomial time in $m$,
since the bit lengths are polynomial. Testing
$K=\lfloor c(\log m/\log\log m)^2\rfloor$ for sufficiently
small $c$ proves $\min U_K=O(m(\log\log m/\log m)^2)$.

With $B=2^{1+\min U_K}$, enumerate launches through $2^{12}B^{15}$
and iterate each for at most $B$ steps. Use the first return and
accept only a least launch on its cycle with the desired number
of minima, discarding the trivial cycle. Each state uses $O(B)$
bits. This gives the stated total cost, as in
[Search](../flux/SEARCH.md). The explicit constants are too
large for practical exclusion records.

[Rhin]: https://math.deweger.net/papers/%5B35%5DSidW-3n%2B1-ActaArith%5B2005%5D.pdf
