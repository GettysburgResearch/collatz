# A complete denominator bound from a sparse polynomial difference

Let a positive rational cycle satisfy \(2^{a_i}x_{i+1}=3x_i+1\), with
\(a_i\ge1\), odd-step period \(p\), total valuation \(s\), and
\(D=2^s-3^p>0\). Its common reduced denominator \(c\) divides \(D\).
Suppose \(\gcd(s,p)=1\). Write \(E_i=\sum_{j<i}a_j\) at a cyclic cut
where \(k_i=E_i-\lfloor is/p\rfloor\ge0\). Such a cut exists by
minimizing prefix discrepancy. Put \(r_i=p-1-(is\bmod p)\).
In \(R=\mathbb Z[X]/(X^p-2)\), the rotation-field construction sets
\(B_{r_i}=2^{k_i}\) and \(F_{r_i}=2^{k_i}x_i\), where subscripts
denote power-basis coefficients. It gives
\((X^s-3)F=B\) in \(R\otimes\mathbb Q\).
The same formula works at any cut with the stated nonnegative \(k_i\).
[Earlier rotation-field identity and degree-sensitive resultant bound](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-resolution-20261129/arithmetic/ROTATION_FIELD_DENOMINATORS.md)

## A support-sensitive bound

For any integer polynomial \(U\), set \(P=UB\), \(K=UF\) in the same
quotient ring. Suppose \(P\) has \(m\ge1\) nonzero coefficients, all
prime to 3. Write \(H=\|P\|_1\). Then
\[
 c\ \ge\ \frac{(1-3^p/2^s)3^{\lceil p/m\rceil}}{2H}.                 \tag{1}
\]
The degrees and spacing of the nonzero coefficients are arbitrary.

To prove it, use \(j_t=ts\bmod p\), \(b_t=\lfloor(t+1)s/p\rfloor-
\lfloor ts/p\rfloor\) and \(w_t=3^t 2^{-\lfloor ts/p\rfloor}\), extended
to integer \(t\). From \((X^s-3)K=P\),
\[
 w_tP_{j_t}=3(w_{t-1}K_{j_{t-1}}-w_tK_{j_t}).
\]
Telescoping forward one turn gives
\[
 3(1-3^p/2^s)K_{j_i}
       =\sum_{t=i+1}^{i+p}(w_t/w_i)P_{j_t}.                          \tag{2}
\]
Every summand on the right is bounded by \(2|P_{j_t}|\), since
\(3^p<2^s\). The nonzero summands have pairwise distinct ternary
valuations \(t-i\). In particular no coefficient of \(K\) vanishes.
On any stretch of \(L\) consecutive zero source coefficients,
\(3^L\) times the last \(K\) is a power of two times the coefficient
just before that stretch. The common denominator \(c_K\) of the
coefficients divides \(c\), which is prime to six. Thus
\(3^L\) divides the nonzero integer \(c_KK\) at that preceding cut.
There is a stretch of length at least \(\lceil p/m\rceil-1\).
Together with the uniform absolute bound from (2), this proves (1),
including with \(c_K\) in place of \(c\). In fact every coefficient of
\(K\) has reduced denominator \(c_K\), because \(2^{b_i}\) and 3 are
units at all prime factors of \(c\) and the forcing is integral.

## Full exponent for bounded support and mass

For fixed upper bounds on \(m,H\), as \(p\to\infty\) with \(s\asymp p\),
\(\gcd(s,p)=1\), \(D>0\) and \(D/2^s=\exp(-o(s))\),
\[
                        \log_2 c=s-o(s).                              \tag{3}
\]
The last gap hypothesis follows from the classical lower bound for
the linear form in two logarithms for this range of slopes.
This conclusion is ineffective because it uses an outside-\(S\) gcd
theorem. Equation (1) is effective and elementary.

Here are the details of the import. By (2),
\[
       N=DK_0=\sum_{1\le t\le p} P_{j_t}3^{t-1}2^{s-\lfloor ts/p\rfloor}.
\]
Thus \(c_K=D/\gcd(D,N)\). Along a putative countersequence, pass to
fixed \(m\) and fixed signed coefficients \(a_1,\ldots,a_m\) in
chronological order. Let the torus coordinates be
\(M=2^s/3^p\) and the \(m\) monomials
\(Z_t=3^{t-1}2^{s-\lfloor ts/p\rfloor}\) at the indicated support.
All are rational \(S\)-units for \(S=\{2,3,\infty\}\) of height
\(O(s)\). The outside-\(S\) gcd of \(M-1\) and
\(N=\sum a_j Z_j\) is exactly \(\gcd(D,N)\).

