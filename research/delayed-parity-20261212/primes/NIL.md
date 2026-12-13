# A bounded number of exceptional frequency scales for primes with a nilsequence

**PROPOSED written arithmetic lemma.** The application to
prime powers and Collatz marks is in [PATTERNS](PATTERNS.md).
Here we isolate the number theory. We use the definitions
and quantitative Leibman theorem of
[Matomäki, Shao, Tao and Teräväinen, §2.3, Theorem 2.7
and Lemma 2.11][M], and the coordinate and metric results
cited there from [Green and Tao, Appendix A][G].
The Type I and II argument follows the strategy of
[Green and Tao on Möbius and nilsequences, §§2–3][T].
We give the intermediate deductions, including how to
keep the **same frequency space** when the test polynomial,
interval and residue class vary. No minor arc estimate
at an arbitrary slowly vanishing rate would give the
power savings needed here.

[M]: https://arxiv.org/pdf/2204.03754v4
[G]: https://arxiv.org/pdf/0709.3562
[T]: https://arxiv.org/pdf/0807.1736

## 1. Statement

Use $e(u)=\exp(2\pi i u)$ and $\Lambda'(v)=\log v$
on primes, zero otherwise. Fix positive c,C and a
degree bound b. Consider a sequence $X\to\infty$
and
$$
                a_X(v)=\Lambda'(v)F(g(v)\Gamma),
$$
where $G/\Gamma$ is a filtered nilmanifold of bounded
degree and dimension, in the convention of [M, Definition
2.6][M]. Allow complexity and Lipschitz norm $X^{o(1)}$,
and arbitrary polynomial maps $g:\mathbb Z\to G$ for
that filtration. One may also replace $\Lambda'$ by
one. The statement is subsequential, sufficient since
it applies starting from **every** sequence.

After passage to a subsequence, there is a fixed
$A\ge4$ with the following property. Take
$\kappa_i=\kappa_*(A+4)^{-i}$ for any sufficiently
small fixed $\kappa_*>0$. After further passage, for
every sufficiently large fixed i, write
$\kappa=\kappa_i$, $H=X^{1-\kappa+o(1)}$. For each
$1\le j\le b$ there are boundedly many exceptional
intervals in $[0,j]$, each of length $O(\kappa)$,
all at distance **bounded below from zero** by a
positive constant independent of i. For
$$
         R(v)=\sum_{j=1}^b\beta_j(v+h)^j,\qquad
            |h|\le X^{1-(A+1)\kappa},\quad h\in\mathbb Z,
$$
suppose $|\beta_j|\le1$ and
$M=\max_j X^j|\beta_j|\ge X^{A\kappa}$. For each j with
$X^j|\beta_j|\ge X^{A\kappa}$ require that
$$
                       a_j=j+\log_X|\beta_j|                      \tag{1}
$$
lie outside the exceptional intervals for j.
Then for every interval $J\subset[cX,CX]$ of length
at most H,
$$
                 \left|\sum_{v\in J}a_X(v)e(R(v))\right|
                              \ll H X^{-\kappa/3}.                 \tag{2}
$$
The intervals excluded can depend on i but are fixed
as X tends to infinity on the subsequence. Finitely
many weights can be treated with common A and lists.

## 2. Removing intrinsic horizontal relations first

We describe the elementary use of the factorization
input. Put $I=[1,\lceil(2C+2)X\rceil]$.
After passage to a subsequence write
$$
                      g=\varepsilon\,g_0\,\gamma
$$
with smooth and rational factors of parameters
$X^{o(1)}$ on I as in [M, Definition 2.10][M].
The middle factor takes values in a rational subgroup
$G_0$ with the induced lattice and filtration, of
complexity $X^{o(1)}$, admitting a Mal'cev basis
consisting of rational combinations of the original
basis of heights $X^{o(1)}$. It has the following
property for some fixed $\delta_0>0$.
There is **no** nonzero horizontal character $\chi$ on
this subgroup with both Lipschitz norm and
$\|\chi\circ g_0\|_{C^\infty(I)}$ at most $X^{\delta_0}$.
The latter norm uses distances modulo one of the
nonconstant binomial coefficients times the respective
powers of the interval length. A zero-dimensional
middle factor is permitted.

