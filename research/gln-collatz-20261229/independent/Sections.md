# Every unit trit section adds independent functions

**PROPOSED.** We use the stabilized series S of [Order](Order.md)
obtained from the 3-adic incoming limit H. At a fixed depth d,
prescribing the low d trits of the argument gives $2\cdot3^{d-1}$
unit sections. We prove that **all** of them are linearly independent
over algebraic functions, even modulo the span of the earlier ones.
This also implies that H is not differentiable on a residual
subset of the trit units. See [Ternary](Ternary.md) for a separate
Haar-measure result.

## 1. The sections

Use $z=1+t$ and $k=\overline{\mathbb F}_3$. In an algebraic closure
of $k((t))$ let A be the field of elements algebraic over $k(z)$.
Extend the substitution $\sigma:z\mapsto z^2$ to an automorphism.
Indeed $t\mapsto 2t+t^2$ is invertible as a formal change of
variable, and extension to an algebraic closure is possible. It
preserves A since $k(z)$ and $k(z^2)$ differ by a finite extension.

For $M=3^d$, $d\ge1$, decompose uniquely
$$
       S=\sum_{u=0}^{M-1} z^u C_{d,u}(z)^M,\qquad
       Y_{d,u}=z^{u/M} C_{d,u}(z),\qquad
                         C_{d,u}\in\mathbb F_3[[t]] .
$$
Use the unique M-th root of z. The basis property follows by
triangular change of basis from $1,t,\ldots,t^{M-1}$ over the
series in $t^M$. Equivalently, in the cyclic coefficient array
modulo $z^{3^{d+l}}-1$ select the entries with index $u\bmod M$.
These are precisely the entries of $C_{d,u}$ at depth l. Thus
$C_{d,u}=0$ on nonunits by [Order §2](Order.md).
Set $Y_{0,0}=S$.

Let $V_0$ be the A-linear span of 1 and $S^{3^i}$ for all
$i\ge0$. For each $d\ge1$ adjoin the unit $Y_{d,u}$ to the
previous span to obtain $V_d$.

**Claim.** At every $d\ge1$ the $Y_{d,u}$ with $3\nmid u$ are
linearly independent over A modulo $V_{d-1}$. In particular
$\dim_A V_d/V_{d-1}=2\cdot3^{d-1}$.
The same is true for the $C_{d,u}$ since the normalization factors
belong to A.

## 2. Action of doubling

Use the exact equation of Order,
$$
          \sigma S=S-zS^3+B,\qquad B\in A.
$$
Every section of B is algebraic. In fact the field $K=k(z,B)$
has degree M over $K^M$ by comparing degrees over $k(z^M)$.
The M powers of z form a basis by Laurent support in t after the
triangular change of basis. The decomposition in K must agree with
that in the Laurent series, including the unique M-th roots.
Consequently for $v=2u\bmod M$,
$$
 \sigma Y_{d,u}\equiv
 Y_{d,v}-\mathbf1_{v\equiv1\bmod3} z^{1/M}
                      Y_{d-1,(v-1)/3}\pmod{A}.                  \tag{1}
$$
Indeed in the section of $zS^3$ the required lower residue is
$(v-1)/3$. The carry $\lfloor2u/M\rfloor$ on the left disappears
under the normalization by $z^{u/M}$. Formula (1) also gives
$\sigma V_d\subseteq V_d$ for every d.

If the claim fails at level d, choose a nontrivial relation modulo
$V_{d-1}$ with the fewest nonzero coefficients and normalize one to
one. Put $q=2\cdot3^{d-1}$. The operator $\sigma^q$ preserves the
relation and fixes all its top-level vectors modulo $V_{d-1}$.
Subtracting therefore shows by minimality that all coefficients
are fixed by $\sigma^q$. They belong to k. Indeed if an element a
of A fixed by this power were transcendental over k, then
$k(z,a)$ would have finite degree over $k(a)$. The endomorphism
fixing a and sending z to $z^{2^q}$ would be onto by finite
dimensionality over $k(a)$. Its iterates contradict
$[k(z,a):k(z^{2^q},a)]=2^q$, which follows by comparing degrees
over $k(z^{2^q})$. Thus in searching for a relation it suffices
to take constant top coefficients $c_u\in k$.

At depth one, (1) reads
$\sigma Y_{1,1}\equiv Y_{1,2}$ and
$\sigma Y_{1,2}\equiv Y_{1,1}-z^{1/3}S$ modulo A.
For $W=c_1Y_{1,1}+c_2Y_{1,2}$ it follows that
$$
   (\sigma^2-1)W\equiv -c_1z^{1/3}S-c_2z^{2/3}\sigma S\pmod A.
