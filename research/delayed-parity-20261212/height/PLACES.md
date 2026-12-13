# Joint cancellation at several places

**PROPOSED. Conditional on the OpenAI effective Vojta preprint**
through [One free summand](ONE_FREE.md), with its notation, assumptions
and effectivity convention. The following refinement lets us
charge precision at several primes and at the real place against
the same budget. All logs are binary. Write $u^+=\max(0,u)$.

Take $S$ finite including $\infty$ and 2. For a nonzero rational
a integral outside S put
$$
      c_S(a)=\sum_{v\in S}\log |a|_v
            =\sum_{p\notin S}v_p(a)\log p\ge0.
$$
We may take x rational integral outside S too. Suppose no nonempty
subsum of $x,y_1,\ldots,y_d$ vanishes. For $F=x+\sum_i y_i$,
$H=1+h(x)+\sum_i h(y_i)$ and R the log outside radical of the
$y_i$ alone, we have for each rational $\eta>0$ an effective
$C=C(d,S,\eta)$ such that
$$
 \boxed{\displaystyle
  \sum_{v\in S}\left(\log\frac{|x|_v}{|F|_v}\right)^+
          \le c_S(x)+\eta H+C(1+R).}                               \tag{1}
$$
The same F is used at all places. In particular for an **integer** x,
$S=\{\infty,2,3\}$, any small real value and excess 2- and 3-orders
of F satisfy
$$
 \begin{split}
  (\log |x/F|)^+ + (v_2(F)-v_2(x))^+
       +(\log 3)(v_3(F)-v_3(x))^+
    \le\log|x|-v_2(x)-(\log3)v_3(x)+\eta H+C(1+R).
 \end{split}
$$
In particular $-\log|F|\le\eta H+C(1+R)$ in this integer case.

If all terms can be charged, write $F=\sum_i y_i$ and omit x
also from H and the no-zero-subsum condition. Then
$$
 \sum_{v\in S}\left(\log\frac{\max_i|y_i|_v}{|F|_v}\right)^+
                \le\eta H+C(1+R).                                \tag{2}
$$

## Proof on each successive exceptional variety

Use the dimension descent, resolution and log height conventions
of [One free summand, §1](ONE_FREE.md). The function x being
integral outside S suffices for its pole estimates at those places.
When x is transcendental over the other coordinates, sum the
local inequality of §2 only over places where $|x|_v>|F|_v$.
The remaining local functions of the effective B are bounded below
up to summable constants. Subtract the same outside truncated
count of E once. The outside count of $D_0$ is at most
$R+c_S(x)+O(1)$. This proves (1) in this case.

In all other positive-dimensional cases use the determinant estimate
of §§3–4 there. We may include **every** basis chosen from the
coordinates and all expressions of the coordinates and F in each
basis, where relevant. There are only finitely many choices.
Put $A=C_2(R+\epsilon H)+O_\epsilon(1)$ as in that proof.

If x is algebraic but linearly independent of the span over
$\mathbb Q$ of the $y_i$ as functions, choose a basis consisting of
x and some $y_i$. At **each** $v\in S$ with $|F|_v<|x|_v$, replace
the x column by F. At all other places keep the original columns.
The transformed determinant is unchanged because the x coefficient
is one. The product formula in the proof of (7) there now gives
the **sum** of the positive logarithms in (1) bounded by
$c_S(x)+A$. In particular there is only one expenditure of
$c_S(x)$.

Otherwise choose any basis among the $y_i$. For a basis member b
in the support of the expansion of $y_i$, we have
$$
       |\log |y_i|_v-\log |b|_v|\le A\qquad(v\in S).               \tag{3}
$$
One direction is (7) of One free summand applied to the expression
of $y_i$. For the reverse, exchange b for $y_i$ in the basis and
apply (7) to the resulting expression of b. Neither basis has an
x column. This argument includes the trivial case $b=y_i$.

