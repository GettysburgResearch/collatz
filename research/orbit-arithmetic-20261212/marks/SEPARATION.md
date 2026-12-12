# Almost disjoint prime factors on an ordinary orbit

**Update.** [Interpolation](INTERPOLATION.md) removes the external
hypothesis from (7) and from the multiplicative independence
assertion. The stronger prime budget (4) and the private-prime
assertion still use that hypothesis.

**Proposed written results.** The algebraic independence assertion below
and the large-threshold argument in §5 use the classical p-adic Subspace
Theorem. The general prime factor bound uses the rational-point case of
[Theorem A of the December 11 Vojta preprint](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L223-L282).
The preprint is an external assumption. The statement concerns actual
integer states, with no averaging over the initial integer.

Let \(H=\log_2 X\to\infty\). Consider positive odd integers following
\[
            2^{a_i}x_{i+1}=3x_i+1,\qquad a_i\ge1.
\]
Fix \(K>0\) and allow up to \(KH\) odd departures. For clarity, first
take \(X\le x_i\le DX\) with D fixed. Here are two consequences.

1. For every fixed \(\delta>0\) there are only **boundedly many pairs**
   of dates \(i<j\) with \(\gcd(x_i,x_j)\ge X^\delta\). This counts
   all lags together. One need not specify a set of primes.
2. For fixed r, delete a bounded number of dates. Among **all**
   remaining dates, every set of at most r states is multiplicatively
   independent modulo the primes 2 and 3. In fact, given any such
   selection, each member has a prime dividing it to exponent one
   that divides none of the other selected members and is different
   from 2 and 3. There is a near-full logarithmic weight of such primes.

The bounds are uniform for large X. The second claim is simultaneous
for all the selections. It does not require a different deletion for
each selection. A consequence for a long bounded-spread orbit is that
the conclusions hold in **every** consecutive logarithmic window, with
the same bounds. They do not assert that distant windows cannot
share factors. In §4 we allow polynomial spread. In particular the
conclusions for a narrow band of endpoints allow excursions outside
that band between them.

## 1. A slope cannot simulate a small equation

We use the sequence-field convention of [Sliding §2](SLIDING.md).
Take the ultraproduct of the rationals along a nonprincipal ultrafilter,
and write k for the subfield of sequences of logarithmic height \(o(H)\).
Bounds and limits here are taken along the ultrafilter. Equivalently
one can stabilize the finitely many heights and vanishing conditions
needed at each step by subsequences. All logarithms are binary.

Suppose that \(X\le x_i\le X^B\) throughout for some fixed B.
Take two dates \(u<v\) with \(v-u\gg H\). Put \(x=x_u,\ y=x_v\),
\(A=\sum_{u\le i<v} a_i\) and \(z=3^{v-u}/2^A\).
Then
\[
              \frac{y}{x}=z\left(1+O_K(H/X)\right),
                  \qquad h(z)\asymp_{K,B} H.                    \tag{1}
\]
Indeed divide the equations and multiply the factors
\(1+1/(3x_i)\). The lower bound on height follows from the numerator,
and the upper bound from (1) and the bounds on x and y.

**Separation lemma.** If \(\log x-\log y=o(H)\), then x and y are
algebraically independent over k.

Suppose there is an equation with small coefficients. Let d be its
total degree. After division by \(x^d\), the top homogeneous part
gives a nonzero polynomial P over k with
\[
               |P(z)|_\infty\le 2^{-H+o(H)} .
\]
Here \(\log z=o(H)\) and each term of lower degree individually
satisfies this estimate. Write \(P(z)=\sum_{i\in I} c_i z^i\)
with the zero coefficients omitted. Apply the
[p-adic Subspace Theorem, Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf)
to the coordinates \(c_i z^i\). Use coordinate bases at 2 and 3.
At infinity replace one coordinate by the sum. Clear all the small
coefficient denominators at a cost \(2^{o(H)}\), and clear the common
power-of-two denominator, which has product of absolute values one
over the three places. The product for the coordinate bases before
replacement is \(2^{o(H)}\), since z is supported on 2 and 3.
The replacement costs a factor at most \(2^{-H+o(H)}\). The integer
vector has norm at most \(2^{O(H)}\). In dimension one the product
bound alone is impossible. Otherwise the theorem gives a fixed
nontrivial rational linear relation on a set in the ultrafilter.
That would make z algebraic over k. A rational root of a fixed-degree
polynomial with small rational coefficients has height \(o(H)\)
by clearing denominators and the rational root theorem, contradicting
(1).

