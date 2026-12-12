# Even a different bracket polynomial at each start misses the clock

**PROPOSED written theorem.** Let a bracket polynomial in h be a finite
expression built from h and real constants by addition, multiplication,
subtraction and taking the fractional part. This includes the floor
function. Complexity here means the number of nodes of the expression
tree. Coefficients may be arbitrarily large.

Use the notation of [the clock estimate](CLOCK.md), including either
choice of D and $M,H\ge S^\eta$. Fix any complexity bound R. At each
start i choose **a separate bracket polynomial** $P_i(h)$ of complexity
at most R. Also choose an arbitrary common list $f_h$. For some
$\epsilon=\epsilon(\eta,R)>0$, uniformly over all such choices,
$$
 \frac1{MH}\#\{(i,h): x_{i+h}\le S^{1+\epsilon},\quad
       |D_{i,h}-P_i(h)-f_h|\le S^\epsilon\}\ll_{\eta,R} S^{-\epsilon}.
                                                                    \tag{1}
$$
Here and below the floor condition $x_j\ge S$ on the entire segment
is essential. In particular on one path of length $N\ge S^\eta$ the
fraction of near-floor dates t with $|D_{0,t}-P(t)|\le S^\epsilon$
is power-small, for any such P. Use $P_i(h)=P(i+h)-D_{0,i}$ and
the rectangle argument for (2) of CLOCK. One can use a union of
$S^{\epsilon/2}$ candidate polynomials in each row and still have
a power saving, by the union bound.

This includes for example polynomials in time, the fractional angle
$\{t\log_2 3+\theta\}$, and further iterated floors with any fixed
number of operations. It yields a necessary condition on a sequence of
primitive cycles with a positive proportion of sites near the minimum.
Their accumulated reciprocal sums must evade even this class of fits.
It supplies no upper bound on the complexity of an actual cycle.

## Monochromatic cubes

For each fixed R there are integers p and C, depending only on R,
such that the offsets in each row can be colored with at most C
colors as follows. On every monochromatic additive cube
$$
 h_I=h+\sum_{j\in I}v_j,\qquad I\subseteq\{1,\dots,D_0\},
$$
the values $P_i(h_I)$ are a polynomial of degree at most p in the
Boolean coordinates, for every dimension $D_0$.
For a function U of I denote its multilinear coefficient by
$$
 [U]_J=\sum_{I\subseteq J}(-1)^{|J|-|I|}U_I .
$$
Indeed $U_I=\sum_{J\subseteq I}[U]_J$ by cancellation. A function is
of degree at most p if the coefficients above degree p vanish.

For h and constants the claim holds without coloring. Refine colors
on sums and products and add degree bounds on products. For
$\{U\}$ where U has degree bound p, additionally color by the
interval of length $2^{-p-2}$ containing $\{U\}$ in the unit
interval. Every mixed difference of order $p+1$ in a monochromatic
cube, on any face, is an integer since the corresponding difference
of U vanishes. Its absolute value is below one by the color
restriction, since subtracting the interval's left endpoint does
not change the difference. Hence it vanishes. All higher differences
also vanish by iterating differences. This proves the claim by
structural induction, including nested fractional parts.

As in CLOCK, first take $H=\lfloor S^\nu\rfloor$ with
$0<\nu<\min(\eta/2,1/100)$. The final reduction by grouping longer
intervals only replaces h by $h+g$ and subtracts a row constant.
It preserves a fixed complexity bound.

## Choosing the directions

Let $d_0>0$ give discrepancy $O(S^{-d_0})$ for the H offset angles
$\{h\alpha\}$, $\alpha=\log_2 3$. Choose a sufficiently large fixed
dimension $D_0$, write $K=2^{D_0}$ and put $r=\lfloor D_0/3\rfloor$.
Let $\mathcal J$ be the subsets of size at least r and $m=|\mathcal J|$.
Require
$$
 m>0.99 K,\qquad a=4\nu/D_0<d_0/4,\qquad a(r-p)>\nu .
$$
This is possible by binomial concentration and $4/3>1$.
Take $\Delta=S^{-a}$. Allow signed integer increments $|v|<H$ with
$\|v\alpha\|\le\Delta$, a set V of size $\asymp H\Delta$ by
discrepancy. Put $z_j=2^{\langle v_j\alpha\rangle}-1$ where the
angle in brackets is centered in $[-1/2,1/2)$. In particular
$|z_j|\ll\Delta$.

There is $c_0>0$ such that for all sufficiently small fixed $b>0$,
with $Q=2^{\lfloor b\log_2 S\rfloor}$, all but an $O(S^{-c_0})$
fraction of the direction vectors in $V^{D_0}$ satisfy
$$
 \left|\sum_{J\in\mathcal J} l_J \prod_{j\in J} z_j\right|
                   \ge S^{-1/3}                                   \tag{2}
$$
for every nonzero integer vector with $|l_J|\le Q$.

