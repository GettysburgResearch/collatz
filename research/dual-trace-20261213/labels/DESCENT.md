# Rotation descent for a scalar Frobenius correspondence

**Proposed written lemma.** This step of the [label argument](LABELS.md)
is independent of the Collatz map. It concerns a simultaneous
system of equations over a noncommutative power series ring.
The order c below has to be **strictly positive**.

Put $k=\overline{\mathbb F}_2,\ K=k(X)$. The symbol $\tau$
acts by squaring, with product $\tau f=f^2\tau$.
We use formal power series in $\tau$ with coefficients on
the left. Write $\sigma f(X)=f(X^3)$ and
$\rho_\zeta f(X)=f(\zeta X)$, acting on coefficients, where
$\zeta$ ranges through all roots of unity of 3-power order.
In particular $\rho_\zeta\sigma=\sigma\rho_{\zeta^3}$.
Both operations commute with squaring.

Suppose $U,V_\zeta\in K[[\tau]]$ satisfy
$$
 \begin{gathered}
    \operatorname{ord} U=c\ge1,\qquad \operatorname{ord} V_\zeta=0,\\
    V_{\eta\zeta}=(\rho_\eta V_\zeta)V_\eta,\qquad
    (\sigma V_{\zeta^3}) U=(\rho_\zeta U)V_\zeta .                  \tag{1}
 \end{gathered}
$$
Write $p=2^c$ in this note and $m=|3-p|$. On $k((X^{1/m}))$
use the action of $\zeta$ on a fractional exponent $a/m$ given
by $\zeta^{a/m}$, with the unique m-th root of 3-power order.
This works since $m$ is prime to six.

**Lemma.** There exists an order-zero series $R$ with coefficients
in $k((X^{1/m}))$, whose leading coefficient is rational in
$X^{1/m}$, such that
$$
               V_\zeta R=\rho_\zeta R,\qquad
               U R=(\sigma R)\tau^c.                               \tag{2}
$$
Its coefficients need only be Laurent series at zero. No uniform
pole bound in the $\tau$ index is asserted.

## 1. The leading term

Let $u=[\tau^c]U$, $v_\zeta=[\tau^0]V_\zeta$. Then
$$
                  (\sigma v_{\zeta^3})u=(\rho_\zeta u)v_\zeta^p.
$$
For $\alpha\in k^\times$ write $d(\alpha)=\operatorname{ord}_\alpha u$
for the zero multiplicity, negative at poles. Iterating the equality
shows that
$$
        \sum_{j=0}^{l-1}p^{l-1-j} d(\alpha^{3^j})
                        \pmod{p^l}                                \tag{3}
$$
depends only on $\alpha^{3^l}$. Indeed the difference under
$\alpha\mapsto\zeta\alpha$, $\zeta^{3^l}=1$, telescopes to a
multiple of $p^l$ since $v_1=1$ and cubing is unramified at
nonzero finite points in characteristic two.

For $\beta\ne0$ take any chain $\alpha_0=\beta,\ \alpha_i^3
=\alpha_{i-1}$ eventually avoiding the support of d. Such a
chain exists by choosing roots with increasing 3-part of order.
The integer
$$
                   w(\beta)=\sum_{i\ge1}p^{i-1}d(\alpha_i)
$$
is independent of that chain by (3), since any two such sums
agree modulo every $p^l$. Its support is finite, contained in
the forward orbits of the finite support of d. All points of
$k^\times$ are roots of unity. Starting the chain at a specified
cube root shows
$$
                  d(\alpha)=w(\alpha^3)-p w(\alpha).
$$
Choose a rational function g with divisor w away from zero and
infinity, e.g. the product of $(X-\beta)^{w(\beta)}$. Consequently
$u=\lambda X^b(\sigma g)/g^p$ for an integer b and
$\lambda\in k^\times$. Multiplying g by a constant and by
$X^{b/(3-p)}$ lets us take $u=(\sigma g)/g^p$ exactly.
The leading equations force $v_\zeta=(\rho_\zeta g)/g$:
divide out these candidate values and iterate the equation up
to a power $3^l$ killing $\zeta$, using injectivity of p-th
power on the field.

Use the change by $R_0=g$. In general changing by an invertible
series H replaces the data by
$$
      V'_\zeta=(\rho_\zeta H)^{-1} V_\zeta H,\qquad
      U'=(\sigma H)^{-1} U H .
$$
This preserves (1), directly by multiplication. The first
change leaves $V_\zeta$ starting with 1 and U starting with
$\tau^c$.

## 2. Removing the higher coefficients

Assume the normalized data satisfy, for some $d\ge1$,
$$
  V_\zeta=1+v_\zeta\tau^d+O(\tau^{d+1}),\qquad
  U=\tau^c+u\tau^{c+d}+O(\tau^{c+d+1}).
$$
Here the lowercase letters denote these **new** coefficients.
Equation (1) gives
$$
 v_{\eta\zeta}=\rho_\eta v_\zeta+v_\eta,\qquad
 \sigma v_{\zeta^3}+v_\zeta^p=\rho_\zeta u+u.                     \tag{4}
$$
For every nonzero $s\in m^{-1}\mathbb Z$, commutativity of
$\eta,\zeta$ in the first equation implies
$$
                    [X^s]v_\zeta=(\zeta^s-1)h_s
$$
for a common $h_s\in k$. Indeed some $\eta$ has $\eta^s\ne1$.
The constant coefficient vanishes since there is no nonzero
homomorphism from this torsion group to the additive group of k.
In the second equation of (4), taking the coefficient of any
nonzero exponent s and choosing $\zeta^s\ne1$ gives
$$
                    h_{s/3}+h_{s/p}^p=[X^s]u,                     \tag{5}
$$
with off-lattice subscripts read as zero.

We check that h has only finitely many negative exponents.
For $a<0$ of sufficiently large modulus, if $h_a\ne0$ then
(5) at $s=3a$ forces $h_{3a/p}\ne0$. Continue while outside
the fixed finite range of possible negative exponents of u,
enlarged by a factor three if needed. The chain cannot continue
forever because $p$ divides the numerator at each division and
is coprime to three and m. If it reaches a bounded negative
exponent after i steps, its numerator over m is divisible by
$3^i$. Thus i is bounded too, and only finitely many a arise.

So $h=\sum h_s X^s$ is a Laurent series. Choose $h_0$ with
$h_0+h_0^p=[X^0]u$, possible over k. Then
$\rho_\zeta h+h=v_\zeta$ and $\sigma h+h^p=u$. Changing by
$H=1+h\tau^d$ removes both displayed errors at index d.
The ordered product of g and these successive H converges in
the $\tau$-adic topology. Its limit R satisfies (2).
