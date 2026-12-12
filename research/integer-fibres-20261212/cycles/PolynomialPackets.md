# Polynomial progressions in differences and entropy on a near return

**Proposed written proof.** In a primitive positive odd cycle let
\(2^{a_i}x_{i+1}=3x_i+1\), \(p\) be its period and \(s\) its minimum.
Suppose \(x_i<4s\) throughout. Write \(c_i=2\) for \(x_i<2s\) and
\(c_i=1\) otherwise. Logarithms and entropies are binary, and
\(\gamma=\log_2 3\).

On any sequence of such cycles with \(s\to\infty\), there are lags
\(1\le l=p^{o(1)}\), tending to infinity with
\(\|l\gamma\|\to0\), having the following property. If \(I\) is a
uniform random date modulo \(p\), then for every fixed \(u,v\ge1\)
\[
 \liminf \frac1{uv}
 H\left(\big(c_{I+t+jl}\big)_{0\le t<u,\ 0\le j<v}\right)
                  \ \ge\ \frac{\gamma}{192}.                    \tag{1}
\]
The same inequality holds with the **native valuations** \(a\)
in place of the tags \(c\), for the very same lags. Thus every
subsequential limiting field at these lags has positive entropy
per site for the two shifts. The bound concerns all fixed rectangle
sizes simultaneously. No low-disagreement hypothesis is made.

A finite mechanism behind (1) is quite restrictive. Take any family
of integer trajectories using the two tags on one winding calendar.
The set of pair differences at the terminal date cannot contain a
nonconstant polynomial progression of length \(64q\) and degree at
most \(q\), for any power \(q\) of three, given a past whose length
is logarithmic in the diameter. In particular arithmetic progressions
of length 64 are forbidden. We will also obtain a reconstruction
result from **62 consecutive second differences**.

