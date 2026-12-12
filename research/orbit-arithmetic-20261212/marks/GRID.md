# A uniform radical bound on the full logarithmic scale

**PROPOSED, conditional.** Assume the rational-point case of
[Theorem A of the Vojta manuscript](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L223-L282)
on products of marked projective lines. We treat it as an external
preprint input. There are two ways below to deal with its exceptional
set. The first one works even when every chosen path has the same
length and the same number of odd steps.

Use \(T(2x)=x,\ T(2x+1)=3x+2\). Use undirected edges between x and
\(T(x)\) on the positive integers. Write
\(R_P(y)=\prod_{p\mid y,\ p\notin P}p\) and let the core of y be
the integer left after removing all factors 2 and 3. All logs are binary.

## 1. Many small radicals force an actual drop

Fix \(K,A>0,\ 0<\delta<1\). There is a constant \(B=B(K,A,\delta)\).
For every sufficiently large X, start at **any** \(s\in [X,X^K]\).
Take any set P of primes such that \(\prod_{p\in P}p\le X^A\).
There are at most B distinct cores of vertices y satisfying both

* \(R_P(y)\le X^{1-\delta}\),
* there is a walk of length at most \(K\log X\) from s to y staying
  everywhere at or above X.

In particular, the conclusion applies to **every branch** within
\(K\log s\) of the least counterexample s, if one exists, with \(X=s\)
and \(K\ge1\). Indeed both ends of each edge have the same fate,
so the floor holds on the entire component.

Alternatively, take any s, put \(X=s\), and supply walks of lengths
at most \(K\log s\) to more than B qualifying cores without imposing
the floor. Some walk dips below s, giving strict descent somewhere on
the forward trajectory of s or a smaller starting integer in the same
component. In a functional graph, a smaller member of the component
suffices for the least-counterexample argument even if the given
forward path does not itself descend.

The radius coefficient can be prescribed arbitrarily and the pool
can change with the input. For instance one can exclude every prime
dividing any bounded number of other designated states of polynomial
size. The bound is for **distinct cores**, hence also for distinct
odd vertices prime to three. A bound on the odd states with all their
possible ternary factors counted separately would require another argument.

## 2. One common prime budget

For a positive rational \(r=a/b\) in lowest terms write
\(H(r)=\max(a,b)\) and \(D(r)=|a-b|\). Given any fixed positive integer m
and \(\epsilon>0\), the external theorem gives a nonzero polynomial
\(F\in\mathbb Q[U_1,\ldots,U_m]\) and constant C such that whenever
\(r_i\ne 1,\ F(r_1,\ldots,r_m)\ne0\),
\[
 \sum_i\log\frac{H(r_i)}{D(r_i)}
 \ \le\ \log\operatorname{rad}\left(\prod_i a_i b_i\right)
          +\epsilon\sum_i\log H(r_i)+C.                             \tag{1}
\]
Use the product of m projective lines over the rationals, with divisor
the reduced union of the coordinate fibres over \(0,1,\infty\).
These marked divisors have normal crossings. The log canonical bundle
is \(\mathcal O(1,\ldots,1)\), also chosen as the big bundle in the
error term. Its height is the sum of the log heights, up to a bounded
error. Take a positive rational tolerance below \(\epsilon\).
Outside a finite set of primes the contact test is divisibility of
some \(a_i b_i(a_i-b_i)\). The crucial feature is that a prime common
to several marked fibres is charged **once in total**. Its count is
thus bounded by the radical term of (1) plus \(\sum_i\log D(r_i)\).
The rational discriminant term is zero. Cover the proper closed
exceptional set on the affine chart by the zero set of a nonzero
polynomial over the rationals. This gives (1).

