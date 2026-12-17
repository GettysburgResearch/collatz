# A zero-or-linear estimate for six offsets modulo all powers

**Proposed written theorem, including an integer certificate.** Assume
the inputs of [Path](../words/PATH.md), [SixRank](../words/SIXRANK.md)
and [Absolute](ABSOLUTE.md), the latter in bounded degree for fixed
prime powers. The proof also uses [Surface](SURFACE.md) for the
three-dimensional square case. All logs are binary.

There are absolute constants \(c_*>0\), \(D<\infty\) and finitely many
exceptional odd positive launches X. For each other X and all sufficiently
large N at that launch, take a set I of at most six distinct positive
dates with maximum N, a modulus \(k\ge2\), and integer coefficients
with \(k\nmid B_N\). Put
\[
  \mathcal S=\sum_{\substack{q\text{ prime},\ q\nmid6X\\
              k\nmid\sum_{i\in I}B_i v_q(C_i)}}\log_2 q ,
 \quad g=\gcd(k,(B_i)_{i\in I}),\quad m=k/g,\quad b_i=B_i/g .
\]
Then
\[
                    \boxed{\mathcal S=0\quad\text{or}\quad
                              \mathcal S\ge c_*N .}                 \tag{1}
\]
In the zero alternative all of the following hold.

* There are exactly six dates, each at least \(\eta N\) for an
  absolute \(\eta>0\). The reduced modulus satisfies \(2\le m\le D\),
  and every \(b_i\) is coprime to m.
* With \(M_i=1-2^{A_i}x_i/(3^iX)=-C_i/(3^iX)\) we have the exact
  rational power identity
  \[
                             \prod_{i\in I}M_i^{b_i}\in\mathbb Q^{*m}.
                                                                    \tag{2}
  \]
  For m equal to two, in particular, the unweighted product of
  the six integer offsets is a square.
* The ordered tuple of the six \(1-M_i\) belongs to a **finite list
  of rational algebraic surfaces** containing the entire diagonal and
  projecting dominantly to every coordinate pair. The list may be
  chosen so that (2), with the same coefficient residues modulo m,
  holds in the function field of the corresponding surface.

The constants and the list are ineffective. The theorem does not
exclude the exact relations of the zero alternative.

## 1. The sequence and its locus

Reduce first by [Frame](FRAME.md). Its proof supplies D and
\(\eta\), excludes fewer than six dates or any nonunit reduced
coefficient from the small-support case, and imposes the stated
comparability of the dates. For these statements one can take any
sufficiently small positive lower-bound constant in (1). For the
nonunit claim, apply Path modulo a prime dividing m and a reduced
coefficient, using the latest surviving date, of size at least
\(\eta N\). By primitivity some coefficient survives. Reduce
the \(b_i\) themselves to their residues between 1 and \(m-1\).
Both (2) and the congruence under test are unchanged.

Enumerate the possible marked surfaces over \(\mathbb Q\).
The marking specifies m, the six reduced residues and a rational
function giving the mth root in (2). Use only surfaces with the
diagonal and projection properties in the statement. At a sampled
point count a match to this marking only on an open set where the
root has a well-defined nonzero value. Such a match forces
\(\mathcal S=0\), since away from \(6X\) the prime orders of
\(M_i\) and \(C_i\) agree.

Suppose that no finite list and no positive lower-bound constant
suffice for these conclusions. At stage h take infinitely many
launches admitting arbitrarily late tests with \(\mathcal S<N/h\)
and no match among the first h markings. Discard finitely many
launches as above. Eventually periodic launches can be excluded
for large h by the uniform positive lower bound of
[Private §2](PRIVATE.md), since a prime occurring once only in
the terminal offset counts whenever \(k\nmid B_N\).
Use the selection of [Diagonal §1](DIAGONAL.md) and
[Five §1](../words/FIVE.md) on the remaining launches. In particular
at stage h avoid the first h polynomials over the rationals nonzero
on the generic diagonal. Each excludes only finitely many launches
when dates can be taken arbitrarily late there. We may arrange
\(\log X=o(N)\) and \(N\to\infty\).

Pass to a subsequence with m and the six residues fixed, generic
on an irreducible locus over \(\mathbb Q\) of the normalized
coordinates. It contains the full diagonal and projects dominantly
to each pair, since the two increasing coordinates at any pair are
distinct. Label the dates by \(0,\ldots,5\) in increasing order
from here on, and use \(Y_j,M_j,L_j,K_j,H_j,m_{ij}\) as in
[SixRank](../words/SIXRANK.md). In particular \(L_5=1\).
Every prime occurring exactly once across the six offsets outside
\(6X\) violates the congruence since all reduced coefficients
are units. Thus [SixRank](../words/SIXRANK.md) gives only two
possibilities. The locus has dimension two, or the last five
coordinates have dimension two and the first one is transcendental
over them.