Take a translate of a connected subtorus of least dimension containing
infinitely many counterexamples, and choose its base point from them.
In Laurent coordinates on it, \(M=M_* T^d\) after a unimodular change of
basis. The character is nonconstant since \(M\) determines \(s,p\).
The polynomial \(M-1\) is irreducible over \(\mathbb Q\). Indeed the
positive real root of \(T^d=3^{p_*}/2^{s_*}\) has degree \(e\le d\);
the field norm implies \(d\mid ep_*\) and \(d\mid es_*\), whence
\(e=d\). The other torus coordinates are independent indeterminates.
If \(M-1\) divided \(N\) on this torus, \(N/(M-1)\) would be a fixed
Laurent polynomial with rational coefficients. Evaluated on the
source \(S\)-units its outside-\(S\) denominator would be bounded by a
fixed constant. This contradicts (1) for \(c_K\), which is exactly
the outside-\(S\) denominator of \(N/(M-1)=3^p K_0\) and grows
exponentially. Thus the two polynomials share no geometric component:
any shared factor over the algebraic closure would yield all its
conjugates and the irreducible rational factor.

The outside-\(S\) gcd theorem now bounds the logarithmic gcd by
\(\epsilon O(s)\) off finitely many translates of proper algebraic
subgroups. Their intersections with the chosen torus cannot support
infinitely many counterexamples by minimal dimension. Since \(\epsilon\)
is arbitrary, \(\log\gcd(D,N)=o(s)\), giving (3) for \(c_K\) and then
for \(c\). This uses the primitive-clock torus argument from the
bounded-expression result, with (1) supplying its nondivisibility
step. [Levin and Wang, Theorem 1.13(a)](https://doi.org/10.1515/crelle-2019-0033)
· [Earlier primitive-clock argument](https://github.com/GettysburgResearch/collatz/blob/ca48af42546268771e34297872783631f61e8f02/research/astra-global-rigidity-20261128/cycles/PRIMITIVE_CLOCK_EXPRESSIONS.md)

## A family with many errors at every native lag

Set \(B=\sum_{r<p}X^r+\sum_{r\in A}X^r\), where \(A\) is a proper,
nonwrapping generalized arithmetic progression
\[
 A=\{a+\textstyle\sum_{\nu=1}^d j_\nu h_\nu:
              0\le j_\nu<M_\nu\}\subset[0,p).
\]
Assume these coefficients describe a legal cycle word. With
\(U=(X-1)\prod_\nu(X^{h_\nu}-1)\), telescoping gives
\[
 P=\prod_\nu(X^{h_\nu}-1)
       +(X-1)X^a\prod_\nu(X^{M_\nu h_\nu}-1)\quad\text{in }R.
\]
This has at most \(3\cdot 2^d\) terms before collection. For bounded
\(d\), positive steps, and side lengths at least two, the exponents are
\(O_d(p)\) so reduction gives bounded mass. Whenever reduced terms
have distinct ranks, every coefficient is a signed power of two.
More generally (1)–(3) apply whenever all surviving coefficients are
prime to three.

For an explicit example take any sufficiently large prime \(p\), put
\(s=\lceil p\log_2 3\rceil\), \(h=\lfloor\sqrt p\rfloor\),
\(a=\lfloor p/8\rfloor\), \(M=\lfloor p/(4h)\rfloor\) and
\(A=a+h\{0,\ldots,M-1\}\). Define
\(E_i=\lfloor is/p\rfloor+1_A(r_i)\). The descent from the elevated
profile to the background can occur only at \(r_i\in A\subset[0,s-p)\);
at those ranks the underlying floor has increment two, so every gap
is positive. Also \(E_0=0\), \(E_p=s\). Coprimality implies this word
is primitive. Its filtered source has six distinct ranks
\(0,h,a,a+1,a+Mh,a+Mh+1\) with coefficients \(\pm1\), and (1) yields
\[
                 c\ge(1-3^p/2^s)3^{\lceil p/6\rceil}/12.
\]

In contrast to a bounded number of errors on the native clock, for
every proper temporal lag \(\ell\) and every nominal integer \(b\),
\[
             \#\{i:E_{i+\ell}-E_i\ne b\}\gg\sqrt p.
\]
To verify this, write \(v=\ell s\bmod p\). The excess over
\(\lfloor\ell s/p\rfloor\) at rank \(r\) is
\(1_{r<v}+1_A(r-v\bmod p)-1_A(r)\).
For \(1\le v\le p/16\), the seam \([0,v)\) is disjoint from \(A,A+v\)
and neither set wraps. The excess vanishes at \(\gg p\) ranks. If
\(v<h\) the two translates are disjoint, giving at least \(2M\)
other ranks, and if \(v\ge h\) the seam alone has at least \(h\)
other ranks. For \(p/16\le v\le p/2\), changing the ordinary floor
indicator at most \(2M\) times preserves \(\gg p\) occurrences of each
of its values. The complementary lag permutes the positions and
subtracts their totals from \(s\), covering \(v>p/2\).

The checker constructs the true cycle numerators, reconstructs the
rank filter, verifies (1) by integer arithmetic, and enumerates all
native lag scores through \(p=1009\). For \(p=503,1009\) the minimum
errors are 11 and 17. The general argument is independent of these
examples. The bounded support and unit conditions need a new argument
for unrestricted cycle profiles.
