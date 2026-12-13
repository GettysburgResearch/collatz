# Additive uniformity even with multiplicative weights

**PROPOSED written theorem.** Use $T(2u)=u,\ T(2u+1)=3u+2$.
Two examples of bounded sequences $g_N$ on $1\le x\le N$ are
$$
 \begin{split}
   &\mathbf1_{x\in C}-d_C,\\
   &\mathbf1_{T^n x=T^n(5x)}-
                      D_2\Phi((n-t_*)/s_*)^2 ,
 \end{split}                                                     \tag{1}
$$
where C is any component, n can depend arbitrarily on N, and
$t_*,s_*,D_2$ are those of [AFFINE](AFFINE.md) with $X=N$.
The second example also works with $N+1-x$ in place of $5x$,
or with the event of **ever** agreeing at a common date and
subtraction of $D_2$. Then for every fixed $k\ge1$,
$$
 \boxed{\displaystyle
       \sup_w \|w\,g_N\|_{U^k(\mathbb Z/M\mathbb Z)}
                                      \ \longrightarrow\ 0 .}   \tag{2}
$$
Here $M>N$, $M\asymp N$, and the sequence is extended by zero
to the group. The norm uses probability normalization on all
base and difference variables. The supremum ranges over **all**
complex multiplicative functions on the positive integers
bounded by one in modulus, allowed to depend on N. Only
coprime multiplicativity is required. In particular,
$$
 \sup_{w,\ \deg P\le k}
 \left|\frac1N\sum_{x=1}^N w(x)e(P(x))g_N(x)\right|
                                        \longrightarrow 0        \tag{3}
$$
for real polynomials P, $e(t)=\exp(2\pi i t)$.
The constants subtracted in (1) are still unknown. No lower
bound for the meeting constant beyond the cited inputs follows.

The proof uses [SLOPES](SLOPES.md) for the underlying Collatz
correlations. For **invariant** marks alone, fixed positive
rational slopes in [PR 230, INDEPENDENCE](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/INDEPENDENCE.md)
suffice. We combine a choice of integer direction with the
classical Kátai criterion. The needed criterion, including
uniformity in w, is proved below. No inverse theorem for
Gowers norms is used. For a rate against polynomials in the
single invariant case without multiplicative weights see
[WEYL](../trace/WEYL.md).

## 1. A larger class of centered tests

Work on a subinterval $I_N\subset[1,N]$ of integers with
length comparable to N. Use fixed nonzero rational slopes
$\lambda_i$ with all ratios outside $2^{\mathbb Z}3^{\mathbb Z}$
for distinct i. Put
$$
     y_i(x)=\lambda_i a x+r_i,\qquad x_i(x)=y_i(x)+O(1),
                \qquad y_i(x)\asymp aN \quad (x\in I_N)
$$
as in SLOPES, including its assumptions on the common odd
spacing a. For fixed Y let $f_i$ be as in SLOPES (3),
with both frequencies and the functions allowed to vary.
Fix a subsequence with the extended limits used there.
Set
$$
 \begin{split}
 H_N(x)&=\prod_i f_i(x_i(x)),\\
 D_N(x)&=\prod_i C_i e(u_i\log_2 y_i(x)),\\
 g_N(x)&=\mathbf1_{I_N}(x)(H_N(x)-D_N(x)),
 \end{split}                                                      \tag{4}
$$
where the constants $C_i$ use width $aN$ and $D_N=0$
if at least one required integer $\ell_i$ is absent.
All assertions (2)–(3) apply to (4) along that subsequence.

We record two details on applying SLOPES. First its formula
continues to hold on any subinterval of length $\asymp N$
with the **same** $C_i$ computed at width $aN$. Indeed the
calibration in SLOPES §3 can use this reference width. The
change in total binary log width is bounded. Keep the same
stopping level on both sides. The Gaussian grade centers
therefore differ by $O(1)$ and the variances by $O(1)$ using
the finite-width convention at the end of that section.
The two rounded laws differ by $o(1)$ in sum norm. The
intermediate level changes by a bounded amount relative to
the prescribed fraction, as allowed in SLOPES §4. This
proves the stated common calibration. Second, the right side
of SLOPES (4) can be tested inside both expectations against
any bounded weight of uniformly bounded variation on the
interval. Indeed the unnormalized errors on all subintervals
are $o(N)$ uniformly, by passing to a subsequence of lengths
comparable to N or using the trivial bound on shorter ones.
Use partial summation. On the intervals in (4) each factor
$e(u_i\log_2 y_i(x))$ has uniformly bounded variation by
boundedness of $u_i$ and of the endpoint ratio.

