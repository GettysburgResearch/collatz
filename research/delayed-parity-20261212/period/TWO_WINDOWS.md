# A single Fourier mask at separated times

**PROPOSED written theorem.** A long segment near fourfold spread
forces unusually high correlation between two copies of a positive
Fourier product. Each test has a single prescribed time shift and a
single prescribed calendar. The frequencies range up to a constant
times the full modulus. There is no alternative involving an anomalous
second moment on the diagonal.

The main comparison is with [PR 234, RANK_MASK](https://github.com/GettysburgResearch/collatz/blob/17d1dc737afc8eab95520fcb704542381b964528/research/integer-fibres-20261212/cycles/RANK_MASK.md).
Here we approximate one endpoint by the other over a time of order
$\log s$. This allows a narrow smoothing interval. We use the complete
first moment and regularization from [RECIPROCITY §2](../cycles/RECIPROCITY.md#2-a-complete-first-moment-at-either-prime).
The unweighted lattice count uses the classical rational Subspace
Theorem at $\infty,2,3$. No numerical exponent or recent preprint
enters the theorem itself.

## 1. Statement

Let $\gamma=\log_2 3$, $N=\lfloor\log_3s\rfloor$, $s\to\infty$.
Suppose a segment of M successive **distinct** positive odd
integers obeys
$$
    2^{a_i}x_{i+1}=3x_i+1,\quad a_i\ge1,\quad x_i\ge s,\qquad
    M\ge s^{1/3-o(1)},\quad \#\{i:x_i\ge4s\}=o(M).
$$
Take any fixed $0.70\le\lambda\le0.78$ and put
$$
 n=\lfloor\lambda N\rfloor,\quad Q=3^n,\qquad
 K=\lfloor Q/64\rfloor,\qquad \Delta=Q/s .
$$
For **any** integer $h=h(s)$ with $N\le h\le CN$ for fixed
$C>1$ and $\|h\gamma\|\to0$ (distance to the nearest integer), set
$$
 B=\operatorname{nint}(h\gamma),\qquad
 \alpha=3^h2^{-B},\qquad
 \mathcal R=\{(k,l)\in\mathbb Z^2:1\le k,l<K,\ |k-\alpha l|\le\Delta\}.
$$
There are always such sequences of h by irrational rotation.
In particular $\alpha\ne1$, and the observed windows of n
departures can be disjoint.

For **any** $0\le u<1$, which may vary with s, put
$B_i=\lfloor u+(i-n)\gamma\rfloor$ for $0\le i\le n$.
The winding at i is $b_i=B_{i+1}-B_i$. Pair each winding one
with its successor when available, leaving singletons elsewhere.
For a letter of length j starting at i use
$$
 d_i=3^{n-i-j}2^{B_i}\pmod Q,\qquad P_1(z)=1+z,\quad
 P_2(z)=1+z^2+z^5 .
$$
Negative powers in the residue are modular inverses. Write
$e(t)=\exp(2\pi\mathrm i t)$ and
$$
 W_u(k)=\prod_{i\ \mathrm{letter\ start}}
                 \left(|P_j(e(kd_i/Q))|+2^{-18}\right).
$$
Then
$$
 \boxed{\quad |\mathcal R|\asymp K\Delta,\qquad
   \frac1{|\mathcal R|}\sum_{(k,l)\in\mathcal R} W_u(k)W_u(l)
                   \ge M s^{-o(1)} .\quad}                         \tag{1}
$$
By contrast the independent average satisfies
$$
 \left(\frac1{K-1}\sum_{1\le k<K} W_u(k)\right)^2
                 \ll Q^{0.422}\ll s^{0.422\lambda} .              \tag{2}
$$
Indeed complete the nonnegative sum and use RECIPROCITY (5),
with the harmless incomplete last letter allowed. At $\lambda=0.70$
the ratio of these two averages is at least $s^{0.0379-o(1)}$.
This does **not** establish a contradiction. In particular (2)
does not measure the frequency distribution on either projection
of $\mathcal R$.

For primitive odd cycles with minimum s and $o(p)$ states reaching
$4s$, take $M=p$ and use a lap. To supply $p\ge s^{1/3-o(1)}$
one may assume the external, unverified input
$\mu(\gamma)\le3$ in [Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11)
since $0<p^{-1}\sum_i a_i-\gamma\ll1/s$ by multiplication.

## 2. Number of incidences

The point count is independent of any orbit. The lower bound
follows by sorting the fractional parts of $\alpha l$ for
$0\le l\le\lfloor K/4\rfloor$ into $\lceil1/\Delta\rceil$ equal
intervals. Since $K\Delta\to\infty$, Cauchy gives $\gg K^2\Delta$
ordered pairs of distinct indices in common intervals. Positive
index differences give incidences since $\alpha\to1$. Each
difference occurs $O(K)$ times. The same lower bound, up to a
constant, holds with any fixed positive fraction of $\Delta$.

For the upper bound take the lattice of vectors
$(l/K,(k-\alpha l)/\Delta)$, of covolume $1/(K\Delta)$.
If two independent vectors occur in the unit square centered
at zero with sides of length two, there are $O(K\Delta)$ vectors
in the square. In detail, a shortest nonzero vector of length r
is primitive, $r\le\sqrt 2$. The parallel lattice lines in its
direction have spacing $1/(rK\Delta)$, hence $rK\Delta\gg1$.
There are $O(rK\Delta)$ such lines meeting the square and each
costs $O(1/r)$ points.

Otherwise all incidences are multiples of one primitive $(a,b)$
in the original integer coordinates, with $a,b>0$. Their count
is at most $\min(K/b,\Delta/|a-\alpha b|)$ with the second
term omitted for equality. A count exceeding $K\Delta$ would
require
$$
             b<1/\Delta,\qquad |2^B a-3^h b|\le 2^B/K.
$$
Write $U=2^B a,\ V=3^h b$. They cannot agree since
$2^B\gg s$ and $b\ll s^{1-\lambda}$. But $U/V\to1$.
Take the forms $V,U-V$ at infinity and both coordinates at
two and three. Their product in the respective absolute values
is at most
$$
             3^h b\,(2^B/K)\,2^{-B}3^{-h}
                      \le 1/(K\Delta)=s^{1-2\lambda+o(1)} .
$$
The height is at most a fixed power of s, and primitive scaling
can only decrease the product. By the [rational Subspace Theorem,
Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf#page=1)
a fixed rational line would contain an infinite subsequence,
contradicting the ratio and inequality above.

## 3. The same mask at both ends

Fold $Y_i=2^{g_i}x_i\in[2s,4s)$ with integer $g_i$, and
$v_i=\log_2(Y_i/(2s))$. At a date below $4s$,
$2^{g_i}=1+w_i$ with $w_i\in\{0,1\}$. For the actual windings
$\widetilde b_i$ we have
$$
  v_{i+1}=v_i+\gamma+\varepsilon_i-\widetilde b_i,\qquad
  0\le\varepsilon_i=\log_2(1+1/(3x_i))\le1/s,\qquad
  2^{\widetilde b_i}Y_{i+1}=3Y_i+2^{g_i}.
$$
A winding one forces $w_i\le w_{i+1}$ when both dates are low
by $a_i=\widetilde b_i+g_{i+1}-g_i\ge1$.

Take launch dates t admitting windows of n departures ending
at both t and $t+h$, and require both endpoints to be low.
These restrictions cost $o(M)$. We can choose at least
$M s^{-o(1)}$ launches satisfying all the following conditions.

1. Both $v_t,v_{t+h}$ are within $o(1)$ of u in the ordinary
   interval $[0,1)$, and the total winding between them is B.
2. Both n-date windows have $o(N)$ dates reaching $4s$.
3. Each of the two actual lists of partial winding sums **relative
   to its endpoint**, from $-n$ to 0 in relative time, is fixed
   across launches and differs from the template $(B_i)$ in
   only $o(N)$ places.

To see the first two assertions fix a small constant $\epsilon>0$.
By the Fourier criterion the phases $v_t$ are uniformly distributed
up to $o(1)$ discrepancy. Shifting by one time unit multiplies
each fixed nonconstant Fourier mean by $e(j\gamma)$ up to
$O_j(1/s+1/M)$, which proves the criterion. Choose a length
$\epsilon$ interval within $4\epsilon$ of u staying at least
$\epsilon$ away from 0 and 1. The second phase differs from
the first by $h\gamma-B+O(h/s)=o(1)$ without wrapping.
All but $o(M)$ launches have $o(N)$ high visits on the two
windows by averaging. Send $\epsilon$ to zero sufficiently
slowly, with reciprocal $s^{o(1)}$. For the third assertion,
backward winding sums are floors of the endpoint phase
minus $j\gamma$ and an error of size $O(N/s)$. The template
and actual floors differ only within a shrinking margin of
integer cuts. This costs $o(N)$ positions uniformly in u by
ordinary equidistribution over n consecutive dates of the rotation.
There are $2^{o(N)}$ possible lists by the binomial bound.

Freeze the high positions and grades by retaining a largest
class in each window. This costs only $2^{o(N)}$. Here is
the detail for a possible initial run of high positions.
We may require both left endpoints low as well, losing $o(M)$
before the slow choice of $\epsilon$. Then each run of j high
dates starts at grade $-1$, and the nonnegative increments
$1+g_{i+1}-g_i$ through the run's internal edges sum to at most
$j-1$. This gives at most $4^j$ choices. Now freeze every
template letter touching such a mark, a discrepant partial sum
or an adjacent date, including its bit values on low dates.
There are $o(N)$ affected letters and the loss is $2^{o(N)}$.

For either window the corresponding endpoint Y modulo Q has
a common translation plus the free letters' carries. Indeed
the initial term vanishes modulo Q in the dyadic recurrence,
and a free letter beginning at i contributes variable part
$d_i w_i$ for length one or $d_i(3w_i+2w_{i+1})$ for length
two. Allow all free letters independently, with the template
constraint at a pair. The resulting counting measure m on
$\mathbb Z/Q$ assigns mass at least one to every retained
endpoint residue for this window. The two measures need not
have the same translation or frozen letters. For each,
$$
  m(\mathbb Z/Q)\le Q^{a+o(1)},\quad
  a=\frac{(2-\gamma)\gamma+2\gamma-3}{\gamma}<0.5224,\qquad
  |\widehat m(k)|\le s^{o(1)}W_u(k).                              \tag{3}
$$
Here the transform is unnormalized. The mass bound counts
$(2-\gamma)n+O(1)$ pairs and $(2\gamma-3)n+O(1)$ singletons.
Regularization absorbs each missing factor by paying at most
$2^{18}$.

## 4. Testing the two windows together

Iteration between the endpoints gives
$$
                       Y_{t+h}=\alpha Y_t+O_C(N)
$$
by the phase equation and $h=O_C(N)$. Freeze the integer part
of the last error to one value z for a further factor $O_C(N)$.
For each of the measures above form the real trigonometric
polynomial
$$
 f(x)=\frac{2}{K}\sum_{y\bmod Q}m(y)
        F_K((x-y)/Q),\qquad
 F_K(v)=K^{-1}\left|\sum_{j=0}^{K-1} e(jv)\right|^2.
$$
Each f is nonnegative and is at least one within distance
four of each corresponding endpoint. In fact
$4K/Q\le1/16$, so every term of the kernel sum before squaring
has real part at least $1/\sqrt2$ there. The coefficient of
$e(kx/Q)$ has absolute value at most $2|\widehat m(k)|/K$
for $|k|<K$ and is zero otherwise.

The $Y_t$ are distinct integers by odd parts and the low
endpoint assumption. Integrate on their disjoint intervals
of radius $1/4$, using $\varphi(w)=(\sin(\pi w/16)/(\pi w/16))^2$
with value one at zero. It has Fourier transform supported on
$[-1/16,1/16]$ and is bounded below by a positive constant on
$[0,5]$. Hence
$$
 M s^{-1-o(1)}
    \le\int_{\mathbb R} f_1(x)f_2(\alpha x+z)\varphi(x/s)\,\frac{dx}s
    \ll \frac{Q^{2a+o(1)}+
       s^{o(1)}\sum_{(k,l)\in\mathcal R}W_u(k)W_u(l)}{K^2}.
$$
Indeed outside the constant term only opposite signs of nonzero
frequencies can occur. The constant term is negligible since
$2\lambda(1-a)>2/3$. As $K^2/s\asymp K\Delta$, the incidence
count in §2 gives (1).

**Open step.** A bound by $s^{1/3-\delta}$ for the mean in (1)
at even one admissible choice of u, h and $\lambda$, for a fixed
$\delta>0$, would therefore exclude the stated long segments.
The dependence between the two weighted frequencies is the
unresolved issue.
