# Recovering individual Collatz visits from a single positive trace

**PROPOSED, conditional on earlier written results.** No step below
assumes the BSD conjecture. The new observation is that a greatest
common submeasure can separate ordinary visits without knowing the
cycle list. At finite depth it is enough to compare two histograms
by taking the smaller mass in each bin. The answer survives **any**
choice of bin widths tending to zero, even exact matching of atoms.

For example, let $a=\log(4/3)$ and $\nu=a/2$. In the notation below,
compare the unmarked correction trace at odd depth $k$ on
$I=[1001,1001+a)$ with the trace at depth $k+1$ on $I+a$. Then

$$
 \boxed{\quad
 \sum_{J\in\mathcal P_k}\min\{M_k(J),M_{k+1}(J+a)\}
    \longrightarrow a\nu\,d_1 .
 \quad}                                                     \tag{1}
$$

Here $d_1$ is the logarithmic density of the ordinary basin of 1,
and $\mathcal P_k$ is any finite interval partition of $I$ of
vanishing mesh. The same statement holds with exact atomic overlap.
No extra cycle can contribute to this limit, even if its odd
period and shortcut period have a large common factor. In fact
**two consecutive traces recover the full visit measure of each
odd state prime to three**, including nonperiodic ones, on every
bounded interval. Section 6 gives a version with a weaker input
and more than two dates.

The endpoint $a\nu$ in (1) would prove Collatz under the cited
positivity input. We have no independent lower estimate attaining it.

## 1. Inputs and definitions

Use $T(2x)=x$, $T(2x+1)=3x+2$. Between positive odd integers let
$Sx=(3x+1)/2^{g(x)}$ where $g(x)=v_2(3x+1)$. Write

$$
 a_y=\log(1+1/(3y)),\qquad
 n_j(x)=\sum_{i<j}g(S^ix),\qquad
 t_j(x)=\sum_{i<j}a_{S^ix}
       =\log\frac{2^{n_j(x)} S^j x}{3^j x}.
$$

An odd unit means a positive odd integer prime to 3. All outputs
of $S$ are units. Put, for $k\ge1$,

$$
 L_{k,y}=\sum_{\substack{1\le x\le 2^{20k},\ x\ {\rm odd}\\
                       S^kx=y}}\frac{\delta_{t_k(x)}}x,
 \qquad M_k=\sum_y a_y L_{k,y}.                              \tag{2}
$$

The **only observed row** in (1) and (4) below is the scalar
$M_k$. Its weights use the endpoint, but no endpoint tags are
retained. This is the ordinary finite sum of
[PR 237, TRACE §2][TRACE]. It can equally be computed on the
joint real and ternary grid there, restricting total gap length
to $10k$ and endpoints to $2^{20k}$. The two cutoffs differ in
total variation by $O(e^{-ck})$ by that section. The cutoff in (2)
is convenient because the source ranges are nested.

Here are the earlier results used, all taken as hypotheses with
their own dependencies. The new derivations start in §2.

* [PR 237, FIRST (1)–(2)][FIRST] and [TRACE §§2–4][TRACE].
  With $D_h$ denoting translation of a measure by $h$, let
  $\lambda_y$ be the atomless first-visit law of the log
  correction, of mass $\nu d_y$, supported on $[0,1000]$.
  Here $d_y$ is the logarithmic density of starts, including
  even ones, visiting $y$. The first law is $\nu$ times their
  unnormalized logarithmic distribution. At a nonperiodic
  target put $L_y=\lambda_y$. At a periodic target of odd
  cycle $C$ with odd period $p_C$ and shortcut period $N_C$ put

  $$
    \sigma_C=\sum_{w\in C}a_w=N_C\log2-p_C\log3,\qquad
    L_y=\sum_{j\ge0} D_{j\sigma_C}\lambda_y.
  $$

  The finite rows in (2) tend on bounded intervals to $L_y$
  and $M=\sum_y a_y L_y$, respectively. In fact, for each
  fixed length $R$, $\sum_y a_y\sup_{k,\,|I|\le R}L_{k,y}(I)$
  is finite, allowing the interval to depend on the target.
  This follows from TRACE (3) and the lap count in §4.
  Simple trajectories have bounded total log correction, and
  on their part above $H$ it is $O(H^{-0.01})$ by TRACE §3.
  Also $\sum_C\sigma_C<1000$. [PR 237, CURRENT §3][CURRENT]
  supplies positive logarithmic density of any nonempty
  invariant set and [TAO (2)][TAO] positivity at every unit
  target, using 5 for the target 1.
