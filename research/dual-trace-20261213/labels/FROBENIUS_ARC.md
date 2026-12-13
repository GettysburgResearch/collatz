# One formal parameter inside a multivariate Frobenius correspondence

**Proposed written lemma.** This extends the
[one-variable parameter construction](GERM_DESCENT.md). It is
used in [algebraic slopes](ALGEBRAIC_SLOPES.md).
The leading matrix may be singular. It suffices that its iterated
products never vanish altogether.

Write $k=\overline{\mathbb F}_2$, $L=k((X))$, $P=2^p$,
$\ell=3^h$, for integers $p,h\ge1$. Let $\delta X=X^\ell$ and
$\rho_\zeta X=\zeta X$ for roots of unity of 3-power order,
acting on coefficients only. On $L_m=k((X^{1/m}))$ for m prime
to six, use the unique m-th roots in this same group. Denote
entrywise powers by $[P]$.

Use a column of s formal parameters T. Suppose $V_\zeta(T)$
and $U(T)$ are columns of formal power series over L vanishing at
zero. Let the linear parts $v_\zeta$ of $V_\zeta$ be invertible.
Assume U is a series in $T^{[P]}$ with linear part u in these
powers. Suppose
$$
 \begin{aligned}
  V_{\eta\zeta}&=(\rho_\eta V_\zeta)\circ V_\eta,\\
  (\delta V_{\zeta^\ell})\circ U&=(\rho_\zeta U)\circ V_\zeta .
 \end{aligned}                                                       \tag{1}
$$
Write $u_1=u$ and
$$
                u_{n+1}=(\delta^n u)\,u_n^{[P]}.
$$
Suppose that $u_n\ne0$ for all n.

**Claim.** There is an integer m prime to six, dividing
$\prod_{j=1}^{s}|\ell^j-P^j|$, and a column $H(t)\in t L_m[[t]]^s$
with nonzero linear coefficient, satisfying
$$
             V_\zeta(H)=\rho_\zeta H,\qquad
             U(H)=(\delta H)(t^P).                                  \tag{2}
$$
Only one ordinary scalar variable t is used in H.

## 1. The subspace with invertible leading map

The leading identities imply
$$
   (\delta^n v_{\zeta^{\ell^n}})u_n
                          =(\rho_\zeta u_n)v_\zeta^{[P^n]} .          \tag{3}
$$
For $\zeta^{\ell^n}=1$ the image of $u_n$ is stable under entrywise
rotation, since $v_1=I$. Thus it is the L-span of $\delta^n J_n$
for a unique subspace $J_n\subset L^s$. To check this, take the
unique reduced echelon basis of the image, transposing to rows
if needed. Its coefficients must be fixed by those rotations,
so belong to $k((X^{\ell^n}))$.

Since $u_{n+1}=(\delta u_n)u^{[P^n]}$, the $J_n$ decrease to
a nonzero stable subspace J. The other expression for $u_{n+1}$
and (3) give
$$
             \operatorname{span} u J^{[P]}=\operatorname{span}\delta J,
                       \qquad \rho_\eta J=v_\eta J
$$
with spans over L. For the second equation take
$\zeta^{\ell^n}=\eta$ in (3). The equalities descend through
$\delta^n$ by the same echelon argument.

Change coordinates by any invertible matrix G of columns starting
with a basis for J. This means using
$(\rho_\zeta G)^{-1} V_\zeta(GT)$ and
$(\delta G)^{-1}U(GT)$. These have the same properties, and a
solution of (2) in the new coordinates gives one in the old by
multiplication by G. Now $v_\zeta$ and u are block upper triangular.
On the first block of size $r=\dim J$ both are invertible.
The lower diagonal block of the iterated product $u_n$ is zero
for all sufficiently large n. We first work only on the first
block, continuing to write $v_\zeta,u$ for its matrices.

## 2. Removing the rotations on this block

