# A packing bound for logarithmic interpolation centers

**PROPOSED method limitation.** A natural way to try to sharpen the
period lower bound for odd Collatz cycles is to improve the irrationality
exponent of \(\xi=\log 2/\log 3\). Section 11 of
[Chudnovsky, arXiv:2610.28079](https://arxiv.org/html/2610.28079v1)
gives an upper bound of three. The following argument rules out one
specific way to beat three by adding torus coordinates and more centers.
It gives no new bound on the exponent itself.

## The setting

Fix a torus dimension \(r\). Take \(N\) distinct positive centers
\[
 C_i=3^{a_i}2^{b_i},\qquad a_i,b_i\in\mathbb Z^r,
 \qquad |a_{ij}|,|b_{ij}|\le J_j,
\]
with powers taken coordinatewise. The analytic forms are the rows of
\(U+\xi V\), for rational matrices with \(r\) columns. Suppose
\((U+\xi V)\log C_i=0\) at every center. The
[Gel’fond–Schneider theorem](https://webusers.imj-prg.fr/~michel.waldschmidt/articles/pdf/IntroductionTranscendance.pdf#page=33)
makes \(\xi\) transcendental, since it is irrational by prime
factorization and \(3^\xi=2\). Equating the three coefficients gives
\[
 U a_i=V b_i=0,\qquad V a_i+U b_i=0.                   \tag{1}
\]

Define the **tag** of center \(i\) to be \(V a_i\). If there are
\(T\) distinct tags then
\[
                      T^2\le\prod_j(4J_j+1).         \tag{2}
\]
Indeed, choose a representative of each tag. The sum \(a_i+b_k\)
recovers the first tag on applying \(V\) and the negative of the second
on applying \(U\). It lies in the indicated box. Moreover, within a tag
all differences \(a_i-a_k,b_i-b_k\) lie in
\(E=\ker U\cap\ker V\).

## How many centers can have one tag?

Use column monomials \(Y^h X^\gamma\) with nonnegative exponents and
\(\sum_j W_j h_j\le H\), where \(W_j\ge\max(1,J_j)\). The
\(X\) are additive coordinates. At center \(i\) take the local parameters
\[
 y_j=Y_j/C_{ij}-1,\qquad
 u_\ell=X_\ell-(U_\ell+\rho_\ell V_\ell)\log(1+y).
\]
Here \(\rho_\ell\) can vary with the row of the matrix. Suppose the
columns span **all** jets of weight less than \(H\), simultaneously at
all centers, along an unbounded sequence of \(H\). The weights of
\(y_j\) are \(v_j\ge1\) and the weights of the \(u_\ell\) can be
arbitrary positive constants. All parameters are fixed before taking
this limit.

Then the number \(M\) of centers with a single tag satisfies
\[
                  M\le r!4^r\prod_j v_j.             \tag{3}
\]

To see this, choose a reference center within the tag. Let \(d_1,\ldots,d_q\)
be a basis selected from the differences of the two types of exponent
vectors from that reference. Thus each \(d_k\in E\) and
\(|d_{kj}|\le2J_j\). If \(q=0\) then \(M=1\).
Otherwise, write \(D\) for the matrix with columns \(d_k\).
All centers of the tag lie in a single real parametrization
\[
     Y=C_{\rm ref}\exp(Dt),\qquad X=0,\qquad t\in\mathbb R^q.
\]
At a center with parameter \(t_i\), one has
\(\log(1+y)=D(t-t_i)\) in formal local coordinates. Thus every
\(u_\ell\) restricts to zero.

For unequal jet weights, greedily choose independent rows of \(D\) in
decreasing order of \(v_j\), giving an index set \(S\) of size \(q\).
Use the corresponding components of \(D(t-t_i)\) as local coordinates,
with their respective weights. Every other component is a combination
of coordinates of at least its own weight. Consequently the restriction
of the weight-truncated jet algebra is well-defined and surjective.
Indeed, the chosen coordinates are the restrictions of the formal series
\(\log(1+y_j)\) for \(j\in S\). The number of independent requested
coefficients on the parameter space is therefore asymptotic to
\[
                 \frac{M H^q}{q!\prod_{j\in S} v_j}.
\]
This is the lattice count in a fixed simplex, summed over centers.

On the other hand, a column restricts to zero if \(\gamma\ne0\).
All other restrictions are constants times exponentials with integral
frequency vectors \(D^\top h\). Each frequency coordinate has absolute
value at most \(\sum_j 2J_j h_j\le 2H\). There are at most
\((4H+1)^q\) possibilities. Comparing dimensions and taking the limit
gives \(M\le q!4^q\prod_{j\in S}v_j\), proving (3).

## Consequence for the determinant parameters

Combining (2) and (3), write \(R=N/\prod_j v_j\) and
\(P=\prod_j W_j\). Then
\[
                        R^2\le (r!4^r)^2 5^r P.       \tag{4}
\]
This allows many centers with the same tag and does not require a
lower bound on the length of common kernel vectors.

For precision, consider the following numerical regime of an
interpolation determinant. There are \(m\) additive coordinates with
column weights \(w_\ell\) and jet weights \(w_\ell/\theta\), for fixed
\(0<\theta<1\). The columns now satisfy the full weighted bound
\(\sum W_j h_j+\sum w_\ell\gamma_\ell\le H\). Counting columns and
rows in their respective simplices gives the necessary inequality
\(R P\theta^m\le1\). Suppose the low-degree Taylor comparison also
requires
\[
                    R(\theta/A)^m\ge\exp(-o(m)),      \tag{5}
\]
for a fixed cutoff \(A>\theta\). This is the count when the additive
Taylor grades below \(AH\) have simplex volume proportional to
\(A^m\), the auxiliary analytic degrees cost subexponential factors,
and the interpolation rows have volume proportional to
\(R\theta^m\).

With \(r\) fixed and \(m\to\infty\), (4) implies
\(R^3\theta^m\le (r!4^r)^2 5^r\), hence (5) gives
\(A\le\theta^{2/3}\). A high-degree comparison requiring
\(\nu(A-\theta)>1-\theta\) must therefore use
\[
      \nu>\frac{1-\theta}{\theta^{2/3}-\theta}
          =1+\theta^{-1/3}+\theta^{-2/3}>3.
\]
Increasing the number of centers in this class cannot lower the
limiting threshold below three. Other analytic comparisons, other
center sets and changes to the additive forms lie outside the result.

## Lean scope

[CenterPacking.lean](CenterPacking.lean) proves (2) for uniform
\(J_j=J\) together with the finite fiber-counting consequence, starting
from (1). It also checks a direct one-dimensional obstruction. With
more than \((4J+1)^{r/2}\) distinct centers there is a nonzero
\(d\in E\) with \(|d_j|\le2J\). On the curve
\(Y=C_i\exp(dt),X=0\), columns of total torus degree at most \(B\)
have integer frequencies in \([-2JB,2JB]\). If their linear combination
has zero derivatives of orders zero through \(4JB\), its derivative
of order \(4JB+1\) must also vanish. The formal theorem proves this
moment identity over any commutative ring.

The transcendence input, interpretation as jets, dimension argument
for (3), and asymptotic comparison are written mathematics. To replay
the formal part, run `lean CenterPacking.lean` with Lean 4.36.0 and
Mathlib. The reported axioms are `propext`, `Classical.choice` and
`Quot.sound`.
