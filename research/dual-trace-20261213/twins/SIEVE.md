# Odd radix addresses under a dyadic microscope

**Proposed.** Fix any odd prime power $q=p^a$ and any bijection
$b:\mathbb F_q\to\{0,\ldots,q-1\}$ fixing zero. Write a uniform
monic polynomial of degree n in the variable U as
$F=U^n+\sum_{j<n}f_jU^j$. Its address is
$$
                    X(F)=1+\sum_{j<n}b(f_j)q^j .
$$
This is uniform on the ordinary integers from 1 to $q^n$.
Fix $0\le m\le n/4$ and **any** values for $f_0,\ldots,f_{m-1}$.
Use probability conditional on these values throughout. The remaining
digits are independent. Let $K\le c_q n/\log(2n)$ be a positive
integer, with $c_q>0$ sufficiently small. For every residue r modulo
$2^K$ and every nonzero polynomial h of degree below n,
$$
 \begin{aligned}
 \Pr(X(F)\equiv r\bmod 2^K,\ F\text{ irreducible})&\ll_q 2^{-K}/n,\\
 \Pr(X(F)\equiv r\bmod 2^K,\ F,F+h\text{ irreducible})
                   &\ll_q 2^{-K} S_q(h)/n^2.                 \tag{1}
 \end{aligned}