The same proof works whenever all the states between u and v are
at least \(X^\lambda\) for fixed \(\lambda>0\), by using
\(\lambda H\) in the saving. The endpoints need only agree in
logarithmic height to first order.

## 2. How a set of distant pairs uses a single prime budget

Here is the local estimate behind the counting argument. Suppose
x and y are algebraically independent over k. Consider two fixed
finite lists
\[
          f_i=x+b_i,\qquad g_j=y+c_j ,
\]
with the offsets in k distinct within each list and both lists
nonempty. We will apply this when
\[
          f_i=s_i X_i,\qquad g_j=t_j Y_j,
\]
where \(X_i,Y_j\) are positive odd integers of height \(O(H)\),
and \(s_i,t_j\) are rational units outside 2 and 3 of height \(o(H)\).
Assume the integers in the two lists are prime to three. Then
\[
      \sum_{i,j}\log\gcd(X_i,Y_j)
      \le \log\frac{W}{\operatorname{rad}(W)}+o(H)
      \le \log x+\log y+o(H),\qquad W=\prod_i X_i\prod_jY_j.
                                                                    \tag{2}
\]
The middle expression charges both repetitions across different
entries and powers within an entry. It counts the first copy of
each prime for free.

For the proof take a transcendence basis \(t'_1,\ldots,t'_r\)
from the small offsets for the field they generate over the rationals.
Use the smooth projective total-space model of [Sliding §§2–3](SLIDING.md)
for these offsets and x,y. Mark the zeros and poles of the basis,
the \(f_i\) and the \(g_j\), taking the reduced normal crossings
boundary after resolution. By independence the top logarithmic
forms
\[
       \bigwedge_{\nu=1}^r d\log t'_\nu
                   \ \wedge\ d\log f_i\ \wedge\ d\log g_j
\]
are nonzero sections of the log canonical bundle. Their coefficients
in the common frame ending in \(dx\wedge dy\) are \(1/(f_i g_j)\).
For a fixed finite list, the external theorem on this total space
bounds the height of the projective tuple of these coefficients by
\[
       \log\operatorname{rad}\Big(\prod_i X_i\prod_j Y_j\Big)+o(H).
                                                                    \tag{3}
\]
Indeed the rational sequence avoids each fixed exceptional locus,
the ambient ample height is \(O(H)\), and the offsets and basis
cost \(o(H)\) in height. The primes 2 and 3 cost at most a constant
in the truncated count.

At a prime \(p>3\), put \(u_i=v_p(X_i),v_j=v_p(Y_j)\) and
\(U=\max_i u_i,V=\max_j v_j\). The local contribution on the left
of (3) is \((U+V)\log p\), because the two maxima can be taken
independently. At the other places use a single coordinate and
the product formula. These places cost at most
\(\log x+\log y+o(H)\). Consequently
\[
       \sum_{p>3}\big(U+V-{\bf1}_{U+V>0}\big)\log p
                               \le \log x+\log y+o(H).             \tag{4}
\]
Within either list the sum of the logs of pairwise gcds is \(o(H)\),
since the gcd outside six divides the numerator of a nonzero
difference of small offsets. This controls all the nonmaximal
valuations, including ties. Thus
the middle expression of (2) agrees with the left side of (4)
up to \(o(H)\). In the cross gcd sum the nonmaximal valuations
cost at most a fixed multiple of the same error, and the remaining
charge \(\min(U,V)\) is at most the summand of (4) in units of
\(\log p\). This proves (2).

## 3. Unequal heights and a bound with no conjectural input

We give an elementary replacement for the separation lemma in
exactly the situation of large common factors. Suppose
\[
        \log x=(\alpha+o(1))H,\qquad \log y=(\beta+o(1))H,
                    \qquad 0<\alpha\ne\beta>0.
\]
Suppose x,y are algebraically dependent over k. Their ideal of
relations is generated by one irreducible polynomial \(F(S,T)\)
over k, since either integer individually is transcendental by the
rational root theorem. Write
\[
         M=\max\{\alpha i+\beta j:[S^i T^j]F\ne0\}.
\]
At least two different monomials have maximal weight. Otherwise
the largest term in absolute value dominates exponentially at x,y.
In particular \(\alpha/\beta\) is rational. There are positive
integers p,q with \(p\alpha=q\beta\le M\) by taking the differences
of the two exponent vectors. It follows that
\[
                 \alpha\beta/M\le|\alpha-\beta|,                 \tag{5}
\]
since \(p\ne q\) and \(p\alpha=q\beta\).

