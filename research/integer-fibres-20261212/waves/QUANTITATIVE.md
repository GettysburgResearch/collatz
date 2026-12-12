# Uniform quantitative counting for nearly cancelling powers

**Proposed written theorem.** The number of terms is fixed here.
This note gives a dependence on accuracy needed for iterating the
argument of [Few sums](FEW_SUMS.md). Subpower bounds with an unspecified
accuracy threshold would not suffice for that purpose.

Fix an integer $r\ge1$ and constants $F,B,c>0$. Use
$\beta=(\log 3,-\log 2)$, or any fixed real pair satisfying
$$
  |\beta_1 p+\beta_2 q|\ge c T^{-B}
   \quad\big((p,q)\in\mathbb Z^2\setminus\{0\},\quad
                  |p|,|q|\le 2T\big), \qquad T\ge2.                 \tag{1}
$$
The stated example uses the classical linear form bound cited
in [Few sums](FEW_SUMS.md). Write $z=(p_i,q_i)_{i=1}^r$,
$L_i(z)=\beta_1p_i+\beta_2q_i$ and $L_0=0$.

For every fixed $a\ge1$ there exists A depending only on the fixed
data, including $\beta$, with the following property. Take arbitrary real $T,W\ge2$
and arbitrary real coefficients $|c_i|\le1$. The number of
integer z with $\|z\|_\infty\le T$ satisfying
$$
 \begin{gathered}
 |L_i(z)|\le F,\qquad
 \left|f(z)\right|=\left|\sum_{i=0}^r c_i\exp L_i(z)\right|
                        \le T^{-W^A},\\
 \left|\sum_{i\in J}c_i\exp L_i(z)\right|\ge T^{-W^a}
              \quad(\varnothing\ne J\subsetneq\{0,\ldots,r\})
 \end{gathered}                                                       \tag{2}
$$
is at most
$$
                   (W\log(2T))^A T^{A/W}.                          \tag{3}
$$
The linear separation (1) is essential in the proof. We use no
lower estimate for expressions involving higher products of
logarithms. All logarithms in this note are natural.

The main analytic input is the smooth approximate parametrization
lemma for restricted Pfaffian sets of Binyamini, Novikov and Zak.
We also use the lower bound of Jeronimo and Perrucci for a positive
integral polynomial on a simplex. The argument below gives the
specialized approximation step needed here. It does not claim
a quantitative version for every definable family.

## 1. The induction in ambient dimension

Put $n=2r$. In the estimates below, "polynomial" means bounded
by a fixed power of W after enlarging the exponent. Such powers
can depend on the fixed data. An integer polynomial is admissible
if its degree is polynomial and its coefficient bit lengths are
at most a polynomial times $\log(2T)$. All estimates are uniform
given these degree and bit bounds. There will be at most n
changes of dimension.

Start with the entire space. At an intermediate step work with
an open smooth locus
$$
   M=\{G_1=\cdots=G_{n-d}=0,\quad
        J=\det(\partial G/\partial x)\ne0\},
$$
where the $G_i$ are admissible, x are the $n-d$ pivot coordinates
and y the remaining d free coordinates. Use $J=1$ at the start.
M has polynomially many connected components by the standard
semialgebraic component bound in fixed dimension. For example
one can count components of the real algebraic set with one
extra coordinate t and $Jt=1$, using the sum of squares equation
and the Milnor bound. This also finishes the case $d=0$.

We can count separately the components with at most one point of
(2). At each point z on a remaining component we prove a lower
bound for one of the derivatives of f in local y coordinates.
This puts z very near one of two regular level sets. We project
these to the y space and use the determinant method, with the
rational points themselves in the determinant. It yields at
most
$$
            (W\log(2T))^{O(1)} T^{O(1)/W}                          \tag{4}
