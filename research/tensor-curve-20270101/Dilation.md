# No short product identity through a whole positive cycle

**Explore · PROPOSED.** No preprint assumption. This is a result about
ordinary integers. We use three facts together. A bounded-degree
equation recurring often can be tested on every artificial iterate of
one short affine word. Products on such iterates force a rational
ratio between two coordinates. The prime valuations turn a persistent
product identity into a family of equations under changes of the clock.
We can choose a change that avoids *all* the forced ratios.

The idea of testing relations by returning to a common invariant space
was suggested by the comparison of one-prime images with a full
algebraic group in [XVI.B, §1][density]. The distinction between
traces and extension data in [IX, §1][extensions] suggested retaining
the individual valuations. The proof uses only elementary methods
and the Galois group of a cyclotomic field.

## 1. Result

Use one lap of any primitive positive odd Collatz cycle
$$
  2^{a_i} x_{i+1}=3x_i+1,\quad a_i\ge1,\quad i\in\mathbb Z/n,
  \quad M=\min_i x_i,\quad B=\sum_i a_i .
$$
Here $n$ is the least odd-map period, with no restriction on its parity.
All $x_i$ are odd units at three. Limits are uniform as $M\to\infty$.
Equivalently one can use $n\to\infty$: bounded minima give only
finitely many cycles, and bounded $n$ gives $B\le2n$ and finitely
many words, each with at most one fixed point.

**D1.** For any fixed $D$, at large enough $M$ there is no nonzero
$c\in\mathbb Z^{\mathbb Z/n}$ with $\sum |c_j|\le D$ such that
$$
                    \prod_j x_{i+j}^{c_j}=1
                      \qquad\text{for every }i .                \tag{1}
$$
In fact, fix any $m,D$ and *any* $m$ distinct shifts $h_j\bmod n$.
For a proportion $1-o(1)$ of the units $k\bmod n$, a proportion
$1-o(1)$ of dates $i$ have
$$
       \prod_{j=1}^m x_{i+kh_j}^{e_j}\ne1
       \quad \text{simultaneously for all }
             0<\sum |e_j|\le D,\qquad e_j\in\mathbb Z .           \tag{2}
$$
These are actual shifts within one cycle. The exceptional proportions
are uniform in the starting shifts. No assumption on spread, period
versus minimum, or abundance of low states is needed.

For a spectral consequence let $v_i=(v_p(x_i))_{p>3}$, with finitely
many nonzero coordinates. If $d\mid n$, $n/d$ and the number
$\omega(d)$ of distinct prime divisors of $d$ are both bounded,
then **every** character of order $d$ occurs in the sequence $v_i$
for sufficiently large $M$. In particular if $\omega(n)$ stays bounded
this detects all primitive frequencies. The rational dimension of the
span of the cyclic shifts of the **vector sequence** is then at least
$\varphi(n)$. This dimension differs from the rank of the matrix of
the $v_i$ themselves.

## 2. Bounded equations at many dates

Here is a local statement with no cycle hypothesis. Follow $m$
positive odd integer trajectories $y_j(t)$ for $0\le t<N$ and
write $a_j(t)$ for their gaps. Suppose
$\sum_{j,t<N-1}a_j(t)\le C N$ and every value exceeds $H$.
Fix $m,D,C$ and $\eta>0$. If a proportion at least $\eta$ of dates
have *some* relation
$$
          \prod_j y_j(t)^{e_j}=1,\qquad 0<\sum|e_j|\le D,
$$
then, for sufficiently large $N,H$, **some pair at one such date**
has ratio in a fixed finite set of positive rationals. This set
depends only on $m,D,C,\eta$. Equal coordinates are allowed here.

To prove this take the rational vector space of polynomials of total
degree at most $D$ in $m$ variables, of dimension $b$. Let $I_t(R)$
be the span of all integer polynomials in this space of maximum
coefficient at most $R$ in absolute value that vanish at $y(t)$.
For each fixed $R\ge1$ there are only finitely many possible
subspaces, say at most $q(R)$. At every indicated date the
corresponding binomial $X^{e^+}-X^{e^-}$ belongs to $I_t(1)$.

Choose a finite increasing list $R_0=1,R_1,\ldots,R_J$, with
$J>4b/\eta$. Here is the rule for a step from $R=R_l$.
Take an integer $K>8q(R)/\eta$. Choose an integer $A$ so large
that $KC/A<\eta/8$. Consider all coordinatewise affine maps $F$
produced by $1\le r\le K$ odd steps with each gap at most $A$.
The list is finite. Choose $R_{l+1}>R$ large enough that pulling
any of the integer polynomials of size at most $R$ back by any
of these maps, then clearing denominators, gives size at most
$R_{l+1}$. All choices precede the trajectories.

Since the ranks can grow at most $b$ times at each date, some step
has $I_t(R_l)=I_t(R_{l+1})$ at all but $\eta N/4$ dates.
Use the $K,A$ for this step. Delete those exceptions and starts
with a gap greater than $A$ in the next $K$ steps on any arm.
The latter cost at most $KCN/A$ by counting, using only available
steps. Among the remaining indicated dates two, $t<t+r$, have
the same $I(R_l)$ and $r\le K$. Otherwise each interval of $K$
dates contains at most $q(R_l)$ such dates, impossible for large $N$.

Write $I=I_t(R_l)=I_{t+r}(R_l)$. The intervening map has
$F^*I\subset I$: apply the choice of $R_{l+1}$ to generators from
the later date and use stabilization at the earlier date. Thus the
binomial at $t$ vanishes on $F^u(y(t))$ for **every** integer
$u\ge0$. There is no requirement that the actual gap word repeats.