$$
If W were in $V_0$ with highest present power $S^{3^i}$, the
left side would have highest power $S^{3^{i+2}}$, since
$\sigma^2 S$ is of degree nine in S with nonzero leading
coefficient in A. The right side has degree at most three.
Transcendence of S by Order (3) excludes this. If W belongs to
A the displayed equality forces $c_2=0$ and then $c_1=0$.
This proves the base case.

## 3. An algebraic equation with no solution

We will use the following elementary fact. Let $x=z^{1/M}$,
$D=2^q$ and let P be a nonconstant polynomial over k of degree
less than D. There is no $a\in A$ with
$$
                       \sigma^q a-a=P(x).                        \tag{2}
$$
Indeed put $K=k(x,a)$. It would be stable in the forward direction.
For every $l\ge1$,
$$
  (\sigma^q)^l a=a+P_l(x),\qquad P_l(x)=\sum_{j=0}^{l-1}P(x^{D^j}).
$$
The image field $K_l=(\sigma^q)^l K$ has index $D^l$ in K by
degree comparison over $k(x^{D^l})$. Also $K_l(x)=K$ by this
formula for a. Thus **every** $D^l$-th root of unity $\zeta$ gives
an automorphism fixing $K_l$ and sending x to $\zeta x$, since
$X^{D^l}-x^{D^l}$ is separable of the full degree. It sends a to
$a+P_l(x)-P_l(\zeta x)$. For a primitive root the polynomial
difference has degree $\deg(P)D^{l-1}$, since its highest exponent
is strictly between 0 and $D^l$. This is impossible. At any place
above infinity of $k(x)$, normalized by $v(x)=-1$, both a and
the new image have pole orders bounded by a constant independent
of l. To see this, take one fixed polynomial equation for a over
$k[x]$ and its transform replacing x by $\zeta x$. These have the
same degrees in x in each coefficient. For a sufficiently large
pole order the highest power of the putative root would dominate
all others in either equation. This proves (2).

## 4. Independence at all depths

Inductively take $d\ge2$ with the claim true at $d-1$. Suppose
$\sum c_uY_{d,u}\in V_{d-1}$ with constants as in §2.
Reduce this expression modulo $V_{d-2}$ and write its right side
as $\sum_b a_b Y_{d-1,b}$ over unit residues b modulo $M/3$.
Apply $\sigma^q-1$ to both sides. By (1) this gives, for each b,
$$
            \sigma^q a_b-a_b=
              -\sum_{j=0}^{q-1} c_{(3b+2^j)\bmod M} x^{2^j}.
                                                                    \tag{3}
$$
For the coefficient computation, at the step with j doublings
still to follow, a top residue u has become
$v=2^{q-j}u\bmod M$. When $v\equiv1\bmod3$, (1) emits
$-z^{1/M}Y_{d-1,(v-1)/3}$. After the remaining doublings this
becomes $-x^{2^j}Y_{d-1,b}$ modulo $V_{d-2}$, with
$b=(u-2^j)/3\bmod M/3$ if that is a unit. Nonunit terms vanish.
The lower residues return to themselves under q doublings, and
the induction hypothesis justifies comparison of coefficients.

Some $c_u$ is nonzero. For any fixed unit b the number $u-3b$ is
a unit modulo M, so occurs among $2^j$, $0\le j<q$. Thus the
right side of (3) is a nonconstant polynomial of degree below
$2^q$, contrary to (2). This proves the claim.

## 5. A regularity consequence and its limitation

On every unit ball the points at which H is differentiable form
a meager set. For a derivative to exist the residues
$$
             \frac{H(y+3^n)-H(y)}{3^n}\bmod3
$$
must eventually be constant in n. For each fixed starting level
the set of y satisfying these equalities thereafter is closed by
continuity. If such a set contained a ball, pass to a subball
of unit center $u\bmod 3^d$ disjoint from $-1$ and small enough
that the common residue is constant there. On that ball the arrays
$B_n$ for all sufficiently large n are constant up to their overall
sign. Their sum over the lifts of any fixed subcylinder is then
zero modulo three for all large n. The correction $n z^{-1}$ in
Order (2) has no mass in this ball. Thus every coefficient
projection of $C_{d,u}$ vanishes, contradicting §1. Taking the
countable union over starting levels proves the assertion.
The quotient $H(y)/y$ has the same conclusion on units by the
product rule.

This topological statement does not determine the Haar measure
of the remaining differentiability set. Nor does it give an
upper bound for the real incoming density at any specified point.
In particular, a finite number of nearly flat trit levels does
not suffice to infer differentiability.
