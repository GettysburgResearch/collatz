# Density of exceptional windows on a word of bounded discrepancy

**PROPOSED conditional theorem.** Use the rational-point statement
of Theorem A through SLIDING.md, POWERS.md and RATIONAL.md. Use also
the classical linear forms in logarithms theorem for the fixed
numbers 2 and 3. The other ingredients are elementary, including
the coefficient recovery and valuation argument of TWO_CLOCKS.md.

Let \(A_i\) be the cumulative clock on a word of N positive integer
exponents, \(\gamma=\log_2 3\), and \(M_i=3^i/2^{A_i}\). Suppose
\[
                        \max M_i\le D\min M_i
\]
for a fixed D. For any fixed \(\eta,\sigma>0\) the total number
of intervals \([i,j)\) of length at least \(\sigma N\) satisfying
\[
                          R(C_{i,j})\le C_{i,j}^{1-\eta}
\]
is
\[
                  O_{D,\eta,\sigma}
                    \left(\frac{N}{\log N\log\log N}\right)
                                                                  \tag{1}
\]
as N tends to infinity. The count includes arbitrarily nested
intervals and arbitrary lengths in the specified range. The
construction in SHARP.md precludes a uniform constant bound in
this generality.

## 1. A short dense list

Write \(L=\log N\log\log N\). The discrepancy bound implies
\(a_i\le B=\lceil\gamma+\log_2 D\rceil\) and for all subintervals
\[
 z_{ij}:= M_j/M_i\asymp_D1,\qquad
 w_{ij}:= C_{i,j}/2^{A_j-A_i}
     =\frac13\sum_{i\le l<j} M_j/M_l\asymp_D j-i.                 \tag{2}
\]
In particular \(w_{ij}\gg N\) on the intervals in question.

Lists with both endpoints strictly increasing are bounded by
SLIDING.md. Lists with one endpoint fixed are also bounded by
its proof and the star argument of POWERS.md. For clarity, any
fixed positive \(\eta\) suffices there. If the coordinates z,w
are independent, the proof with one coefficient zero in the
differences still works. Otherwise every exceptional fixed index
apart from at most two gives a multiple root by RATIONAL.md.
Fixing one parameter of the tangency curve then leaves only
boundedly many values of the other. Consequently all exceptional
intervals split into boundedly many strictly nested lists. Indeed
in the partial order requiring both endpoints weakly increasing,
a chain of unbounded length, with the fixed-end multiplicities
bounded, contains a strict chain of unbounded length by greedy
selection. Classify elements by the maximum chain length ending
there. Each class is an antichain, with starts strictly increasing
and ends strictly decreasing.

By linear forms in logarithms choose a fixed \(K>0\) with
\[
              |3^l2^{-h}-1|\gg l^{-K}\quad(l\ge1,\ h\in\mathbb Z).
                                                                  \tag{3}
\]
Only \(h=O(l)\) needs the theorem. Fix \(0<\theta<1/(K+1)\)
and put \(P=\lfloor N^\theta\rfloor\). If (1) fails, along
some sequence there are nested lists of size \(\gg N/L\) with
the ratio to \(N/L\) tending to infinity. Partition the coordinate
\(i-j\) into intervals of length P. One such interval gives m pairs
with
\[
                    mL/P\to\infty .
\]
Each endpoint diameter is at most P.

## 2. Uniform specialization on this list

Use the normalization of SLIDING.md at the first pair \(s,t\).
Thus \(z=M_t/M_s,\ w=w_{st}\), with
\(a_i=(U_i-U_s)M_s,\ b_j=(U_j-U_t)M_t\).
These local parameters have height \(O_B(P)=o(N)\).
In this section a,b denote those two local coordinates.

Use a nonprincipal ultrafilter as there. The independent case
is ruled out using finitely many pairs. In the other case we
obtain \(w=F(T),\ z=T^d\) with coefficients of bounded degree
and height \(o(N)\). The polynomials
\(G_{ij}(X)=F(X)-a_i X^d+b_j\), outside at most two pairs,
have degree d and nonzero constant. **All** such pairs give
multiple roots on a set in the ultrafilter. Indeed otherwise
select one squarefree instance at each offending N. Its parameters
still have height \(O_B(P)=o(N)\), so this sequence itself is
an allowed pair for the squarefree argument of RATIONAL.md.
This contradicts the exceptional inequality. This observation
allows use of the whole growing list below.

The internal exponents are fixed on a set in the ultrafilter.
There is at least one by distinctness. By TWO_CLOCKS.md, two
different internal exponents are impossible under bounded
discrepancy. Write
\[
                   w=c_0+c_u T^u+c_d T^d,\qquad 0<u<d.
\]
The coefficients \(c_0,c_d\) are rational upon specialization on
a set in the ultrafilter. Indeed, if one were irrational on a set
in the ultrafilter, choose conjugations moving that coefficient.
Each fixes the rational w,z and sends T to a d-th root of unity
times T. Subtracting the conjugate identity from the original
one would yield a nonzero polynomial relation at T with coefficients
of bounded degree and height \(o(N)\). This contradicts
\(h(T)=h(z)/d\asymp N\).