In fact start with the original polynomial, and the
two outside factors trivial. If no such $\delta_0$
exists eventually, pass to a subsequence with a
nonzero character having both bounds $X^{o(1)}$.
This follows by diagonalization with $\delta_0=1/k$.
Use [M, Lemma 2.11][M] and the rational subgroup
facts following Theorem 2.7 there to factor through
its proper kernel. The three new complexity parameters
are again subpower. Combine the new smooth factor on
the left and the rational factor on the right, and
repeat. This requires at most the initial dimension
many steps. For the combination, the rational change
of basis preserves subpower coordinate heights, and
products of rational elements are rational with
polynomial losses by [M, §2.3][M]. The smooth
products use right invariance and the polynomial
Lipschitz bound for left translation by elements at
subpower distance from the identity, as in [G,
Lemmas A.4–A.5][G]. All data here are chosen
independently of $R,J,\kappa$.

We use this factorization in the same way as [T,
(2.3)–(2.9)][T]. The coset of $\gamma(v)$ is periodic
with period $q=X^{o(1)}$ and has representatives
$y_l$ in bounded coordinates with rational heights
$X^{o(1)}$, one per residue l modulo q. Freeze
$\varepsilon$ on J at any one point there with cost
$O(HX^{-\kappa+o(1)})$ in (2), by smoothness and right
invariance. On one residue we are left with the
nilsequence
$$
          F_l(g_l(v)\Gamma_l),\qquad
          g_l=y_l^{-1}g_0 y_l,\quad
          G_l=y_l^{-1}G_0 y_l,\quad \Gamma_l=G_l\cap\Gamma.
$$
Indeed $F_l(x\Gamma_l)=F(\varepsilon_0 y_l x\Gamma)$.
All its bounds are subpower, with the conjugated
filtration and adapted rational basis as in the Claim
following [T, (2.9)][T]. Split the residue indicator
into additive phases $e(uv/q)$.

We record the uniformity of this calculation for
characters. Fix the Mal'cev basis on $G_0$ above and
write $\xi_j$ for the vector of coefficients of $v^j$
in $\log g_0(v)$ in that basis, reduced coordinatewise
modulo one. Here and below logs of group elements are
Lie algebra coordinates. Before reduction these are
ordinary real polynomials of bounded degree by the
polynomial Taylor expansion and the nilpotent group
law. For a horizontal character on $G_l$ of Lipschitz
norm $X^{O(\kappa)}$, pull it back to $G_0$. After
multiplication by an integer of size $X^{o(1)}$ this
is a horizontal character with integer coordinate
vector of norm $X^{O(\kappa)}$. Indeed a horizontal
character is a linear form on the logarithm, integer
on the logarithms of lattice generators and zero on
commutators. The conjugation and the two rational bases
give a rational matrix between the Lie algebras with
all heights $X^{o(1)}$, by the finite adjoint formula
or [G, Appendix A][G]. Clearing its denominators
suffices. The assertions on sizes and Lipschitz norms
also follow by testing exponentials of the basis
vectors and using the defining right-invariant metric.
In particular the vectors $\xi_j$ used for all
residues and frequencies are the same.

## 3. The inverse assertion for a long sum

For all sufficiently small fixed $\kappa>0$ we claim
that failure of (2) gives integers $r\ne0,\mathbf m$
of magnitude at most $X^{C_0\kappa}$, with
$$
     \left\|r [v^j]R+\mathbf m\cdot\xi_j\right\|
                        \le X^{-j+C_0\kappa}
                          \qquad (1\le j\le b).                   \tag{3}
$$
Brackets extract ordinary monomial coefficients and
the norm is distance to an integer. The fixed $C_0$
is independent of A. We prove the claim even for
arbitrary polynomial phases of degree at most b at
this step.

