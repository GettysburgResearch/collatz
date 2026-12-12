# Two congruence tests with adjustable scale and ternary exponent

Here is an elementary simultaneous nonresonance lemma motivated by
[CRITICAL_CRT](../ramanujan/CRITICAL_CRT.md). The range of parameters
is part of the hypothesis. In particular the proof needs a free
**strip** of slopes. It does not show that the slopes selected by a
single integer trajectory contain such a strip.

Use \(\gamma=\log_2 3\). Let \(0<\epsilon<1/2\) and H be sufficiently
large in terms of \(\epsilon\). On a grid of integer pairs
\[
  R\le r\le R+64H,\qquad \lceil H/16\rceil\le m\le H ,
\]
with \(R\ge0\) an integer, let the nonnegative integers \(q=q(r,m)\)
be arbitrary subject to \(|\gamma q-m|\le\epsilon m/20\).
There is a pair in this grid at which **neither** of the following
two systems has a nonzero integral pair \((d,t)\):
\[
 \begin{array}{ll}
 A:\ d\equiv3^r t\bmod 2^{3m}, &
      |d|\le 2^{(1-\epsilon)m},\quad |t|\le 2^{(2-\epsilon)m},\\
 B:\ d\equiv3^{r+q} t\bmod 2^{2m}, &
      |d|,|t|\le 2^{(1-\epsilon)m}.
 \end{array}                                                       \tag{1}
\]
This statement is uniform even as \(H/\log(2+R)\to0\).

## 1. A single rational on each connected component

All logarithms below are binary. For either test write a solution
as \(\lambda=3^{-a}d/t\), with \(a=r\) or \(r+q\), respectively.
Both d and t have to be nonzero by the size bounds. Give each
successful test occurrence one such rational label, choosing
any solution.

Two sites with the same test and both coordinate differences
at most one have the same label. Indeed write \(h=\min(m,m')\)
and \(b=3\) or 2, depending on the test. After ordering so \(a'\ge a\),
\[
                   2^{bh}\mid d't-3^{a'-a}dt'.
\]
The absolute value of the right side is strictly smaller than
\(2^{bh}\), since the two products before the power of three
are at most \(2^{(b-2\epsilon)(h+1)}\), and
\(\gamma|a'-a|\le\gamma+1+\epsilon(h+1)/10\).
This also proves uniqueness at a single site.

For a fixed label put \(c=-\gamma v_3(\lambda)\). Then
\[
                  |\gamma a-c|\le 2m .
\]
Indeed the difference is \(\gamma v_3(d/t)\). In particular
no connected chain of sites of either test, allowing even
diagonal adjacencies, can have horizontal extent greater than
\(6H\) for large H.

## 2. A long vertical chain would leave a hole

Assume every grid site satisfies at least one test. Restrict to
the inner strip \(R+16H\le r\le R+48H\). Color sites satisfying
A black and all remaining sites white. By the rectangular grid
crossing lemma, there is a black crossing from bottom to top
or a white crossing from left to right, allowing diagonal
adjacencies. One proof subdivides every grid square by a diagonal,
adds a black vertex adjoining all bottom sites and another for
the top, and white vertices adjoining the left and right sides.
Connect adjacent new vertices around the exterior. The resulting
triangulated disk has alternating colors at its four outer
vertices. Follow the interface through triangles from any
outer bichromatic edge. Each triangle on the interface has
exactly two bichromatic edges, so it must end at a different
outer edge. The black vertices along the interface connect
the black endpoints of these edges, and likewise for white.
One of these connections joins opposite exterior vertices.
Removing the two exterior vertices gives the desired crossing.

White cannot cross horizontally by §1. Thus a common rational
\(\lambda\) serves A at the bottom and top. Write
\(\lambda=3^{-c/\gamma}u/v\) with \(u,v\) relatively prime
nonzero integers, \(3\nmid uv\), \(v>0\). Put
\(\alpha=\log|u|,\ \beta=\log v\).
The bottom A occurrence gives
\[
              \alpha\le \lceil H/16\rceil,\quad
              \beta\le 2\lceil H/16\rceil .
\]
The top A occurrence gives \(v_2(1-\lambda)\ge2H\), with
infinite valuation allowed. Indeed
\(v_2(3^rt-d)\ge3H\), while
\(v_2(t)=v_2(d)\le H\). In particular u and v are both odd.

Take \(m=\lfloor H/3\rfloor\), and r the nearest integer to
\((c-2m+\beta)/\gamma\). The horizontal margins above ensure this
site lies in the original grid. Both \(r,r+q<c/\gamma\) for H
large. The rational approximants
\[
   3^r\lambda=\frac{u}{v\,3^{c/\gamma-r}},\qquad
   3^{r+q}\lambda=\frac{u}{v\,3^{c/\gamma-r-q}}
\]
are reduced and their denominators have logarithms
\(2m+O(1)\) and \(m+O(1)+\delta\), respectively, with
\(|\delta|\le\epsilon m/20\). They are valid modulo \(2^{3m}\)
and \(2^{2m}\), respectively, since \(v_2(1-\lambda)\ge2H\).
In each test the candidate from (1) would have to equal this
rational exactly. In fact the cross difference is divisible
by the indicated modulus and strictly smaller than it, using
\(\alpha<m/4\), the denominator sizes and the slack
\(\epsilon m\) in (1). But each displayed denominator exceeds
the corresponding bound on \(|t|\) in (1). This is impossible.
It proves the lemma.

The reason to choose r on this side of the vertical chain is
that the two test denominators shorten by almost exactly m bits
between them. The endpoint \(r+q\) need not be fixed in advance.

## 3. Consequence for the two CRT maps

Put \(M=2^m,\ N=3^r,\ Q=3^q\) at the resulting site.
Suppose a block produces an integer C in an interval of length
\(2^{m+o(m)}\), with different admissible words giving different
integers. Consider either map
\[
  C\longmapsto \frac{N z+C}{M^2}\bmod M,\quad 0\le z<M^2,
       \qquad
  C\longmapsto \frac{QN z+C}{M}\bmod M,\quad 0\le z<M ,
\]
where z is determined by the integrality of its quotient.
Each map costs at most \(2\epsilon m+o(m)\) bits of word
multiplicity. Indeed in a single fiber split the C and z ranges
into intervals of lengths \(2^{(1-\epsilon)m}\) and
\(2^{(2-\epsilon)m}\) for the first map, or both of length
\(2^{(1-\epsilon)m}\) for the second. No rectangle contains
two points by subtraction and (1), and their number gives the
bound. The first map can also be multiplied by Q after reduction.
