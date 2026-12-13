# Conditional meeting laws on a polynomial line

**PROPOSED, source-qualified written theorem.** Use the same monics,
shortcut map and twin sampling as in [Twins](Twins.md) §3. Fix
$q=3^a>(600e\cdot3)^2$, e.g. $3^{16}$. Encode each field coefficient
by the a trits of its coordinates in a fixed basis over $\mathbb F_3$.
Thus subtracting one from the ordinary address gives precisely
$D=an$ trits and *polynomial addition* is addition of these vectors.
Set $X=3^D$. Choose h uniformly among the nonzero shifts of degree
below n, and then F uniformly conditional on F and $F+h$ irreducible.
Write $x_i=X(F+i h)$ for $i\in\mathbb F_q$.

Use [PR 237, MEET][M] notation. A component C identifies trajectories
which meet with arbitrary delays. Write $d_C$ for its ordinary
density, $p_C$ for the least shortcut period in a periodic component,
and let
$$
 D_2=\sum_{C\ {\rm periodic}}d_C^2/p_C,\qquad
 D_3=\sum_{C\ {\rm periodic}}d_C^3/p_C^2 .
$$
Use $L=\log_2 X$, $\gamma=\log_2 3$, $\mu=1-\gamma/2$,
$t_*=L/\mu$, $s_*=(\gamma/2\mu)\sqrt{t_*}$ and the standard
normal CDF $\Phi$. We claim the following.

* Given h, record the two components of $x_0,x_1$. In **mean TV
  distance over h**, their conditional law tends to the product
  $(d_C)_C^{\otimes2}$. This also holds if periodic component
  labels are refined by eventual phase, uniform on the cycle.
  The same conclusion holds for any two distinct indices.
* Fix nonnegative integer delays $u,v$, allowed to depend on n.
  For the first synchronized agreement date $\tau$ of the two
  delayed paths from $x_0,x_1$, including infinity if none, we have
$$
 \mathbb E_h\sup_{0\le t<\infty}
 \left|\Pr(\tau\le t\mid h)-
 D_2\Phi((t+u-t_*)/s_*)\Phi((t+v-t_*)/s_*)\right|\to0.          \tag{1}
$$
  Take integer dates. The supremum is inside the average. In
  particular in the trial with zero delays at the nearest integer
  to $t_*$, the conditional probability tends in mean to $D_2/4$,
  equal to $1/8$ exactly in the all-convergent case.
* **After averaging h**, any three distinct indices have limiting
  product component and phase law. For any three prescribed delays
  their synchronized agreement CDF is uniformly
  $D_3\prod_{i=1}^3\Phi((t+u_i-t_*)/s_*)+o(1)$.
  These are three points on one affine line. Only the original
  two polynomials are constrained to be irreducible.

The pair assertion for a typical **given** h requires more than
averaging independent addresses. For the triple even the unweighted
inputs are algebraically dependent after averaging h. The new point
is a cancellation lemma for **arbitrary ternary digit characters**
including those reading an unbounded number of trits.

## 1. Carries defeat a long character

Let $d_j(z)=\lfloor z/3^j\rfloor\bmod 3$ and use the character
$\chi_b(z)=e(\sum_j b_jd_j(z)/3)$ for a finitely supported vector
over $\mathbb F_3$, with $e(s)=\exp(2\pi\mathrm i s)$. Take a fixed
integer $A\ge2$ prime to 3 and $0\le c<A$. We have
$$
 \sup_a\left|\mathbb E_{0\le z<3^D}\chi_a(z)\chi_b(Az+c)\right|
       \le C_A\exp(-\eta_A|\{0\le j<D:b_j\ne0\}|)                \tag{2}
$$
for some $\eta_A>0$, regardless of additional high digits in b.