By §2 some residue, after Fourier expansion, gives
a sum over J of size at least $X^{1-2\kappa}$ for the
phase $R'=R+uv/q$ and the new nilsequence. Use the
polynomial orbit
$$
       h_0(v)=(g_l(v),R'(v)),\qquad
       F_0(x,t)=F_l(x)e(t)
$$
on the product with the circle, whose filtration on
the circle continues through degree b. Its test has
integral zero. We may replace $\Lambda'$ by $\Lambda$
at cost $X^{1/2+o(1)}$. We show that a nonzero
horizontal character $\eta$ of this product, of norm
$X^{O(\kappa)}$, satisfies
$$
                  \|[v^j] (\eta\circ h_0)\|
                         \le X^{-j+O(\kappa)}
                         \qquad(1\le j\le d),                     \tag{4}
$$
where d is a fixed bound on the degree of the orbit.
All implicit exponent constants in this section
depend only on fixed data. The same claim with weight
one follows immediately from [M, Theorem 2.7][M] on I,
which permits a subprogression in its maximal sum.

For the prime version use Vaughan's identity with both
cutoffs $X^{1/4}$ as in [POLYNOMIALS §3](POLYNOMIALS.md).
Dyadic decompositions, fixed powers of logs, and divisor
bounds cost $X^{o(1)}$. We give details of the
extraction for both types. When applying the quantitative
Leibman theorem on $[1,Y]$, a test of mean zero with
complexity and Lipschitz bounds $X^{O(\kappa)}$ and a
sum on any subinterval of magnitude at least
$YX^{-O(\kappa)}$ gives a nontrivial character of
norm $X^{O(\kappa)}$ with jth coefficient distance
at most $X^{O(\kappa)}Y^{-j}$. To pass from the
binomial norm to monomial coefficients one multiplies
the character by a bounded factorial, using that all
degrees are bounded. This keeps it nonzero.

* For an unrestricted factor, by partial summation
  on its logarithm if necessary, for some dyadic
  scale $D\ll X^{1/2}$ at least $DX^{-O(\kappa)}$
  values $k\asymp D$ give a sum of $F_0(h_0(kn))$
  over a subinterval of $[1,O(X/D)]$ with magnitude
  at least $(X/D)X^{-O(\kappa)}$. Here and below the
  lattice is implicit. Indeed each inner sum is
  bounded by $(X/D)X^{o(1)}$ and the outer coefficients
  by $X^{o(1)}$. Apply the preceding observation with
  $Y\asymp X/D$ and pigeonhole the character, of which
  there are at most $X^{O(\kappa)}$ possibilities. With
  $c_j=[v^j] (\eta\circ h_0)$ one obtains
  $$
                  \|c_j k^j\|\le (D/X)^j X^{O(\kappa)}
  $$
  on a set of the indicated density up to the same
  type of loss. Apply [POLYNOMIALS (2)](POLYNOMIALS.md)
  for each j and multiply the boundedly many resulting
  multipliers, each $X^{O(\kappa)}$. This gives (4)
  for the resulting nonzero multiple of $\eta$.
  That inverse estimate allows small D in the homogeneous
  case.
* In the bilinear part the two variables have scales
  $D,Y$ with $DY\asymp X$ and $D,Y\gg X^{1/4}$, with
  separate coefficients bounded by $X^{o(1)}$. Apply
  Cauchy–Schwarz to remove the coefficient on the
  Y-variable. Expanding gives, for at least
  $D^2 X^{-O(\kappa)}$ pairs $k,k'\asymp D$, a sum of
  $$
      F_0(h_0(kn))\,\overline{F_0(h_0(k'n))}
  $$
  of magnitude at least $Y X^{-O(\kappa)}$ on a
  subinterval of $[1,O(Y)]$. The restrictions $kn,k'n
  \in J$ just intersect intervals. The product test
  has mean zero on the doubled nilmanifold. Pigeonhole
  the resulting nontrivial pair of characters
  $(\eta,\eta')$, of norms $X^{O(\kappa)}$. Interchange
  k and $k'$ if needed so $\eta\ne0$. The estimates
  are
  $$
       \|c_j k^j+c'_j(k')^j\|\le Y^{-j} X^{O(\kappa)}
  $$
  with coefficients as above for the respective characters.
  Fix $k'$ leaving at least $DX^{-O(\kappa)}$ choices
  of k. Apply the general polynomial version of
  POLYNOMIALS (2) in k. It gives (4), again for a
  nonzero common multiple.

In these applications choose $\kappa$ small enough for
the radii to be below the fixed powers of the densities
required in POLYNOMIALS (2), and for the long sides to
satisfy its lower bounds. This uses only finitely many
fixed exponents. Pull the first part of the character
in (4) back as in §2 and clear also q, retaining the
same type of bounds. If the circle component vanishes
we get a nonzero horizontal obstruction on $G_0$ with
all bounds $X^{O(\kappa)}$, contrary to the choice of
$\delta_0$ for $\kappa$ small. Indeed passing from
ordinary powers to binomial polynomials uses fixed
integer coefficients and only degrees at least j
contribute to the jth one. Thus the circle component
is nonzero and (3) follows.

## 4. How many scales can satisfy the relation?

Choose the largest j with $a_j\ge A\kappa$, treating
a zero coefficient as having scale $-\infty$. In (3)
the change from $[v^j]R$ to $\beta_j$ costs at most
$O_b(X^{-j-\kappa})$ before multiplication by r.
Indeed for $k>j$ the term $\beta_k h^{k-j}$ has
this bound by the choice of j and the restriction on h.
Thus if (2) fails there is a relation
$$
  |r\beta_j+\mathbf m\cdot\xi_j-z|\le X^{-j+C_1\kappa},
   \qquad 1\le|r|\le X^{C_1\kappa},\qquad
                |\mathbf m|+|z|\le X^{C_1\kappa},                 \tag{5}
$$
where z is an integer and $C_1$ is fixed independently
of A. The last bound uses the reduced coefficients
$\xi_j$ and $|\beta_j|\le1$.

Here is the required rank argument, allowing **different**
parameters $\kappa$ in the same calculation. Let
$D_0=\dim G_0+1$. Take $D_0+1$ relations (5) for the
same j and X, with parameters $\kappa_l$ and ordered
scales $a^{(1)}>\cdots>a^{(D_0+1)}$. There is an integer
dependence of the rows $(\mathbf m_l,-z_l)$ of height
at most $X^{C_2\sum_l\kappa_l}$ by the minor formula,
choosing a minimal dependent subcollection. Combining
the relations leaves a sum of the $r_l\beta_{j,l}$
with these integer multipliers, of magnitude at most
$X^{-j+C_3\sum_l\kappa_l}$. Its first term with
nonzero multiplier has size at least $X^{-j+a^{(l)}}$.
By increasing $C_3$ the remaining terms have sum
in absolute value at most
$X^{-j+a^{(l+1)}+C_3\sum_l\kappa_l}$ if there are any.
Constants here absorb fixed factors for sufficiently
large X for each fixed list of parameters.

Take A larger than $100(D_0+1)(1+C_3)$, and fix the
sequence in §1. For each i and j consider the **set**
in $[A\kappa_i,j]$ of scales for which (5) holds
for either sign of $\beta_j$. Pass to a subsequence
for convergence of each of these compact sets in the
Hausdorff metric, allowing eventually empty sets separately.
Write $S_{i,j}$ for the limits.

First, every $S_{i,j}$ is covered by at most $D_0$
intervals of radii $O(\kappa_i)$. Otherwise we could
choose $D_0+1$ scales separated by $A\kappa_i/2$.
Approximating them on the common subsequence contradicts
the preceding dependence, since the leading retained
term dominates both the error and all smaller terms.

Second, the union over i of these sets for fixed j
has positive distance from zero if nonempty. Otherwise
choose $D_0+1$ positive limiting scales, with each less
than a quarter of its predecessor. Use the dependence
for their possibly different parameters i. On its
minimal dependent subcollection let a denote the largest
limiting scale. Now $\sum_l\kappa_l\le 2a/A$ on that
subcollection, since each scale was at least its own
$A\kappa_l$. The same dominant-term contradiction
applies using just this subcollection, even if it
has only one row. This rules out accumulation at zero.
This second step is needed for a late interval of
**fixed** positive duration in the application.

Enlarge the first covers by $\kappa_i$ to account for
Hausdorff convergence, intersect with $[0,j]$, and
take i sufficiently large. They still have a fixed
positive separation from zero. This proves §1. For
finitely many weights take a common sufficiently large
A at the outset of this section, and combine the covers.
