# What integrality of a cycle says about its Taylor coefficients

**PROPOSED written theorem.** We perturb both bases in the equation for a fixed list of odd steps. For coprime clocks the exact common denominator through *any* total degree is determined by one polynomial on the list of clock discrepancies. The formula includes a uniform growth result independent of any unproved estimate in Diophantine approximation. It does not rule out integrality in degree zero.

Use positive exponents \(a_0,\ldots,a_{p-1}\), \(p>0\), \(E_i=\sum_{j<i}a_j\), \(A=E_p\). Put
\[
  D=2^A-3^p>0,\qquad
  F(U,V)=\frac{\sum_{i=0}^{p-1} U^{E_i}V^{p-1-i}}{U^A-V^p}.
\]
Successive substitutions into \(U^{a_i}x_{i+1}=Vx_i+1\), with \(x_p=x_0\), give \(x_0=F(U,V)\). At \((2,3)\) these are the odd departures of the shortcut Collatz map. The numerator there is odd, and the common denominator of all the states is prime to six. An integral starting value implies integrality at every rotation, by the same cyclic formulas and the recurrence.

Assume \(\gcd(A,p)=1\). Define
\[
  d_i=pE_i-Ai,\qquad m=\min_{i<p} d_i,\qquad
  B(T)=\sum_{i<p}T^{d_i-m},\qquad L=\max_{i<p}d_i-m.
\]
These exponents have distinct residues modulo p. In particular B is monic. Choose any integer u with \(u^p=2,\ u^A=3\pmod D\). Such a u is \(2^a3^b\bmod D\) if \(ap+bA=1\), using inverses as needed. Define integer coefficients by
\[
                  B(u+W)=\sum_r b_r W^r.
\]
Let \(c_k\) be the least positive integer clearing all coefficients of total degree at most k of \(F(2+X,3+Y)\). These are ordinary power series coefficients, so they include the factorial divisors in the Taylor formula.

## Exact test

For every positive c and integer \(k\ge0\),
\[
 c_k\mid c\quad\Longleftrightarrow\quad
 D^{k+1-r}\mid c b_r\quad(0\le r\le\min(k,L)).                  \tag{1}
\]
Consequently
\[
 c_k=\operatorname{lcm}_{0\le r\le\min(k,L)}
       \frac{D^{k+1-r}}{\gcd(D^{k+1-r},b_r)}.
\]
In particular \(D^{k-L+1}\mid c_k\) when \(k\ge L\), and **\(c_{k+1}=D c_k\) for every \(k\ge L\)**. The same numbers clear all rotations, because the recurrence in either direction uses only units locally at the primes of D. Degree zero recovers the familiar rotation congruence, as in [PR223](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-resolution-20261129/arithmetic/ROTATION_FIELD_DENOMINATORS.md).

## Proof

Write C for the numerator, H for the denominator. Fix a prime \(l\mid D\) and use \(R=\mathbb Z_{(l)}\). In the Laurent polynomial ring over R put \(I=(U-2,V-3)\). The degree-k truncation of cF is integral over R in the sense of having coefficients in R if and only if
\[
                         cC\in (H)+I^{k+1}.                       \tag{2}
\]
Indeed the truncated Laurent ring at this point is the ordinary truncated polynomial ring in the displacements, because 2 and 3 are units. Multiplication by H is invertible after extending scalars to the rationals since its constant coefficient is D. Thus (2) says precisely that the unique truncated quotient is represented over R. Primes away from D impose no constraint.

The quotient by H is \(R[T,T^{-1}]\) via \(U=T^p,V=T^A\), with inverse \(T=U^aV^b\). There C becomes a Laurent monomial times B. The image of I is
\[
                         (T^p-2,T^A-3)=(D,T-u).
\]
For the inclusion to the right use the congruences for u. For the reverse inclusion, in the quotient by the left-hand ideal we have \(2^A=3^p\) and \(T=2^a3^b\), which proves both assertions. Now membership of B times c in \((D,T-u)^{k+1}\) can be read in the basis of powers of \(T-u\) through degree k. Localization at T makes no difference since u is a unit of R. This gives exactly (1) at l. Taking every l proves the claim.

The top coefficient is 1. Once all coefficients participate, any integer clearing the next order is a multiple of D by the top constraint. Dividing the integer by D then gives exactly the preceding set of constraints. This proves the exact growth statement, including D equal to one.

## Scope and checks

[Jet.lean](Jet.lean) proves the triangular divisibility test after passage to the two generators, the step from one order to the next after the last nonzero coefficient, and the monic lower bound. Run `lean -DwarningAsError=true Jet.lean` with Lean 4.36.0. The Laurent change of coordinates, application to the orbit and extraction of the least denominator above are written mathematics.

The question was motivated by [Scholze's discussion of differentials](https://mathoverflow.net/questions/518553/). Here both variables are formal and the calculation is elementary. There is no use of a proposed definition of absolute shtukas or a claimed proof of abc. The elementary example with valuations (1,1,3) has D = 5, F(2,3) = 19/5 and illustrates why all orders must be distinguished. The central unsolved step is to control the constant coefficient for all primitive words. **A nonintegral derivative by itself gives no contradiction to an integral cycle.**

[Exact replay](test_jets.py) computes the bivariate series directly and compares its common denominators with (1) at two different lifts of the root. Through order five they agree on 2,322 words with one to six odd steps, exponents 1 through 4, positive determinant and coprime clocks. A separate seven-step example shows why eventual growth needs qualification. The list (1,1,1,3,4,5,4) has D = 522101 and successive denominators 27479, 27479², 27479³, 27479³ × 522101. The first two growth factors are strictly smaller than D.
