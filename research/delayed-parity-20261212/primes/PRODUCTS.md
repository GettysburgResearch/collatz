# Joint labels on prime products with each factor in a specified interval

**PROPOSED written theorem.** The input on the dynamics is
[TRANSFER](TRANSFER.md) and its named sources. On the arithmetic
side we use the prime number theorem, Brun–Titchmarsh and,
for two comparable prime factors, the Weil bound for complete
Kloosterman sums modulo a prime. The proof of the mix of
bounded and sparse densities needed here is included.

Use the positive shortcut map $T(2v)=v,\ T(2v+1)=3v+2$.
For a component C write $d(C)$ for its ordinary density.

## 1. A simultaneous sampling assertion

Draw a fixed number of independent integers $u_i$.
Each is uniform in $[P_i,2P_i)$ or uniform among the primes
in that interval, with the choice fixed separately for each i.
Assume $P_i\to\infty$ and their logarithms are comparable.
Write $C(v)$ for the component of v. Then
$$
   \boxed{\left(C(u_i),\ C(u_j u_k)\right)_{i,\ j<k}
       \text{ jointly tend to independent labels with law }d.}    \tag{1}
$$
Each singleton and each pair is used only once. Convergence
is in total variation. Thus one can prescribe **every**
pair product of primes in the same octave and the labels of
the primes themselves, with the product of the prescribed
ordinary densities as limiting probability.

More generally let $\mathcal E$ be any collection of distinct
nonempty subsets of the index set. For $E\in\mathcal E$
write $X_E=\prod_{i\in E}P_i$, $v_E=\prod_{i\in E}u_i$.
For $|E|\ge3$ suppose that
$$
   \max_{i\in E} P_i\ \ge\
          X_E^{1/2+\sigma}                                        \tag{2}
$$
with a fixed $\sigma>0$. Then all $C(v_E)$ are jointly
independent in the same limiting sense. Thus *all* nonempty
divisor products of distinct primes are allowed, for example
with $P_i=M^{3^i}$ for $M\to\infty$. Mere existence on some
scales would follow already by choosing one prime at a time
using the fixed-slope prime law. Here the scales and the
sampling are prescribed.

For each E one may replace its label by any finite list
of component labels or fixed marks on the signed linear arms
$a_j v_E+c_j\asymp X_E$ of TRANSFER §1. Require
$a_j/a_k\notin2^{\mathbb Z}3^{\mathbb Z}$ within each
list. Translations are allowed to vary, with uniform size
bounds on the arms throughout the full product interval.
The expectation of the product of marks tends to the product
of their ordinary means. In particular there is no condition
relating slopes on different subsets E.

## 2. A transfer test using a mean square

Use $X$ for N in TRANSFER. In that test one may take
nonnegative weights w on $XI$ satisfying the following
replacements for its three hypotheses. Put
$m=\lfloor(\log_2 X)/4\rfloor$, and extend w by zero.

1. For every sufficiently small fixed $\eta>0$ take
   $Y=\lfloor X^\eta\rfloor$ and
   $W(v)=Y^{-1}\sum_{i=0}^{Y-1}w(v-i)$. Require
   $\sum_v W(v)^2\ll_\eta X$. Also suppose
   $\sum_{n\in J}w(n)\ll|J|$ for intervals J of length
   $\ge X^{1-\kappa_0}$ with some fixed $\kappa_0>0$.
2. Suppose
   $$
    \sum_{r\bmod 2^m}
             \left(\sum_{n\equiv r\bmod 2^m}w(n)\right)^2
                               \ll X^2/2^m .                       \tag{3}
   $$
3. Require TRANSFER (1) for $X^{-1+A\kappa}\le|\beta|
   \le X^{-\epsilon}$ with any one fixed $A\ge4$, all
   sufficiently small fixed $\kappa>0$ and each fixed
   $\epsilon>0$.

Then TRANSFER (2) still holds. Here are the changes to
the proof.

* The first thickening costs $O(\eta^{1/4})+o(1)$ after
  dividing by X. Indeed by (3) a union of a proportion r
  of classes costs $O(\sqrt r)$ in normalized mass,
  also after multiplication by a fixed nonzero slope
  and translation since each fiber has bounded size.
  Apply this to the counted fusion exceptions in TRANSFER §2.
