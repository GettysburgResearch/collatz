# Large all-period traces occur at only a subpower number of denominators

**PROPOSED written theorem, source-qualified.** Use the map, grid G
and size m of [DOMINANCE](DOMINANCE.md) with its inputs. Here
$d\ge5$ is **any** integer prime to six. Choose either the full
grid of denominator dividing d or the grid of exact denominator d.
Set $n=\lfloor\log_2 d\rfloor$. No determinant relation is assumed.
We adapt the low-degree projection of [PR 230, FLOW §1][F].
A different prospective grid, using *fractional parts* modulo one,
works at arbitrary fixed multiples of n. The cost is an explicitly
described sparse set of exceptional divisors.

## 1. Conclusions

For every $\delta,\epsilon>0$, as $X\to\infty$,
$$
 \boxed{\displaystyle
  \#\left\{d\le X:(d,6)=1,\ d\ge5,\quad
                    B(d)\ge\delta d/\sqrt{\log d}\right\}
              \ll_{\delta,\epsilon} X^\epsilon .}                  \tag{1}
$$
Here $B(d)$ is the weighted Frobenius trace of [TOWER](TOWER.md)
summed over **all** positive rational cycles of reduced denominator
dividing d. The same result holds for the exact-denominator trace
$A(d)$ at threshold $\delta\varphi(d)/\sqrt{\log d}$. DOMINANCE
shows that these exceptional sets need not be finite for small
$\delta$.

More generally, fix $K>0$. Let E be any set of nonnegative
rationals with fractional parts in G, with T injective on E and
$T(E)\subseteq E$. Even allowing E to depend on d, at most
$O_{\delta,\epsilon,K}(X^\epsilon)$ denominators $d\le X$ admit
$$
                |E\cap[0,n^K)|\ge\delta m/\sqrt n.                 \tag{2}
$$
This applies to the union of cycles and any collection of disjoint
simple escaping rays. In particular the images of a full grid at
the single date n, of order $d/\sqrt n$ by GRID, can be much
larger than the entire recurrent set in that range.

The stronger statement is a law for the n-step maps themselves.
On the nonexceptional sequences in §2, write $p=\lfloor n/2\rfloor$.
Take $u$ uniform on G. In layer j use the columns
$$
 u_{j,i}=\{2^{-jn}3^{jp+i}u\},\qquad
 F_{j,n}(i,r)=\big(i+Q_n(x)-p,\ \lfloor T^n x\rfloor\big),
                   \qquad x=u_{j,i}+r,                            \tag{3}
$$
where braces mean the fractional group modulo one with inverses
taken on the grid, $i\in\mathbb Z$, $r\ge0$ integral. Each output
pair lives in layer $j+1$. Formula (3) is an exact lift there by
$2^n T^n x\equiv3^{Q_n(x)}x\bmod1$.

