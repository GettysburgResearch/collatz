# A transfer test needing only large intervals and a short initial binary test

**PROPOSED written theorem.** This removes both the short
interval upper bound and the thickening step of
[TRANSFER](TRANSFER.md). Two applications are
[all products in specified boxes](ALL_PRODUCTS.md) and
[sampling powers of a single prime](POLYNOMIALS.md).
Use the positive shortcut map $T(2v)=v,\ T(2v+1)=3v+2$.
A mark f is bounded, has natural mean $d(f)$ and satisfies
$f(Tv)=f(v)$ for v above a fixed bound. For component
indicators use the density inputs of
[APPLICATIONS](../slopes/APPLICATIONS.md).

The proof uses the prospective grade construction of
[CURVES](../slopes/CURVES.md), its signed odd-row input
[PAIR_KERNEL](../slopes/PAIR_KERNEL.md) and the
[PRIME_GRIDS](../slopes/PRIME_GRIDS.md) correction. We
specify the changes because sparse polynomial images have
no suitable upper bound on short intervals in their range.

## 1. Statement

Take a fixed compact interval I of positive length in
$(0,\infty)$, integer parameter $v\in XI$, $X\to\infty$,
$L=\log X$, $\nu=\log2-\tfrac12\log3$. Fix a finite
nonempty set $\mathcal D$ of positive integers. For each
$D\in\mathcal D$ fix an integer polynomial $P_D$ of degree D.
Use finitely many arms of each degree,
$$
          x_{D,i}(v)=a_{D,i}P_D(v)+b_{D,i,X}\asymp X^D,            \tag{1}
$$
with fixed nonzero signed integer multipliers, integer
translations, positive values and uniform comparisons
on the whole real interval. Require
$a_{D,i}/a_{D,j}\notin2^{\mathbb Z}3^{\mathbb Z}$ for
$i\ne j$ in the **same** degree. In particular one
may take one arbitrary polynomial per degree with
positive leading coefficient.

Let w be nonnegative on the integers, supported on $XI$.
We need the following three hypotheses.

1. For some $\kappa_0>0$, on all intervals J of length
   $\ge X^{1-\kappa_0}$ one has $\sum_{v\in J}w(v)\ll|J|$.
2. For some $c_0>0$, $m=\lfloor c_0 L\rfloor$, any
   union of $o(2^m)$ classes modulo $2^m$ has w-mass
   $o(X)$. The classes may vary with X.
3. Take a fixed $A\ge4$. For every sufficiently small
   fixed $\kappa>0$ and each fixed $\epsilon>0$,
   with $H=X^{1-\kappa+o(1)}$, on every interval J
   of length at most H, for some $b>0$ one has
   $$
    \left|\sum_{v\in J}w(v)e\left(\sum_{D}\beta_D P_D(v)\right)\right|
             \ll H X^{-b}
     \quad\left(\max_D|\beta_D|\le X^{-\epsilon},\
             \max_D X^D|\beta_D|\ge X^{A\kappa}\right).           \tag{2}
   $$
   Here $e(t)=\exp(2\pi i t)$. Require uniformity when
   all $P_D(v)$ are replaced by $P_D(v+u)$ for any
   integer $|u|\le X$. For degree one this changes
   only a constant phase. We use the same estimate
   for the indicator of $XI$, elementary for $D=1$
   alone and given in [POLYNOMIALS](POLYNOMIALS.md)
   in general.

Then for fixed marks $f_{D,i}$ on these arms,
$$
   \boxed{\displaystyle
    \sum_v w(v)\left(\prod_{D,i} f_{D,i}(x_{D,i}(v))
                         -\prod_{D,i}d(f_{D,i})\right)=o(X).}     \tag{3}