For the cycle application we use the rank rotation and strict
convexity of [ORDER](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/ORDER.md),
and \(s\le p^{3+o(1)}\) from
[G. Chudnovsky, Theorem 11.1](https://arxiv.org/pdf/2610.28079).
The latter external preprint claims a formal proof of the
irrationality-exponent bound. It has not been replayed here. The
use of the bound is ineffective. The signed triangular carry
alphabet used below also appears in
[AXES](https://github.com/GettysburgResearch/collatz/blob/ef5c4e28af626575140b173f7e19c2c90a67e10d/research/coordinates-20261212/returns/AXES.md).
The finite progression result itself needs no Diophantine input.

## 1. A missing residue at a prescribed depth

Consider any number of pairs of integer trajectories on dates
\(-N,\ldots,0\). The pairs can be unrelated. All use a common
calendar \(b_t\in\{1,2\}\), with no two consecutive ones and no
three consecutive twos. Each individual trajectory satisfies
\[
       2^{b_t}Z_{t+1}=3Z_t+c_t,\qquad c_t\in\{1,2\},\qquad
       b_t=1\ \Longrightarrow\ c_t\le c_{t+1}                      \tag{2}
\]
on the available dates. The signed difference of two trajectories
is written \(D_t\), and its signed tag difference \(f_t\).
The newest signed tag difference is determined by \(D_{t+1}\)
modulo 3 since \(f_t\in\{-1,0,1\}\).

Suppose \(k\ge0\) and \(N\ge k+4\). In the four departures
immediately before date \(-k\) there is a pair with windings
\(1,2\) in that order. Indeed a string lacking such a pair is some
twos followed by some ones and has length at most three. Choose
\(0\le h\le2\) so the pair ends with arrival at \(-(k+h)\).
Put \(K=k+h\).

There cannot be eight terminal values \(D_{0,j}\) among our pairs
which agree modulo \(3^K\) and are all different modulo \(3^{K+2}\).
In fact their last \(K\) signed tag differences coincide by successive
reduction modulo three. Each backward step divides differences
between the trajectories of D by three and multiplies them by
\(2^{b_t}\). At date \(-K\) the eight states are therefore distinct
modulo nine. But for a triangle starting at \(t=-K-2\),
\[
              8D_{t+2}=9D_t+3 f_t+2 f_{t+1}.
\]
The unpaired tag numerator \(3(c_t-1)+2(c_{t+1}-1)\) takes only
the values \(0,2,5\). Thus the signed numerator is among
\(0,\pm2,\pm3,\pm5\), only seven possibilities modulo nine.
This proves the assertion.

## 2. Extracting eight residues from a polynomial

Let \(q=3^a\), \(a\ge0\), and let \(P\) be a nonconstant rational
polynomial of degree at most \(q\), integer-valued at the nonnegative
integers. Suppose the terminal list contains
\[
                 P(0),P(1),\ldots,P(64q-1),\qquad |P(j)|\le U
\]
for these indices. Assume \(U\ge1\) and
\(N\ge \lceil\log_3(2U)\rceil+4\).

The following elementary property will be used repeatedly.
Every integer-valued polynomial R of degree less than q satisfies
\[
                   R(i+q)\equiv R(i)\pmod3 .
\]
Indeed with E the unit shift, \((E-1)^q\equiv E^q-1\pmod3\)
by the binomial theorem in characteristic three, and
\((E-1)^q R=0\). The same conclusion holds at a step Q which
is any positive multiple of q.

The polynomial \(P(i+q)-P(i)\) is nonzero of degree less than q.
Divide it by the largest common power \(3^k\) of all its values on
the nonnegative integers. The result \(R\) is integer-valued, and
some \(0\le i_0<q\) satisfies \(R(i_0)\not\equiv0\pmod3\) by
the period just proved. In particular \(3^k\le2U\), so choose h
and K by §1.

For clarity, at each step \(Q=q3^b\) we have an integer-valued
polynomial
\[
          R_b(i)=\frac{P(i+Q)-P(i)}{3^{k+b}},\qquad
                        R_b(i)\equiv R(i)\pmod3 .
\]
For the induction, \(R_0=R\). If the claim holds at b then
\(S_b(i)=(R_b(i+Q)-R_b(i))/3\) is integer-valued, again of degree
less than q. Hence \(S_b(i+Q)\equiv S_b(i)\pmod3\). In particular
the next three successive values at stride Q sum to
\[
         R_b(i)+R_b(i+Q)+R_b(i+2Q)\equiv3R_b(i)\pmod9 .
\]
Dividing by three proves the next step.

Now take \(Q=q3^h\) and use indices \(i_0+vQ\), \(0\le v<8\).
The largest is at most \(q-1+7\cdot9q=64q-1\). The values agree
modulo \(3^K\). If two indices differ by \(wQ\) with \(3\nmid w\),
their values differ modulo \(3^{K+1}\) since all successive
normalized steps agree with \(R(i_0)\) modulo three. If \(3\mid w\)
then \(w=3\) or 6, and the same argument at stride \(3Q\) separates
them modulo \(3^{K+2}\). This contradicts §1 and proves the
polynomial progression exclusion.

## 3. Consecutive curvatures as identifiers

In the cycle let \(Y_0<\cdots<Y_{p-1}\) be the sorted labels
\(c_i x_i\in[2s,4s)\), and let \(r_i\) be the rank at date i.
Extend Y by \(Y_{r+p}=2Y_r\). Put \(A=\sum_i a_i\), \(e=A-p\).
The rank and curvature inputs give, for all large s,
\[
   r_{i+1}=(r_i+e)\bmod p,\qquad \gcd(e,p)=1,\qquad
   Y_{r+2}-2Y_{r+1}+Y_r>0\quad(0\le r<p).
\]
The winding is \(b_i=1+\lfloor(r_i+e)/p\rfloor\) and
\[
 2^{b_i}Y_{r_{i+1}}=3Y_{r_i}+c_i,\qquad
 a_i=b_i+\log c_{i+1}-\log c_i.
\]
This implies (2). Also \(A/p=\gamma+O(1/s)\) by the product of
the cycle equations, so the winding restrictions of §1 hold for
large s. There are at most \(l+1\) calendar words of length l by
cutting the initial rank phase at l thresholds.

Use \(N=\lceil\log_3(8s)\rceil+4\). Consider packets
\(Y_{r_i+jH}\) with fixed nonzero integer H, indexed by
\(0\le j<64q\). Use only starting dates i for which all indicated
ranks \(r_{i+t}+jH\) are fundamental on \(-N\le t\le0\).
These packets obey (2) with the common calendar within each
packet, since both endpoints of each translated rank step remain
fundamental.

Put \(d=q+1\). Within any one class having the same N past windings,
the **d-th forward differences in j** of the packet identify i.
Indeed equal lists of d-th differences make the difference of the
two packets a polynomial of degree below d on their index range.
This follows by the binomial interpolation formula from the first d
values, which also gives an integer-valued extension. The difference
is at most \(4s\) in absolute value, so §2 makes it constant. But
strict convexity makes \(Y_{r+H}-Y_r\) strictly monotone in r where
both ranks are fundamental. Thus the two starting ranks agree, as
claimed.

For \(q=H=1\), only \(O(\log s)\) starting ranks fail the
fundamental-rank test, and there are \(O(\log s)\) past-calendar
classes. Thus each vector of 62 consecutive curvatures identifies
at most \(O(\log s)\) ranks even with exceptions included.

## 4. Small measurements at a near return

We now use the cited exponent bound. Since
\(0<A/p-\gamma\ll1/s\) and \(\|p\gamma\|\gg_\epsilon
p^{-2-\epsilon}\), we have \(s\le p^{3+o(1)}\). The curvature
also gives \(s\gg p^2\) by summing the increasing positive integer
gaps. Choose powers of three q tending to infinity with
\(q=o(\sqrt{\log p})\), and put
\[
              d=q+1,\qquad m=64q,\qquad T=\lceil p^{3/q}\rceil .
\]
By the pigeonhole principle there are \(1\le l\le T\) and an
integer w such that \(H=le-wp\) satisfies \(|H|\le p/T\).
Here \(H\ne0\) for large p, by coprimality. Since
\(e/p\to\gamma-1\), any such l tends to infinity,
\(\|l\gamma\|\le1/T+O(T/s)\), and \(l=p^{o(1)}\).

Use the m-column packet from §3 at this H. Whenever all the
ranks are fundamental, its values \(V_j=Y_{r_i+jH}\) satisfy
\[
                   V_{j+1}=\lambda V_j+O(T),\qquad
     \lambda=2^{l(\gamma-1)-w},\qquad |\lambda-1|\ll 1/T .
\]
Indeed the physical time shift is l and its logarithmic
correction is at most \(O(l/s)\). The winding count for that
shift is \(l+w\), as both packet endpoints are fundamental.
These constants are independent of q. With \(\Delta\) the forward
difference in j, a fixed absolute C thus gives
\[
 \begin{split}
   |\Delta^d V_j|&\le 4s(C/T)^d + C T\,2^d
                \le p^{3/q+o(1/q)}
 \end{split}                                                       \tag{3}
\]
**provided the growth of q is chosen slowly enough**. For the first
inequality, iterate \(\Delta V=(\lambda-1)V+E\),
\(\|E\|_\infty\ll T\), using
\(\|\Delta^k E\|_\infty\le2^k\|E\|_\infty\). For the second,
write \(s\le p^{3+\epsilon_p}\) with \(\epsilon_p\to0\) and take
\(q\epsilon_p\to0\), in addition to \(q^2=o(\log p)\).

Choose n with
\[
   n=(3/q+o(1/q))\log_3 p,\qquad
       3^n/2>2\max |\Delta^d V_j| ,
\]
using (3). In particular \(n\to\infty\). All but \(o(p)\) starting
dates i have fundamental packet ranks on the whole interval
\(-N\le t\le n\), since the exceptional fraction is at most
\((N+n+1)m/T=o(1)\).

Suppose two such dates have the same calendar on this interval
and the same \(m\times n\) array of future tags. Taking d-th
differences in (2), their measurement differences at date zero are
divisible by \(2^{\sum_{t=0}^{n-1}b_{i+t}}\ge3^n/2\). They vanish
by the height bound. Hence the dates agree by §3.

## 5. Entropy

The array of tags on the good dates, together with a calendar word
from \(O(N+n)\) choices, identifies the start. Thus its entropy for
a uniform start is at least \((1-o(1))\log p\) by conditioning on
the good event. On that event the same conclusion holds for the
array of native valuations. The calendar and the first tag in each
of the m columns suffice to pass from these valuations to the tag
array, at further cost only \(m=o(\log p)\) bits.

Since \(mn=(192+o(1))\log_3 p\), these arrays have entropy per
site at least \(\gamma/192-o(1)\). To deduce (1), tile a large
array by \(u\times v\) rectangles and use subadditivity. All the
rectangle laws are identical by uniform choice of I, and an
\(o(1)\) fraction of the sites is left over. Their contribution
per site is bounded since all native valuations are at most three.
This proves the two claims. Equivalently one may take any weak
limit on finite rectangles and then use the entropy infimum over
rectangles of the resulting stationary field.

## Scope

The result forces joint complexity across a family of shifts whose
angular displacement tends to zero. It allows positive-entropy
arrays. It gives no contradiction for all fourfold cycles, and does
not apply to arbitrary spreads or escaping trajectories.

## Finite replay

[PolynomialPackets.lean](PolynomialPackets.lean) proves
`PolynomialPackets.constant_packet`, including the triangle mask,
the polynomial extraction and the extension from finitely many
differences. The theorem uses backward time with the actual
denominators 2 and 4, assumes the \(q\)-stride differences at the first
q positions have magnitude at most \(3^{N-4}\), and concludes constancy
of all \(64q\) terminal differences from vanishing differences of
order \(q+1\). Its only reported axioms are `propext`,
`Classical.choice` and `Quot.sound`. The application to cycles,
near-return estimates and entropy argument are on paper.

[test_polynomial_packets.py](test_polynomial_packets.py) directly
tests 1,200 signed integer-valued polynomial and stride cases
through degree 81. It also exhausts the allowed length-nine
calendars and their tag histories to check the seven-child bound
in 126 calendar and depth cases. Run with Python 3.9 or later.
