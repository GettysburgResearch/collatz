# A power saving for all small nonlinear equations on each shift

**Proposed written theorem.** Use the positive odd map
\(2^{a_i}x_{i+1}=3x_i+1\) on a primitive cycle. Write
\(s=\min x_i,\ p\) for its odd period, \(P=\sum_i a_i\),
\(g=\gcd(P,p)\), \(H=\log_2 s\), and \(M=\#\{i:x_i\ge4s\}\).
Assume as \(s\to\infty\) that
\[
                         s^{0.32}\le p\le s^{0.39}.                \tag{1}
\]
For \(M=o(p)\) the upper bound follows from [GROUPED](GROUPED.md)
and the lower bound follows from the additional unverified
[Chudnovsky Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11)
as in [NONCONCENTRATION](NONCONCENTRATION.md). The arguments
under (1) need neither a numerical irrationality exponent nor
the December 11 OpenAI preprints. We use the classical finite
Diophantine type of \(\gamma=\log_2 3\) with an unspecified
exponent, by linear forms in logarithms.

**Theorem.** For every fixed \(D\ge2\) there are
\(\kappa,\xi>0\) such that for each shift h the number of dates
with \(s\le x_i,x_{i+h}<4s\) satisfying **any** equation
\[
   F(x_i,x_{i+h})=0,\quad F\in\mathbb Z[U,V]\text{ irreducible
          over }\mathbb Q,\quad
   2\le\deg F\le D,\quad \max|\operatorname{coeff} F|\le s^\kappa
\]
is \(O_D(p s^{-\xi})\). We count the **union** over equations
even when they vary with the point. The bound is uniform in h,
with no requirement on g or the distance of h from any subgroup.

**Gcd application.** In [RECTANGLES](RECTANGLES.md), after the
same global deletion of dates, the count of large-gcd pairs
summed over **any interval of \(\lfloor H\rfloor\) shifts**
improves to
\[
                                 O(p/H).                          \tag{2}
\]
Use the same hypotheses on the two tested polynomials and
S-unit inequivalence as there. For one nonlinear polynomial
at both dates only marked dates need be deleted and one tests
distinct states. For raw states at any single nonzero shift h,
reinstating deleted dates therefore gives
\[
 \#\{i:\gcd(x_i,x_{i+h})\ge s^\delta\}
                    \ll_\delta M+s^{1/3-0.0001}+\frac pH .
\]
These uses of the global deletion, except in the single nonlinear
case, retain the Subspace Theorem input through WEDGE.

Indeed fix the degree bound from RECTANGLES §2. The union of
exceptional incidences of small nonlinear equations over the
indicated shifts costs \(O(Hp s^{-\xi})=o(p/H)\). On the
remaining pairs each box of side \(cH\) dates contains fewer
than the fixed K tests of RECTANGLES §2. Otherwise that argument
provides an equation at each of the retained hits, with log
size \(O(1+cH)\), below \(\kappa H\) for c sufficiently small.
The proof of that section works for any subset of the tests.
Cover the strip of shifts by \(O(p/H)\) such boxes as in
RECTANGLES. This proves (2).

## 1. The thin strip and the phase grid

Take \(X=x_i,\ Y=x_{i+h}\) in the test range. For \(0\le h<p\),
the product of the odd steps gives
\[
         \log_2(Y/X)=hP/p+n_i+O(p/s),\qquad n_i\in\mathbb Z .
\]
Indeed every logarithmic correction is \(O(1/s)\), and
\(P/p=\gamma+O(1/s)\). Consequently there are boundedly many
slopes \(\theta\in[1/8,8]\), depending on the shift and cycle,
such that all pairs under consideration are covered by
\[
                          |Y-\theta X|\ll p.                      \tag{3}
\]
We handle each strip separately.

Let \(L=p/g\). Starting at the minimum and using the same
argument,
\[
   \|\ L\log_2(X/s)\ \|_{\mathbb R/\mathbb Z}\ll Lp/s .            \tag{4}
\]
More precisely, before multiplication by L the fractional part
lies within \(O(p/s)\) of a grid point \(j/L\), with each grid
point assigned to exactly g dates over the lap. Thus every
interval of width w in \(X/s\in[1,4]\) costs
\[
                          O(p(w+p/s+1/L))                         \tag{5}
\]
dates by the logarithmic change of variables. For some fixed
\(\nu>1\) the classical bound \(\|L\gamma\|\gg L^{1-\nu}\)
holds for every positive L. Since \(LP/p\) is integral and
\(\|L\gamma\|\ll L/s\), we have \(L\gg s^{1/\nu}\).
In particular (5) saves a power for power-short intervals.

We prove a saving for each equation separately that stays
bounded away from zero as \(\kappa\) decreases. The number of
equations is at most \(s^{O_D(\kappa)}\), so a final decrease
of \(\kappa\) proves the union bound. Use \(\kappa\) sufficiently
small in terms of D throughout. We may assume F absolutely
irreducible by [RETURN_HEIGHTS §1](RETURN_HEIGHTS.md), since it
contains the large rational point under test.

## 2. An integer determinant estimate in a narrow box

The following elementary instance of the determinant method
will be useful. Let G be an absolutely irreducible integral
polynomial of total degree at most D, of coefficient size
\(s^{O_D(1)}\). Write \(e=\deg_U G\). The number of its
integer zeros with
\[
                       |U|\le4s,\qquad |Z|\le s^\tau
\]
is \(O_D(s^{0.27})\) in either of these cases, with the
constant allowed to depend on the fixed coefficient exponent.
\[
        \tau=0.71,\ e\ge3\qquad\text{or}\qquad
        \tau=0.45,\ e\ge2.                                        \tag{6}
\]

Discard the boundedly many singular points by Bézout with a
nonzero partial derivative. Cover the other points by boundedly
many primes \(\ell\) between \(s^{0.26}\) and \(s^{0.27}\)
at which the point is nonsingular modulo \(\ell\). Indeed the
integer partial derivatives have magnitude at most \(s^{O_D(1)}\)
in the box. Choose enough distinct primes that their product
exceeds this bound, using Bertrand's postulate repeatedly.
At each prime there are \(O_D(\ell)\) nonsingular residue
classes, since a nonzero polynomial modulo \(\ell\) has at
most \(D\ell\) zeros there. A polynomial that is zero modulo
\(\ell\) admits no nonsingular classes.

In one such class take the \(m=en\) monomials
\(U^aZ^b,\ 0\le a<e,\ 0\le b<n\), for n a large fixed integer.
On any m points their evaluation determinant is divisible by
\(\ell^{m(m-1)/2}\). In fact, relative to the first point
in that class, one coordinate difference is an integral
\(\ell\)-adic power series in the other. Solve successively
for its coefficients by the unit partial derivative, with
constant term zero. At arguments in \(\ell\mathbb Z_\ell\)
the series converges and gives the unique solution in the
class, since the divided difference in the solved variable
is a unit. Expand each monomial column using the free
coordinate difference. Only distinct powers can contribute
to a nonzero determinant, proving the divisibility by
multilinearity and passage to the limit.

The log of the absolute determinant, if nonzero, is at most
\[
   \log_2(m!)+\tfrac12m(e-1)\log_2(4s)
                       +\tfrac12m(n-1)\tau H .
\]
But the divisibility requires at least \(0.26H m(m-1)/2\).
This is impossible for large fixed n and then large s since
\(\tau/e<0.26\) in (6). Hence a nonzero combination of the
monomials vanishes on the class. Its degree in U is less
than e, so it is coprime to G. Bézout bounds the number of
points in this class in terms of D and n. This proves (6).

## 3. Reducing to a short rational slope

First suppose \(d=\deg F\ge3\). By pigeonholing multiples
of \(\theta\) choose coprime integers \(A,B\), \(1\le B\le
\lfloor s^{0.30}\rfloor\), with
\[
                        |B\theta-A|\ll s^{-0.30}.
\]
Thus \(Z=BY-AX\) is an integer with \(|Z|\le s^{0.71}\)
by (1) and (3). Put
\[
                         G(U,Z)=B^d F(U,(Z+AU)/B).
\]
This is integral, absolutely irreducible and of coefficient
size \(s^{O_D(1)}\). Unless the leading form \(F_d\) vanishes
at \((1,A/B)\), the coefficient of \(U^d\) is nonzero.
Then (6) bounds the number by \(O_D(s^{0.27})\), enough
since X is distinct on distinct dates. In the exceptional case
the rational root theorem gives \(|A|,B\le s^\kappa\)
after removing any factors at zero from \(F_d(1,V)\).

Here is the corresponding reduction for conics. Write
\[
          F=aU^2+bUV+cV^2+d_1U+e_1V+f,\qquad \Delta=b^2-4ac.
\]
For \(\Delta\ne0\) there are \(s^{O(\kappa)}O(\log s)\)
points. If \(a=c=0\), use
\((bX+e_1)(bY+d_1)=d_1e_1-bf\) with nonzero right side
by irreducibility and count divisors. Otherwise exchange
coordinates if needed for this calculation to take \(a\ne0\).
Put \(K=2bd_1-4ae_1,\ W=d_1^2-4af\). Then
\[
        U'=2\Delta Y+K,\qquad V'=2(2aX+bY+d_1),\qquad
            (U')^2-\Delta(V')^2=K^2-4\Delta W=:N .
\]
This change is invertible over the rationals, and \(N\ne0\)
by absolute irreducibility. There are \(O(|N|^2)=s^{O(\kappa)}\)
residue pairs modulo \(|N|\). In one residue pair the quotient
of \(U'+V'\sqrt{\Delta}\) from two solutions, computed by
multiplying by the conjugate and dividing by N, has the form
\(u+v\sqrt{\Delta}\) with integral u,v and
\(u^2-\Delta v^2=1\). For negative \(\Delta\) there are at most
four such elements. For positive \(\Delta\), two distinct
positive real values of the original expression in one class
are separated by a factor of at least two, since a norm-one
quotient greater than one has integer half-trace at least two.
The same holds for negative values in magnitude. This calculation
also works for square \(\Delta\) using the two evaluations at
\(\pm\sqrt\Delta\), with the second determined by N and the
first. The magnitudes are bounded above and below by fixed
powers of s, proving the conic count.

For \(\Delta=0\), the top form is a constant times the square
of a rational linear form \(BV-AU\) of coprime coefficients
of size at most \(2s^\kappa\). Take \(B>0\), since the case
\(B=0\) is impossible by a single dominant term at the tested
point. The equation implies \(|Z|=|BY-AX|\le s^{1/2+O(\kappa)}\)
by the size of the lower terms and of the nonzero rational
constant. Use the same polynomial G as above.

We have reduced to
\[
 \begin{split}
      &Z=BY-AX,\quad |Z|\le s^{0.71},\quad |A|,B\le2s^\kappa,\\
      &G(X,Z)=0,\qquad \max|\operatorname{coeff}G|
                                        \le s^{O_D(\kappa)} .
 \end{split}                                                       \tag{7}
\]

## 4. When the distance from the rational line is large

Suppose \(|Z|\ge s^{0.45}\) in (7). Write
\(\lambda=B\theta-A\). By (3),
\[
           Z=\lambda X+O(s^{0.39+\kappa}),\qquad
                  s^{-0.56}\le|\lambda|\le s^{-0.28}.
\]
For fixed G write \(g_{ab}\) for its coefficients. Set
\[
              T=\max_{a,b}|g_{ab}|s^{a+b}|\lambda|^b,\qquad
              J(u)=T^{-1} G(su,\lambda su).
\]
Some coefficient of J has magnitude at least \(1/2\).
Indeed in each total degree the term of smallest b present
dominates all the others by integrality, (7), and the upper
bound on \(|\lambda|\). In particular there is no cancellation
of the term realizing T beyond a vanishing relative error.
On the other hand at a tested point \(u=X/s\in[1,4]\),
\[
                              |J(u)|\le s^{-0.04}
\]
for sufficiently small \(\kappa\) and large s, by replacing
\(\lambda X\) by Z with relative error
\(O(s^{0.39+\kappa-0.45})\) in each monomial.

All such u lie in a bounded number of intervals of width
\(O(s^{-0.02/D})\). Otherwise one could choose \(D+1\)
values at separation at least \(s^{-0.02/D}\), and Lagrange
interpolation would bound every coefficient by
\(O_D(s^{-0.04}s^{0.02})\), a contradiction. Equation (5)
now gives the required power saving.

## 5. When the distance from the rational line is small

It remains to handle \(|Z|\le s^{0.45}\) in (7).
If \(\deg_U G\ge2\) use (6). Degree zero in U would contradict
absolute irreducibility in degree at least two. Thus write
\[
                        G(U,Z)=A_1(Z)U+B_1(Z).
\]
If \(A_1\) is nonconstant, the nonzero resultant of \(A_1,B_1\)
has size \(s^{O_D(\kappa)}\). Since \(A_1(Z)\) divides
\(B_1(Z)\) at the integer solution and cannot vanish there,
\(|A_1(Z)|\le s^{O_D(\kappa)}\). The polynomial root bound
gives \(|Z|\le s^{O_D(\kappa)}\), then \(X\le s^{O_D(\kappa)}\),
impossible. Therefore
\[
                 X=R(Z),\qquad R=-B_1/A_1,\qquad\deg R=d .
\]
The coefficients of R are bounded by \(s^{O_D(\kappa)}\)
and the leading one has absolute value at least
\(s^{-O_D(\kappa)}\). Comparing the top term with the others
and using \(s\le X<4s\) gives
\[
                         |Z|=s^{1/d+O_D(\kappa)}.
\]
This excludes \(d=2\), and for \(d\ge4\) counting Z alone
gives \(O(s^{0.26})\) points. The remaining cubic case is
close to the period scale, so we use the phase condition (4).

Here \(s^{0.33}\le|Z|\le s^{0.34}\). On each of the two
real intervals so defined, the function
\[
                         f(z)=L\log_2(|R(z)|/s)
\]
has negative second derivative of magnitude comparable to
\(L/|z|^2\). This follows by differentiating twice and using
the uniform dominance of the cubic term also in the derivatives.
The integer Z under test admits an integer m with
\(|f(Z)-m|\ll Lp/s\). Divide the two intervals into pieces
of length \(s^{0.07}\). On each piece all these lattice
points \((Z,m)\) are collinear. Indeed the determinant of
three rows \((1,Z,m)\) has absolute value at most
\[
                  O\big(s^{0.21}L s^{-0.66}
                           +s^{0.07}Lp/s\big)=o(1)
\]
by subtracting a tangent line, since \(L\le p\le s^{0.39}\).
It must vanish by integrality.

The integers m are unique for large s since \(Lp/s=o(1)\).
Thus for a piece with at least two hits the line is the graph
of an affine function. Subtract it from f. The resulting
function has second derivative at most \(-c L s^{-0.68}\)
for some \(c>0\). Where its magnitude is \(O(Lp/s)\) it
lies on at most two intervals of length
\[
                          O(s^{0.34}\sqrt{p/s}).
\]
Indeed split at a possible maximum into monotone parts.
On either part a change over distance t has magnitude at
least \(c Ls^{-0.68}t^2/2\) by integrating from the endpoint
with smaller absolute derivative. Hence each piece costs
\(O(1+s^{0.035})\) integers Z. There are \(O(s^{0.27})\)
pieces, giving \(O(s^{0.305})\) points altogether.

By (1) every case thus saves a fixed power relative to p,
uniformly for small \(\kappa\). Taking the union as in §1
finishes the theorem.