In coordinate $j$ the map has slope $3^r/2^{b_j}$, $b_j$ its
total gap, and a nonzero rational fixed point $P_j$ (the translation
is positive). Take $H$ above every absolute fixed point from the
finite lists. Its artificial iterates are
$$
        P_j+(y_j(t)-P_j)3^{ru}2^{-b_j u}.
$$
Consequently the same binomial vanishes after substituting the
Laurent polynomials
$$
            L_j=P_j+(y_j(t)-P_j)Z W^{-b_j}
                        \quad\text{in }\mathbb Q(W)[Z].         \tag{3}
$$
Indeed distinct Laurent monomials $Z^aW^c$ give distinct positive
bases $3^{ra}2^c$ raised to $u$. The Vandermonde determinant
separates them. Each $L_j$ is linear of degree one in $Z$.
Equality of the two products with disjoint supports therefore
pairs some factor on one side with a proportional factor on the
other side. Both sides must have positive degree. Comparing
constant and linear terms gives
$$
              b_j=b_l,\qquad y_j(t)/y_l(t)=P_j/P_l.             \tag{4}
$$
This proves the finite-ratio assertion. In particular it gives
a uniform density estimate whenever the finitely many ratios
can be excluded, even if the forbidden relation varies by date.

## 3. Choosing the clock

Set $\gamma=\log_2 3$ and $\Delta=B-n\gamma$. We need
$$
            0<\Delta=\sum_i\log_2(1+1/(3x_i))\ll M^{-c}
                                                                  \tag{5}
$$
for some absolute $c>0$. For completeness the counting idea from
[PR 267, TritBoundary §3][simple] works on a lap too. In the full
shortcut cycle all states are distinct (a repeat forces a repeat
of the next odd state), and every iterate permutes them.
For starts in $[X,2X)$ take $k=\lfloor(\log_2 X)/2\rfloor$.
The first $k$ shortcut parities run bijectively on residues modulo
$2^k$, since toggling input bit $j$ toggles parity $j$ while
preserving its predecessors. By the binomial tail bound only
$O(X^{1-c_1})$ integers have more than $.55k$ odd departures.
The others have endpoint $O(X(3^{.55}/2)^k)$, since intermediate
states are at least $X/2^k$ and the product of corrections is
$\exp(O(k2^k/X))$. Count these endpoints by distinctness and
sum the resulting power saving over dyadic bands to obtain (5).

For every $i$ and every $0\le h<n$, on the circle modulo one,
$$
  \left\|\log_2(x_{i+h}/x_i)-h B/n\right\|\le\Delta.            \tag{6}
$$
Indeed the partial correction and $h\Delta/n$ are both in
$[0,\Delta]$. Take any fixed finite list of ratios $q\ne1$
of positive odd integers. Each $\log_2 q$ is irrational by unique
factorization. For a uniform unit $k\bmod n$ and any nonzero
difference of shifts $h$, the point $kh B/n\bmod1$ is uniform
on the reduced fractions of denominator
$d=n/\gcd(n,hB)$, including the singleton zero for $d=1$.
Reduction on units onto any divisor is surjective by CRT.

For any fixed irrational point the chance of being within $\Delta$
is $o(1)$ uniformly in $d\mid n$. For bounded $d$ the distance is
bounded below. Along $d\to\infty$ reduced residues equidistribute,
for instance by inclusion-exclusion with interval error
$O(2^{\omega(d)}/\varphi(d))=o(1)$. Apply this to the finite list
from §2 after omitting 1 and ratios that cannot occur between odd
integers. The case 1 is already excluded by distinctness. By (6)
a proportion $1-o(1)$ of units avoids every listed ratio for
**every date** on all pairs of the dilated shifts. The sum of gaps
on the $m$ arms is $mB\le2mn$. Now §2 at each fixed $\eta>0$
proves (2).

## 4. Why dilation preserves a global relation

Let $S$ denote the circular shift on sequences. A putative (1)
is precisely $c(S)v=0$, where $c(z)=\sum c_j z^j$.
Take the Fourier transform at the $n$th roots of unity. At each
root $\zeta$ where the vector transform is nonzero,
$c(\zeta)=0$. As $c$ has integer coefficients, $c(\zeta^k)=0$
for **every** unit $k\bmod n$. Hence $c(S^k)v=0$, giving (1)
at the dilated shifts for every such $k$. This contradicts (2).
This last step requires a whole lap of equations. A single exact
identity need not survive dilation.

If a character of order $d$ is absent, its entire Galois orbit
is absent since the $v_i$ have integer coordinates. Take
$$
        c(z)=\left(\sum_{j=0}^{n/d-1}z^{dj}\right)
                       \prod_{p\mid d,\ p\ {\rm prime}}(1-z^{d/p}).
$$
At $n$th roots the first factor restricts to orders dividing $d$,
and the other factors select exactly order $d$. The polynomial
is nonzero modulo $z^n-1$ and has coefficient sum in absolute
value at most $(n/d)2^{\omega(d)}$ after reduction. This contradicts
D1 under the claimed bounds. The dimension statement follows by
diagonalizing $S$ over the complex numbers and extending scalars.

A long primitive cycle could have large spectral support and no
short product identity. We have no argument forcing (1) on one.

[density]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XVI.B/paper.tex
[extensions]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/IX/paper.tex
[simple]: https://github.com/GettysburgResearch/collatz/blob/88472494c5b017a54eb5ae72f1de1162deead7ed/research/gln-collatz-20261229/geometry/TritBoundary.md
