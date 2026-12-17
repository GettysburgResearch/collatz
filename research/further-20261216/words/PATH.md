# Five offsets modulo every power

**Proposed written theorem.** Assume rational abc, the rational-point
truncated Vojta inequality of [Triples](../offsets/TRIPLES.md) and the
degree-at-most-two EffectiveSubspace input of
[Hilbert](../offsets/HILBERT.md). Write \(\gamma=\log_2 3\). On the
positive odd orbit from \(X=x_0\) use
\[
    2^{a_i}x_{i+1}=3x_i+1,\qquad
    A_n=\sum_{i<n}a_i,\qquad C_n=2^{A_n}x_n-3^nX .
\]
There are an absolute \(c>0\) and finitely many exceptional positive
odd launches. For each remaining X and all sufficiently large N
depending on X, every \(I\subseteq\{1,\ldots,N\}\) with
\(\max I=N,\ |I|\le5\), every \(k\ge2\) and all integer coefficients
with \(k\nmid B_N\) satisfy
\[
  \boxed{\displaystyle
    \sum_{\substack{q\ \mathrm{prime},\ q\nmid 6X\\
                 k\nmid \sum_{n\in I} B_n v_q(C_n)}}\log_2 q
                          \ \ge cN .}                           \tag{1}
\]
The positive constant in this theorem is ineffective. The odd-modulus
estimate of [Cubic](CUBIC.md) has an explicit constant. Here the key
new input for the even case is the Hilbert comparison at the origin.
The elementary final count works with an arbitrary number of dates
if that comparison gives the same spacing estimates.

## 1. Spacing forces a prime occurring once

Use the notation of [Diagonal §2](../offsets/DIAGONAL.md), indexing
a fixed number of dates by \(0,\ldots,l\), with \(l\ge1\) and
\(n_l=N\). Write \(H_*=\gamma N\) and take all limiting log weights in
units of \(H_*\). Thus \(L_i=\lim n_i/N=\operatorname{wt} C_{n_i}\),
\(K_i=\lim A_{n_i}/H_*\) and \(H_i=L_i-K_i\). The real gap weight
\(m_{ij}\) is the limiting negative log of \(Y_j-Y_i\) in the same
units, with \(Y_i=2^{A_{n_i}}x_{n_i}/(3^{n_i}X)\).
Assume every pair is generic in the plane, that \(\log_2 X=o(N)\)
on distinct trajectories, and that
\[
                  L_j-m_{j-1,j}\ge1.243 K_j
                                      \qquad (1\le j\le l).   \tag{2}
\]
The elementary bounds of Diagonal give
\[
 K_j\ge0.63 L_j,\qquad
 m_{j-1,j}\ge H_j-0.37(L_j-L_{j-1}) .
\]
Consequently \(0.37(L_j-L_{j-1})\ge0.243\cdot0.63 L_j\), so
\[
                         L_{j-1}\le rL_j,\qquad r=0.587.          \tag{3}
\]
The pair excess
\[
 E=\operatorname{wt}\frac{C_{n_{l-1}}C_N}
                   {\operatorname{rad}(C_{n_{l-1}}C_N)}
\]
is at most \(0.37\) by Diagonal (3).

Let J count the weight of primes occurring exactly once in the full
product. At each prime put \(a_i=v_q(C_{n_i})\), \(b=a_{l-1}+a_l\).
Then
\[
 b\le\sum_{i<l-1}a_i+2(b-1)_+
            +{\bf1}_{\sum_{i\le l}a_i=1}.
\]
Indeed \(b\ge2\) is covered by the middle term alone, and \(b=1\)
by the two other terms together. Writing \(u=L_{l-1}\) and summing,
\[
  1+u\le\sum_{i<l-1}L_i+2E+J
       \le \frac{r}{1-r}u+0.74+J .
\]
Since \(u\le r\), we get
\[
                       J\ge0.26-\frac{(2r-1)r}{1-r}>0.012 .     \tag{4}
\]
Primes of \(6X\) cost \(o(N)\). In particular (2) is incompatible
with negligible weight of the primes of odd order in the product.
No assumption on a matching of equal prime orders is needed.
[JetBounds.lean](../offsets/JetBounds.lean) checks the deduction
from the squared comparison (5) of Hilbert at rank and prime two,
the local charge inequality, and the contradiction for any length
with $J\le1/100$. The height input and passage to limits are
written steps.

## 2. The five square classes

Fix \(\eta=10^{-6}\) and consider five dates
\(\eta N\le n_0<\cdots<n_4=N\). We claim that outside finitely
many launches the primes of odd order in \(\prod_{i=0}^4 C_{n_i}\)
away from \(6X\) have total binary log at least \(c_2N\) for all
sufficiently large N at each launch, with an absolute \(c_2>0\).

Otherwise for each positive integer h there are infinitely many
launches with arbitrarily late tests of weight below \(N/h\).
For large h they have distinct trajectories by
[Private §2](../offsets/PRIVATE.md), since that proof gives a
positive lower bound independent of the eventually periodic launch.
Use [Diagonal §1](../offsets/DIAGONAL.md) to choose one test per
stage, with distinct launches, \(\log_2 X=o(N)\), all pairs generic
in the plane, and negligible normalized weight of the odd-order
primes. The selection works as h grows since each stage excludes only
finitely many launches, and the lower bound on \(n_0\) makes every
date tend to infinity at that launch. Pass to a subsequence generic
on its irreducible locus and take limits of the finitely many weights.

