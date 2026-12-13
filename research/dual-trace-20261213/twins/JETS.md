# Adding jets and leading coefficients to the ordered-root comparison

**Proposed written theorem for review.** The new step here is at
the boundary of the ordered-root space. We keep its defining modulus
squarefree, and put all repeated factors and all conditions at
infinity in a separate character. At the boundary this character
either kills a stalk by an explicit change of coordinates, or
removes high cohomology by a separate cancellation on each free
root. The argument uses the two descriptions of the von Mangoldt
sum in [Lichtman, §2](https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf)
and [Sawin et al., Quantitative sheaf theory, Theorem 6.8](https://arxiv.org/pdf/2101.00635).
It does not use a hypothesis on ordinary integer trajectories.

## 1. Statement

Use monics $M_n$ over a fixed finite field of odd cardinality q.
Let C be monic squarefree of degree j, $0\le j<n$, and A monic
of degree r prime to C, **allowing repeated factors in A**.
Either modulus can be 1. Choose $l\ge0$, with $r+l\le n-j$.
Write
$$
 D=n-j,\qquad d=D-r-l,\qquad
 G=(\mathbb F_q[T]/A)^\times
       \times(1+U\mathbb F_q[U]/U^{l+1}),
 \qquad [F]=(F\bmod A,\ U^nF(1/U)\bmod U^{l+1}).
$$
In the second factor we use multiplication of truncated series with
constant one. The notation $[F]$ is only used on units modulo A.
Fix $a\bmod C$ a unit and $b\in G$. Put
$$
 S(a,b)=\sum_{\substack{F\in M_n,\ F\equiv a\bmod C\\ [F]=b}}
                         \Lambda(F).
$$
Then for any $b,b'$ with the **same** a we propose
$$
 \boxed{\quad |S(a,b)-S(a,b')|\le n\,2^{d+5n+2} q^{(D+1)/2}.\quad}   \tag{1}
$$
In particular (1) compares each class with the average over all b.
The exponent uses D and not d, so the useful extra precision is
limited. If $j\le101n/200$ we may apply Lichtman's §2 estimate
to the mean after discarding prime powers supported on A, which
cost at most r in the full sum. In the range of q of his theorem
this gives, for example,
$$
 \left| S(a,b)-\frac{q^n}{\varphi(C)|G|}\right|
           \le n\,2^{D+5n+4}q^{(D+1)/2}.                           \tag{2}
$$
When C is 1 simply use the exact total before discarding those
prime powers. Here $\varphi(C)$ counts units.

## 2. A sheaf on the root line

Work first over $k=\mathbb F_{q^s}$ for any s, using coefficients
in $\overline{\mathbb Q}_2$ and a fixed complex embedding. Use a
nontrivial multiplicative character $\chi$ of $G(k)$, viewing G
as the smooth connected group of units of the indicated finite
algebras with the second constant term fixed. On
$W=\mathbb A^1\setminus\{A=0\}$ let L be the pullback of the
Lang character sheaf under
$$
                   x\longmapsto (T-x,\ 1-xU).
$$
We choose the convention with trace $\chi$ at k-points.
This is lisse of rank one and finite monodromy. We use its
extension by zero at the finite punctures. Recall that the Lang
map $g\mapsto \mathrm{Fr}_k(g)/g$ gives a finite étale torsor
with kernel $G(k)$, and pushing out under the character gives
a multiplicative local system. Its trace over extensions is the
character of the norm. In particular L on a closed point has
trace $\chi([P])$ for the monic polynomial P of that point.
The second component in this formula uses the degree of P.

L is geometrically nonconstant, with
$$
                   \sum_i\dim H_c^i(W_{\bar k},L)\le r+l .          \tag{3}
$$
Indeed its Euler product has coefficient in degree m equal to
the sum of $\chi([F])$ over monics of degree m prime to A. For
$m\ge r+l$ all classes are equally frequent by division with
remainder after fixing the leading terms. Thus the product is
a polynomial. If L were geometrically constant, a pole from
$H_c^2$ could not cancel against $H_c^1$, by the weight bounds.
Consequently $H_c^2$ vanishes and the polynomial degree equals
$\dim H_c^1$ by the trace formula. Here $H_c^0=0$ throughout.
This proves (3). In particular the complexity for the open line
in the projective line is bounded independently of s and $\chi$.
Indeed it uses just the generic stalk and these compact Betti
numbers.

Let X be the ordered-root cover for $F\equiv a\bmod C$, viewed
as the affine variety of the n labeled roots $x_i$. It is finite
over the coefficient space of dimension D. Let M be the tensor
product on X of the n root pullbacks of the zero-extended L.
By multiplicativity this is also the pullback of the character
sheaf through the polynomial class, extended by zero. In particular
it has its canonical permutation action. By quantitative sheaf
theory (pullback, extension by zero, tensor product and compact
pushforward on fixed varieties and maps), (3) gives
$$
               \sum_i\dim H_c^i(X_{\bar k},M)\le B(n,C,A,a,l)        \tag{4}
$$
with **no dependence on s or the character**. No useful dependence
of B on n is necessary. The only varieties used for this bound
are the original squarefree ordered-root space, the root lines,
their opens and a point. This is where uniformity over extensions
is needed.

We will prove
$$
                         H_c^i(X_{\bar k},M)=0\quad(i>D+1).           \tag{5}
$$
For an n-cycle of the root labels the twisted trace on the left
computes the sum of $\Lambda(F)\chi([F])$ at the given a over k.
As in Lichtman §2, the fixed tuples are precisely the lists of
successive conjugates, with their multiplicity equal to the
degree of the underlying prime. The action on the stalk introduces
no sign, since M is pulled back from coefficients in degree zero.
By (4), (5), finite order of the permutation action, and Deligne's
weight bounds, the absolute value of this sum is at most
$B q^{s(D+1)/2}$.

## 3. Local calculation at infinity

All cohomology in this section is geometric. Let $u:X\to\bar X$
be the open immersion in the compactification in $(\mathbb P^1)^n$,
with boundary Z. The j roots $\alpha_b$ of C are distinct. The
equations of the compactification, following the squarefree
construction of [Sawin](https://arxiv.org/abs/2102.09730) as used
in Lichtman §2, are
$$
            \prod_i(\alpha_b z_i-x_i)=a(\alpha_b)\prod_i z_i
           \qquad(1\le b\le j)
$$
in homogeneous root coordinates. Stratify Z by the exact sets
$I_\infty,I_b$ of positions at infinity and at $\alpha_b$.
These sets are disjoint and all nonempty. There are f free
positions on the stratum, ranging independently over
$W_0=\mathbb A^1\setminus\{\alpha_b:1\le b\le j\}$, including
any possible zeros of A. For $C=1$ use just $I_\infty$.

Use affine coordinates $v_i=1/x_i$ for $i\in I_\infty$ and
$y_i=\alpha_b-x_i$ for $i\in I_b$. Near this entire stratum
the equations say
$$
                 \prod_{i\in I_b} y_i=e_b\prod_{i\in I_\infty}v_i
$$
with units $e_b$, since the omitted factors and $a(\alpha_b)$
are nonzero there. Divide one $y_i$ per group by $e_b$.
This gives an étale map near the stratum fixing it pointwise,
because the selected coordinates vanish there and hence the
Jacobian in ambient space is invertible. In the new coordinates
we have the product of the free positions with the model
$$
    Y:\qquad \prod_{i\in I_b} y_i=\prod_{i\in I_\infty} v_i
                       \quad(1\le b\le j).                         \tag{6}
$$
The affine open in the normal model is the torus $Y^\circ$
where every $v_i$ is nonzero. Its dimension is $D-f$. The
model also gives the compactification locally without extra
boundary components, since the complement of that torus is
a union of coordinate strata of strictly smaller dimension
and (6) consists of j equations.

The tensor factors at $I_b$ are lisse in these neighborhoods
by coprimality with A. They factor out of the boundary direct
image by the projection formula for lisse sheaves and restrict
to constants along the stratum. Free factors and infinity
coordinates are unchanged by the étale map. Thus we need the
stalk at the origin of $R u_{Y*}$ on the torus, with the product
of the factors $L(1/v_i)$, where $u_Y:Y^\circ\to Y$. Use
neighborhoods of that origin avoiding finite punctures of
$L(1/v_i)$. The product description including free positions
uses étale base change and the exterior product formula for
direct images. In particular, extension by zero in a free
coordinate at a zero of A is retained, since the torus open
immersion is a product with the identity there. One can use Verdier
duality and the exterior product formula for direct images with
proper supports to obtain the ordinary direct image formula.

We detail the infinity calculation. In the leading-coefficient
group first pass to the smallest truncation length e through
which its character factors. When $e>0$ the restriction to
$1+cU^e$ is a nontrivial additive character. Fix a position
in $I_\infty$ and call its coordinate v. On $\mathbb A^1_c$
times the normal model change v to $v'=v(1+cv^e)$, and
multiply one y in each group by the same factor $1+cv^e$.
This preserves (6). On a neighborhood of the parameter line
over the origin this is an étale change fixing that line.
It arises from an ambient map with invertible Jacobian there
and equations scaled by units. It preserves the open torus
locally. The ratio between the changed sheaf and the original
one comes from the group element
$$
 \left(\frac{T-1/v'}{T-1/v},\
                  \frac{1-U/v'}{1-U/v}\bmod U^{e+1}\right).        \tag{7}
$$
The first coordinate is a regular unit modulo A near $v=0$,
of value 1. The coefficient of $U^k$ in the second, $1\le k\le e$,
is $cv^{e-k}/(1+cv^e)$. Thus (7) extends to the line with
value $(1,1+cU^e)$. This calculation also covers $p\mid e$.

Let B be the stalk complex in question. By smooth base change
its constant pullback to the parameter line is the restriction
of the product-family direct image. The étale change fixes this
line, so the changed direct image has the same restriction.
On the other hand multiplicativity, (7) and the projection
formula give that restriction as B tensored with the nontrivial
Artin–Schreier sheaf in c. These are isomorphic only if $B=0$,
by comparing the geometric monodromy of each cohomology sheaf.

If $e=0$ and the finite character restricts nontrivially to
the scalar $k^\times$, instead take $v'=cv$ with $c\in\mathbb G_m$
and the same compensation in every y group. The finite ratio
extends with value $c^{-1}$ at zero. The identical argument with
a nontrivial Kummer sheaf again gives $B=0$.

In the remaining case L extends lisse through infinity.
Indeed $T-1/v=(-1/v)(1-vT)$, the scalar restriction is trivial,
and the second factor is a regular unit at $v=0$. The infinity
factors then pull out just as the $I_b$ factors do. The normal
stalk is bounded above in degree by $D-f$. For this use the
affine open immersion of the torus. In an affine étale
neighborhood its inverse image is affine of dimension at most
$D-f$, so Artin vanishing applies before taking the stalk.

## 4. Global vanishing and descent to the base field

It follows that the restriction of $R u_* M$ to each stratum
is either zero or, up to a constant complex in degrees at most
$D-f$, the external product of f copies of $L|_{W_0}$ with
zero extension at the zeros of A. The latter has compact
cohomology only in degree f. For each factor use geometric
nonconstancy on the smaller open, Poincaré duality for
$H_c^2$ and vanishing of $H_c^0$, then Künneth. This includes
$f=0$. By stratification,
$$
                       H^i(Z,(R u_* M)|_Z)=0\qquad(i>D).
$$
Use properness of Z for passage from compact cohomology.
The triangle for $u_!M\to R u_*M$ and Artin vanishing on
the affine X now prove (5).

Expand the difference of the two unit-class indicators over
the group $G(k)$. The trivial character cancels and the
absolute sum of the Fourier coefficients is at most two.
The classes b and $b'$ are extended as fixed polynomial data.
For every extension degree s this proves
$$
        |S_s(a,b)-S_s(a,b')|\le 2B q^{s(D+1)/2}.
$$
To remove B apply the second description in Lichtman §2 to
each of the two **untwisted** class sums. Each coefficient
base is an affine d-space by CRT and the leading conditions.
The polynomial-unit variety over this base is again the
smooth intersection given by $P Q-F W=1$ with P,Q,W of degree
below n. The same $2n$ quadrics in $d+3n$ variables and
the power-map argument of that section give a sum of Frobenius
powers with total absolute multiplicity at most
$n2^{d+5n+1}$ per class. These steps concern any affine linear
family of monics. They do not require its defining congruences
to be squarefree. After combining equal bases of powers, the
generating function for the difference has poles at the
reciprocals of all remaining nonzero bases. The extension
estimate forces their moduli to be at most $q^{(D+1)/2}$.
At $s=1$ the total multiplicity bound proves (1).

The squarefree condition on C has been used throughout the
normal-coordinate construction. Moving a high power of a
prime into A also moves its **whole** support out of C. No
claim of a square-root estimate in the smaller dimension d
is made.
