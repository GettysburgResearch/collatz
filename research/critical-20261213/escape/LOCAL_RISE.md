# A prescribed lag on every sufficiently long simple segment

**PROPOSED elementary theorem.** Consider any segment of distinct
positive odd integers satisfying
\[
      2^{a_i}x_{i+1}=3x_i+1,\qquad a_i\ge1 .
\]
Take an integer \(z\ge512\) with \(x_0\le2^z\), put
\(\gamma=\log_2 3\) and \(L=8z^3\). For **every** integer lag
\[
       r\ge1,\qquad
       0<\theta=\{r\gamma\}\le(32z^2)^{-1},
\]
if the segment continues through index \(Lr+2z\), there is some
\(j=hr+t,\ 0\le h<L,\ 0\le t\le2z\), with
\[
      x_{j+r}>2^{1+\theta}x_j>2x_j,\qquad x_j<2^{3z}.
\]
The starting value need not be minimal. In particular, this holds
at every starting date of an escape with a suitable bit bound.
The assertion concerns the prescribed lag and its waiting time.
It gives no general upper bound on an escaping trajectory.

## An absolute correction bound on every simple segment

Interpolate the shortcut states using \(T(x)=x/2\) on evens and
\((3x+1)/2\) on odds. The states remain distinct, since an even
state determines its next odd endpoint and the evens along a
single halving run are distinct. Write \(R\) for the sum of their
reciprocals, including the odd states. We claim \(R<224\).

The contribution below \(2^{256}\) is at most
\(1+256\ln 2<181\). For the shell \(2^h\le y<2^{h+1}\),
\(h\ge256\), the last \(h\) places of the segment contribute
at most \(h2^{-h}\). Else let \(q\) be the number of odd inputs
in the next \(h\) shortcut steps. Every word occurs at most once
within the shell, since equal words imply \(2^h\) divides the
starting difference. Thus the terms with \(q>3h/5\) contribute
at most
\[
   2^{-h}\sum_{j>3h/5}\binom hj
       \le [\tfrac54(2/3)^{3/5}]^h<(99/100)^h
\]
by weighting with \((3/2)^j\). The other terms satisfy
\(T^h y\le3^q(y/2^h+1)\) because after multiplying by
\(2^h/3^q\) the added terms sum to at most
\(\sum_{j<h}2^j\). Consequently
\(T^h y/y\le 2(3^{3/5}/2)^h<2(97/100)^h\).
These later points are distinct for this fixed \(h\), so the
remaining contribution is at most \(2(97/100)^h R\).
Summing for \(h\ge256\) gives
\(R<181+1+8+R/8\), proving the claim. In particular
\[
       \sum_i \log_2(1+1/(3x_i))\le R/(3\ln2)<112 .
\]

## Proof of the rise

Write \(A_{i,t}=\sum_{0\le j<t}a_{i+j}\),
\(b=\lfloor r\gamma\rfloor\), and \(k_i=A_{i,r}-b\).
It suffices first to force \(k_{hr+t}<0\) at one of the indicated
indices. Suppose instead that all \(k_{hr+t}\) for
\(0\le h<L,\ 0\le t\le 2z\) are nonnegative.
The total log correction is less than \(112\le z/4\).
For \(0\le h\le L\), summing the equations through date \(hr\) gives
\[
  \log_2 x_{hr}+\sum_{v<h} k_{vr}
      \le z+h\theta+z/4\le 3z/2.
\]
Thus all sampled starts lie below \(2^{2z}\), and at most \(3z/2\)
of the \(L\) nonnegative integers \(k_{vr}\) are positive.
Some run of zeroes has length at least \(2z^2\), since
\(L>3z/2+(3z/2+1)2z^2\).

For each zero in that run and every \(0\le t\le2z\),
\[
       A_{(v+1)r,t}-A_{vr,t}=k_{vr+t}-k_{vr}\ge0 .
\]
Consequently, over the consecutive sampled starts of the run
and its one following start, the number of odd inputs among the
first \(t\) shortcut steps never increases, for any \(1\le t\le2z\).
The odd input dates from \(x_i\) are \(A_{i,0},A_{i,1},\ldots\), and at most \(2z\)
odd steps are needed to determine the first \(2z\) parities.

These parity strings are distinct. Otherwise the affine difference
after \(2z\) steps would require \(2^{2z}\) to divide the difference
of two distinct positive starts smaller than that modulus. Hence
the sum of the \(2z\) prefix counts decreases strictly at every
transition of the run. Its total available decrease is at most
\(\sum_{t=1}^{2z}(t-1)=2z^2-z\), a contradiction.

Choose the first such \(j\) among the indicated indices, so
\(j=hr+t,\ 0\le h<L,\ 0\le t\le2z\) for some \(h,t\).
All earlier \(k_{vr}\) with \(v<h\) are nonnegative. Hence
\(x_{hr}\le2^{3z/2}\) by the same calculation. Every odd
step satisfies \(x_{i+1}+1\le(3/2)(x_i+1)\), whence
\(x_j<2^{3z}\). Multiplying the \(r\) odd equations from
\(j\) gives \(x_{j+r}/x_j>2^{r\gamma-b+1}\), as required.

## Lags exist with a polynomial bound

For \(z\ge512\), a qualifying \(r\) exists with
\(r\le2^{636}z^{104}\). Use the elementary power-separation
proof in [LOG](https://github.com/GettysburgResearch/collatz/blob/5e44c772f02353a9682e7af53a12a54b722dcb2d/research/pointwise-20261213/sorted/LOG.md), in particular
\[
 |B\ln 2-d\ln 3|>2^{-376}d^{-52},\qquad 1\le d\le B\le2d.
\]
Take the first lower continued-fraction convergent \(b/r\) to
\(\gamma\) whose **next** denominator exceeds \(32 z^2\).
Convergents alternate sides, so the preceding upper convergent
has denominator \(d\le32 z^2\). Its numerator \(B\) lies between
\(d\) and \(2d\), and
\[
  2^{-376}d^{-52}< |B\ln2-d\ln3|<1/r .
\]
This gives the claimed bound. The next-denominator condition gives
\(0<r\gamma-b<1/(32z^2)\). Thus the waiting time can be taken
polynomial in the bit bound, of order \(z^{107}\).
