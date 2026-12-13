# Prescribing one fifth of the binary length on prime starts

**PROPOSED written theorem.** This extends the history length
in [PRIME_PREFIXES](../slopes/PRIME_PREFIXES.md) for the
untwisted component law. The map is the positive shortcut
$T(2n)=n,\ T(2n+1)=3n+2$. Use the marks of
[COARSE](COARSE.md), its named grade and spectral inputs,
and the additional prime distribution estimates in §2.
A history records the successive departure parities under T.

## 1. Results

For each N let
$$
              1\le h\le(\log_2 N)/5
$$
be integral. Prescribe **any** history of length h beginning
with 1. The number of primes p in $[N,2N)$ with this history is
$$
                  (1+o(1))\,2^{1-h}N/\log N .                     \tag{1}
$$
On this population the component of p has the ordinary
component distribution in the limit, in total variation.
One may prescribe at the same time the components of
$5p,7p,11p,\ldots$ for any fixed finite set of distinct
prime multipliers greater than three. All these labels
are asymptotically independent with their ordinary laws.
Convergence is uniform over the choice of h and history.

For example a component of failure, if present, has its
full positive relative density even among primes in each
octave starting with $\lfloor(\log_2 N)/5\rfloor$ odd
departures, one fixed consecutive block of upward steps.
This does not resolve the fate of a specified prime.

Here is also a test with one **fixed** target. Put
$h=\lfloor(\log_2 N)/5\rfloor$ and take p uniformly among
the primes in $[N,2N)$ congruent to 1 modulo $2^h$.
Let $f(x)$ indicate ever visiting 5 on the shortcut orbit
and $d=d(f)\in(0,1)$ as in
[APPLICATIONS §2](../slopes/APPLICATIONS.md). For every
fixed positive integer n,
$$
    \boxed{\displaystyle
    \Pr\{f(p)\ne f(p+n-1)\}\longrightarrow
       \begin{cases}
        0& n\text{ reaches }1,\\
        2d(1-d)& n\text{ misses }1.
       \end{cases}}                                                \tag{2}
$$
This is the prime restriction of the separation method
in [PR230, SEPARATION](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/SEPARATION.md).
It would suffice to show vanishing disagreement along
some unbounded sequence for each n. The unrestricted
shift estimate on primes does not give it on these rare
classes.

Put $q=2^h$, $X=N/q$, $L=\log X$, $r$ odd in $[1,q)$.
The main assertion used below concerns $p=qv+r$ prime
with v in a fixed compact proportional interval $XI$
in the positive half-line. Use finitely many arms
$$
            x_i(v)=a_i3^{g_i}v+b_i\asymp 3^{g_i}X,
              \quad g_i\ge0,\quad g_i=O(L),                      \tag{3}
$$
positive with fixed signed odd integer $a_i$ and integer
$b_i$ allowed to vary. The exponents are integers.
Require that for each distinct pair either
$a_i/a_j\notin3^\mathbb Z$ or
$|g_i-g_j|/\sqrt L\to\infty$. Then the mean of a
product of fixed marks on these arms tends to the
product of their natural means.

## 2. Dyadic progression counts in long intervals

We need, uniformly for powers of two $Q\le N^{2/5}$,
reduced residue classes and intervals
$J\subset[cN,CN]$ of length $Y\ge N^{1-1/200}$,
$$
       \sum_{\substack{n\in J\\n\equiv a\bmod Q}}
                  \Lambda(n)=(1+o(1))Y/\phi(Q).                    \tag{4}
$$
Here $0<c<C$ are fixed. We give the details of the
outside analytic inputs because an ordinary zero-free
region of width a constant over $\log N$ alone would
be insufficient. Use:

