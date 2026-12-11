# A support bound for all maximal minors of a moving unit field

**PROPOSED written theorem.** This extends the two-coordinate support
bound in [Lower rank](../arithmetic/LOWER_RANK.md) to any fixed rank.
It allows arbitrary further dependencies over the same field. The common
factor of the minors must be removed. We compute its contribution using a
torsion module, since simply counting independent translates need not
handle that factor.

The intended application is to the odd equations
\(2^{a_i}x_{i+1}=3x_i+1\) of the ordinary shortcut map. The theorem itself
is arithmetic. It uses the qualitative [p-adic Subspace Theorem,
Schlickewei as stated in Evertse, Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf#page=1),
with exactly one basis of rational forms per place. It gives no
effective period bound.

## Statement

Let the scale \(p\to\infty\) index a sequence, or a subsequence. Work in
a field of sequences modulo eventual equality as in
[Translated equations](../arithmetic/TRANSLATES.md). The finitely many
sequences used here have been stabilized, meaning each rational polynomial
test in the generators is eventually zero or eventually nonzero. In
particular a nonzero element's evaluations are nonzero eventually.

Take a fixed number \(d\ge1\) of algebraically independent sequences of
positive rational units \(u_1,\ldots,u_d\) supported at **2 and 3 only**.
Their logarithmic heights are \(O(p)\). Write
\[
 R=\mathbb Q[u_1^{\pm1},\ldots,u_d^{\pm1}],\qquad K=\operatorname{Frac}R .
\]
For an exponent vector \(a\in\mathbb Z^d\) suppose the following linear
weights exist, passing to a subsequence for the generators if needed.
\[
 b(a)=\lim v_2(u^a)/p,\qquad
 c(a)=(\log_2 3)\lim v_3(u^a)/p .
\]
Let \(z_1,\ldots,z_n\) be fixed sequences of nonzero integers with finite
\(h_i=\lim p^{-1}\log_2|z_i|\). The same result holds for finite upper
limits in this last definition. Write \(r\) for their rank over \(K\).

Choose coordinates in their \(K\)-span and clear a common denominator to
obtain a matrix \(B\in R^{r\times n}\) of column coordinates. Equivalently,
for some independent sequences \(e_1,\ldots,e_r\) over \(K\), one has
\(z_j=\sum_i e_i B_{ij}\). For a size-\(r\) column set \(I\), put
\[
 D_I=\det B_I,\qquad G=\gcd_I D_I,\qquad \Delta_I=D_I/G .
\]
These primitive Plücker coordinates are intrinsic up to one common
nonzero constant times a Laurent monomial. Ignore zero minors. Let
\(b_*,c_*\) be the separate minima of \(b,c\) on the union of their
supports. Then **every** exponent \(a\) of \(\Delta_I\) satisfies
\[
 b(a)\ge b_*,\qquad c(a)\ge c_*,\qquad
 (b(a)-b_*)+(c(a)-c_*)\le\sum_{i\in I}h_i.                         \tag{1}
\]
The two minima need not be achieved by the same exponent. No assumption
is made that any proper subset of the cuts is a preferred basis.

Here is how (1) can be used. Fix \(r-1\) independent columns and apply
the determinant with those columns to each entry of a vector relation.
Divide all determinants by \(G\). This gives scalar Laurent polynomial
identities obeying (1), with the height cost of the fixed columns added
to each remaining entry. A finite list of zero-height auxiliary columns
would recover the cost of a single state. The existence of sufficiently
cheap auxiliary columns in general Collatz layouts is an open issue.

## Filtered Laurent spaces

For a real linear functional \(\alpha\) on exponent space, write
\(\nu(f)=\max_{a\in\operatorname{supp}f}\alpha(a)\) for a nonzero
Laurent polynomial. Put \(\nu(0)=-\infty\). Top parts multiply without
vanishing, so \(\nu\) is additive on products and extends to \(K^\times\).
On columns use the maximum of the coordinate values. For a finite
rational vector space \(U\subset K^r\), let \(w_\alpha(U)\) be the sum
of the filtration jumps, with multiplicity, for the subspaces
\(\{x\in U:\nu(x)\le t\}\). A common denominator for a finite basis
shows there are only finitely many jumps. A basis compatible with the
filtration attains this sum as the sum of its vector weights.

For \(U\subset V\), the induced quotient filtration gives
\(w_\alpha(V)=w_\alpha(U)+w_\alpha(V/U)\). This follows at each level
from the dimension formula. In particular an adapted basis of the
quotient lifts to representatives whose total weight is the difference.
The construction does not require a preassigned basis of \(U\) to be
adapted.

Use the symmetric box \(H_N=[-N,N]^d\cap\mathbb Z^d\), its size
\(m_N=(2N+1)^d\), and the vector space \(V_N\) of columns in \(R^r\)
supported there. Denote the scalar version by \(V_N^{(1)}\).

### Weight change under a square matrix

For \(A\in\operatorname{GL}_r(K)\), one has
\[
 w_\alpha(AV_N)-w_\alpha(V_N)
       =m_N\nu(\det A)+O_A(N^{d-1}).                                 \tag{2}
\]
All constants in the argument may also depend on the fixed weights.
To prove the formula put \(d_A(U)=w_\alpha(AU)-w_\alpha(U)\).
Both \(A\) and \(A^{-1}\) shift vector weights upwards by at most a
fixed constant in their respective directions. This bounds the change
of each ordered filtration jump by that constant, also on any induced
quotient under \(A\). Thus for nested spaces the difference of the two
\(d_A\) values is bounded by a constant times their codimension.

Multiplying a space by a nonzero scalar of \(K\) leaves \(d_A\)
unchanged. For a second invertible matrix \(D\), clear its denominators
by one such scalar. The cleared image of \(V_N\) and \(V_N\) itself
lie in \(V_{N+C}\), both of codimension \(O_D(N^{d-1})\). Consequently
\[
 d_{AD}(V_N)=d_A(V_N)+d_D(V_N)+O_{A,D}(N^{d-1}).
\]
Diagonal and permutation matrices satisfy (2) exactly. A shear is
conjugate to its inverse by a diagonal sign change preserving weights
and \(V_N\). Its displacement is therefore \(O_A(N^{d-1})\), by the
last equation applied to the shear and its inverse. Gaussian
elimination over \(K\) now gives (2). This argument permits cancellations
in the determinant's top terms.

## Accounting for the common divisor

Put \(M=\sum_j R B_j\subset R^r\), where \(B_j\) denotes column j, and
\(W_N=M\cap V_N\). For the three weights
\[
                       \alpha_\infty=b+c,\quad\alpha_2=-b,\quad\alpha_3=-c
\]
we claim
\[
 \sum_v w_{\alpha_v}(W_N)
      =m_N\sum_v\nu_{\alpha_v}(G)+o(N^d).                             \tag{3}
\]
In particular discarding just \(O(N^{d-1})\) boundary vectors without
tracking their weights would be insufficient. One vector there can
have weight of order \(N\).

### Comparing two quotients on polytopes

Let \(C=R^r/M\), and let \(C'=R/(G)\). For any bounded full-dimensional
rational polytope \(P\subset\mathbb R^d\), let \(F_{NP}C\) be the image
in \(C\) of the columns supported in \(NP\). Use the scalar definition
for \(C'\). We show that both dimensions are \(O_P(N^{d-1})\) and
\[
          \dim F_{NP}C-\dim F_{NP}C'=o_P(N^{d-1}).                    \tag{4}
\]

First take a lattice polytope \(P\) with zero in its interior. The spaces
\(F_{NP}R\) give an increasing multiplicative filtration. Its graded
Rees ring \(\bigoplus_{N\ge0} F_{NP}R\,t^N\) is noetherian. Indeed,
write a lattice point of \(NP\) as a nonnegative real combination of
the vertices, with coefficients summing to \(N\). Subtracting their
integer parts leaves a lattice point at an integral level smaller
than the number of vertices. These finitely many small levels and the
vertices generate the ring, so the Hilbert basis theorem applies.
The analogous Rees module for \(C\) is generated by the coordinate
vectors at level zero.

There is a finite prime filtration of \(C\) with successive factors
\(R/\mathfrak p\). For completeness, in each remaining nonzero
quotient choose a nonzero element whose annihilator is maximal among
annihilators of nonzero elements. Its annihilator is prime, since
multiplying the element by a factor outside the annihilator cannot
enlarge that ideal. Adjoin its cyclic submodule and iterate.
Noetherianity prevents an infinite ascending chain. Every prime here
is nonzero because a nonzero maximal minor annihilates \(C\) by the
adjugate identity.

On every factor the induced filtration is bounded above and below by
fixed shifts of the ordinary quotient filtration. In fact the induced
Rees modules of the submodules and successive factors are submodules
and quotients of a finite module over the noetherian Rees ring. In a
factor, the generator \(1\) occurs by some fixed level, which gives the
lower inclusion. A finite homogeneous generating list, expressed as
residue classes of fixed Laurent polynomials, gives the upper inclusion.
Dimensions add on the filtration at each level.

For \(\mathfrak p=(f)\) with \(f\) irreducible, the scalar quotient
dimension counts the lattice points in \(NP\) minus those in
\[
             \{a:a+\operatorname{Newt}(f)\subset NP\}.
\]
Here \(\operatorname{Newt}(f)\) is the convex hull of its exponent
support. The count follows from additivity of the extreme support
weight in each facet direction under multiplication by \(f\). Translate
the support by a monomial so it contains zero. In a description of
\(P\) by primitive integral outward facet normals, the difference is
the union of a fixed integral number of layers along each facet. Its
size is \(c_f(P)N^{d-1}+O_P(N^{d-2})\). Indeed, each parallel lattice
layer at fixed depth has the leading lattice volume of that facet. To see this,
translate by a fixed integral vector of the required normal coordinate,
then only a bounded strip along the lower-dimensional faces changes.
Covering the facet by fundamental cells of its induced lattice gives
the volume term, with \(O_P(N^{d-2})\) cells touching those faces.
Pairwise overlaps of distinct facet strips are of that same error
order or empty for large \(N\). In dimension one the difference is
eventually constant. Fixed shifts of \(N\) preserve this leading term.

Every remaining prime contains an irreducible \(f\) and an element
\(g\notin(f)\). Multiplication by \(g\) is injective on \(R/(f)\) and
takes level \(N-L\) to level at most \(N\) for fixed \(L\). Its image
dies modulo \(\mathfrak p\). The dimension on this factor is therefore
at most the difference of the scalar quotient dimensions at those
levels, hence \(o(N^{d-1})\).

For each irreducible \(f\), the multiplicity of \(R/(f)\) in the filtration
is the length of \(C\) localized at \((f)\). All other factors disappear
there and the surviving ones have length one. Over the discrete
valuation ring \(R_{(f)}\), Smith reduction gives this length as the
sum of valuations of the invariant factors, that is
\(\min_I v_f(D_I)=v_f(G)\). The same calculation for \(C'\) gives
exactly that multiplicity. This proves (4) for the lattice polytopes
under consideration, with a common leading term at order \(N^{d-1}\).

For general rational \(P\) choose a rational interior point \(x\)
and dilate \(P-x\) by a fixed integer to a lattice polytope. Translate
\(NP\) by a lattice vector within bounded distance of \(-Nx\). This
changes neither dimension because a Laurent monomial acts invertibly.
The translated body lies between two dilates of the lattice polytope
with integer levels differing by \(O_P(1)\), since zero is interior.
The common leading term just proved and monotonicity give (4).

### From the dimension comparison to weights

For a rational weight \(\alpha\), the filtered dimension of the image
of \(V_N\) in \(C\), at weight at most \(Ns\), is the dimension in (4)
for \(P=[-1,1]^d\cap\{x:\alpha(x)\le s\}\). The analogous statement
holds for \(C'\). Use rational thresholds strictly between the extreme
weights of the unit box, and use the full box for the final dimension.
The zero functional has zero total weight and needs no partition.

On a fixed rational partition of mesh at most \(\epsilon\), replacing
each quotient weight by its interval endpoint times \(N\) makes an
error \(O(\epsilon N^d)\) by the full-box dimension bound. The two
resulting sums differ by \(o_\epsilon(N^d)\) by (4). Letting the mesh
go to zero proves equality up to \(o(N^d)\) of the total quotient
weights. The assertion extends to real \(\alpha\), since changing the
functional by at most \(\epsilon\) on the unit box shifts each ordered
quotient weight by at most \(N\epsilon\) by filtration inclusion.

Now the full boxes have total weight zero, by symmetry. The scalar
kernel \((G)\cap V_N^{(1)}\) has a basis of \(G u^a\), where the
allowed exponents form the box inset by the support of \(G\).
This basis is filtration-adapted at every place, by multiplicativity
of each extreme weight. The box has \(m_N+O_G(N^{d-1})\) points.
On adding weights over places, the shifts \(a\) cancel and each basis
element contributes \(\sum_v\nu_{\alpha_v}(G)\). Subtracting quotient
weights from full-box weights therefore proves (3).

## Applying the Subspace Theorem

For each place \(v\) choose any independent column set \(I_v\) of size
\(r\). Write \(h_{i,\infty}=h_i\) and \(h_{i,2}=h_{i,3}=0\). The latter are upper bounds, valid
for all integers and exact for integers coprime to six. We show
\[
        \sum_v\nu_{\alpha_v}(\Delta_{I_v})
                 \le \sum_v\sum_{i\in I_v}h_{i,v}.                   \tag{5}
\]
Fix a large box before letting \(p\) grow. The evaluation of a vector
\(w\in W_N\) is \(\sum_i e_i w_i\) at the current sequence point.
This is injective as a map to the sequence field by independence of
the \(e_i\). The \(e_i\) have logarithmic heights \(O(p)\) because they are
given by inverting a fixed basis matrix on the corresponding \(z_i\).
Use of rational functions here costs at most \(O(p)\), since the
unit generators have that height and all nonzero fixed denominators
are eventually nonzero.

Choose \(C_0\) large enough that all matrices \(B_{I_v}\) send
\(V_{N-C_0}\) into \(W_N\). At each place begin a rational basis with
the images of its monomial-coordinate basis. Their evaluations are
precisely \(u^a z_i\), \(a\in H_{N-C_0}, i\in I_v\). If
\(U_v=B_{I_v}V_{N-C_0}\), (2) gives the following upper bound on
the limiting upper logarithmic cost of these evaluations at \(v\),
divided by \(p\).
\[
 w_{\alpha_v}(U_v)+m_N\left(\sum_{i\in I_v}h_{i,v}
                  -\nu_{\alpha_v}(D_{I_v})\right)+O(N^{d-1}).
\]
Complete by lifts of an adapted basis of \(W_N/U_v\). Each such lift
\(w\) has limiting upper local cost at most
\(\nu_{\alpha_v}(w)+C_1\) for a constant independent of \(N\), by the
height bound on the \(e_i\) and the triangle inequality. Coefficients
and the number of terms are fixed when passing to this limit. There
are only \(O(N^{d-1})\) lifts. Thus the same displayed bound with
\(W_N\) replacing \(U_v\) applies to the full basis.

Adding over places and using (3) gives the bound
\[
 m_N\left(\sum_v\sum_{i\in I_v}h_{i,v}
          -\sum_v\nu_{\alpha_v}(\Delta_{I_v})\right)+o(N^d).
\]
If (5) fails, fix \(N\) large enough that this is strictly negative.

Take any one fixed rational basis of \(W_N\) as coordinates. Each
place's selected basis provides independent rational forms in those
coordinates. Their product of absolute values is exponentially small
in \(p\). The coordinates have logarithmic height \(O_N(p)\). Since
every vector belongs to \(M\), it is a Laurent polynomial combination
of the original integer-valued columns. A fixed common rational
denominator, depending on \(N\), therefore makes every coordinate an
S-integer. Its cost in the product is bounded independently of \(p\).
Clearing powers of two and three does not change that product. Dividing
out the remaining common integer gcd can only decrease it. The
primitive integer vector still has maximum absolute value at most
\(2^{O_N(p)}\), and its dimension is at least two for large \(N\).

The cited theorem now gives finitely many proper rational subspaces.
One is met infinitely often, contrary to stabilization and independence
of the coordinate basis. This proves (5). Taking \(I_2,I_3\) to attain
the two global minima and \(I_\infty=I\) proves (1).

## Scope

The proof first fixes the sequences and field dimension, then the
translation box, then takes the asymptotic limit in the original
sequence. It requires no bound on the orders of the common factors.
It does require the number of original columns and unit generators
to be fixed. Applying the bound to an increasing number of independently
specified cut states would need an additional uniform argument.
