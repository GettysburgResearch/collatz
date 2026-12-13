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

## Near doubling within a shorter time

In the proof one may take **any** integer \(b\) with
\(r\gamma-b\le 1/(32z^2)\) and retain
\(x_{j+r}/x_j>2^{1+r\gamma-b}\). No lower bound on this signed
difference was used. By pigeonholing the fractional parts of
\(0,\gamma,\dots,32z^2\gamma\) into \(32z^2\) equal cells, choose
\(1\le r\le32 z^2\) with \(|r\gamma-b|<1/(32z^2)\).
A segment through index \(256z^5+2z\) therefore contains a rise
by a factor exceeding \(2^{1-1/(32z^2)}\) at this prescribed lag,
which can be selected before seeing the path. This uses no
power-separation estimate.

## Exact drops at upper approximants

There is a converse in the other time direction. Suppose the simple
segment ends at \(x_N\le2^z\), \(z\ge512\). For an integer \(r\ge4\)
put
\[
 b=\lceil r\gamma\rceil,\quad \delta=b-r\gamma,\quad
 R=\frac{r}{2\delta},\quad d=\lceil4z/r\rceil,\quad
 B=(64z^3+d)r.
\]
Suppose \(\delta\le1/(128z^2)\) and \(R\le2^z\). If
\(N\ge(1+\lfloor R\rfloor)B\), then some \(j\) satisfies
\(x_j>2x_{j+r}\). If all the states exceed \(R\), the shorter
condition \(N\ge B\) suffices.

Indeed, suppose there is no such drop anywhere. From any date
\(u\ge B\) with \(x_u\le2^z\), we show that some earlier date
in \([u-B,u)\) has state at most \(R\). First
\(x_{u-dr}\le2^{z+d}\le2^{2z}\). On the grid
\[
  i_h=u-B+hr,\quad 0\le h\le 64z^3,
\]
write \(k'_j=b-A_{j,r}\). If \(k'_{i_h+t}\ge0\) for all
\(h<64z^3,\ 0\le t\le4z\), sum backwards from the last
grid point \(u-dr\). At every grid point \(i_v\),
\[
     \log_2 x_{i_v}+\sum_{v\le h<64z^3} k'_{i_h}
          \le 2z+64z^3\delta\le 5z/2
\]
since the corrections now subtract. A run of at least \(8z^2\)
zeroes follows, as
\(64z^3>5z/2+(5z/2+1)8z^2\). Along this run
\(A_{i_{h+1},t}-A_{i_h,t}=-k'_{i_h+t}\le0\), so the prefix
counts for the first \(4z\) shortcut steps increase weakly.
Their sum must increase strictly at each transition, and has
available range at most \(8z^2-2z\), again impossible.

Thus some \(k'_j<0\) on the grid with the allowed offsets,
and \(j+r\le u\) since \(dr\ge4z\). Our assumption
\(x_j/x_{j+r}\le2\) now forces
\[
  \delta\le\sum_{j\le i<j+r}\log_2(1+1/(3x_i))
        <\sum_{j\le i<j+r}1/(2x_i).
\]
This gives the required earlier small state. Iterating from \(N\)
would produce more than \(\lfloor R\rfloor\) distinct positive
integers at most \(R\), a contradiction.

## A prescribed lag forcing an exact factor of two in one direction

Take \(z\ge512\), \(L=8z^3\), and **any** \(r\ge1\) with
\(|r\gamma-b|\le1/(32z^2)\) for some integer \(b\).
Suppose the segment of distinct states extends through \(Lr+2z\)
and both \(x_0,x_{Lr}\le 2^z\). Then for some
\(0\le j\le(L-1)r+2z\),
\[
                x_{j+r}>2x_j\quad\text{or}\quad x_j>2x_{j+r}.
\]
Only those two sampled endpoints require a height bound.
In particular the lag \(r\le32z^2\) chosen by pigeonholing above
guarantees this test within \(256z^5+2z\) steps.

To see this, put \(b_i=b-A_{i,r}\) and
\[
 f_i=\log_2(x_{i+r}/x_i)-b_i.
\]
The next value satisfies
\[
       f_{i+1}=\log_2\big((x_{i+r}+1/3)/(x_i+1/3)\big)-b_i .
\]
Suppose the conclusion fails. The ratios then lie strictly
between one half and two by oddness. Neither log can be zero
by distinctness, and both lie in \((-1,1)\) with the same sign.
Subtracting the same integer leaves their signs equal and nonzero.
Thus all \(f_i\) have one sign.

If positive, then every \(b_i\le0\). This is exactly the impossible
case of the forward prefix argument with \(k_i=-b_i\ge0\).
If negative, then every \(b_i\ge0\). Sum backwards from the
bounded endpoint \(x_{Lr}\) to get
\[
  \log_2 x_{hr}+\sum_{h\le v<L} b_{vr}
        \le z+L/(32z^2)\le 3z/2 .
\]
The same long run of at least \(2z^2\) zeroes follows.
As in the reverse argument, along it the first \(2z\) prefix
counts increase weakly. Their sum must increase strictly at each
transition, exceeding its range. This proves the exact alternative.

In fact if \(r\gamma-b\le 1/(32z^2)\) and \(f_0>0\), the rise
\(x_{j+r}>2x_j\) is forced with only \(x_0\le2^z\) and the same
time horizon. Indeed in the absence of such a rise a positive
\(f_i\) implies \(b_i\le0\). If \(x_{i+r}>x_i\), the next log
is positive. Otherwise the correction \(+1/3\) raises the log,
again giving \(f_{i+1}>0\). This propagates positivity and yields
the forward contradiction. In particular this applies to any
upper approximant with
\[
  0<b-r\gamma<\log_2(1+1/(3x_0)),
\]
because \(f_0\) includes at least the log correction from \(x_0\).
