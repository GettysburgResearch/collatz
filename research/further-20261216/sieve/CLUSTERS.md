# Repeated prime factors in very small boxes

**PROPOSED, conditional on the rational-point form of truncated Vojta.**
The question here comes from [PowerFreeValuesBoxes][boxes] and
[PowerFreeValuesShortIntervals][short]. Those statements give prescribed
absolute errors beyond parameter-dependent thresholds. In the
[trajectory application](TRAJECTORIES.md) the event on which we
condition can itself have probability tending to zero. We need a
quantitative estimate for the large primes. The following argument uses
[VojtaConjecture][vojta] from the same source, with a fixed variety
and fixed boundary. I take that inequality as an external input.
I have not checked its proof or formalized the translation to standard
height language.

## 1. A local algebraic restriction

Let $F\in\mathbb Z[X_1,\ldots,X_d]$ be nonconstant and squarefree over
$\mathbb Q$, and put
$$
       R_2(a)=\prod_{p^2\mid a}p\quad(a\ne0).
$$
This radical records each repeated prime just once. Fix $\gamma>0$
and take an integer $J>6d/\gamma$. There is a constant $D$ depending
only on $F,J,\gamma$ such that the following holds for all sufficiently
large $X$. In **any** box in $[-X,X]^d$ of coordinate diameters at most
$X^{1/J}$, the integer points $v$ with
$$
                  F(v)=0\quad\text{or}\quad
                  R_2(F(v))\ge X^\gamma                              \tag{1}
$$
lie on some nonzero polynomial over $\mathbb Q$ of degree at most $D$.
The polynomial can depend on the box. In dimension one this bounds
the number of such points by a constant in every one of the intervals.

In particular, for $d$ independent integer variables ranging in
arithmetic progressions of $H$ terms each inside such a box, (1)
holds on $O(H^{d-1})$ of their $H^d$ tuples. Substitute each progression
into the polynomial and use the polynomial zero bound on a grid.
The substitution preserves nonvanishing for every nonzero spacing.

## 2. A height comparison for a tuple of nearby points

Here is the precise geometric input. On a smooth projective variety
$V/\mathbb Q$, with canonical divisor $K$, reduced simple normal
crossings divisor $D_0$ and big divisor $A$, use
$$
 h_K(P)+h_{D_0}(P)-N^{(1)}_{D_0,S}(P)
           \le \epsilon h_A(P)+O(1)                              \tag{2}
$$
for rational $P$ off a proper closed subset, for each fixed
$\epsilon>0$ and finite set of places $S$ containing infinity. At good
finite places the truncation caps a contact at $\log p$.
This is the degree-one case of the first clause of
$\mathtt{VojtaBothDegrees}$ in [the Lean statement][vojta].
The project and the checks are described on the [MIT verification
page][checks]. Use the usual height machine and characteristic-zero
log resolution. In particular we use resolution preserving an already
simple normal crossings open set, as in [Bierstone, da Silva, Milman and Vera Pacheco, Theorem 1.4][snc].

For $J$ points $v_1,\ldots,v_J$ use the $dJ$ coordinates
$$
                  v_1,\quad v_2-v_1,\quad\ldots,\quad v_J-v_1
$$
on affine space. Compactify in these coordinates by
$Y=(\mathbb P^1)^{dJ}$. This choice at infinity is important. Over the
affine chart take the product in the original $v_i$ of $J$ copies of
one embedded log resolution of $F=0$ by blowups in smooth centers.
Use a resolution isomorphic off $F=0$. This projective morphism over
the affine chart extends to a projective birational morphism
$\pi:V\to Y$ with $V$ smooth and with the reduced total boundary
$D_0$ simple normal crossings. For example embed the product over the
affine chart in a relative projective space, take the closure over
$Y$, then resolve the variety and the boundary away from the prescribed
open pair. The boundary includes the preimages of infinity and of the
zeros of all $F(v_i)$.

Let $A$ be the pullback of the sum of the coordinate infinity
divisors. It is big, and
$$
        K_V\sim-2A+E,
$$
where $E$ is the effective relative canonical divisor of $\pi$. Use
$\epsilon=1$ in (2). It follows outside a proper closed subset that
$$
        h_E(P)+h_{D_0}(P)-N^{(1)}_{D_0,S}(P)
                       \le 3h_A(P)+O(1).                           \tag{3}
$$
When no $F(v_i)$ vanishes there is a unique lift $P$. For integral
points in a common box as in §1,
$$
 h_A(P)\le d\left(1+\frac{J-1}{J}\right)\log X +O(1)
            \le 2d\log X+O(1).                                     \tag{4}
$$

### Finite places, including singular reduction

Enlarge $S$ by a fixed finite set of primes so that the affine product,
the divisor identities and the simple normal crossings description all
spread out over $\mathbb Z[S^{-1}]$ with model local heights.
At a prime outside $S$, the lift of the integral tuple stays in the
affine product by properness over the base. Write $a_i=v_p(F(v_i))$.
In factor $i$, let $d_i$ count the local contact order with the
reduced boundary and $e_i$ the local order of the relative Jacobian.
Then
$$
                  d_i+e_i\ge
                \mathbf 1_{a_i\ge1}+\mathbf 1_{a_i\ge2}.          \tag{5}
