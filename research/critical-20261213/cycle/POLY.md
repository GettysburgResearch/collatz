# Fixed-degree polynomial targets for a return multiplier

**Proposed theorem conditional on the same external inputs as [NEAR](NEAR.md).**
Use the integer-vector Subspace Theorem over the curve-period field F
at infinity, with no finite places, and the transcendence of
$\gamma=\log 3/\log 2$. This proof does not require an explicit
height bound for a subspace. It gives no numerical value for B below.

Fix $a,C>0$ and an integer $d\ge1$. For
$$
        \delta=A\log 2-p\log 3,\qquad |\delta|\le p^{-a},
        \qquad A,p\in\mathbb Z_{>0},
$$
there is a constant $B=B(a,C,d)$ such that for sufficiently large p,
for every nonzero integer polynomial H of degree at most d and
coefficient height at most $p^C$,
$$
                   |H(3^p/2^A)|>p^{-B}.                           \tag{1}
$$
The hypotheses include the convergent denominators of $\gamma$.
The powers of p here control a rational number with numerator and
denominator exponential in p. In degree one [MOVING](MOVING.md)
gives an explicit exponent by a different construction.

More generally one may replace $3^p/2^A$ by $f(1/p,\delta)$, where
$f(z,u)$ is any fixed power series convergent near the origin with
coefficients in F and transcendental over $\mathbb C(z,u)$. Then
B may also depend on f. For (1) use $f=e^{-u}$. Transcendence here
is as a function, since a nonzero relation after clearing denominators
would give a nonzero exponential polynomial identically zero. This
is impossible by taking the coefficient of a power of z and letting
real u tend to positive infinity after removing its smallest
exponential index.

## 1. Coordinates along a subsequence

Reduce a to at most one. If the claim fails, there is a sequence
$p\to\infty$ with coefficient vectors $h=(h_0,\ldots,h_d)$ of
the stated height, not identically zero, such that
$$
         E=\sum_{i=0}^d h_i f(1/p,\delta)^i
                    \quad\hbox{satisfies}\quad
             |E|=O_b(p^{-b})\text{ for every fixed } b>0 .        \tag{2}
$$
Pass to a diagonal subsequence such that every rational polynomial
in the entries of $(p,A,h)$ is either zero eventually or nonzero
eventually. Indeed consider these polynomials one at a time and
keep an infinite subsequence on which the current test is constant,
then take a diagonal subsequence. The ring they generate modulo
eventual equality is now an integral domain. Use its fraction
field. All identities involving finitely many of its elements
below apply at all sufficiently late dates of the subsequence.

The elements p and A are algebraically independent in this field.
The top homogeneous part of any polynomial relation would vanish
at $(1,\gamma)$ by $A/p\to\gamma$. Put $K=\mathbb Q(p,A)$.
Let $r_m$ be the K-dimension of the span of the degree m monomials
in h, and choose a basis of these monomials indexed by
$\mathcal B_m$. We have $1\le r_m\le\binom{m+d}d$ and
$r_m\ge r_{m-1}$ by multiplication by a nonzero $h_i$.
Choose a fixed $m\ge1$ with
$$
               r_m-r_{m-1}<10^{-6}a^2r_m .
$$
If unavailable, the positive dimensions would grow exponentially.

## 2. Multiplication by a single analytic relation

For $\beta\in\mathcal B_{m-1}$ expand each $h_i h^\beta$ in the
chosen basis of degree m. Write its matrix of coefficients as
$M_i$ with rows indexed by $\beta$, columns by $\mathcal B_m$.
It has entries in K. If $h_i$ is not zero in the fraction field,
the matrix has full row rank, by injectivity of multiplication.

Substitute
$$
             p=1/z,\qquad A=\gamma/z+u/\log 2
$$
in the entries, and multiply all matrices by a single nonzero
polynomial $D_0(z,u)$ over F to clear the denominators. This is
an invertible rational substitution over F before clearing
denominators. Let $G_i$ be the resulting polynomial matrices and
$$
                 G(z,u)=\sum_{i=0}^d f(z,u)^i G_i(z,u).
$$
At the sampled points, writing $v=(h^\alpha)_{\alpha\in\mathcal B_m}$
as a column,
$$
           G(1/p,\delta)v
               = D_0(1/p,\delta)\, E\,(h^\beta)_{\beta\in\mathcal B_{m-1}}.
                                                                    \tag{3}
$$
The matrix G has a nonzero minor with $r_{m-1}$ rows.
Take the least i with $h_i$ nonzero. For any earlier index
the matrix is zero. Replace f momentarily by an indeterminate.
Choose columns giving a nonzero full-row minor of $G_i$.
The lowest possible power in the corresponding determinant has
this minor as its nonzero coefficient. Now use transcendence of
f over $\mathbb C(z,u)$.

## 3. Many independent rows of small value

Fix the order R at the origin of the nonzero determinant just
found. Take a sufficiently large integer N, and set
$J=\lceil64N/a\rceil$. Write $T_n=(n+1)(n+2)/2$.
In the space of $r_m$-component row vectors of series modulo
$(z,u)^J$, the subspace of polynomial combinations of the rows
of G has codimension at most
$$
               r_m T_{J-1}-r_{m-1} T_{J-R-1}.                    \tag{4}
$$
Indeed row multipliers of degree less than $J-R$ give independent
parameters. If their combination vanishes modulo $(z,u)^J$,
restrict to the chosen square minor and multiply by its adjugate.
Each multiplier times its determinant then vanishes modulo the
same power. Orders at the origin add in the power series ring,
forcing each multiplier zero.

The expression (4) is less than $r_m N^2/4$ for large N since
its quadratic coefficient in N is
$(r_m-r_{m-1})64^2/(2a^2)$. In the space of polynomial rows of
degree at most N we therefore find at least $r_m N^2/4$
independent rows U over F satisfying
$$
             U=L G+O((|z|+|u|)^J)
$$
with polynomial rows L. Choose them once, after fixing N also
large enough that $mC<N$. By (2) and (3),
$$
               |p^N U(1/p,\delta)v|
                      \ll p^{N+mC-aJ}\le p^{-62N}.               \tag{5}
$$

## 4. The subspace contradiction

Use the integer vector consisting of
$$
       p^i A^j h^\alpha,\qquad i+j\le2N,\quad
                                  \alpha\in\mathcal B_m.
$$
The expressions on the left of (5) inside the absolute value are
independent F-linear forms on this vector. Indeed a monomial
$z^s u^t$ is sent to $p^{N-s}\delta^t$ and replacing A by
$\delta$ is invertible. Complete them to a basis by coordinate
forms. Every added value is $O(p^{2N+mC})=O(p^{3N})$ and the total
number of forms is $r_mT_{2N}<3r_mN^2$.
The savings in (5) dominate this cost by a fixed power of p.
The sup norm is polynomially bounded. The assumed Subspace
Theorem gives a nontrivial rational linear relation on an infinite
subsequence. By the diagonal selection this relation holds in
the fraction field of §1. It contradicts the chosen monomial
basis over K and the algebraic independence of p and A there.
This proves (1).
