# Every separable description from later dilations must cross the spatial slope

**Proposed written theorem.** Keep the notation and assumptions of
[algebraic slopes](ALGEBRAIC_SLOPES.md), so F is transcendental,
satisfies the binary label rules with at most finitely many errors,
and the dilations are algebraically dependent. Put
$\gamma=\log_2 3$. Suppose $F^{2^{b_0}}$ is separable algebraic over
$$
       A\big((\rho_{\zeta_j}F_{n_j})^{2^{b_j}}:1\le j\le u\big),
       \qquad n_j\ge1,\quad b_j\ge0,                                \tag{1}
$$
with the rotations of 3-power order. Then
$$
        \beta=\max_j\frac{b_0-b_j}{n_j}>\gamma .                     \tag{2}
$$

In particular, for every $n\ge1$, the least b such that
$F^{2^b}$ is separable over $A\sigma^n M$ satisfies
$$
                             b\ge\lceil n\log_2 3\rceil .
$$
Such an exponent exists by algebraicity, and each witness uses
only finitely many generators. In the first irreducible relation
of algebraic slopes §3, the polygon of the numbers $b_j$ must
therefore have an initial drop strictly steeper than $\log_2 3$.
This gives a second proof of [three-dilation independence](THREE.md):
for $d=2$ the tie forces $b_0-b_2=3$ and $b_0-b_1\le1$ if index
one occurs, so the maximum in (2) would be $3/2$.

The key change from the three-dilation proof is to choose the
normalizing exponent using the **input relation**, independently
of the exponent appearing in the formal arc. We can also avoid
the degree bound (10) of that proof by separability in the
coefficient field.

## 1. The actual and normalizing clocks

First $\lambda\le\beta$ for the actual slope of algebraic slopes.
Indeed apply $\sigma^i$ to a polynomial witness to (1) with
nonzero first partial, then use the Hasse expansion on M.
The order of the first variable's displacement is
$2^{a_i+b_0}$. The other variables' orders are $2^{a_{i+n_j}+b_j}$
since rotations preserve the filtration and a shifted rotation
can be lifted. The first order cannot be strictly smallest.
Choose $i\to\infty$ along a subsequence realizing the liminf of
$a_i-i\lambda$, finite by algebraic slopes (5). If $\lambda>\beta$
the first order would be strictly smallest along that subsequence.

Suppose $\beta<\gamma$, the only alternative to (2) by
irrationality. The actual slope is also below $\gamma$.
Thus [the growth estimate](ARC_GROWTH.md) and
[the negative-address argument](ARC_POLES.md) give
$Z_i=DF+D R_i$ with bounded negative support for each i.
Use $\Xi_{i,x}$ from [THREE §1](THREE.md), satisfying (2) there.

Choose H a positive multiple of h such that $b=\beta H$
is an integer, and put
$$
   Q=2^b,\quad L_0=3^H,\quad P_0=2^{\lambda H},\qquad
   \vartheta(y)= y(t^{P_0})^{1/Q}
$$
in the perfect closure of $k((t))$. This is an automorphism
preserving k as a set. It need not preserve t or t-orders.
Crucially
$$
                   \Xi_{i+H,x}=(\vartheta\Xi_{i,x})^Q .             \tag{3}
$$
Use $c_e=\lfloor\beta e\rfloor$, now with phases $0\le e<H$,
and set
$$
   z_{e,x}=\Xi_{N+e,x}^{1/2^{c_e}},\qquad
   K_*=k(\vartheta^a z_{e,x}:a\ge0,\ 0\le e<H,\ x\in m^{-1}\mathbb Z).
$$
No bound on binary denominators in this field is needed.

## 2. Finite generators up to forward shifts

Exactly as in [THREE §§3–4](THREE.md), we get a finite list B
of nonzero $z_{e,y}$ at odd addresses such that
$$
         K_*=k(\vartheta^a B:a\ge0).
$$
For positive x, $z_{e,x}$ is a polynomial of degree $O(1+x)$
over k in at most the first $O(\log(2+x))$ forward shifts of
a fixed list of rational functions of finitely many forward
shifts of B. We detail why the recursion applies.

