# A fixed ratio-three window for full convergence

**PROPOSED written criterion.** Use the shortcut Collatz map
$T(2v)=v$, $T(2v+1)=3v+2$ and let $q_n$ count odd departures
in n steps. For even n put
$$
          X=(4/3)^{n/2-65},\qquad \nu=\tfrac12\log(4/3).
$$
On $2X/3<x\le 2X$ with $q_n(x)=n/2$, give x the score

| Range | $T^n x$ even | $T^n x$ odd |
|---|---:|---:|
| $2X/3<x\le X$ | 0 | $-4$ |
| $X<x\le32X/27$ | 3 | $-1$ |
| $32X/27<x\le 2X$ | 3 | 0 |

Write this score as $F_n(x)$, zero outside the sample.
Let $d_1$ denote the logarithmic density of the standard
basin and $d_{\rm extra}$ the combined logarithmic density
of the basins of any other cycles. We claim
$$
 \boxed{\displaystyle
      \limsup_{n\to\infty,\ 2\mid n}
        \frac{\sqrt{\pi n/2}}\nu\sum_{x\ge1}\frac{F_n(x)}x
           \ \le\ d_1-d_{\rm extra} .}                            \tag{1}
$$
In the absence of extra cycles the limit exists and equals
$d_1$. Thus proving that the left side is **at least one**
would settle full convergence, and conversely full convergence
implies equality to one. The lower bound remains open.

The test uses a fixed ratio and a fixed shift of the exponent.
The inputs are [CROSSING](CROSSING.md), [WINDOW §1](WINDOW.md)
and their stated dependencies including Tao's Proposition 7.3.
[Finite checks](check_crossing.py) include the signs at the
cutoffs, the lap comparison and the standard fold.
The proof makes no assumption about how many other cycles
could exist or how much time can pass before a finite arrival.

## 1. The two terms

Let $D_n(X)$ be the signed crossing in CROSSING (1) and let
$$
      O_n(X)=\sqrt{\frac{\pi n}{2}}
          \sum_{\substack{2X/3<x\le32X/27\\q_n(x)=n/2\\
                                        T^n x\ \mathrm{odd}}}\frac1x .
$$
The sum after multiplying by $\sqrt{\pi n/2}$ in (1) equals
$3 D_n(X)-O_n(X)$ by direct inspection. We have
$$
          \lim D_n(X)=\nu(d_1+d_{\rm extra}).                     \tag{2}
$$
Indeed $X=R e^{-b}$ with $R=(4/3)^{n/2}$ and
$b=65\log(4/3)$. In CROSSING (3) use the fixed displacement
case of $s=0$. The only smallness needed in that proof is
$2e^{-b}<e^{-18}$, which holds since
$\log(4/3)>.28768$ and $\log2<.69315$.
The latter comparison follows by the first few terms and
geometric tail of the series for the inverse hyperbolic tangent.

We will show
$$
                   \liminf O_n(X)\ge\nu(2d_1+4d_{\rm extra})       \tag{3}
$$
with equality and a limit if there are no extra cycles.
These two statements give (1).

For the part of $O_n$ ending at the standard pair, use the
two rows of [WINDOW §2](WINDOW.md). The odd endpoints occur
at $j=2l+2$ steps after 4, with $x/R=U(3/4)^l$.
The interval in $O_n$ has endpoint ratio $16/9=(4/3)^2$.
It lies below the first value $U\ge e^{-9}$, so it contains
exactly two of these terms at each U. The scaled mass
therefore tends to $2\nu d_1$ by [ONE_GRADE (3)](ONE_GRADE.md).
No nonrepeating path can contribute, by the same product bound.

## 2. The rise of any extra cycle

This is the key geometric observation. Let m and M be the
least and greatest values of an extra cycle, of period p.
Its log decrement per lap in the homogeneous coordinate is
$$
                 \Delta=\sum_{v\ \mathrm{odd\ on\ lap}}
                                    \log(1+1/(3v))>0 .
$$
We have
$$
                         \log(M/m)\ge5\Delta.                    \tag{4}
$$
Indeed every odd state $v\ge5$ on the lap is followed by
$(3v+1)/2\ge v+2$. The intervals $[v,v+2]$ therefore lie in
$[m,M]$ and have disjoint interiors by integrality and
oddness. Also
$$
              (1+1/(3v))^5\le1+2/v .
$$
To verify it set $t=1/(3v)\le1/15$. Then
$5+10t+10t^2+5t^3+t^4<6$ by evaluation at $1/15$.
Integrating $1/u$ over the disjoint intervals proves (4).

Use the coordinate $v_j(y,U)=\log(yU)+q_j(y)\log3-j\log2$
of [CROSSING §4](CROSSING.md), where the trajectory from y
reaches this cycle. Take the first visit to m, followed
by the next visit to M. Over this segment the log coordinate
gains at least
$$
                  \log(M/m)-\Delta\ge4\Delta .                    \tag{5}
$$
In fact it is the actual log ratio less the correction
sum on this segment, which is part of a single lap.
Write a for the log coordinate at that first visit to m.
We have $a\ge-18$ for $e^{-9}\le U\le1$ since the path
to the first visit is simple. Each later occurrence of
this segment has both endpoints shifted down by one
additional $\Delta$.

Take $B=\log(X/R)=-b<-18$. On at least **four** of the
successive segments the log coordinate begins at or below
B and ends strictly above B. Indeed the possible lap indices
i satisfy $a-i\Delta\le B<a'-i\Delta$ with $a'-a\ge4\Delta$
by (5), giving at least four nonnegative integers by
the half-open convention. These segments do not overlap.
Each upward crossing has an odd departure and starts
at $v_j\in(B-\log(3/2),B]$. This strip is contained in
the one used for $O_n$. The argument works even at
a threshold equal to one of the initial coordinates.

## 3. Passing these visits to the sample

Use the same strict roots y as in [CROSSING §2](CROSSING.md).
For one such y eventually in an extra cycle, condition (4)
of WINDOW holds at all dates apart from its n cutoff.
For any fixed finite list of dates j, the scaled odd counts
from that root converge by [CELLS (3)](../bit/CELLS.md)
to
$$
     \frac1y\int\sum_j\mathbf1_{\{T^j y\ \mathrm{odd}\}}
       \mathbf1_{\{B-\log(3/2)<v_j(y,U)\le B+\log(32/27)\}}
                                    \,d\Lambda_y(U).
$$
This follows with fixed interval tests and
$\exp(-r_j(y)^2/(2n))\to1$. The integrands are nonnegative,
so one can exhaust all j and all such roots for a lower
bound. By §2 the sum over all dates is at least four at
every U. Applying [CROSSING (4)](CROSSING.md) gives
$4\nu d_{\rm extra}$ in addition to the standard mass.
This proves (3). If no other cycle exists the standard
mass accounts for the whole sample, completing the proof.
