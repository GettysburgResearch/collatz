# Nonlinear incidences on two paths, with arbitrary coefficients

**G26. PROPOSED written theorem.** This strengthens
[THIN_CURVES](../cycles/THIN_CURVES.md). Fix an integer
\(D\ge2\), \(C>1\) and \(\epsilon>0\). Take any two paths
of N positive odd states \(X_i,Y_i\), each following the ordinary
odd Collatz rule \(2^{a_i}x_{i+1}=3x_i+1,\ a_i\ge1\), with
possibly different exponents. Suppose all states are at least s
and \(N\ge s^\epsilon\). For **any** nonzero complex polynomial F
of degree at most D having **no affine linear factor over**
\(\mathbb C\), the number of dates i with
\[
       X_i,Y_i\in[s,Cs],\qquad F(X_i,Y_i)=0
\]
is \(O_{D,C,\epsilon}(N s^{-\xi})\) for some
\(\xi=\xi(D,C,\epsilon)>0\). The coefficients can be chosen
after seeing the paths, with no height restriction. The paths may
coincide or repeat. The same bound, possibly with a reduced
exponent, holds for the **union** over all irreducible over
\(\mathbb Q\) integral equations of degrees \(2,\ldots,D\)
and absolute coefficients at most \(s^\kappa\), for some
\(\kappa>0\). Linear factors really need an exception, for
example when the paths coincide. Section 5 extends both estimates
to \(X_iY_i\le s^{3-\tau}\) for each fixed \(0<\tau<1\).

In particular on any primitive positive odd cycle of minimum s
and least odd period p, for **every** shift h take
\(X_i=x_i,\ Y_i=x_{i+h}\) over a lap. Both estimates hold
with \(N=p\) and constants depending just on D,C. The cycle
estimate has **no period, spread or sparsity hypothesis**.
Consequently the gcd application in THIN_CURVES holds without
its period restriction, with its stated additional inputs.
After the global deletion used there, the eligible large-gcd
tests summed over any interval of \(\lfloor\log_2 s\rfloor\)
shifts cost \(O(p/\log s)\).

The proof of G26 uses the classical finite Diophantine type
of \(\gamma=\log_2 3\), with no numerical exponent, and elementary
arguments including Bézout and interpolation. No recent preprint
input is needed for G26. For short paths a large derivative order
may be required. We exploit that a nonconstant algebraic function
cannot even approximately become a polynomial of fixed degree
in the logarithm of its argument on a substantial interval,
at the relative precision needed here. We do not rule out cycles.

## 1. Reduction to short intervals and rotation estimates

Fix \(\nu>2\) with \(\|j\gamma\|\gg j^{1-\nu}\) for positive
integers j. A repeat in one path at distance j requires
\(\|j\gamma\|\ll j/s\) by multiplying its steps, since
\(\log_2(1+1/(3x_i))=O(1/s)\). Hence \(j\gg s^{1/\nu}\).
This gives the cycle specialization above with, for example,
\(\epsilon=1/(2\nu)\).

Choose \(0<a<\min(\epsilon,0.1,1/(2\nu))\). Partition the paths
together into intervals of T consecutive dates,
\(s^a\le T\le 3s^a\), possible for large s by absorbing a
last incomplete piece. No repeats occur in either column within
one interval. It suffices to show the bound on any such interval
for one absolutely irreducible nonlinear F. Indeed we can then
sum over at most D factors and all intervals. For an equation
irreducible over \(\mathbb Q\) with a complex linear factor,
either that factor has distinct conjugates or the equation
is linear. In the former case all rational zeros lie on two
distinct conjugate lines, giving at most one hit per interval.
Here one may take all factors over \(\overline{\mathbb Q}\)
by algebraic closedness and use transitivity of the conjugation
action by irreducibility over \(\mathbb Q\).
Thus the second assertion follows as well by taking the
saving exponent below a and summing over \(s^{O_D(\kappa)}\)
equations with \(\kappa\) small enough. For the gcd application,
use this cycle union estimate with \(C=4\) exactly as in
THIN_CURVES, taking the box constant small after \(\kappa\)
is fixed.

