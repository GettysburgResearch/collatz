# Quadratic uniformity on ternary address space

**Proposed theorem.** For the centered, bounded label $F_N$ of
[DIGITAL](DIGITAL.md), with the same hypotheses and sources,
$$
 \sup_{\deg P\le2}\left|\mathbb E_{v\in\mathbb F_3^N}
                 F_N(v)e(P(v)/3)\right|\longrightarrow 0,
 \qquad \|F_N\|_{U^3(\mathbb F_3^N)}\longrightarrow0.                \tag{1}
$$
Here P is a ternary polynomial, with no locality restriction.
The second conclusion follows from the finite-field inverse
theorem ([Tao and Ziegler](https://arxiv.org/abs/1101.1469),
or the classical $U^3$ theorem). Degree two is below the
characteristic, so constants aside the phases are classical.
In particular the component labels are asymptotically independent
on the four vertices $x,y,z,x+y+z$ and on the six forms
$x,y,z,x+y,y+z,z+x$ for independent uniform ternary vectors.
For the latter system, for each target the other five forms
can be split into three groups whose spans avoid the target.
For example for x take $(y,z,y+z),(x+y),(z+x)$ and for
$x+y$ take $(x,z,z+x),(y),(y+z)$. Use the usual three
Cauchy–Schwarz inequalities, translating along a kernel of
one group at each step, then truncate the label space as
in DIGITAL. The four-vertex example already follows from
linear uniformity.

The point requiring proof is that the two carries in DIGITAL
still destroy correlation in the presence of arbitrarily long
quadratic interactions. We prove a local statement valid for
phases of any fixed 3-power order along the way.

## 1. A correlated pair of dilates

Normalize the centered label to have modulus at most one and
write X for $3^N$. In a putative counterexample to the first
claim, pass to a subsequence with absolute correlation at
least $\epsilon>0$. Remove the unit offset in the label as in
DIGITAL. We can arrange that the polynomial ignores the
bottom $j_N\to\infty$ trits. Indeed for any fixed j, replace
the label on aligned length $3^j$ intervals by its average
there, at $o(1)$ mean cost by translation continuity. Average
over the low j input trits and fix a choice retaining at least
the absolute correlation with this averaged label. The resulting
phase ignores those trits. The averaged label now gives exactly
the same correlation as the original label. Let j increase
sufficiently slowly. This argument preserves any fixed bound on
the diameter of individual monomials.

Use (4) of DIGITAL with the resulting digit phase, extended
periodically modulo X. Take $\delta$ sufficiently small and J
sufficiently large in terms of $\epsilon$. By the same
change of variable and negligible rounding argument as in
DIGITAL §3, some fixed $m=2^a>1$ and $b\ge0$ satisfy, after
a subsequence,
$$
 \left|\mathbb E_{0\le x<X} e\left(\frac{A(mx)-B(x)}3\right)\right|
                    \ge \gamma>0.                                  \tag{2}
$$
Here B is the current polynomial on N trits, and A is exactly
the same polynomial with every index shifted up b places,
evaluated on $N+b$ trits. We write polynomials of integer
arguments for their evaluation on the trits.

## 2. A rank estimate for independent bounded blocks

Let $u_i,v_j$ be independent random vectors in vector spaces
over $\mathbb F_3$ of dimensions at most D. Suppose that the
differences of support points in each block span the space,
and each atom on the support has mass at least $\tau>0$.
Write u and v for the concatenated vectors and primes for
independent copies. For any bilinear form with matrix M,
$$
 0\le \mathbb E e\left(\frac{(u-u')^\top M(v-v')}3\right)
             \le \theta^{\operatorname{rank}M},
               \quad 0<\theta=\theta(D,\tau)<1 .                    \tag{3}
$$
Indeed the characteristic function of each difference is a
squared modulus and is at most some $\rho<1$ on every nonzero
frequency, by the hypotheses. Every proper affine subspace
has difference probability at most $\eta<1$ as well. These
constants can be taken strictly positive, uniformly by
finiteness and compactness.

Condition on $u-u'$, evaluate the expectation in v, and retain
R independent scalar coordinates of $M^\top(u-u')$, where
$R=\operatorname{rank} M$. If h of these are nonzero, the
conditional answer is at most $\rho^{h/D}$. This last bound
is the probability that an independent random sample of
the R coordinates, taken at rate $1-\rho^{1/D}$, sees only
zeros. For a fixed sample of size r, its r independent linear
equations hold with probability at most $\eta^{r/D}$.
Indeed row-reduce, ordering the scalar columns by blocks.
At least $r/D$ blocks have a pivot, and on revealing the
blocks in reverse order at least one proper affine constraint
applies in each such block. Averaging in r gives (3) with
$\theta=\rho^{1/D}+(1-\rho^{1/D})\eta^{1/D}$.

## 3. Exposing a pure output coordinate with both carries fixed

Partition the N input trits into consecutive blocks of length
at most L, a fixed large integer. Condition on all boundary
carries for multiplication by m, including the final one.
Then the inputs to the blocks are independent. A block of length
L with incoming c and outgoing h is uniform on the consecutive
integers
$$
     0\le t<3^L,\qquad h3^L\le mt+c<(h+1)3^L ,
      \qquad 0\le c,h<m.
$$
This interval contains at least $\lfloor3^L/m\rfloor$ integers,
since the inequalities already imply the endpoint constraints
for integer t. Extra output trits above the N input trits are
fixed. Take $d\ge1$ with $3^d>m$. For $d+1\le j\le L-d-2$,
the span of differences of the joint block vector
$$
       (\operatorname{trits}(t),\operatorname{trits}(mt+c\bmod 3^L))
$$
contains $(0,e_j)$.

To see this, put $H=3^{j-1}$ and choose $z\in\{1,2\}$ with
$2m+c+z\ne0\bmod3$. For both $r=H,3H$, arrange
$mt+c\equiv r-z\bmod 9H$ by choosing t in the indicated
interval. This is possible because m is a unit modulo $9H$ and
the interval contains a full period. Passing to $t+1$ changes
only the bottom input trit and there is no output carry across
the $9H$ boundary. Subtract the **two** joint increments as in
DIGITAL §2. The difference is precisely $(0,e_j)$.
This argument works for each feasible pair of boundary carries.

## 4. Only a band and bounded rank can survive

Write the homogeneous quadratic part of A as $y^\top C y$,
C symmetric. Color the blocks in two groups. Some conditioning
on the carries in §3 retains absolute mean at least $\gamma$.
Use two applications of Cauchy–Schwarz to take the rectangle
difference in the two groups. Its exponential has mean at
least $\gamma^4$. All terms within a group cancel. The result
is exactly (3) for the joint trit vectors translated to their
difference spans, with the matrix of the cross terms restricted
to those spans. Here $D=2L$ and $\tau=3^{-L}$ suffice. In
particular the rank is bounded in terms of $m,L,\gamma$.
On the pure output directions from §3 this matrix is the
corresponding submatrix of $2C$, so the same bound holds for
that submatrix of C.

Fix $L>2d+4$ and $w=2L$. For any index sets I,J with
$|i-j|>w$ across the sets, $C_{I,J}$ has bounded rank.
Discard $O(L+b)$ positions near the ends, and split each set
by residue modulo $2L$. For each pair of classes one can
place disjoint length L blocks with these positions at relative
index $d+1$, coloring them by their set and filling unused
positions by singleton blocks. Sum the bounded ranks of
the finitely many class pairs and restore the discarded rows
and columns.

Let R be the maximum rank over these separated submatrices.
Choose an invertible R by R minor $C_{I_0,J_0}$ attaining it.
For i and j outside the w-neighborhoods of all its indices and
$|i-j|>w$, the enlarged minor vanishes, so
$$
            C_{ij}= C_{i,J_0}(C_{I_0,J_0})^{-1}C_{I_0,j}.
$$
For $R=0$ take the right side zero. The displayed completion has
rank at most R. The exceptions in the neighborhoods occupy
boundedly many rows and columns. Absorbing them into the
completion gives a bounded rank matrix plus a matrix supported
on $|i-j|\le w$. Restrict to the shifted copy of B, and
translate indices back.

The quadratic of a bounded rank matrix depends on boundedly
many linear forms. Fourier-expand its exponential on that
bounded-dimensional space. Some term retains positive absolute
correlation of the label with a **banded** quadratic phase
including a possible new arbitrary linear term. Constants here
may deteriorate but are independent of N. Repeat §1 with
these new phases. We get (2) again, for possibly different
fixed parameters, now with both phases banded.

## 5. Local phases of bounded exponent

Call a function of trits with values in $\mathbb Z/3^v$
local of width w if it is a sum of functions on windows of
diameter at most w. An active trit is one whose change can
alter the function in some context. We claim that (2) with
denominator $3^v$ and local A,B of width w forces A to have
boundedly many active trits, with the bound depending only on
$m,b,v,w,\gamma$.

Take a variable input block of length L with incoming and
outgoing carries fixed as above. All exterior input and output
digits are fixed during the following argument. Let
$$
    3^d>m,\quad D=d+w+1,\quad J=2w+v+1,\quad
    H=J+w+2,\quad S=D+H+w+1,\quad L=S+d+2
$$
with $d\ge1$, and consider relative position $D+J$ of the
block. If this output trit is active, the joint phase cannot
be constant on the allowed interval.

Indeed choose z as in §3. For each $0\le W<3^H-1$ choose an
input t in the interval satisfying
$$
          mt+c\equiv 3^D W+(3^D-z)\pmod{3^S}.
$$
Again the interval contains a full period. Passing to $t+1$
does not carry past the bottom input trit, and in the output
the low D trits become the digits of $m-z$ while W becomes
$W+1$. No carry crosses the next H trits. There are $w+1$
zero trits immediately above these H trits on both sides of
the change. Though the higher digits may depend on W, they
cannot affect the phase difference by locality. In the input
$t\bmod 3^D$ is independent of W, so the change in B is
constant too.

Define U(W) and V(W) by evaluating A with the new and old low
D trits respectively, with the next H trits encoding W,
and with the indicated zero padding. Take the same arbitrary
completion above the padding for all W, leaving the fixed
exterior intact. Constancy of the joint phase would give
$$
   U(W+1)-V(W)=\text{constant},\qquad
   V(W)-U(W)=g(W\bmod 3^w)
$$
where the second identity is locality. Thus the first forward
difference of U has period $3^w$. The increment over $3^w$
steps is constant, so over $3^{w+v}$ steps it vanishes in
$\mathbb Z/3^v$. This finite interval argument is also in
[LocalPeriod.lean](LocalPeriod.lean).

In particular U is insensitive to the trit at J in W, since
$J\ge w+v$. Its entire radius w neighborhood lies in the
freely variable H trits. The effect of changing this trit
depends only on this neighborhood, so it is inactive in A,
a contradiction.

If the number of active trits tends to infinity, omit the
$O(L+b)$ endpoint positions and greedily choose arbitrarily
many such length L blocks with gaps of at least w trits.
Fix the input in the gaps and outside the blocks, and the
boundary carries. The conditional inputs of the variable
blocks are independent and uniform on their intervals.
No local term uses two variable blocks. In each block, the
nonconstant phase has conditional mean of modulus at most
some $\rho<1$, uniformly by the fixed length and finite phase
group. Thus the absolute mean in (2) tends to zero, proving
the claim.

## 6. Conclusion

For the banded phases in §4 use §5 with $v=1$. Since A
is just a shift of B, B now depends on boundedly many trits.
Fourier expansion on those trits and DIGITAL (1) give a
contradiction. This proves (1). The argument in §§1,5,6
also proves orthogonality to all fixed-width local phases of
any fixed 3-power order, without a quadratic assumption.

These statements also apply to labels with fixed finite
defects whenever the requisite mean exists. In particular
they do not by themselves detect whether a putative exceptional
component has zero mass. The finite computations in
[check_quadratic.py](check_quadratic.py) test specific pieces
of the argument and are independent of the analytic limit.
