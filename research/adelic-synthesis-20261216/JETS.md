# A triangular divisibility law for relations between angular errors

**PROPOSED, elementary.** This strengthens the auxiliary-prime rank estimate in [Cuts](adelic/CUTS.md). All logarithms below are natural. Use ordinary positive odd states with
$$
 2^{a_i}x_{i+1}=3x_i+1,\qquad T_i=\sum_{j<i}a_j,\qquad X=x_0\le \min_{1\le i\le n}x_i .
$$
The result applies without any upper bound on excursions. It needs neither an irrationality measure nor a spectral comparison conjecture.

Write $L=\log X$. At the first $n$ odd steps set
$$
 R_i=\frac{2^{T_i}x_i}{3^i X},\qquad r_i=X(R_i-1)
     =\sum_{0\le j<i}2^{T_j}3^{-j-1}, \qquad 0\le i\le n .
$$
Thus $\log R_i$ is the cumulative angular error in natural units, and $R_0=1$. Let $r$ denote the rational rank of the valuation columns of $x_0,\ldots,x_n$ on the primes $p>3$.

**Consequences as X tends to infinity.**

1. For $n=\lfloor L/(4\sqrt{\log L})\rfloor$ we have $r\ge (1/2-o(1))n$. Thus even a single launch forces $\gg L/\sqrt{\log L}$ independent auxiliary-prime directions.
2. For $n=\lfloor (L^2/(100\log L))^{1/3}\rfloor$, the $n$ separate step errors $\log(1+1/(3x_i))$, $0\le i<n$, are linearly independent over the rationals. In particular $r\ge n-2$.

Each applies at a cycle minimum and at every future minimum on an escaping orbit, where the latter starts go to infinity. Both conclusions concern ranks on the path itself.

## 1. Finite criterion

Take $1\le k\le n\le X$, $H\ge1$, with
$$
    (n+1)H n^{k+1}3^{nk}<X .                                      \tag{1}
$$
Suppose integers $w_0,\ldots,w_n$ sum to zero, have magnitude at most H and satisfy $\prod_i R_i^{w_i}=1$. Then
$$
              \sum_i w_i r_i^j=0\quad (0\le j\le k).              \tag{2}
$$
Indeed $R_i=\prod_{h<i}(1+1/(3x_h))\le e^{n/(3X)}$ so $0\le r_i\le n$. Assuming the lower moments vanish, truncate $\log(1+r_i/X)$ at order j. The alternating remainder is at most $(r_i/X)^{j+1}/(j+1)$. Thus the absolute j-th moment is at most $(n+1)Hn^{j+1}/X$, strictly below $3^{-nj}$, while it belongs to $3^{-nj}\mathbb Z$.

If w is nonzero it must have at least $k+2$ nonzero terms by ordinary Vandermonde interpolation. List their indices $s_0<\cdots<s_d$. Then
$$
 \boxed{\quad
 3^{\sum_{j=1}^k(s_d-s_{d-j})}\mid w_{s_d},\qquad
 2^{\sum_{j=1}^k(T_{s_j}-T_{s_0})}\mid w_{s_0} .
 \quad}                                                         \tag{3}
$$
For $i<h$ the difference $r_h-r_i$ has 3-order $-h$ and 2-order $T_i$ from the last and first summands respectively. Test (2) against the monic polynomial with roots $r_{s_{d-1}},\ldots,r_{s_{d-k}}$. At the last index its 3-order is $-ks_d$. At each surviving earlier index it is $-\sum_{j=1}^k s_{d-j}$. This gives the first divisibility. At two take roots $r_{s_1},\dots,r_{s_k}$ and reverse the argument. In particular any $H<3^{k(k+1)/2}$ excludes w. The quadratic exponent comes from the whole set of interpolation roots, not just the final one.

## 2. Counting directions

Let $V$ have columns the valuations of $R_i$ for $1\le i\le n$, over all primes in their support. Away from 2 and 3 these are differences of columns for the states, so $d'=\operatorname{rank}V\le r+2$. All entries have magnitude at most
$$
              B=\lceil\log_2 X+2n+2\rceil
$$
since $2^{T_i}x_i=3^iXR_i\le 3^iXe^{1/3}$.

For an integer $D>1$, assume (1) with $H=nD$ and $nD<3^{k(k+1)/2}$. The $D^n$ column combinations with coefficients in $[0,D)$ are distinct. An equality would give w by differencing and adjoining the negative sum as $w_0$. Project onto $d'$ independent rows to obtain
$$
          D^n\le(1+2nDB)^{d'} .                                \tag{4}
$$
In consequence 1 choose $k=\lfloor 3\sqrt{\log L}\rfloor$ and $D=\lfloor L^2\rfloor$. The log of the left of (1) is at most $(3\log3/4+o(1))L<L$. Also $\log(nD)\le(3+o(1))\log L$ while $k(k+1)\log3/2=(4.5\log3+o(1))\log L$. Equation (4) proves the claim.

## 3. Full independence on a shorter interval

If the rank of V is below n, take a minimally dependent set of columns and form the signed maximal minors on a row basis for this set. These give a nonzero kernel vector with coefficients bounded by $(nB)^n$ by determinant expansion, also valid for a zero column. Adjoining the negative sum allows $H=n(nB)^n$.

In consequence 2 take $k=\lfloor L/(2n)\rfloor$. Then
$\log H=(5/3+o(1))n\log L=o(L)$, so (1) holds since $nk\log3\le L(\log3)/2$ and $k\log n=o(L)$. But $k(k+1)\log3/2=(100\log3/8+o(1))n\log L$, contradicting (3). Hence V has full column rank. Taking successive log differences is an invertible triangular change on the n cumulative logs, proving independence of the individual corrections.

## What remains

Even full rank is compatible with ordinary trajectories of finite length. A contradiction needs a mechanism restricting how new independent columns can appear as the clock grows, or a test whose upper bound is smaller than its lower bound. Counting prime factors of the launch alone cannot bound the primes of later states.