Assume for contradiction that no power saving holds on one
interval. Pass to a sequence with \(T s^{-o(1)}\) hits,
meaning at least this many with loss subpolynomial in s.
We may take F real of fixed degree d, since otherwise its
complex conjugate, if not proportional, gives at most
\(d^2\) real points by Bézout, and a proportional conjugate
allows scaling to real coefficients. The X are distinct.
Number the interval from zero. Write
\(t_i=\log_2(X_i/s)\). Throughout the interval,
\[
          t_i=t_0+i\gamma+\text{integer}+O(T/s).                  \tag{1}
\]
The corresponding formula holds for Y. In particular
\(\log_2(Y_i/X_i)=\log_2(Y_0/X_0)+\text{integer}+O(T/s)\).
Since at hits this is in a fixed bounded range, we can keep
\(T s^{-o(1)}\) hits with \(|Y_i-\theta X_i|\ll_C T\)
for a common positive bounded slope \(\theta\).

Choose a positive integer \(q\le s^{a/(8\nu)}\) with
\(\lambda=q\gamma-\operatorname{nint}(q\gamma)\)
of magnitude \(O(s^{-a/(8\nu)})\), using nearest integer
and Dirichlet approximation. By finite type after passing to
a subsequence \(|\lambda|=s^{-\ell+o(1)}\) with
\(0<\ell\le a/8\). In each progression \(i=j+qk\),
\(0\le j<q\), (1) modulo one is rotation by \(\lambda\)
up to error \(O(T/s)\). Each progression contains
\(\gg T/q\gg1/|\lambda|\) consecutive k. In groups of
\(\lfloor1/|\lambda|\rfloor\) consecutive k, an interval
of width u costs \(O(1+(u+T/s)/|\lambda|)\) visits by spacing
of the exact rotation points. Include the last shorter group
at this cost. Summing, the number of dates with \(t_i\)
in any interval of width u is
\[
                      O(T(u+T/s+|\lambda|)).
\]
Thus an interval containing \(T s^{-o(1)}\) hits has width
at least \(s^{-o(1)}\).

Use a second Dirichlet approximation, now of \(\theta\), with
coprime integers \(A,B,\ 1\le B\le s^{(1-a)/2}\) and
\(|B\theta-A|\ll s^{-(1-a)/2}\). Put \(w=(1+a)/2\).
For the retained hits, writing \(X,Y\) for the two states,
\[
      Z=BY-AX,\quad |Z|\le s^{w+o(1)},\qquad
      G(X,Z)=B^d F(X,(Z+AX)/B)=0 .                                \tag{2}
\]
The polynomial G is absolutely irreducible of degree d with
arbitrary real coefficients. Each integer Z occurs at most
d times by distinctness of X and absence of a horizontal component.

## 2. A derivative estimate in logarithmic coordinates

We record a fact for real algebraic branches. Allow constants to depend on C. Fix d and an
integer \(r\ge2\). Suppose an interval J in \([0,\log_2 C]\) has
length \(\Delta\ge s^{-o(1)}\). Let \(h\) be a real \(C^r\)
function there satisfying a nonzero polynomial relation
of degree at most d in \(2^t,h(t)\), with arbitrary real
coefficients. Suppose the range of h has length V positive.
Then
\[
                \sup_J |h^{(r)}|\ \ge V s^{-o(1)} .                \tag{3}
\]
The assertion is sequential, meaning that no fixed power saving
over V can hold even on a subsequence.

To prove it take closed J, write \(t=t_0+\Delta u\),
\(0\le u\le1\), and normalize h affinely to range \([0,1]\).
The normalized function y satisfies
\(Q(2^{\Delta u},y(u))=0\) where Q has maximum absolute
coefficient one. If (3) fails, Taylor expansion gives
\(y(u)=P(u)+O(s^{-c})\) on the unit interval for some fixed
\(c>0\), with P of degree at most \(r-1\). Such P have bounded
coefficients by interpolation and oscillation at least \(1/2\).
Then
\[
          Q(2^{\Delta u},P(u))
                         =\sum_{i=0}^d 2^{i\Delta u} P_i(u)
                         =O_{d,r}(s^{-c}).
\]
The \(P_i\) have degrees at most \(n=d(r-1)\) and at least
one coefficient bounded away from zero in magnitude, uniformly
by compactness. Indeed a limiting P is nonconstant, and
substituting a nonconstant polynomial in the second variable
cannot annihilate every coefficient in the first variable.

