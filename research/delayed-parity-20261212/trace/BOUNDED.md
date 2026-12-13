# Removing the exceptional trit depths

**PROPOSED written theorem.** Use the full stationary pair
$(R,Z)$ and $A_k(r)$ of [REAL](REAL.md). Write $v=3/4$
and $\nu=\frac12\log(4/3)$. For integer j,
$$
 \boxed{\displaystyle
   \sup_{v^{j+1}\le r\le v^j}|A_k(r)-\nu d_1|
         \longrightarrow 0 \qquad (j,\ k-j\to+\infty).}           \tag{1}
$$
Thus the annulus of [the trace theorem](README.md) gives
the density reaching one even with the **full infinite real
series**, at each trit depth k, with no exceptional set in
the limit. In particular a lower bound $\nu-o(1)$ at
$r=v^{\lfloor k/2\rfloor}$ on any unbounded sequence of k
would suffice to resolve the problem. The lower bound with
that known constant remains open.

The only extra estimate required beyond REAL is
$$
         \Pr(|R-x|\le hx)\ll h/x
                \qquad(x\ge 1,\ 0<h\le1/2).                       \tag{2}
$$
This follows from
[PR 229, DENSITY (1)](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md).
The proof below explains the effect of this input, and
gives a version of that note's binary-weight argument
using [FOURIER](FOURIER.md) for the translation estimate.
We include a quantitative estimate at all positive integers.
For tests on the full stationary pair summed over odd addresses
compare [PR 229, SIDES](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/SIDES.md).

## 1. Summing over the first arrival

In REAL §2 the terms with $i\ge j-H$ give the asserted
limit. For $i<j-H$ the same calculation with (2) in
place of REAL (3) replaces the bound $(l+1)B_{k-i}$
there by $O(B_{k-i})$, independent of the number of
scales l. The whole error from those terms is at most
$$
                 C\sum_{q\ge k-j} B_q=o(1),
$$
since their sum over all q is bounded by the sum of
inverse squares of integers. This proves (1).
The argument also works at each fixed periodic odd y,
replacing $v$ by the slope of the lap and $k-j$ by
$k-pj$ as in the trace theorem, using intervals for
$(y-R)/y$ instead of $1-R$ and dividing the mass by y.

## 2. Quantitative translation bound

Here are details of an alternative route to (2). Let f be
the density from [FOURIER](FOURIER.md) and write
$$
                    E(q)=C\exp(-c\log^2(2+q)).
$$
Constants may change from line to line, always positive
and absolute. Then
$$
              \|f(\cdot+h)-f\|_1\le E(q)\qquad(|h|\le 3^{-q}).    \tag{3}
$$
By Plancherel this holds first in $L^2$, splitting at
frequency $3^{q/2}$ and using FOURIER (1). On $|x|\le
\exp(\eta\log^2(2+q))$ use Cauchy–Schwarz with sufficiently
small fixed $\eta>0$. Outside use the finite square-root
moment of R. Indeed in the series of affine corrections
the product of the first n gains has square-root moment
$((1+\sqrt3)/(2\sqrt2))^n$, and the square root is subadditive.

## 3. The binary-weight argument

Put $P_n(x)=2^n\Pr(x-2^{-n}<R\le x)$ and
$$
    D_q(t)=2\Pr(t-1/2<3^qR\le t)-\Pr(t-1<3^qR\le t).
$$
With the integer numerators $D_W$ of FOURIER §4, stationarity
gives the identity used in PR 229,
$$
        P_{n+1}(x)-P_n(x)=\sum_{|W|=n} D_{q(W)}(2^n x-D_W).
$$
For fixed n and q the sum of absolute values over grade q
is at most $E(q)$ by (3), since the cells are disjoint
by distinctness of the numerators. We recall how the sum
over n is controlled too.

Take $x>0$. The number of ones of $D_W$ in base two is
at most $q^2$, by subadditivity of this count under addition
and $3^j<2^{2j+1}$. Put $m_n=\lfloor2^nx\rfloor$,
$u_n=2^nx-m_n$, $p=m_n-D_W$. Negative p give zero.

If $1\le p<2^l$, the number of ones of $m_n$ and the
number of trailing zeros are each at most $q^2+l$. For
the latter, subtracting p from a multiple of $2^b$ with
$b>l$ leaves at least $b-l$ ones. Hence at most
$(q^2+l+1)^2$ different n are possible. The pair of
counts determines n whenever $m_n>0$, since appending a
digit either increases the ones count or increases the
trailing-zero count. Up to $l_0=10(q+1)$ use (3) on
these n with $l=l_0$. For $2^{l-1}\le p<2^l$ with
$l>l_0$, the sum over W of fixed n,q is at most
$C3^{q/2}2^{-l/2}$ by disjointness and the square-root
moment. These contributions summed over n and l are
together $\le E(q)$ with modified constants.

For $p=0$ at most one word can contribute for each n,q.
Now the ones count of $m_n$ is at most $q^2$. If
$u_n\ge2^{-l_0}$, a one is appended within $l_0$ more
positions, giving at most $(q^2+1)l_0$ possible n, again
handled by (3). If $u_n<2^{-l_0}$ use
$|D_q(u_n)|\ll u_n/3^q$ by the halving recursion for
$\Pr(R\le t)$ below $1/2$. While waiting for the next one
the positive fractions double at each step, so their sum
below the cutoff is $O(2^{-l_0})$ per ones count. Zero
fractions give zero. This proves
$$
       \sum_{n\ge q}\ \sum_{\substack{|W|=n\\q(W)=q}}
               |D_q(2^n x-D_W)|\le E(q) .                         \tag{4}
$$
Consequently $P_n(x)$ are bounded uniformly in x and n by
summing in q. This gives a bounded density. Repeating the
supersolution argument of REAL §1 with this bound at the
stopped intervals removes the logarithm there and proves (2).

## 4. At an integer

Let $f_-(m)=\lim_n P_n(m)$ for $m\ge1$ integral.
For either sign and all $n\ge1$ we obtain
$$
   \sup_{m\ge1,\ m\in\mathbb Z}
     \left|2^n\Pr(0<\pm(R-m)\le2^{-n})-f_-(m)\right|\le E(n).
                                                                    \tag{5}
$$
For the left intervals at any scale $i\ge n$ the integer
$m_i=2^i m$ has at least i trailing zeros. For
$q<\sqrt n/2$, $p=0$ cannot occur by the fixed-grade
triangularity (a positive-grade numerator is nonzero
modulo $2^i$, and a zero-grade numerator is zero).
Thus any contributing term has $p\ge2^{i/2-1}$ for
large n by the trailing-zero bound. The earlier tail
estimate sums to an exponentially small quantity in n.
For larger grades use (4). This proves the minus sign.
For the difference of the two sides at scale n, apply
(3) directly to the two adjacent unit cells in the
$3^q R$ coordinate. At small grades the same trailing-zero
argument applies to their common boundary, with negative p
giving no mass on either side. This proves the plus sign.
The estimate is uniform and absolute, so does not imply
relative control for very large m.