## 2. Cubes along a chosen direction

For fixed k, write $\mathcal C$ for complex conjugation.
The $2^k$-th power of the norm in (2) is
$$
     \mathbb E_{x,h_1,\ldots,h_k\bmod M}
         \prod_{\omega\in\{0,1\}^k}
              \mathcal C^{|\omega|}(w g_N)(x+\omega\cdot h).
$$
First take $w=1$. Lift each variable to $[0,M)$,
and use the representative $L_\omega(x,h)=x+\omega\cdot h-j_\omega M$
of each argument in $I_N$. For a fixed k there are boundedly
many choices of $j_\omega$. For each choice the allowed region
is convex, cut out by the box and the interval restrictions.

Choose a primitive integer direction $v$ in $\mathbb Z^{k+1}$
such that $a_\omega=v_0+\omega\cdot(v_1,\ldots,v_k)$ are
positive and all slopes
$$
                            \lambda_i a_\omega                  \tag{5}
$$
are pairwise outside the ratio group above. For each $\omega$
choose a different sufficiently large prime $p_\omega>3$
not dividing any numerator or denominator of the fixed slopes.
Impose $a_\omega=0\bmod p_\omega$ but all $a_{\omega'}\ne0\bmod
p_\omega$ for $\omega'\ne\omega$. This is possible by counting
on the first hyperplane since the coefficient rows are
pairwise linearly independent modulo the prime. Combine by
the Chinese remainder theorem, choose all coordinates positive
and divide out the common divisor. The distinct-prime tests
still hold. They separate any two different vertices,
while at the same vertex the slope assumption applies.

Slice the integer points along lines parallel to v. There are
$O_v(N^k)$ lines meeting the box, by charging a point which
leaves the box on subtracting v. Each allowed line segment is
one interval on its integer parameter. Those with length
less than $\epsilon N$ therefore cost $O(\epsilon)$ after
normalization. On every other segment the combined slopes
are (5), with the same odd spacing a. Expand the product of
(4). For each choice of $H_N$ terms apply SLOPES with the
common calibration and the product of the remaining $D_N$
terms as a bounded-variation weight. Conjugation only negates
frequencies and conjugates the corresponding main terms.
The result, up to $o_\epsilon(1)$ in the mean, is the same
as replacing every $H_N$ by $D_N$. All these terms cancel
on expansion. Uniformity over the long lines follows by
choosing a sequence of worst lines if needed. Let
$\epsilon\downarrow0$. This proves (2) for $w=1$.

The same proof, now for a **product** of several centered
differences (4), works whenever the combined slopes at one
input are pairwise outside the ratio group. One may also
truncate that product to any interval. In particular for any
two distinct fixed sufficiently large primes $p,q$ the sequence
$$
                 B(n)=g_N(pn)\overline{g_N(qn)}
$$
extended by zero outside $1\le n\le N/\max(p,q)$ has
$\|B\|_{U^j(\mathbb Z/M'\mathbb Z)}\to0$ for every fixed j
and $M'\asymp N$ larger than N. The combined slopes are
$p\lambda_i,q\lambda_i$ and the calibration again uses $aN$.
Take the primes larger than three and all prime factors
of the fixed slope numerators and denominators. The common
input supports intersect in one interval, possibly empty
or negligible.

## 3. Allowing every bounded multiplicative function

We prove the stronger estimate, for any fixed finite list
of fixed integer linear forms $a_j n+b_j\cdot h$ with each
vector $b_j\ne0$ and h a tuple of s integers,
$$
 \sup_{w,\ |u_j|\le1}
 \left|
  \frac1N\sum_{1\le n\le N} w(n)g_N(n)
       \mathbb E_h\prod_j u_j(a_j n+b_j\cdot h)
 \right|\to0.                                                    \tag{6}
$$
Here the free variables in h are independent uniforms on integer
intervals in $[-C N,C N]$ of lengths comparable to N, and
translations can be incorporated in the $u_j$. The empty
list is allowed. No relations among the other forms are
excluded. Let z be $g_N$ times this h-average. For fixed
distinct large primes $p,q$,
$$
            \frac1N\sum_{n\le N/\max(p,q)}
                             z(pn)\overline{z(qn)}=o(1).         \tag{7}
$$
To see this expand with two independent tuples $h,h'$. The
integrand contains $B(n)$, and every other factor is bounded by
one and has a nonzero free-variable coefficient. Work over
a prime field of size $M'$ between $C'N$ and $2C'N$ for a
sufficiently large fixed $C'$, using Bertrand's postulate.
Represent B by zero extension and insert each free-variable
interval indicator as one more factor. Extend each $u_j$ to
field arguments, preserving its values over the relevant
integer interval, possible since $C'$ is sufficiently large.
The normalization ratio is bounded.

For each non-B factor select a direction in the full vector
space whose n-coordinate is one and which is in the kernel
of its linear form. This is possible for large N by the
free-variable condition. Average over translates in the
first such direction. That factor is unchanged, so remove
it by Cauchy–Schwarz. Expanding the square leaves each other
factor and its conjugate shifted by a uniform multiple of
this direction. Repeat on the original variables, keeping
all previous shifts fixed inside the averages, removing
all copies of the next factor together. For j total factors
this bounds the original normalized absolute mean by
$\|B\|_{U^j}$, since each independent shift translates the
n-coordinate by that shift itself. If there are no other
factors use $|\mathbb E B|=\|B\|_{U^1}$. This proves (7)
by §2, uniformly in every external function.

For clarity let P be a finite set of distinct sufficiently
large primes and put $R=\sum_{p\in P}1/p$. With $|z|\le2$
we have
$$
 R\left|\sum_{n\le N}w(n)z(n)\right|
 \le
 \left|\sum_{m\le N}w(m)\sum_{p\in P,\ pm\le N}w(p)z(pm)\right|
                    +O(N\sqrt R+N)+o_P(N).
$$
Indeed the variance of $\sum_{p\in P}\mathbf1_{p\mid n}$ about
R on this interval is at most $R+o_P(1)$ by counting common
multiples. The exceptional products with $p\mid m$ cost
$O(N\sum_p p^{-2})$. Cauchy–Schwarz on m, (7) off the diagonal
and the trivial diagonal bound give $O(N\sqrt R)+o_P(N)$
for the first term. Take N to infinity then $R\to\infty$
using divergence of the sum of reciprocal primes. This proves
(6). For (2) take $n$ to be the origin of the cube, use
$[0,M)$ for the other coordinates and put the remaining
translated copies of $w g_N$ in the $u_j$, extended periodically
and divided by two. For (3) use a cube of order $k+1$ with
free coordinates in $[1,N]$. Its alternating sum of P is
zero, so $e(P(n))$ is a product of bounded phases on the
other forms. This proves the assertions for (4).

## 4. Application to agreement events

For the first example in (1) apply (4) with $a=1$ and
the invariant component indicator, whose mean exists. The
constant used there tends to $d_C$. Trim $x<\epsilon N$
first and let $\epsilon\downarrow0$ afterward. For the second
example trim both endpoints and use the two slopes $1,5$
or $1,-1$. By [AFFINE §§2–3](AFFINE.md) inside each of finitely
many chosen periodic components C the event differs in mean
absolute value by $o(1)$ from
$$
 \mathbf1_{t_1,t_2\le n}\,\mathbf1_{t_1\equiv t_2\bmod p_C},
$$
where each clock is the first visit to a chosen point on
that cycle and the test vanishes on misses. For ever agreeing
remove the upper bounds and require both hits. The escaping
cases cost $o(1)$ per fixed component, and one may then
remove the finite truncation since component masses sum to
one.

Expand the congruence by the $p_C$ characters. Pass to a
subsequence where $(n-t_*)/s_*$ has an extended limit. On
hits, approximate the time cut by a bounded trigonometric
polynomial of $(t_i-t_*)/s_*$. The mean absolute error can
be made arbitrarily small by the one-dimensional normal law,
including when the limit is infinite. Explicitly trim the
Gaussian tails, smooth the jump over a short interval,
extend periodically on a larger interval and approximate
uniformly by Fejér means. These polynomials stay bounded
by one. Apply (4) to each product of characters, as in
AFFINE §1. For a nontrivial residue character its deterministic
term vanishes. Otherwise $u_i=O(1/s_*)$, and on the trimmed
range the deterministic term is a constant up to $o(1)$,
as $\log_2(y_i/N)=O_\epsilon(1)$. Its constant agrees with
the corresponding product of Gaussian means times $d_C^2$
up to $o(1)$, by the same calculation as in AFFINE §1.
After summation and approximation these constants give
exactly the centering in (1), up to arbitrarily small error.
The approximation in mean absolute value suffices directly
for (6). Therefore (2) and (3) follow as well.

The same reasoning treats any fixed number of nonmatching
forms under (4) and the corresponding dates in AFFINE (5).
In particular in (1) one can impose an arbitrary bounded
multiplicative weight solely on the sampled x, such as a
Dirichlet character, the Möbius function, a squarefree
indicator, or $x^{it}$ at any real frequency t. The argument
does not give arbitrary simultaneous multiplicative weights
on x and $N+1-x$.
