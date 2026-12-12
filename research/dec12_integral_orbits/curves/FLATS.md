# Short algebraic relations force a short list of linear equations on the dates

**Proposed theorem.** Consider the odd or shortcut clock on positive integers.
The following are examples of the result. All constants in them are uniform in
the starting value. Let n be large.

* On n odd dates with states at least \(n^C\), only \(O(n^\varepsilon)\)
  of the states can be expressed as
  \[
       \frac{\sum_{j=1}^k a_j 2^{h_j}}{\sum_{j=1}^k d_j2^{g_j}},
               \qquad |a_j|,|d_j|\le n^D,\qquad a_j,d_j\in\mathbb Z .
                                                               \tag{1}
  \]
  Here \(k,D,\varepsilon>0\) are fixed first and C is sufficiently large.
  **All** the exponents are arbitrary integers. Coefficients, signs and
  exponents may change on every date. The estimate still holds with a
  relative error \(n^{-C}\) and with fixed-rank real coefficient pools
  as defined below. On shortcut dates the same result holds with 3
  in place of 2.
* On an arbitrary segment of N **distinct** odd states, at most
  \(O(N^{1-\delta})\) are of the form (1) with coefficients bounded by
  \(N^\delta\), for some \(\delta>0\) depending on k. This needs no
  assumption about heights or drift. In particular it applies on a lap
  or throughout any interval on an escape. There is the same ternary
  conclusion for distinct shortcut states.
* On the high segments of the first assertion there is a single set of
  \(n^{1-o(1)}\) dates, in the sense specified in §5, on which all
  short linear combinations of the **leading mantissas** with integer
  coefficients bounded by \(n^D\) are separated from zero. Neither the
  coefficients nor the signs have to be chosen in advance.

