# Independence of a component series and its double in characteristic three

**Proposed written theorem.** This characteristic-three argument was
suggested by the digit projections in [Contact](Contact.md) and by
[PR 238, Algebraic](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/ALGEBRAIC.md).
The latter works in characteristic two with argument cubing. The
[all-dilations result](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/ALL_DILATIONS.md)
there is also in characteristic two. The switch of primes changes
which step can be read by Frobenius. In particular a height-zero
exception now really occurs on finite-error sequences. We give
the proof, including how to avoid this exception, below.

## 1. Statement and the odd part

Suppose $f_n\in\mathbb F_3$ for $n\ge0$, with $f_0=0$, satisfies
$$
                f_{2m}=a f_m,\qquad f_{2m+1}=b f_{3m+2}
$$
outside finitely many left indices, for $a,b\in\mathbb F_3^\times$.
Let $F=\sum f_n z^n$, $v(n)=f_{2n+1}$ and $k=\overline{\mathbb F}_3$.
Then
$$
\boxed{\quad v\text{ not eventually constant}\quad\Longrightarrow\quad
     F(z),F(z^{2^s})\text{ algebraically independent over } k(z)
                       \text{ for every }s\ge1.\quad}              \tag{1}
$$
We prove this first for $s=1$ and explain the general case at
the end. The condition holds for any nonconstant **exact**
invariant label on positive integers, by (2) below and the even
rule. It holds unconditionally for the signed hitting time in
[Contact §7](Contact.md), where $v(0)=1$ and $v(1)=-1$.

For $a=b=1$ and finite errors one cannot replace the hypothesis
by mere transcendence of F. Take the indicator of the ray
$3\cdot 2^j$, $j\ge0$. The odd rule fails only at 3, and
$F(z)-F(z^2)=z^3$. The series is transcendental by Contact §1
using two distinct values above the defect. No such example is
an exact nonconstant label.

Write $\sigma z=z^2$, $\rho_\zeta z=\zeta z$ for dyadic roots of
unity, fixing k. Let $P_r$ project Laurent series onto exponents
congruent to r modulo three. First the odd series
$G=\sum f_{2n+1}z^{2n+1}$ is transcendental. To prove this, put
$V=\sum v(n)z^n$. It satisfies, off a finite set,
$$
  v(4n)=ab v(3n),\qquad v(4n+2)=v(n),\qquad
                         v(2n+1)=b v(3n+2).                       \tag{2}
$$
For the middle identity apply the shortcut to $8n+5$, then
halve twice and use the odd rule at $2n+1$. Thus
$$
      V^3= ab\,\sigma^2 P_0 V+z^6(\sigma^2 V)^3
                          + b z^{-1}\sigma P_2 V + E
$$
with polynomial error E.

If V is algebraic, set $K=k(z,V,\sigma V)$ and
$K'=k(z,\sigma V,\sigma^2 V)$. As in Contact §2 these have
equal finite degree over $k(z)$ by even and odd Laurent
supports. Each is the direct sum of its cubes times
$1,z,z^2$, so is closed under trit projections. Projection after
doubling just changes the residue name. The displayed equation
gives $V^3\in K'$, hence $V\in K'$ by the same cube decomposition.
Consequently $K=K'$ and V is rational by Contact §2. In that
argument use $K_q=\sigma^j K$ for $q=2^j$, and apply the
bounded norm argument to a polynomial multiple of V.

Rationality gives an eventual period M since all coefficients
lie in a finite field. Take M least. The middle identity of
(2) excludes an even M, since $M/2$ would also be a period.
The first excludes $3\mid M$, by comparing n and $n+M/3$ and
using invertibility of four. On the resulting cyclic group
the coloring is invariant under $x\mapsto4x+2$ and transforms
by a fixed nonzero scalar under $x\mapsto4x/3$. The two
compositions have equal scalar and equal slope, with intercepts
differing by a unit $2/3$ up to sign. Thus the coloring is
constant, contrary to hypothesis. This proves transcendence
of V and of $G=z\sigma V$. Also $G=F-a\sigma F$ up to a
polynomial, so F is transcendental.