At phase $0\le e<H$, shift (1) by $\sigma^{N+e}$, replace each
F by DF using the separable Artin–Schreier relations, then apply
$\Phi$. This gives separability in the zeroth variable after
passing to (5) of THREE with $n_j$ in place of j, with a possible
rotation of each later series. Indeed rotations of $DF_i$ obey
the same separable replacement after rotating the error terms.
As in THREE the polynomial witness can be taken over $k((V))$
for $V=W^{3^{N+e}}$. Then take $2^{b_0+c_e}$-th roots **only
on coefficients**. The first series $U_0$ has nonconstant
coefficients $z_{e,x}$ up to constants at its odd addresses,
now with exponents $2^{b_0}mx$. A later series $U_j$ at index
$3^{n_j}2^{b_j}mx$ has coefficient, up to a scalar in k and
addition of a constant,
$$
       (\vartheta^a z_{e',x})^{2^{b_j+c_{e+n_j}-b_0-c_e}},
       \qquad e+n_j=aH+e',\quad 0\le e'<H,                         \tag{4}
$$
for x odd. The power is integral by the choice of $\beta$,
and $3^{n_j}2^{b_j}>2^{b_0}$. With weights
$w_e=2^{\beta e-c_e}$ the factor on the right of (8) in THREE
is now $(2^\beta/3)^{n_j}<1$. These are exactly the inequalities
needed for the implicit recursion and its linear degree bound.

## 3. Separability removes the coefficient field obstruction

The extension $K_*/\vartheta K_*$ is finite purely inseparable.
In fact the field on top is generated over the lower one by B.
For $u=z_{e,y}\in B$ take one forward odd step from y to
$y'=(3y+1)/2$, a positive ternary unit. Follow it by a path
with $qH+1$ inverse odd steps, using boundedly many doublings
before each to keep the endpoint positive and a unit. More
precisely use the construction at the end of THREE §6 with H
replacing h. For total inverse length $a+1$ and final x it gives
$$
       0<x\le C\,2^a/L_0^q,\qquad
       \gamma Hq\le a=O(q+1),\qquad
       z_{e,x}=(\vartheta^{-q}u)^{2^{a-bq}}.                       \tag{5}
$$
The last equality follows from (3) and the even and odd
coefficient identities exactly as in THREE §5. The case $q=1$
puts a binary power of every u in $\vartheta K_*$. There is
therefore a **common** binary power sending $K_*$ into
$\vartheta K_*$.

Descend through $e=H-1,\ldots,0$. Assume all coefficients
$z_{f,x}$ for $e<f<H$ belong to $\vartheta K_*$. Then all the
later series $U_j$ of (4) lie in $(\vartheta K_*)((V))$.
If $a>0$ this follows immediately, and if $a=0$ then $e'>e$
and we use the induction hypothesis. The series $U_0$ is
separable algebraic over that same field by §2. Yet $U_0$
lies in $K_*((V))$, a purely inseparable extension by the
common power. Hence $U_0$ is already in $(\vartheta K_*)((V))$.
Reading off coefficients gives $z_{e,x}\in\vartheta K_*$
for odd x. Even x follow by doubling. Zero gives zero by (2)
of THREE and the positive t-order. This completes the induction
and proves
$$
                             \vartheta K_*=K_* .
$$

## 4. The contradiction

[THREE §6](THREE.md) now applies with $\vartheta,Q,L_0$ in
place of $\theta,P,\ell$. For clarity, choose a finitely
generated field E generated over k by enough forward shifts of
B to contain $\vartheta^{-1}B$ and the finitely many rational
functions in §2. Thus $\vartheta^{-1} E\subset E$.
For a function field height on E let $D_s$ be the largest
height of an entry of $\vartheta^{-s}B$. Then $D_s\ge1$.
Shifting (5) by $\vartheta^{-s}$ and using the degree bound
on its left gives, for $s\ge C_1(q+1)$,
$$
 D_{s+q}\le C_2(q+1)(Q/L_0)^q\max_{0\le j\le s}D_j .
$$
Indeed all the rational functions used at these negative
shifts have heights bounded by a fixed multiple of the maximum,
the number of shifts is $O(q+1)$ and
$(1+x)2^{bq-a}\ll(Q/L_0)^q$. Choosing one large q bounds
all $D_s$ by induction. Then arbitrarily large q contradict
the lower bound. This proves (2).

Thus low initial slopes are impossible even when the formal
arc has a strictly smaller slope than the initial drop of a
chosen relation. The remaining question concerns drops above
$\log_2 3$.

## 5. Checked arithmetic

[Heights.lean](Heights.lean) checks the floor inequality and
absence of roots in (4), the three-index arithmetic of §1, and
a finite-window form of the last contraction, with Lean 4.36
and Std. For the latter, the maximum in §4 can be restricted to
$s-C_3(q+1)\le j\le s$ because only that many shifts occur in
the polynomial and its fixed auxiliary rational functions.
Fix q with multiplier below one and enlarge that multiplier if
needed to a rational a/b below one. After increasing the starting
index and clearing the denominator b this gives the hypotheses
of `no_positive_heights`. Its proof shows by descent on an integer
bound that the heights would vanish eventually. The function
field estimates and all formal series arguments are written
proofs outside this Lean module.