* For the sequence of scales there take
  $\kappa_j=\kappa_* (A+4)^{-j}$, $\kappa_*>0$ small.
  Keep the H-cells, take F-cells with
  $F=X^{1-(A+2)\kappa_j+o(1)}$ and use S averaging
  over $\lfloor X^{1-(A+1)\kappa_j}\rfloor$ translates.
  Ensure all those lengths exceed $X^{1-\kappa_0}$.
  The orthogonality in PRIME_GRIDS §3 requires only
  the normalized squared norm of W. The estimates
  $S(W-E_F W)=O(F/X^{1-(A+1)\kappa_j})$ and
  $X^{-1}\|S E_H W-E_H W\|_1\ll X^{1-(A+1)\kappa_j}/H$
  follow by the second part of hypothesis 1 on the
  endpoint blocks, also valid for W by translation.
  This gives the same subsequence with
  $X^{-1}\|SW-E_H W\|_1$ tending to zero in the
  iterated limit.
* $SW,E_HW$ are bounded independently of j by the same
  long interval bound. Add a sufficiently large fixed
  constant to $W-SW+E_H W$ so the corrected density is
  at least one. Its normalized squared norm remains
  $O_\eta(1)$ uniformly in j. The cell Fourier argument
  applies verbatim with the new thresholds. For
  $|\beta|<X^{-1+A\kappa_j}$, moving S onto the character
  costs $O(X^{-\kappa_j})$ after dividing by H, plus the
  same endpoint allowance just used. For the remaining
  tested frequencies use hypothesis 3. This proves the
  conditional grid law of TRANSFER §2 with arbitrary
  sufficiently short total duration.
* In CURVES §§4–5 and PRIMES §§3–4 as used in TRANSFER,
  any **unconditional** probability r on uniform v can
  now be bounded by $O_\eta(\sqrt r)$ under the corrected
  law, by Cauchy–Schwarz. The same holds on each linear
  arm by bounded multiplicity. This gives the stated
  marginal tightness, order, and carry comparisons. Those
  inputs are used in mean over cells, while the grid law
  is still uniform on each cell. The conditional grade
  limit therefore has the very same proof. At landing,
  the event that a mark varies on a cell and grade bin,
  originally of probability $O(\epsilon'/\sqrt\kappa)+o(1)$
  for bin width $\epsilon'$ at fixed $\kappa$, now has
  its square-root bound. This still tends to zero.
  As in CURVES §5 it is a bad-cell event per bin, so the
  conditional Gaussian comparison pays this cost times
  the bin probability before summing. The final bounded
  profile error tending to zero in ordinary mean square
  tends to zero in mean under the corrected law by
  Cauchy–Schwarz, with the constant uniform in j.

Removing the constant, the negligible end cells and the
correction therefore gives TRANSFER (2), on letting
$\eta\downarrow0$. This proof uses positivity of w before
adding the background. An arbitrary signed measure would
require further control on its negative part.

## 3. A discrepancy bound for products with separate weights

Fix an edge E of size $k\ge2$, write $X=X_E$, $v=v_E$,
and order its factors so the last scale is largest.
At each i let $g_i$ be an arbitrary complex-valued
function of the **other** $k-1$ factors, of modulus
at most one. Then
$$
   \sup_{g_i}\left|\mathbb E
       \prod_{i=1}^k g_i((u_j)_{j\ne i})
       \left(\prod_l f_l(a_l v+c_l)-\prod_l d(f_l)\right)
                \right|=o(1).                                     \tag{4}
$$
For $k=2$ this permits arbitrary selections on each
factor separately. For $k=3$ it even permits arbitrary
weights on each pair of factors, subject to (2).
By expanding real and imaginary, positive and negative
parts it suffices to prove (4) when $0\le g_i\le1$.
Take the weight of n to be $X$ times the probability
mass of $v=n$, multiplied inside the expectation by
$\prod g_i$. We check §2. All upper bounds on mass can
use $g_i=1$. The normalization per tuple is
$O((\log X)^r)$ where r is the number of prime factors
requested in the sampling rule.

For intervals J of length at least $X^{1-\kappa_0}$ with
$\kappa_0$ small, fix the other factors and use the last.
Its range has length at most $O(|J|P_k/X)$, with this
upper bound a fixed positive power of X or larger.
If that factor must be prime use Brun–Titchmarsh on
the containing interval, and otherwise count integers.
This gives the long interval requirement of §2.

For (3), when $P_k\ge\sqrt X$ the last factor in any
class modulo $2^a$ with $0\le a\le m$ has probability
$O(2^{-a})$ by Brun–Titchmarsh or by counting.
This condition on $P_k$ holds both for pairs and by
(2). If the product of the first $k-1$ factors has
2-adic valuation t, the full product can fall in a
given class only if $2^{\min(t,m)}$ divides the class.
Conditional on these factors the probability is then
$O(2^{\min(t,m)-m})$. Each earlier prime is odd for X
large, and each ordinary integer factor has probability
$O(2^{-b})$ of valuation b, uniformly by counting.
Independence bounds the probability of t by
$O_k((1+t)^{k-1}2^{-t})$. A class of truncated valuation
$s\le m$ therefore receives probability at most
$O_k((1+s)^k 2^{-m})$, including the zero class.
Squaring and summing proves (3).

For the frequency bound take $A=2k+4$. On an interval
J of length at most $H=X^{1-\kappa+o(1)}$, partition each
factor interval into pieces of comparable length
$U_i\asymp P_i X^{-2\kappa}$. Take $\kappa$ sufficiently
small that all lengths are positive powers of X. Across
each product box the product varies by $O(X^{1-2\kappa})$.
Boxes straddling an endpoint of J contribute at most
$X^{1-2\kappa+o(1)}$ by fixing all but the last variable
and counting integers in each endpoint strip. All boxes
needed have total volume $O(H)$ by the same counting.

On a complete box assign the prime indicators to the
functions missing **other** coordinates. For the mean
over uniform integer coordinates of the product of these
functions times $e(\beta\prod u_i)$, apply
Cauchy–Schwarz successively in the variables other than
coordinate i for $i=1,\dots,k$. At each stage this
removes the function missing i and duplicates i. The
$2^k$-th power of the absolute mean is bounded by
$$
     \mathbb E_{u_i,u_i'} e\left(\beta\prod_i(u_i-u_i')\right)
     \ll \mathbb E_{h_i,\ i<k}
              \min\left(1,\frac1{U_k\|\beta\prod_{i<k}h_i\|}\right)
           + O\left(\sum_{i<k}U_i^{-1}\right).