Here \(J=0\). A locus of dimension at least three is excluded by
[Fold](../offsets/FOLD.md), and dimension below two by pair
genericity. In dimension two [Hilbert §§1–3](../offsets/HILBERT.md)
applies because the product of the five normalized functions
is negative. The dimension over the field of negligible-height
sequences is at most two. It cannot be zero by the terminal height,
or one by $2>\log_2 3$ and the dimension bound following Hilbert (5).
Thus Hilbert (7) gives precisely (2). This contradicts (4) and proves the claim.
One cannot read the constant in (4) as \(c_2\), because the derivation
of (2) used negligible odd-order weight.

## 3. Arbitrary moduli and coefficients

Take the union of the finite exceptional sets just obtained and
those of Diagonal and Cubic. At most four dates are covered by
Diagonal (2). For five dates with \(n_0<\eta N\), drop the earliest
one and use that estimate in the original modulus. The loss is at
most \(\log_2 C_{n_0}\le2\eta N+O_X(1)\), by the elementary step
inequality \(2^{a_i}x_{i+1}\le4x_i\). The remaining lower bound is
at least \(10^{-9}N\) for large N.

Otherwise divide k and all the coefficients by their joint gcd,
preserving the congruence at every prime. The resulting modulus
still exceeds one. Choose any prime divisor p. At least one
coefficient survives modulo p. If fewer than five survive, apply
Diagonal (1) to the surviving dates, whose last date is at least
\(\eta N\). Each prime counted there violates the original congruence.
If all five survive and p is odd use the prime-field estimate in
Cubic. If all survive and \(p=2\) use §2 above. This proves (1) with
\(c=\min(10^{-9},c_2)\).

For any fixed launch covered by (1), after discarding a finite
initial segment every set of at most five offset valuation vectors
is therefore independent modulo every \(k\ge2\). Given a nontrivial
relation use its last nonzero coefficient modulo k to choose N.
This conclusion does not supply such a relation on a hypothetical
escape.

## 4. An alternate bound for individual polynomials

Here is a separate consequence of the comparison in Hilbert §2,
in the case where the coordinates have transcendence degree two
both over the rationals and over the field of negligible-height
rational sequences. Use the surface ring \(A=\mathbb Q[Y_0,\ldots,Y_4]\), local ring R
at the origin and weights \(K_i\), all positive. Give the
generators \(D_0=Y_0, D_i=Y_i-Y_{i-1}\) costs \(p_0=L_0\) and
\(p_i=L_i-m_{i-1,i}\) respectively. All costs are positive.
Use \(B_t\) spanned by products of D-generators of total cost
less than t. For every \(f\in A\) of positive limiting two-order a
represented with cost at most p in this filtration, one has
\[
                                2a\le \gamma p.                  \tag{5}
\]
In particular
\[
       2K_j\le\gamma\max_{i\le j}p_i,\qquad
       2K_i\le\gamma(L_j-m_{ij})\quad(i<j).
\]
For the second estimate use \(f=Y_j-Y_i\), replacing the single
generator \(D_j\) by this f, with the indicated cost. All generators
still have cost at most \(\gamma K_i\) at index i and each \(Y_i\)
is a sum of generators with indices at most i.

To see (5), filtered monomial counting as in Hilbert §3 gives
\(\dim B_t=D t^2/2+O(t)\) and a basis with sum of log costs
\(D t^3/3+O(t^2)\) at three and infinity. Explicitly use a monomial
order refining the costs and partition its standard monomials into
finitely many boxes by divisibility by generators of the initial
ideal, as there. In \(A/(f)\), of dimension one, the span of residue
classes of Y-monomials of K-weight below s has dimension
\(c_0s+O(1)\) for some \(c_0>0\), by the same count with one free
variable. Dimension one follows from the principal ideal theorem
and the dimension formula for finitely generated algebras over a
field. No reducedness of the quotient is needed.

For each \(u\ge0\) with \(pu<t\), lift a basis from this quotient
at \(s=(t-pu)/\gamma\) using Y-monomials and multiply by \(f^u\).
The resulting vectors lie in \(B_t\), since \(Y_i\) has cost at
most \(\gamma K_i\). Their union is independent by reducing a
relation modulo f after dividing out its least f-power in the domain A.
Thus \(D\ge c_0/(p\gamma)\).

For the local ideals \(I_s\) use the generators \(f^uY^v\) with
\(au+K\cdot v\ge s\). These have the required lower two-orders and
contain the required maximal-ideal powers. Filter \(R/I_s\) by the
successive powers of f. In degree u its quotient is spanned by
multiples of \(f^u\) by Y-monomials of K-weight below \(s-au\),
subject at least to their relations modulo f. Indeed all larger
monomials are killed, and one may expand any denominator invertible
at the origin to finite order modulo \(I_s\). The count above yields
\[
       \dim R/I_s\le
           \sum_{0\le u<s/a}\big(c_0(s-au)+O(1)\big)
             =\frac{c_0}{a}\frac{s^2}{2}+O(s).
\]
Apply Hilbert §2 with \(E=c_0/a\) to obtain (5).
