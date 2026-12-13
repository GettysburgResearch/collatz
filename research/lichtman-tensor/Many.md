# Short binary rotations lift any fixed number of terms

**PROPOSED written theorem.** This extends
[Three](../lichtman-traces/Three.md) from three terms to every fixed
arity, retaining the order of the totient estimate. It does not use
a bound on the exponents of the rotating terms. Two points are useful
for arity larger than three.

* A degree count in the entire polynomial solution space controls
  the minors after removing a common factor. It applies at every
  possible rank.
* Keep the varying powers of two as extra coordinates that stay
  fixed when the roots of unity are squared. A periodic variety
  in this larger space splits off a torus. A one-parameter subgroup
  of this torus handles all the rotations together.

The constants obtained here are enormous even for small arity.
For numerical choices at arity three see [Three](../lichtman-traces/Three.md).

## 1. The arithmetic statement

Use binary logarithms. For each integer $a\ge2$ there are fixed
positive integers $C,P$, with P even, for which the following holds.
For integer $M\ge2$ put
$$
 d=\text{least odd integer at least } C\log(3M),\qquad B=2^d.
$$
Take any nonzero signed integers $z_i$, $1\le i\le a$,
$|z_i|<2^L$. Let I consist of the $1\le m\le M$ prime to P
for which
$$
           \sum_{i=1}^a z_i\,2^{p_{i,m}}\equiv0
                     \pmod{B^m-1}                                 \tag{1}
$$
for some independent integers $p_{i,m}\ge0$. Then either
$$
             \sum_{i=1}^a z_i\,2^{h_i}=0
                        \quad\text{for some integers }h_i\ge0,      \tag{2}
$$
or
$$
                    \sum_{m\in I}\varphi(m)\ll_a 1+L/d.             \tag{3}
$$
In particular, modulo rotations at a positive fraction by totient
weight of these degrees, a spurious relation needs
$L\gg_a M^2\log M$ as $M\to\infty$. The available weight is
$\gg_a M^2$ by the elementary totient count in
[Anchor §5](../lichtman-traces/Anchor.md).
The conclusion (2) allows vanishing subsums.

We first prove the geometric input with constants depending only
on the number of coordinates. We then choose $C,P$ and prove
the lifting theorem.

## 2. Counting components with a single high-degree variable

Work in a complex algebraic torus with N coordinates,
one of them t. Suppose a closed set is defined there by polynomial
equations of degree at most $Aq$ in t and total degree at most A
in the other coordinates, where $A,q$ are positive integers.
Call a component vertical if t is constant on it. The numbers
of irreducible components satisfy
$$
 \begin{aligned}
   \#\text{nonvertical}&\le(1+A)^{N-1},\\
   \#\text{vertical}&\le2A(1+2A)^{N-1}q.                            \tag{4}
 \end{aligned}