## 2. Height and the forced slope

Assume $F,\sigma F$ algebraically dependent. All
$\rho_\zeta\sigma^i F$ with $i\ge0$ are algebraic over $k(z,F)$.
For pure dilations iterate the relation. For rotations work
backwards from a dilation fixed by the given rotation. Every
term is transcendental, so the relation works in either direction.

Here are details justifying the use of relative Frobenius height.
Let $L=k((z))$, A the relative algebraic closure of $k(z)$ in L,
and B its full algebraic closure in an algebraic closure of L.
Then B and L are linearly disjoint over A. For the separable
part use a primitive element. Any monic factor over L of its
minimal polynomial has coefficients algebraic over A and hence
in A. For the purely inseparable part it suffices to adjoin
successive cube roots of z. Indeed every finite separable
extension of $k(z)$ has degree three over its cubes by the
tower law and z is not a cube, so this holds also in the
separable closure. The element z stays a noncube after adjoining
the separable part to L by separability. Thus the required degrees
are preserved also at this stage.

Let $M=A(\rho_\zeta\sigma^i F:i\ge0,\ \zeta\text{ dyadic})$.
Over B this has transcendence degree one. For a finite list of
elements of M transcendental over A, take a common finitely
generated subfield J of M over A containing the list and F.
In $BJ$ define the absolute height of x as the largest j
with $x\in (BJ)^{3^j}$. It is finite, since
$[BJ:(BJ)^{3^j}]=3^j$ and $[BJ:B(x)]$ is finite.
Heights increase by the same amount on passage to a larger
such field. Indeed if u is a noncube then $BJ=(BJ)^3(u)$,
so whenever u becomes a $3^r$-th power in a larger field,
all of BJ does, by iterating the decomposition r times.
Any two noncubes therefore acquire the same height.

Subtract the height of F to get $h(x)$, setting $h(A)=+\infty$.
We have $h(x^3)=h(x)+1$, and addition cannot decrease the
minimum height. Nonzero factors in A have no effect. Both
dilation and rotations preserve differences by extending the
substitutions to an algebraic closure, since L is algebraic over
$\sigma L$. Each rotation preserves h by its finite order on L.
Write $e=h(\sigma F)$. Then $h(\sigma x)=h(x)+e$. Projecting
F onto even exponents by $\rho_{-1}$ gives $a\sigma F$ plus
a polynomial, hence $e\ge0$.

In particular every generator of M has nonnegative h. In each
finite field J generated by a list of these generators including F,
F has absolute height zero over B. Otherwise every generator would
be a cube in BJ, impossible because $[BJ:(BJ)^3]=3$. It follows
by linear disjointness that, on M,
$$
           h(x)\ge j\quad\Longleftrightarrow\quad x\in M[j]
            := A M^{3^j}=\bigoplus_{r=0}^{3^j-1} z^r M^{3^j}.
                                                                    \tag{3}
$$
Indeed membership in $B J^{3^j}$ descends to $A J^{3^j}$ by
linear independence of an A-basis of B over L. The displayed
decomposition follows from the same decomposition of A, since
z is a separating variable there, and Laurent supports.
In particular each trit projection preserves $M[j]$ for $j\ge1$.

To show $e>0$, let d be arbitrary. For $0<u<3^d$ coprime to
three the sequence $f_{3^d n+u}$ is a nonzero **scalar multiple**
of some $f_{2^k n+w}$ outside a finite set. This means the scalar
is nonzero, with no assumption on the individual values.
Use the inverse construction of
[PR 238, Automatic §1](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/AUTOMATIC.md).
At each of d stages choose $1\le g\le6$ sending the current
positive unit c to $(2^g c-1)/3$ by $2^g c\equiv4\pmod9$.
This performs $g-1$ inverse doublings and one inverse odd step.
The same choices on the affine inputs give the stated form with
$0<w<2^k$, $k=\sum g$. Every intermediate index tends to
infinity with n.

