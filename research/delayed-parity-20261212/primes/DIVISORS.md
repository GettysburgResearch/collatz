# Independent Collatz labels on every nontrivial divisor

**PROPOSED written theorem.** Use the positive shortcut
map $T(2u)=u,\ T(2u+1)=3u+2$, its components under
intersection at possibly different dates, and their
ordinary probability distribution d as in
[APPLICATIONS](../slopes/APPLICATIONS.md). Use
[COARSE](COARSE.md), [POLYNOMIALS](POLYNOMIALS.md)
and their dependencies. We extend [ALL_PRODUCTS](ALL_PRODUCTS.md)
by retaining **all mixed exponents with the same support**.
For instance $p^2q$ and $pq^2$ are now included together.

Fix k and r. Draw $u_i$ independently from intervals
$[P_i,2P_i)$, uniformly among primes, with $P_i\to\infty$
and all $\log P_i$ comparable. The array
$$
  \boxed{\displaystyle
       \left(C\left(\prod_{i=1}^k u_i^{\alpha_i}\right)\right)_{
       \alpha\in\{0,1,\ldots,r\}^k\setminus\{\mathbf0\}}
                          \ \Longrightarrow\
                    d^{\otimes((r+1)^k-1)}}                       \tag{1}
$$
converges in total variation. Thus **every divisor above
one of $(u_1\cdots u_k)^r$** receives an independent label
in the limit, since the primes are distinct with probability
tending to one. Each $u_i$ can also separately be uniform
among all integers in its interval, retaining the indexed
assertion (1). One may replace the component indicators by
any fixed marks of COARSE. In particular any one nonempty
component contains all these nontrivial divisors for a
positive proportion of the prime tuples. The denominator
one would force the standard component if included.

## 1. Discrepancy with missing-coordinate factors

For a fixed set of $l\ge2$ coordinates, relabelled
$1,\ldots,l$, let $\mathcal A$ be a nonempty fixed
collection of exponent vectors on that set with
**all entries positive**. Write
$$
  x_\alpha(\mathbf u)=\prod_i u_i^{\alpha_i},\qquad
  X_\alpha=\prod_i P_i^{\alpha_i}.
$$
We prove, uniformly for arbitrary bounded functions
$|g_i|\le1$ each independent of coordinate i as
a function on the box, that
$$
 \mathbb E\left[
      \prod_i g_i(\mathbf u_{\ne i})
         \left(\prod_{\alpha\in\mathcal A} f_\alpha(x_\alpha)
                      -\prod_{\alpha\in\mathcal A}d(f_\alpha)
         \right)\right]=o(1).                                     \tag{2}
$$
Here $d(f_\alpha)$ is the fixed mark's ordinary mean.
As in ALL_PRODUCTS this implies (1). Take an
inclusion-maximal remaining support, fix everything
outside it and absorb every other remaining test into
some missing-coordinate factor. Replace all marks
on that support at once using (2) and iterate. For a
singleton support use POLYNOMIALS (1). Truncate the
component space by total mass one as there.

Split into real and imaginary, positive and negative
parts to assume $0\le g_i\le1$. Put
$$
 X=\min_i P_i,\qquad L=\log X,\qquad
 \mathcal V=\prod_i P_i,\qquad
 w(\mathbf v)=\mathcal V\Pr(\mathbf u=\mathbf v)
                        \prod_i g_i(\mathbf v_{\ne i}).
$$
Work on any sequence for which $\sum w\gg\mathcal V$,
the rest being handled by the boundedness of marks.
Extract limits $a_\alpha=\lim\log_X X_\alpha>0$.
We give the changes in COARSE for this box, since a
transfer on a **single product** would not capture
all of (2).

## 2. Three arithmetic inputs

1. Any axis-parallel subbox of side lengths
   $\ge P_i X^{-1/4}$ has w-mass bounded by a fixed
   multiple of its volume, by marginal counting or
   Brun–Titchmarsh and the prime number theorem. The
   weight may be taken zero outside the original box.
2. For $m=\lfloor(\log_2 X)/4\rfloor$, the vector of
   residues modulo $2^m$ has law dominated by a fixed
   multiple of the uniform product, again by counting
   or Brun–Titchmarsh. For every $\alpha$ its image
   under $x_\alpha$ assigns vanishing probability to
   any $o(2^m)$ residues. Indeed the fraction of
   vectors where the valuation at two of
   $\partial_1 x_\alpha$ exceeds R tends to zero
   as R grows, by the geometric tails of the input
   valuations. Fix the other coordinates and work
   outside this exceptional set. On each residue
   modulo $2^{R+1}$ in the first coordinate, the
   valuation of an output difference equals that of
   the input difference plus the derivative valuation.
   Thus as in COARSE §2 each output has at most
   $2^{2R+1}$ inverse first-coordinate classes there
   in total. First send X to infinity and then R to
   infinity. This proves the initial binary condition.