$$
Indeed the components of the total transform have multiplicities
$m_B\ge1$, so $a_i=\sum m_B n_B$ and $d_i=\sum n_B$ in terms of
their local orders. Every $m_B>1$ occurs on an exceptional divisor,
since $F$ was reduced. Its relative Jacobian has order at least one,
as follows from the canonical divisor formula for a blowup in a smooth
center of codimension at least two. Thus if $a_i\ge2$ and $d_i=1$,
then $e_i\ge1$. The product structure adds the orders in the different
factors, including when a single prime occurs in many factors.

The local contribution on the left of (3) is consequently at least
$\sum_i\mathbf1_{a_i\ge2}\log p$, since truncation subtracts at most
one unit at a prime. The effective divisors have local heights bounded
below at the finitely many remaining places. Omitting the repeated
primes in $S$ costs only a constant since $R_2$ counts each once.
Therefore
$$
     \sum_{i=1}^J\log R_2(F(v_i))
                    \le 3h_A(P)+O(1)\le 6d\log X+O(1).             \tag{6}
$$
In particular a tuple of $J$ points all satisfying the second clause
of (1) must be exceptional for large $X$.

## 3. From exceptional tuples to one polynomial per box

The image of the fixed exceptional locus under $\pi$ is proper and
closed by dimension and properness. Take a nonzero polynomial on the
affine chart vanishing there, substitute the original coordinates
$v_i$, and multiply by $\prod_i F(v_i)$ to cover zeros as well.
Call the resulting nonzero polynomial $G$. If $B$ is the set of bad
points in one box, we have $G=0$ on $B^J$, allowing equal entries.

Set $D=\deg G$. If no nonzero polynomial of degree $\le D$ vanished
on $B$, evaluation on $B$ would be injective on that polynomial space.
Fix the last $J-1$ entries in $B$ and apply this first to the polynomial
in the first entry. All its coefficients vanish on $B^{J-1}$. Repeat,
obtaining $G=0$ identically, a contradiction. This proves §1 without
requiring any bound on the degree of the Vojta exceptional set.

## 4. Elementary local probabilities

For each prime $p$ let $Z$ be Haar-uniform in $\mathbb Z_p^d$ and write
$r_F(p^a)=\Pr(p^a\mid F(Z))$. Uniformly in $p$ we use
$$
        r_F(p^2)\ll_F p^{-2},\qquad
        r_F(p^a)\ll_F p^{-a/e}\quad(e=\deg F,\ a\ge1).              \tag{7}
$$
For the second inequality make an integral unimodular change so the
last-variable leading coefficient $b$ is a nonzero integer independent
of the other entries. Choose a primitive last direction off the zero
set of the top form. After fixing the other entries and factoring over
$\overline{\mathbb Q}_p$, a point with order at least $a$ must be within
$p^{-(a-v_p(b))/e}$ of some root. The points near one root lie in one
ball of that radius. The union of the at most $e$ balls gives the bound,
including the fixed bad primes by enlarging the constant.

For the first inequality, outside finitely many primes the singular
zero set of $F\bmod p$ has $O_F(p^{d-2})$ points, and is empty in
dimension one. Indeed take a directional derivative coprime to $F$
over $\mathbb Q$. Make a linear change so that both last-variable
leading coefficients are nonzero constants. Their resultant in that
variable is a nonzero polynomial. A common zero projects to a zero of
the resultant, and each such fiber has bounded size. This argument
also works modulo all but finitely many primes. Each singular point
has at most $p^d$ lifts modulo $p^2$. Each of $O_F(p^{d-1})$ smooth
zeros has exactly $p^{d-1}$ such lifts by one linear equation. This
gives (7).

For example in any integer box inside $[-X,X]^d$ with all side
lengths at least $X^\alpha$, for fixed $0<\alpha<1$,
$$
 \Pr\big(F(v)=0\ \text{or some }p>P\text{ has }p^2\mid F(v)\big)
                      \ll_{F,\alpha} P^{-1}+X^{-\delta}          \tag{8}
$$
for some $\delta>0$. Up to $p\le X^{\alpha/4}$ count residues with
(7), since the input intervals contain many complete periods. For
larger primes apply §1 with $\gamma=\alpha/4$, cutting into cubes of
side $\lfloor X^\delta\rfloor$ for any sufficiently small $\delta$
and absorbing clipped ends. This only uses fixed dimensions and fixed
divisors. It gives no conclusion about the correlations of the
actual states along one prescribed infinite forward trajectory.

[boxes]: https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/further/statements/PowerFreeValuesBoxes.lean
[short]: https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/further/statements/PowerFreeValuesShortIntervals.lean
[vojta]: https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/statements/VojtaConjecture.lean
[checks]: https://math.mit.edu/~drew/alpoge-anon-claude/index.html
[snc]: https://arxiv.org/abs/1206.5316
