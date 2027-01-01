# A reciprocal orbit series cannot satisfy an algebraic ODE on an escape

**Explore · PROPOSED, unconditional.** Use the ordinary positive shortcut
$T(2u)=u,\ T(2u+1)=3u+2$, $X_n=T^n(x)$ with one positive integer
$x$. Differential algebraicity here means a nonzero polynomial
equation over $\mathbb C(t)$ in a function and finitely many of
its ordinary derivatives.

**R1.** For every fixed integer $k\ge1$,
$$
         A(t)=\sum_{n\ge0} X_n^{-k} t^n
   \quad\text{is differentially algebraic over }\mathbb C(t)
   \quad\Longleftrightarrow\quad
          x\text{ has an eventually periodic orbit}.               \tag{1}
$$
In the affirmative case the series is rational. This is a
one-variable assertion at each specified negative power.
The coefficient field of $A$ is just $\mathbb Q$, so an argument
based only on the number of field generators cannot suffice.

The key fact about a differential equation is not an upper bound
on denominator growth. We show that a single polynomial in the
date would have to contain the prime divisors **with multiplicity**
at the start of each run of halvings, up to a fixed finite set of
primes. Interpolation at many neighboring dates, in the spirit of
[Pencils](Pencils.md), then places a positive fraction of the orbit
on a fixed plane curve. As in [MovingPoles §4](MovingPoles.md),
the time translation rules this out.

## 1. Isolated groups of nonintegral coefficients

We first give an abstract lemma. Set $\theta=t\,d/dt$.
Let $Y=\sum y_n t^n\in\mathbb Q[[t]]$. For each rational prime
$p$ consider the indices $n$ with $v_p(y_n)<0$. Assume that, for
all sufficiently large primes, these indices are contained in
sets of at most two positions each, with different sets separated
by distance at least $d_p$, where $d_p\to\infty$. Within a set
there is **no** bound on the distance between its two positions.

**Lemma.** If $Y$ is differentially algebraic, there are
polynomials $P_i$ over a number field, with $P_0\ne0$, such that
$$
                 B=\sum_{i=0}^D t^i P_i(\theta)Y                \tag{2}
$$
has all its coefficients integral outside a single finite set
of rational primes. This means integrality at every prime of
the number field above each retained prime.

Every transform (2) is differentially algebraic if $Y$ is.
Indeed the field generated over $\mathbb C(t)$ by $Y$ and its
derivatives has finite transcendence degree. In a minimal order
equation of smallest degree in the highest derivative, its partial
derivative with respect to that variable does not vanish after
evaluation. Differentiation therefore supplies the next derivative
rationally, and inductively all higher ones. We may use $\theta$
in place of the ordinary derivative by an invertible triangular
change over $\mathbb C(t)$. For a series with algebraic coefficients
a polynomial equation over $\mathbb C[t]$ can be taken over
$\overline{\mathbb Q}[t]$, preserving or decreasing the order:
dependence of a finite list of columns of algebraic coefficients
is tested by finite minors.

Among **all** transforms (2) and their nonzero polynomial
equations choose minimal order $r$, then minimal total degree in
the jet variables. A zero series is allowed as the value of a
nonzero operator. Write the chosen relation
$$
        \Phi(t,B,\theta B,\ldots,\theta^r B)=0,\qquad
        \Phi\in K[t,Z_0,\ldots,Z_r],
$$
where $K$ is a number field also containing the transform
coefficients. Put $C_a=\Phi_{Z_a}(t,B,\ldots,\theta^r B)$.
In particular $C_r\ne0$ by minimality. Let $b_n=[t^n]B$.

Suppose the conclusion fails for this transform. There are
infinitely many distinct rational primes $p$ with a place
$\mathfrak p$ above $p$ where at least one $b_n$ is nonintegral.
Exclude the finitely many primes in the coefficients of the
polynomials. Take the **first** nonintegral index $n$ at the
chosen place. We have $n\to\infty$ along these primes.

On a subsequence there is a fixed $L$ such that, for every
fixed $h>L$, $b_{n+h}$ is integral at $\mathfrak p$ eventually.
Indeed the possible indices for $B$ are covered by the original
sets thickened to the right by $D$. A different set is out of
range for any fixed $h$ eventually. Relative to $n$ each of
the at most two interval starts in its own set may be taken
constant or tending to positive or negative infinity. Choose
$L$ to cover all bounded nonnegative offsets in those intervals.
In particular this argument allows one interval to be far
before the first nonintegral index.

## 2. A solution of the linearized equation