## 2. Excluding dimension three

Fix a prime \(p\mid m\). The p-support has negligible weight,
since a violation modulo p violates the reduced test. For comparison
modulo p we may replace each \(b_i\) by its least nonnegative residue
modulo p, which leaves the pth-power class unchanged. In dimension
three the product \(P=\prod M_i^{b_i}\) is not a pth power in the
rational function field. Its order in the free variable at
\(M_0=0\) is \(b_0\), coprime to p. For \(p\ge5\) this contradicts
[Absolute (1)](ABSOLUTE.md), since \(\gamma^3<4\).
For \(p=2\) it is the product with all coefficients odd. The last
five coordinates and the one free coordinate give precisely
[Surface](SURFACE.md), a contradiction. If \(p=3\),
[Absolute (2)](ABSOLUTE.md) yields
\[
                    500L_i\le367L_{i+1}\quad (0\le i<5).           \tag{3}
\]
We exclude this possibility by the integer check in §4.

## 3. Recovering the entire reduced modulus on a surface

We now have a surface, with rational function field F. Suppose
\(P\notin F^{*m}\). For some prime power \(p^u\mid m\) it is not a
\(p^u\)-th power there, since powers for coprime exponents can be
combined by Bézout. Take the largest \(v<u\) such that
\[
                    P=V^{p^v},\qquad V\in F^* .
\]
Then V is not a pth power in F. At the sampled points the primes
for which the order of V is not divisible by p have negligible
weight. Indeed outside \(6X\) such primes are detected by the test
modulo \(p^{v+1}\). The rational values V are defined on a dense
open set.

The comparison [Absolute (1)](ABSOLUTE.md) applies with V in
place of P for the pth-root comparison. For clarity the following
are all the changes to its proof.

* The vector multiplier is now U with \(U^p=V\), of degree at most p
  over the rationals at the samples. Its field again has log
  discriminant \(o(N)\) by the negligible p-support. The denominator
  away from two and three has weight zero since
  \(U^{p^{v+1}}=P\).
* At two, U approaches a \(p^{v+1}\)-th root of unity.
  Adjoin all those roots of unity to the fields, a fixed extension
  still giving bounded degrees and negligible log discriminant by
  the generator argument in Absolute. Use the Taylor polynomial of
  \(P^{1/p^{v+1}}\) with constant term 1 times the matching root
  of unity. All Taylor coefficients before that multiplication are
  rational. The local maps still have rank at most \(\dim R/I_s\)
  at cutoff s, and the list of forms remains fixed.
* In the geometric pth-power case for V, write
  \(V=c(G/H)^p\) as in Absolute, with c not a rational pth power.
  For a chosen local branch \(\zeta S_s\) approximating U, use
  the quotients by \(G-H\zeta S_s/\alpha\) with \(\alpha^p=c\).
  Here the conjugacy needed for the rank bound is that of the
  coefficients \(\zeta/\alpha\), which need not follow just from
  irreducibility of \(T^p-c\). In the present situation \(v\ge1\)
  and \(p=2\) never lead to this difficulty with a negative-square
  constant times a square, since that would make P a
  \(2^{v+1}\)-st power in F. More generally, the local branch
  of V itself is \(\zeta^p S_s^p\), and V is rational at two.
  For odd p, the only p-power root of unity in \(\mathbb Q_2\)
  is 1, so \(\zeta^p=1\). For \(p=2\) it is 1 or \(-1\).
  These facts follow also from the absence of a nontrivial
  odd-order root of unity or a square root of \(-1\) in
  \(\mathbb Q_2\). Since V tends to the chosen root of unity
  in a fixed finite local extension, the root lies in
  \(\mathbb Q_2\) by closedness. Thus \(\zeta/\alpha\) ranges over
  the p roots of \(T^p-\zeta^p/c\), irreducible over
  \(\mathbb Q\). Indeed the only extra possibility,
  \(p=2\) and \(\zeta^p=-1\), requires \(v\ge1\) and
  \(-1/c\) is not a rational square by maximality of v.
  This proves the same quotient bound by conjugacy.

For \(p\ge3\) the result contradicts \(p\le\gamma^2<3\). For
\(p=2\), (1) of Absolute gives the .587 spacing of Hilbert §3.
By [Path §1](../words/PATH.md) this forces primes occurring once
across the six labels to have positive limiting weight, also
impossible. Thus \(P\in F^{*m}\). Choosing a rational root gives
one of our enumerated markings, eventually matched on its open set
by genericity. This contradicts the selection and proves the claims,
subject to the cubic check next. When \(m=2\), all residues are one.
The factor \(X^6\) is a square and the offsets are prime to three,
so (2) implies both that the sum of dates is even and that the
integer product is a square.

