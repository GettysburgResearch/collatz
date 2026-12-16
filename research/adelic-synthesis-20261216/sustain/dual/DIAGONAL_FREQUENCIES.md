# The exceptional frequencies on a ternary progression

**PROPOSED.** This argument adapts the reciprocal method of
[Cinna Davis's project][Rec] to a different line in the
three-place geometry. Credit for the method, including the
nested time intervals, belongs there. That note counts bad binary
positions in an integer-base expansion. Here the step down a
line multiplies by **three fourths**, so the powers of three
also change with the observation position. We give the argument
because replacing a positive integer base by a rational number
in a digit theorem would not justify the result. We use the
rational S-adic Subspace Theorem as in [Evertse, Theorem 1.1][S].
The estimates are ineffective.

## 1. Frequencies and count separation

Fix positive integers k and l with $\lambda=3^l/2^k<1$.
For every positive odd integer D and $n\ge1$ put
$$
    E_n(t)=\sum_{h=1}^n\|\lambda^h t\|^2,\qquad
           \|x\|=\operatorname{dist}(x,\mathbb Z).
$$
Uniformly in D, for every $\epsilon>0$,
$$
   \boxed{\quad
        \sum_{j=0}^{n-1}\frac1{1+E_n(3^jD)}
                          \ll_{k,l,\epsilon} n^\epsilon .
       \quad}                                                   \tag{1}
$$
The starting exponent can be shifted by any nonnegative integer
since this changes only D. In particular, for $0<b<1$ at most
$n^{b+o(1)}$ of those n frequencies have $E_n\le n^b$.
For D fixed the exponent b is exact: the first $c n^b$ indices
qualify for c sufficiently small, since
$E_n(t)\ll_\lambda\log(2+|t|)$ by summing a geometric tail.
This does not locate any exceptional indices near n.

For independent binary digits of fixed bias $p\in(0,1)$,
$p\ne1/2$, let $\nu$ be the law of their sum weighted by
$\lambda^h,\ h=0,1,\ldots$. At every real t,
$$
       -\log|\widehat\nu(t)|\asymp_p\sum_{h\ge0}\|\lambda^h t\|^2
$$
by multiplying the factors, as in [Frequencies](../orbit/FREQUENCIES.md).
The reciprocal conclusion (1) therefore holds also for this
negative log, and the exponent b is again exact for fixed D.
This is along a geometric progression, with no uniform decay
claim at every individual frequency.

For the Collatz application take $k=2,l=1$. By
[Frequencies (2)](../orbit/FREQUENCIES.md),
$1+E_n(d)\ll\sqrt n\,K(d)$ for all nonzero integer d.
Thus for the expected absolute binary count separation,
$$
       \boxed{\ \sum_{j<n}\frac1{K(3^j D)}
                       \ll_\epsilon n^{1/2+\epsilon}.\ }        \tag{2}
$$
In particular only $O_\epsilon(n^{1-\delta+\epsilon})$ terms
can have $K\le n^{1/2-\delta}$ for any fixed $\delta>0$.
For $D=1$ the exponent in (2) is sharp by the upper bound
$K(3^j)\ll\sqrt{1+j}$ of [Clearing](../orbit/CLEARING.md).
The theorem gives almost the square-root scale at most of
the powers of three. It leaves open the minimum over the
ordinary integer line.

## 2. The moving line

Use base-two logarithms in the arithmetic. Put
$$
   \alpha=\log_2 3,\quad s=l\alpha/k,\quad w=1-s,\quad m=kn,
                     \qquad 0<s,w<1.
$$
We use $x=kh$ as the observation coordinate and $y=\alpha j$
as a transverse coordinate. The relevant real scale is
$2^{y-wx}$ and the ternary exponent is $(y+sx)/\alpha$.
Fix a small constant
$\tau=2^{-10-k-2l}3^{-l-2}$.
At each lattice site $1\le h\le n,\ 0\le j<n$ with
$\|D3^j\lambda^h\|<\tau$, form the rational
$$
      \xi=\frac{2^{kh}}{3^{j+lh}}\,
                    \operatorname{nearest}(D3^j\lambda^h).
$$
Retain each distinct value once. Each lies in $\mathbb Z[1/3]$
and is divisible at two by $2^k$, so cannot equal D. For each
record use constants
$$
   R=\min(m,v_2(\xi)),\qquad B=-\alpha v_3(\xi),\qquad
                      C=\log_2(8|D-\xi|).
$$
For zero set $R=m$ and $B=0$. For all real $y\ge0$ take the
open interval with left and right endpoints
$$
        L(y)=\max\left(\frac{B-y}s,\frac{C+y}w\right),
                             \qquad R .                        \tag{3}
$$
Its length is $\ell(y)=(R-L(y))_+$. The two moving faces
in (3) come from the places three and infinity. The fixed
right endpoint is binary. This choice allows the use of
two distinct nonzero slopes even at rational contraction.

These intervals lie inside $[0,m]$. If $B>0$, the denominator
of $\xi$ gives $B+C\ge3$ and $L\ge B+C$ by averaging.
If $B\le0$ the distance to D is at least one and $C\ge3$.
Intervals have disjoint interiors. Otherwise at a common x
the difference of two records has absolute values at two,
three and infinity bounded respectively by $2^{-x}$,
$2^{sx+y}$ and $2^{wx-y}/4$. Their product is less than one,
impossible for a nonzero element of $\mathbb Z[1/3]$.

Write
$$
       M_y(t)=m-\sum_\xi(\ell_\xi(y)-t)_+,\qquad 0<t\le m.
$$
It is the uncovered length plus each length capped at t. Thus
$t\le M_y(t)\le m$. Let $F_j$ count the lattice sites at j
where the distance is at least $\tau$. For
$\alpha(j+l)\le y\le\alpha(j+l+1)$,
$$
                    M_y(1)\le k F_j+F_j+1.                     \tag{4}
$$
Indeed each retained site covers its entire x-cell from
$kh-k$ to $kh$, apart from endpoints. The extra $\alpha l$
in y pays for the possible decrease $sk$ in the ternary
constraint. For the real constraint use
$C\le wk h-\alpha j+\log_2(8\tau)$ and the choice of $\tau$.
Two consecutive retained sites have the same record, since
the corresponding nearest integers $z,z'$ satisfy
$|3^l z-2^k z'|<(3^l+2^k)\tau<1$.
There are at most $F_j+1$ runs of retained sites. This proves
(4) including the cost of trimming by one.

## 3. A bound across a chain of intervals

At a fixed y write
$$
        d_{i3}=s L_i+y-B_i,\qquad d_{i\infty}=w L_i-y-C_i
$$
for a nonempty interval i. These are nonnegative, with at
least one zero. We can include a left anchor $\xi=D$ with
$R=0,\ L=-t,\ B=y-st,\ C=-y-wt$ whenever $y\ge st$.
It represents a valid upper bound at all three places:
$|D|_3\le1\le2^{y-st}$ and its distance from D is zero.
Its two d values are zero. It is used only in this section
and for testing a first long interval in §4.

Fix $A,K\ge1$ and $\sigma>0$. Take any list in increasing
order, of at least two intervals, all of length at least
$t/K$, possibly starting with the anchor just described.
Suppose $L_{\rm last}-R_1\le At$. Write G for the sum
of gaps between successive intervals of this list, and
$w_3=s,\ w_\infty=w$. For t sufficiently large depending
only on the fixed parameters, we have
$$
 \sum_{v=3,\infty}\left(
      \sum_i d_{iv}-\max_i(d_{iv}-w_v(L_i-L_1))\right)
                            \le G+\sigma t.                    \tag{5}
$$
In particular the left side is at least
$\sum_v\min(d_{{\rm last},v},w_v(L_{\rm last}-L_1))$.

To see this, let the entries of a vector be $\xi_i-\xi_1$
for $i>1$. Use differences from a possibly different root
at each place. For each list of differences omit its root,
so the resulting forms are independent. At two root at
the last member. At three and infinity root at a minimum
of B and C respectively. The log bounds on the unomitted
forms are $-R_i,B_i,C_i$ respectively by the triangle
inequalities at the corresponding places. Consequently
the log of the product is bounded above by
$$
 \begin{aligned}
   &\sum_i(-R_i+B_i+C_i)+R_{\rm last}-\min B_i-\min C_i\\
   &\qquad=G-\sum_v\left(
             \sum_i d_{iv}-\max_i(d_{iv}-w_v(L_i-L_1))\right).
 \end{aligned}
$$
The dimension is at most $AK+1$ by the inside span.
Clear denominators and remove common powers of two using
$2^{-R_1}3^{\lfloor\max_i B_i/\alpha\rfloor}$.
This is an S-unit rescaling for $S=\{2,3,\infty\}$.
It yields integer entries even if the power of three is negative,
by the valuation bounds and integrality of valuations.
The log maximum norm is at most
$$
       -R_1+\max_i B_i+\max_i C_i
                  \le L_{\rm last}-R_1\le At.
$$
Passing to a primitive vector only decreases the product.
Thus a violation has product below $2^{-\sigma t}$,
smaller than the norm to power $-\sigma/A$. In dimension
one this contradicts the product formula. In larger dimensions
the [Subspace Theorem][S] implies that along a sequence of
violations with $t\to\infty$, after fixing dimension and roots,
there would be one fixed integer relation
$\sum e_i\xi_i=0$ with $\sum e_i=0$, not all coefficients zero.
At the **first** nonzero coefficient the record has exact
binary order $R_i$, since it is not the last and therefore
$R_i<m$. All later orders exceed it by at least $t/K$.
The first nonzero term cannot cancel. This proves (5).

## 4. Where the capped length can change quickly

The rest of the argument uses natural logarithms. Write
$$
      q_y(t)=\frac{t}{M_y(t)}\#\{i:\ell_i(y)>t\}\in[0,1].
$$
This is the logarithmic derivative of the capped length away
from breakpoints. Fix $0<\delta<1/10$. Choose an integer
$H$ sufficiently large, let $\eta=1/H$, and later take K
large. At a scale $t\le\min(m,y)$ suppose
$$
          q_y(t)>\delta,\qquad M_y(t/K)\le\eta^2 M_y(t).        \tag{6}
$$
For all sufficiently large t at least $\delta M_y(t)/(2t)$
intervals of length greater than t then have
$d_{i3}+d_{i\infty}<\eta t$.

Indeed call intervals longer than t long. For each long interval
pair it with the preceding long interval, using the anchor for the
first. The sum of distances from each predecessor's right end to
the next left end is at most $M_y(t)$. At most $M_y(t)/(At)$
exceed $At$ with $A=8/\delta$. For a closer pair insert all
intermediate intervals of length at least $t/K$. The total of
the resulting gap sums over the pairs is at most $M_y(t/K)$.
If the final long interval has total d at least $\eta t$,
the left side of (5) is at least $\eta t$ since the two
long left endpoints are at least t apart and
$\eta<\min(s,w)$. Use $\sigma=\eta/2$. There can be at
most $2\eta M_y(t)/t$ such closer pairs, proving the claim.
The anchor is what handles a single dominant interval.

Call the property in the conclusion of this claim a mark at
$(y,t)$. For one record small total d implies
$$
                    |y-(wB_i-sC_i)|\le\eta t,                 \tag{7}
$$
by eliminating $L_i$. The sharp localization in y in (7)
is the reason to use two moving places.

## 5. Counting marks

For any parent y-interval I of length t in the nonnegative
half-line, at most $O_{k,l,\delta}(1)$ of its H equal children
can contain a mark at scale t, independently of H. Here are
the details. Each length is Lipschitz with constant
$B_0=\max(1/s,1/w)$. At almost every y,
$|\partial_y M_y(t)|\le B_0 M_y(t)/t$ by differentiating
the defining sum. On I the maximum is at most $e^{B_0}$
times the minimum $M_*$. At any y in I at most
$2e^{B_0}M_*/t$ lengths exceed $t/2$. A length exceeding t
anywhere exceeds $t/2$ on a subinterval of I of length
at least $t/(2B_0)$. Integrating shows that only
$O_{k,l}(M_*/t)$ records are candidates. By (7) each can
contribute to at most four children, and each marked child
needs at least $\delta M_*/(2t)$ of them.

Fix $1\le Y\le m$ and use $y\in[Y,2Y]$. For any starting
scale $t_0\in(Y/H,Y]$, take successive scales $t_i=t_0 H^{-i}$
down to a fixed cutoff $T\ge1$. In a partition starting at
zero with cell size $t_0$, mark a child of a cell at scale
$t_i$ if it contains a mark at that scale. The average child
weight, giving weight H to a marked child and one to all
others, is at most a constant $C_{k,l,\delta}$ independent
of H. Iterating on the nested partitions gives
$$
     \frac1Y\int_Y^{2Y}H^{\sum_i1_{\rm mark}(y,t_i)}dy
                      \le 3 C_{k,l,\delta}^{1+\log Y/\log H},
$$
since the initial cells meeting the band have total length
at most $3Y$. Put $t_0=Y H^{-u}$ for uniform $0\le u<1$.
Averaging the sum of indicators times $\log H$ gives the
integral of the indicator against $dt/t$ over $[T,Y]$ if
$Y\ge T$. By Jensen, the same upper bound holds for the
average of
$\exp(\int_T^Y 1_{\rm mark}(y,t)\,dt/t)$.

## 6. Reciprocal estimate

For $Y\ge T$, integrate $q_y(t)$ against $dt/t$ from one
to Y. The result is $\log(M_y(Y)/M_y(1))$.
Scales below T cost at most $\log T$. Those where
$M_y(t/K)>\eta^2 M_y(t)$ cost at most
$2\log H(1+\log Y/\log K)$: on $[K^r,K^{r+1}]$
each such scale has $M_y(t)<H^2 M_y(K^r)$, so integrate
only up to the supremum of those scales. The remaining
contribution is at most $\delta\log Y$ plus the integral
of the mark indicator by (6). Since $M_y(Y)\ge Y$, §5 gives
$$
       \int_Y^{2Y}\frac{dy}{M_y(1)}
          \ll_{k,l,\delta,H,K,T}
              Y^{\delta+2\log H/\log K+\log C_{k,l,\delta}/\log H}.
$$
Choose $\delta$ small, then H large, then K large, then T
large enough for (5). The exponent can be made smaller
than any prescribed positive number. The bounded initial
range is harmless since $M_y(1)\ge1$. Sum on dyadic bands
up to $m$ with one final overlapping band $[m,2m]$ if needed.
The intervals in (4) lie below $2m$ for all sufficiently large
n since $\alpha<k$. Combining (4) with $E_n(3^jD)\ge\tau^2 F_j$
proves (1).

[Rec]: https://itsdavis.com/solved-conjectures/results/erdos-1146-expansion/reciprocals/
[S]: https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf
