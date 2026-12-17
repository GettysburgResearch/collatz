# A real gap excludes a torus parametrization of six offsets

**Proposed written theorem, including an integer certificate.** Use
the sequence setting of [Six Square §2](../words/SIXSQUARE.md) after
the surface reduction. Thus six comparable dates on simple positive
odd trajectories have normalized coordinates
\[
 Y_i=2^{A_{n_i}}x_{n_i}/(3^{n_i}X),\quad M_i=1-Y_i,
 \qquad 0\le i\le5,\quad n_5=N .
\]
They are generic on an irreducible rationally defined surface V
containing the full diagonal. The product of the six \(M_i\) is
a square in its function field. Take the diagonal selection as in
[Diagonal §1](DIAGONAL.md), or the ultrafilter version of
[Sparse §1](../words/SPARSE.md). We require the following mild
quantitative detail of this selection. For any fixed rational
polynomial F nonzero on the generic diagonal,
\[
                      \log_2|F(Y)|=o(N).                         \tag{1}
\]
Indeed at each launch the coordinates approach the same limit, and
for any fixed finite list of these polynomials one first skips the
finitely many launches having a forbidden limit. One then takes
dates sufficiently late depending on the launch so the finitely
many nonzero values at the limit have negligible log size and
each evaluation has at least half the corresponding absolute value.
This can be required for every tuple under consideration in a
doubling interval.

Let K and L be the fields of rational sequences of respective log
heights \(o(N),O(N)\) with respect to a nonprincipal ultrafilter,
as in [Kodaira](../words/KODAIRA.md). Suppose that the six
coordinates are algebraic over K with any finite list of units
outside two and three adjoined, the units belonging to L.
Assume Kodaira §§1–3 and rational EffectiveSubspace.
Then **every real gap has log size zero in the limit**, that is,
\[
                       -\log_2(Y_j-Y_i)=o(N)\quad(i<j).           \tag{2}
\]
In particular if the coordinates also have a positive limiting
real gap weight, they cannot be jointly algebraic over these units.
The theorem applies directly to Laurent polynomial representations
over K using only the EffectiveSubspace input beyond the surface
and trajectory hypotheses.

## 1. Reduction to a common polynomial

Use the weights \(K_i,L_i,H_i,m_{ij}\) of [Hilbert](HILBERT.md),
dividing binary logs by \(H_*=(\log_2 3)N\) before taking limits.
By Kodaira, after choosing multiplicatively independent generators
modulo \(K^*\) and rounding fixed fractional powers of the units as
there, the \(Y_i\) are Laurent polynomials over K in independent
rational units. Distinct monomials have independent evaluations
over K.

For a monomial w write
\[
 a(w)=\lim v_2(w)/H_*,\quad
 b(w)=-\lim(\log_2 3)v_3(w)/H_*,\quad
 \rho(w)=b(w)-a(w)=-\lim\log_2|w|/H_*.
\]
These are additive weights. A nonzero sum of distinct monomials
with coefficients in K has limiting order at each of two, three
and infinity equal to the minimum of the corresponding individual
orders, using negative log absolute values. Indeed for two or more
monomials the projective height of the vector of monomials is
\(\asymp H_*\), since a ratio has positive limiting height. Keep
the coordinate frames at the other two places and replace a
maximal coordinate at the given place by the sum, taking the
coefficient vector as the new row. Excess cancellation would give
an exponentially small unnormalized product by the unit property.
As in [Simplex §1](../words/SIMPLEX.md), rational EffectiveSubspace
then gives a linear dependence over K.

Consequently every term in \(Y_i\) has
\[
                 K_i\le a(w)\le b(w)\le L_i,
\]
and some term has \(\rho=0\). The minimum \(\rho\) for
\(Y_j-Y_i\) is \(m_{ij}\). Let \(B_i\) be the sum of the terms
of \(Y_i\) with \(\rho=0\). The tuple B satisfies every equation
of V by taking the weight-zero part. By (1) it satisfies no
rational polynomial relation nonzero on the diagonal, since
\(Y_i-B_i\) is zero or exponentially small in the real absolute
value. If two \(B_i\) are distinct, they are algebraically independent
over the rationals. Otherwise remove all factors of their difference
from a polynomial relation, contradicting this property. Then B
is generic on V by dimension two, so all pairs are distinct and
(2) follows. We must exclude just the case of one common B,
where all gap weights are strictly positive.