Normalize $b_n,\ldots,b_{n+L}$ by dividing by one of minimal
valuation among them and reduce at $\mathfrak p$. This gives a
nonzero vector $w$ over the residue field. For every fixed $h\ge0$
it satisfies, for all sufficiently large primes of our subsequence,
$$
   \sum_{j=0}^{\min(h,L)} w_j
          \sum_{a=0}^r (n+j)^a [t^{h-j}] C_a
                                  =0\pmod{\mathfrak p}.           \tag{3}
$$
Indeed expand the relation in degree $n+h$ at $B$ truncated
before index $n$. The constant part is integral by first occurrence.
Two omitted factors cannot contribute since $\theta$ preserves
degree and $2n>n+h$. The coefficients of the linear part through
degree $h$ coincide with those of the actual $C_a$ and are
integral. Dividing by the chosen nonintegral coefficient kills
the constant part and any integral $b_{n+j}$. This proves (3).
No assertion is made that the same prime works for all $h$.

Consider the infinite matrix in (3) with the variable $z$
in place of $n$, over $K[z]$, with $L+1$ columns. Its maximal
minors have a common zero $\lambda\in\overline{\mathbb Q}$.
If they are all zero take any $\lambda$. Otherwise lack of a
common zero gives a polynomial combination of finitely many of
them equal to one by the univariate gcd algorithm. Reducing this
identity at the chosen places for sufficiently large primes and
evaluating at $n$ contradicts (3) on those finitely many rows.
At $\lambda$ the rows have a common nonzero kernel vector with
algebraic entries. With these entries as coefficients of a
polynomial $W(t)\ne0$ of degree at most $L$, we have
$$
      \sum_{a=0}^r C_a(\theta+\lambda)^a W=0 .                    \tag{4}
$$
Thus $t^\lambda W$ is a *formal* direction of the linearized
equation. Only the rational functions
$R_a=(\theta+\lambda)^a W/W$ will be needed.

By minimal total degree,
$$
                \sum_a R_a\Phi_{Z_a}=0
$$
identically as a polynomial in the jet variables over
$\overline{\mathbb Q}(t)$. Otherwise (4) after clearing
denominators is a relation of smaller degree and at most the
same order. Since $R_0=1$ this is impossible at $r=0$.
For $r>0$ set $V=(\theta-R_1)B$. The invertible triangular
change from $(B,\theta B,\ldots,\theta^r B)$ to
$(B,V,\theta V,\ldots,\theta^{r-1}V)$ takes the indicated
direction to $(1,0,\ldots,0)$. Indeed
$R_{a+1}=\theta R_a+R_1 R_a$ by definition. Hence the transformed
polynomial is independent of the first variable and gives a
nonzero equation of order at most $r-1$ for $V$.
Multiplying $V$ by a nonzero rational function to clear the
operator denominators and removing the common initial power of
$t$ gives a transform of the form (2), without raising the order
of its equation. The composed operator is nonzero by its leading
differential coefficient. This contradicts minimality over the
transforms and proves the lemma.

## 3. Applying the lemma at an odd departure

Assume the orbit escapes and $A$ in (1) is differentially
algebraic. Apply the lemma to
$$
                Y(t)=(1-2^k t)A(t).
$$
Then $y_0=X_0^{-k}$ and
$y_n=X_n^{-k}-2^k X_{n-1}^{-k}$ for $n\ge1$.
In particular $y_n=0$ after an even departure.

For $p>3$, a run of consecutive states divisible by $p$ starts
at some index $s$ (possibly zero) and continues through halvings
up to an odd departure at index $f$. That departure removes $p$.
Only $y_s,y_{f+1}$ from this run can be nonintegral. The next
run cannot begin until at least $\log_3 p$ steps after $f$:
for $j\ge1$,
$$
            2^j X_{f+j}=3^{Q}X_f+C,\qquad 0<C\le3^j.
$$
The offset is a sum over odd departures, bounded by the sum
over all $j$ positions with factors $3^{j-1-i}2^i$. Thus it is
at most $3^j-2^j$. Divisibility of $X_{f+j}$ by $p$ would force
$p\mid C$. This proves the separation hypothesis with
$d_p=\log_3 p-1$.

Take a transform (2) from the lemma. Enlarge the finite exceptional
set $S$ to include two, three, the polynomial denominators and
all primes at most $3^{D+1}$. If $X_{n-1}$ is odd, $n>D+1$,
and $p\notin S$ divides $X_n$, then $p$ divides none of the
preceding $D+1$ states. The same offset argument works since
the final departure is odd. Therefore $v_p(y_n)=-k v_p(X_n)$
and all other $y_{n-i}$ in (2) are integral at $p$. By integrality
of $b_n$ at every place above $p$, the element
$P_0(n)/p^{k v_p(X_n)}$ is integral there. Clear a fixed
integer denominator from $P_0$ and take its field norm to get
a **nonzero fixed polynomial** $P\in\mathbb Z[z]$ satisfying
$$
          \left(\prod_{p\notin S}p^{v_p(X_n)}\right)^k
                 \mid P(n)
       \qquad(n>D+1,\ X_{n-1}\ \text{odd}).                      \tag{5}