Here is the uniform consequence. Fix \(J,A'>0\) and \(0<\delta<1\).
For \(X\) large, let Q be a pool with product at most \(X^{A'}\).
There are boundedly many **distinct** positive rationals \(r\ne1\) with
\[
     H(r)\le X^J,\qquad H(r)/D(r)\ge X^{1-\delta/4},\qquad
     R_Q(ab)\le X^{1-\delta}.                                        \tag{2}
\]
In fact choose m with \(m\delta>4A'\) and \(\epsilon J<\delta/4\).
If S denotes the finite set in (2), **every** point of \(S^m\) must
lie in \(F=0\). Otherwise
\[
 m(1-\delta/4)\log X\le
 (A'+m(1-\delta)+m\epsilon J)\log X+C,
\]
impossible for large X. If d is the largest individual variable
degree in F then \(|S|\le d\). Indeed, successively varying each
coordinate through more than d values while fixing the others
proves that a polynomial vanishing on such a grid is identically
zero. The argument permits equal entries in a tuple. It requires
distinct members of S.

## 3. A path supplies a rational

For any path in §1 write \(y=L s r\). Multiply the leading slopes
\(1/2,3/2,2,2/3\) of the four possible oriented operations along
the path to obtain L. The positive residual factor r is the product of
\(1+1/(3u)\) over forward odd departures u and of their inverses
at the corresponding reverse edges. All those u are at least X.
With \(h\le K\log X\) edges this gives
\[
   D(r)/H(r)=1-\min(r,1/r)\le h/(3X).
\]
Indeed all factors can first be replaced by their larger choice
to bound \(\max(r,1/r)\), and \(1-\prod (1-v_j)\le\sum v_j\)
for \(0\le v_j\le1\). Every edge changes a value by at most a factor
two in either direction. Thus \(y\le X^{2K}\), and the numerator
and denominator of L are at most \(3^h\). Take \(J=4K+1\).

Enlarge P to Q by adding 2, 3 and the prime divisors of s.
Then \(A'=A+K+1\) suffices for large X, and outside Q the primes of
\(ab\) all divide y. Consequently (2) holds unless \(r=1\).
Two paths giving the same r give endpoints whose ratio is supported
on 2 and 3, hence one core. The possibility \(r=1\) adds at most
one more core. This proves §1.

## 4. Prescribed stretches and the exceptional set

The same calculation has a useful more precise form when one may
not vary the tuple. Fix m, \(K>0,\eta>0\). For each index i take
a positive shortcut segment from odd \(x_i\) to odd \(y_i\), with
\(1\le h_i\le K\log X\) steps, \(q_i\) odd departures,
\(x_i,y_i\le X^K\) and minimum \(M_i\) along the segment.
Segments may be successive, overlapping, on different orbits or
selected after examining the values. For all sufficiently large X,
either
\[
  \prod_i M_i\ \le\ X^\eta\operatorname{rad}\left(\prod_i x_i y_i\right),\tag{3}
\]
or **both** of the following tests hold, with a constant L depending
only on \(m,K,\eta\).

* Some nonzero \(\mathbf c\in\mathbb Z^m\) with
  \(\|\mathbf c\|_\infty\le L\) has
  \(|\sum c_i h_i|\le L\).
* If every \(x_i\) is prime to three, some such nonzero vector
  (possibly different) has \(|\sum c_i q_i|\le L\).

To see this, take \(r_i=2^{h_i}y_i/(3^{q_i}x_i)>1\). Then
\(H(r_i)\le X^{3K+1}\) and \(D(r_i)/H(r_i)\le h_i/(3M_i)\).
Apply (1) with \(\epsilon m(3K+1)<\eta/2\), absorbing all factors
of order \((1+\log X)^m\) in the remaining allowance. The support
of the rational coordinates uses only primes in \(6\prod x_i y_i\).
This gives (3) off the hypersurface. On it, combine like monomials
and discard zero coefficients. The minimum 2-adic valuation among
the nonzero terms of F must occur at least twice. Since \(v_2(r_i)=h_i\),
subtracting the two valuations gives the claimed relation, with the
constant term bounded by the range of the coefficient valuations.
For the second test use \(v_3(r_i)=-q_i\), since after an odd
departure and any halvings the result is prime to three. There are
only finitely many coefficients and exponents. This proves the
dichotomy. For m equal to one and bounded h the two-arm argument
in [BALL.md](BALL.md) gives a version without exceptional cases.

For one chain of chosen odd vertices \(z_0,\ldots,z_m\) take the
stretches between successive marks. When a clock test fails, (3)
counts each prime in **all** the \(z_i\) just once. This remains true
for the intermediate \(z_i\) which appear twice in the product.
No uniform lower bound on the number of special endpoints in §1
has been proved, nor does (3) exclude a trajectory with essentially
squarefree states.

## Formal scope

[Grid.lean](Grid.lean) proves the finite Cartesian avoidance argument
over the rationals given a nonzero value and the usual degree bound
on each slice, expressed via divided differences.
[Resonance.lean](Resonance.lean) proves the cancellation test for
signed odd parts at binary scales, after the common odd denominator
has been cleared. [Meeting.lean](Meeting.lean) proves a one-arm
relative error estimate for the prescribed stretches. The height
inequality, the bridge to the external theorem and the asymptotic
statements remain written mathematics.