$$
The weights need not be bounded, even after any smoothing
on a small fixed power scale. In the single degree-one
case with $P_1(v)=v$, hypothesis 2 can also be verified
by the dyadic squared mass test of
[PRODUCTS §2](PRODUCTS.md#2-a-transfer-test-using-a-mean-square).

In proving (3) we may work on a subsequence with
$\sum w\gg X$. Any subsequence on which $\sum w=o(X)$
is automatic. We first study trajectories under the raw
weight w normalized to probability.

## 2. Obtaining the marginal path inputs from a grid

For a fixed arm $x=x_{D,i}$ and each $t_*<D/\nu$,
the following hold under the raw law. Put
$n_s=\lfloor sL\rfloor$ and let $Q_j(x)$ count odd
departures in the first j steps.

* The linearly interpolated centered path
  $Z(s)=(Q_{n_s}(x)-n_s/2)/\sqrt L$ is tight on
  $[0,t_*]$.
* With probability tending to one, up to $n_{t_*}$
  the residuals
  $T^j x-3^{Q_j(x)}2^{-j}x$ are bounded by $L^C$
  for some fixed C.
* On each sufficiently short piece $[s,t]\subset
  (0,t_*]$, simultaneously for
  $|g-n_s/2|\le K\sqrt L$, $|c|\le L^B$ with g,c
  integers, the prospective starts
  $$
               y_{g,c}=\lfloor3^g2^{-n_s}x\rfloor+c                \tag{4}
  $$
  obey the order and residual comparisons of
  [PR230, FLOW (6)–(7)](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md).
  One may require those comparisons at all intermediate
  dates, as in [PR230, JOINT §3, Control between observations](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/JOINT.md).
  The allowed positive duration can be chosen uniformly
  on any fixed compact set of such dates. Here K,B
  and the positive macroscopic grade separation in
  the order comparison are arbitrary fixed constants.

We justify all three claims. First, hypothesis 2 holds also
for the image x. For its fixed derivative polynomial
$a_{D,i}P_D'$ the fraction of classes where the valuation
at two exceeds R tends to zero as $R\to\infty$. Indeed
the nested Haar events on $\mathbb Z_2$ decrease to the
zero set of a nonzero polynomial, which is finite. On
the rest, a given image class modulo $2^m$ has at most
$2^{2R+1}$ inverse classes for $m>2R+1$. In each class
modulo $2^{R+1}$ the valuation of the difference of
two image values equals the valuation of the input
difference plus that of the derivative, by expansion.
This proves the inverse bound. Taking R fixed first
gives a preimage proportion tending to zero for any
$o(2^m)$ image classes, on then sending R to infinity.
Apply hypothesis 2 to these preimages.

Thus any fair-prefix events on the first m parity bits
of x with probability tending to zero have probability
tending to zero here. The parity bijection identifies
each such collection with a union of the corresponding
number of classes. This yields tightness on an initial
piece of fixed positive length less than $c_0$, by
fair-walk tightness, and polynomial residuals there by
the square-root moment calculation in FLOW §3. This use
of absolute continuity for vanishing events also gives
the needed iterated small-probability estimates. Otherwise
a diagonal sequence of fair probabilities tending to
zero would contradict hypothesis 2.

Next take s bounded away from zero and $t\le t_*$.
Let $g_0$ be the least tested grade and put
$$
       3^{g_0}2^{-n_s}x=w_0+\theta,\quad w_0\in\mathbb Z,\quad
       0\le\theta<1,\qquad h=n_t-n_s.
$$
For $t-s$ sufficiently small, the pair
$$
            w_0\bmod 2^h,\qquad \lfloor3^E\theta\rfloor            \tag{5}
$$
is within $o(1)$ in total variation of uniform on its
range, for each $E=o(L)$, in particular for the full
grade spread in (4).

Indeed the nonzero Fourier tests on the real argument
divided by $2^h$ up to order $2^h X^\xi$ have frequency
$\beta_D=a_{D,i} k 3^{g_0}2^{-n_t}$ on $P_D$, with
$1\le|k|\le2^h X^\xi$. For s on the indicated compact set,
choosing the maximum duration and $\xi$ small gives
$$
     |\beta_D|\le X^{-\epsilon},\qquad
     X^D|\beta_D|\ge X^{(D-\nu t_*)/2}
$$
for a fixed $\epsilon>0$. Choose a sufficiently small
auxiliary $\kappa$ in (2), and cover $XI$ by
$O(X/H)$ intervals to obtain a power saving on each
test under the raw law. Reduce the duration and $\xi$
further so that the number of tests fits the saving.
The Fejér smoothing of [CURVES §2](../slopes/CURVES.md)
gives (5). This is an **unconditional** calculation,
also available past the later cell horizon.

Under the uniform pair the projected family has exactly
the form
$$
          3^{g-g_0}w_0+\lfloor3^{g-g_0}\theta_0\rfloor+c,\qquad
             \theta_0=3^{-E}\lfloor3^E\theta\rfloor .
$$
Its first h steps in parity and effective grades can
be read from (5). In FLOW §3 both endpoints of the
phase interval are tested for the residual comparison,
with the actual arms fixed. The unknown higher binary
bits cancel in the residual. Thus both comparisons,
including the simultaneous order statement at intermediate
dates from JOINT §3, follow directly under (5). In
particular they need no upper bound on single input atoms.
The signed multiplier was already included in the
frequency test, leaving the positive powers of three
in this one-arm calculation.

For clarity, the first two claims now follow without an
initial assumption of tightness near $t_*$. Start in the
initial piece above and use a fixed finite short partition
of the remaining compact interval. At a cut, if the actual
entering grade is tight and the residual polynomial, its
state belongs to (4) with high probability for K sufficiently
large. Use prospective paths with deterministic entering
grades just outside $[-K,K]$ on the centered scale.
At every date of the piece the actual centered path is
between them up to $o(1)$ with high probability by the
order comparison. The brackets have tight maxima by the
fair marginal of (5). The simultaneous residual bound
also propagates with a new fixed exponent. This proves
boundedness in probability of the supremum over the
whole fixed partition and the residual claim, by a
finite induction. One can choose the residual exponent
independently of the grade window K, as in the polynomial
union in FLOW (6).

To get the modulus of continuity, on a finer fixed
partition of mesh $\delta$ take deterministic brackets
from a mesh of width $\epsilon'/10$ in the bounded
grade range, separated from each possible entering grade
by between one and three mesh widths. The simultaneous
order and residual bounds apply. On each deterministic
bracket the probability of centered movement more than
$\epsilon'/2$ is $O(\exp(-c(\epsilon')^2/\delta))+o(1)$
by (5) and maximal Hoeffding. The union over
$O_{K,\epsilon'}(1/\delta)$ brackets and pieces tends
to zero on taking X large and then $\delta$ small.
The initial segment is already tight. This proves the
claims. This argument is JOINT's control between
observations with the bound on the supremum obtained
by the finite induction first.

## 3. The cell correction under coarse upper bounds

Choose $\kappa_j=\kappa_* (A+4)^{-j}$ with $\kappa_*>0$
sufficiently small. Write $\kappa=\kappa_j$ temporarily.
Use nested dyadic partitions with lengths
$$
     H=2^{\lfloor((1-\kappa)L-\sqrt L)/\log2\rfloor},\qquad
     F=2^{\lfloor(1-(A+2)\kappa)L/\log2\rfloor}.
$$
Denote their averages by $E_H,E_F$. Let S average
the first $B=\lfloor X^{1-(A+1)\kappa}\rfloor$
nonnegative translates. Take $\kappa_*$ small enough
that all these scales exceed $X^{1-\kappa_0}$.
Use counting norms divided by X in this section.

By hypothesis 1 the earliest, finest projection
$E_{F_1}w$ is bounded and has bounded normalized
squared norm. Every projection here is a projection
of that one, so the orthogonality in
[PRIME_GRIDS §3](../slopes/PRIME_GRIDS.md#3-using-many-possible-scales-only-to-pick-one)
still gives
$$
         \sum_{j=1}^J\|E_{F_j}w-E_{H_j}w\|_2^2\ll1
$$
for each fixed J and all sufficiently large X.
No squared norm of w itself is used. On a subsequence
all these individual norms converge. Incomplete blocks
give $S(w-E_Fw)=O(F/B)$ by positivity and the upper
bound on complete F-blocks. Also
$\|S E_H w-E_H w\|_1\ll B/H$ by the uniform H-block
bound. Hence on this subsequence
$$
              \lim_{j\to\infty}\limsup_X
                       \|Sw-E_Hw\|_1=0.                            \tag{6}
$$
On complete H-cells contained in $XI$ put
$$
               w^\circ=C_0+w-Sw+E_Hw,\qquad w^0=1.
$$
A fixed $C_0$ gives $1\le w^\circ\le C+w$ pointwise
because $Sw,E_Hw$ are bounded. The mass of each H-cell
under either density is comparable to H. The removed
end cells cost $O(H)$ by hypothesis 1. Both normalized
laws inherit the unconditional order, residual and path
inputs in §2, by domination by a constant times the
sum of the raw and ordinary input laws. For the ordinary
law §2 uses the unweighted (2).

## 4. Joint prospective grids on different degree scales

For each degree put $t_{0,D}=(D-\kappa)/\nu$.
Fix compact time sets $K_D\subset(0,t_{0,D})$,
using only the nonempty sets. Take finitely many
intervals $[s,t]\subset K_D$ strictly separated
**within each D**, of sufficiently small total duration.
For each such interval choose $q=n_s/2+O(\sqrt L)$
integral and $E=o(L)$ a nonnegative integer. The
joint array consists of
$$
  \left(\lfloor Z\rfloor\bmod 2^h,\ \lfloor 3^E\{Z\}\rfloor\right),
       \qquad Z=3^q 2^{-n_s} P_D(v),\qquad h=n_t-n_s .             \tag{7}
$$
Under either normalized law of §3, conditional on the
H-cell, its total variation distance to the uniform
product law tends to zero **in mean over cells**.

To verify this, test each $Z/2^h$ with integer
frequencies $|u|\le 2^h X^\xi$. The joint phase is
$\phi(v)=\sum_D\beta_D P_D(v)$ where
$\beta_D=\sum u3^q2^{-n_t}$ within degree D. On every
active degree (some nonzero u), [CURVES (4)](../slopes/CURVES.md)
gives
$$
   X^{-D+\kappa+\rho_D/2}\le|\beta_D|\le X^{-\nu\min K_D/2},
         \qquad \rho_D=D-\kappa-\nu\max K_D>0.                    \tag{8}
$$
Apply it at scale $X^D$ with times divided by D,
parameter $\kappa/D$ and scalar column and denominator
one. Decrease the total duration and then $\xi$ for
the given finite list as there, including the gap
restrictions. This step uses the Subspace Theorem
input in CURVES within each degree. It imposes no
separation between intervals in different degrees.

Set $M=\max_D X^D|\beta_D|$. If $M\ge X^{A\kappa}$
use (2) on w and 1, and its translation uniformity on
each shifted cell for $Sw$. The $E_Hw$ term is
constant throughout the cell.

For $M<X^{A\kappa}$ the difference $w-Sw$ has normalized
cell sum
$$
            O(M B/X+B/H)=O(X^{-\kappa}+B/H).
$$
Indeed $|\phi'|\ll M/X$ also on the shift margin and
the endpoint strips of length B have mass $O(B)$.
For the constant-density terms in this range write
$\psi(u)=\phi(Xu)/M$ on I. Its nonconstant coefficients
are bounded above, and some is bounded below in
magnitude, uniformly. In fact the columns
$X^{-D}P_D(Xu)$ tend to distinct nonzero multiples of
$u^D$. Let $\delta=X^{-\zeta}$ for sufficiently small
fixed $\zeta>0$. The set $|\psi'|<2\delta$ has length
$O(\delta^{1/\max\mathcal D})$, for example by
polynomial interpolation on separated points of that
set, as in CURVES §2. Since $H/X=o(\delta)$ if
$\zeta<\kappa$, all cells meeting $|\psi'|<\delta$
have total relative length within that bound. Each
such cell has probability $O(H/X)$ and the normalized
Fourier sum there is at most one. On other cells
$|\phi'|\ge M\delta/X$, $|\phi'|\ll X^{-1+A\kappa}$
and there are boundedly many monotonicity intervals.
The elementary first derivative estimate gives a
normalized bound $O(X/(H M\delta))$, with a power
saving by (8) for $\zeta<\min\rho_D/4$.

These bounds save a power in mean whose exponent can
be fixed independently of the number of intervals for
the given compact sets. Shrink the total duration and
$\xi$ so all tested tuples together fit the saving.
As in CURVES §2 convolve with the product Fejér kernels
and couple by the partitions of (7), costing $o(1)$
in mean. This proves the grid assertion.

## 5. The grade limit and landing

We specify how to use this array. In each degree,
at a single positive date apply CURVES §3 to (7)
with the prospective rows $3^e a_{D,i}$, e the
prospective grade minus the chosen baseline grade.
Use a common E covering the grade spread and fixed
multipliers with a diverging margin. The translations
in (1) enter the floors as deterministic phases.
The signed comparison in [TRANSFER §2](TRANSFER.md)
applies, including the removal of $v_2(a_{D,i})$
low bits. In particular the vector of increments for
one deterministic entering grade per arm has the
independent normal limit, and the maps of multiple
evaluations are independent across the tested pieces
in the limit. By (7) this last independence also
holds between pieces in **different degrees**, even
for overlapping ranges of time.

The passage from short total duration to all fixed
partitions is CURVES §4 with one time axis per degree.
Here are the precise inputs. For each fixed choice of
compact sets, (7) and the single-arm order and carry
comparisons of §2 hold in mean over cells. Thus one
may select good sequences of cells for the countable
collection of rational tests as there. On each axis
take the vector of maps at its cuts. Normal marginals,
order and the rational brackets give the same right
limits, inward deletions and composition identities.
Each piece has independent subdivisions in the limit
from short total duration. For the product-space
degree argument treat the finite list of pieces from
all axes as one list. In expanding the truncated tests
and their squared products, each term uses total
duration $O(M_0^{-1/4})$ for $M_0$ subdivisions per
piece. These intervals need only be separated within
their axes after inward deletions, as in (7).
Thus [FLOW §1](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md)
gives independence of the piece maps on the full list.
The same orthogonal expansion applies to a vector of
arms, bounding the resampling change by the sum of
the individual expected changes. With the outward
mesh brackets of CURVES §4 one puts back a short
initial time on each axis using tightness at zero.
To pass from $t_{*,D}<t_{0,D}$ to $t_{0,D}$ use
unconditional path tightness from §2, which holds
up to slightly *later* fixed dates still below $D/\nu$.
This yields, conditionally on H-cells in mean bounded
Lipschitz distance, independent centered normal limits
of variance $t_{0,D}/4$ for the $Z(t_{0,D})$ of
each arm. The same holds for each fixed grid of bins
with null limiting boundaries.

Put $n=\lfloor\kappa L/\log2\rfloor$. For each arm
use the first date when the linear part
$3^{Q_j}2^{-j}x$ falls below $2^n$. The formula of
CURVES §5 now has
$$
          q_{*,D}=\frac{D L-n\log2}{2\nu},\qquad
          (q-q_{*,D})/\sqrt L
             =(\log2/\nu) Z(t_{0,D})+o_{\Pr}(1) ,
$$
where q is the actual landing grade. Indeed
$\log x=D L+O(1)$, and the same tightness and
polynomial residual bounds apply. Until this landing
all states stay above the mark cutoff for X large
on the event of arrival. The last linear step is
a halving. The prospective landing values for each
grade are $2^{n-1+\{\log_2 x+q\log_2 3\}}$.

There are two uses of population domination in the
landing proof. Both work with H-cell mass alone.

1. For an H-cell and a bin of normalized grades of
   width $\eta$ in a fixed bounded window, call the
   **whole cell** bad if the mark varies among any
   integers within $2L^C$ of any prospective landing
   value on that cell and bin. Under uniform v the
   bad-cell probability is $O(\eta/\sqrt\kappa)+o(1)$.
   Indeed carry out CURVES §5 with
   $z=\lfloor3^{q_0}2^{-t_{\max}} x(v)\rfloor$,
   using the bin minimum grade and the maximum
   crossing date. The variation across the cell
   after this scaling is $O(2^n H/X)=o(1)$, and
   $|x'(v)|\asymp X^{D-1}$. For each of the boundedly
   many candidate maximum dates the distribution of z
   is dominated by a uniform interval at scale
   $3^{q_0}2^{-t_{\max}}X^D=2^{n-O(\eta\sqrt L+1)}$.
   All candidates from the entire cell can therefore
   be placed, for **each** v in it, in the same
   mixed family with exponents and log offsets
   $O(\eta\sqrt L+\log L+1)$ as in CURVES. Its joining
   bound gives the stated probability. The corrected
   and unweighted laws also give this bound because
   the event is a union of H-cells. Conditional normal
   comparison multiplies each bad-cell cost by its
   bin probability before summing, up to $o(1)$ for
   a fixed grid.
2. Replacing the binned grades by independent rounded
   Gaussians as there leaves for each arm the profile
   $$
       \sum_q p_{D,L}(q)\,
       f\!\left(\left\lfloor 2^{n-1+
                   \{\log_2 x(v)+q\log_2 3\}}\right\rfloor\right)
                           -d(f),
   $$
   with grade variance before rounding
   $L(\log2/\nu)^2 t_{0,D}/4$ and mean $q_{*,D}$.
   Under uniform real parameter its mean square tends
   to zero in the iterated limit X large then
   $\kappa\downarrow0$ by the [PR230 spectral consequence](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/SPECTRUM.md)
   used in CURVES. The derivative of $\log_2 x(v)$
   has magnitude comparable to $1/X$ with boundedly
   many wraps. The squared profile has total variation
   $O(2^n)$ on the parameter interval by convex
   averaging of the rotated step functions and
   boundedness. Passing to the supremum of this
   squared error per H-cell costs $O(2^n H/X)=o(1)$
   in ordinary mean. The cell mass bound therefore
   gives the same vanishing conclusion under both
   laws.

Consequently both $w^\circ$ and $w^0$ give (3) on
the retained cells in the iterated limit X large,
then $j\to\infty$. The bin argument takes the limit
in X with a fixed grid first, then sends its width
to zero and the window to infinity for each j.
Subtract the constant background, use (6), and
restore the omitted end cells. The resulting raw
expression no longer depends on j. The subsequence
argument proves (3).