$$
nonzero admissible polynomials in y whose zero sets cover all
these points. At each covered point choose a partial derivative
of its polynomial vanishing there with a nonvanishing y-gradient.
Such a derivative exists by taking one order less than the order
of vanishing, and can include the polynomial itself. There are
only polynomially many choices. Append its equation and choose
a new pivot among its nonzero partials. The enlarged determinant
is the old one times that partial, up to sign. Thus d drops by
one. Iterating (4) a bounded number of times gives (3).

## 2. Nonflatness at an integer point

The following details ensure that no uniform transversality
assumption on the real coefficients is hidden in (4).

At an integer point z of M of norm at most T,
$1\le |J(z)|\le T^{\mathrm{poly}(W)}$. In local coordinates
$u=y-y(z)$ write the corresponding point as $Z(u)$,
$Z(0)=z$. There is a holomorphic chart on a complex polydisc
of radius at least $T^{-\mathrm{poly}(W)}$ on which
$\|Z(u)-z\|_\infty\le1$. Indeed on the unit polydisc about z
the first and second derivatives of the G's are bounded by
$T^{\mathrm{poly}(W)}$, as is the inverse pivot matrix at z by
the adjugate formula. For fixed small u the map in pivot
coordinates subtracting that inverse times G is a contraction
on a sufficiently small closed ball about $x(z)$, with
Lipschitz constant at most $1/2$. First take the ball radius
an inverse power of T of polynomial exponent, then the bound
on u a sufficiently smaller such power so that the center
moves by at most half the radius. The holomorphic iterations
converge uniformly and J stays nonzero there.

For any polynomial order m the Taylor coefficients of Z through
that order are rational with polynomial times $\log(2T)$ bits.
For detail, in degree j the common denominator divides
$J(z)^{2j-1}$ for $j\ge1$. In the Taylor expansion of the G's
all nonlinear products contributing at degree j have at least
two factors of positive degree. Their denominators divide
$J(z)^{2j-2}$ by induction. Solving the linear system costs one
further power of J, including in degree one. Cauchy estimates
on the chart bound the numerators.

In the coefficient problem now treat
$\xi=(\xi_1,\xi_2)$ and $b_0,\ldots,b_r$ as real variables.
Use the analytic germs
$$
 \Phi_{\xi,b}(u)=
   \sum_{i=0}^r b_i\exp\big(L_i^\xi(Z(u))-L_i^\xi(z)\big),          \tag{5}
$$
where $L_i^\xi$ replaces $\beta$ by $\xi$. At the true point
$\xi=\beta,\ b_i=c_i e^{L_i(z)}$, this is $f(Z(u))$.
Every Taylor coefficient through polynomial order m is a
polynomial in these **fixed** $r+3$ variables with rational
coefficients of the preceding bit bound and polynomial degree.
This follows by the finite exponential expansion since every
exponent vanishes at zero. For instance a denominator dividing
$m!\,J(z)^{2m}$ suffices.

### 2.1. Exact vanishing to high order

There is a polynomial order $m\ge1$, depending only on the
degree bounds and n, such that vanishing through m in (5)
implies vanishing identically. Here is a proof for clarity.
Take a generic affine line through zero in the u space. Choose
it so that each exponent difference which is nonconstant on
the chart remains nonconstant on the line. Its first nonzero
homogeneous term of positive degree excludes only a proper
algebraic set of directions. The line lift is a smooth local
branch of the algebraic curve given by the G's and $d-1$
linear equations. Take the irreducible complex component of
this germ. Its degree is polynomial by Bézout. If necessary
restrict attention to the components through the point, where
the equations have independent gradients.

Group exponents equal modulo constants on the chart, which
are equal after centering. One exponential per group gives
linearly independent germs on this line by the algebraic
function argument in [Few sums §1](FEW_SUMS.md). Their
Wronskian in the free line parameter is nonzero. One can
also see this last implication by choosing a constant basis
with distinct orders of vanishing and using the Vandermonde
determinant on the orders.