Take a fixed $J\ge1$, a compact dyadic interval I and
$H=\lceil n^{K'}\rceil$ with $K'>K+300$. Use all columns in I
at scale $\sqrt n$ with the endpoint rounding of DOMINANCE, and
all rows $0\le r<H$. The expected number of distinct **pairs**
in layer J obtained by the actual composition from layer zero is
$$
                   1+\frac{2|I|}{\sqrt{\pi J}}+o(1).               \tag{4}
$$
Any finite collection of scaled initial columns at row zero
converges under these successive maps to coalescing Brownian
motions of variance rate $1/4$, observed at times $1,\ldots,J$.
In particular for a uniform fractional start the integer counts
$Q_{\lfloor tn\rfloor}$ centered by $\lfloor tn\rfloor/2$ and
divided by $\sqrt n$ have this Brownian law at all fixed times
$t\ge0$ in the finite-dimensional sense. See §5 for intermediate
times. The number J is arbitrary but stays fixed during a limit.

## 2. Exceptional divisors

Fix a small $\lambda>0$, with $10\lambda<\min(\epsilon,1)$.
Set $L_n=\max(1,\lfloor\sqrt{\log n}\rfloor)$. At scale $2^n\le d<2^{n+1}$ exclude every d for which $d\mid qP$
with $1\le q\le 2^{3\lambda n}$ and
$$
 0\ne P=\sum_{a=1}^v c_a 2^{e_a}3^{f_a},\qquad
 v\le L_n,\quad
 0\le e_a,f_a\le nL_n,\quad
 \prod_{a=1}^v(1+|c_a|)\le2^{2\lambda n}.                          \tag{5}
$$
The $c_a$ are integers. This still allows any fixed number of time blocks and
any fixed time horizon.

The number of possible P is at most $2^{2\lambda n+o(n)}$:
there are $2^{o(n)}$ choices of exponents, signs and integer
binary-length bounds on the coefficients, whose sum of rounded
lengths is at most $2\lambda n+O(L_n)$. Thus the count of excluded
d is at most $2^{5\lambda n+o(n)}$. For clarity, the elementary
divisor estimate needed here follows by splitting the prime
divisors of $qP$ at $\sqrt n$. Smaller primes contribute at most
$(1+O(n L_n))^{\sqrt n}$ choices. Larger ones have total
multiplicity $O(n L_n/\log n)=o(n)$.

For all other d, any nonzero P of this form satisfies
$$
 \left|\mathbb E_{u\in G} e^{2\pi i P u}\right|\le
                  2^{-3\lambda n+o(n)} .                          \tag{6}
$$
For the full grid this vanishes. For exact denominators expand the
unit condition by inclusion-exclusion. A term using a divisor
$r\mid d$ costs at most $d/r$ before normalization, and vanishes
unless $d\mid rP$. Thus only $r>2^{3\lambda n}$ matter. Use
$\tau(d)=2^{o(n)}$ and $m=d2^{-o(n)}$. The estimate is unchanged
if P is multiplied by any power of 2 or 3, positive or negative.

## 3. The projected grids on short total time

Take any fixed number of disjoint time intervals, in increasing
order, with strictly positive gaps and total duration at most
$\lambda$. Each lies inside one layer $[j,j+1]$, and times are
scaled by n. Use absolute integer dates $s_a<t_a$ after taking
floors and write $h_a=t_a-s_a$. For a fixed positive real R
the prospective columns at $s_a$ are the fractional parts
$$
           \{3^l z_a\},\quad 0\le l\le D_a=O_R(\sqrt n),\qquad
        z_a=\{2^{-s_a}3^{b_a}u\},\qquad b_a=s_a/2+O_R(\sqrt n)
                                                                    \tag{7}
$$
with integer $b_a$ chosen so as to start at the left edge of
the desired grade window. We need both the binary residue of
$z_a$ through $h_a$ digits and $\lfloor3^{D_a}z_a\rfloor$ for
the real offsets. All these data converge in sum norm to the
product uniform law.

Indeed put $w_a=\{2^{-t_a}3^{b_a}u\}$. Then
$z_a=\{2^{h_a}w_a\}$ in the ordinary real sense and
$z_a\equiv-\lfloor2^{h_a}w_a\rfloor\bmod2^{h_a}$. Thus the
data amount to equal cells of side $1/(2^{h_a}3^{D_a})$
for each $w_a$, up to permutation of the cells. At frequencies
$|c_a|\le M_a=\lceil2^{h_a+n^{2/3}}\rceil$, every nonconstant
Fourier coefficient of the vector of w's is bounded by (6).
To see this, clear the largest power of two in the denominators
and the least power of three, for the nonzero terms only. The
result has the form (5). It is nonzero because the term at the
latest active date has strictly least 2-adic valuation: the
preceding date is earlier than the start of that last interval
by a positive multiple of n, while the coefficient of the last
term has valuation at most $h_a+o(n)$.

Convolve independently in each coordinate by a Fejér kernel
of bandwidth $M_a$. The density of the perturbed vector differs
uniformly from one by at most
$2^{\lambda n+o(n)}2^{-3\lambda n+o(n)}=o(1)$ by summation.
The probability of a perturbation exceeding
$2^{-h_a-n^{2/3}/2}$ in its coordinate tends to zero by the
Fejér tail bound $O(1/(M_a\text{ radius}))$. The perturbed
vector lies within these radii of any cell wall with probability
$o(1)$ by the density bound and $D_a=O(\sqrt n)$. This proves
the claimed sum-norm comparison, without assuming independent
full tapes.

## 4. From a subinterval to a map

For layer j and date $s$ in it, define the reference grade
$$
           b(s)=jp+\lfloor(s-jn)/2\rfloor .
$$
Use $j=\lfloor s/n\rfloor$ at an integer boundary, so that
$b((j+1)n)=(j+1)p$ as required. The prospective coordinates at
date s are $\{2^{-s}3^{b(s)+i}u\}+r$. For the map from s to t
replace n and p in the output rule (3) by $t-s$ and
$b(t)-b(s)$. These maps compose **exactly** with no restriction
on row heights.

For a single subinterval of fixed positive duration $a\le1$
in one layer the scaled mapping on dyadic inputs at row zero
has the coalescing Brownian limit run for time a. As in
DOMINANCE, its limiting image count on a dyadic I with **all**
rows below H is the count of that very map on I, with convergence
also of the expectation to $1+2|I|/\sqrt{\pi a}$. Here are
details of the changes to that proof.

* The fractional coordinate at any chosen leftmost column is
  uniform on G since its multiplier is a unit. For $a<1$ the
  real pieces and full binary words are already uniform up
  to exponentially small error by the residue count of
  DOMINANCE §3. For $a=1$ that proof applies with
  $2^n\le d<2^{n+1}$ instead of (1) there. There are at most
  two representatives of each n-word per unit interval.
* Centering differs by $O(1)$ from half the length. Apply
  DOMINANCE §4 with the date $an+O(1)$ in place of n, keeping
  the column scaling $\sqrt n$. The entire argument concerns
  augmented grades and exact fusion, independent of the
  value of the terminating reference grade. The shift of the
  terminating **layer** is bookkeeping. At fixed sampled inputs
  output rows are below H with probability tending to one by
  the same square-root moment. Arbitrary fixed real column
  coordinates may be included as additional samples.
* The coupling argument of DOMINANCE §5 up to and including
  exact coverage applies to any **countable** list of these
  maps simultaneously along a further subsequence. At each
  map its action on a dyadic rectangle of constancy is
  eventually exactly constant in both coordinates. The
  discrete output lands in any chosen neighborhood of its
  limiting value, with row below H.

For disjoint intervals with positive gaps and total duration
at most $\lambda$, §3 gives independence of the limiting maps,
since every finite sample of outputs and tests of counted
fusion on them uses the indicated prefix data. To include
touching intervals, trim a time $\eta$ from their **right** ends.
At each individual sample, by convergence in law
of the centered grade path up to both times, the change in
scaled first output has a Gaussian limit. Its
probability of exceeding any fixed tolerance tends to
the corresponding Gaussian tail. For a full layer this path
comparison follows from the comparison through the shortened
binary prefix in DOMINANCE §3 and the last centered-count estimate
there. Send $\eta$ to zero. Independence on dyadic inputs
determines independence of the maps.

For such a short interval the limit map agrees on every dyadic
input with the composition along any fixed subdivision. The
submaps are independent, and each successive random input avoids
the next jump set almost surely, by independence and the
individual continuous marginal. Thus one can use the constant
rectangles just proved successively, with the exact finite
composition identity. All statements may be imposed for a
countable list of times, subdivisions and trims.

## 5. Independence and the loss under iteration

We give the low-degree step from [F §1][F] to make its scope
explicit. We have nondecreasing random maps for intervals of
length at most $\lambda$, with mean equal to the input and
variance duration divided by four at each fixed input. On
disjoint interiors their laws factor whenever the total length
is at most $\lambda$. In fact they factor on **any** finite
collection of disjoint interiors.

Take bounded Lipschitz tests $Y_j$ of finitely many evaluations of
each of b such maps, with $|Y_j|\le1$. Subdivide each interval
into M equal pieces. Within that interval the submaps are
independent and determine the evaluations by composition. If
one submap is resampled independently, the expected absolute
change at each evaluation immediately after that piece is
$O(M^{-1/2})$ by the variance formula. Future submaps preserve
this expected absolute difference: given two ordered inputs
independent of the next map, order and preservation of the mean
give this exactly. Thus the expected **squared** change in $Y_j$
is $O(M^{-1/2})$ by boundedness and the Lipschitz assumption.

In the orthogonal product decomposition of $Y_j$ over subsets S
of the M coordinates, the sum of $|S|\|(Y_j)_S\|_2^2$ equals
half the sum of the individual resampling costs, hence is
$O(\sqrt M)$. This follows by averaging in each coordinate or
subtracting that average. Truncating to $|S|\le M^{3/4}$ gives
$Z_j$ with the same mean, $\|Z_j\|_2\le1$ and
$\|Y_j-Z_j\|_2=o(1)$. Each term in the product of the $Z_j$
or in the squared magnitude of any subproduct uses submaps of
total length at most $2b\lambda M^{-1/4}<\lambda$ for large M.
Thus these expectations agree exactly with those under full
independence. In particular every subproduct has norm at most
one in $L^2$. Telescope the replacement of each $Y_j$ by $Z_j$,
using Cauchy–Schwarz with the preceding subproduct and boundedness
of the remaining tests. The total error tends to zero. This
proves the factorization.

Partition the successive layers into such short intervals.
The limiting compositions are the coalescing Brownian maps
with independent time increments, since this holds at finite
sets of inputs by independent restart. The exact discrete
composition and the rectangle assertion justify passage to
these limits on a whole input window: after the first short
piece there are only finitely many representative outputs in
the limit. Track them successively through constant rectangles
of the independent subsequent maps. The distinct-output count
converges to that of the composition on the dense sampled set.
Indeed, whenever two limiting outputs meet in a later piece,
the neighborhoods of their two inputs are mapped to the same
discrete output eventually by the equality indicators on
dyadic representatives. Distinct limits imply distinct
discrete outputs eventually. The first piece's count is
uniformly integrable and dominates every later count. The
limiting expectation is therefore the coalescing count at
time J, proving (4). Inserting additional fixed time cuts
gives the finite-dimensional assertion of §1.

Lastly $T^{Jn}$ is injective on E and a pair of repeated
representations of a single input keeps different columns
in the lifted output. For $I=[0,L]$ with L a positive integer,
summing the input count in E over columns and averaging (4)
gives
$$
  \limsup \frac{\sqrt n}{m}|E\cap[0,H)|
                    \le \frac1L+\frac2{\sqrt{\pi J}}.
$$
Take L and J arbitrarily large, keeping each fixed in its own
limit. This proves (2) using §2, since every sequence avoiding
(5) obeys the vanishing bound. The even weights of GRID are
bounded and their total for periodic points above H is at most
$O(dH^{-0.01}/\sqrt n)=o(m/\sqrt n)$ as in DOMINANCE §6.
This proves (1) and its exact-denominator version.

## What the sparsity means

For a sequence with normalized trace bounded away from zero,
for **every** small $\lambda$ and eventually throughout that
sequence there must be a nonzero sparse multiple as in (5).
The proof even allows replacing the growing cutoffs by constants
depending on the threshold and $\lambda$, by a diagonal
subsequence argument. This controls which large denominators
can be exceptional, not what occurs at each one. The exceptional
class includes the first determinants of DOMINANCE. The sieve
cannot exclude d equal to one, which divides every such multiple.

[F]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md