For $H_u=\sum_n f_{3^d n+u}z^n$, this proves $\sigma^k H_u\in M$
by binary projection on F using the dyadic rotations. With K
a common integer at least every such k and at least one, we get
$$
       \sigma^K P_2 F=
       \sum_{u\equiv 2\bmod3}z^{2^K u}(\sigma^K H_u)^{3^d}
                      \in M[d].
$$
On the other hand the odd rule gives
$$
                       \sigma P_2 F=b z G^3+E'                    \tag{4}
$$
for a polynomial $E'$. Thus $(K-1)e+h(G)+1\ge d$ for every d.
The height of G is finite by §1, so $e>0$. Now $h(G)=0$
because the two summands $F,a\sigma F$ have different heights.
As $\sigma F\in M[e]$, its trit projection $\sigma P_2 F$
belongs to $M[e]$. By (4) this forces $e\le1$. Therefore
$$
                               e=1.                               \tag{5}
$$

## 3. A parameter commuting with the substitutions

There is a homomorphism $\Theta:M\to M[[t]]$ fixing A, reducing
to the identity and sending F to $F+t$. For clarity, the three
powers $1,F,F^2$ form a basis over $M[1]$ by the finite field
argument of §2 and $h(F)=0$. Thus z and F together give a
basis by monomials of individual degrees below three over $M^3$.
Iteration gives the analogous basis over $M^{3^j}$. Modulo
$t^{3^j}$ substitute $F+t$ in that basis, leaving the $3^j$-th
powers unchanged. This is multiplicative and compatible on
increasing j, and also proves uniqueness given the specified
image of F. The same uniqueness applies with either substitution
on coefficients and the corresponding reduction at t zero.

The change $\Theta x-x$ has order $3^{h(x)}$ when x is
transcendental, and uses only powers of $t^{3^{h(x)}}$.
For height zero this follows by differentiating the quadratic
basis expression in F. At height j use (3) and observe that
the first coefficients cannot cancel across distinct z residues.
Consequently
$$
 V_\zeta=\Theta(\rho_\zeta F)-\rho_\zeta F,\qquad
 U=\Theta(\sigma F)-\sigma F
$$
have orders one and three respectively, with $U\in t^3L[[t^3]]$.
For $\phi=\rho_\zeta$ or $\sigma$ and W the corresponding
change, uniqueness gives
$\Theta(\phi x)=(\phi\Theta x)\circ W$, with substitution in t.
Thus
$$
  V_{\eta\zeta}=(\rho_\eta V_\zeta)\circ V_\eta,\qquad
  (\sigma V_{\zeta^2})\circ U=(\rho_\zeta U)\circ V_\zeta.          \tag{6}
$$
All these series are algebraic over $M(t)$ by algebraicity of
the original elements over $A(F)$.

We include the scalar change of variable, following
[PR 238, Germ descent](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/GERM_DESCENT.md)
with the new primes. There exists $R\in tL[[t]]$ of order one
such that
$$
        V_\zeta\circ R=\rho_\zeta R,\qquad
                  U\circ R=(\sigma R)(t^3).                      \tag{7}
$$
Changing by H of order one replaces the two series by
$(\rho_\zeta H)^{-1}\circ V_\zeta\circ H$ and
$(\sigma H)^{-1}\circ U\circ H$, with compositional inverses.
This preserves (6). Write $v_\zeta,u$ for their leading
coefficients initially. The z-orders of $v_\zeta$ are zero by
torsion in the first equation. Their constant terms form a
character $\chi$ satisfying $\chi(\zeta)^2=\zeta^l\chi(\zeta)^3$
where $l=\operatorname{ord}_z u$, by the second equation.
Changing by $z^{-l}t$ gives units with $\chi=1$. Successively
at positive z-degree s the error $w_\zeta$ of $v_\zeta$ obeys
$w_{\eta\zeta}=\eta^s w_\zeta+w_\eta$ whenever all lower
errors are zero. Commuting the rotations shows
$w_\zeta=(\zeta^s-1)h_s$. Change by $(1+h_s z^s)t$
and take the z-adic product. Now $v_\zeta=1$ for all rotations,
so u is invariant under them all, hence constant. A final
constant rescaling makes $u=1$.

