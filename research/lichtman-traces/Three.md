# Lifting a three-term relation with two free rotations

**PROPOSED written theorem.** This is the arithmetic input to
[the height-independent estimate for two ordinary dates](Contacts.md).
The argument uses a small-polynomial construction as in [Short](Short.md).
In the three-coordinate problem the space of solutions can lie in
a plane. To treat that case we pass to a curve on the two-dimensional
torus and use a second comparison under squaring.

## 1. Statement

Write all logarithms in base two. Fix
$$
  P=2\prod_{j=1}^6(2^j-1),\qquad M\ge2,\qquad
  d=\text{least odd integer at least }10^4\log(3M),\qquad B=2^d.
$$
Let $a_1,a_2,a_3$ be nonzero signed integers with $|a_i|<2^L$.
Let I consist of the indices $1\le m\le M$ prime to P at which
there is a solution
$$
          \sum_{i=1}^3 a_i 2^{p_{i,m}}\equiv0\pmod{B^m-1},       \tag{1}
$$
with arbitrary nonnegative exponents, varying independently with m.
Then either
$$
               \sum_{i=1}^3 a_i 2^{h_i}=0
                       \quad\text{for some integers }h_i,        \tag{2}
$$
or
$$
                    \sum_{m\in I}\varphi(m)\ll 1+L/d .            \tag{3}
$$
All constants are absolute. The exclusion of finitely many prime
divisors in m leaves $\gg M^2$ available totient weight. Indeed a
positive proportion are prime to P by periodicity, and the argument
in [Anchor §5](Anchor.md) applies. Negative exponents in (2) can
be removed by a common shift. The constants in this proof are large.

## 2. A family of short polynomial triples

By removing a common power of two in (1) and reducing exponents
modulo dm we may assume $p_{3,m}=0$.
Partition the residues modulo d of the other two exponents into
bins of width $1+\lfloor\log(3M)\rfloor$ as in [Short §1](Short.md).
There are at most $10002^2$ pairs of bins. Work on one nonempty
class J. With the left ends $b_i$ of the bins, $b_3=0$, write
$$
 V_i=2^{b_i}a_i,\quad p_{i,m}=b_i+c_{i,m}+d j_{i,m},
 \quad 1\le2^{c_{i,m}}\le3M,\quad
 U_{i,m}(t)=2^{c_{i,m}}t^{j_{i,m}},\qquad U_{3,m}=1 .
$$
All c and j are nonnegative integers. Thus the vector V is
orthogonal to $U_m(B)$ modulo $B^m-1$.

Let E be the union of the primitive m-th roots of unity for $m\in J$,
and put $D=|E|\le M^2$. We will prove (2) under
$$
             D\ge10^{12},\qquad L\le\epsilon dD,\qquad
                                  \epsilon=10^{-12}.             \tag{4}
$$
Failure of (4) in every class proves (3).

Take $n=\lfloor .99D\rfloor$, $H=(3M)^{1000}$. For triples W of
integer polynomials of degrees below n require
$$
              W_i(t)\equiv U_{i,m}(t)W_3(t)
                          \pmod{\Phi_m(t)}\quad(i=1,2,\ m\in J). \tag{5}
$$
The construction of [Short §2](Short.md) gives a family of
solutions with coefficients bounded in magnitude by H, whose
rational span has dimension
$$
                 k\ge3n-2(1+5/1000)D>.95D.                      \tag{6}
$$
For clarity, there are $2D$ rows with coefficients bounded by
$3M^2$ obtained by summing over primitive roots after multiplication
by a power. Each uses at most $2n$ entries. Subtract a fixed member
of a largest common fiber on the box $[0,H]^{3n}$ as before.

For each such W, $V\cdot W(B)$ is divisible by every $\Phi_m(B)$,
by (1) and (5). The lcm is at least $(B-1)^D/M^D>B^{.999D}$
by [Short §3](Short.md). The absolute value of the dot product is at
most $6H B^{n-1} B^{1+\epsilon D}$, strictly smaller. Therefore
$$
                            V\cdot W(B)=0.                        \tag{7}
$$
Any determinant of three such triples vanishes at B and has
coefficient bound $6n^2 H^3<B$, so is identically zero. The
rank of the W over $\mathbb Q(t)$ is one or two.

