# A restriction on the ratios of many sparse binary congruences

**PROPOSED written theorem.** We give an elementary way to use
many examples at the *same* height. The examples need not have
the same exponents, be consecutive on a trajectory or even come
from a trajectory. [Lags](LAGS.md) gives the cycle applications.

Write \(\log=\log_2\). A unit here means a positive rational
\(2^a3^b\) with integer exponents. Fix \(C\ge2\), let H be
large and take \(1\le k\le H\), \(1\le L\le H\), with
\[
                         L\ge C_0 k\log(2k)                     \tag{1}
\]
for a sufficiently large absolute \(C_0\).
For a finite nonempty indexed list of M positive integers
\(z_i\le2^H\), suppose each has an approximation
\[
 v_2\left(z_i+c\sum_{j=1}^{k_i}\sigma_{ij} 2^{a_{ij}}3^{b_{ij}}\right)
     \ge 2H,\qquad
 k_i\le k,\quad |a_{ij}|,|b_{ij}|\le CH,\quad
 \sigma_{ij}\in\{-1,1\}.                                       \tag{2}
\]
The same positive integer c is used throughout. Allow order
infinity at zero. Use the real numbers
\[
                      w_i=2^{-d_i} z_i\in[1,2]
\]
for any integers \(d_i\) with this property.
Partition all ordered pairs \((i,j)\) into Q classes so that in
each class the left indices i are distinct and the ratios
\(w_j/w_i\) lie in an interval of length \(2^{-L}\). For example,
a cover of the ratios by q intervals of that length permits
\(Q\le q\mu\) such classes, since for a fixed left index each
interval allows at most \(\mu\) right indices for large L.
Let \(\mu\) be the maximum number of the \(w_i\), with their
multiplicities, in an interval of length \(2^{-L/4}\).
Then
\[
 \boxed{\quad
 \frac{M}{\mu H}\le
  \max(2,Q/M)^k\,2^{O_C(k^3\log(2k)+
               k^2\log(2H/L)+k^2\log\log(4H))}.\quad}            \tag{3}
\]
In particular, for a list of separated values with a ratio set
covered by \(O(M)\) such intervals, it is hard to have
\(M\gg H\) with few terms in each congruence. For example, if
\(M\ge H^{1+\tau}\), \(\mu=O(1)\), \(Q=O(M)\) and
\(L\asymp H\), then
\[
                k\gg_{C,\tau} (\log H/\log\log H)^{1/3}.
\]
Here and below implicit constants may also depend on specified
fixed comparison bounds.

The proof first puts many of the w in the rational span of fixed
columns of units. Then a large number of comparable ratios of the
w must arise from comparable ratios in a *single* column. The
argument requires a uniform bound for unit equations in a bounded
box. We prove the bound we need directly. There is no use of a
quantitative Subspace Theorem or of a linear forms in logarithms
estimate.

## 1. A bounded box of units

For \(n\ge2\) and real \(R\ge2\), consider an equation
\[
                  \sum_{j=1}^n A_j u_j=0
\]
with nonzero rational coefficients and units of exponents bounded
in absolute value by R. Restrict to solutions with no vanishing
proper nonempty subsum. Up to a common factor, their number is at
most
\[
               2^{O(n^2\log(2n)+n\log\log(4R))}.                \tag{4}
\]
The implied constant is absolute, including uniformity in the
coefficients.

Divide by \(u_n\) so its normalized value is 1 and the other
exponents are in a cube of radius \(2R\). At dimension n consider
any cube of radius r in these normalized exponents. When
\(r\ge C_1 n\log(2n)\) for a large absolute constant \(C_1\),
subdivide it into at most \((C_2n)^{2n}\) boxes with each exponent
within \(1+r/(C_3 n)\) of an integer center. Here \(C_3\) is a
large absolute constant, and \(C_2\) may be chosen accordingly.