Use $\|A\|$ for the largest X-pole order among entries, or zero
if larger. In particular this is subadditive on products. For
$N=\ell^n$ we have
$$
     D_n=1+\max_{\zeta^N=1}\max(\|v_\zeta\|,\|v_\zeta^{-1}\|)
                     =O(1+(\ell/P)^n)=o(N).
$$
Indeed (3) at $n=1$ and its inverse give
$P\|v_\zeta^{\pm1}\|\le \ell\|v_{\zeta^\ell}^{\pm1}\|+
\|u\|+\|u^{-1}\|$. Here $\ell\ne P$.

On rows consider the semilinear action
$b\mapsto(\rho_\zeta b)v_\zeta$. Take the sum of the images of
the standard $k[[X]]$-lattice under $\zeta^N=1$. It is a stable
lattice between the standard lattice and its multiple by
$X^{-D_n}$. There is a basis B of eigenrows for this finite group.
Indeed the induced linear action on the quotient by X has an
eigenbasis since the group has odd order. Lift the eigenvectors
and take their character projections by averaging in the lattice.
They still give a basis by reduction modulo X. The matrix of rows
satisfies $\|B\|\le D_n$, $\|B^{-1}\|=0$ by lattice inclusion.

Change by $G=B^{-1}$. Now
$v_\zeta=\operatorname{diag}(\zeta^{a_i})$ for $\zeta^N=1$ and
weights $a_i\bmod N$. The transformed u and its inverse have
pole orders $O(D_n)$ by their formulas. Choose a permutation
$\pi$ with
$$
               \sum_i\operatorname{ord}_X u_{i,\pi(i)}
                          \le\operatorname{ord}_X\det u .
$$
Such a permutation exists by the determinant expansion. Each
individual order $e_i=\operatorname{ord}_X u_{i,\pi(i)}$ is
$O(D_n)$ in absolute value, by the bound on u and on its inverse.
By (3) at $n=1$, for these roots we have
$$
                \ell a_i-P a_{\pi(i)}\equiv e_i\bmod N .
$$
Solve the same system with equality over the rationals, obtaining
weights $a_i'$ of size $O(D_n)$. Along a permutation cycle of length
j the denominator divides $|\ell^j-P^j|$, prime to six. The solution
therefore reduces to the specified weights modulo N by invertibility
of the system there.