Induct on $d\ge2$. Write the first remaining possible errors as
$v_\zeta t^d$ and $u t^{3d}$, reusing the coefficient letters.
By (6)
$$
  v_{\eta\zeta}=\rho_\eta v_\zeta+v_\eta,\qquad
  \sigma v_{\zeta^2}-v_\zeta^3=\rho_\zeta u-u.
$$
The constant terms of $v_\zeta$ vanish by dyadic torsion.
As before $[z^s]v_\zeta=(\zeta^s-1)h_s$ for $s\ne0$.
Then $h_{s/2}-h_{s/3}^3=[z^s]u$, using zero at nonintegral
indices. Only finitely many negative $h_s$ are nonzero.
Indeed computing $h_a$ for $a<0$ via indices
$2a(2/3)^j$ stops when the next index is nonintegral. If a
coefficient of u at one of those indices is nonzero, the
index belongs to a fixed finite list and is divisible by
$2^{j+1}$, bounding j and then a. Choose
$h_0-h_0^3=[z^0]u$ in k. Now $h=\sum h_s z^s\in L$ and
changing by $t+h t^d$ removes both errors. The t-adic
composite yields (7).

## 4. The negative tree

Let $\Phi x=(\Theta x)\circ R$. In particular
$\Phi F=F+R$, $\Phi(\rho_\zeta F)=\rho_\zeta(F+R)$ and
$\Phi(\sigma F)=\sigma F+(\sigma R)(t^3)$.
On $M[1]$ trit projection commutes with $\Phi$ by (3), since
$\Phi$ fixes z and cubing retains just one trit class.
Thus (4) can be transformed by $\Phi$ because
$\sigma P_2 F=P_1\sigma F$ and $\sigma F\in M[1]$.
After subtracting the initial equations for the even and odd parts,
$$
     P_{\rm even}R=a(\sigma R)(t^3),\qquad
     (\sigma P_2 R)(t^3)=b z (P_{\rm odd}R)^3.                     \tag{8}
$$
For each integer x put $r_x=[z^x]R\in t k[[t]]$. We obtain
$$
       r_{2x}(t)=a r_x(t^3),\qquad
       r_{3x+2}(t^3)=b r_{2x+1}(t)^3.                            \tag{9}
$$
A nonzero coefficient follows the shortcut on signed integers.
Its positive t-order is divided by three on every even step,
and unchanged on every odd step. Eventually all steps are odd,
which forces arrival at $-1$ since $T(x)+1=3(x+1)/2$ on odd x.
Also $r_0=0$. Conversely all coefficients on the first-visit
tree of $-1$ are determined by $r_{-1}$. Choose $\gamma^2=b$
in k. The odd rule at $-1$ gives $r_{-1}=\gamma\psi$
with $0\ne\psi\in t\mathbb F_3[[t]]$.

Let $p_j(W)$ enumerate by $W^n$ those positive n for which
$-n$ first hits $-1$ after exactly j even steps, with arbitrary
odd steps. This is a polynomial of degree $2^j$ since in
reverse on the absolute value the two maps are doubling and
$u\mapsto(2u+1)/3$, the latter never increasing u. Then
$$
     R=\gamma R_*\circ\psi,\qquad
         R_*=\sum_{j\ge0} a^j p_j(z^{-1}) t^{3^j}.                \tag{10}
$$
Indeed a reverse odd step fixes $\gamma$ times any series
over $\mathbb F_3$, and a reverse even step multiplies by a
and substitutes $t^3$.

## 5. A short independence test specific to characteristic three