To check this, let $\lambda=S^{-2a}$. A coordinate $z_j$ for
independent uniform choices in V belongs to any interval of length
$2\lambda$ with probability $O((\lambda+S^{-d_0})/\Delta)=O(S^{-a})$,
by discrepancy and the bounded inverse derivative.
Choose an inclusion-maximal J with $l_J\ne0$ and condition on
coordinates outside J. The polynomial has leading coefficient
$l_J$ on the product of all $|J|$ remaining variables. Its absolute
value is at least $\lambda^{|J|}$ except with probability
$O(|J|S^{-a})$. Induct by writing it as $z_j A+B$ and applying the
previous assertion in one fewer variable to A before testing
$z_j$. Now $\lambda^{D_0}=S^{-8\nu}>S^{-1/3}$. Union bound over
the vectors, choosing $mb<a/2$, proves (2). All constants can
depend on the fixed dimension.

## Killing the row-dependent polynomial

Use the notation $u,y,Z,n,t,\mathcal R$ of CLOCK §1 with
$0<e<\min(b/10000,\nu)$. Again discard the last t offsets. Fix
a cube of offsets with directions satisfying (2). Average over
the M starts i. Except for a fraction $O(\Delta+S^{-a_0})$ by
angular discrepancy, the angle at $i+h$ is far enough from the
cut to accommodate all $D_0$ increments and the total perturbation
$O(H/S)$. Then with $r_I=\prod_{j\in I}(1+z_j)$,
$$
 Z_{i+h_I}=2^n y_{i+h} r_I\exp(L_I/(3S)),\qquad
                 L_I=C_{i,h_I}-C_{i,h}.
$$
Here $C_{i,h}$ is the logarithmic correction, even for the A
version of the theorem. Always $|L_I|\le H$.

Suppose all corners are hits at radius $S^e$ and height $S^{1+e}$,
and have one color in row i. Define the fixed array F by
$[F]_J=[(f_{h_I})_I]_J$ for $|J|>p$, with all lower coefficients
zero. Up to an error $O(S^e)$ at each corner one has
$$
                         L_I=F_I+U_I ,
$$
where U has degree at most p and all its coefficients are $O(H)$.
Indeed take the coefficients of L itself through degree p.
For higher degrees the row polynomial and the reference constant
disappear and the two correction choices differ on these intervals
by $O(H/S)$. In particular $F_I=O(H)$ whenever a simultaneous
monochromatic hit is possible. If not, there is nothing to count.

It would be incorrect simply to drop U after weighting by $r_I$.
For a monomial supported on B one has for $B\subseteq J$
$$
 [(r_I 1_{B\subseteq I})_I]_J
      =\prod_{j\in B}(1+z_j)\prod_{j\in J\setminus B}z_j ,
$$
and zero for $B\not\subseteq J$. Thus for $J\in\mathcal J$,
$|[rU]_J|\ll H\Delta^{r-p}=o(1)$. The identity and its unweighted
special case are checked by [Cube.lean](Cube.lean).

For $J\in\mathcal J$ Taylor expansion now gives
$$
  \left|[(Z_{i+h_I})_I]_J-y_{i+h}\Omega_J\right|\ll S^{2e},\qquad
  \Omega_J=2^n\left(\prod_{j\in J}z_j+\frac{[rF]_J}{3S}\right).
$$
The quadratic error is $O(S^e H^2/S)$. The frequencies depend
on the cube and common list but are fixed across rows. By (2)
and $QH/S=o(S^{-1/3})$, taking $b,e<a/4$, all nonzero test
vectors in (2) satisfy
$$
        S^{1/2}\le\left|Q^{-1}\sum l_J\Omega_J\right|
                         \le S^{1-a/2}.
$$
Estimate (1) of [ROTATION](ROTATION.md) bounds each normalized
Fourier coefficient over all starts by $O(S^{-c_2})$ with
$c_2>0$ independent of sufficiently small b and e.

For any prescribed vector of K residues modulo Q from
$\mathcal R$, the m integral combinations on the left have
specified residues. The product kernel argument of CLOCK §3
therefore bounds the proportion of simultaneous monochromatic hits
by
$$
 O(\Delta+S^{-a_0})+O\left(Q^{0.961 K+o(1)}
            ((S^{2e}/Q)^m+S^{-c_2})\right)\ll S^{-c_3}
$$
with $c_3>0$, taking $Kb<c_2/2$.
The argument uses the kernel only for an upper bound and never
assumes an equidistribution theorem conditional on a color.

## Enough cubes

In a row with hit fraction $\rho_i$ among all H offsets, take its
largest color class of hits, of size at least $H\rho_i/C$. For any
subset E of the H offsets, the number of ordered pairs from E
whose difference lies in V is at least $c\Delta |E|^2$. Partition
the angles into $\lceil1/\Delta\rceil$ equal intervals and use
Cauchy on the bin counts. For a fixed tuple of j directions let E
be the starts of cubes entirely in the chosen color class. Each of
these pairs supplies a cube with one more direction. Consequently,
if $N_j$ counts ordered j-cubes, including degenerate ones,
$$
             N_{j+1}\ge c\Delta N_j^2/|V|^j .
$$
Thus $N_{D_0}\gg H|V|^{D_0}\rho_i^K$. Sum over i and use convexity.
The upper bounds from (2) and the simultaneous hit test show that
the K-th power of the overall hit fraction is $O(S^{-c_0}+S^{-c_3})$.
Restore the discarded offsets, group longer intervals as before,
and decrease the final exponent to obtain (1).