Here is the local obstruction. Choose r large with $3^{r-1}>2A$,
put $w=\lfloor3^r/A\rfloor$, $w'=w+3^{r-1}$. On a block with
zero incoming multiplication carry consider $w,w+1,w',w'+1$.
The change of the input digit vector on adding one is the same
at w and $w'$. Indeed $3^{r-1}\nmid w+1$, since
$0<A(w+1)-3^r<A$. For the output $Az$, all changes below
position r are also the same. At w the step crosses $3^r$ and
no higher boundary. At $w'$ it crosses
$(3+A)3^{r-1}$, **not** a multiple of $3^r$, so there is no
change at r or above. Thus the two phase increments differ
by exactly $b_r/3$ modulo one. In particular the phase on the
block cannot be constant if $b_r\ne0$. This comparison is
translated to any desired position j by starting the block at
$j-r$.

For precision choose g with $3^g>A$ and use a core of $r+2$
trits with g guard trits on either side. Choose disjoint such
blocks centered as above at nonzero positions, losing only
$O_A(1)$ endpoint positions and retaining a positive fraction
by greedy packing. Condition on all guard digits. A block is
good when both guards consist of zeros, independently with
probability $3^{-2g}$. Each incoming carry is below A, so a
zero guard resets it. Fix all digits outside the good cores.
The phase now factors over those cores, including the
outgoing carry digits in their right guards. The four displayed
inputs fit and one pair has phases separated by $2\pi/3$ in
absolute circular distance. Thus each good core costs a factor
at most $1-3^{-(r+2)}$ by the triangle inequality. Averaging
the number of good blocks proves (2). [Finite checks](check_masks.py)
test the exact vector equality and the Fourier averaging below.

## 2. Ordinary orbit observations have small digit coefficients

Use a fixed component indicator, or, in a fixed periodic component,
its indicator refined by eventual phase and optionally by entry to
the cycle by an integer date k depending arbitrarily on D. Here
phase means the point at date zero obtained by continuing the
periodic tail backwards along the cycle. Call this function f,
write $\bar f=X^{-1}\sum_{x\le X} f(x)$ over positive integers,
and let $p$ be the period, or 1 for an unrefined component.
We prove
$$
        \max_{b\ne0,\ \mathrm{supp}(b)\subset[0,D)}
        \left|\mathbb E_{0\le z<X} f(1+z)\chi_b(z)\right|
                        \longrightarrow0.                          \tag{3}
$$

Here are the ordinary input facts used. All averages below are on
fixed bounded multiples of $[0,X]$.

1. Fixed integer translations change f on $o(X)$ arguments.
   Use the fixed-gap merger bound in [PR 238][T], taking a date
   tending to infinity but $o(\log X)$, hence the binary residue
   count applies on the interval. For the entry condition take
   this date below k when $k\to\infty$. For bounded k the test
   of early entry is supported on a bounded set. These two cases
   suffice by subsequences.
2. $f(2^p x)=f(x)$ and $f(3x)=f(x)$ outside $o(X)$ exceptions.
   The first relation follows from $T^p(2^p x)=x$, with a possible
   change in entry time of at most p. The fraction entering in
   any p consecutive dates tends uniformly to zero by the
   per-atom profile [MEET (2)][M] summed over that fixed cycle.
   For the second use $T(2x+1)=3x+2$ and $T(2x)=x$, keeping the
   same one-step delay on both sides. For the entry-by-k test
   with $k\ge1$ this equivalence uses entry by $k-1$ on the
   images and a common phase adjustment. Use item 1 at $2x+1,2x$
   and at $3x+2,3x$ (or at their corresponding tests).
3. At each fixed $s>0$ the mean on $[1,sX]$ is $\bar f+o(1)$.
   For components use [MEET][M]. For the entry test with phase,
   entry by k and phase a specifies precisely one atom of $T^k x$
   on the cycle. Apply its profile, since changing X to $sX$
   changes the CDF by $o(1)$ uniformly in k. Without the entry
   limit take $k\to\infty$ in that same estimate.

Let $F(t)=f(1+\lfloor t\rfloor)-\bar f$. For every fixed
$\lambda=2^{pi}/3^j$ with nonnegative integer i,j, we have
$$
   X^{-1}\int_0^{BX}|F(\lambda t)-F(t)|\,dt=o(1)                 \tag{4}
