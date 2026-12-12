# One copy budget across separated high segments

**Proposed written theorem, source-qualified.** Use the shortcut map
\(T(2x)=x, T(2x+1)=3x+2\). All logarithms are binary.
[PR 231, RANK](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/path/RANK.md)
gives a bound on copying within a single high segment.
Here the same dictionary can be charged **once across several segments**.
A separation test on their heights suffices. It depends only on the
**net log changes**, even when the clocks themselves are much larger.
In particular there is no height, length or separation condition on
the portions *between* the observed segments.

## 1. Statement

Let \(p\to\infty\). Observe a fixed number of positive integer
trajectory segments, each of length \(O(p)\), all observed states in
\([2^{bp},2^{Bp}]\) for fixed \(0<b<B\). Different segments may
come from different trajectories. Partition each segment into a fixed
number of blocks and group the blocks into classes c. All words in
the same class must agree in their **actual parity bits**. Singletons
can represent arbitrary intervening gaps. Take subsequential limits
for all of the following finitely many data, with every length and
logarithm divided by p.

* For segment j let \(H_j\) be the initial log height and \(L_j\)
  the length.
* For class c let \(l_c\) be the length and \(d_c\) the net log
  height change. In an occurrence write \(a,a'\) for the initial and
  final log heights, and m for the minimum log height, including both
  endpoints. Put \(v_c=a'-m\). Both \(d_c\) and \(v_c\) are
  independent of the occurrence.

Let \(G=\sum_c\mathbb Z d_c\subset\mathbb R\). Take any set J
of segments whose \(H_j\) have **pairwise different classes modulo G**.
Use just the classes occurring on J in the following bound. In fact
one can also form G using just these classes.
\[
          \boxed{\displaystyle
        \sum_{j\in J} L_j\ \le\ \sum_{j\in J} H_j +
                    \sum_{c\ {\rm used}}(l_c+v_c).}               \tag{1}
\]
Equivalently, all copies beyond one per class have total normalized
length at most the sum of the initial log heights and one charge
\(v_c\) per class. The charge \(v_c\) is at most the total upward
variation of the limiting log profile on that block.

For example, with flat log profiles at distinct positive heights,
all \(d_c=v_c=0\). A dictionary shared across the profiles gets one
joint budget equal to the sum of the initial heights. This also applies
to separated pieces of an irregular path which returns to small values
between observations. The test does **not** automatically separate
two excursions through equal heights.

We give a sharper criterion in §4. If (1) fails, some clocks of the
observations give an exponentially accurate short linear relation
among the initial states, with coefficients in the moving unit field.
This is a necessary condition, not a claim that such resonance is
impossible.

## 2. Arithmetic setup

Write \(h(z)=\lim p^{-1}\log|z|\) when the limit exists for
a nonzero sequence. Pass to stabilized subsequences as in
[PR 229, SLOW](https://github.com/GettysburgResearch/collatz/blob/860bf4fc05817269f9e769c997f147c3de965a14/research/pursuit-20261211/descent/SLOW.md)
and use its coefficient field of rational sequences of logarithmic
height \(o(p)\), restricted as needed to the countably many
sequences in use. For a block c of unnormalized length t with r
ones put
\[
      A_c=3^r/2^t,\qquad Z_c=T^t x-A_c x,
\]
where x is any starting state of an occurrence. Unrolling gives
the same integer divided by \(2^t\) for \(Z_c\) in each occurrence.
For any prefix, \(T^s x\) equals the multiplier times x times a
product of at most \(O(p)\) factors of the form \(1+1/(3u)\)
at observed states. All these products are \(1+O(p2^{-bp})\).
Thus \(h(A_c)=d_c\), and the log change up to **every** position
of the word differs by \(o(1)\) in normalized units across occurrences.
This proves the independence assertion in §1. For a nonzero correction,
\[
             h(Z_c)\le a'-m=v_c<a'.                                \tag{2}
\]
Indeed the correction is the endpoint times one minus the reciprocal
of the displayed product. Use the minimum state of this particular block.
Zero corrections may be omitted.

Generate a Laurent ring R over the slow coefficient field using
**only** the multipliers \(A_c\), and let K be its fraction field.
Precisely, use the image of their multiplicative group under the two
normalized valuations \((\beta,\chi)=(v_2/p,(\log 3)v_3/p)\)
in the limit, and lift a group basis as in SLOW. Each multiplier is
a monomial times a slow coefficient. The group of values of
\(w=\beta+\chi\) on the monomials is exactly G. By the cited input,
nonzero Laurent polynomials have h equal to their largest monomial w.
Consequently \(h(K^\times)\subset G\).

We use the maximal-minor theorem in
[PR 229, PLUCKER, equation (5)](https://github.com/GettysburgResearch/collatz/blob/860bf4fc05817269f9e769c997f147c3de965a14/research/pursuit-20261211/descent/PLUCKER.md)
with the general local budgets explicitly given in
[QUOTIENT §1](https://github.com/GettysburgResearch/collatz/blob/860bf4fc05817269f9e769c997f147c3de965a14/research/pursuit-20261211/arithmetic/QUOTIENT.md)
and the moving coefficients of SLOW. Form the column list from
**all observed cut states** and one column for each nonzero class correction
\(Z_c\). If I is a column basis over K, write \(D_I\) for its
oriented Laurent determinant after common denominator clearing and
division by the common gcd over all bases. For three bases
\(I_\infty,I_2,I_3\) we need
\[
 \max_{D_{I_\infty}}w - \min_{D_{I_2}}\beta - \min_{D_{I_3}}\chi
      \le\sum_{i\in I_\infty}h(z_i)
                       +\sum_{Z_c\in I_2}l_c .                   \tag{3}
\]
Extrema are over monomials of the indicated determinants.

For clarity about the dyadic rationals in (3), the local
logarithmic costs of the monomial translates use upper bounds
\(h_{i,v}\) on \(p^{-1}\log|z_i|_v\). At infinity take the
actual limits, at three use zero, at two use zero on states and
\(l_c\) on \(Z_c\) since its denominator divides \(2^t\).
The basis completion still has bounded normalized heights. The
clearing step requires S-integers for the original columns, which
these are. Clearing powers of two and three has no product cost.
The slow-coefficient version uses the moving-basis input in SLOW.
No individual powers \(2^t\) need to be generators of K.

## 3. Simultaneous replacement

Keep just the observations in J. The list of initial states
\(X_j\) and nonzero corrections spans the augmented list by the
block equations. Among bases taken from this smaller list maximize
\[
                        h(D_I)-\sum_{i\in I}h(z_i).                 \tag{4}
\]
There is a maximizing basis containing **all** of the initial
states. Indeed if an initial state \(X_j\) is missing, expand
\(X_j=\sum_{i\in I}\lambda_i z_i\).
By Cramer's rule and maximality,
\(h(\lambda_i)+h(z_i)\le H_j\) on each nonzero term and at least
one attains equality. Such a term cannot involve a previously
included initial state, by the different classes modulo G. Replace
that term's column by \(X_j\), retaining the maximum. Repeat.

Write this basis as the initial states and a fixed set U of
corrections. On replacing one or more initial states by nonzero
correction columns, every nonzero determinant has h at most the
old h plus the sum of the changes in the column heights, by (4).
This holds with the same gcd normalization for every replacement.

Now advance each segment to its end, one block at a time. At
every stage use the columns of U and one current state per segment.
The new determinant equals the old one times the multiplier
of the advanced block plus the determinant with its correction
substituted. We claim the latter term always has strictly smaller
top weight than the first when nonzero. For this we also track auxiliary lists
with any subset of the current states replaced by correction columns.
Maintain the upper bound
\[
      h(D)\le K_0+\sum_{i\in I}h(z_i),
\]
where \(K_0\) is the maximum in (4), for all such lists with
nonzero determinant, with equality for the list of current states
and U. Initially this was just proved. On a block update use
multilinearity and \(h(A_c)=a'-a\) for the main term. The
correction determinant costs at most \(K_0\) plus the same new
sum of heights with \(h(Z_c)<a'\) in place of \(a'\), by (2).
If the moving slot had already been replaced, its list does not
change. This proves the induction, with equality on the main list.
Thus its whole highest part is transported through all blocks.

Take \(I_\infty=I_3\) to be the initial basis, and \(I_2\) to
be the final list of states and U. Any highest monomial of the
initial determinant of weights \((\beta_0,\chi_0)\) supplies
one in the final determinant of binary weight
\(\beta_0-\sum_{j\in J} L_j\), since each update shifts it by
\(-l_c\). The left side of (3) is therefore at least
\(\sum_{j\in J}L_j\). The right side is
\(\sum H_j+\sum_{c\in U}(h(Z_c)+l_c)\), proving (1).

## 4. The leading relation when the height test is inconclusive

There is a version without any assumption modulo G. Suppose that
for a positive fixed margin the proposed inequality (1) fails on
a sequence of observations, now using **all** the selected segments.
Then, on a stabilized subsequence, there are Laurent polynomials
\(P_j\in R\), not all zero, and a fixed \(\epsilon>0\) such that
\[
      \left|\sum_j P_j X_j\right|
         \le 2^{-\epsilon p}\max_j |P_j X_j| .                    \tag{5}
\]
There are at least two terms of maximal normalized logarithmic
size. The polynomials and number of monomials are fixed in the
sequence field. Coefficients of height \(o(p)\) are allowed.

Indeed the only point that could fail in §3 is the existence of
the maximizing basis containing all starts. Choose a maximizing
basis containing the largest possible number of them and expand
a missing one as before. Every term attaining equality must now
be an included initial state, or the replacement would improve
that number. Move the initial-state terms to the left. The
remaining finite list has strictly smaller h, so gives the
claimed exponential margin, also valid for a zero remainder.
Clear one common denominator in K. This proves (5).

There is a simple case when even the clocks drop out of (5).
Assume each integer relation \(\sum_c m_c d_c=0\) entails
\(\sum_c m_c l_c=0\). Then w is injective on the group of
valuation pairs. Indeed the pair for \(A_c\) equals
\((-l_c,l_c+d_c)\). Every polynomial in (5) now has a unique
top monomial. After discarding all lower terms and decreasing the
margin, (5) holds with each nonzero \(P_j\) just a slow coefficient
times one monomial, and with all remaining terms of the same h.
In particular if all initial heights are equal, these monomials
must coincide and cancel as a common factor. Clearing the slow
denominators then gives
\[
          \left|\sum_j a_j X_j\right|\le
               2^{-\epsilon' p}\max_j X_j,\qquad
          a_j\in\mathbb Z,\quad 1\le\max_j|a_j|\le 2^{o(p)}
\]
for some \(\epsilon'>0\). Thus the common-height case under this
extra hypothesis only needs an obstruction to exponentially close
ordinary linear relations of subexponential coefficient size.

The criterion can still fail, for example if two observed starts
are related by a clock multiplier. The argument does not remove
all possible relations across excursions of an arbitrary path.