* [PR 230, DENSITY §1][DENSITY]. For a nonperiodic odd unit $b$,
  under $\lambda_b/(\nu d_b)$ the variable $b e^{-t}$ has the
  real residual law $R_b$ of its natural inverse ray. Indeed
  the asserted natural law also gives the logarithmic law
  by partial summation, and $b e^{-t}=3^j x/2^{n_j(x)}$ on
  a first arrival from an odd $x$. Initial halvings do not
  affect this coordinate.
* [PR 226, calibrated decoder][DECODER]. For nonperiodic odd
  unit roots $b,b'$, a joining absolutely continuous in each
  marginal with $R_{b'}=2^d3^e R_b$ forces literal alignment.
  For $d\ge0$, the inverse ray to $b$ passes $b'$ precisely
  $d$ shortcut steps back with $-e$ odd departures. For
  $d<0$ exchange the two roots and negate the exponents.
* [PR 230, NONRESONANCE (1)][NONRES]. For rational $c>0$
  outside $2^{\mathbb Z}3^{\mathbb Z}$, the laws of $cR_b$
  and $R_{b'}$ are mutually singular. This is needed for
  the original scalar trace in §§2–5, **not** for §6.

No irrational dilation theorem, delay record, support gap or
asymptotic independence of the two histograms is used.

## 2. Separating rows under translation

For positive locally finite measures define $\mu\wedge\eta$ by
taking the smaller density relative to $\mu+\eta$. This is
their largest common submeasure. Write $B_h=D_{-h}$, so that
$(B_h\mu)(I)=\mu(I+h)$.

**Separation lemma.** For odd units $y,y'$ and $e^h$ positive
rational with $v_3(e^h)=0$,

$$
            L_y\perp D_h L_{y'}
            \quad\text{unless }h=0\text{ and }y=y'.           \tag{3}
$$

We give the details because the cited decoder is stated only
for nonperiodic roots.

First, for every odd unit $v$ we have the exact incoming law
$L_v=\sum_{w:S w=v}D_{a_w}L_w$, with only units needed.
At finite depth this follows with the same source cutoff on
both sides. Using the smaller cutoff at depth $k$ in the row
at $k+1$ costs $o(1)$ at fixed $v$ by TRACE §2, since the
omitted origins $x>2^{20k}$ at fixed $v$ force
$n_{k+1}(x)>10(k+1)$ for all large $k$ by the formula for
$t_{k+1}$, so that tail estimate is exponential. To see that the infinite predecessor sum
loses no mass, take a path to $v$ with penultimate odd
state $w\to\infty$. All states through that penultimate
departure, including intermediate even states before it, tend
uniformly to infinity. Indeed, from any fixed small state
the route to its first visit to $v$ is finite if it exists.
Any further visits require a cycle through $v$, whose states
are bounded as well. A repetition before $w$ would already
put $w$ on this fixed cycle. The simple-path tail bound
therefore gives $t_{k+1}(x)\to0$ uniformly on those terms.
Any mass lost in the limit is supported at zero, impossible
by atomlessness. Odd multiples of three have no incoming
$S$-edges and their finite rows are zero.

At a periodic target apply this incoming law repeatedly,
following the unique odd predecessor on the cycle and
splitting off all other predecessors. The remaining term
after $m$ whole laps is translated by $m\sigma_C$ and so
disappears on every fixed bounded interval. Thus **every**
row is a countable sum of terms
$D_{t_j(b)}\lambda_b$ with $b$ a nonperiodic odd unit and
$S^j b=y$. For a nonperiodic $y$ just take $b=y,j=0$.
For a periodic $y$ use the nonperiodic entry states $b$ with
$S b$ on its cycle and all dates $j\ge1$ ending at $y$.

The coordinate of such a term in residual notation is

$$
        \log\frac{2^{n_j(b)}y}{3^j R_b}.
$$

If two terms overlap after a rational-log translation, pulling
back any nonzero common part gives a joining with
$R_{b'}/R_b$ a fixed positive rational. One may first restrict
to a bounded interval of positive mass and then use conditional
distributions over the real residuals, on the standard Borel
inverse-ray spaces. NONRESONANCE forces this ratio to be
$2^d3^e$. With $d\ge0$, the decoder gives a segment from
$b'$ to $b$ of $d$ shortcut steps and $-e$ odd steps.
Both coordinates can now be evaluated on the same forward
history starting at $b'$. Indeed the correction to $b$
from $b'$ is $\log(2^d b/(3^{-e} b'))$, exactly the amount
needed to change the expression using $R_{b'}$ to the
one using $R_b$. If $d<0$ exchange them.

Two different visits on this history differ in log correction
by the log of $2^n w'/(3^q w)$, up to sign, with $q>0$
and both endpoints odd units. Its 3-adic valuation before
taking the log is $-q$, up to sign. Therefore a shift of
valuation zero forces the *same* visit, proving (3).
The passage from pairs of terms to the rows uses countable
additivity and countable unions of null sets.

## 3. Exact reconstruction

For an odd unit $y$ the answer is

$$
       \boxed{\quad L_y=
           \frac{1}{a_y}M\ \wedge\
           \frac{1}{a_{Sy}} B_{a_y}M .\quad}                    \tag{4}
$$

More generally let $u>0$ with $e^u$ rational, $q=-v_3(e^u)>0$.
For $\alpha,\beta>0$,

$$
   \alpha M\wedge\beta B_u M
      =\sum_{z:\ t_q(z)=u}
           \min(\alpha a_z,\beta a_{S^q z})\,L_z,              \tag{5}
$$

with the sum over odd units. In fact, iterating the incoming
law and translating back by $u$ gives
$B_u M=\sum_z a_{S^qz} D_{t_q(z)-u} L_z$.
Each remaining shift has exponential of 3-adic valuation zero.
By (3), every cross comparison with a row of $M$ is singular
except at the identical row with zero shift. The unshifted
rows are themselves mutually singular, so taking the smaller
densities gives (5). For $u=a_y$ we have $q=1$, and $a_z=a_y$
forces $z=y$ by strict decrease, proving (4).

This recovers repeated visits as well as first visits. A row
with no mass above 1000 belongs to a transient state. A
periodic row has positive mass in $[1001,2001)$ since
$\sigma_C<1000$ and $d_y>0$. In the latter case one can find
the period by following the orbit until return and recover
$\lambda_y=L_y-D_{\sigma_C}L_y$. This distinction uses the
**limit measure**, with no decision rule for zero from
finite-precision data.

### Selecting complete return clocks

For integers $r,q>0$ with $u=r\log 2-q\log 3>0$, $t_q(z)=u$
requires $2^{n_q(z)} S^q z=2^r z$. Oddness forces
$n_q(z)=r$ and $S^q z=z$. Thus (5) with both coefficients one
is precisely the sum of the periodic rows $a_z L_z$ with
$(r,q)=j(N_C,p_C)$ for some integer $j\ge1$. In particular,
on any half-open interval $I$ of length $u$ lying above 1000,

$$
    \boxed{\quad (M\wedge B_u M)(I)
     =\nu u \sum_{C:\ (r,q)\in\mathbb N_{>0}(N_C,p_C)} d_C .\quad} \tag{6}
$$

Here $d_C$ is the density of the whole basin. Indeed every
$L_z$ on this interval is the restriction of the two-sided
periodization, with mass $\nu d_C$ per period. Sum $a_z$
over $C$ to get $\sigma_C$ and count $u/\sigma_C$ periods.
Ordinary Möbius inversion over divisors of $\gcd(r,q)$
recovers the density for the *exact* pair $(r,q)$, without
grouping different multiples together. For $(2,1)$ the only
odd fixed point with this clock solves $3z+1=4z$, giving (1).

## 4. Finite data and arbitrarily fine resolution

In (5) replace the left side on a fixed bounded interval $I$
by

$$
   \sum_{J\in\mathcal P_k}
        \min\{\alpha M_k(J),\ \beta M_{k+q}(J+u)\}.            \tag{7}
$$

This converges to the mass of the displayed right side of
(5) on $I$, for every sequence of finite interval partitions
of vanishing mesh or for exact atomic matching.

**Upper bound.** In each bin put the smaller mass at any
one point of its closure. Each of the two corresponding
histograms with its full masses at those points tends weakly
to the appropriate restriction of the limit measure. This
follows from uniform continuity on $\overline I$, vanishing
mesh, bounded mass and the absence of boundary atoms. Hence
every subsequential weak limit of the smaller measures is
dominated by both, and so by their meet. Exact matching needs
no relocation of the masses and has the same upper bound.

**Lower bound.** For each $z$ on the right of (5) and each
source in $L_{k,z}$, the **same integer** occurs at depth
$k+q$ with correction increased exactly by $u$. The source
cutoff is nested. Even if several such atoms coincide, the
sum of their smaller weights is bounded by the smaller total.
Keep first a finite set of $z$, use convergence of each row
on $I$, and exhaust the set. This gives the matching lower
bound at every resolution. Vanishing total variation errors
in either input change (7) by $o(1)$, since the minimum is
Lipschitz in the sum norm. In particular the alternative grid
cutoffs in §1 work here.

The direction of the two clocks matters. Weak convergence
alone does not give convergence of overlaps. Replacing
$M_{k+q}$ by $M_k$ loses the same-source lower bound.

## 5. What still needs a proof

After the reduction the missing estimate for (1) is a lower
bound on overlap. For two histograms $A,B$ their overlap is
$\inf_{0\le h\le1}(A(h)+B(1-h))$, by minimizing separately
on every bin. Thus a lower bound must hold for *all* relevant
separating tests. A coarse common profile only gives an upper
bound on the sharp overlap.

The connection with the December 25 work is methodological.
[Artin holomorphy and positive interpolation, §1.1 and
Theorem 6.4][ARTIN] uses positive representatives and
intersections to recover unrestricted sections.
[Synthetic arithmetic cohomology I, Theorem 5.13 and
Corollary 13.13][SAC] uses preassigned data to recover
spectral information. Here the intersection is literally
the greatest common positive submeasure. Arithmetic
separation of the other summands is essential. No Galois
or Artin identification of a Collatz row is known here,
and neither interpolation at Artin zeros nor BSD gives
the needed lower bound.

## 6. An alternative using only dyadic separation

This version drops NONRESONANCE by changing the observed
location. Retain the same positive weights, and put

$$
  H_{k,y}=D_{-\log y}L_{k,y},\qquad
  U_k=\sum_y a_y H_{k,y}.
$$

The location of the atom from $x$ is now
$n_k(x)\log2-k\log3-\log x$. Define $H_y,U$ analogously
from $L_y$. The target-dependent interval bound in §1
gives $U_k\to U$ on bounded intervals, by truncating in $y$.

For all integers $d$ the measures $H_y$ and
$D_{d\log2}H_{y'}$ are mutually singular except when
$d=0$ and $y=y'$. In the proof of (3) the coordinate
becomes $\log(2^{n_j(b)}/(3^j R_b))$, with the endpoint
factor gone. Any overlap immediately gives a ratio of
residuals in $2^{\mathbb Z}3^{\mathbb Z}$, so the calibrated
decoder suffices. After alignment the difference of two
coordinates on one history is a signed difference of
shortcut times times $\log2$ minus the corresponding
difference of odd counts times $\log3$. A dyadic shift
therefore requires equal odd counts and the same visit.

For a prescribed odd unit $y$ put
$u_j(y)=n_j(y)\log2-j\log3$. For any $m_k\to\infty$ and
any partitions as in §4,

$$
  \boxed{\quad
  \sum_{J\in\mathcal P_k}\ \min_{0\le j\le m_k}
       \frac{U_{k+j}(J+u_j(y))}{a_{S^j y}}
       \longrightarrow H_y(I).
  \quad}                                                        \tag{8}
$$

Use the nested cutoffs (2) here. The same source supplies
all lower bounds simultaneously. For the upper bound first
retain only $0\le j\le m$ for a fixed $m$. The argument in
§4 bounds the upper limit by the common submeasure of the
corresponding limit rows. Expand

$$
      B_{u_j(y)}U=
       \sum_z a_{S^jz}D_{(n_j(z)-n_j(y))\log2}H_z .
$$

Dyadic separation means the common measure is precisely
the sum, over $z$ with $n_j(z)=n_j(y)$ for all $j\le m$,
of $H_z$ times $\min_{j\le m} a_{S^jz}/a_{S^jy}$.
As $m$ increases only $y$ survives. Indeed identical
successive exponents give
$S^m z-S^m y=3^m(z-y)/2^{n_m(y)}$, so the unbounded
powers of two divide $z-y$. Domination by $U/a_y$ on
$I$ proves (8). The formula permits exact matching, but
at exact precision the adjusted location already identifies
the odd source at each fixed depth. The content of the
decoder argument here is robustness to *arbitrarily slowly*
shrinking bins. For $y=1$, the shifts in (8) are just $ja$.

## 7. One translated profile and a quadratic lower bound

Here is a direct use of the test construction in [Synthetic arithmetic
cohomology I, Corollary 13.13][SAC]. Choose a nonnegative, nonzero
smooth real bump $b$ supported arbitrarily near zero. For $1\le r\le2$
let $b_r(t)=b(t/r)/r$, $\check b_r(t)=b_r(-t)$ and put
$p=\int_1^2 b_r*\check b_r\,dr$. This compact even profile has
$\widehat p(\xi)=\int_1^2 |\widehat b(r\xi)|^2dr>0$ on the
whole real line. At zero use the integral of $b$, and elsewhere
use that its entire transform cannot vanish on an interval.
Thus $h=p^2$ also has strictly positive transform by convolution.

Take a deterministic schedule $s_k$ listing each rational
infinitely often. Observe just **one nonnegative scalar per depth**,

$$
                  Q_k=\int p(t-s_k)^2\,dM_k(t).
$$

Along the dates assigned to a rational $s$, the limit is
$(h*M)(s)$. This recovers $h*M$ everywhere by continuity
and determines $M$ uniquely. Indeed $M$ is a tempered measure
by its uniform local bound. The difference of two candidates
has Fourier transform killed by $\widehat h$, so vanishes
by testing against smooth compactly supported functions
divided by $\widehat h$. This inversion need not be stable.

One can instead keep the **moving schedule** $s_k=\sqrt k$
from [PR 237, INVERSION §3][INVERSION] for just the periodic
rows. For this assertion use TRACE (7)–(8). The function
$h*\Lambda$, where $\Lambda$ is the two-sided periodic sum
equal to $M$ above 1000, is a uniform limit of continuous
periodic sums by the same target tail bound. We have
$Q_k=(h*\Lambda)(\sqrt k)+o(1)$. For every real frequency
$\xi$, the mean of $Q_k e^{-i\xi\sqrt k}$ is the corresponding
Fourier mean of $h*\Lambda$. This follows first for
trigonometric polynomials by integral comparison and then
by uniform approximation. These means determine a uniformly
almost periodic function uniquely. For instance if they
vanish, uniform trigonometric approximation shows the
mean square vanishes. Any nonzero continuous value would
recur on intervals of a fixed width with bounded gaps.
Deconvolution now recovers $\Lambda$, so (4) on high intervals
recovers each periodic row separately. This conclusion also
applies to the Gaussian data already in INVERSION, by the
same nonvanishing and that note's tail argument.

In fact the nonzero Fourier means suffice. Every $L_y$ is
singular to Lebesgue measure by (3), applied with the shifts
$\log((3n+1)/(3n-2))\to0$. A nonzero absolutely continuous
part on a compact set would overlap its small translates
by continuity of translation in $L^1$. Thus $M$ and its
periodized part $\Lambda$ are singular, the latter being a
countable sum of translates of singular first-visit measures.
Removing the zero mean leaves $h*\Lambda$ determined up to
a constant, hence $\Lambda$ determined up to a constant
multiple of Lebesgue measure. Only one choice is singular.
Equivalently one can use the nonzero residues of
[PR 237, LATTICES (5)][LATTICES] at all candidate frequencies
from positive integer period pairs. They are exactly the
Fourier means before convolution, with zero assigned to a
regular point. The new step beyond recovering densities
grouped by slope is the separation of individual periodic
states via (4).

Finally set $\mu=M/a_y$, $\eta=B_{a_y}M/a_{Sy}$ on a fixed
bounded interval $I$. The proof of (4) actually gives
$\mu=\lambda+\mu'$, $\eta=\lambda+\eta'$ with
$\lambda=L_y|_I$ and the three parts pairwise singular.
Consequently

$$
    2\inf_{\deg P\le d}\left(
      \int_I |P|^2\,d\mu + \int_I |1-P|^2\,d\eta
    \right)\ \downarrow\ L_y(I) \qquad(d\to\infty).            \tag{9}
$$

The pointwise minimizer takes the values $1/2,0,1$ on the
three disjoint parts in order. Approximate it in
$L^2(\mu+\eta)$ by real polynomials. At any degree only
moments through order $2d$ are needed. Writing $v(t)=(1,t,
\ldots,t^d)^t$, $G=\int_I vv^t d(\mu+\eta)$ and
$c=\int_I v\,d\eta$, a lower bound $b$ on the left is
equivalent to

$$
          \begin{pmatrix}G&-c\\-c^t&\eta(I)-b/2\end{pmatrix}
                                   \succeq 0.
$$

For $y=1$, $I$ as in (1), and $b=\nu$, positivity of
**every** such matrix is equivalent to universal convergence.
The two moment measures are specified before knowing whether
a cycle or escape exists. The measures themselves are defined
by limits, so the matrices are finite-dimensional, not
finite certificates from a depth cutoff. The missing result
is positivity at this particular subtraction. Positivity of
the unsubtracted moment matrix follows automatically.

## 8. Finite replay

Run `python3 check_overlap.py` in this directory. The checker
keeps exact rational locations $e^t$ and uses the rational
variant $b_y=1/y$ of the weights. All row and meet formulas
(3)–(5), (7) and (8) hold with the **weight factors** $a_y$
replaced by $b_y$, since $b_y\le4a_y$. The correction and
translation parameters must still use $a_y$. In (6) the
cycle multiplier then changes to $\sum_{y\in C} b_y/\sigma_C$.
For finite source boxes the checker compares the forward and
inverse grids, tests the same-source bound across partitions,
and checks the exact adjusted positions against the two clocks.
The finite checks do not certify any asymptotic input or bound
the unresolved overlap from below at its claimed endpoint.

[LATTICES]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/poles/LATTICES.md
[INVERSION]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/poles/INVERSION.md
[TRACE]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/poles/TRACE.md
[FIRST]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/FIRST.md
[CURRENT]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/CURRENT.md
[TAO]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/TAO.md
[DENSITY]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/fiber/DENSITY.md
[DECODER]: https://github.com/GettysburgResearch/collatz/blob/beed887c472e693b61921034cf47f1406b1f575c/research/astra-unbounded-20261130/explorer_a/REAL_BOUNDARY_DETERMINES_THE_RAY.md
[NONRES]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/noether/NONRESONANCE.md
[ARTIN]: https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Artin-holomorphy-and-positive-interpolation-December-25-2026/paper.pdf
[SAC]: https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/paper.pdf