For clarity, put \(N=(d+1)(n+1)\). Evaluations at
\(u=j/(N-1)\), \(0\le j<N\), recover these coefficients
with cost \(O_{d,r}(\Delta^{-O_{d,r}(1)})\) for
\(0<\Delta\le\log_2 C\). The matrix has columns
\((j/(N-1))^b v_i^j\), with
\(v_i=2^{i\Delta/(N-1)}\) and \(0\le b\le n\).
Changing powers of j to falling factorials and factoring
powers of \(v_i\) gives the transpose of the matrix taking
a polynomial of degree below N to its derivatives of orders
0 through n at each \(v_i\). Its inverse has the asserted
bound by Hermite interpolation. Explicitly multiply
\(\prod_{k\ne i} ((z-v_k)/(v_i-v_k))^{n+1}\) by the Taylor
polynomial through order n at \(v_i\) of the desired local
data divided by this product. Sum over i. Each gap is
\(\gg_{d,r}\Delta\) and all nodes are bounded.
This proves the cost bound, contradicting the nonvanishing
coefficient since \(\Delta\ge s^{-o(1)}\). This proves (3).

## 3. Normalize the derivatives on many hits

Use (2). Fix an integer r with
\[
                        w<r\ell<1-a.                              \tag{4}
\]
Such an integer exists since \(1-a-w>\ell\) and \(r\ge2\).
Consider real branches \(Z=h(t)\) of \(G(s2^t,Z)=0\).
After passing to one branch on one interval, we can assume
\(T s^{-o(1)}\) hits with h real analytic and both \(h'\)
and \(h^{(r)}\) of constant sign and monotone. Indeed omit zeros
of the leading coefficient in Z and the discriminant, costing
boundedly many X since G is absolutely irreducible and depends
on Z. On each remaining interval order the simple real roots.
Implicit differentiation by \((\log 2)X\partial_X\) along
the curve expresses each needed derivative as a rational function
of X,Z of bounded degree with denominator nonvanishing. Its
numerator either vanishes identically on G or has boundedly many
zeros there by Bézout. Cut also at zeros of the derivatives of
orders \(1,2,r,r+1\) that do not vanish identically.
The number of pieces depends only on d,r. Constancy of h
is impossible by (2).

We give the interval selection explicitly so that derivative
bounds relative to the *same* scale are available at both
ends of the argument. Divide the hits in increasing t order
into \(\lfloor\log s\rfloor\) consecutive blocks of nearly
equal counts. Take each block's closed interval from its first
to last hit. Every block has width at least \(s^{-o(1)}\)
by the interval estimate following (1), and variation of h between \(s^{a-o(1)}\) and
\(s^{w+o(1)}\) by monotonicity, (2), integrality and the bound
d on hits per Z. The absolute secant slopes across these
blocks are monotone because \(|h'|\) is. Their logarithms
have total variation \(O(\log s)\). Therefore some seven
consecutive blocks have slopes all of size \(W s^{\pm o(1)}\)
for a common \(s^{a-o(1)}\le W\le s^{w+o(1)}\), by dividing
the blocks into disjoint groups of seven. Number them 1 to 7.

Throughout the interval from the start of block 3 through
the end of block 5 we have
\[
                    |h'|\le W s^{o(1)},\qquad
                  |h^{(r)}|=W s^{\pm o(1)} .                       \tag{5}
\]
The first estimate follows from the outer secants. In each
of blocks 2 and 6 some point has \(|h^{(r)}|\le W s^{o(1)}\)
by taking a divided difference at \(r+1\) equally spaced
points and using the mean value theorem. The variation is
at most \(W s^{o(1)}\) and the width is at least \(s^{-o(1)}\).
Some point in each of these blocks also has
\(|h^{(r)}|\ge W s^{-o(1)}\) by (3), since the variation
is at least \(W s^{-o(1)}\). Monotonicity of \(|h^{(r)}|\)
now gives (5) on the intervening interval.

## 4. Integer determinants along short progressions

Take just the hits of block 4, still numbering \(T s^{-o(1)}\).
Choose fixed \(\eta\in(0,\ell)\) so small that
\(w-r\ell+\eta r(r+1)/2<0\). Divide each progression
\(i=j+qk\) into pieces of at most \(\lfloor s^\eta\rfloor\)
consecutive k. On a piece, (1) becomes
\[
                   t_i=u+\lambda k+O(T/s)
\]
for one of boundedly many u. Indeed the choices of u differ
by integers, \(\lambda k\) varies by \(o(1)\) on the piece,
and \(0\le t_i\le\log_2 C\) at hits. For one fixed u
set \(f(v)=h(u+\lambda v)\). At all its hits moving \(t_i\)
to \(u+\lambda k\) stays within the interval of (5), since
blocks 3 and 5 have width at least \(s^{-o(1)}\). Thus
\[
                   |Z-f(k)|\le W s^{a-1+o(1)},\qquad
                      |f^{(r)}|=W s^{-r\ell\pm o(1)}
\]
with the derivative estimate valid throughout the intervening
range of arguments.

No \(r+1\) such hits occur for this u in this piece.
Indeed the r-th divided difference of f on their k values is
\(f^{(r)}(v)/r!\) for some intermediate v. Replacing f by
the integer Z values changes the divided difference by
\(O_r(W s^{a-1+o(1)})\) because the nodes are distinct integers.
This is negligible compared with its magnitude by (4).
Consequently the integer determinant on columns
\[
                        1,k,\ldots,k^{r-1},Z
\]
is nonzero. But its absolute value, the divided difference
times the absolute Vandermonde product, is at most
\[
                       W s^{-r\ell+\eta r(r+1)/2+o(1)}=o(1).
\]
There are \(O(q+T s^{-\eta})\) pieces, each costing only
boundedly many hits. This contradicts \(T s^{-o(1)}\),
completing G26.

## 5. A larger range for the product of the two states

The same power saving is available much farther above the
common floor. In the two conclusions of G26, fix $0<\tau<1$.
Replace the restriction $X_i,Y_i\le Cs$ by
$$
                       \boxed{X_iY_i\le s^{3-\tau}.}               \tag{6}
$$
The constants and exponents can now depend on $\tau$ in place
of C. All the hypotheses on the paths and the equations are
unchanged. This includes every primitive cycle and every shift
when testing the indicated pairs. For instance, even if both
coordinates are as large as $s^{1.49}$ one can use $\tau=0.02$.

Here are the changes to the proof, with s always the **original
lower bound**. Subdivide each axis into octaves with lower
endpoints $s2^j$, $j\ge0$. There are $O((\log s)^2)$ pairs
of octaves meeting (6), so it suffices to prove a uniform power
saving in one. Interchange coordinates if necessary and write
$$
          U\le X_i<2U,\quad V\le Y_i<2V,\quad
                    s\le V\le U,\quad UV\le s^{3-\tau}.
$$
Reduce the choice of a in §1 so $a<\tau/8$ as well.
Use $t_i=\log_2(X_i/U)$. The rotation formula (1) and its
interval bound hold without change because the increments
of the log correction are still $O(1/s)$ everywhere on the
paths. At the selected hits, $\log_2(Y_i/X_i)$ varies over
an interval of length only two. Restricting to one of boundedly
many integer lifts therefore gives a single
$\theta\asymp V/U$ with
$$
                      |Y_i-\theta X_i|\ll V T/s .
$$
The crucial choice is the denominator bound
$Q=(Us/(VT))^{1/2}$, which tends to infinity since $U\ge V$.
Choose $1\le B\le Q$ and A with $|B\theta-A|\ll 1/Q$
by Dirichlet approximation. The integer in (2) now satisfies
$$
    |Z|=|BY_i-AX_i|\ll U/Q+QVT/s
            \ll\sqrt{UVT/s}\ll s^{1-\tau/2+a/2}.
$$
Thus take $w=1-\tau/2+a/2$. The transformed equation still has
bounded degree and each Z still occurs at most d times.
Section 2 is uniform in **all** real coefficients. In §3 use
the branches of $G(U2^t,Z)=0$ on $[0,1]$. They have exactly
the same derivative comparison, since rescaling the argument
in the polynomial merely changes its coefficients.
The only new margin required in (4) is $1-a-w>\ell$.
Here $\ell\le a/8$ and $1-a-w=\tau/2-3a/2>a/8$.
Consequently §4 gives the same contradiction. The union over
small integral equations and the specialization to cycles follow
as in §1. This proof has no margin at the endpoint $\tau=0$.