Divide out the product of those exponentials in the Wronskian.
The remainder is a rational function on the lifted curve with
denominator a power of J and numerator of polynomial degree.
Indeed differentiation on the line uses constant derivatives
in the free coordinates, and the pivot derivatives come from
the adjugate formula divided by J. At most r differentiations
of any exponential are needed. At z the denominator is a unit
in the local ring, so Bézout bounds the vanishing order of
the Wronskian by a polynomial, since the numerator is not
identically zero on the component. Replacing a representative
column by any combination with nonzero coefficient on that
column scales the determinant by a nonzero constant. If the
combination vanishes to order h, the determinant then has
order at least $h-r$. This gives the asserted uniform m.
In particular if the Taylor coefficients vanish through m,
the sums of the b's in **all** the groups vanish.

### 2.2. A lower bound with unknown logarithms

Choose a closed dyadic box containing the true parameters in
(5), with endpoints of bit length $\mathrm{poly}(W)\log(2T)$,
sufficiently narrow that everywhere in it

* all proper nonempty sums of b's have absolute value at least
  $T^{-W^a}/2$,
* $|\xi_1 p+\xi_2 q|\ge (c/2)T^{-B}$ for the pairs in (1).

One may use a side length below both $T^{-W^a}/(4r+8)$ and
$cT^{-B-1}/16$, with a further constant factor if needed.
If all Taylor coefficients through m vanished anywhere on
this box, §2.1 would give just one group. The centered
exponents would all be zero on the chart since $L_0^\xi=0$.
By real analytic continuation the linear forms $L_i^\xi$
would be constant on the whole connected component of M.
A second integer point there satisfying (2) contradicts the
second property of the box. This is the only use here of
counting separately the components with at most one solution.