For the rest of the proof use two formal variables T and Z. Replace
each monomial w in the six polynomials by
\[
                           w T^{a'(w)} Z^{\rho'(w)}
\]
where w in front is its actual value in the ordered field L.
Here \(a',\rho'\) are integer weights approximating a and
\(\rho\) after division by a common positive scale D. More
precisely take a sequence of approximations by rational linear
forms preserving all ties, strict comparisons and comparisons to
zero on the finite sets of monomials in use. This is possible by
density in a rational linear subspace. Clear denominators by D.
We will divide degree inequalities by D and let the approximation
error tend to zero. In particular we can require all ties and
comparisons of \(b=a+\rho\) as well.

The resulting polynomials \(Y_i(T,Z)\) specialize to \(Y_i\) at
\((1,1)\). Their product \(\prod_i(1-Y_i(T,Z))\) is a polynomial
square over L. Indeed the rational square identity is preserved by
this substitution, since a denominator nonzero at the sample is
nonzero at \((1,1)\). A polynomial which is a square in the fraction
field is a polynomial square by unique factorization. The restriction
\(Y_i(T,0)\) is the same polynomial \(B(T)\) for all i. Its
degree divided by D is at most \(L_0+o(1)\), and its order at zero
divided by D is at least \(K_5-o(1)\). Thus
\[
                        K_5\le L_0.
\]
The number of simple roots of \(1-B(T)\), divided by D, is at least
\[
                         S-o(1),\qquad S=2K_5-L_0 .               \tag{3}
\]
Indeed with degree l and order k of B, the repeated roots cost
at most \(l-k\) in total excess by the derivative, hence at most
\(2(l-k)\) in total multiplicity. All roots are nonzero.

## 2. Paired branches at the simple roots

For each simple root \(\tau\), over an algebraic closure of L,
the six equations \(Y_i(T,Z)=1\) give six unique formal branches
\(T_i(Z)\) with constant term \(\tau\), by the formal implicit
function theorem. They are paired with equal branches. Indeed
each factor has this one simple root above \(\tau\), and the product
is square over the Laurent series field. The pairing can depend on
\(\tau\).