$$
for any fixed B. Items 1 and 2 give this for integer generators
by separating the bounded roundoff errors, and substitution gives
inverses and finite compositions. All exceptional sets remain
negligible under fixed dilation. Irrationality of $\log_3 2$
gives arbitrarily many such ratios in $[1,1+\epsilon]$ with
distinct i.

Set $I=X^{-1}\int_0^X F(t)\chi_b(\lfloor t\rfloor)\,dt$.
By substitution and (4) it changes by $O(\epsilon)+o(1)$
upon replacing only the character argument by $\lfloor\lambda t\rfloor$.
Take J such replacements and average. For any two with increasing i,
change variable to $y=\lambda_{\rm first}t$ and trim to $[0,X]$
at cost $O(\epsilon)$. Their character arguments are now
$\lfloor y\rfloor$ and $\lfloor A y/3^l\rfloor$ with
$A=2^{p(i_2-i_1)}$, $l=j_2-j_1\ge0$ (take $\epsilon<1/2$).
Conditional on the fractional part of y, the second character
reads $A\lfloor y\rfloor+c$ with its mask shifted up l places.
Equation (2) applies. Thus when the number of nonzero trits in b
tends to infinity, Cauchy–Schwarz gives
$\limsup |I|\le O(\epsilon)+O((1/J+O(\epsilon))^{1/2})$.
Take J arbitrarily large and $\epsilon$ arbitrarily small, always
fixed before letting D grow.


For boundedly many active trits, approximate each factor as a
function of $\lfloor t\rfloor/3^{j+1}\bmod 1$ by a trigonometric
polynomial of bounded complexity at fixed mean error. In detail,
on the grid of size $3^{j+1}$ take the discrete Fourier series of
the three-step function. Its coefficient at centered frequency
$k\ne0$ is $O(1/|k|)$ by differencing once. The product is
approximable uniformly in the positions in $L^1$ by bounded degree
in each variable. For instance use Fejér weights
$(1-|k|/H)_+$ for grid sizes above $2H$, giving uniform boundedness
and squared error $O(1/H)$ by Parseval. On smaller grids take the
exact series. Each grid is sampled uniformly, so telescope the
product.

It remains to test $F(t)$ against $e(\theta\lfloor t\rfloor)$
for varying $\theta\in[-1/2,1/2]$. When $\theta$ stays away from
zero use translation by one and item 1. When $\theta\to0$ remove
the floor at negligible cost. For $X|\theta|$ bounded use item 3
and step approximation on $[0,1]$. When $X|\theta|\to\infty$,
repeat the J dilations in (4). The off-diagonal integrals tend
to zero directly since the frequency differences on the rescaled
interval are $X\theta(\lambda_i-\lambda_j)$. This proves (3),
as nonzero characters annihilate the constant. The proof also
works for first-entry colours below any fixed cutoff for which
the prefix means exist and the fixed-gap merger applies before
entry except on a set of density zero.

## 3. The pair and the line

First take F unrestricted and h uniform including zero. For labels
f and g on the address vectors defined by the preceding tests,
finite Fourier inversion gives
$$
 \mathbb E_h|\mathbb E_z f(z)g(z+h)-\bar f\bar g|^2
 =\sum_{\xi\ne0}|\widehat f(-\xi)|^2|\widehat g(\xi)|^2=o(1)    \tag{5}
$$
by (3) and Parseval. Here f on vectors denotes f at the ordinary
address, and similarly for g. This works even with g arbitrary
bounded by one. Changing indices to any distinct pair permutes h
and translates z conditionally.

For three distinct indices $i,j,k$, put $z'=z+ih$, $w=z+jh$.
Then $z',w$ are independent uniform, and the last input is
$\alpha z'+(1-\alpha)w$ for a scalar $\alpha\ne0,1$ in
$\mathbb F_q$. In the Fourier expansion of the third test,
the zero term gives the product of the means. Each of the other
two frequencies is an invertible linear image of the third on
the dual group. Hence the error is bounded by the maximum
nonconstant coefficient of the third test times the two other
$L^2$ norms. This gives $o(1)$ *after averaging*.