All boxes where the solution rows span dimension \(n-1\)
lie, as far as their solutions are concerned, in a **single**
new cube of radius \(r/2\). Indeed let \(U_j\) have the center
exponents, with \(U_n=1\). Divide the j-th column by \(U_j\).
An independent set of \(n-1\) resulting rows has signed maximal
minors proportional to \((A_j U_j)_j\), all nonzero. On clearing
the common denominator of the entries the log absolute values of
the integral minors are at most
\[
         C_4 n\big(1+r/(C_3n)+\log(2n)\big),
\]
by the determinant expansion. Comparing their 2- and 3-orders
with those of the last minor puts all the normalized exponents
within \(r/2\) of the vector
\((-v_2(A_j/A_n),-v_3(A_j/A_n))_{j<n}\), by choosing \(C_3,C_1\)
large enough.

Thus we repeat at this same n on just one smaller cube. After
\(O(\log(4R))\) stages, direct counting in a terminal cube costs
at most \((C_5n)^{O(n)}\). In each box of smaller rank there is
a further rational relation independent of the displayed one.
Subtract a multiple of the original relation so that the new
one uses at most \(n-1\) columns. For any solution choose a
minimal vanishing subsum of the new relation, of size
\(2\le j\le n-1\). Its projective possibilities are counted
at dimension j. Substitute any one tuple of those ratios into
the original relation. It becomes an equation on \(n-j+1\)
variables with all coefficients nonzero and no proper vanishing
subsum, by the original nondegeneracy. In both smaller equations
we can still use the original units before division by \(u_n\),
so the same R suffices.

For clarity, take \(B_n\) to bound the projective count with
this R, with \(B_2=1\). We may take
\[
 B_n=(C_6 n)^{C_6 n}\log(4R)
       \max_{2\le j<n}(B_j B_{n-j+1}) \quad (n\ge3).
\]
This covers all the boxes and choices of subsets. Iterating
has at most \(n-2\) internal nodes since the value \(n-1\)
splits additively. Bounding each factor by its value at n gives
(4).

## 2. A common span by binary divisibility

Set \(r=L/(C_7 k)\), with a sufficiently large absolute
constant \(C_7\), and take \(C_0\) in (1) sufficiently large
after \(C_7\). Group the indices by the number and signs of
the terms in (2), the boxes of width r for their individual
exponents, and the box of width r for \(d_i\). Keep a largest
class J, of size \(M_0\), so
\[
          M_0\ge M/P,\qquad P=(C_8 H k/L)^{C_8 k},              \tag{5}
\]
where \(C_8\) may depend on C. Write \(U_j\) for the column
of the j-th units on J, before scaling the \(z_i\).

We claim that the column z on J lies in the rational span of
the \(U_j\). Otherwise use a column basis of the units, adjoin z
and take a nonzero square minor. Divide every unit column of this
minor by its value at a fixed row of J. The resulting entries
in those columns have both exponents of absolute value at most r.
In the determinant replace z by the expressions in (2), without
changing the determinant since all the unit columns are in the
span. Thus the determinant has 2-order at least \(2H-kr\).
Using the original z column gives 3-order at least \(-kr\),
integrality elsewhere and real log absolute value at most
\[
                           H+3kr+\log((k+1)!).
\]
These bounds contradict the product formula by the choice of
constants. This proves the claim.