3. Write $D=\max_{\alpha\in\mathcal A}\sum_i\alpha_i$,
   $A=2D+5$ and take $\kappa>0$ sufficiently small.
   Set $H_i=P_i X^{-\kappa+o(1)}$. On boxes J with
   sides at most $H_i$, for integer $|b_i|\le P_i$,
   $e(t)=\exp(2\pi i t)$ and fixed $\epsilon>0$,
   $$
      \left|\sum_{\mathbf v\in J} w(\mathbf v)
          e\left(\sum_\alpha\beta_\alpha
                     x_\alpha(\mathbf v+\mathbf b)\right)\right|
             \ll X^{-c}\prod_i H_i                                  \tag{3}
   $$
   for some $c>0$, when
   $$
       \max_\alpha|\beta_\alpha|\le X^{-\epsilon},\qquad
       M=\max_\alpha X_\alpha|\beta_\alpha|\ge X^{A\kappa}.
   $$

To prove (3), suppose along a sequence the absolute
sum is at least $X^{-o(1)}\prod H_i$. We can intersect
with the original box. Every remaining side has
length $H_i X^{-o(1)}$ since $w\ll X^{o(1)}$. Absorb
each single-coordinate prime indicator into a factor
missing a different variable. Apply the l steps of
Cauchy–Schwarz used in ALL_PRODUCTS to this phase R.
On the product of the doubled coordinate intervals
the mean of
$$
    e\left(\sum_{\omega\in\{0,1\}^l}
           (-1)^{|\omega|} R(v_1^{\omega_1},\ldots,v_l^{\omega_l})
      \right)
$$
is at least $X^{-o(1)}$. Superscripts here choose
copies. Fix the copy-one variables retaining this
lower bound in absolute value for the average over
copy-zero variables. The coefficients at **all**
monomials involving every copy-zero variable are
exactly those of R. Apply [POLYNOMIALS (4)](POLYNOMIALS.md)
in the remaining variables. There is a common
$q=X^{o(1)}$ such that for every such coefficient
$c_\alpha$,
$$
                \|q c_\alpha\|\le
                       X^{\kappa D+o(1)} X_\alpha^{-1}.
