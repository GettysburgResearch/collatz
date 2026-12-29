# Stabilization after just one extra trit

**Proposed written sharpening of [Order](Order.md).** Keep the
notation $t=z-1$, $A_n=S_n+n z^{-1}$ and the stable series S
there. The stabilization estimate and resulting dimension bound
can both be improved by almost a factor of two. In fact
$$
         \boxed{\quad A_n\equiv S\bmod t^{3^{n-1}}
                                     \qquad(n\ge2).\quad}         \tag{1}
$$
The extra level is necessary in general. The projection of
$A_3$ to level two differs from $A_2$ by the nonzero array
computed in the replay. The same hypothesis on an r-dimensional
linear representation of the trit differences through length N
as in Order (4) now yields
$$
         \boxed{\quad N\le2r+3+\log_3(9+32(r+1)).\quad}           \tag{2}
$$
The ordinary launch question is unchanged.

## 1. The error at the top trit

Use $\mathbb F_3$ throughout. Let $D_n=A_{n+1}-A_n$.
At level n, equivalently modulo $t^{3^n}$, the terms missing
from the finite-precision equation in [Order §2](Order.md)
are easy to retain. Set
$$
     E_n=(z^{-2}-z^{-1})\sum_{l=1}^{n-1}
               \sum_{0\le j<3^{n-l}}z^{3^l j}.
$$
In the notation of [Ramification (4)–(7)](Ramification.md)
the unweighted cylinder difference at level n gives
$z^{-2}-z^{-1}$, and the lower cylinders give $E_n$.
The alternating cylinders still give exactly
$(z^{-1}+z^{-2})(X_0-n)$ at this precision, because
$1+z^{3^n}=2$ here and all higher terms in the series defining
$X_0$ reduce to their constants. Therefore
$$
 A_n(z^2)=A_n(z)-z A_{n-1}(z)^3+B(z)-E_n(z)
                             \pmod {t^{3^n}}\qquad(n\ge2).
$$
Subtracting from the next equation reduced to the same level
gives
$$
             D_n(z)-D_n(z^2)=zD_{n-1}(z)^3-E_n(z)
                                   \pmod {t^{3^n}} .              \tag{3}
$$
The coefficient array of $E_n$ has period $3^{n-1}$.
Its order in t is at least $2\cdot3^{n-1}+1$ since the
inner sums are $t^{3^n-3^l}$ and $z^{-2}-z^{-1}$ has a simple
zero at one.

## 2. The extra moment

We prove by induction
$$
                         D_n\equiv0\bmod t^{3^{n-1}+1}.            \tag{4}
$$
The extra one in the exponent removes exactly one possible
obstruction at the next step. For the start, $D_1$ vanishes
even at level one. For clarity the two arrays of $B_n$ before
the correction at $-1$ are
$$
                 (0,0,1),\qquad(0,2,0,0,2,2,0,2,1).
$$
These follow from $h_3\bmod9$ and $h_4\bmod27$ by the recursion
of Ternary. Add n at the last entry and project the second
array to three entries to verify the assertion.

Now take $n\ge2$ and write $m=3^{n-1}$, $a=m/3$, $R=2a$.
Let d be the level-n array of $D_n$, f the level-$(n-1)$
array of $D_{n-1}$, and e the level-n array of $E_n$.
The induction hypothesis gives
$$
     f(x)+f(x+a)+f(x+2a)=0\quad(x\bmod a),\qquad
     \sum_{0\le x<m}\lfloor x/a\rfloor f(x)=0.                    \tag{5}
$$
The first identity is projection. The second is the coefficient
of $t^a$ since $(1+t)^a=1+t^a$. Hence
$\Delta f(x)=f(x+a)-f(x)$ depends only on $x\bmod a$, and
$$
          \sum_{x\bmod a}\Delta f(x)=0
$$
by (5), as each summand is $-f(x+a)-2f(x+2a)$ for $0\le x<a$.

For any unit u the sum of d over the three lifts of u modulo m
is its second difference at $u,2^R u,2^{2R}u$. Indeed
$2^R=4^a\equiv1+m\bmod3m$. Compare two successive blocks of
R doublings using the coefficient form of (3),
$$
       d(2u)-d(u)=
          \mathbf1_{2u\equiv1\bmod3} f((2u-1)/3)-e(2u).
$$
The e terms agree on the blocks by their period m. At a
position v in the first block with $v\equiv1\bmod3$, the
corresponding point in the next block is $2^R v$.
The f argument has increased by a modulo m, since
$(2^R-1)v/3\equiv av\equiv a\bmod m$.
The first block visits every unit modulo m, so its positions
$v\equiv1\bmod3$ give every f argument modulo a once. Thus
the second difference is exactly $\sum_{x\bmod a}\Delta f(x)=0$.
For nonunits the entries of d are already zero.
This proves $D_n\equiv0\bmod t^m$.

Finally the right side of (3) vanishes through $t^m$ by the
induction hypothesis and the error bound. At degree m the
left side has coefficient $(1-2^m)[t^m]D_n$ since lower
terms vanish. The multiplier is nonzero because m is odd.
This proves (4). Telescoping and using the stable limit of
Order proves (1).

## 3. Dimension bound and the remaining regularity question

In [Order §4](Order.md) replace its $m=\lfloor N/2\rfloor$ by
$m=N-1$. Indeed for $i\le m$ the new estimate at $N-i$ raised
to $3^i$ has precision $3^{N-1}$, using equality of constant
terms at $i=m$. Under $m\ge r+1$ the identical common suffix
argument gives $3^{N-1}\le(9+32(r+1))3^{2r+2}$, which is (2).
The smaller m case is immediate.

If H were differentiable at a unit $y\ne-1$, its array entries
$B_n$ on the three lifts of $y\bmod3^{n-1}$ would be identical
for all sufficiently large n, up to the common overall sign.
In fact for every point w in this ball,
$H(w)=H(y)+H'(y)(w-y)+o(3^{1-n})$ in the 3-adic norm, uniformly
as n increases, by differentiability at y. Apply this also at
$w+3^n$ and divide the difference by $3^n$. By (1) the
coefficients of the stabilized S on the successive cylinders
of y must therefore eventually vanish modulo three, since the
three entries sum to zero and the correcting term at $-1$
lies outside. This gives a concrete necessary condition beyond
the obstruction of [Ternary](Ternary.md). I do not know how
to exclude all such addresses or bound their Haar measure by
zero. [Sections](Sections.md) treats the topological version.