Multiplying rows by \(2^{-d_i}\), and again dividing each
unit column by its value at a fixed row, now gives
\[
                 w_i=\sum_{j=1}^{k'} c_j u_j(i)\quad(i\in J),    \tag{6}
\]
where \(k'\le k\), the coefficients are fixed on J and the
units have exponents of absolute value at most \(2r\). No
height bound on the coefficients is required. In what follows
only (6), the count (5), and the ratio hypothesis are used.

## 3. Separating columns on one side only

Let B be an upper bound from (4), for all sizes through \(2k\)
and exponent bound \(\max(2,2r)\), enlarged by a factor \(2^{2k}\)
to allow all subsets. Enlarge it to at least one. Put
\[
       \tau=\min(1/4,M_0/(4Q)),\qquad
       \eta=\tau/(4B).
\]
We will use pairs of indices \((i,j)\) with the right index j
anywhere in J. Restrict the **left** indices as follows. Initially
take \(I=J\) and the representation (6), discarding zero
coefficients. If a ratio of two different columns is constant
on more than \(\eta |I|\) rows, keep just those rows and merge
the two terms into one there. Omit any zero coefficient.
Repeat. As w is nonzero, this terminates in at most \(k-1\)
steps with
\[
       |I|\ge\eta^{k-1}M_0,\qquad
       w_i=\sum_{a\in A} c'_a u_a(i)\quad(i\in I),
\]
where no ratio of distinct surviving columns is constant on
more than \(\eta |I|\) rows. Fix one surviving a with
\[
                  |c'_a|\ge 2^{-6r}/k .
\]
Such a choice follows from \(w_i\ge1\) and the size of the
unit entries. In particular \(|c'_a u_a(i)|\ge2^{-12r}/k\)
throughout I.

## 4. Comparing the two sides

Use the specified partition on \(I\times J\). Classes of fewer
than \(\tau |I|\) pairs together cost at most \(|I|M_0/4\).
For a remaining class choose one of its ratios \(\lambda\).
On all pairs in the class the linear form
\[
        \lambda\sum_{b\in A} c'_b u_b(i)-
                   \sum_{l=1}^{k'}c_l u_l(j)
\]
has absolute value at most \(2^{1-L}\).
We can change the coefficients by at most \(2^{-3L/4}\)
each so the form vanishes exactly on the whole class. Indeed
the matrix of these rows has rank at most \(2k\).
Choose a nonsingular minor of full rank and solve on its columns
for the corrections. Every subdeterminant of size at most
\(2k\) has absolute value at most
\(2^{O(kr+k\log(2k))}\) and denominator at most \(2^{O(kr)}\)
by the common denominator bound for the entries. Cramer's rule
gives the claim by (1) and the choice of constants. The row
basis suffices and all the corrected coefficients are rational.
The coefficient on the fixed left column a remains nonzero.

For each pair choose a minimal vanishing subsum through the
a term of this corrected form. Such a subsum exists after
discarding zero coefficients, and it has no proper nonempty
vanishing subsum, since otherwise one can shorten it while
retaining a. If it contains any second left column b, (4)
bounds the number of possible values of \(u_a(i)/u_b(i)\).
Over all subsets and all projective possibilities there are
at most B choices, taking the first such b in each subset.
Since the left indices in this class are distinct, this accounts
for at most \(B\eta |I|\le\tau |I|/4\) pairs.

Consequently at least half of all \(|I|M_0\) pairs have a
subsum containing a alone on the left and a nonempty subset
F on the right. Returning to the original coefficients gives
\[
           \lambda c'_a u_a(i)
              =\sum_{l\in F} c_l u_l(j)+O(2^{-L/2}).             \tag{7}
\]
Indeed the coefficient correction is multiplied by at most
\(2k\cdot2^{6r}\). The relative error from using \(\lambda\)
in place of \(w_j/w_i\) is \(O(2^{-L})\).

Fix j and F with at least \(|I|/2^{k+1}\) such pairs.
The right-hand sum is then fixed. By
\(|c'_a u_a(i)|\ge2^{-12r}/k\) and \(1/2\le w_j/w_i\le2\),
we obtain
\[
                 u_a(i)=D w_i\big(1+O(2^{-L/3})\big)
\]
for one positive D. In this fixed factor-three window there
are only \(O(1+r)\) possible units of exponents at most
\(2r\). For each exponent of three there are at most a
bounded number of exponents of two. At most \(\mu\) left
indices can use each such value by the precision of the
last formula. Hence
\[
         \eta^{k-1}M_0\le |I|\ll 2^k H\mu .
\]
Using (4)–(5) and \(\eta^{-1}\ll B P\max(2,Q/M)\) gives
(3), as claimed.
