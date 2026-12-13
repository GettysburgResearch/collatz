# A multiplicative relation on inverse paths with arbitrary prescribed roots

**PROPOSED written theorem, source-qualified.** We use
[CURVATURE (1)](CURVATURE.md), the grid comparison
[JOINT (5)](../sampling/JOINT.md), and their inputs. The result
concerns actual infinite paths conditional on ordinary positive
real roots. The final section explains the distinction from
an ordinary forward orbit assertion.

For a prescribed positive odd integer y use the inverse law
$\mathbb Q_y$ in [VERTICAL (1)](../sampling/VERTICAL.md).
With inverse one dates $L_i$ the series
$$
                       \sum_{i\ge1}3^{i-1}2^{-L_i}
$$
has real value y almost surely and ternary value Z. Condition
on $Z-y$ being a trit unit. Write $U=Z-y$ under this conditional
law, and $\mu_y$ for its distribution on $G=\mathbb Z_3^\times$.
We normalize Haar probability on G to mass one.

## 1. A pointwise assertion

Take **any** four positive odd integers $y_1,\ldots,y_4$,
with repetitions allowed, and put
$$
       C_i=\{a\in G:y_i+a\ne0\bmod3\}.
$$
The four independent units have product with continuous density,
strictly positive at **every** $a\in C_1 C_2 C_3 C_4$, zero
elsewhere. More precisely on that set,
$$
 \Pr\{U_1U_2U_3U_4\equiv a\bmod3^n\}
    =\frac{g(a)+O_{A,\mathbf y}(n^{-A})}{2\cdot3^{n-1}},\qquad
                       \min_{C_1 C_2 C_3 C_4}g>0                    \tag{1}
$$
for every fixed A. For each such a there is a law on paths with
$$
                        \boxed{\prod_{i=1}^4 (Z_i-y_i)=a}         \tag{2}
$$
**exactly in the ternary integers**, under which every pair
of paths is absolutely continuous relative to its independent
law. In particular, any four individually conull requirements
and all six pairwise conull requirements can be imposed at once.
The requirements may even be chosen after specifying a.
The resulting four paths are not asserted to be independent.

For example, take all four real roots equal to 1. Every ternary
unit in $1+3\mathbb Z_3$ is such a product on individually and
pairwise typical paths. If all four roots are multiples of three
the assertion covers the entire unit group. This gives the range
under a nonlinear operation even though, individually, one unit
decodes its entire path and its root by VERTICAL.

## 2. A primitive frequency estimate on each fibre

First take the mixture of odd roots with masses $2f(y)$, where
f is the real stationary density of JOINT, and condition this
mixture on the unit event. Its probability before conditioning is
$2/3$. Write $X_b$ for the positive odd inverse state after b
gaps, including $X_0=y$. As in [POWER (2)](../sampling/POWER.md)
one has the following exact sampling formula at depth r. Draw
$x=c/3^r$ from all positive odd unit numerators with masses
$3 f(x)/3^r$. Then
$$
           U\equiv-2^{-L_r(x)}c\bmod3^r,\qquad
                    X_b=S^{r-b}x\quad(0\le b\le r),              \tag{3}
$$
where $L_r(x)$ is the **forward** elapsed time from x. In
particular the inverse state retains its whole path to the root.
For characters of G of conductor $3^r$,
$$
       \boxed{\displaystyle
        \sup_{|F|\le1,\ b\le r/2}
             |\mathbb E \chi(U) F(X_b)|\ll_A (1+r)^{-A}}         \tag{4}
$$
for every A. We may select a whole inverse cylinder through b
gaps, or an arbitrary collection of such cylinders.

Here is the reason we can use the **unweighted** exponential
estimate despite the limited regularity of f. Set
$h=\lfloor r/100\rfloor$ and $n=r+h$. Instead start with the
uniform odd unit numerators at depth n in $(0,2]$ and apply
h odd steps. At depth r the result is within $O_A(r^{-A})$
in sum norm of the law of x above by JOINT (5) with starting
density $\frac12 1_{(0,2]}$. For the unit restriction use the
exact equivalence of units before and after these steps from
[SIGNED (5)](SIGNED.md). This restricts the comparison and
multiplies its error by at most $3/2$.

If the initial numerator is a and the h gaps use time l,
then $a\equiv2^l c\bmod3^r$. Hence in the replacement sample
the character in (3) is exactly
$$
                 \chi(-a)\chi(2)^{-L_n(a/3^n)} .
$$
Everything but $\chi(a)$, including $X_b=S^{n-b}(a/3^n)$,
is a bounded mark of the state and time at $\lfloor r/3\rfloor$
odd steps, since $n-b$ is at least that large. CURVATURE
proves (4). No regularity of the mark in its integer
arguments is needed.

