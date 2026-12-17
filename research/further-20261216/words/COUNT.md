# Counting exceptional tuples of any fixed length

**Proposed written consequence of [Sparse](SPARSE.md).** Assume its
inputs. For each fixed integer \(s\ge6\) there are absolute constants
\(c_s>0,\ B_s<\infty\) depending only on s, with the following
property outside the same finite exceptions as the five- and six-date
estimates used below. Fix a remaining positive odd launch X. For
sufficiently large R depending on s and X, consider all lists
\[
          0<n_1<\cdots<n_s=N,\qquad R\le N<2R .
\]
At most \(B_s R^{s-3}\) of these lists admit **any** integer modulus
\(k\ge2\) and integer coefficients \(b_i\), with \(k\nmid b_s\), for
which
\[
     \mathcal S=\sum_{\substack{q\ \mathrm{prime},\ q\nmid 6X\\
                     k\nmid\sum_i b_i v_q(C_{n_i})}}\log_2 q
                             <c_s N .                            \tag{1}
\]
Here \(C_n=2^{A_n}x_n-3^nX\) on the odd orbit, as in Sparse.
In particular the fraction of lists with any such relation is
\(O_s(R^{-3})\). Through a last date of T the bound for \(s\ge7\)
is \(O_{s,X}(T^{s-3})\) by summing geometric intervals. For \(s=6\)
use the stronger \(O_X(1+\log T)\) conclusion of Sparse directly.

The square test with every coefficient 1 only needs the square version
of Sparse, hence rational abc and the stated rational-point Vojta
inputs. In that case (1) includes all products with squarefree part
smaller than \(2^{c_sN}\). These are counts of date lists. An
exceptional list need not have a unique choice of coefficients.

## 1. Reduction to a finite collection of tests

Let \(0<c\le1\) be the smaller of the constants in
[Six Square §1](SIXSQUARE.md) for at most five dates and in Sparse
for six. In the square-only case take the square version of the
latter. For fixed s choose
\[
 \lambda=\frac{c}{100s},\qquad
 \rho=\lambda^{s-1},\qquad
 c_s=\frac{c\rho}{100},\qquad
 H\in\mathbb Z_{\ge2},\quad H\ge\frac{500s}{c\rho}.
\]
Take R large enough that all the estimates apply from \(\rho R\)
onward and \(s\log_2 X\le c\rho R/100\).

Retain dates in decreasing order from N until the next earlier
date is less than \(\lambda\) times the last retained date or the
list is exhausted. Let r be the minimum retained date, so
\(r\ge\rho N\). The elementary bound
\(\log_2 C_i\le2i+\log_2 X\) from [Frame §1](../offsets/FRAME.md)
shows that the dropped dates add at most
\(2s\lambda r+s\log_2 X\) to the support weight of the retained
test. Together with (1) the resulting weight is at most \(4cr/100\).

Divide the modulus and all retained coefficients by their joint gcd.
The reduced modulus still exceeds one by the terminal condition.
Choose any prime p dividing it. The coefficients are nonzero as
a vector modulo p by primitivity. The support modulo p is at most
the preceding bound. The terminal coefficient may have become zero.

Suppose \(p>H^s\). With t the number of retained labels consider the
nonzero order vectors \(a(q)\in\mathbb Z_{\ge0}^t\) at primes outside
\(6X\) with \(\|a(q)\|_1\le H\) that annihilate this coefficient
vector modulo p. Every t-row determinant of these vectors is
divisible by p. Its absolute value is at most \(H^t\) by Hadamard,
so it vanishes integrally. In particular the rows also have rank
less than t modulo two, including when there are fewer than t rows.
Choose any nonzero annihilator modulo two. Its support weight is
bounded by the former p-support plus the weight of primes with
\(\|a(q)\|_1>H\). The latter is at most
\[
           \frac{2sN+s\log_2 X}{H}\le\frac{cr}{100}.
\]
Thus every exceptional list admits a prime \(p\le H^s\) and residues
on its retained positions, not all zero, of support weight at most
\(cr/20\). For squares keep the original residues throughout. In
all cases at least six residues are nonzero. Otherwise delete the
zero residues and use the five-date result at the largest surviving
date, at least r.

