# An effective cancellation bound with one unrestricted summand

**PROPOSED, CONDITIONAL written theorem.** This is an application of
[OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L252-L266)
at the December 11, 2026 edition. We assume the stated algorithm
including its computation of a proper exceptional set. We do **not**
claim verification of that preprint or the arithmetic tensor comparison
it uses. We use only rational points. Standard resolution of
singularities in characteristic zero and elementary properties of
Weil functions are also used. All logarithms in this note are binary.

Fix a finite set S of places of $\mathbb Q$ including infinity
and two. Let $x$ be a nonzero integer. Take $d\ge1$ nonzero rational
numbers $y_i$ integral outside S. Assume **no nonempty subsum** of
the list $(x,y_1,\ldots,y_d)$ vanishes. Write
$$
 F=x+\sum_i y_i,\qquad H=1+h(x)+\sum_i h(y_i),\qquad
 R=\sum_{\substack{p\notin S\\\exists i:\ v_p(y_i)>0}}\log p .
$$
The height of a reduced rational is the log maximum of its
absolute numerator and positive denominator.

**Theorem.** For any rational $\eta>0$ there is a computable
$C=C(d,S,\eta)$ such that
$$
                  \boxed{v_2(F)\le\log |x|+\eta H+C(1+R).}        \tag{1}
$$
The coefficient of $\log |x|$ before the small error is one.
There is **no** charge for the outside radical of x in R.
A single large summand with arbitrary factorization is important
for the [ordinary parity application](PERIODS.md).
The proof uses logarithmic differential forms on successive exceptional
varieties. A direct application of the preprint only on the original
projective space would leave an uncontrolled algebraic exceptional set.

For example the arithmetic claim applies to
$y_i=z_i2^{a_i}3^{-b_i}$ with $S=\{\infty,2,3\}$ and
arbitrary nonzero signed integral $z_i$. The cost R counts the
outside primes of all the $z_i$ **once** in total. Their full
heights still enter the small term $\eta H$.

## 1. Height convention and reduction in dimension

It suffices to treat a fixed irreducible variety W over $\mathbb Q$
in the torus with coordinates $x,y_1,\ldots,y_d$, on a computable
nonempty open subset. Start with the full torus. Recurse on all
irreducible components of the complement. Components on which
some subsum vanishes can be discarded. An irreducible component
that is not geometrically integral has its rational points in a
proper closed subset, obtained from intersections of geometric
components. Zero-dimensional components are finite and computable.
We may work with geometrically integral W of positive dimension m,
with the same letters for the coordinate functions in its function
field K. This field has constant field $\mathbb Q$.

We make explicit the conventions for computations on a model.
Resolve the projective closure, with the zeros and poles of any
specified finite list of rational functions, on a smooth projective
model V, isomorphic above a retained open subset of W. Use a reduced
simple normal crossings divisor D given by the union of the supports
of those zeros and poles. Remove the supports of effective divisors
being evaluated and the zeros and poles of nonzero combinations and
determinants from the retained open. We can shrink the open set at
any of the finitely many operations in the proof. On it a fixed
projective embedding height of V is at most $C_V H$ by the rational
formulas for the lift. All exceptional images may be replaced by
proper closed sets by taking closures on the isomorphism locus.

Use nonnegative local Weil functions $\lambda_{B,v}$ for effective
divisors B, up to summable bounded errors. Normalize so that
$\sum_v\lambda_{B,v}=h_B+O(1)$ and at good finite primes the
function is the contact multiplicity times $\log p$. In particular
$N^{(1)}(B)\le h_B+O(1)$, and
$$
             \sum_{v\in S}\lambda_{B,v}+N^{(1)}_S(B)
                             \le h_B+O(1).
$$
Here the subscript on the truncated count omits S, with finitely
many more primes omitted if needed. For an inequality of divisors
use the corresponding inequality of local functions up to bounded
errors. For a principal divisor $(f)$ its local function is
$-\log|f|_v$ up to such errors.

For clarity on effectivity, the fixed objects here can use a
projective model and finitely many equations on affine charts.
A finite search for a resolution with the asserted verified
properties also suffices. Choose height presentations by differences
of generated line bundles, with the same presentations for local
functions and sums. The bounded errors are effective. For example
upper bounds on homogeneous evaluation use coefficient norms.
Lower bounds for a base-point-free list follow from identities
placing powers of each homogeneous coordinate in the ideal of
the list modulo the variety's equations, after equalizing degrees.
This is the usual projective Nullstellensatz comparison. The
same calculation compares two presentations, by multiplying
through the auxiliary lists for the negative parts. Integral
identities exclude a computable finite set of primes. One may
enlarge it so divisor supports and rational identities used below
spread out. At the remaining primes a point meeting the support
of a zero or pole of a specified function must have nonunit
value there, provided the function defines a morphism to the
projective line. We arrange this for each specified function
by resolving the graph of the simultaneous map. If this
preparation uses extra exceptional divisors, only the actual
zero and pole supports enter D.

Use Theorem A with a very ample auxiliary height as above.
For any chosen rational $\epsilon>0$ we obtain on a computable
open subset
$$
            h_{K_V+D}\le N^{(1)}_S(D)+\epsilon H+C_\epsilon .       \tag{2}