An individual root has positive mass under the mixture.
For example in the first inverse gap choose g sufficiently
large with $2^g y-1$ prime to three. This has positive weight
by the formula of VERTICAL and positivity of f. Thus
$$
                |\widehat\mu_y(\chi)|\ll_{A,y}(1+r)^{-A}.        \tag{5}
$$
The same estimate holds for measures restricted to a specified
finite prefix, by taking r sufficiently large in (4).
The support of $\mu_y$ is exactly $C_y=\{a:y+a\ne0\bmod3\}$.
Necessity follows from the first term of the series. For
sufficiency prescribe $y+a$ modulo any $3^k$. Any unit residue
can be realized by the first k gaps with all real remainders
positive. Inductively for k equal to one choose the parity of
a sufficiently large gap. For larger k choose the first gap
g so that $2^g(y+a)\equiv4\bmod9$, possible since 2 generates
the units modulo 9. The new target $(2^g(y+a)-1)/3$ is a unit
modulo $3^{k-1}$. The real remainder $(2^g y-1)/3$ is positive
for g large and the same argument applies there. Each finite
prefix so constructed has positive probability by VERTICAL.

## 3. Two and three factors

The sum of squared Fourier coefficients through conductor $3^r$
is $O_y((1+r)^2)$ for each root. Indeed at depth r the law of
$c\bmod3^r$ in (3) is bounded by a constant times uniform,
using $f(x)\ll(1+x)^{-2}$. The contribution with a particular
clock t to the density of U relative to uniform has the same
upper bound by rotation. Its squared norm is thus at most a
constant times the probability of that clock. The sum of these
norms is $O(1+r)$, by Cauchy–Schwarz with weights $(1+t)^{-2}$
and the second moment bound in [TRIADIC (5)](../sampling/TRIADIC.md).
Restricting to the root costs at most a fixed factor in the
density. This proves the claim by finite Parseval. The same
bound holds under any further restriction of the measure,
without renormalization.

Consequently the product of **two** independent units has an
$L^2$ density. At each conductor use (5) on one factor and the
squared norm bound on the other. The squared norms of the
tails above level n are $O_{A,\mathbf y}(n^{-A})$ for every A.
For **three** factors the Fourier series converges absolutely
with the same arbitrary-power bound on its absolute tail.
Use (5) once and Cauchy–Schwarz on the other two. Finite Fourier
inversion on each quotient and uniform convergence identify
the continuous density, say $g_3$. Its support is the product
of the three supports by continuity of multiplication and
compactness. Thus its positive locus is relatively open and
dense on that support. It need not be assumed positive everywhere.

For **four** factors the density
$g(a)=\int g_3(a/u)\,d\mu_{y_4}(u)$ is strictly positive on
the claimed support. Indeed the sets $C_i$ are full unions
of cosets modulo three. For $a\in C_1C_2C_3C_4$ the intersection
of $a/C_4$ and $C_1C_2C_3$ contains an entire such coset.
It meets the positive locus in an open set. Its inverse
image has positive $\mu_{y_4}$ measure. Compactness gives the
minimum in (1), and the Fourier tail bound gives the error.

## 4. Simultaneous typicality on the exact fibre

Fix a in the indicated support and condition the independent
law on the congruence at level n. Split the four indices
into any two pairs. Let $\nu$ be the independent path law
on the first pair and W the product of its two units, with
$L^2$ density h. The other pair product has $L^2$ density k.
Write $k_n$ for its conditional average on cosets modulo
$3^n$. The first pair has density relative to $\nu$ equal to
$$
            \frac{k_n(a/W)}{g(a)+O_{A,\mathbf y}(n^{-A})}.
$$
This converges in $L^1(\nu)$ to $k(a/W)/g(a)$, since the
unnormalized difference costs at most
$\|h\|_2\|k_n-k\|_2$ by invariance of Haar measure.
The convergence is uniform in a on the support.

Realize paths as sequences of positive integer gaps with
the product topology. All pair marginals converge in total
variation, so the joint laws are tight by taking a product
of compact sets for the four marginals. Any weak subsequential
limit has the claimed absolutely continuous pair marginals.
Each finite congruence event is closed since its truth depends
only on finitely many gaps. Thus the limit satisfies every
congruence and proves (2). Properties of probability one such
as the prescribed real sums hold by the marginal conclusion.

**Boundary.** The product relation holds for ternary differences
on four inverse paths. There is no interchange here of real
and ternary multiplication for their infinite sums. In particular
(2) gives no equality of four ordinary forward orbits, or
terminal status for the ordinary integer represented by a.
