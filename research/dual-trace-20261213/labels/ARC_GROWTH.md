# Uniform coefficient bounds below the geometric slope

**Proposed written lemma.** Keep the notation and assumptions of
[algebraic slopes](ALGEBRAIC_SLOPES.md). In particular
$\lambda=p/h$, $P=2^p$, $\ell=3^h$, $\delta=\sigma^h$,
and $N=C+1$. If $\lambda<\log_2 3$, then, for each $i\ge N$,
the nonzero formal displacement $R_i$ of §5 there satisfies
$$
                \operatorname{ord}_X [t^j]R_i\ \ge -C_i j
                                  \qquad(j\ge1) .                  \tag{1}
$$
The constants may be chosen uniformly over all odd parts of j.
There is no bound assumed on the X-orders in the formal Hasse
expansion used to construct the arc.

## 1. Extending the displacement to the whole field

Use $J\supset M[C]$ from [§4](ALGEBRAIC_SLOPES.md#4-changing-the-field-to-realize-the-slope).
Put $s=t^{1/2^C}$ and
$$
       \Psi(y)=\Phi(y^{2^C})^{1/2^C}
                         \in L_{m2^C}[[s]]\qquad (y\in M).
$$
The right side has a unique such root by taking coefficientwise
roots and dividing exponents. This gives a homomorphism fixing A
and reducing to the inclusion at zero. It restricts to $\Phi$ on J,
with $t=s^{2^C}$. It still commutes with rotations and
$$
                \Psi(\delta y)=(\delta\Psi(y))(s^P).
$$
The actions extend uniquely through the purely inseparable
extension of coefficients.

Write $H(z)=\max(0,-\operatorname{ord}_X z)$, with $H(0)=0$.
For $Y\in L_{m2^C}[[s]]$ write, for integer n,
$$
     d_n(Y)=\max_{1\le j\le 2^n} \frac{H([s^j]Y)}{j},
       \qquad D_n(y)=d_n(\Psi(y)),\qquad D_n=D_n(F)
$$
with empty maximum zero. In particular constant coefficients
are omitted. Then
$$
 \begin{aligned}
 D_n(y^2)&=D_{n-1}(y), & D_n(\rho_\zeta y)&=D_n(y),\\
 D_{n+p}(\delta y)&=\alpha D_n(y), & \alpha&=\ell/P.
 \end{aligned}                                                     \tag{2}
$$
The bound for a sum is the maximum of the bounds, and for any
fixed rational expression over A in finitely many elements of M
the bound is at most the maximum of their bounds plus a constant
independent of n. Indeed the pole orders for a product are
bounded by the sum of the orders in each term. Positive indices
add up to the index in question, and zero indices cost only fixed
constants. For an inverse expand the geometric series after
factoring out the nonzero constant. In degree j there are at most
j nonconstant factors, so the extra cost from the constant and
its inverse is $O(j)$ before division by j.

For the generators of M there is a common comparison
$$
                     D_n(y)\le D_n+O_y(1)\qquad(y\in M).           \tag{3}
$$
To see this first put $B_i=\Psi(F_i)-F_i$.
By [the second label identity](ALGEBRAIC_SLOPES.md#1-a-finite-set-of-parameters-in-a-possibly-inseparable-tower)
applied after $\sigma^i$ and subtraction at zero,
$$
      B_{i+1}+B_{i+1}^2
          = X^{-3^i}\left(\sum_{\omega^3=1}
                         \omega^{-2}\rho_{\eta_\omega}B_i\right)^2,
             \qquad \eta_\omega^{3^i}=\omega .
$$
The solution of $B+B^2=W$ with zero s-constant is
$\sum_{j\ge0} W^{2^j}$. Thus
$D_n(F_{i+1})\le D_{n-1}(F_i)+O_i(1)$, proving (3) for the
generators by monotonicity and rotation invariance. The rational
expression bound proves it for all y.

## 2. A bounded cost for moving the cutoff

This step applies for either $\alpha>1$ or $\alpha<1$. There
is a fixed K such that
$$
                         D_n\le K(D_{n-1}+1)                       \tag{4}
$$
for all n.

First, if series $Y_i$ with zero constant satisfy a polynomial
relation over $L_{m2^C}$ with nonzero linear coefficient in $Y_k$,
then
$$
                 d_n(Y_k)\le \max_{i\ne k} d_n(Y_i)+O(1).         \tag{5}
$$
Indeed one can solve formally for $Y_k$ as a series in the other
variables with zero constant. Divide the polynomial by that
linear coefficient. If all resulting coefficients have H at most c,
the solved series has H at most $(2a-1)c$ in total degree $a\ge1$.
To prove this, use the linear terms for degree one. Each higher
term is a product of at least two positive-degree factors times
a coefficient, so the bound follows inductively. The same induction
gives existence and uniqueness of the formal solution. Substitution
of the other $Y_i$ costs at most $2cj$ extra in degree j. This
proves (5).

Take an irreducible relation over A on a shortest dependent
initial segment of $F_0,F_h,F_{2h},\ldots$. As in
[§3](ALGEBRAIC_SLOPES.md#3-a-slope-from-the-first-polynomial-relation),
let $2^{b_i}$ be the maximal common binary power dividing the
exponents of each used variable. Apply $\Psi$ and translate by
the original tuple. This gives a polynomial relation with
nonzero linear coefficients in every
$Y_i=(\Psi(F_{hi})-F_{hi})^{2^{b_i}}$, by minimality of the
initial segment. Let $c_i=b_i+pi$. Use (5) at cutoff $n+c_k$.
By (2) it gives
$$
                \alpha^k D_n\le
                    \max_{i\ne k}\alpha^i D_{n+c_k-c_i}+O(1).
                                                                    \tag{6}
$$
Among indices minimizing $c_i$, take k with largest $\alpha^k$.
It is unique since $\alpha\ne1$. Any other tied index gives a
strictly smaller multiple of $D_n$, so can be absorbed. Every
remaining index uses a cutoff at most $n-1$. This proves (4).

## 3. Absorption

Now $\lambda<\log_2 3$ gives $\alpha>1$. For any fixed integer
$r\ge1$, [the slope bound](ALGEBRAIC_SLOPES.md#3-a-slope-from-the-first-polynomial-relation)
gives $a=a_{hr}\ge pr-C$ and an expression
$$
                 F_{hr}=\sum_{0\le u<2^a}X^u y_u^{2^a}
                                  \qquad(y_u\in M).
$$
Using first (2), then (3) and monotonicity,
$$
    \alpha^r D_n=D_{n+pr}(F_{hr})
              \le \max_u D_{n+pr-a}(y_u)
              \le D_{n+C}+O_r(1).
$$
By (4) one has $D_{n+C}\le K'(D_n+1)$ with $K'$ independent
of r. Fix r with $\alpha^r>K'$. Absorption gives a bound for
$D_n$ independent of n. By (3) the same holds for each $D_n(F_i)$.
For $i\ge N$ the displacement is
$\sigma^i R_i(s^{2^C})$, so boundedness is exactly (1) up to a
fixed positive factor. This proves the lemma.
