# An arithmetic derivative cannot follow even one Collatz component

**PROVED IN LEAN for the component theorem.** Two consequences on all integers are written below, with separate dependencies. The Collatz conjecture remains open.

Consider an integer-valued function D on positive integers obeying
\[
              D(uv)=uD(v)+vD(u).
\]
We impose no uniform bound on its prime values. Use the positive shortcut map \(T(2n)=n,\ T(2n+1)=3n+2\). Let C be any nonempty set satisfying \(x\in C\iff T(x)\in C\), for example all integers whose orbit meets the orbit of a fixed positive integer.

**Theorem.** Suppose
\[
               D(3z+1)=D(3z)\quad\text{for every odd }z\in C.          \tag{1}
\]
Then \(D(2)=D(3)=0\), and \(D(x)=0\) for every \(x\in C\).

This addresses the use of a *single* derivative along the moving equations. [Pasten](https://arxiv.org/abs/2106.16165) studies arithmetic derivatives whose additivity is prescribed on a chosen sum, with a norm on the prime weights. That formulation permits choosing the derivative for the equation. [Scholze's MathOverflow answer](https://mathoverflow.net/questions/518553/) discusses possible differentials in a different, hypothetical geometric setting. We use neither a claimed abc proof nor any identification of that setting with this elementary product rule. The theorem leaves open methods with different derivatives at different places or times.

## An elementary inverse argument

The product rule gives \(D(1)=0\) and \(D(p^m)=mp^{m-1}D(p)\) for \(m\ge1\). In particular \(3^{m+1}\mid n\) implies \(3^m\mid D(n)\).

Fix \(y\in C\) coprime to three. For every \(m\ge0\), choose \(k>0\) such that
\[
                          2^k y\equiv1\pmod{3^{m+1}}.
\]
This follows by induction, since \(4^{3^m}=1+3^{m+1}(1+3t_m)\) for an integer \(t_m\ge0\) by cubing. Adding \(2\cdot3^m\) to k advances the next ternary digit by one modulo three. Write \(2^k y=3z+1\). The integer z is positive and odd, and \(Tz=2^{k-1}y\) gives \(z\in C\). Equation (1) makes \(D(2^k y)\) divisible by \(3^m\), since \(3z\) is divisible by \(3^{m+1}\). Cancel the power of two in twice the derivative equation to get
\[
               k A + B\equiv0\pmod{3^m},\qquad A=yD(2),\quad B=2D(y).
\]
Replace D by its negative if necessary so \(A\ge0\), and write \(B=P-N\) with \(P,N\ge0\). Because \(4^{3^m}\equiv1\pmod{3^m}\), we have
\[
                   4^P\equiv 4^N y^{2A}\pmod{3^m}.
\]
Indeed multiply \(4^{kA+P}\equiv4^N\) by \(y^{2A}\) and use the original choice of k. **Both sides are now fixed integers** independent of m. Equality follows, forcing \(A=0\) whenever y is odd and greater than one.

There is such a y. First halve a member down to an odd value and apply T once to obtain a member u coprime to three. Choose \(2^k u=1+9a\) as above. Then \(2^{k+4}u=3(5+48a)+1\) puts the odd unit \(5+48a>1\) in C. (Here unit means coprime to three.) Thus \(D(2)=0\). The linear congruence now gives \(D(y)=0\) for every y in C coprime to three. Use (1) at the odd unit just constructed to force \(D(3)=0\). Finally every odd z in C has \(3z+1\) coprime to three, so (1) gives \(3D(z)=0\). Remove powers of two to conclude for every member.

The argument only needs a **single** inverse equation at each precision for the fixed y. For instance the proof in [Derivative.lean](Derivative.lean) uses \(m=4^P+4^Ny^{2A}\) in the elimination lemma. Much smaller m works whenever \(3^m\) exceeds both sides.

## Global consequence with bounded prime weights

**Written, using a published theorem.** If \(|D(p)|\le H\) for all primes, then D vanishes on **every positive integer**, even if (1) was assumed on just one component. By [Monks, every arithmetic progression is sufficient](https://monks.scranton.edu/content/pubs/SufficiencyRev4.pdf), C meets every infinite positive arithmetic progression. For a given prime p choose \(x\in C\) with \(x\equiv p\pmod{p^2}\). From
\[
       0=D(x)=(x/p)D(p)+pD(x/p)
\]
we obtain \(p\mid D(p)\), hence \(D(p)=0\) for all \(p>H\). For each remaining prime impose the same congruence and also \(x\equiv1\pmod q\) for all other primes \(q\le H\), using the Chinese remainder theorem. Now \(D(x/p)=0\) by the product rule, so \(D(p)=0\) as well. The proof works just as well with \(|D(p)|<p\) for all sufficiently large p.

## Removing every growth condition via product tables

**Source-qualified written consequence.** Assume the [finite product table estimate, following (9)](https://github.com/GettysburgResearch/collatz/blob/24ab88fb7499e3105efaa102622f33d040edf438/research/astra-open-horizon-20261129/explorer_b/MULTIPLICATIVE_UNIFORMITY.md) with its stated odd multipliers in (9), and positive lower octave proportions for the selected components. These analytic inputs are separate from the formal proof.

For any four nonempty invariant sets \(C_{11},C_{12},C_{21},C_{22}\), the ratios
\[
                    \frac{x_{11}x_{22}}{x_{12}x_{21}},
                         \qquad x_{ij}\in C_{ij},
\]
include **every positive rational**. Indeed for a prescribed a/b take four numbers
\[
       x_{11}=a p_1 q_1,\quad x_{12}=b p_1 q_2,\quad
       x_{21}=p_2 q_1,\quad x_{22}=p_2 q_2.
\]
Choose the two small primes and two large primes in the short intervals in that estimate. Powers of two in a,b have no effect on membership. Apply the centered rectangle estimate (9) with each entry's own odd multiplier. Telescope the four indicators to their four ordinary means. When testing an entry after freezing the other row and column, the remaining factors separate into a bounded row weight and a bounded column weight. Thus the joint membership probability differs from the product of the four means by o(1), and the latter stays bounded below. This also allows all four entries arbitrarily large. The construction uses the earlier table argument, with edge-specific multipliers.

Take all four sets equal to C and b equal to one. The component theorem and product rule now give \(0=D(a x_{12}x_{21})=x_{12}x_{21}D(a)\) for every positive a. This extension to unbounded prime values uses the analytic inputs only for the product representation.

## Verification boundary

[DMod.lean](DMod.lean) proves the lift and elimination. [Derivative.lean](Derivative.lean), theorem `OrdinaryDescent.Diff.rigidity`, proves the full component theorem from the two branch equivalences, nonemptiness, product rule and (1). D is defined on naturals in Lean, which allows the usual extension by zero. The conclusions about all positive integers in the two preceding sections are written mathematics. These statements restrict a proposed method for forcing descent. They give no contradiction to the existence of another component.
