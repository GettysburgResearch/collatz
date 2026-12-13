# Exact positive labels in coordinates from the negative first-visit tree

**Proposed written theorem.** The change of parameter forced by the
[algebraic independence proof](ALGEBRAIC.md) is also an invertible
transformation of ordinary positive-integer data. We use it here
with no dependence assumption, and with **no** finite defects in the
odd and even rules. The result is a linear equation over
$\mathbb F_2$ with a strong restriction on where solutions can
be nonzero. Its kernel contains the image of the constant label.
Proving dimension one is still open.

Let $S(m)=m/2$ for even positive m and $(3m-1)/2$ for odd m.
Write $P_j$ for the positive integers first reaching 1 under S
with exactly j even departures. Then $P_0=\{1\}$ and $m\le2^j$
for $m\in P_j$. Use the [negative tree](NEGATIVE.md) to define
an additive operator on $X^2\mathbb F_2[[X]]$ by
$$
          \mathcal R(H)=\sum_{j\ge0}\sum_{m\in P_j}X^{-m}H^{2^j}.
$$
This series converges coefficient by coefficient. Its minimal
possible exponent in grade j is $2^j$. Let $\Pi_2$ denote the
projection to exponents $2\bmod 3$, and $\sigma H=H(X^3)$.

## 1. The equation

There is a bijection between binary labels f on the positive
integers invariant under $T(2n)=n,\ T(2n+1)=3n+2$ and series
$G\in X\mathbb F_2[[X]]$ satisfying
$$
                   \boxed{\quad
                  \Pi_2\mathcal R(G^2+\sigma G)=0.\quad}          \tag{1}
$$
The bijection is $F=\sum f(n)X^n=\mathcal R(G^2)$.

In fact $\mathcal R$ is a bijection onto $X\mathbb F_2[[X]]$:
its leading output for input of order $d\ge2$ is in degree
$d-1$ with the same coefficient, and all other grades start
at $2(d-1)$ or higher. Solve successively. For $D=X\,d/dX$,
$$
        D\mathcal R(H)=\mathcal R(H)+\mathcal R(H)^2+X^{-1}DH.
$$
Indeed every even m in the tree is twice an entry one grade
lower, and only the first grade differentiates H. Hence the
even rule is equivalent to $H=G^2$. For such an input,
$$
                 (\Pi_2\mathcal R(\sigma G))^2
                          =X\sigma(F+F^2).                        \tag{2}
$$
To check it, the projection on the left keeps exactly $m\equiv1$
modulo three. The map $m\mapsto u=(2m+1)/3$ sends these m
bijectively to odd members of the same grade (including the
loop at 1). Then $-2m=1-3u$, giving (2) from the odd part of F.
But $(\Pi_2 F)^2=X\sigma(F+F^2)$ expresses exactly
$f(3n+2)=f(2n+1)$ for $n\ge0$. This proves (1).

One may instead take $H=G^2+\sigma G$ as the unknown.
The additional condition on its coefficients $h_d$ is simply
$$
             \sum_{i=0}^a h_{2^{a-i}3^i b}=0
                 \quad(a\ge0,\ b\ge1,\ \gcd(b,6)=1).              \tag{3}
$$
On each such finite list, G supplies the successive edge
coefficients, each added at its two ends. Thus (3) is necessary
and sufficient and G is unique. The first possible term of H
from a nonzero G of order d has exponent $2d$.

## 2. An isolation estimate

The rest of the argument needs only $H\in X^2\mathbb F_2[[X]]$
with $\Pi_2\mathcal R(H)=0$. For $3\mid n$, $n\ge3$, comparison
at $X^{n-1}$ gives
$$
     h_n=\sum_{\substack{j\ge1,\ m\in P_j,\ d\ge2\\
                         2^j d-m+1=n}} h_d .                     \tag{4}
$$
For fixed n and j there is at most one term, since $1\le m\le2^j$.
Every d on the right is smaller than n. Rows away from multiples
of three are unrestricted in this triangular equation.

Fix $J\ge1$ and require $2^J\mid n$. For any contributing triple,
$j>J$ and $m=1+2^J b$ with $b>0$. Indeed $j\le J$ would give
$m\equiv1\bmod 2^j$, hence $m=1$, impossible for $j>0$.
For such an m the first J departures are odd and
$$
             S^J(m)=1+3^J b\in P_j,\qquad 1+3^J b\le2^j.           \tag{5}