Write \(m_i=m_{i,i+1}\) for \(0\le i<5\). The order in Z of a
difference \(Y_j-Y_i\) corresponds to \(m_{ij}\), with the
correspondence given by the chosen integer weights. Its leading
coefficient is a nonzero polynomial with value positive at T equal
to one. In fact the original difference is positive and the leading
terms dominate all later terms in real absolute value by §1.
More generally at any Z degree corresponding to weight t, the
coefficient in \(Y_j-Y_i\) is supported on a T exponent interval
with endpoints at least \(D(K_i-o(1))\) and at most
\(D(L_j-t+o(1))\). Thus when nonzero its number of nonzero roots
divided by D is at most
\[
                    W(i,j,t)+o(1),\qquad W(i,j,t)=L_j-K_i-t.     \tag{4}
\]
If \(Y_j-Y_i\) starts in Z degree d, the branches agree through
degree \(d-1\). Their degree d difference is the corresponding
polynomial coefficient at \(\tau\) times the common nonzero
factor \(-1/B'(\tau)\). This follows by subtraction and Taylor
expansion. In applying (3) and (4) below we always take the
approximation limit.

Put \(m=\min(m_0,m_2,m_4)\). Call the pair \((i,i+1)\) for
\(i=0,2,4\) active if \(m_i=m\), and let I collect the active
endpoints. Truncate the branches through the Z degree corresponding
to m. Inactive pairs can be deleted since their truncations agree.
The branches left must still be paired after truncation.

First treat gaps **between** successive active pairs with weight
smaller than m. Recall \(m_{ij}=\min_{i\le l<j}m_l\) by positivity.
For two active pairs starting at i and j with \(i<j\), a smaller
intervening weight \(g=m_{i+1,j}<m\) gives
\[
 S\le W(i,i+1,m)+W(i+1,j,g),\qquad
 S\le W(j,j+1,m)+W(i+1,j,g).
\]
Indeed unless the first coefficient at the intervening gap vanishes
at \(\tau\), the two groups are separated before degree m, so each
active pair must match internally. The checker weakens g here to
its lower bound \(.37L_{i+1}-T_j/100\) from §4.

For three active pairs, put \(g=m_1,h=m_3\). If
\(g<\min(h,m)\) the first pair is separated from the others
except at zeros of the first intervening coefficient. This gives
\(S\le W(0,1,m)+W(1,2,g)\). Similarly \(h<\min(g,m)\) gives
\(S\le W(4,5,m)+W(3,4,h)\). If \(g=h<m\), the first pair can
cross to either of the other two, and likewise for the last. Hence
\[
 \begin{split}
 S&\le W(0,1,m)+W(1,2,g)+W(1,4,g),\\
 S&\le W(4,5,m)+W(3,4,g)+W(1,4,g).
 \end{split}
\]
The clock check excludes all these cases.

## 3. Cubics for the remaining matchings

Now all gaps between successive active pairs have weight at least
m. Write \(A_i(T)\) for the coefficient of \(Y_i(T,Z)\) at the
Z degree corresponding to m, taking zero if necessary. For active
endpoints the lower Z coefficients agree, so the multiset of
\(A_i(\tau)\) on I must be paired at each simple root. In the
ordered field L their values \(A_i(1)\) are nondecreasing on I
and increase strictly across each active pair. This follows by
the leading coefficient sign in §2.

For any endpoint i whose polynomial differs from all the other
active polynomials, the possible partners give
\[
               S\le\sum_{j\in I,\ j\ne i}
                        W(\min(i,j),\max(i,j),m).                 \tag{5}
\]
For one or two active pairs apply (5) to the first and last
endpoints, which are always distinct from the other entries.
For three active pairs, if an intervening gap has weight greater
than m, the two adjacent polynomials at this gap coincide. Delete
this duplicate pair, doing so at both intervening gaps if applicable.
Apply (5) with I replaced by the surviving set, whose entries are
now all distinct, to every survivor. These cases are excluded by
the clock check.

There remain three active pairs with all five gaps of weight m.
All six \(A_i(1)\) are strictly increasing, so (5) holds for all i.
At a six-tuple \(x\) write the quadratic form
\[
 Q_{ij}(x)=3x_i^2+2x_i x_j+3x_j^2
       -2(x_i+x_j)\sum_{l\notin\{i,j\}}x_l+
          \left(\sum_{l\notin\{i,j\}}x_l\right)^2
             -2\sum_{l\notin\{i,j\}}x_l^2 .
\]
The cubic \((x_i-x_j)Q_{ij}(x)\) vanishes on every paired
six-tuple. Indeed if \(x_i\ne x_j\), the other four entries are
\(x_i,x_j,u,u\) in some order and substitution gives zero.
Thus for each \(i=0,2,4\) the polynomial
\[
                      (A_i-A_{i+1})Q_{i,i+1}(A)
\]
vanishes at every simple root.

At least one of \(Q_{01}(A),Q_{45}(A)\) is nonzero. To check
this take \(x_i=A_i(1)\) and put \(u=x_1-x_0>0\),
\(v=x_5-x_4>0\). The quadratic is unchanged by translating all
six entries by the same constant. Translate to \(x_1=0\).
Then \(Q_{01}\ge 3u^2-v^2\), since the last two terms with
only \(x_4,x_5\) give \(-v^2\), and inserting successively
\(x_3,x_2\) increases that expression. In fact inserting a new
nonnegative y no larger than the sum s already present adds
\(2sy-y^2\ge0\). Reversing order and changing signs gives
\(Q_{45}\ge 3v^2-u^2\), proving the claim.

All six \(A_i\) have exponents in the interval from
\(DK_0\) to \(D(L_5-m)\), up to \(o(D)\) errors. If any of the
three quadratics is the zero polynomial, the lower endpoint can
be increased to \(DK_1\) and the upper reduced to \(D(L_4-m)\)
with the same error convention. Indeed only \(A_0\) could have
an exponent strictly below the lower bounds for the other five,
and only \(A_5\) could exceed all their upper bounds. Such an
extremal monomial would contribute its square with nonzero
coefficient to the quadratic, with no possible cancellation.

Accordingly set \(B_*=W(0,5,m)\) if all three quadratics are
nonzero, and \(B_*=W(1,4,m)\) otherwise. At every index i with
nonzero quadratic the cubic is nonzero. Its number of nonzero
roots is bounded by its exponent width, giving
\[
           S\le 3B_*,\qquad
           S\le 2B_*+W(i,i+1,m).                                 \tag{6}
\]
Here the second bound uses (4) for the linear factor. There
are only finitely many choices of vanishing quadratics, so one
may keep the choice fixed on a subsequence of the approximations.

## 4. The clock check

The [checker](check_laurent.py) uses 17 nonnegative variables
\(L_i,K_i,m_j\), with \(0\le i\le5\) and \(0\le j\le4\).
In each row the expression is at most zero. The common rows,
written here as inequalities, are
\[
 \begin{gathered}
   K_5\le L_0,\quad K_i\le L_i,\quad T_i=100K_i-63L_i\ge0,\\
   L_i\le L_{i+1},\quad T_i\le T_{i+1},\quad
   37L_i-T_{i+1}\le100 m_i,\quad m_i\le L_i-K_i.
 \end{gathered}
\]
These follow from §1 and the ordinary clock bounds of
[Cubic §1](../words/CUBIC.md), using \(1/\log_2 3>.63\).
For a general gap the lower bound is
\(100m_{ij}\ge37L_i-T_j\).

A mask with bits numbered from zero specifies the active pairs,
bit r corresponding to the pair starting at \(2r\). The checker
requires their m weights to be minimal and equal, allowing ties
among the other pairs as a relaxation. Cases named cross, first,
last and both are the smaller intervening gaps in §2. Cases named
direct and drop use (5) with the endpoint choices in §3. Finally
in the cubic cases a bit specifies a nonzero quadratic in the
same pair order, using (6) and (5). The possible bit masks are
\(1,3,4,5,6,7\), since mask 2 and the empty mask were excluded.

For each case the [certificate](laurent.json) gives an integer
combination of rows with positive multipliers. The checker adds
them and verifies the result is a positive multiple of \(L_5\)
alone. This contradicts \(L_5=1\). The calculation verifies 21
cases with 221 terms. It uses neither a prime-order decomposition
nor any additional independence hypotheses.

## 5. Two nearby sextuples sharing two dates

Here is one consequence in the setting of [Sparse](../words/SPARSE.md).
Assume also [Path](../words/PATH.md) at all the dates under
consideration. Take two distinct exceptional square sextuples along
the same selected sequence of trajectories, both satisfying the
surface hypotheses above. Suppose they share at least two dates
and their ordered dates and clocks differ by \(o(N)\) column by
column. A column i moves if \(n'_i\ne n_i\) in the ultrafilter.

If the first tuple has any \(m_{ij}>0\), all six \(H_i\) are
strictly positive, and the moving vectors \((K_i,L_i)\) are
positive rational multiples of a single vector. In fact both
tuples together have transcendence degree two even over K.

To see this, there are at least three moving columns. Otherwise
their nonempty symmetric difference has at most four dates
with negligible square support by the two exact square identities,
contradicting Path. Any shared pair is algebraically independent
over the rationals by the diagonal and strict increase. Thus the
joint field of the two tuples over the rationals has transcendence
degree two, since both tuples are algebraic over that pair. Let G
be their joint field over K, of transcendence degree at most two.

For each moving column, \(E_i=2^{A_{n_i}}3^{-n_i}\) belongs to G
by [Sparse (3)](../words/SPARSE.md), since \(Y'_i-Y_i\) is a
nonzero multiple of \(E_i\) over K. Each such unit is transcendental
over K by its height. If G had transcendence degree one, all the
coordinates would be algebraic over K with just this unit adjoined,
contrary to (2). For the same reason G cannot contain two units
outside two and three multiplicatively independent modulo \(K^*\),
since they would be algebraically independent by Kodaira §2.
It follows that all moving units are commensurable modulo \(K^*\).
Their limiting orders at two and three give the proportionality.

Every pair in the first tuple is independent even over K, since
both tuples together are algebraic over each such pair and G
has transcendence degree two. If a moving vector had equal
components, all the moving ones would. Their states would then
have logarithmic heights \(o(N)\), making their coordinates
multiples of commensurable units over K, impossible for a pair.
If any other state had logarithmic height \(o(N)\), its
corresponding unit would belong to G and have equal positive
limiting weights at two and three. It would be independent
modulo \(K^*\) of a moving unit, also impossible. This proves
the consequence.
