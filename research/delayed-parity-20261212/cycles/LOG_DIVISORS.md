# A uniform lower bound on the heights of products at shifted dates

**PROPOSED written proof.** This uses no December 11 preprint.
It uses the classical Subspace Theorem through
[NONCONCENTRATION](NONCONCENTRATION.md) and its inputs.
For a primitive positive odd cycle write
\[
 2^{a_i}x_{i+1}=3x_i+1,\qquad
 P=\sum_i a_i,\qquad g=\gcd(P,p),\qquad s=\min_i x_i
\]
with odd period p. Assume
\[
     s\longrightarrow\infty,\qquad
     \#\{i:x_i\ge4s\}=o(p),\qquad p\ge s^{1/3-o(1)} .               \tag{1}
\]
The numerical period bound for arbitrary cycles uses the external
statement \(\mu(\log_2 3)\le3\)
in [Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11),
which we have not independently verified. All logs are binary.

## 1. Statements

Take any fixed number m of **distinct** shifts \(h_j\bmod p\).
Set \(X_j=x_{i+h_j}\) at a common date i. For a nonzero rational
in lowest terms put \(H(A/B)=\max(|A|,|B|)\). Given a fixed finite
set S of rational primes, write
\[
             L_S(u;X)=\sum_{\ell\notin S}
                  \left|\sum_j u_j v_\ell(X_j)\right|\log\ell
              \qquad (u\in\mathbb R^m),
\]
summing over primes.

**Uniform lower bound.** There exists \(c_m>0\) such that outside
\(o(p)\) dates
\[
        \boxed{\displaystyle
            L_S(u;X)\ge c_m \|u\|_\infty\log s
                      \quad\text{for every }u\in\mathbb R^m .}     \tag{2}
\]
In particular these m states are multiplicatively independent even
modulo rational S-units. For any \(\epsilon_s>0\) tending to zero,
also outside \(o(p)\) dates,
\[
 \boxed{\displaystyle
   H\left(\prod_j X_j^{a_j}\right)>\epsilon_s\sqrt s
                     \quad\text{for every }0\ne a\in\mathbb Z^m .} \tag{3}
\]
The exceptional proportions are uniform over choices of the shifts.
The set of excluded dates may depend on the shifts but is common
to **all the exponents**. There is no restriction on the sizes
of the exponents, and no separation hypothesis on the shifts beyond
distinctness. In particular, for any \(\omega_s\to\infty\),
\[
    \sup_{0<h<p}\#\{i:\gcd(x_i,x_{i+h})\ge\omega_s\sqrt s\}=o(p).
                                                                    \tag{4}
\]
Indeed away from marks an offending pair makes (3) fail for
\((1,-1)\) with \(\epsilon_s=4/\omega_s\).

**Polynomial version.** Instead take one or more **fixed**
nonconstant integral polynomials irreducible over \(\mathbb Q\)
at each shift. At a given shift these polynomials must be pairwise
nonproportional. Suppose in this version that
\[
    \operatorname{dist}(h_j-h_k,(p/g)\mathbb Z)\to\infty
                           \quad(j\ne k).                          \tag{5}
\]
Statements (2) and (3) hold for the whole vector of polynomial
values, with the dimension and the positive constant in (2)
adjusted to this fixed list. All values are nonzero eventually.
In §5 we deduce a description of **all multiplicative relations**
for arbitrary shifts when \(g=1\), including short branch identities.

The idea for (3) is local. A bounded monomial of small height has
to agree **exactly** at two nearby good dates once the relative
binary clocks agree. We propagate this equality along a line.
To pass from bounded to arbitrary exponents we round an approximate
real dependence among the prime valuations.

## 2. A fixed monomial cannot often have height \(o(\sqrt s)\)

We prove both versions together. Use \(X=(X_j)\) for the underlying
states, and Y for the values under test. In the first version they
are the same. For a fixed nonzero integer exponent list b, put
\[
              R(X)=\prod_\alpha Y_\alpha^{b_\alpha}=A(X)/B(X),
\]
where A,B are products of powers of the indicated polynomials,
or of the individual variables for raw states. Let w be the sum
of the exponents times the corresponding degrees.

Suppose \(H(R(X(i)))\le\epsilon_s\sqrt s\) on a positive proportion
of dates along a subsequence. Discard all dates marked in any
column. The remaining \(|Y_\alpha|\) are comparable to s to the
corresponding degree, with fixed constants. Thus
\(\log|R(X(i))|=w\log s+O(1)\). This forces \(w=0\), since w
is integral and \(|\log |R||\le \log H(R)\). In particular the
monomial has bounded magnitude throughout the retained dates.

As in [MULTICOLUMN §§1–2](MULTICOLUMN.md), pass to a dense subset
I on which all return maps have the same scalar on every coordinate.
For clarity, the ratios \(X_j/X_1\) at the retained dates have
logs equal to \(\{(h_j-h_1)P/p\}\) plus bounded integers up to
\(O(p/s)\). Fix the integer per coordinate. The log ratio change
along any pair of these dates is \(O(p/s)\) and also equals the
difference of the two total clocks up to \(O(p/s)\), by the
ordinary recurrence. The clocks agree since \(p/s=o(1)\) by
[GROUPED](GROUPED.md).