$$
The norm is taken as a product over embeddings of the coefficient
polynomial. The finitely many integer zeros of $P$ may be dropped.

## 4. Many large divisors in a bounded neighborhood

We show that (5) is impossible. In the first $N$ steps at least
a fixed positive fraction are odd. Write $Q_N$ for the number
of odd departures. Each odd step multiplies by at most two,
so $1\le X_N\le X_0 4^{Q_N}/2^N$ gives
$Q_N\ge (N-\log_2 X_0)/2$ directly.
Hence there are at least $.4N$ arrivals after an odd step for
large $N$. Distinctness excludes at most $\sqrt N$ dates with
$X_n<\sqrt N$.

At arrivals after odd departures the product of the $S$ parts
need not be bounded pointwise, but all but $o(N)$ dates have
$S$ part at most $N^{1/4}$. In fact for any two such arrivals
$i<j$, the offset over $[i,j)$ is positive by the last odd
step. Thus $\gcd(X_i,X_j)\le 3^{j-i}$. For each fixed $p\in S$,
visits with $p^{v_p(X_n)}>N^{1/(4|S|)}$ are separated by
$\gg_S\log N$ steps. Take the union bound. Consequently on
at least $.3N$ dates $n\in[1,N]$ we have
$$
         X_n\le N^{D_1},\qquad
         \gcd(X_n,P(n))\ge N^{1/4},\qquad X_{n-1}\ \text{odd}    \tag{6}
$$
for some fixed $D_1$ by (5). This includes a trivial contradiction
if $P$ is constant.

Fix a sufficiently large integer $m$. A positive proportion
of the dates in (6) begin a window of length $10m$ containing
at least $m$ such dates counting the initial one. Indeed the
sum of distances to the $m$th selected date over possible starts
is at most $mN$. Specify the $m$ offsets $t$ including zero
and the full branch word in this window. There are only finitely
many choices independent of $N$. For each choice let
$$
        2^t X_{n+t}=3^{Q(t)}X_n+C_t,\qquad
        f_t(U)=3^{Q(t)}U+C_t,\qquad g_t(V)=P(V+t).
$$
Write $d=\deg P\ge1$. Choose $l=\lceil\sqrt{md}\rceil$.
There is a nonzero polynomial $R(U,V)$ of bidegree at most
$(l,l)$ over $\mathbb Q$ that belongs to every ideal $(f_t,g_t)$.
Indeed substituting the root of $f_t$ and reducing in $V$ modulo
$g_t$ imposes at most $d$ homogeneous linear conditions for each
$t$, and $(l+1)^2>md$. Clear denominators in $R$ and in the
finitely many ideal memberships by a common multiple.

At a selected start, $R(X_n,n)$ is divisible by each
$\gcd(X_{n+t},P(n+t))$ by the affine identity. Their pairwise
gcds are bounded by $3^{10m}$ as above, so their lcm is at
least $c_m N^{m/4}$. The polynomial value has absolute value
$O_m(N^{l(D_1+1)})$. Choose $m$ so large that $m/4>l(D_1+1)$.
The polynomial must vanish. The finite list of choices thus
places a positive fraction of the pairs $(n,X_n)$ on a fixed
finite union of plane curves, for arbitrarily large $N$.

## 5. The time coordinate gives a contradiction

Some irreducible component captures a positive proportion along
a subsequence. Counting bounded returns to that set in the same
way gives a fixed positive gap $j$ and fixed branch carrying
infinitely many distinct points of the curve back to the curve.
The resulting affine map
$$
                (n,X)\longmapsto(n+j,\ 3^q 2^{-j}X+c)
$$
is invertible, with second multiplier positive and different
from one. As in MovingPoles §4, the curve is invariant by finite
intersection. Translate the second fixed point to zero. Each
coefficient of its irreducible polynomial, expanded in the
second variable, is an eigenvector under translation by $j$
of the time variable, hence constant if nonzero. The distinct
multiplier powers then force a horizontal line. Distinct states
meet that line at most once. This contradiction proves R1.

The first missing implication for escape would be an independent
algebraic differential equation for $A$ at some negative integer
power. The map gives functional equations on all launches, not
such an equation for one launch. No upper bound on differential
complexity is claimed.