Join basis members appearing in a common $y_i$ expansion, so
in a connected component the log magnitudes at every v in S
differ by at most $2dA$. For (1) take the union of components
meeting the expansion of x. The expression of F uses a member b
of this union, since otherwise x and the $y_i$ in the union
would be a vanishing subsum. **Fix this b for the whole of S.**
By (7) applied to x and then to F, and by (3),
$$
      \log|b|_v\le\log|x|_v+(2d+1)A,\qquad
      \log|F|_v\ge\log|b|_v-A.
$$
Consequently
$$
 \sum_{v\in S}\left(\log\frac{|x|_v}{|F|_v}\right)^+
   \le\sum_{v\in S}\log\frac{|x|_v}{|b|_v}+|S|(2d+2)A
   = c_S(x)-c_S(b)+|S|(2d+2)A .
$$
This proves the desired estimate since $c_S(b)\ge0$.

For (2) every component contributes to F by the same subsum
condition. Thus at every v one can start at a maximizing $y_i$
and use (3) to reach a member of the support of F. The loss per
place is at most $(2d+2)A$ by (7). Choosing $\epsilon$ sufficiently
small before continuing the dimension descent proves both claims.

The fixed-sum restriction in (1) matters. With $x=2^m+3^m$ one
can form $F_2=x-3^m$ and $F_3=x-2^m$ separately. The two losses
would total $m\log6$ while $c_S(x)=m\log3+o(1)$. Each two-term
list meets the no-zero-subsum condition alone.
## Classical version, without the preprint

Both assertions hold **unconditionally with ineffective constants**
if R is replaced throughout by
$$
                         R'=\sum_i c_S(y_i).
$$
Here one uses the classical rational S-adic Subspace Theorem,
for instance the product form in
[PR 233, SPARSE §2](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/horizon/SPARSE.md).
We give details since the loss on x must still have coefficient one.

Work on rational linear subspaces of the original coordinate space,
starting with the whole space. Discard a subspace if a coordinate
or a nonempty subsum vanishes identically. Choose a basis of r
coordinate functions on the subspace. For a nonzero rational
linear combination L of them and a basis column b occurring in L,
at any subset of S replace that column by L, keeping the other
coordinates. These r linear forms are independent at each place.
On evaluating at an admissible point, the product of their absolute
values over S has logarithm
$$
         \sum_{a\text{ in basis}} c_S(a)
                 -\sum_{v\text{ replaced}}\log|b/L|_v .
$$
The basis values are S-integral. Clearing their denominators
by one common S-unit does not change this product, and the
log max norm of the resulting integer vector is $O_d(H)$
by taking the product of the individual denominators. Hence
off finitely many proper rational linear subspaces the product
has logarithm at least $-\epsilon H-O_\epsilon(1)$. Bounded
integer vectors give a bounded error or can be included on
proper lines in dimension at least two. Dimension one follows
directly since all forms are proportional to the sole column.

Apply this to the finitely many choices of basis, b, L and
replacement sets needed above. It gives the determinant
inequalities used in the proof with $A=R'+\epsilon H+O_\epsilon(1)$,
and the extra $c_S(x)$ only for bases containing x. If x is
independent of the other coordinates, use x as b and F as L
on all places of positive loss. Otherwise use basis exchange
and the component argument exactly as above. For (2) use
that same argument without x. Recurse on the exceptional
linear subspaces, which decrease strictly in dimension.
No computation of these subspaces is required for this version.

Consequently [the carry theorem](CARRIES.md) has a classical
version with the prime sum in D replaced by
$\sum_j c_S(c_j)$. In particular the sharp asymptotic for
$\log |c_j|=o(L)$ needs no new external conjecture. The same
applies to condition (a) of [Parity periods](PERIODS.md) if
only existence of a threshold is required. The radical saving
for highly powered outside factors in condition (b) uses the
stronger input.