For \(a,b\in k\) put
\[
        d(a,b)=\sum_{\ell>3}\min\{v_\ell(x-a),v_\ell(y-b)\}_+
                                                 \log\ell,
\]
where the sum runs over primes. Except at the finitely many
singular points of F in \(k^2\), we claim
\[
                      d(a,b)\le(\alpha\beta/M+o(1))H .            \tag{6}
\]
If \(F(a,b)\ne0\), substituting x,y and bounding the denominators
of the coefficients and of a,b proves \(d(a,b)=o(H)\).
Otherwise take a smooth point and let \(\mathfrak m=(S-a,T-b)\)
in \(k[S,T]/(F)\). For each fixed positive integer L the quotient
by \(\mathfrak m^L\) has dimension L over k. Indeed modulo powers
of the maximal ideal the coordinate with nonzero partial derivative
can be solved for successively as a polynomial in the other centered
coordinate, giving the truncated power series ring.

There are
\[
                   \frac{M}{\alpha\beta}R+O_F(1)
\]
independent classes represented by polynomials of weight at most R
as R increases. To see this, order monomials by weight with a
lexicographic tie breaker. If the leading monomial of F is
\(S^iT^j\), retain precisely the monomials not divisible by it.
They form a basis by polynomial division. The count is that of
the first i columns and first j rows below the line, with the
finite overlap counted once. Now take \(R=(\alpha\beta/M+\epsilon)L\)
and fix L large. There is a polynomial G of weight at most R
with nonzero class in \(\mathfrak m^L\), by the dimension inequality.
Thus \(G(x,y)\ne0\). Its absolute value is at most \(2^{(R+o(1))H}\)
and its denominator costs \(o(H)\). On the other hand, writing G
modulo F as a combination of the centered monomials of total degree
L shows
\[
                       L d(a,b)\le RH+o(H).
\]
More explicitly, at each prime with both orders positive the
valuation of each term is at least L times their minimum, less
only the denominator cost of its polynomial coefficient evaluated
at the integers x,y. A common denominator for all the coefficients
has logarithm \(o(H)\). Clear it before taking absolute values.
Letting \(\epsilon\) decrease proves (6). All polynomial identities
here are finite equalities over the sequence field. No estimate
uniform in the degree of F is needed.

## 4. The full counting theorem

Fix \(B\ge1,K,\delta>0\) and suppose \(X\le x_i\le X^B\)
throughout the segment of at most \(KH\) odd departures.
Under the Vojta hypothesis above,
\[
 \boxed{\quad
   \#\left\{(i,j): i<j,\quad
      \gcd(x_i,x_j)\ge X^\delta\,\max(x_i/x_j,x_j/x_i)
     \right\}=O_{B,K,\delta}(1).\quad}                             \tag{7}
\]
Both endpoints may move. There is no upper bound required on
individual \(a_i\). For fixed D, the original assertion follows
by taking \(B=2\) and replacing \(\delta\) by \(\delta/2\).

Suppose the number of pairs tends to infinity. Keep an unbounded
sublist on which both date ranges have diameter \(o(H)\) and both
logarithmic height ranges have diameter \(o(H)\). This follows
by dividing each of the four normalized coordinates into m intervals,
where m tends to infinity sufficiently slowly compared with the
fourth root of the number of pairs. If unboundedly many pairs involve
date zero, start with those pairs. Otherwise discard pairs involving
date zero. Every date after the first gives a state prime to three.
For the singleton left list consisting just of date zero, (4)
still holds outside six even if x is divisible by three. The
single-coordinate estimate uses the product formula and costs
at most \(\log x+\log y+o(H)\) at the three remaining places
regardless of this valuation. No cross gcd contains three.

The two clusters must be separated by \(\gg H\) dates. Indeed
for a pair with \(j-i=o(H)\) the exponent
\(A_{ij}=\sum_{i\le h<j}a_h\) satisfies
\[
       A_{ij}=(j-i)\log3+\log(x_i/x_j)+o(1).
\]
The gcd divides \(C_{ij}\) from [Sliding §1](SLIDING.md), and
\(C_{ij}\le(j-i)3^{j-i}2^{A_{ij}}\).
Thus \(\log\gcd(x_i,x_j)\le|\log x_i-\log x_j|+o(H)\),
contrary to (7).