$$
Here $S_q(h)$ is the polynomial twin singular series in
[Lichtman's Theorem 1](https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf).
The upper estimates do not need that theorem. They do not assert
a lower estimate at an individual residue. For instance fixing
$f_0=0$ precludes irreducibility for $n>1$.

## Two free blocks and a carry count

For any monic D coprime to U of degree $d\le n/8$, any residue A
modulo D, and any fixed $B>0$, shrinking $c_q$ depending on B gives
$$
 \Pr(F\equiv A\bmod D,\ X(F)\equiv r\bmod 2^K)
       =q^{-d}2^{-K}(1+O_{q,B}(n^{-B})).                       \tag{2}
$$
We will use $B=10$. Include $D=1$. Expand both indicators in
additive characters. The zero dyadic frequency contributes the
stated main term exactly, since d consecutive free coefficients
give a uniform residue modulo D. Indeed consecutive monomials
span the quotient since U is a unit.

For a frequency $\theta=t/2^K$, $0<t<2^K$, and an additive
character $\chi$ of the quotient, the expectation of
$e(\theta X(F))\chi(F)$ factors by digits, where $e(v)=\exp(2\pi i v)$.
Reserve two separate strings of d free coefficients. In each string
the sum over $\chi$ of squared absolute block averages is exactly
one by Parseval on the quotient, since the function being transformed
has modulus one. Cauchy–Schwarz across the two strings absorbs the
**entire** sum over characters in absolute value. In the remaining
free string, of length at least $n/2$, we need only bounds uniform
in $\chi$.

Let $u_j$ be $p q^j\theta$ reduced to $[-1/2,1/2)$. If
$|u_j|\ge1/(2q)$ the jth digit average has modulus at most some
$\rho_q<1$. Indeed the terms with digit values 0 and 1 have phase
difference $q^j\theta$ plus a multiple of $1/p$ in turns. Its
distance from an integer is at least $1/(2pq)$. Use the triangle
inequality on all other terms.

Break the remaining string into $J\ge\lfloor n/(2K)\rfloor$
blocks of length K, discarding a tail. In a block starting at i
record the K integers
$$
                a_j=q u_j-u_{j+1},\quad i\le j<i+K .
$$
Each lies between $-(q+1)/2$ and $(q+1)/2$. A nonzero letter
forces $|u_j|\ge1/(2q)$. The word determines t uniquely.
Indeed two matching words would have initial values differing by
less than $q^{-K}$ by expansion to the last value. They lie on the
$2^{-K}$ grid, and $p q^i$ is invertible on that grid. In particular
the all-zero word occurs only at the excluded frequency zero.

If $w_i(t)$ counts nonzero letters of a block, the total remaining
bound after summing over nonzero t is, by Hölder across the J blocks,
$$
 \sum_{t=1}^{2^K-1} \prod_i \rho_q^{w_i(t)}
   \ \le\ \prod_i\left(\sum_{t=1}^{2^K-1}
              \rho_q^{Jw_i(t)}\right)^{1/J}
   \ \le\ (1+(q+1)\rho_q^J)^K-1 .
$$
Making $c_q$ small gives $O_{q,B}(n^{-B})$. This proves (2)
with the normalization from Fourier inversion. In particular
there is no exponential loss from the number of binary residues.

## The upper sieve

Use monic irreducibles P other than U. At P forbid 0 for one
polynomial, and $0,-h$ for two. Write $s(P)$ for the number of
distinct forbidden classes, $g(P)=s(P)/|P|$ with $|P|=q^{\deg P}$,
and extend multiplicatively to squarefree moduli. Let $k=1$ or 2
be the number of polynomials. All sums below are over squarefree
monic polynomials coprime to U. For z equal to $\lfloor n/16\rfloor$,
write
$$
   H(d)=\prod_{P\mid d}\frac{g(P)}{1-g(P)},\qquad
   G=\sum_{\deg d\le z}H(d).
$$
Let $I_d$ indicate forbidden residues at every factor of d.
An irreducible tuple has $I_d=0$ for $1\ne d$ of degree at most z.
Thus $(\sum_{\deg d\le z}\lambda_d I_d)^2$ majorizes the indicator
when $\lambda_1=1$ and the weights are real. On multiplying by the
dyadic indicator and averaging, (2) gives main quadratic form
$2^{-K}Q$ with
$$
 Q=\sum_{d,e}\lambda_d\lambda_e g([d,e])
   =\sum_l y_l^2/H(l),\qquad y_l=\sum_{l\mid d}\lambda_d g(d).
$$
For the last equality expand $1/g((d,e))$ over divisors of the gcd.
Set $y_l=\mu(l)H(l)/G$ for $\deg l\le z$, zero otherwise.
Inversion gives $\lambda_1=1$, $Q=1/G$ and
$$
 |\lambda_d|=\frac{\prod_{P\mid d}(1-g(P))^{-1}}G
     \sum_{\substack{\deg r\le z-\deg d\\(r,d)=1}}H(r)\le 1 .
$$
The inequality follows by including all products of r with divisors
of d in G. The total error divided by $2^{-K}$ is at most a constant
times $n^{-10}\prod_{\deg P\le z}(1+3g(P))\ll_q n^{-10+3k}$,
using at most $q^j/j$ irreducibles of degree j.

Finally take all primes of degree at most $L=\lfloor z/(2k)\rfloor$
except U, with independent inclusion probabilities $g(P)$.
The expected degree of their product is at most $kL\le z/2$.
Hence $G\ge\frac12\prod_{\deg P\le L,P\ne U}(1-g(P))^{-1}$.
The product of $(1-1/|P|)^{-1}$ through L is comparable to
$L+1$ by taking logarithms and using
$\#\{P:\deg P=j\}=q^j/j+O(q^{j/2}/j)$, from factoring $U^{q^j}-U$.
For $k=2$ the correction to the square of this product is exactly
the reciprocal partial singular series, since
$(1-g(P))/(1-1/|P|)^2$ is its local factor. Omitting U costs a
bounded factor. The omitted primes dividing h have factors at least
one and the other omitted factors have product bounded away from zero.
This proves (1), absorbing bounded n into the constants.

## Formal scope

[Carry.lean](Carry.lean) uses Std and multiplies all centered phases
and carries by the denominator. The theorem TwinCarry.dyadic proves
injectivity for arbitrary parameters with q at least two, p and q
odd, and any starting index. TwinCarry.cancellation locates a separated
phase from each nonzero letter. TwinCarry.nonresonant gives at least
one such phase for every nonzero dyadic frequency. Lean 4.36.0 checked
the file with warnings as errors. The dyadic and nonresonant theorems
report only propext, Classical.choice and Quot.sound. The analytic
inequalities and sieve are written arguments.