$$
We have reduced the parameter of the source by the height comparison
factor, and changed log units. The choices of differential forms,
divisor multiplicities and differentiation orders below are made
**before** choosing $\epsilon$ in each dimension. Constants in front
of $\epsilon H$ are independent of that choice.

## 2. An independent coordinate

Suppose x is transcendental over the field generated by the $y_i$.
Choose a transcendence basis $t_1,\ldots,t_{m-1}$ from the latter
coordinates and write $\omega=\bigwedge_j d\log t_j$, allowing an
empty product. Resolve the coordinate functions and F. Use
$D=D_0+E$, with $D_0$ the zero and pole supports of the coordinates,
and E the remaining components, necessarily zeros of F. Put
$$
 \Omega=d\log x\wedge\omega,\qquad
 \Omega'=d\log F\wedge\omega,\qquad
 B=(\Omega)+D .
$$
Both are nonzero logarithmic top forms, since
$\Omega=(F/x)\Omega'$ by dependence of every $dy_i$ on the
$dt_j$. Therefore B is effective and $B\ge(F/x)$ as divisors.
Also $B\ge E$, because $\Omega$ has no pole along E.
In particular $B-E$ is effective. Using (2),
$$
 \begin{split}
  v_2(F/x)
    &\le\lambda_{B,2}+O(1)\\
    &\le h_B-N^{(1)}_S(E)+O(1)\\
    &\le N^{(1)}_S(D_0)+\epsilon H+O_\epsilon(1)\\
    &\le R+\log |x|-v_2(x)+\epsilon H+O_\epsilon(1).
 \end{split}                                                        \tag{3}
$$
The last inequality uses integrality of x and only outside primes.
This gives (1) in the independent case.

## 3. Logarithmic differentiation on the other varieties

Suppose x is algebraic over the field generated by the $y_i$.
Choose a transcendence basis $t_1,\ldots,t_m$ from the $y_i$ and
write $\Omega=\bigwedge_j d\log t_j$. Let $\partial_j$ be the
derivations dual to these forms. They commute by separability and
the corresponding identity on the rational function field of the
basis. Their simultaneous constants are $\mathbb Q$.

Choose a finite list of nonzero rational functions f including
x and all the $y_i$. Other functions in this list will be fixed
in §4. Include only functions regular on the original torus
restricted to W, in fact linear combinations of the coordinates.
Resolve the list. Let $D_0$ consist of the supports of zeros and
poles of the $y_i$ and **only the poles** of x. All remaining
components of D form E. In fact the listed combinations have no
poles away from the poles of the coordinates. Then
$$
 B_0=(\Omega)+D_0\ge0,\qquad
 N^{(1)}_S(D_0)\le R+O(1).
$$
The second inequality uses that x has no denominator outside S.
Since $B_0+E$ represents $K_V+D$, (2) gives
$$
      h_{B_0}+\sum_{v\in S}\lambda_{E,v}
                   \le R+\epsilon H+O_\epsilon(1).                \tag{4}
$$
In particular all the following local error budgets have a small
**total**. Use $B_v=B_0+E$ at $v\in S$ and $B_v=B_0$ elsewhere.

Here are the derivative bounds that we need. For any fixed finite
set of iterated derivations P built from the $\partial_j$, including
the identity, we have
$$
 \begin{array}{ll}
  \log|P f|_v\le\log|f|_v+C_1\lambda_{B_v,v}+O_v(1)
       & (v\in S,\ f\text{ on the list}),\\
  \log|P y_i|_v\le\log|y_i|_v+C_1\lambda_{B_v,v}+O_v(1)
       & (v\notin S),\\
  \log|P x|_v\le C_1\lambda_{B_v,v}+O_v(1)
       & (v\notin S).
 \end{array}                                                        \tag{5}
$$
Here $\log0=-\infty$ and the local constants have finite sum.
To check these bounds, use the logarithmic cotangent bundle for D
at places in S and for $D_0$ elsewhere. In a local basis the
matrix of the $d\log t_j$ is regular and its determinant cuts out
$B_v$. Inverting it expresses each derivation as a regular
combination of logarithmic vector fields divided by this determinant.
A logarithmic vector field differentiates a function whose divisor
is supported on the boundary into that function times a regular
function. This follows from the local monomial times unit expression.

More explicitly, for an iterated derivative of order l, the ratio
$P f/f$ for such a function has poles bounded by $2l B_v$.
At each step one division by the determinant costs $B_v$ and
differentiating its inverse powers can increase the denominator
exponent by one more. Other factors are regular after the indicated
division by f. For x outside S use instead
$(P x)_\infty\le(x)_\infty+2lB_0$, where the subscript denotes
the pole divisor. Indeed the poles of x are in $D_0$ and at all
other divisors the regular function can be differentiated before
division by the determinant. The local height of $(x)_\infty$
is $\log^+ |x|_v+O_v(1)$ by the resolved map to the line, and this
is bounded outside S. These divisor inequalities prove (5).
They can also be checked at the generic points of prime divisors
in local parameters. In particular a high order of vanishing of
the **integer** x at an outside prime has no cost.