The general statement is about several paths, arbitrary polynomials of
bounded degree, and the set of dates of any approximate cancellation.
The tool is [Habegger, Theorem 10](https://arxiv.org/pdf/1608.04547#page=24).
The application to the logarithms of these clocks follows
[Few sums, PR 234](https://github.com/GettysburgResearch/collatz/blob/121ac26146953d1d3e6df11487c3e6aad7766dea/research/integer-fibres-20261212/waves/FEW_SUMS.md).
There the weights are fixed throughout the count. We allow the
coefficients to vary even in one count and allow unbounded powers of
the folding base. This requires separating coefficients close to
cancellation before applying the definable estimate. Compare also
[Sparse states, PR 232](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/sparsity/SPARSE_STATES.md)
for a different class with several primes and exceptional periodic
intervals.

## 1. A statement with moving coefficients

Use either of these clocks consistently in all slots.

| clock | law | base b | angle increment \(\alpha\) |
|---|---|---|---|
| odd | \(2^{a_i}x_{i+1}=3x_i+1,\ a_i\ge1,\ x_i\) odd | 2 | \(\log_2 3\) |
| shortcut | \(2x_{i+1}=3^{e_i}x_i+e_i,\ e_i=x_i\bmod2\) | 3 | \(-\log_3 2\) |

Fix positive integers \(r,d,k,m\) and real \(D,\varepsilon>0\). Use
r slots, each supplied with a path \(x^{(j)}_0,\ldots,x^{(j)}_{n-1}\).
The paths may coincide. Fix any real vector \(\theta\in\mathbb R^m\),
allowed to depend on everything except the choice of the individual
tuple within the count. Available coefficients are
\[
            A=\sum_{l=1}^k b^{h_l}\langle u_l,\theta\rangle,
   \qquad h_l\in\mathbb Z,\quad u_l\in\mathbb Q^m,\quad
                       H(u_l)\le n^D.                             \tag{2}
\]
H is the largest of the absolute numerators and positive denominators
in reduced form. Zero terms are allowed. This includes arbitrary
rank-m generalized arithmetic progressions of polynomial side lengths,
after including the offset as an extra generator.

There exists C such that, if all states are at least \(n^C\), one
can specify a set of integers \(\mathcal E\), of size \(O(n^\varepsilon)\),
with the following property. At a tuple \(i\in[0,n)^r\) of integer
dates put \(X_j=x^{(j)}_{i_j}\). Suppose that on a subset
\(\mathcal A\subseteq\{0,\ldots,d\}^r\) we have
\[
  0<B=\max_{a\in\mathcal A}|A_a X^a|,\qquad
            \left|\sum_{a\in\mathcal A} A_a X^a\right|\le n^{-C}B .
                                                                  \tag{3}
\]
Here \(X^a=\prod X_j^{a_j}\). Then there are distinct
\(a,a'\in\mathcal A\) with
\[
                         (a-a')\cdot i\in\mathcal E.              \tag{4}
\]
The same list covers **all** coefficients (2), including choices
made after seeing the observations. We may freely replace any
individual state by its mantissa \(Y_j=b^{\{\log_b X_j\}}\), since
the integral powers of b are already available. A nonzero vector
\(a-a'\) gives at most \(n^{r-1}\) possible tuples per right hand
side. This bound is independent of the number of polynomials.

The proof first establishes a bounded version and then removes two
different sources of unbounded coefficients.

## 2. The bounded version

For each slot one has
\[
 Y_j=y_{j,0}\, b^{L_j}\big(1+O(n^{1-C})\big),\qquad
  L_j=\alpha i_j-q_j,\quad q_j\in\mathbb Z,\quad
             |q_j|\le 4n,\quad |L_j|\le 2,                       \tag{5}
\]
where \(y_{j,0}\) is the initial mantissa. Multiply the step
identities, using at most n factors \(1+1/(3x)\) at odd
departures. The change in integer parts, and on the shortcut clock
the number of odd departures, are absorbed in \(q_j\).

For the moment suppose that in the polynomial in the Y variables
all coefficients are just \(\langle u_a,\theta\rangle\) with
\(H(u_a)\le n^D,\ \|\theta\|_\infty\le1\), and
\[
                 \max_a|\langle u_a,\theta\rangle|\ge n^{-D}.
\]
Extend by zero outside the support. If (3) holds, divide the
coefficients by an integer \(M=\lceil n^D\rceil\). By (5) the point
with coordinates
\[
 z=(i_j,q_j)_j,\qquad v_a=u_a/M,\qquad
 t=\sum_a\langle v_a,\theta\rangle y_0^a b^{a\cdot L}
\]
has \(|t|\ll n^{1-C}\). Each v lies in the unit cube in absolute
value. Some coefficient after division is at least
\(\tfrac12 n^{-2D}\) in absolute value.

Take the closed family given by the displayed equation for t, with
\(|L_j|\le2,\ |v_{a,l}|\le1\) and parameters
\((\theta,y_0)\in[-1,1]^m\times[1,b]^r\). It is definable in the
polynomially bounded structure of restricted analytic functions,
since all arguments of the exponentials are bounded. **The rational
rows v are spatial coordinates.** They are not family parameters.
Thus there is just one fiber to cover. The rational point
\((z,v,0)\) has height at most \(T=n^U\) for some fixed U.

Apply Habegger's Theorem 10 of the cited paper with degree one
and exponent \(\varepsilon/U\). In its notation choose \(\lambda\)
so large that \(\theta_{\rm H}\lambda U> 2D+B_0+10\), also
\(\lambda\ge1/\theta_{\rm H}\). Here \(B_0\) is any fixed exponent
in \(\|h\alpha\|_{\mathbb R/\mathbb Z}\gg |h|^{-B_0}\) for nonzero
integer h, available by the two-logarithm bound used in Few sums.
Choose \(C>U\lambda+3\). Then our points are within
\(O(T^{-\theta_{\rm H}\lambda})\) of \(O(n^\varepsilon)\)
connected pieces open in smooth real algebraic loci, lying in
fibers with parameters changed by at most that same tolerance.
Include the extra coordinate t as above to have the same exact
defining equation at all points before taking this cover.

On a piece, group monomials by \(a\cdot L\) modulo **constant
functions on that piece**. Each group separately sums to zero,
with \(-t\) included in the constant-exponent group. Here are
details of the independence being used. In local nonsingular
projection coordinates the entries of z, v and t are algebraic
analytic functions. Distinct exponent classes have nonconstant
differences on every open subchart by analytic continuation.
Restrict to a generic line in the chart on which all those
differences remain nonconstant, through a point where every
nonzero group coefficient is nonzero. This is possible by avoiding
finitely many proper analytic zero sets and tangent hyperplanes.
In one variable exponentials with exponents distinct modulo constants
are independent over algebraic functions. Otherwise divide a shortest
relation by one term and differentiate. A nonconstant exponent
difference g would satisfy \(dg=-df/f\) for a nonzero algebraic
function f. On the compact smooth curve of the combined function
field a pole of g makes this impossible by pole order. A point
piece has only one class. This proves the group assertion, as in
§1 of Few sums, now with variable algebraic coefficients on the piece.

At a covered point choose a largest term of the sum defining t.
It has magnitude \(\gg n^{-2D}\), also at the nearby piece point
by the parameter and coordinate bounds. Since \(-t\) there is
negligible by comparison, another monomial in this group must have
magnitude \(\gg n^{-2D}\) there. It also belongs to the original
support. Thus \((a-a')\cdot L\) is constant on the piece.
For any fixed such pair, two covered integer tuples give values of
this form differing by \(O(T^{-\theta_{\rm H}\lambda})\). Their
integer projections \((a-a')\cdot i\) therefore coincide by the
bound with \(B_0\). List the one possible value per pair per piece.
This proves (4) in the bounded case. The same reasoning applies to
**each** term of size at least a specified inverse power of n,
by increasing C and the precision in this paragraph.

## 3. Coefficients with widely different sizes

We use the following elementary fact on a finite collection of rows
\(u\in\mathbb Q^m,\ H(u)\le n^D\). The nonzero real numbers
\(\langle u,\theta\rangle\) can be split into at most m classes.
On each class there is a scale \(R>0\) and a common vector
\(\theta'\in[-1,1]^m\) such that
\[
       \langle u,\theta\rangle=R\langle u',\theta'\rangle,\qquad
      H(u')\le n^E,\qquad n^{-E}\le|\langle u',\theta'\rangle|\le1
                                                                  \tag{6}
\]
for some fixed E depending only on m,D.

Indeed let R be the maximum absolute value and choose a row attaining
it. In the span of the collection, choose a basis from the rows.
By Cramer's rule the coordinates of **any** row in **any** such
basis have height at most \(n^{E_0}\) with fixed \(E_0\), taking
a nonsingular minor and clearing the bounded number of denominators.
Use the coordinates as \(u'\), and the basis evaluations divided
by R as \(\theta'\), padding with zeros. Keep rows with value at
least \(Rn^{-E_0-2}\) in absolute value. The remaining rows span
a strictly smaller space, or a basis among them would express the
maximizer with absolute value at most \(mR/n^2\). Iterate on that
smaller space. This proves (6). No condition number for the
original real parameters is required.

Apply (6) to all nonzero summands before multiplication by powers
of b. Write \(R=b^h r_0\) with \(1\le r_0<b\). Absorb h into
the unrestricted exponents of (2), and concatenate the at most m
vectors \(r_0\theta'\), using a single common vector of sup norm
at most b. Consequently, after changing fixed parameters, all
individual terms of (2) have form
\[
             b^h a,\qquad a=\langle u,\xi\rangle,\qquad
             n^{-E}\le |a|\le b,\quad H(u)\le n^E,\quad
                   \|\xi\|_\infty\le b.                          \tag{7}
\]
All changes are simultaneous across the entire collection. Infinite
choices of powers cause no problem since there were finitely many
rational rows.

## 4. Removing the unbounded exponents

Work in the Y variables and induct on a bound J for the total number
of individual terms over all monomials in (2), starting with
\(J=k(d+1)^r\) as the target. The induction statements allow every
fixed row dimension and height exponent and arbitrary real vectors.
With at most one nonzero term the claim is immediate for large n.

For the induction step use (7). For a given polynomial, order the
terms of each monomial by descending h. If any monomial has at least
two terms and its first two exponents differ by at most
\((E+4)\log_b n\), combine them exactly by factoring out the lower
power of b. The resulting row has polynomial height with a new fixed
exponent, the parameter vector remains common, and the number of
terms drops. Invoke the induction hypothesis on the entire reduced
family. This handles all such polynomials in one count, including
ones with exact cancellation. One may remove an identically zero
monomial.

Otherwise each monomial is dominated by its leading term. In any
monomial with leading exponent h the remaining terms sum in absolute
value to at most \(Jb\, b^h n^{-E-4}\), and so its coefficient
has absolute value at least \(b^h n^{-E}/2\). Let H be the overall
largest exponent. Because \(1\le Y_j<b\),
\[
              \tfrac12 b^H n^{-E}\le B\le J b^{1+rd} b^H .
\]
Choose a constant W **after** taking an induction threshold \(C_1\)
for at most \(J-1\) terms with the row and parameter bounds of (7),
so \(W>C_1+E+5\). If any term has exponent below \(H-W\log_b n\),
drop one such term. The change in the polynomial at Y, and in B,
is at most \(b^{1+rd} b^H n^{-W}\). Thus the new B is at least half
of the old one and (3) holds with exponent \(C_1\) if we had taken
\(C>C_1+2\). Apply induction.

In the only remaining case divide by \(b^H\). All remaining row
heights after summing within each monomial are polynomially bounded
with fixed exponent depending on W, and some coefficient has
magnitude at least \(n^{-E}/2\). Rescale the parameter vector and
the coefficients by a common factor \(1/b\) if needed. The bounded
case §2 applies. Take the union of the lists from the finitely many
cases, increasing C to meet all their thresholds. This proves (4).
In particular the dependence on W never enters the earlier induction
threshold used to choose W.

## 5. Consequences

For (1) use the linear polynomial with the given denominator as
slope and the negative numerator as constant term. The condition
\(|x-P/Q|\le n^{-C}|x|\) with \(Q\ne0\) implies (3).
The exponent difference is 1, so the date itself, up to sign,
belongs to \(\mathcal E\). This includes the case \(Q=1\) and
arbitrary real coefficient pools (2) for P. For example one may
choose a different signed string of at most k binary runs of ones
at every odd date. Each run is a difference of two powers of 2.
A ternary string with at most k constant nonzero runs works in
the other clock, using the fixed denominator 2.

To remove the height assumption take \(\varepsilon=1/2,\ D=1\)
in the univariate result and choose
\(0<\beta<\min(1/2,1/(2C))\). Break N distinct states into pieces
of \(n=\lfloor N^\beta\rfloor\) dates. There are at most \(n^C\)
pieces with a state below \(n^C\), by distinctness. The total
number of exceptional dates including the final incomplete piece
is at most
\[
                    O\big(n^{C+1}+Nn^{-1/2}+n\big).
\]
Take \(0<\delta<\min(\beta/2,1-\beta(C+1))\).
For large N the coefficient bound \(N^\delta\) is at most n.
With a further fixed choice of precision one may permit relative
errors \(N^{-C'}\) also. This argument charges every visit, with
no assumption that all small visits occur in one part of the path.

Finally fix \(R,D>0\) with R integral. In the high segment, allow
at most R distinct dates and a linear combination of their
mantissas with nonzero signed integer coefficients at most \(n^D\)
in absolute value. Use only the monomials \(X_j\). By (4), for
each combination of relative size at most \(n^{-C}\), **some
two dates** differ by an element of a common set of
\(O(n^\varepsilon)\) differences. Take the union for all
\(2\le r\le R\), and symmetrize. Greedily keep a date and discard it
and its listed neighbors. This keeps \(\gg n^{1-\varepsilon}\) dates
on which no such combination is small. The estimate is uniform in
all coefficients and all choices of the dates within this set.
Here the meaning of the exponent \(1-o(1)\) is that any fixed
loss \(\varepsilon>0\) can be used by choosing C accordingly.
The same conclusion holds at once for arbitrary powers of b
multiplying the individual coefficients in (2), provided smallness
is measured relative to the largest term as in (3).

The assumption \(n^C\) can be very large and the estimates do not
exclude exponentially growing orbits. Even complete absence of
states of form (1) is consistent with the current constraints.

[DateSet.lean](DateSet.lean) checks two finite steps in Lean 4.36.
Theorem `drop` checks the relative perturbation in §4 for a linear
ordered field. Theorem `thin` constructs the retained set from the
symmetric set of forbidden differences with zero adjoined. It gives
\(|T|\cdot |D|\ge |S|\) for any finite input set S of dates and any
such forbidden set D. The definable estimate, coefficient reduction
and asymptotic conclusions are written arguments.