Take the earliest dates u,v of the left and right clusters as
anchors. Within either cluster the total exponent from its anchor
to any chosen date is \(o(H)\), by the same exponent formula.
Consequently for left and right dates respectively
\[
      x_i=\frac{3^{i-u}}{2^{A_{ui}}}(x+b_i),\qquad
      x_j=\frac{3^{j-v}}{2^{A_{vj}}}(y+c_j),\qquad
      b_i=C_{ui}/3^{i-u},\qquad c_j=C_{vj}/3^{j-v},
\]
using zero at the anchor. The offsets have height \(o(H)\) and
increase strictly within each cluster, by their positive sum
formula. Thus distinct date pairs give distinct points
\((-b_i,-c_j)\) in \(k^2\). Here and below, when taking any fixed
number of pairs one stabilizes the pattern of repeated dates.

If x,y are independent, take more than \(2B/\delta\) distinct
pairs. Apply (4) to the lists of distinct dates involved, using
the same nonmaximal valuation argument as in (2). All the selected
gcds together cost at most \(2BH+o(H)\), which is impossible.
If x,y are dependent, the first-order log heights \(\alpha,\beta\)
must differ by §1. The curve F of §3 is now fixed. Take more
distinct pairs than the number of its singular points. At one of
the resulting smooth or off-curve points, (5)–(6) give
\[
          \log\gcd(x_i,x_j)
              \le (|\alpha-\beta|+o(1))H,
\]
again impossible. This proves (7).

**The only use of the preprint in this count is the independent
case.** In the dependent case the moving point bound (6) is an
ordinary dimension count on one polynomial curve.

## 5. An unconditional threshold

Without the preprint, for every fixed \(\delta>0\) the same
polynomial-spread assumptions give
\[
 \boxed{\quad
    \#\{i<j:\gcd(x_i,x_j)\ge X^\delta\sqrt{\max(x_i,x_j)}\}
                                       =O_{B,K,\delta}(1).\quad}  \tag{8}
\]
Use the same clustering. Write \(\alpha,\beta\) for the limiting
log heights over H, \(m=\min(\alpha,\beta)\) and
\(M=\max(\alpha,\beta)\). Necessarily \(m\ge M/2+\delta\),
so \(M-m<M/2\), and the argument separating the clusters applies.
Consider the rationals
\[
                          R_{ij}=\frac{y+c_j}{x+b_i}.
\]
Their denominators in reduced form are at most
\(2^{(\alpha-M/2-\delta+o(1))H}\), since the multipliers from the
actual states cost \(o(H)\). They differ from \(y/x\) by at most
\(2^{(\beta-\alpha-m+o(1))H}\) in absolute value. Two such
rationals must be equal, because
\[
                 2\alpha-M-2\delta+\beta-\alpha-m=-2\delta.
\]
Equality on two distinct pairs gives
\(c_j-c_{j'}=R_{ij}(b_i-b_{i'})\), with neither side zero.
Hence \(R_{ij}\in k\). This is impossible if \(\alpha\ne\beta\)
by its real size. If \(\alpha=\beta\), it contradicts §1.
This proves (8) without a conjectural height inequality.

## 6. Multiplicative consequences

Return to the fixed D setting. Fix r and \(0<\epsilon<1\).
Assume the preprint as in §2. Put \(\eta=\epsilon/(2r+4)\).
Delete date zero and both ends of each pair with gcd at least
\(X^\eta\). This costs only a bounded number of dates by (7).
By [Grid §1](GRID.md), delete also the states with radical at
most \(X^{1-\eta}\). Indeed every date after the first is prime
to six and the total number of shortcut steps is at most
\(KH\log3+O_D(1)\) by (1). On a repeated visit to a given
state a pair would already have been deleted. Thus the bound
on distinct cores suffices.

In any selection of at most r surviving states, a given member n
has a product of distinct primes of logarithm at least
\[
      \log\operatorname{rad}(n)-\log(n/\operatorname{rad}(n))
                     -(r-1)\eta H \ \ge\ (1-\epsilon)H
\]
for large X, where we have retained **only** the primes occurring
to exponent one in n and absent from all other selected members.
The subtractions account for repeated prime factors and the
pairwise gcd bounds. These primes certify independence even
modulo powers. For any integer \(d\ge2\), if a product of selected
members with integer exponents equals a d-th power of a rational
times a rational supported on 2 and 3, then every exponent is
divisible by d.

For example, for every fixed k, after a bounded deletion the
products of k surviving states, with repetitions allowed, are
all distinct up to permutation. Their number from L survivors is
exactly \(\binom{L+k-1}{k}\). All these conclusions concern states
on a **single** trajectory. No assumption of independence of samples
was made. They do not yet force a drop below X.