$$
It follows that $n>2^j>3^J$. More importantly, if another triple
at the same n has $j'>j$, then $m'\equiv m\bmod 2^j$. Since
$P_{j'}$ and $P_j$ are disjoint and $1\le m\le2^j$, we have
$m'\ge m+2^j$. By (5) for $m'$,
$$
                    2^{j'}>3^J 2^{j-J}.
$$
As $n>2^{j'}$ but $n\le2^j d$, this would require
$$
                         d>(3/2)^J.                              \tag{6}
$$
Thus any triple using $d\le(3/2)^J$ has **no competitors of
higher grade**. This argument has only used the first J negative
odd steps and the size bound on the rest of the path.

## 3. Every high dyadic level records a nonzero coefficient

For a nonzero H in the kernel of $\Pi_2\mathcal R$, the following
two assertions hold together.

* $h_{3\cdot 2^J a}=0$ for $1\le a\le (3/2)^J/3$.
* For **every sufficiently large J** there is some positive
  **odd** a with $h_{3\cdot 2^J a}=1$.

The first assertion follows from (5). For the second let
$I\subset\mathbb Z/3$ be the residues containing a nonzero
coefficient of H, and for each choose the least such index $d_i$.
Take J large enough that $\max_{i\in I} d_i\le(3/2)^J$.

Consider pairs $(j,m)$ with $j\ge1$, $m\in P_j$,
$v_2(m-1)=J$ and
$$
                       2^{-j}(m-1)\bmod3\ \in I.                  \tag{7}
$$
All three residues are available. Indeed put $L=2\cdot3^{J-1}$,
take $j=L,2L,3L$, and set
$$
                 b=(2^j-1)/3^J,\qquad m=1+2^J b .
$$
These b are odd integers, and $S^J(m)=2^j$ gives first hit with
exactly j halvings. The three residues of b are distinct because
$v_3(2^L-1)=J$ and the residues are successive multiples of the
first one, by factoring the difference of powers. Here j is even
and $2^{-j}\equiv1\bmod3$. This proves availability.

Select the **smallest j** in (7), take any corresponding m,
and denote its residue in (7) by i. Put
$$
                        n=2^j d_i-m+1 .
$$
Then $3\mid n$, $v_2(n)=J$ since $j>J$, and $n>0$. Equation
(4) has the indicated term $h_{d_i}=1$. Every nonzero term
of smaller grade would satisfy (7), because its factor
$m'-1$ also has exact valuation J. This contradicts minimality.
The same grade is unique and higher ones are excluded by (6).
Thus $h_n=1$, as claimed. In fact this copies $h_d$ to
$h_{2^j d-m+1}$ for **every** $2\le d\le(3/2)^J$ in that class i.
The construction gives $j\le2\cdot3^J$.

## 4. Consequences

The series $H(3\cdot2^J)$, by which we mean
$\sum_{a\ge1}h_{3\cdot 2^J a}X^a$, tend coefficientwise to
zero, yet are nonzero for every large J. They span an
infinite-dimensional space over $\mathbb F_2$ even on retaining
only odd a. Otherwise there would be just finitely many of
them. If H were algebraic over $k(X)$ its binary kernel would
be finite, and taking every third term after binary section
would give only finitely many possibilities. Hence **every
nonzero H in this triangular kernel is transcendental**. This
does not use ordinary densities, a merger bound or Cobham's
theorem.

In particular for every nonzero exact label, both
$G^2+\sigma G$ and G in (1) are transcendental. This holds even
for $f\equiv1$, whose original F is rational. The conclusion
therefore applies to the known solution itself and cannot alone
exclude another one. On any given finite-dimensional subspace
of solutions, restriction to the rows $3\cdot2^J a$ with a odd
is injective for every sufficiently large J, by using the
second assertion of §3 on the finitely many nonzero differences.

The unresolved dimension question is now an intersection of
two explicit binary linear systems, (3) and (4). Equation (4)
alone has many solutions. For a quantitative estimate of the
size of the exceptional rows and a contraction in the inverse
change of variables see [WEIGHTS](WEIGHTS.md).

## Formal arithmetic

[Isolation.lean](Isolation.lean) uses Lean 4.36 and Std.
Theorems `quiet`, `isolation` and `sameGrade` prove the
lower cutoff, (6) in contrapositive form and uniqueness at
a fixed grade directly from the first-visit tree. The series
identities and the existence argument in §3 are written proofs.