Call a root in E used if some W has nonzero value there. On each
such root the entire set of values is contained in the line spanned
by $U_m$. Evaluation on all D roots is injective on triples of
degree below n, so (6) gives more than $.95D$ used roots. Here
one can extend scalars to the complex numbers without changing
the dimension. Used roots come in whole primitive sets by
irreducibility.

## 3. The line case

If the rank is one, write W as polynomial multiples of a primitive
triple F over the rationals. All its components are nonzero
polynomials by the used roots. Its maximum degree r satisfies
$r\le n-k<.04D$ by counting possible multiples. The ratios
$F_i/F_3$, $i=1,2$, agree with $2^{c_{i,m}}t^{j_{i,m}}$ at all
used roots. In particular no denominator vanishes there. The
reduction modulo two in [Short §4](Short.md) leaves at least
$.95D-2r>4r$ roots for each ratio at which $c_{i,m}$ takes one
common value. These are whole primitive sets with odd m.
Squaring and comparing as there proves
$F_i/F_3=2^{v_i}t^{w_i}$ for integers $v_i,w_i$. As $W_3(B)$
is nonzero for any nonzero W by the coefficient bound, (7)
now gives (2).

## 4. Recovering a plane of very small degree

Suppose the rank is two. We need its equation to have degree
far smaller than n. For this purpose form a second family, imposing
**only** the integer equation (7). Use
$$
     n_0=\lceil100\epsilon D\rceil,\qquad H_0=\lfloor B^{.6}\rfloor .
$$
For triples with coefficients from $[0,H_0]$ and degrees below
$n_0$, the integer $V\cdot W(B)$ takes at most
$B^{n_0+\epsilon D+2}$ values by summing a geometric series.
Taking differences on a largest fiber gives a family of dimension
at least
$$
           3n_0-(n_0+\epsilon D+2)/.6 > n_0 .
$$
Thus at least two of these triples are independent over
$\mathbb Q(t)$, since polynomial multiples of any one primitive
triple have dimension at most $n_0$ at that length. Each lies
in the original plane. Indeed its determinant with two independent
first-family triples has coefficient bound $6 n^2 H^2 H_0<B$
and vanishes at B.

Use the cross product of the two new triples as the normal F to
the plane. Divide out its polynomial gcd and clear rational
denominators to give a primitive polynomial triple with integer
coefficients, of maximum degree
$$
                    r\le 2n_0\le202\epsilon D.                  \tag{8}
$$
The original two independent triples remain independent at B,
since a nonzero minor has coefficient bound $2nH^2<B$.
Consequently $F(B)$ is a nonzero scalar multiple of V. It is
nonzero by primitivity. In particular all three polynomials are
nonzero. At every used root t of order m,
$$
                       \sum_i F_i(t)U_{i,m}(t)=0.                \tag{9}
$$

## 5. From two unknown rotations to one curve

Write $F_i=2^{v_i}G_i$ with at least one odd coefficient in each
$G_i$. At a used primitive set of order m, the smallest of
$v_i+c_{i,m}$ must occur twice except on a total of at most
$3r$ roots. Indeed if a unique i minimizes, divide (9) by
the minimum power of two. The resulting polynomial is divisible
by the monic $\Phi_m$ over the integers. Modulo two this forces
$\Phi_m$ to divide $G_i$ since t is a unit. These reductions of
$\Phi_m$ are pairwise coprime as in Short.

Pick a pair of tied minima on more than $.3D$ roots, keeping whole
primitive sets, and reorder the indices for this argument. Discard
the at most $3r$ roots where any $F_i$ vanishes. More than $.29D$
remain. At these roots we can write (9) as
$$
     W(t,u)=f(t)+g(t)u=2^{e_m}t^{q_m},\qquad u=t^{p_m},           \tag{10}
$$
where $p_m=j_{2,m}-j_{1,m}$, $q_m=j_{3,m}-j_{1,m}$,
$e_m=c_{3,m}-c_{1,m}$,
$f=-F_1/F_3$ and $g=-2^{v_1-v_2}F_2/F_3$.
Both f and g are nonzero and their numerators and common
denominator have degree at most r. Crucially the coefficient
of u no longer varies with m.

