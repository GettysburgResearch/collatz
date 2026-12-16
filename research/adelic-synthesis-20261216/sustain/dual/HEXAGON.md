# A hexagonal section bound for every amount of trimming

**PROPOSED elementary variant of prior work.** The exponent here
is already obtained for digit changes by [Cinna Davis's project][CD],
which lifts small-residue triangles to disjoint cubes and integrates
a weighted identity over their sections. See also the earlier
run analysis of [Jessica Liu][Liu] and the classical opposite
triangle packing problem of [Eggleston][Egg]. We give a direct
two-scale inequality for an arbitrary observation rectangle.
It includes the amount left uncovered after trimming each
interval by a variable z, as needed in [Triangles](../orbit/TRIANGLES.md).
The stronger arithmetic input for the non-elementary application
is separate in [Quarter](QUARTER.md).

## 1. Result

Use $d=\log_2 3$, $M,W$ positive integers with $W\le M/8$.
For any odd binary integer m define, as in Triangles §2, the
intervals in each row $0\le a<M$ by
$$
  [u,v),\qquad u=2+\log_2|s|,\qquad
  v=\min(W,v_2(3^a m-s)),\qquad
              s\text{ a nonzero odd ordinary integer}.
$$
Use infinite valuation at zero and discard empty intervals.
For $2d\le z\le W$,
$$
   \boxed{\quad
      F(z)=MW-\sum_{\rm rows,\ intervals}(v-u-z)_+
                \ \ge\ \tfrac14 M W^{d-1} z^{2-d}.
       \quad}                                                  \tag{1}
$$
The exponent in (1) comes from the factor $3/4$ when z is halved.
The letter d is also the amount of motion per row. Only the first
interpretation determines the exponent.

## 2. Filling the spaces between rows

Within a row the intervals have disjoint interiors. At a common
point x the difference of two residues is divisible by a power of
two greater than $2^x$ yet has absolute value at most $2^{x-1}$.
A residue s continues by multiplication by three, preserving v
and increasing u by d, until the interval dies or the rows end.
If $3\mid s$ in a positive row its predecessor is $s/3$.
Each maximal chain beginning in row b with endpoints u and v
therefore gives a triangle
$$
          y\ge bd,\qquad x-y\ge u-bd,\qquad -x\ge -v,
               \qquad \ell=v-u>0.
$$
Keep the full triangle even if it extends above $Y=Md$.
Their interiors are disjoint. Indeed at the later of two birth
rows the two sections are either disjoint or one is empty.
Afterwards each section can only shrink. All sections lie in
$0\le x\le W$. Use projected area $dx\,dy$.

For a level y write $h_i(y)$ for the section length of triangle
i, using zero outside its vertical range. Set
$$
   U(r)=\int_0^Y\sum_i (h_i(y)-r)_+\,dy,\qquad
                         G(r)=WY-U(r)\quad (0\le r\le W).
$$

## 3. A simultaneous change of all three projections

The three coordinates $a=(y,x-y,-x)$ sum to zero.
For a triangle $a_j\ge b_j$, put $\ell=-\sum b_j$.
Each coordinate ranges over $[b_j,b_j+\ell]$.
Two disjoint open triangles must have disjoint open projection
intervals in at least one coordinate. Indeed the sum of the
coordinatewise maxima of their two lower corners is nonnegative,
since otherwise a point of sum zero could be chosen strictly
above both corners. If one corner dominates, this is impossible.
Otherwise one corner exceeds the other in exactly one coordinate,
possibly after interchanging the corners. Substituting this single
increase into the other corner must raise its sum to at least
zero. Thus the increase is at least the full length of the other
interval. This argument uses three coordinates.

In a plane $\sum a_j=r$ intersect the same boxes
$\prod_j[b_j,b_j+\ell]$. The sections remain disjoint up to
boundaries. Project by $y=a_1,\ x=-a_3$. All still have
$0\le x\le W$. Their total area inside $0\le y\le Y$ is at most
WY. In each box put $c_j=a_j-b_j$. Then $0\le c_j\le\ell$
and $\sum c_j=\ell+r$. The **full** area of its section is
$$
       \tfrac12(2\ell-r)_+^2-\tfrac32(\ell-r)_+^2 .            \tag{2}
$$
Indeed the three variables $\ell-c_j$ sum to $2\ell-r$.
Subtract the three caps where one exceeds $\ell$. Their
interiors are disjoint for $r\ge0$. This is an ordinary
triangle or hexagon, possibly empty.

## 4. The clipped edge

Without the top edge in y, (2) would sum exactly to four times
the area after trimming by $r/2$ minus three times the area after
trimming by r. We give the error **in section lengths at the
edge**, so it remains small even if large triangles cross it.

For one box at $y=b_1+t$, $0\le t\le\ell$, the actual section
width at level r is $w=(\ell-|t-r|)_+$, by the two remaining
coordinates. Put $h=\ell-t$. Then
$$
            |4(h-r/2)_+-3(h-r)_+-w|\le 2r .
$$
For $h\ge r$ the combination of positive parts is $h+r$ and
$h-r\le w\le h+r$. For $h<r$ both values lie in $[0,2r]$.
The part above Y has vertical length exactly $h_i(Y)$ for
each box crossing the cut. Since $\sum h_i(Y)\le W$ and
there are no boxes born above Y, the total absolute error
from discarding it is at most $2rW$. Thus
$$
        4U(r/2)-3U(r)\le WY+2rW,\qquad
               G(r/2)\ge\tfrac34 G(r)-rW/2 .                  \tag{3}
$$
Iterate from $G(W)=WY$. At the kth halving the normalized
loss, after division by $(3/4)^k$, is at most
$(2W^2/3)\sum_{i\ge0}(2/3)^i=2W^2$. Therefore
$$
  G(W2^{-k})\ge(3/4)^k(WY-2W^2).
$$
For general $0<r\le W$, round r down to the next dyadic value
and use monotonicity. This gives
$G(r)\ge(3/4)(r/W)^{2-d}(WY-2W^2)$.

Finally on $ad\le y<(a+1)d$ every width present at the start
falls by at most d before reaching zero. Hence
$d F(z)\ge G(z-d)$ when $z\ge d$. Since $z-d\ge z/2$ and
$Y\ge8d W$, the preceding estimate proves (1), with room in
the constant.

## 5. Binary digits

At $z=4$ each unit cell $[j,j+1)$, $3\le j\le W-5$, is covered
after trimming if bits $j-3$ through $j+4$ are all equal and
$j>3$. Use their common value to choose the signed representative
s modulo $2^{j+5}$ with $|s|\le2^{j-3}$. It is odd, and gives
$u\le j,\ v\ge j+5$. Thus a digit change accounts for at most
a fixed number of uncovered cells, apart from bounded end costs
per row. In particular for $W=\lfloor M/8\rfloor$ there are
$\gg M^{\log_2 3}$ changes within the observed low bits at
large M, uniformly in m. This agrees with the elementary
exponent in [Davis][CD]. The full binary digit problem admits
a stronger $M^{2-o(1)}$ lower estimate by the [line argument][Line].

[CD]: https://itsdavis.com/solved-conjectures/results/erdos-1146-expansion/cube-sections/
[Line]: https://itsdavis.com/solved-conjectures/results/erdos-1146-expansion/subspace/
[Liu]: https://aixiv.online/pdf/2612.03224
[Egg]: https://doi.org/10.1017/S0305004100027997