$$
On the right the $h_i$ are uniform in $[1,\lceil U_i\rceil]$
using the piece lengths for $U_i$. Indeed sum over the
last pair geometrically, omit zero differences with the
stated cost, and use the bounded triangular densities for
the absolute differences. Now
$|\beta|\prod U_i\gg X^{(A-2k)\kappa}$ and
$|\beta|\le X^{-\epsilon}$. Thus [BILINEAR (3)](BILINEAR.md)
gives a uniform power saving, absorbing also the log
normalization. This proves hypothesis 3 of §2.

## 4. The local second moment

It remains to prove the first part of hypothesis 1 of §2.
Use $Y=\lfloor X^\eta\rfloor$ with $\eta>0$ sufficiently
small compared with all factor exponents. We need
$$
    \#\{(\mathbf u,\mathbf u'):\ |v-v'|<Y\}
                 \ll XY/(\log X)^{2r}                             \tag{5}
$$
among tuples with the indicated prime restrictions.
Indeed the shifted averaging kernels at v and $v'$
have inner product at most $1/Y$ and disjoint supports
unless $|v-v'|<Y$. The diagonal $v=v'$ costs
$X^{1+o(1)}$ by the divisor bound.

### A long last factor

Write $P=P_k$, $D=X/P$, and let $a,b\asymp D$ be
the products of the first $k-1$ factors in each tuple.
First suppose $P/D\ge X^\epsilon$ for fixed $\epsilon>0$.
Given $0<|h|<Y$ we require
$$
                 a t-b s=h,\qquad t,s\in[P,2P) .
$$
Let $g=(a,b)$. We must have $g\mid h$, and all solutions
have $t=t_0+(b/g)j,\ s=s_0+(a/g)j$ in an interval of
$O(Pg/D)$ consecutive j. If t,s are prime this count
is bounded by
$$
        \ll_\epsilon \frac{Pg}{D(\log X)^2}
               \prod_{\ell\mid abh}\left(1+\frac{C}{\ell}\right),
                                                                    \tag{6}
$$
with $\ell$ prime. Indeed sieve the two forms in j at
odd primes outside abh up to a sufficiently small fixed
power of X. There are two distinct roots at each such
prime by the nonzero determinant $h/g$.
[LOCAL (2)](LOCAL.md) on a containing interval of length
$\asymp Pg/D$ proves (6) by Mertens. If t,s are ordinary
integers use just $O(Pg/D)$.

Write $K(a)=\prod_{\ell\mid a}(1+C/\ell)$.
In (6) the loss from abh is at most $K(a)^2 K(b)K(|h|/g)$
since $g\mid a$. For $j=1,2$ one has
$\sum_{n\le V}K(n)^j\ll V$ by expanding into squarefree
divisors and using $\prod_\ell(1+O(1/\ell^2))<\infty$.
On individual prime factors K is bounded, so averaging
$K(a)^2 K(b)$ over the other tuples costs only a constant
by independence. Summing over h first costs $O(Y/g)$ for
the varying factor. This cancels the g in the count.
Using prime counting for the other tuple coordinates
proves (5).