* [Banks and Shparlinski, Theorem 7.2 and condition (2.1)](https://arxiv.org/pdf/1801.10276v1)
  for the zero-free region for primitive characters
  of sufficiently large power-of-two conductor, and
  the classical Vinogradov–Korobov region for the fixed
  finite conductors including zeta. The latter use
  only concerns each fixed character, with constants
  allowed to depend on it.
* [Maynard, Proposition 8 and (4.2), (4.4)–(4.5)](https://arxiv.org/pdf/1201.1777)
  for the log-free density bound with exponent
  $c_3=2.401$ and the truncated explicit formula.
  We also use the standard elementary zero count
  $O(QT\log(Q(2+T)))$ through height $T\ge1$ summed
  over the characters modulo Q.

In fact every nontrivial zero $\rho$ through height
$N^{1/2}$ of any such L-function satisfies
$(1-\Re\rho)\log N\to\infty$ uniformly. For conductor
$Q_0$ tending to infinity, Theorem 7.2 gives width at
least a constant times the minimum of
$$
     (\log Q_0)^{-2/3}(\log\log Q_0)^{-1/3},
        \qquad \frac{\log Q_0}{\log(Q_0(3+|\Im\rho|))}.
$$
Both suffice, since its core is fixed at 2. For bounded
conductor use the fixed-character region and nonvanishing
on the one-line. Extra Euler factors do not introduce
zeros in the open critical strip. These two subsequence
cases prove uniformity.

Apply the explicit formula at the endpoints with
truncation $T=N^{1/2}$. In units of $Y/\phi(Q)$
the truncation costs
$O(Q(N/Y)(\log N)^2/T)=o(1)$. Each zero with
$u=1-\Re\rho$ costs at most
$$
               O(N^{-u}\min(1,N^{1/200}/(1+|\Im\rho|)))
$$
up to a fixed factor, by integrating over J or using
the two endpoint values for large imaginary part.
For $u\ge .41$ the elementary zero count on dyadic
heights bounds the sum by
$O(N^{.4+.005-.41}(\log N)^2)=o(1)$.
For $u<.41$, group u in intervals of length
$1/\log N$ with lower endpoint $j/\log N$. The
minimum possible j tends to infinity. The count up to
height $T_0=N^{.005}$ is
$\ll(QT_0)^{c_3(j+1)/\log N}$. The contribution is
therefore $\ll \exp(-c'j)$ for some $c'>0$ since
$.405 c_3<1$. At higher dyadic heights the extra
reciprocal-height factor makes the same bound summable
over the heights since $.41 c_3<1$, using the smaller
of .41 and the upper endpoint for the density exponent.
Summing in j proves (4). Prime powers of exponent at
least two are negligible on this scale, so (4) gives
also the prime count after division by $\log N$.

## 3. A fixed-modulus exponential sum alternative

On the cofactor v use weights
$$
         w(v)=\frac{\phi(q)}q(\log N)
                       \mathbf1_{qv+r\ \mathrm{prime}} .
$$
For all short translations used below define these
weights also on a slightly enlarged proportional interval.
By (4) their mean is $1+o(1)$ there and on intervals of
length $\ge X^{1-1/250}$. Their mass on any class
modulo $2^m$, $m=\lfloor(\log_2 X)/2\rfloor$, in
$XI$ is $O(X/2^m)$ by Brun–Titchmarsh at modulus
$q2^m$ (nonunit classes contain no such primes).

Take sufficiently small fixed $\kappa>0$ and
$H=X^{1-\kappa+o(1)}$. For any fixed small $\epsilon>0$,
a frequency $\beta$ has
$$
          \left|\sum_{v\in J}w(v)e(\beta v)\right|
                   \ll H X^{-b}                                    \tag{5}
$$
for some $b>0$, on all subintervals J of length at most H,
unless for some integer $1\le l\le X^\epsilon$,
$$
                      \|l q\beta\|\le q X^{-1+2\kappa+\epsilon}.    \tag{6}
$$

Here is the proof. Use Vaughan's identity from PRIME_GRIDS
§1 with both cutoffs $N^{1/4}$ on $qv+r$.
In the terms with an unrestricted factor, fixing the
other product $u\le N^{1/2}$ forces v into a single
class modulo u since $(u,q)=1$. The geometric sum is
$\ll\min(H/u,1/\|u\beta\|)$, with subpower costs also
for partial summation. If there is no power saving on
some dyadic block $u\asymp U$, the spacing argument of
[BILINEAR §2](BILINEAR.md) as in POLY_BILINEAR §2
gives $\|l\beta\|\ll X^{o(1)}/H$ with $l=X^{o(1)}$,
hence (6).

For the bilinear term write $mn=qv+r$, $m\asymp M$,
$n\asymp R$, $MR\asymp N$, $M,R\gg N^{1/4}$.
The coefficients are separated and of subpower size.
Use Cauchy–Schwarz on m. The two n variables satisfy
$n'-n=qj$, $|j|\ll K=H/M$. For fixed n,j the m sum
is on a single class modulo q of length $O(Z)$ in
terms, $Z=H/R$, with phase increment $\beta qj$
up to sign. Both K,Z exceed a fixed positive power
of X since $q\le N^{1/5}$. The square is bounded by
a constant times
$$
        X^{o(1)} M R Z
              \sum_{|j|\ll K}
                   \min(1,1/(Z\|\beta q j\|)).
$$
The trivial scale is $MRZK=H^2$. Failure of a power
saving forces a fraction $X^{-o(1)}$ of the j values
into distance $\le X^{o(1)}/Z$. The linear spacing
estimate gives
$\|l q\beta\|\ll X^{o(1)}/(ZK)
                  =q X^{-1+2\kappa+o(1)}$,
again (6). Higher prime powers cost $O(N^{1/2+o(1)})$,
and logarithms are removed by partial summation on
subintervals. This proves (5).

## 4. Grid frequencies and the extra resonance

Pass to subsequences with $h/L\to t_c$ and
$g_i/L\to u_i$ for all i. Group the arms by equal
$u_i$, writing $g_G$ for the least exponent in group
G and $u_G$ for its limit after division by L. The
horizon in group G is
$$
          T_G=(1+u_G\log3)/\nu,\qquad
          T_{G,\kappa}=T_G-\kappa/\nu,\qquad
          \nu=\log2-\tfrac12\log3 .
$$
Use the same cells as in COARSE §3 of dyadic length
$H=X^{1-\kappa}\exp(-\sqrt L+O(1))$.
For each group use short time intervals $[s,t]$
in a compact subset of $(0,T_{G,\kappa})$ excluding
$t_c$. The union of intervals can be a fixed list
with distinct members strictly separated, using all
requested groups on any one member. As in SEPARATION
§2, one may always use common cuts and later shrink
pieces inward.

Put $n_s=\lfloor sL\rfloor$, $k_{G,s}=n_s/2+O(\sqrt L)$
integral. At a piece and group the grid is given by
the first $n_t-n_s$ binary digits of the integral part
and $o(L)$ fractional trits of
$$
                    3^{g_G+k_{G,s}} 2^{-n_s} v .
$$
Use Fourier tests with frequencies on v
$$
       \beta=\sum_{G,[s,t]} b_{G,s}3^{g_G+k_{G,s}}2^{-n_t},
                      \qquad |b_{G,s}|\le2^{n_t-n_s} X^\xi .      \tag{7}
$$
Require a nonzero tuple. For sufficiently small total
duration, and then $\xi$ sufficiently small depending
on the list, the estimate of [SEPARATION §2](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/SEPARATION.md)
gives
$$
                         \|\beta\|\ge X^{-1+\kappa+c}               \tag{8}
$$
with $c>0$ depending only on the compact sets and
fixed group data. The conversion from its binary logs
to L divides the time variable by the corresponding
change of log base. Equivalently each term before
the small multiplier has magnitude at least
$X^{-1+\kappa+c'-O(t-s)+o(1)}$ with fixed $c'>0$.
The Subspace Theorem argument there gives (8),
including when some terms are large.

We also exclude the dates
$$
            t_G'=(1+u_G\log3-4\kappa)/\nu
$$
from the compact time sets. This just deletes finitely
many dates. Divide the frequency coordinates into
three lists, always using pieces lying entirely on
one side of each relevant date.

* **Early** coordinates occur before $t_c$. After
  multiplication by q their frequencies are integers.
* **Middle** coordinates are after $t_c$ and before
  their $t_G'$.
* **Late** coordinates are after both $t_c$ and $t_G'$.

Write $\beta_M,\beta_L$ for the total middle and late
parts of (7). There is a fixed $0<\rho<\kappa/10$,
independent of the number of intervals, such that
$$
  \|\beta_M\|\ge X^{-1+4\kappa+2\rho}
        \quad\text{for nonzero middle tuples},\qquad
  |\beta_L|\le X^{-1+4\kappa-2\rho}.                                \tag{9}
$$
For the first estimate use (8) on the middle pieces
at parameter $4\kappa$. The second follows by the
triangle inequality. Take the total duration and
$\xi$ small enough in terms of these compact sets.
We always allow doubling the frequency cutoffs.

### A rational approximation with a dyadic factor

We give details about the Subspace Theorem input when
an extra integer multiple is present. Fix a list of m
frequency coordinates. For any integer
$l=2^a l_o\le X^{2\epsilon}$ with $l_o$ odd and
$l_o\le X^{\delta_m}$, a nonzero middle tuple cannot
have
$$
              |l q\beta_M-z|\le q X^{-1+4\kappa}
                          \quad (z\in\mathbb Z).                  \tag{10}
$$
Here $\epsilon>0$ is sufficiently small in terms of the
compact sets and $\kappa$, **independent of m**, while
$\delta_m>0$ can be arbitrarily small in terms of m.
For $m=1$ one may take $\delta_1\ge2\epsilon$ by
choosing $\epsilon$ small at the outset.

The case $z=0$ is excluded by (9). Otherwise pass to
a fixed active support and put $J_0=\max n_t$ over
it. Use integer coordinates
$$
       Y_{G,s}=2^{J_0-n_t}3^{g_G+k_{G,s}} l b_{G,s},
                         \qquad Y_0=2^{J_0-h}z .
$$
At 2 and 3 use coordinate forms and at infinity replace
the coordinate of $Y_0$ by $\sum Y_{G,s}-Y_0$.
The product of absolute values is at most
$$
                  q X^{-1+4\kappa}\, l_o^m\prod |b_{G,s}|.
$$
Indeed the factor $|z|$ cancels when replacing its
real coordinate, and the power of two in l costs
nothing in the product. Since $q\le X^{1/4}$, the
bound saves a fixed power by taking $m\delta_m$,
the total duration and $m\xi$ sufficiently small.
All heights are at most polynomial in X, so the
rational Subspace Theorem gives a fixed rational
relation on a subsequence.

As in SEPARATION §2 a relation of minimal support is
impossible. Within one group the 2-adic valuations
lie in separated intervals
$[J_0-n_t,J_0-n_s+\xi L/\log2+O(1)]$ with a common
addition $v_2(l)$, so one group alone cannot give a
relation. If the comparator occurs, its valuation
at 2 is at least $J_0-h$, separated from the others
by a positive multiple of L since all the pieces
start a fixed distance after $t_c$ and $2\epsilon$
is sufficiently small. Without the comparator, two
different groups give a valuation gap of at least
a fixed positive multiple of L at 2 or 3. Use 2
if their end dates are separated by a fixed fraction
of the minimum gap between the distinct $u_G$.
Otherwise use 3 and $g_G+k_{G,s}$, with the common
$v_3(l)$ cancelling. The losses from the small
frequency multipliers are absorbed by the bounds on
total duration and $m\xi$. Omit the higher-valuation
term, always the comparator if present, substituting
its fixed expression for the lower-valuation coordinate
at the chosen prime. The new product saves a power
by the valuation gap, choosing $m\delta_m$ sufficiently
small in terms of that gap too. The Subspace Theorem
then forces a shorter relation, impossible. In dimension
one after removal, the gap itself contradicts a fixed
ratio. This proves (10).

The same argument as (8) gives, on **all** the
frequency coordinates, for some $c>0$ independent of m,
$$
             \|d\beta\|\ge X^{-1+\kappa+c}
                         \qquad(1\le d\le X^{\delta_m})             \tag{11}
$$
for nonzero tuples. Indeed multiply all frequencies
by d, absorbing $d^m$ in the same proof of (8) and
decrease $\delta_m$ if necessary. This is a separate
use of a small exponent depending on the list. For
(10) on a single middle coordinate we still use the
original single-coordinate allowance.

## 5. A uniform grid argument for product tests

The desired conclusion on each H-cell is comparison
to the independent uniform records in §4 for every
product of bounded test functions, **one arbitrary
function on each group and time record**. This is
enough for the limiting map argument, including
multiple evaluations of the same map, since those
evaluations all belong to one such record. We do not
need full total variation across the entire vector
of records.

Here is why this distinction is useful. If (6) holds,
a direct Subspace Theorem argument with the factor
$l^m$ in §4 could require $\epsilon$ to depend on m.
In that case the frequency saving might shrink with
the number of time pieces, too quickly for the
low-degree extension. We will instead show that
resonant tuples are sparse along individual coordinates
and bound their contribution in squared norm. For
the finitely many remaining large coefficients even
a saving depending on m is sufficient.

### 5.1. Two bounds with different uniformities

First, on every H-cell J we have for arbitrary
complex coefficients indexed by the frequency box
in (7)
$$
 \frac1H\sum_{v\in J}w(v)
       \left|\sum_{\mathbf b} c_{\mathbf b} e(\beta_{\mathbf b}v)
       \right|^2
                  \ll_m \sum_{\mathbf b}|c_{\mathbf b}|^2.         \tag{12}
$$
Here dependence on the fixed list is allowed. Use the
Selberg square in [LOCAL §1](LOCAL.md#1-a-uniform-upper-sieve)
for $qv+r$, avoiding odd primes up to $X^{\delta'}$,
at divisor cutoff $X^\delta$ with $0<\delta'\ll\delta$
and $\delta\ll\delta_m,c$. More precisely, choose
$2\delta<\delta_m$ and $10\delta<c/2$, then
$\delta'$ small enough for the mean-log-divisor
argument in LOCAL. This square times $\log N$
majorizes w and has bounded mean, with constant
depending on $\delta,\delta'$, by the one-root
estimate there. The progression step on expanding
it is at most $X^{2\delta}$ since q is a power of
two. For any two distinct frequency indices use
(11) on their difference in the geometric sum over
that progression. Dividing by H costs
$O(X^{-c+o(1)})$ per such sum. The total absolute
coefficient cost of the square times $\log N$ is
$\le X^{4\delta+o(1)}$. Take the size of the Fourier
box at most $X^{c/4}$ by the total-duration and
$m\xi$ bounds. The off-diagonal contribution is
$o(\sum|c_{\mathbf b}|^2)$ by Cauchy–Schwarz on
the coefficients, proving (12). The same estimate
with unit weights follows just from (8). By duality
or Cauchy–Schwarz the array of normalized weighted
Fourier sums on this box has squared norm $O_m(1)$.

Second, put $B=\lfloor X^{1-5\kappa}/q\rfloor$,
taking $\kappa<1/2000$. Uniformly for v in the
indicated cells, and reduced $z/l$ with
$l\le X^\epsilon$, we will use
$$
 \frac1B\sum_{t=0}^{B-1} w(v-qt)e(-zt/l)=
 \begin{cases}
        1+o(1)&l=1,\\
        o(1)& l_o\ge X^{\delta_m}.
 \end{cases}                                                       \tag{13}
$$
Here $\epsilon<1/1000$ and $l_o$ denotes the odd
part. The first case is (4) for $q^2$, with length
$Y=q^2 B=(1+o(1))N X^{-5\kappa}$. Indeed
$\phi(q^2)=q\phi(q)$.

For the second case use the modulus $Q=q^2 l\le N^{.401}$.
For any interval of the indicated length one has
$$
          \sum_{\chi\bmod Q}
            \left|\sum_{n\in J'}\Lambda(n)\chi(n)\right|\ll Y.      \tag{14}
$$
The explicit formula argument of §2 works unchanged,
with $.401+.005<.41$ and $.406 c_3<1$, except that
we include the groups starting at $j=0$ and use
**no zero-free region**. The estimate is a big O,
which covers also a possible exceptional zero.

Expand the function on unit classes $n\bmod Q$
given by $n=qv+r-q^2t$, with phase $e(-zt/l)$,
and zero on the other residue classes modulo $q^2$,
in multiplicative characters. Each coefficient has
absolute value
$$
   \le \frac1{\phi(Q)}
       \left|\sum_{t\bmod l}\overline\chi(qv+r-q^2t)e(-zt/l)\right|
   \le \frac{2^{v_2(l)}\sqrt{l_o}}{\phi(Q)}
        \ll \frac{l_o^{-1/2+o(1)}}{q^2}.
$$
For this inequality separate the two parts by CRT.
On the odd part $q^2$ is invertible and the additive
character primitive, so this is the classical Gauss
sum bound, including imprimitive multiplicative
characters. For instance inducing from the conductor
and applying inclusion-exclusion for the extra primes
leaves at most one primitive Gauss sum of magnitude
the square root of the conductor. On the even part
use the trivial bound. All primes in this interval
are units for Q. Thus (14) saves a power relative to
$Y/q^2=B$ on the twisted von Mangoldt sum over t.
Prime powers cost $O(N^{1/2+o(1)})=o(B)$.
Replacing $\log p$ on primes by $\log N$ costs
$o(B)$ using the first case without the twist.
This proves (13).

### 5.2. The middle tuples

Choose $\epsilon>0$ fixed, small enough for (10)
on one coordinate and less than $\rho/4$. Call
a **nonzero** middle tuple resonant if
$$
         \|l q\beta_M\|\le q X^{-1+4\kappa-\rho}
                         \quad\text{for some }1\le l\le X^\epsilon .
                                                                    \tag{15}
$$
By (9) the failure of (15) excludes (6) for every
choice of the early and late coordinates whenever
the middle tuple is nonzero. Indeed early phases
are integral after multiplication by q and
$l q|\beta_L|\le q X^{-1+4\kappa-2\rho+\epsilon}$.
Hence (5) gives the required power saving on all
such nonresonant frequencies, with b **independent**
of the number of pieces. Take the total duration
and $m\xi$ small enough that the full frequency
box has size at most $X^{\min(b,c,\kappa)/4}$,
also ensuring the earlier restrictions.

Two resonant middle tuples cannot differ in only
one coordinate. Otherwise multiply the two
approximations by the opposite denominators and
subtract. This would give (10) on one coordinate
with multiplier at most $X^{2\epsilon}$ and
doubled frequency cutoff, a contradiction.
Also if (15) holds, reduce the approximating
fraction $z/l$ for $q\beta_M$ to lowest terms.
Its odd denominator part must exceed $X^{\delta_m}$
by (10), decreasing $\delta_m$ if needed.
The bounds on its size and approximation cost are
preserved by reduction.

### 5.3. Summing all the tests

On each record choose an arbitrary function of
modulus at most one. Regard it as a step function
on the circle by dividing the underlying real
argument by its binary period. Smooth with the
Fejér kernel of order $\lfloor2^{n_t-n_s}X^\xi\rfloor$.
This changes the product by $o(1)$ in mean on
each cell under the prime weights or the unit
weights. Here are details for arbitrary tests.
For a single coordinate the nonzero Fourier
sums divided by H save a fixed power over this
range. For a middle coordinate there is no
single-coordinate resonance by (10), so use (5).
For an early or late coordinate, averaging translations
by qt for $0\le t<B$ changes the phase by
$O(X^{-\kappa})$ and has endpoint cost
$O(X^{-\kappa})$ or smaller by (4) on endpoint
strips. The smoothed prime weight in (13) is
$1+o(1)$, which alone need not save a power.
In this case use instead the corrected single
density $1+w-B^{-1}\sum_{t<B}w(v-qt)$
whose difference from w is uniformly $o(1)$.
It is nonnegative up to $o(1)$ and has the
power-saving nonzero coefficients by (8) and
the translation calculation, with constant
coefficient $1+o(1)$. One may add a vanishing
constant to ensure positivity. Thus under either
input law the probability of lying within
$2^{-(n_t-n_s)}X^{-\xi/2}$ of a partition boundary
is $o(1)$ by Fejér smoothing and the same coupling
as in CURVES §2, transferring back from the
corrected law by the uniform difference. This
proves the claimed approximation, since the
number of fractional trits is $o(L)$. In this
argument the assertion of power saving for an
early or late coordinate refers to the corrected
density, which suffices for boundary control.

The Fourier coefficients of the product of
smoothed functions factor as
$\prod_i c_{i,b_i}$ with $\sum_b |c_{i,b}|^2\le1$
per coordinate. Nonzero nonresonant middle tuples
are settled by the power saving above. For the
zero middle tuple the product $\Psi(v)$ of the
early and late factors is bounded by one, and
$$
               \Psi(v+qt)=\Psi(v)+o(1)
                                 \qquad(0\le t<B)                 \tag{16}
$$
uniformly. Indeed each of its modes has phase
movement $O(X^{-\kappa})$, and the whole frequency
box fits this saving. Thus we may average w with
these shifts and replace it by one using (13).
Endpoint strips of length $qB$ have normalized
cost $o(1)$ by (4). By (8) all nonconstant
frequencies under the uniform law sum to $o(1)$.

Finally use (12) on resonant tuples. For any fixed
$\eta>0$, the squared sum of the product coefficients
on those with $|c_{i,b_i}|\le\eta$ at some middle
coordinate is at most $m\eta^2$. Indeed for each
such i and fixed other middle coordinates there is
at most one choice of $b_i$ by the uniqueness just
proved. Sum the squared products on the other
coordinates, including the unrestricted early and
late ones. By Cauchy–Schwarz and (12) these tuples
cost $O_m(\eta)$, allowing dependence on the fixed
list.

There are only $O_{m,\eta}(1)$ choices of the remaining
middle tuples. For each use the approximation $z/l$
in (15). The contribution to bound after summing
the other coordinates has the form
$$
                H^{-1}\sum_{v\in J}w(v)e(\beta_M v)\Psi(v).
$$
By (16) and (15) we may replace w by the twisted
average on the left in (13), using an appropriate
choice of sign of z since the shift of the phase
is $e(\pm t q\beta_M)=e(\pm tz/l)+o(1)$ uniformly
over $0\le t<B$. The endpoint allowance is again
$o(1)$. The odd denominator exceeds $X^{\delta_m}$,
so this is $o(1)$ even after summing the boundedly
many remaining tuples. Let $\eta\downarrow0$ for
the fixed list. This proves comparison with the
product uniform records for the original bounded
product tests, uniformly on the H-cells.

## 6. Reading the marks

We spell out the interface with the dynamics. The
only excluded dates are $t_c$ and the finitely many
$t_G'$. For unconditional path tightness and order
comparisons on each arm, use a single group and any
fixed precritical horizon $t_*<T_G$. Choose an
auxiliary $\kappa$ so small that $t_G'>t_*$.
At low dates through $m=\lfloor(\log_2 X)/2\rfloor$
binary decisions, the class estimates in §3 give
constant domination of fair-prefix exceptions since
$a_i3^{g_i}$ is odd. In particular this interval
covers $t_c$ with a fixed margin since
$h\le(\log_2 X)/4$. At positive dates after that
margin the single-group prospective grid comparisons
hold by §5 (one can use the arm's own $g_i$).
Thus the proof of [COARSE §2](COARSE.md) gives the
unconditional path tightness and polynomial residual
bounds for each arm up to $t_*$. The comparison
through an excluded date needed for this unconditional
step uses the fair-prefix part at $t_c$, with no
$t_G'$ inside this auxiliary horizon. At positive
dates *before* $t_c$ one may also use the grid in
§5 for fixed pieces avoiding it.

For conditional comparisons through $T_{G,\kappa}$,
retain compact subintervals away from the excluded
dates. At a fixed date in group G the rows in the
ideal grid are $a_i3^{g_i-g_G+e_i}$ for prospective
grade differences $e_i=O(\sqrt L)$ from the least
grade. Their log sizes are $o(L)$ and they are
odd. If a ratio is a power of three, the absolute
exponent divided by $\sqrt L$ diverges by (3).
Thus [PAIR_KERNEL (1) and §4](../slopes/PAIR_KERNEL.md)
give the independent one-evaluation normal transition.
The deterministic translations in (3) affect the
floors only as fixed phases. A record with $o(L)$
fractional trits can cover all these rows with
a diverging margin, as in CURVES §3. For multiple
evaluations of a group on one piece test their
entire vector as **one function of its single record**.
Products of these functions are exactly the tests
of §5. They imply independence across groups and
across separated pieces of short total duration in
the limiting arrays. Indeed products of bounded
continuous finite-dimensional tests determine the
joint law. The marginal grid also supplies the
single-row order and carry comparisons on each
retained piece, using its own grade baseline as
in COARSE §2.

The inward cuts, composition and low-degree extension
of COARSE §5 now apply. The available total duration
is positive on each fixed choice of compact sets,
independently of the number of pieces. This is
the reason for the squared norm argument in §5.
For groups with different endpoints use common cuts
at all endpoints, testing only the active groups.
Restore time zero, the finitely many deleted dates
and each terminal end by tightness and the outward
brackets of [PRIMES §3](../slopes/PRIMES.md), shrinking
all omitted lengths at fixed $\kappa$. The conditional
grade law in mean over cells is therefore the product
of centered normal laws of variances
$T_{G,\kappa}/4$ at the respective terminal dates
on the $\sqrt L$ scale.

For the landing below $2^n$ with
$n=\lfloor\kappa L/\log2\rfloor$, use the center
$$
                  q_{*,i}=\frac{L+g_i\log3-n\log2}{2\nu}.
$$
This uses the actual exponent, since
$\log x_i=L+g_i\log3+O(1)$. The variation of the
rescaled anchor across an H-cell is $O(2^n H/X)$.
Its multiplicity is bounded as in COARSE because
the derivative of $x_i$ has magnitude comparable
to $3^{g_i}$ and $|(\log_2 x_i)'|\asymp1/X$.
The mass of every H-cell is comparable to H by
(4). Thus both bad-cell domination and the final
spectral comparison of COARSE §5 hold, with the
same Gaussian grade spread factor $\log2/\nu$.
Sending X to infinity then $\kappa\downarrow0$
gives the product of natural mark means in (3).
No assumption about convergence on the chosen
prime progression was used in the dynamical step.

## 7. Deducing the two prime assertions

A history of length h beginning with 1 identifies
a unique odd class $r\bmod q$ by the parity
bijection. Formula (1) follows from (4). On removing
h steps from a fixed odd multiple $a p$ the result is
$$
        a3^{Q_h(ar)}v+T^h(ar),\qquad
              0\le T^h(ar)\le (a+1)3^{Q_h(ar)} .
$$
The bound follows by dividing the affine formula
by $3^{Q_h(ar)}$ and bounding the carry by the
sum of a geometric progression. These arms satisfy
(3) for the list in §1. All earlier heights are
above any fixed mark cutoff by halving alone.
Changing the v interval by the bounded endpoint
difference from $[X,2X)$ is harmless. Uniformity
follows by applying the subsequence argument to
arbitrary sequences of histories. Countable labels
follow by the usual finite truncation.

For (2) use the two arms after h steps with
$g_1=Q_h(1),\ g_n=Q_h(n)$ and intercepts
$T^h1,T^h n$. If n misses 1, by [SEPARATION (1),
with its VISIBILITY input](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/SEPARATION.md)
one has $Q_h(n)\ge 4h/7-O_n(1)$ while
$Q_h(1)=h/2+O(1)$. The exponents are separated
by a positive multiple of L, so (3) gives independent
marks of mean d. If n reaches 1, the offsets and
the difference of the exponents are bounded. Take
$3^{\min(g_1,g_n)}v$ as common input. Its low m
bits have the constant domination in §3.
The mixed-family joining estimate of TRANSFER §4
therefore gives agreement with probability tending
to one. Halving alone keeps the states above 5
during these additional m steps. This proves (2).