## 4. A determinant with one possibly expensive column

For any linearly independent sublist $f_1,\ldots,f_r$ of
$x,y_1,\ldots,y_d$ in K over $\mathbb Q$, choose iterated
derivations $P_j$ so that
$$
                      W_*=\det(P_j f_i)_{j,i}\ne0.
$$
Indeed take the span over K of all rows of derivatives. It is
stable under the individual derivations. A reduced row echelon
basis must have constant entries, since the derivatives of its
rows belong to that span and vanish on all pivot columns.
If the rank were below r this would give a constant dependence
already in the original row. A finite search therefore finds
the rows. Restrict to the open set on which each chosen determinant
is defined and nonzero.

For each such basis use any of the finitely many combinations
$L=\sum_i c_i f_i$ needed below, with rational coefficients not
all zero. Include these linear functions in the list of §3.
All bases, determinants and combinations can be chosen before
resolution by linear algebra and differentiation in K. Put
$$
              A= C_2(R+\epsilon H)+O_\epsilon(1)\ge1              \tag{6}
$$
with a computable $C_2$ independent of $\epsilon$. At each $v\in S$,
$$
 \log |L|_v\ge\max_{i:c_i\ne0}\log |f_i|_v
     -A-\mathbf1_{\{x\text{ is a column}\}}
                      \sum_{w\in S}\log|x|_w.                     \tag{7}
$$
To see this, bound the determinant at all places with (5).
At the selected v replace a maximizing column by L and divide by
its nonzero coefficient. The replacement gains the ratio of
$|L|_v$ to the former column's size. The product formula cancels
all the ordinary $y_i$ column factors globally. Only the x column
can leave a factor, the one displayed in (7). The logarithmic
error is bounded by (4) times a fixed constant, plus the summable
local constants, by expanding the determinant. The determinant
itself has product of absolute values one. This proves (7).

We apply (7) as follows.

* If x is linearly independent of the span of the $y_i$, take x and
  a basis of the latter span. In the expansion of F the x coefficient
  is one. At two (7) gives
  $v_2(F)\le v_2(x)+\sum_{w\in S}\log|x|_w+A\le\log|x|+A$.
* Otherwise use **only** columns from the $y_i$. At the point
  under study order those coordinates by increasing $v_2(y_i)$
  and greedily keep a basis of their rational-function span.
  There are only finitely many orders. Use (7) for the expansions
  of x, the $y_i$ and F in each possible basis.
  For every basis member b appearing with nonzero coefficient
  in the expansion of x,
  $$
          v_2(b)\le h(b)
              =\sum_{v\in S}\log^+|b|_v\le\log |x|+|S|A .          \tag{8}
  $$
  Here the equality uses integrality outside S and the last bound
  uses (7) at **every** place in S. For a member b in the
  expansion of $y_i$,
  $$
                    v_2(y_i)-A\le v_2(b)\le v_2(y_i).             \tag{9}
  $$
  The first inequality is (7) at two. The second follows because
  the expansion of a skipped coordinate uses only earlier members.

  Join basis members that appear together in the expansion of
  some $y_i$. Retain every connected component meeting the
  support of x. By (8)–(9) each retained member has valuation
  at most $\log |x|+(|S|+d)A$. If the expansion of F used none
  of them, then x together with all the $y_i$ supported on retained
  components would have sum zero. Every $y_i$ is supported on one
  component by construction, so this would be a forbidden nonempty
  subsum. Thus the expansion of F uses a retained member and
  (7) gives $v_2(F)\le\log|x|+(|S|+d+1)A$.

Take $\epsilon$ small enough in terms of $\eta$ and the now fixed
coefficient of $\epsilon H$. Equations (3) and (6)–(9), followed
by the dimension recursion of §1, prove (1). The constants are
computable in the sense of the input theorem. This proof does
not give a practicable numerical threshold.

## 5. When every outside prime can be charged

There is a companion with no unrestricted coordinate. Let
$y_1,\ldots,y_d$ be nonzero rationals integral outside S with no
nonempty vanishing subsum. Use H without x, and R counting all
coordinates. Then for a computable C,
$$
     v_2\left(\sum_i y_i\right)
          \le \min_i v_2(y_i)+\eta H+C(1+R).                       \tag{10}
$$
Use the same induction in the torus of these coordinates alone.
On every positive-dimensional variety the argument of §§3–4
applies with no x. Use the greedy basis there. Retain only the
component containing the first member selected, of minimum valuation.
Its basis members have valuation at most $\min_i v_2(y_i)+dA$ by
(9). This component must contribute to the sum by the no-zero-subsum
condition. Now apply (7) without the extra term. The one-term case
is automatic.

For comparison, the determinant in §4 estimates **proximity at the
specified place**, even on the lower-dimensional varieties appearing
in the recursion. This is different from a proposed radical inequality
with coefficient one for arbitrary sums of several integers. For
instance $(2^m+1)^2-2^{2m}-2^{m+1}-1=0$ would violate a naive
height-versus-radical assertion of that type.