## 2. Comparing completions

Partition by the retained positions, the final prime and all its
residues, choosing one such pattern per list. There are boundedly
many patterns in terms of s alone. In a pattern call the retained
positions with nonzero residue active. Fix the dates at every
position **except the last three active positions**. In particular
r is fixed because at least six positions are active. There are
\(O_s(R^{s-3})\) possible assignments to the fixed positions.

Compare any two distinct completions by subtracting their tests
modulo p, using positive residues from one and their negatives
from the other. Common terms at fixed positions cancel. At a date
present in both varying triples combine its residues and delete it
if the sum vanishes modulo p. Some date in the symmetric difference
remains since the two strictly increasing triples differ, and every
such date has nonzero residue. No varying date can coincide with
a fixed one because both completions have the same fixed dates.

The remaining list has at most six dates, each in \([r,2R)\).
Its support weight is at most \(cr/10\) by the union bound on
prime supports. If the triples intersect, at most five dates
survive, contradicting the five-date estimate at their latest date.
If they are disjoint, the six distinct dates give an exceptional
sextuple in Sparse. In the square case every surviving coefficient
is 1 modulo two.

Hold one completion fixed. Every other completion yields a different
sextuple, since its varying triple is the complement of the held
triple in that sextuple. The last date of the sextuple lies in
\([\rho R,2R)\), a union up to endpoints of a bounded number of
doubling intervals in terms of s. Sparse bounds the number of such
sextuples by a constant depending only on s. This bounds the total
number of completions per assignment and proves the assertion.

## 3. Transfer to every fixed launch

Use the arithmetic inputs of [Four Power](FOURPOWER.md). For **every**
fixed positive odd launch X and fixed \(s\ge5\), there is a constant
\(c_{s,X}>0\) such that among the lists in (1), using this constant
in place of \(c_s\), at most
\[
                           O_{s,X}(R^{s-2})
\]
admit a violating test. This includes all integer coefficients and
moduli in (1). It gives \(O_{s,X}(T^{s-2})\) lists through a last
date of T. For \(s=4\) the sharper direct bound is
\(O_X(1+\log T)\). For square tests alone use
[Lacunary](LACUNARY.md) and [Triples](../offsets/TRIPLES.md).

More generally fix X and a positive integer m. Suppose every test on
at most \(2m-1\) dates ending at sufficiently large N has weight at
least \(c_XN\), while lists of exactly \(2m\) dates admitting a
test of weight below \(c_XN\) number at most \(J_X\) per sufficiently
late doubling interval for their last date. Here one may take all
tests in (1), or restrict both assumptions and conclusion to squares.
For any fixed \(s\ge2m\) the count in (1) is then
\(O_{s,X}(R^{s-m})\) with a sufficiently small \(c_{s,X}>0\).

Indeed use §1 with \(c=\min(1,c_X)\), retaining the reduction to a
bounded prime and a pattern of residues in the general case. In the
square case retain all residues as 1 modulo two. There must be at
least \(2m\) active positions. Fix all but the last m active dates,
so r remains fixed. The same comparison as in §2 gives a nonempty
support on at most \(2m\) dates, with weight at most \(cr/10\).
An intersection of the varying sets leaves fewer than \(2m\)
dates, which is impossible even if the shared entries have different
coefficients. Disjoint completions give distinct exceptional lists
of length \(2m\) when compared to one fixed completion. The same
interval count proves the claim.

For \(m=2\) use [Coefficients](COEFFICIENTS.md) for up to three
dates, decreasing its constant to remove the fixed primes dividing
\(6X\). Four Power puts every remaining exceptional quadruple into
the exact squares. By Lacunary these lie in finitely many lists in
each of which successive terminal dates have ratio greater than
\(7/5\). Thus their number per doubling interval is bounded
independently of R, as required.