For any fixed \(T\), a transition of length \(1\le t\le T\)
between these dates therefore has the form
\[
     \Phi(X)=\lambda X+2^{-a}C,\qquad
     \lambda=3^t 2^{-a},\qquad U=C/(2^a-3^t).                     \tag{6}
\]
Here \(U\) is the center. Every coordinate of C is a positive
carry. All these maps range over a fixed finite set since
\(a\le 2t+3\) by the starting height. On such a return,
\[
                    R(\Phi(X))=R(X)+O_T(1/s).
\]
Indeed each polynomial of degree d changes by a factor
\(\lambda^d(1+O_T(1/s))\) by comparing leading terms, and
\(w=0\). Distinct rationals of heights at most
\(\epsilon_s\sqrt s\) are separated by at least
\(1/(\epsilon_s^2 s)\). Thus for every sufficiently large s
we have the **exact equality**
\[
                           R(\Phi(X))=R(X).                       \tag{7}
\]
This works with fixed T of any required size.

### Extending (7) to a line

Use the minimal evaluation-span construction of
[MULTICOLUMN §2](MULTICOLUMN.md#2-recovering-algebraic-invariance-from-a-dense-set)
for polynomials of degree at most \(\deg A+\deg B\).
In detail, shrink I along a subsequence so that its rational
evaluation span in that degree has the smallest possible dimension
among subsets of positive lower density along subsequences.
Write \(|I|\ge\epsilon p\). Choose T large enough in terms of
\(\epsilon\). Discard from I the first dates of any short pattern
of m words whose first-date evaluations span less than those
of I. This discards \(o(p)\) dates by minimality and finiteness
of the patterns. Write \(I'\) for the remaining set.

Let V be the common zero set of the polynomials of the indicated
degree bound vanishing on \(X(I)\). Every map (6) of a pattern
between dates of \(I'\) sends V into V by pulling defining
polynomials back and using the span equality. Also
\[
                   A(\Phi(X))B(X)-A(X)B(\Phi(X))=0
                              \qquad(X\in V),                     \tag{8}
\]
since the polynomial has the required degree and vanishes at
all first points of its pattern by (7).

There is at least one remaining short pair. In the polynomial
version we also need, for one chosen factor with nonzero exponent
in column j, a map for which this polynomial has a root different
from \(U_j\). This is automatic for degree at least two.
For degree one, the argument in MULTICOLUMN §3 ensures that
the \(U_j\)'s are not all the same when T is sufficiently large.
Indeed otherwise every represented gap t would be a multiple
of a single rational return period d with \(t\ll d^\nu\)
for a fixed finite \(\nu\) by the clock bound. Then any T
consecutive dates would have \(O(T^{1-1/\nu})\) remaining hits,
contrary to the positive fraction. For raw states each \(U_j\)
is nonzero by the positive carry, so any map suffices.

Fix such a map. For any \(X\in X(I')\), restriction of R to
\[
                          U+z(X-U)                               \tag{9}
\]
is constant as a rational function of z. To see this, (8) holds
at every iterate of X by \(\Phi\), hence at \(z=\lambda^n\)
for all nonnegative n. The cross-multiplied polynomial identity
in z therefore holds identically since these parameters are
distinct. Both restricted polynomials are nonzero at \(z=1\).
Thus the rational function satisfies \(R_*(\lambda z)=R_*(z)\)
identically. A nonconstant rational function cannot have this
property since a nonzero finite point not a pole would then
give infinitely many points in one fiber.

In the raw case each nonconstant coordinate on (9) has one zero.
Constancy of the product forces equality of two such zeros from
distinct columns of opposite exponent signs. Thus
\[
                       X_k/U_k=X_j/U_j .
\]
Here \(X_j\ne U_j\) for large s since the centers are bounded.
This is one of finitely many fixed ratios on distinct shifts,
contrary to [NONCONCENTRATION (1)](NONCONCENTRATION.md).

In the polynomial version take the root \(\alpha\ne U_j\) chosen
above. It must match a root \(\beta\) from another column k,
since distinct irreducible factors in the same column have no
common root. Hence
\[
                (\alpha-U_j)(X_k-U_k)=(\beta-U_k)(X_j-U_j).
\]
Again there are finitely many lines, all excluded on a positive
fraction by [NONCONCENTRATION (4)](NONCONCENTRATION.md)
and (5). If there is no other column, the required root match
itself is impossible. This completes the proof for fixed b.

## 3. From bounded products to all exponents

Write n for the number of entries of Y and choose a constant
\(C_0\ge1\) with \(\log |Y_j|\le C_0\log s\) off marks.
For raw states one may use 2. Put
\[
     L(u;Y)=\sum_\ell\left|\sum_j u_jv_\ell(Y_j)\right|\log\ell
\]
over all primes. Choose an integer \(Q>16n C_0\). For every real
u with \(\|u\|_\infty=1\), simultaneous approximation by the
pigeonhole principle gives \(1\le t\le Q^{n-1}\) and
\(b\in\mathbb Z^n\) with \(\|tu-b\|_\infty\le1/Q\).
Use one coordinate of absolute value one, and partition the
fractional parts of the remaining coordinates into cubes of
side \(1/Q\). In particular b is nonzero and belongs to a
fixed finite set.

If \(L(u;Y)<(16Q^{n-1})^{-1}\log s\), then
\[
 \log H\left(\prod_j Y_j^{b_j}\right)
     \le L(b;Y)
     \le tL(u;Y)+Q^{-1}\sum_j\log|Y_j|
     \le \tfrac18\log s .
\]
Here the first inequality uses prime factorization of a rational
number in lowest terms. By §2 the finitely many possible b
give only \(o(p)\) such dates. Homogeneity proves (2) for empty S.
For integer a, \(L(a;Y)\le2\log H(\prod Y_j^{a_j})\).
Thus (2) already gives (3) for \(\|a\|_\infty>16Q^{n-1}\),
while §2 handles the finitely many remaining exponents.

## 4. Removing any fixed set of primes

For any fixed nonconstant integral polynomial F and fixed prime
\(\ell\), we have \(v_\ell(F(x_i))=o(\log s)\) in proportion.
Here this means every fixed positive fraction of \(\log s\)
is exceeded at \(o(p)\) dates. We give the short argument since
it requires no radical estimate.

Choose a fixed integer J larger than 200 times one plus the
maximum absolute value of a complex root of F.
On any fixed-length unmarked word of length \(t>J\), its affine
map T sends no root of F to another. Indeed every prefix clock
satisfies \(1/4\le2^{A_j}/3^j\le8\) by the product identity,
so the carry divided by \(3^t\) is at least \(t/12\), impossible
for a root transfer. Thus \(F(X)\) and \(F(T(X))\) are coprime
over \(\mathbb Q\). Their values at the start have bounded gcd
by a polynomial Bézout identity with denominators cleared.

If a positive fraction of dates had large valuation, some two
would be separated by more than J but at most a fixed length L
with an unmarked intervening path. For instance take the
\((J+1)\)-st following hit, use the average bound on the sum
of these gaps and discard the \(O(LM)\) starts meeting a mark,
where \(M=o(p)\) counts marks. Only finitely many such words
are possible, contradicting the bounded gcd. This argument
also works for 2 and 3.

For fixed S the omitted part of L on unit vectors is bounded
by the sum of these individual valuations times their log primes.
It is smaller than \((32Q^{n-1})^{-1}\log s\) except on \(o(p)\)
dates. This proves (2) with \(c_m=(32Q^{n-1})^{-1}\) in the raw
case and with the analogous list-dependent constant for Y.

## 5. All shifts when the clock is coprime to the period

Here assume \(g=1\), for instance every state less than \(8s\)
under the other conditions of (1). Take the list of irreducible
polynomials, shifts and S as in [CATALOG](CATALOG.md).
The multiplicative classification (1) there and its bounded
branch explanation (3) now follow **without the Vojta assumption**.
The near-full radical and private-prime estimates there still
use that assumption.

Indeed, along any proposed violating sequence for either assertion,
pass to a subsequence on which each pair of shifts has either a
fixed bounded signed cyclic difference or cyclic distance tending
to infinity. The bounded-difference relation partitions the shifts
into classes. In each class choose an earliest representative
so that the other dates are fixed nonnegative offsets from it.
These choices are possible for large p by lifting the bounded
differences to ordinary integers. The representatives satisfy (5).

Except on \(o(p)\) dates, all the bounded intervening windows are
unmarked. Fix one of the finitely many word patterns on these
windows. In this pattern every value is the evaluation of an
irreducible polynomial \(F_j(T_j(X))\) in its representative,
where \(T_j\) is a fixed rational affine map of the actual path.
Group proportional polynomials at a representative. Their ratios
are S-units by comparison of leading coefficients since each
slope is in \(\langle2,3\rangle\). For each group choose a
primitive integral representative polynomial, differing from
each member by a rational S-unit. Indeed, after clearing a
power of two, the content divides the leading coefficient,
which is supported on S.

Apply (2) in the polynomial version to the selected representatives.
They are multiplicatively independent modulo S-units except on
\(o(p)\) dates. This holds for each of the finitely many patterns,
regardless of how frequently it occurs. Thus the groups are
exactly the equivalence classes of CATALOG, and every relation
is obtained by summing the exponents in each group to zero.
Two grouped polynomials give exactly (3) of CATALOG by cancelling
the common initial affine substitution. The root bound in §4,
using the roots of the whole list, bounds the remaining word
length **independently of the subsequence**. This proves both
claims by contradiction.