$$
We use [the affine Bézout inequality, Theorem 5](https://terrytao.wordpress.com/2011/03/23/bezouts-inequality/)
in the following form. In b variables there are at most $D^b$
isolated common zeros of any finite list of polynomials of degrees
at most D. Counting in the torus uses the same bound, since the
torus is open in affine space. If there are fewer than b equations
one may pad the list with repeats or use the dimension bound.
The case $b=0$ has the bound one.

Here are details of the slicing used for (4). On a nonvertical
component of dimension e, extend t to a transcendence basis
with $e-1$ of the other coordinates. On a vertical component
choose e of the other coordinates as a transcendence basis.
In each case the projection onto these coordinates is dominant
and generically finite. A generic choice of their values therefore
leaves at least one isolated point on that component, avoiding all
other components. Indeed the function field extension is finite,
so after inverting a nonzero polynomial on the base the coordinate
ring is integral and finite over the localized polynomial ring.
The restricted map is onto with finite fibers. The intersections
with other components have smaller dimension and cannot dominate.
There are only finitely many components so the generic values can
be chosen simultaneously for every component using the same subset.

For a nonvertical component, fixing t and a subset J of the other
coordinates leaves at most $A^{N-1-|J|}$ isolated points.
Sum this bound over J. For vertical components fix only J among
the other coordinates. In the remaining $b=N-|J|$ variables
replace every variable except t by its q-th power. Each isolated
point gives $q^{b-1}$ isolated points because all coordinates
are nonzero and the power map is locally invertible there.
The new equations have total degrees at most $2Aq$. The bound
before substitution is thus $(2A)^b q$. Summing over J proves (4).

## 3. Periodic varieties with fixed extra coordinates

Take the first group of coordinates $x=(t,u_1,\ldots,u_{a-1})$
and the remaining group $y=(y_1,\ldots,y_{a-1})$, so $N=2a-1$.
Let $S(x,y)=(x^2,y)$, with coordinatewise powers. Suppose a
finite set E of points, with distinct t coordinates, is permuted by
S. Assume for each point that the order of x divides an integer
prime to P below. Suppose E lies on a closed set $Z_0$ defined
by equations of t degree at most q and total degree at most two
in the other coordinates. There are constants $K,P$ depending
only on a such that if
$$
                           |E|>Kq,                                \tag{5}
$$
then $Z_0$ contains a product $T\times Y$ passing through a
point $(x_*,y_*)$ of E, where T is a connected subtorus of the
first group on which t is nonconstant.

For explicit choices set $A_0=2$ and successively use
$$
 J_i=(1+A_i)^{N-1},\qquad
 A_{i+1}=2^{J_i} A_i\quad(0\le i<N),
 \qquad
 K=2A_N(1+2A_N)^{N-1},\quad
 P=2\prod_{l=1}^{J_{N-1}}(2^l-1).
$$
Form
$$
                     Z_{i+1}=\bigcap_{j=0}^{J_i} S^{-j} Z_i .
$$
Each contains E. By composition, the degree bounds in (4)
apply to $Z_i$ with $A=A_i$. By (4) and (5), some nonvertical
component of $Z_i$ meets E, since each vertical component
accounts for at most one selected point. Let $b_i$ be the
largest dimension of such a nonvertical component meeting E.
Then $N\ge b_0\ge\cdots\ge b_N\ge1$.

Choose $i<N$ with $b_i=b_{i+1}$. Take an irreducible component
X attaining $b_{i+1}$. For $0\le j\le J_i$, $S^jX$ is a
closed irreducible subset of $Z_i$ of that same dimension.
Here the power maps are finite. Its t coordinate is nonconstant,
and it meets E. Hence $S^j X$ is an irreducible component of
$Z_i$ by maximality of $b_i$. Two of these $J_i+1$ images agree
by (4). Thus some nonvertical irreducible component V of $Z_i$
meets E and satisfies $S^lV=V$ for $1\le l\le J_i$.

Let Y be the Zariski closure of the y projection of V. We show
$V=T\times Y$ for a connected subtorus T. Initially allow the
whole first torus as T. If V is a proper subset of $T\times Y$,
choose a Laurent polynomial vanishing on V but not identically
on $T\times Y$. In torus coordinates on T write it as
$$
                       \sum_b f_b(y)x^b .
$$
The exponents b are distinct and all retained coefficients
are nonzero as functions on Y. On a dense open subset of V all
these coefficients are nonzero. At each such point, at least
two distinct monomials $x^b$ tie in largest absolute value.
Otherwise applying $S^{lj}$ and letting $j\to\infty$ would
leave one term dominating all others, since y stays fixed.

On a small smooth complex patch of that open subset one of the
finitely many closed sets $|x^{b-b'}|=1$ therefore has interior.
The holomorphic function $x^{b-b'}$ is constant on an open
subpatch by the open mapping theorem. This gives an identity on
the irreducible variety V, since proper algebraic subsets have
smaller dimension. Divide the exponent vector by the gcd of
its entries. By irreducibility the resulting primitive character
is still constant, say $\xi$, on V.
Stability gives $\xi^{2^l-1}=1$. At a point in $V\cap E$ the
order is prime to P, giving $\xi=1$. Thus T can be replaced by
the kernel of this primitive character. It is a connected
subtorus by a unimodular change of coordinates, and S acts
the same way in the new coordinates. The selected point retains
order prime to P. Repeat until the dimension cannot decrease
further. This proves the product assertion, and t remains
nonconstant since V is nonvertical.

In particular the first torus contains a one-parameter subgroup
$$
                t=s^w,\qquad u_i=s^{w_i},\qquad
                w>0,\quad w_i\in\mathbb Z,                          \tag{6}
$$
inside T. In torus coordinates some coordinate has nonzero
exponent in the character t. Vary that coordinate alone,
inverting if necessary. All unused coordinates can stay at one.
Every point in (6) may be used with the **same** $y_*$.

## 4. Many short polynomial vectors

Choose P as in §3 and $\tau>0$ small enough in terms of $K,a$,
say
$$
                  \tau=\frac1{1000(a+1)(K+1)} .
$$
Take integers $A\ge10/\tau$ and
$C\ge100(a+1)^2(A+1)/\tau$ for the rest of the proof.
Normalize $p_{a,m}=0$ in (1) by subtracting the last exponent
and reducing modulo dm. As in [Short §1](../lichtman-traces/Short.md),
partition each $p_{i,m}\bmod d$ into bins of width
$1+\lfloor\log(3M)\rfloor$. There are boundedly many classes,
with bounds depending only on a. Work in a nonempty class.
With bin starts $b_i$ and $b_a=0$, write
$$
 p_{i,m}=b_i+c_{i,m}+d j_{i,m},\qquad
 V_i=2^{b_i}z_i,\qquad
 U_{i,m}(t)=2^{c_{i,m}}t^{j_{i,m}} .
$$
Here $1\le2^{c_{i,m}}\le3M$, $U_{a,m}=1$. Write D for the
totient sum in this class, the number of distinct associated
primitive roots. We prove (2) if
$$
                   D\ge10/\tau,\qquad L\le\tau dD/4.               \tag{7}
$$
Otherwise the class contributes $O_a(1+L/d)$, as required.

Put $n=\lfloor(1-\tau)D\rfloor$, $H=(3M)^A$. Seek vectors W
of $a$ integer polynomials of degrees below n and coefficient
magnitudes at most H satisfying
$$
        W_i\equiv U_{i,m} W_a\pmod{\Phi_m}\quad
           (1\le i<a,\ m\text{ in this class}).                   \tag{8}
$$
The short solution argument of [Short §§2–3](../lichtman-traces/Short.md)
gives such a family whose rational linear span has dimension
$$
              k\ge an-(a-1)(1+5/A)D>.9D.                          \tag{9}
$$
Indeed sum the equations at the primitive roots, weighted by
successive powers up to $\varphi(m)-1$. These are equivalent
by Vandermonde and give $(a-1)D$ rows with integer entries
bounded by $3M^2$ and at most $2n$ terms. Each row takes at most
$(H+1)^{1+5/A}$ values on the box $[0,H]^{an}$ since $n\le M^2$.
Subtract a fixed point of a largest common fiber. A k-dimensional
space projects injectively to k coordinate positions. The
differences at those positions have at most $H+1$ possibilities
each, proving (9).

By (1) and (8), the integer $V\cdot W(B)$ is divisible by all
$\Phi_m(B)$ in this class. Their lcm is at least
$(B-1)^D/M^D>B^{(1-2/C)D}$ as in Short §3. On the other hand
$$
 |V\cdot W(B)|\le anH B^{n+\tau D/4}
           <B^{(1-\tau/2)D}.
$$
The last inequality uses $n\le M^2$, $H=(3M)^A$ and the choices
of $C,D$. Thus all the original short vectors satisfy
$$
                             V\cdot W(B)=0.                        \tag{10}
$$
All their minors of any size through a have coefficient
magnitudes at most $a!n^aH^a<B$. Hence a minor vanishing at B
is the zero polynomial by successive reduction modulo B.
The rank R over $\mathbb Q(t)$ equals the rank of the original
family at B, in particular $1\le R\le a-1$.

At every associated primitive root t, (8) puts all vector
values in a single line. Call the root used if some vector
value is nonzero. Evaluation on the D roots is injective on
this space, after extending scalars to $\mathbb C$, since
$n<D$. Consequently at least $k>.9D$ roots are used, in whole
primitive sets by irreducibility of $\Phi_m$.

## 5. Removing a large common factor from the minors

In the k-dimensional rational span of the short vectors, take
an echelon basis with distinct leading positions, ordering
monomials first by degree and then by component. For each
component i that occurs as a leading component choose a basis
row of minimum such degree $d_i$. These chosen rows are
independent over $\mathbb Q(t)$. After clearing denominators
in a purported dependence, the leading positions of the
nonzero polynomial multiples still have distinct components,
so the largest cannot cancel. If b components occur, then
$$
                    k\le\sum_i(n-d_i),\qquad b\le R.
$$
Complete the b rows to R independent rows from the span.
The sum of their degrees is at most $Rn-k$.

Take the vector of all R-rowed minors of these R rows, indexed
by choices of R columns. At each of the D roots the matrix has
rank at most one by (8). Thus every minor vanishes to order at
least $R-1$ there. In expanding in powers about that root,
any term using the constant values from two rows vanishes.
Divide the minors by their polynomial gcd. The resulting
nonzero vector Q of alternating coordinates has maximum degree
bounded by
$$
 \begin{aligned}
  Rn-k-(R-1)D
    &\le(a-R)(D-n)+5(a-1)D/A\\
    &\le 3a\tau D .
 \end{aligned}                                                     \tag{11}
$$
This is the only degree estimate needed on a defining equation
for the space.

For every original short W the polynomial identity
$W\wedge Q=0$ holds, by construction over $\mathbb Q(t)$.
These are the equations obtained by adding W as one more row
in a determinant and expanding in that row after division by
the common factor. At each used primitive root some W is a
nonzero multiple of $U_m$, so $U_m(t)\wedge Q(t)=0$.
At B the space
$$
                      \{u:u\wedge Q(B)=0\}
$$
is exactly the span of the evaluated original family over
$\mathbb C$. Indeed the latter has rank R, and $Q(B)\ne0$
by the gcd removal. A nonzero coordinate of Q gives an
R-element column set that determines all other coordinates
of u by the wedge equations. This avoids assuming that the
echelon basis, which may have large coefficients, keeps rank
at B.

## 6. Returning to a joint dyadic equality

Use as the set E in §3 the points with coordinates
$$
      t,\qquad u_i=t^{j_{i,m}},\qquad y_i=2^{c_{i,m}}
                       \quad(1\le i<a)
$$
over all used primitive roots. Their first-group orders equal m.
Squaring these first coordinates permutes E. The defining
equations of $Z_0$ are
$$
             (y_1u_1,\ldots,y_{a-1}u_{a-1},1)\wedge Q(t)=0.
$$
They hold on E. Take $q=\lceil3a\tau D\rceil$. By (7), (9)
and the choice of $\tau$, we have $Kq<.9D$. Thus §3 gives a
product in $Z_0$ containing a selected point. Hold the extra
coordinates fixed at its $y_*$, powers of two.

Evaluate (6) at $s=B^{1/w}>0$. At $t=B$ the resulting vector
belongs to the span from §5 and is therefore orthogonal to V
by (10). With $w_a=0$, $y_{*,a}=1$, this is
$$
                   \sum_i z_i\,2^{b_i} y_{*,i}
                               (2^{1/w})^{d w_i}=0.                \tag{12}
$$
The powers $1,2^{1/w},\ldots,2^{(w-1)/w}$ are independent over
the rationals by Eisenstein for $X^w-2$. Divide each $d w_i$
by w with remainder between zero and $w-1$, also for negative
$w_i$. In (12) the coefficient sum at each remainder is zero.
Adding those rational equalities gives
$$
                    \sum_i z_i\,2^{b_i} y_{*,i}
                                  2^{\lfloor d w_i/w\rfloor}=0.
$$
All exponents are integral and a common shift makes them
nonnegative. This is (2) for the **entire** original list.
The proof does not require a single remainder class or
coprimality of d and w.

## 7. Scope

The [two-date application](../lichtman-traces/Contacts.md)
uses the three-term case with a pair of positive odd summands.
The lifting estimate here permits any fixed number of signed
summands, independently rotated. The resulting shifts are
existential. In particular, in an application with several
prescribed time gaps this theorem alone does not say that
the shifts respect those gaps, force a smaller ordinary
state, or exclude any positive Collatz cycle.