Therefore the sum of squares of the Taylor coefficients is
positive throughout the box. Subdivide the box into simplices
and pull back affinely to the standard simplex. Clearing
denominators costs only $\mathrm{poly}(W)\log(2T)$ bits, by
the fixed number of variables and the polynomial degree bounds.
By [Jeronimo and Perrucci, Theorem 1](https://arxiv.org/pdf/0906.4377#page=2)
the minimum of a positive integral polynomial there has negative
logarithm at most a polynomial in its degree times one plus
its coefficient bit bound, in fixed dimension. Constant
polynomials obey the same conclusion directly. Undoing the
scaling, some Taylor coefficient of $f(Z(u))$ through m at the
true parameters has absolute value at least
$T^{-\mathrm{poly}(W)}$. This estimate did not require any
algebraic independence of logarithms.

## 3. From a large jet to thin sets

We may prescribe any polynomial $E=E(W)$ for the required
proximity $T^{-E}$ of free coordinates. Take a real cube in
the u chart of side scale $\rho=T^{-E'}$ about zero, with
$E'\ge E$ a sufficiently large polynomial. The maximum of
$|f(Z(u))|$ on it is at least $T^{-E''}$ for another polynomial
$E''$. Indeed the degree m Taylor polynomial on the cube,
rescaled to the unit cube, has a coefficient bounded below
by $T^{-\mathrm{poly}(W)}\rho^m$. Interpolation on an equally
spaced tensor grid with $m+1$ nodes per coordinate bounds that
coefficient by $\exp(O_n(m\log(2m)))$ times the maximum
absolute value. The Taylor remainder is at most
$T^{\mathrm{poly}(W)}\rho^{m+1}$ by the holomorphic chart and
Cauchy estimates, as $|L_i(z)|\le F$. Take $E'$ large enough
to make this error at most half the lower bound. The cube
can also be small enough that $|L_i|\le F+1$ throughout.

Once $W^A>E''+5$, the point at the center has absolute
value of f smaller than $T^{-E''}/8$. Choose positive and
negative regular values of f on M with absolute values
between $T^{-E''}/4$ and $T^{-E''}/2$, by Sard's theorem.
These two choices work for all points of this induction
node. By the intermediate value theorem one of the two
level sets comes within $T^{-E}$ of each relevant point in
the **free coordinates**. We can restrict both sets to
the box of radius $2T$ and $|L_i|\le F+1$. Each has dimension
at most $d-1$, and so does its projection to the free
coordinates.

After an affine rescaling onto the unit box the projected
sets are restricted sub-Pfaffian of bounded format and degree
polynomial in W. Indeed the number of variables and equations
is fixed. One can add a coordinate in a fixed compact interval
for each $L_i$, impose its linear equation and use the
restricted exponential there. Equations of large coefficient
height or a real level value do not increase the degrees.
Projection uses only the bounded number of original variables.

## 4. Interpolating the nearby integer points

For the parametrization we use
[Binyamini, Novikov and Zak, *Wilkie's conjecture for Pfaffian
structures*, Lemma 2 in this version](https://www.wisdom.weizmann.ac.il/~dnovikov/Papers/Pfaff_Wilkie.pdf#page=3).
For a projected set of dimension $\mu$ in the unit cube, this
gives $C^s$ maps on $(0,1)^\mu$ with all derivatives through s
bounded by one, whose images are $\delta$-dense in the set.
The number of maps is bounded by a polynomial in the degree,
s and $\log(1/\delta)$, with the format fixed. We apply this
with $\delta=T^{-E}$. Hence each rescaled free tuple of interest
is within $2T^{-E}$ of such an image. When $\mu=0$ each map
contributes at most one possible free integer tuple by grid
spacing for sufficiently large E. A linear equation in one
free coordinate handles that tuple.

Here are details for $1\le\mu<d$. Take integral
$P=\lceil(C_n W)^n\rceil$ with $C_n$ a sufficiently large
constant depending only on n. Put $M_0=\binom{P+d}d$ and take
$s=\lceil1000 n W P\rceil$. Then
$\binom{s-1+\mu}{\mu}\le M_0/2$, increasing $C_n$ if necessary,
since $\mu\le d-1$ and $d\le n$. Split each parameter cube
into cubes of side at most
$$
         l=(100n(P+s+1))^{-3} T^{-1/W} .
$$
The number remains bounded by (4). On each such cube form
the vector of all monomials through degree P on the chart
values. Taylor approximation of this vector through degree
$s-1$ takes values in a single linear subspace of dimension
at most $M_0/2$. The entrywise Taylor error is at most
$(n(P+1)l)^s$, by differentiating the products of at most P
bounded factors along the line segment in the parameter cube.
Evaluating instead at the nearby rescaled integer tuples
costs an additional $2P T^{-E}$ entrywise. For E a sufficiently
large polynomial, the sum of these errors is less than
$$
                    M_0^{-10}(4\lceil T\rceil)^{-10P}.
$$
For precision we may use the affine rescaling
$y\mapsto 1/2 + y/(4\lceil T\rceil)$ throughout.

The determinant on any $M_0$ rows is zero. Indeed expand
by rows into the approximants and their errors. At least
$M_0/2$ error rows are needed. Bounding each term of each
determinant directly gives total absolute value strictly below
$(4\lceil T\rceil)^{-P M_0}$, while any nonzero determinant
on the rational rescaled tuples has at least this magnitude.
Thus the monomial evaluations on each cube have rank below
$M_0$, also when there are fewer rows than columns. In the
original integer y coordinates, signed minors give a nonzero
vanishing polynomial with integer coefficients of bit length
$O(M_0(P\log(2T)+\log M_0))$. Changing from scaled to unscaled
monomials preserves rank. This proves (4).

All polynomial exponents in a node are chosen using only the
input complexity, W and fixed data. In particular the order s
and E in §4 are specified before the level values in §3.
The degrees and coefficient bounds passed to the next node
do not depend on those levels. Choose A large enough for the
finitely many bounds in the dimension induction. This completes
the written proof.

**Scope.** The note uses the identified external theorems,
ordinary algebraic curve theory and real analysis. None of
the analytic estimates here has been checked in Lean. In
particular the elementary separation lemma of FewSums covers
only the final use of a Diophantine inequality, not the
process of finding regular values.