Change by $\operatorname{diag}(X^{a_i'})$, working in $L_m$ with m
a common denominator, bounded as in the claim. The leading rotations
are now I on the order N group. The new u and its inverse still
have pole orders $O(D_n)$ and both are fixed by that group by
(3). Their Laurent exponents lie in $(N/m)\mathbb Z$. For large
enough n the pole bounds are strictly less than $N/m$. Thus both
matrices are integral at zero. We fix this change from now on.

For all remaining rotations (3) shows by induction that
$v_\zeta$ is integral and its constant term is I. Use (3) at
$n=1$ to obtain $v_\zeta^{[P]}$ from $v_{\zeta^\ell}$.
The constant terms of $u$ and $\rho_\zeta u$ agree and are
invertible. We can make every $v_\zeta$ identically I by integral
changes. At the first positive X-exponent b being considered,
the coefficients $a_\zeta$ satisfy
$a_{\eta\zeta}=\eta^b a_\zeta+a_\eta$ by (1), after all smaller
positive exponents have been removed. Commuting the rotations
gives $a_\zeta=(\zeta^b-1)a$ for a common matrix a, since some
$\eta^b\ne1$. The change $I+a X^b$ removes this exponent.
Iterate through $b\in m^{-1}\mathbb Z_{>0}$ in increasing order.
The changes converge X-adically, keeping u invertible at zero.
Identity (3) now makes u constant.

A further constant change makes $u=I$. For completeness the map
$T_0:b\mapsto u b^{[P]}$ on $k^r$ has a basis of fixed vectors.
For a nonzero b use a finite field containing the entries of u
and b, on which $T_0$ permutes vectors. Take $T_0^d b=b$.
For $\alpha\in\mathbb F_{P^d}$ the vector
$\sum_{i=0}^{d-1}\alpha^{P^i} T_0^i b$ is fixed, and some such
vector is nonzero since the nonzero vector polynomial has degree
less than $P^d$. After finding a fixed line, induct on the quotient.
A lift of a fixed vector modulo the line can be corrected along it
by solving $z^P-z=c$ over k. This proves the basis assertion.

## 3. Lifting through all ordinary degrees

Return to the full triangular leading matrices. Their top blocks
are both I and the bottom block of $u_n$ vanishes eventually.
For $[t]H$ choose any nonzero column supported on the first block
over $\mathbb F_P$. This meets (2) in the first possible degrees.
Assume we have chosen coefficients of H below degree $d\ge2$.
At this truncation denote the defects in (2), left minus right,
by $a_\zeta$ at degree d and b at degree $Pd$, respectively.
The unknown column x at degree d must satisfy
$$
            \rho_\zeta x=v_\zeta x+a_\zeta,\qquad
            \delta x=u x^{[P]}+b .                                \tag{4}
$$
Terms of higher degree in the parameters do not enter the change
of these coefficients, since U uses only P-th powers and H has
zero constant. By evaluating (1) on the truncation we have the
same cocycle identities for the affine maps
$$
        Q_\zeta(x)=v_\zeta x+a_\zeta,\qquad
        W(x)=u x^{[P]}+b.
$$
In detail the constant terms require
$$
   a_{\eta\zeta}=(\rho_\eta v_\zeta)a_\eta+\rho_\eta a_\zeta,\qquad
   (\delta v_{\zeta^\ell})b+\delta a_{\zeta^\ell}
                         =(\rho_\zeta u)a_\zeta^{[P]}+\rho_\zeta b .
$$

First solve on the lower quotient block, omitting it if empty.
On this quotient
$W^{(n)}=(\delta^{n-1}W)\circ\cdots\circ W$ is a constant column
$b_n$ for large n. Equation (1) for the affine maps gives
$$
               \rho_\zeta b_n=(\delta^n Q_{\zeta^{\ell^n}})(b_n).
$$
In particular $b_n$ is fixed by all $\ell^n$-th roots, so
$b_n=\delta^n x$ for some $x\in L_m^{s-r}$. Taking lifts of any
rotation gives its first equation of (4). Also
$W^{(n+1)}=(\delta W^{(n)})\circ W=(\delta^n W)\circ W^{(n)}$
gives $\delta b_n=(\delta^n W)(b_n)$, hence its second equation.

Translate by a column lifting this solution. Concretely, replacing
$x$ by $y+x_0$ replaces the affine maps by
$Q_\zeta(y+x_0)-\rho_\zeta x_0$ and $W(y+x_0)-\delta x_0$.
This preserves their equations and leaves the lower block solved
at zero. On the top block the remaining equations have the form
$$
                      \rho_\zeta y=y+a_\zeta,\qquad
                      \delta y=y^{[P]}+b.
$$
Here the symbols denote the new top defects. As in the scalar
construction, for any nonzero exponent $q\in m^{-1}\mathbb Z$ one
has $[X^q]a_\zeta=(\zeta^q-1)y_q$ by commutation. The constant
terms vanish by odd torsion. The second affine identity gives
$$
                     y_{q/\ell}+y_{q/P}^{[P]}=[X^q]b
$$
with off-lattice subscripts zero. These columns have only finitely
many negative exponents. Indeed to compute $y_q$ use the equation
at $\ell q$, iterating $q\mapsto\ell q/P$ while this is on the
lattice. For $q<0$ of large modulus the sampled arguments are
uniformly large in modulus. If there are a such divisions, the
smallest modulus is at least
$\min(|q|,\ell^a |q|/P^a)$, and the second term is at least
$\ell^a/m$, also tending to infinity when a is bounded and
$|q|\to\infty$. Thus the right sides are all zero.
For the constant term solve $y_0+y_0^{[P]}=[X^0]b$ over k.

This solves (4) at every degree. Taking the t-adic limit and then
undoing the coordinate changes proves (2).