$$
Translate by $-\mathbf b$. Each desired coefficient
$\beta_\alpha$ is an integer combination of coefficients
indexed by $\alpha'\ge\alpha$ coordinatewise with
multipliers $O(X_{\alpha'}/X_\alpha)$. No coefficient
with missing coordinates is needed. Thus the same
estimate holds for $\|q\beta_\alpha\|$, which equals
$|q\beta_\alpha|$ for large X. This contradicts the
lower bound on M. This argument also applies to the
unweighted box.

## 3. Conditional grids in several dimensions

Here are details of the comparison with COARSE §§2–4.
For each $\alpha$ use horizon $a_\alpha/\nu$, where
$\nu=\log2-\tfrac12\log3$, and dates $n_s=\lfloor sL\rfloor$.
The unconditional single-arm proof in COARSE §2 uses
only input 2 and an unconditional one-piece grid.
The latter follows from (3), on summing a cover
by boxes of the stated side lengths with an auxiliary
$\kappa$ small enough for the compact precritical
margin on that arm. The test frequencies on that
column are $k3^{g_0}2^{-n_t}$ as there and have
$X_\alpha$ times their absolute values at least a
fixed positive power of X. The power saving, then
the same Fejér smoothing, supplies its uniform binary
and fractional record. This gives unconditional
tightness, order and residual comparisons under the
raw law and ordinary box law.

Use the dyadic correction of COARSE §3 at
$\kappa_j=\kappa_*(A+4)^{-j}$ with H-box side lengths
$P_i X^{-\kappa}e^{-\sqrt L}$ rounded down to powers
of two. Use F-box sides $P_i X^{-(A+2)\kappa}$ with
the same rounding, and for S average the box of
nonnegative shifts with side lengths
$\lfloor P_i X^{-(A+1)\kappa}\rfloor$. The partitions
are nested as before on every fixed finite list for
large X. Use counting norms divided by $\mathcal V$.
The first finest projection has bounded density by
input 1. The orthogonality argument is identical.
The two boundary losses in approximating $Sw$ by
$E_H w$ now cost the **sum** of the respective
side ratios, by covering the cut boundary strips by
whole F-boxes for the first bound. Boundary H-boxes
of the original support cost $o(\mathcal V)$ by
the same upper bound. Thus COARSE (6) and its two
positive laws with the unconditional comparisons
and uniform H-box mass bounds hold here.

For conditional grids use one axis per $\alpha$,
on compact subsets of $(0,(a_\alpha-\kappa)/\nu)$,
with intervals separated only within each axis.
The frequency estimates in COARSE (8) apply using
$a_\alpha$ in place of the degree there, absorbing
$\log_X X_\alpha-a_\alpha=o(1)$ in the fixed positive
margins. Thus every nonzero tuple gives
$M\ge X^{\kappa+\rho}$ for some fixed $\rho>0$
and the required absolute smallness. For $M\ge
X^{A\kappa}$ use (3) including the shifts. For
$M<X^{A\kappa}$ the difference $w-Sw$ costs a
power as before. The derivative in coordinate i is
$O(M/P_i)$, so each shift changes the phase by
$O(MX^{-(A+1)\kappa})$ on the shift margin, and
endpoint strips of each H-box with the shift widths
have the requisite upper bound by input 1.

To estimate the constant-density terms at these low
frequencies rescale the phase by M and each variable
by $P_i$. On $[1,2]^l$ the polynomial
$$
             \psi(\mathbf z)
                      =\sum_\alpha\frac{\beta_\alpha X_\alpha}{M}
                                               \mathbf z^\alpha
$$
has bounded coefficients with some absolute value
one. Its first derivative in variable one has a
coefficient of absolute value at least one, because
every monomial contains that variable. Hence for
small $\delta$ the sublevel set
$|\partial_1\psi|<2\delta$ has volume $O(\delta^{c'})$
for some fixed $c'>0$. For completeness the
one-variable assertion follows by interpolation at
spaced points of a positive-measure sublevel set.
In more variables view the polynomial as univariate
with polynomial coefficients. For one coefficient
containing a monomial of size at least one, discard
the slices where its magnitude is below $\sqrt\delta$
by induction. On all other slices apply the
one-variable estimate with relative threshold
$2\sqrt\delta$. Constant polynomials are immediate.

Take $\delta=X^{-\zeta}$ with
$0<\zeta<\min(\rho/3,\kappa/2)$. H-boxes meeting
$|\partial_1\psi|<\delta$ have total normalized
volume $O(\delta^{c'})$ by the bounded second
derivatives. On all others the first-variable
derivative of the original phase has absolute value
between $M\delta/P_1$ and $O(M/P_1)=o(1)$.
Split each line into boundedly many monotone pieces
of that derivative. The first derivative estimate
bounds the normalized sum by $O(P_1/(H_1 M\delta))$,
again saving a power. This proves the needed bounds
in mean over boxes. The short-total-duration choice
and Fejér step now prove the joint conditional
grid statement exactly as in COARSE §4.

## 4. Landing and labels

The composition and projection argument in COARSE §5
uses only those grids and unconditional single-arm
comparisons. Its axes may overlap in time and their
terminal horizons can coincide. It therefore gives
independent normals at the respective stopping scales,
conditional in mean on H-boxes. Put
$N=\lfloor\kappa L/\log 2\rfloor$. Use the **actual**
centering
$$
              q_{*,\alpha}=(\log X_\alpha-N\log2)/(2\nu)
$$
for the grade at first linear crossing below $2^N$.
The time divided by L tends to $(a_\alpha-\kappa)/\nu$,
which suffices by tightness for the normalized crossing
fluctuation exactly as in COARSE. Its variance in
$\sqrt L$ units tends to
$(\log2/\nu)^2(a_\alpha-\kappa)/(4\nu)$.

For a fixed bin and H-box the variation of each
scaled landing value on the whole box is $o(1)$
since its derivative in coordinate i is $O(2^N/P_i)$.
At a phase seam include both neighboring dates.
The anchor used to test joining is dominated under
ordinary sampling by the same interval law as in
COARSE. Indeed, fixing the other variables, the
first derivative of $x_\alpha$ is comparable to
$X_\alpha/P_1$, and $P_1\gg2^N$. This bounds
the mass per integer of the rescaled anchor as
there, with only boundedly many candidate dates.
The mixed-family failure affects whole boxes and
therefore transfers by their mass bound. For the
profile estimate integrate in the first variable
with all others fixed, since
$\partial_1\log_2 x_\alpha\asymp1/P_1$. Passing
to box suprema still costs $o(1)$ in ordinary mean.
In the single angular variable the profile squared
has total variation $O(2^N)$ and every box spans
angle $O(X^{-\kappa}e^{-\sqrt L})$. The mean
oscillation is bounded by integrating the variation
measure over these short angular neighborhoods,
using the bounded angular density of the continuous
parameter. The discrete box suprema are bounded by
the same continuous suprema. This completes both
landing comparisons. The Gaussian profile averages,
subtraction of the background and subsequence
argument of COARSE §5 give (2), and §1 gives (1).