The points $(t,u)$ are permuted by simultaneous squaring S, retaining
m. On this set the rational function
$$
                 R(t,u)=W(t,u)^2/W(t^2,u^2)
$$
is defined and equal to $2^{e_m}$. Thus they all satisfy
$R=R\circ S$. This is a nontrivial equation. Over $\mathbb C(t)$
the numerator of R before cancellation has a nonzero linear
coefficient in u and the denominator is even in u, so R is
not even, whereas $R\circ S$ is even. Clearing denominators
gives a nonzero polynomial H of bidegree at most $(12r,6)$
in $(t,u)$. No denominators used to form H vanish at the
specified points.

## 6. A periodic curve passes through a selected point

We give details to avoid needing a quantitative torsion-points
theorem. Work over the complex numbers with both coordinates
nonzero. A vertical factor of H accounts for at most $12r$
selected points in total, because the first coordinates are
distinct. There are at most six nonvertical irreducible factors.
For each such factor h and $1\le j\le6$, unless
$h\mid h\circ S^j$, the resultant in u is nonzero and has
degree at most
$$
                    2\cdot 6\cdot12r\cdot 2^j\le9216r
$$
in t, by the determinant formula. Thus at most that many selected
points are common zeros for this factor and iterate.

Among seven consecutive iterates of any point avoiding the vertical
factors, some nonvertical factor occurs twice. If none of the
points belongs to a factor with $h\mid h\circ S^j$ for some
$j\le6$, taking the union over the possible factors, j, and
the seven possible positions bounds the number of selected
points by
$$
                    7(12+36\cdot9216)r < .29D
$$
by (8). We used that S permutes the selected set. This
contradiction gives such a factor and a selected point on it.

Here is an elementary description of the irreducible curve of h.
Each of its points remains on it after raising both coordinates
to every power $(2^j)^l$. Two different monomials of h must tie
for largest absolute value at that point, ignoring coefficients.
Otherwise a unique term dominates as l tends to infinity. Thus a
finite union of loci $|t^a u^b|=1$ with $(a,b)\ne(0,0)$ covers
the curve. On a nonsingular open complex disk of the curve, one
such closed locus contains an open subset. The open mapping
theorem makes that monomial constant there. The identity extends
to the whole irreducible curve, since a polynomial with infinitely
many common zeros on it is divisible by h. Dividing the exponents
by their gcd and using irreducibility, the curve has the form
$$
                   u^a=\xi t^b,\qquad a>0,\quad (a,b)=1.
$$
The first coordinate is nonconstant, and the primitive monomial
equation defines an irreducible curve by a unimodular change of
coordinates. Stability gives $\xi^{2^j-1}=1$. At the chosen
point, u is a power of t of order dividing m. Since m is
prime to P, $\xi=1$.

## 7. Returning to the integers

On this curve substitute $t=s^a,\ u=s^b$. The function
$w(s)=f(s^a)+g(s^a)s^b$ is nonzero by the selected point.
The equation of H gives
$$
                 w(s)^2/w(s^2)=w(s^2)^2/w(s^4)
$$
identically. No denominator vanishes identically, again by
the selected point. A rational function invariant under
$s\mapsto s^2$ is constant by the degree of a composition.
Its value here is $2^e$ for some integer e, by evaluating at
a lift of the selected point. Such a lift exists by coprimality
of a and b. The rational squaring argument of Short yields
$w(s)=2^e s^l$ for an integer l.

Take $s=B^{1/a}>0$. Since $F(B)$ is proportional to V with
no zero coordinates, the resulting exact equation is
$$
                 V_1+2^{v_1-v_2}V_2 s^b+2^e V_3 s^l=0 .
$$
It is a three-term rational linear relation among powers of
$2^{1/a}$. Different exponent classes modulo a are independent
by Eisenstein for $X^a-2$, also for negative powers by reduction.
No class can occur just once. All three classes therefore agree
with the constant term's class. Thus the two displayed powers
of s are integral powers of two, allowing negative exponents,
and (2) follows.

The argument is for the original integer coefficients, including
their signs. It places no bound on the locations of the rotations
in (1) other than what their definition imposes.