To transfer to twins take the burn-in K of [Twins (6)](Twins.md).
Its TV estimate holds jointly for all q points of the line with
a constant depending on q. Here is the only extra detail needed.
In [the digital sieve][S] use $Z=F+i h$ in place of F,
conditioning on the low coefficients of Z. For the two prime
constraints the forbidden classes modulo P are now $i h,(i-1)h$.
Their number is unchanged, and equation (2) of that note is
uniform in the class. Its upper sieve therefore works verbatim
for the address of Z with these prime constraints. Apply the
counted merger replacement at each of the q points, then use
the same high-part TV bound since the high parts are all
determined by one high part and h. This proves the extension of
(6). The missing shift h zero under the unweighted law costs at
most $q^{-n}$. All fixed phase and component tests are readable
from date K. Entry tests at dates at least K are also readable.

By [MEET][M] component masses sum to one and the refined phase
laws have the stated limits. Therefore finite truncation proves
TV convergence of the refined component law in both assertions.
For example the expected mass outside a fixed finite list of
components in either coordinate is bounded by the sum of their
two marginal tails. This includes the escaping components with
no phase subdivision.

## 4. Agreement at a prescribed date

For any chosen observation times $t_i=t+u_i\ge K$ the event of
having the **same periodic value** is obtained from the entry
and phase tests by adding $t_i$ to the phase of each coordinate.
On any fixed finite list of cycles, (5) for pairs and the
three-term estimate for triples show that its probability has
the independent value up to $o(1)$, in mean absolute error over
h for the pair and after averaging h for the triple. In detail,
[MEET (2)][M] gives marginal mass
$d_C\Phi((t_i-t_*)/s_*)/p_C+o(1)$ for each point of C.
The omitted cycle tails are arbitrarily small by the previous
paragraph.

Agreement at a nonperiodic point costs $o(1)$. This is a
nonnegative error, so one may average over h first even for
the pair assertion. After TV comparison the first two observed
starts are independent up to exclusion of one shift. The largest
nonperiodic atom of either marginal is $o(1)$ by [MEET (2)][M].
Agreement of three implies agreement of two. If some $t_i<K$,
increase the common t by K. Agreement persists and the new
shortest time is below $2K=o(L)$, hence this upper bound tends
to zero. No early-entry test on the twins is needed.

Lastly the estimates hold for every sequence of times and prescribed
delays. For fixed sequences of delays, partition the range of the
deterministic CDF into intervals of width $\epsilon$. Check the
first and preceding integer at each level crossed, together with
zero and the limit at infinity (the latter follows by taking a
sufficiently late finite time for each n since all samples are
finite). Monotonicity bounds the supremum error by the sum of
these finitely many errors plus $2\epsilon$. This gives (1) and
the triple assertion.

**Boundary.** The result locates the unknown factor $D_2$ in a
conditional finite experiment for almost all full shifts, and
$D_3$ in a line experiment. A proof that $D_2=1/2$ or $D_3=1/4$
would imply convergence by the strict component positivity in
[M]. Neither equality follows from digit cancellation. The
exceptional shifts may contain every short shift in [T], for
which the outcome is in fact very different.

[M]: https://github.com/GettysburgResearch/collatz/blob/3cfd6f70ca3fca9dabe8a03cc2531ab3f263314e/research/delayed-parity-20261212/trace/MEET.md
[T]: https://github.com/GettysburgResearch/collatz/blob/1e8719650267d2585064d650bf0eb35f457a9d84/research/dual-trace-20261213/twins/README.md
[S]: https://github.com/GettysburgResearch/collatz/blob/1e8719650267d2585064d650bf0eb35f457a9d84/research/dual-trace-20261213/twins/SIEVE.md