By algebraicity of $V_{-1}$ and (7), R and $\rho_{-1}R$
are algebraically dependent over M. Remove the nonzero common
composition and scalar in (10). This gives a dependence of
$R_*,\rho_{-1}R_*$ over $k(z)$, since their coefficients are
in that field and one can take coordinates of the finitely many
coefficients of a relation on a basis of their span.

These two series are additive. Thus a dependence gives a nonzero
relation that is a linear combination of single-variable powers
of three. Indeed choose a relation Q of least total degree D.
Its constant term vanishes. In $Q(X+Y)-Q(X)-Q(Y)$ the total
degrees in the two tuples separately are below D. Substitution
of the pair of series at independent parameters t and u gives
zero by additivity. The monomials of degree below D evaluated at
one parameter are linearly independent by minimality. Their
products in independent parameters are independent by reading
coefficients in turn. Hence the difference is identically zero.
An additive polynomial splits in its arguments and has only
powers of three, by the base-three binomial expansion.

Write $W=z^{-1}$. Splitting into even and odd exponents of W
and clearing denominators, a linearized relation would give
$$
       \sum_{i=0}^D a^{j-i}\big(
       A_i(W)p_{j-i,\rm even}(W)^{3^i}
       + B_i(W)p_{j-i,\rm odd}(W)^{3^i}\big)=0                   \tag{11}
$$
for all $j>D$, with polynomials $A_i,B_i$ and
$(A_D,B_D)\ne(0,0)$. Here $p_{l,\rm even},p_{l,\rm odd}$
are the two parity parts of $p_l$. The all-even term always
has largest degree $2^l$ for $l>0$.

The largest possible odd term has degree at most
$(2^{l+1}+1)/3$, with equality for even $l\ge2$, by a final
reverse odd step after l doublings. If l is odd, there must
already have been an earlier reverse odd step. The first reverse
odd step requires at least two doublings to avoid the loop at one
and to be legal. Thus the current value divided by two to the
number of doublings so far is then at most $3/4$ and cannot
increase subsequently. Just before the final odd step this
bounds the input by $3\cdot 2^l/4$. The odd degree for l odd
is consequently at most $2^l/2+1/3$, also allowing no terms.

Normalize the degrees in (11) by $3^D2^{j-D}$ as j grows.
Coefficient polynomials change these ratios by $o(1)$.
Only $A_D$ can reach ratio one, so it vanishes.
For $j-D$ odd, the last odd term has ratio at most $1/2+o(1)$.
Only $A_{D-1}$ can now reach $2/3$ if $D\ge1$, so it vanishes
as well. For $j-D$ even, $B_D$ reaches $2/3$ and all remaining
terms have ratio at most $4/9+o(1)$. Hence $B_D=0$, the desired
contradiction. This proves (1) for $s=1$.

Finally a dependence of F and $\sigma^s F$ would make every
dyadic rotation of F algebraic over $k(z,F)$, by working
backwards from a sufficiently late multiple of s as in §2.
The even rule then makes $\sigma F$ algebraic over $k(z,F)$.
This is impossible. The same proof permits individual dyadic
rotations on the two arguments. Indeed iterate a relation between
F and $\rho_\zeta\sigma^s F$ by iterating this substitution,
which eventually has a large power of two in its argument.
Thus every dyadic rotation fixes that late iterate, and the
backwards argument still applies.

**Boundary.** Any algebraic equation between distinct dyadic
dilations of the eventual-arrival label over $\mathbb F_3(z)$
would now suffice for Collatz. No such equation is supplied.
The unconditional signed example and the finite-error tolerance
indicate the difficulty of obtaining one by local methods alone.

[Finite replay](pair_check.py) checks (2), (4) on the initial
signed sequence, the tree degree inequalities through 24 even
steps, and polynomial contacts of the signed example. At
precision 2,048 the highest order with total degree at most 21 in
$z,F(z),F(z^2)$ is 2,026 on 2,024 monomials. The replay is a
finite check, with no uniform contact estimate for pairs inferred.