## 4. The cubic certificate in dimension three

Assume \(p=3\) in §2 and retain the spacing bound (3).
Multiply the six coefficients modulo three by a common unit so that
the last is \(-1\). The other five coefficients are \(\pm1\) and are
specified by their subset of positive signs. At a prime q put
\(a_i=v_q(C_{n_i})\). Outside a set of negligible weight the sum of
the signed orders is zero modulo three.

Use the convention of [Cubic §3](../words/CUBIC.md). Each row below
contains a part evaluated at \((a,0)\) to be summed over q with
weight \(\log_2 q/H_*\), plus the part at \((0,T)\) added just once,
where \(T_i=100K_i-63L_i\ge0\). To display the rows write
\[
            k_i=63a_i+T_i,\qquad h_i=37a_i-T_i.
\]
The following rows have nonpositive total value:
\[
 \begin{array}{ll}
   t_i : T_i-T_{i+1}, & r_i : 500a_i-367a_{i+1},\\
   A_{ij}: 100(a_0+a_i+a_j-1)_+-37a_j+T_0
                                         & (1\le i<j\le5),\\
   E_{ij}: 100(a_i+a_j-1)_+-h_i-h_j+z    & (i<j),\\
   G_{ij}: 100\min(a_i,a_j)-100a_j+k_i+z & (i<j).
 \end{array}
\]
The first two rows are clock monotonicity and (3). For the third
use the excess estimate on the independent triple \(0,i,j\)
in [SixRank (2)](../words/SIXRANK.md). For E and G use the pair
bounds before estimating the real gap as in Cubic (2). Here z is
any lower estimate for \(100m_{ij}\) in the conventions below.

The remaining rows w use one monomial or a pair with disjoint
nonempty supports, encoded by a vector v. For \(b=1,\ldots,\max |v_i|\)
take the exponent row \(u_b\) with entries
\({\bf1}_{v_i=b}-{\bf1}_{v_i=-b}\).
If there are two, require at least one to have nonzero sum and
the first nonzero entry of
\[
             c=(\textstyle\sum u_2)u_1-(\textstyle\sum u_1)u_2
\]
to be odd. For one monomial put \(c=u_1\). With f denoting the
first nonzero index, the w row is
\[
             \sum_b k_{f(u_b)}
             -100\,{\bf1}_{\exists b:\ u_b\cdot a\ne0}+z .
\]
The monomial estimate is exactly [Five §3](../words/FIVE.md).
The proof there applies to any fixed number of labels. In brief,
the torus image contains the curve of the diagonal. In the
two-monomial case dependence would force \(M^c=1\), impossible at
two by the odd first exponent. In either case each monomial tends
to 1 at two to the indicated clock order. When \(\sum c_i=0\) the
balanced product tends to 1 at infinity with gain at least the
gap between its first and last active labels. Rational abc for one
monomial and the two-coordinate Vojta argument of Five give the
nonpositive row value. Set z to zero if c is unbalanced. Otherwise
the relevant pair for the gap consists of the first and last
nonzero indices of c.

For any row with relevant gap from i to j the last flag has the
following meaning.

* Flag 0 sets \(z=0\).
* Flag 1 sets \(z=37a_i-T_j\).
* In a case with suffix s, flag \(s+1\) is allowed for \(i\ge1\)
  and sets \(z=37a_s-T_{s+1}\).

The latter cases correspond to a choice of \(1\le s\le4\)
minimizing the consecutive gap weight among the **last five**
dates. Every gap among those dates has at least this weight,
since the real differences are sums of positive differences.
The ordinary lower bound for each gap is \(100m_{ij}\ge37L_i-T_j\)
as in Cubic (1).

The file [sixpower.json](sixpower.json) contains positive integer
combinations of the rows for every positive-sign subset. A key
without suffix covers all choices of s, and otherwise the four
suffixes cover them. The standard-library [checker](check_sixpower.py)
verifies the tags, coverage and the two assertions for each
combination below.

* At \(a=0\) and T any standard basis vector the value is
  nonnegative.
* At \(T=0\), on every order block consisting of two opposite
  signs or three equal signs, the value is at least \(a_5\).
  Repetitions are allowed.

Every good order multiset splits into such blocks, by removing
opposite pairs first. At a bad prime the same procedure leaves
at most two entries uncovered. All the local rows at \(T=0\)
are superadditive in a, since minimum and positive excess are
superadditive and the support indicator is subadditive. The
uncovered entries cost negligible weight with these finitely
many fixed rows. On summing we obtain a value at least
\(L_5=1\), contradicting the nonpositive bound.
The checker covers 38 certificates, 257 terms, 1255 order blocks
and 228 clock columns.