For an all-integer pair we may use the very same proof
when $P\ge D$, since no lower bound on the length of
the progression in j is needed to use the trivial estimate.

### Two factors in the remaining size range

Suppose $k=2$ and at least one factor is prime.
Write the prime as p of scale U and the other factor as
q of scale V. If $P/D<X^{1/10}$ then
$\min(U,V)\ge X^{9/20}$, so $\sqrt U/V$ is bounded
by a negative power of X. We can use the previous case
otherwise.

Fix p and $0<|h|<Y$. We need
$$
           p' q'\equiv-h\bmod p,\qquad
               q=(p'q'+h)/p ,
$$
where $p'\in[U,2U)$, $q'\in[V,2V)$. We may enlarge
the count by dropping $q\in[V,2V)$ while retaining
its necessary small-prime restrictions. On the plane
of $(p',q')$ sieve at odd primes $\ell$ other than p.
If q is ordinary the single forbidden condition
is $p'=0\bmod\ell$, with density $1/\ell$.
If q is prime avoid the roots of
$$
                       p' q'(p' q'+h)=0\bmod\ell .
$$
Their density $g(\ell)$ is $(3\ell-2)/\ell^2$ for
$\ell\nmid h$ and $(2\ell-1)/\ell^2$ for $\ell\mid h$.
Use $g(\ell)=1/\ell$ in the first case with ordinary q.
Extend g multiplicatively to squarefree moduli.

Here is the error estimate for this sieve. For squarefree
$d$ coprime to p and one fixed residue pair modulo d,
the count on the modular hyperbola is
$$
      \frac{p-1}{p^2}\frac{UV}{d^2}
             + O\left(\sqrt p\log^2 p+1+\frac{U+V}{pd}\right).
                                                                    \tag{7}
$$
Indeed on each coordinate the chosen progression modulo
d has length $U/d+O(1)$ or $V/d+O(1)$. Complete both
progressions modulo p by Fourier inversion. The zero
frequencies give the displayed main term with rounding
error. For two nonzero frequencies the complete sum is
a Kloosterman sum of modulus p bounded by $2\sqrt p$ by
Weil, since $p\nmid h$. The sum of absolute nonzero
normalized Fourier coefficients on each progression
is $O(\log p)$ by geometric summation, using $p\nmid d$.
With exactly one nonzero frequency the complete sum is
$-1$, with the nonoscillating side of size
$O((U+V)/(pd)+1)$ after normalization. In (7) one may
include an extra $\log p$ multiplying the entire error,
which suffices below. More directly for a single
nonzero frequency the sum of coefficients with their
signs is the value at zero minus the mean, bounded by
one, proving (7) as stated.

To see the upper sieve explicitly, use the Selberg
square in [LOCAL §1](LOCAL.md#1-a-uniform-upper-sieve)
with $g(d)$ above, cutoff $D_0=X^{1/1000}$ and primes
up to $X^{\epsilon_0}$ for sufficiently small fixed
$\epsilon_0$. The same mean-log-divisor argument applies
since $0<g(\ell)<1$ and $g(\ell)\le3/\ell$. The main
term from (7) times the number $d^2g(d)$ of residue
pairs supplies the needed multiplicative density.
The total error is bounded by
$$
   \ll D_0^8(\sqrt p\log^2 p+1+(U+V)/p)
$$
since there are at most $D_0^2$ pairs of sieve divisors,
coefficients at most $D_0$ each and moduli at most
$D_0^2$. This is smaller than V by a power of X.
Mertens therefore bounds the count for given p and h by
$$
          \ll \frac{V}{(\log X)^{2r-1}}K(|h|).
$$
Sum over p and h using prime counting and the bounded
mean of K to obtain (5). This finishes the proof of (4)
by §2.

## 5. Passing from single edges to all labels

In the product of all the tests, take an inclusion-maximal
edge E with at least two vertices. Condition on every
coordinate outside E. Every other edge now depends on a
proper subset of E. Thus all its factors can be absorbed
in the missing-coordinate weights of (4) after rescaling
the bounded tests. The uniformity in (4) replaces the E
tests by the product of their ordinary means at cost $o(1)$.
Iterate until only singletons remain. These have the joint
law by independence of the originally drawn variables and
the one-parameter [CURVES](../slopes/CURVES.md) and
[PRIMES](../slopes/PRIMES.md) for singleton lists.
Finally use countable additivity of the component law and
finite truncation as in TRANSFER to obtain total variation.

In particular having the same component as **each** of the
two prime factors is compatible with the proposed laws, as
is having a component different from both, whenever the
requested labels exist. This gives no method to read the
component of an individually specified product.