## 3. Small coefficients from a short tuple

Take the fixed tuple size of TWO_CLOCKS.md for d. Among consecutive
tuples in the first half of the retained list choose one of minimal
span W in \(i-j\). Disjoint tuples show \(W=O_d(P/m)=o(L)\).
Recenter at its first pair, continuing to call the centers s,t.
This preserves all the formulas in §2. Explicitly, shifting s,t
to \(s',t'\) changes \(w\) to
\((M_{t'}/M_t)(w-a_{s'}z+b_{t'})\) and z to \(M_{t'}/M_{s'}\).
It changes \(T\) by a d-th root of the slope ratio. In particular
the extreme coefficients remain rational.

The tangency coordinates become
\[
          a_i=c_d+\lambda c_u r^{u-d},\qquad
          b_j=-c_0-(1-\lambda)c_u r^u,\qquad \lambda=u/d,          \tag{4}
\]
where r is a nonzero multiple root. The tuple recovery in
TWO_CLOCKS.md gives \(h(c_0),h(c_d),h(c_u)=O_{B,d}(W)\).
This uses the tuple only, without any assumption on its position
in the list. All but \(O_{B,d}(W+1)\) pairs of the second half
are far enough to the right for the valuation argument there.
Drop also the last pair. On the remaining \(\gg m\) pairs one has
\[
         u i+(d-u)j=\text{constant},\qquad
         u A_i+(d-u)A_j=\text{constant}.                           \tag{5}
\]

## 4. Two rational trajectories and one integer

Define rational values, at every relevant date, by
\[
           x_i=(a_i-c_d)M_i/M_s,\qquad
           y_j=(b_j+c_0)M_j/M_t.
\]
As functions of increasing date, each follows the given affine
word. That is, a segment \([k,l)\) maps either sequence by
\(X_l=z_{kl}X_k+w_{kl}\). They need not be positive integers.

At each retained pair both x,y are units at 2 and 3. To check
this precisely, the far-point valuations in TWO_CLOCKS.md give
\[
 \begin{array}{c|cc}
  &\operatorname{ord}_3&\operatorname{ord}_2\\ \hline
  a_i-c_d & s-i&A_i-A_s\\
  b_j+c_0 & t-j&A_j-A_t .
 \end{array}
\]
For the first and last entries the far displacement dominates
the constant. For the other two entries take the difference with
a farther pair as in that proof. The single nonconstant monomial
at the current pair strictly dominates the one at the farther pair.
The table then follows from the endpoint formulas.

Consequently the denominators of both trajectories on our retained
pairs divide the fixed integer Q equal to the product of the
denominators of \(c_0,c_d\), since the other factors and summands
have denominators supported at 2 and 3. Moreover, (4) makes
\((a_i-c_d)^u(b_j+c_0)^{d-u}\) constant and nonzero. By (5) the
same holds after multiplication by the M factors. We obtain a single
nonzero integer
\[
                        J=(Qx_i)^u(Qy_j)^{d-u}.                  \tag{6}
\]
Since the local coordinates have absolute values \(O_D(P)\)
by (2), we have
\[
                   \log|J|=O_{B,d,D}(W+\log N)=o(L).
\]
The number of possible ordered pairs in (6) is \(N^{o(1)}\).
Indeed \(Qx_i\) is a signed divisor of J and then at most two
values of \(Qy_j\) are possible. For the divisor estimate split
the primes at \(\sqrt{\log N}\). The small primes contribute
\(O(\sqrt{\log N}\log\log N)=o(\log N)\) to the log divisor count.
The total multiplicity of the larger primes is \(o(\log N)\),
which suffices for the same conclusion.

## 5. No pair can repeat

Write \(G=c_u T^u M_j/M_t\). Directly from (4) and (2),
\[
 \begin{split}
 w_{ij}&=y_j-z_{ij}x_i+G,\\
 |G|&=
 \frac{|z_{ij}x_i|^\lambda |y_j|^{1-\lambda}}
 {\lambda^\lambda(1-\lambda)^{1-\lambda}}.
 \end{split}
\]
For the second equation the powers of r cancel and
\(|T|^u=z^\lambda\). The denominator is at least \(1/2\).
It follows that \(\max(|x_i|,|y_j|)\gg_D w_{ij}\gg N\).
If the same ordered pair recurs, each of its coordinates X obeys
\(X=z_{kl}X+w_{kl}\) on a positive gap \(l-k\le P\), measured
in increasing date. Equations (2) and (3) give
\[
                        |X|\ll_D P^{K+1}=o(N).
\]
This contradiction rules out a repeat. But \(m\gg P/L\) cannot
be \(N^{o(1)}\), proving (1).

The proof is a written argument. The clock elimination in
TwoClocks.lean is its finite arithmetic input. No estimate for
the number of exceptional intervals forced by failure of Collatz
is assumed.
