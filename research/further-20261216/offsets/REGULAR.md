# Removing all exceptional lines for two sampled dates

**Proposed written results.** We work on a fixed orbit of distinct positive
odd integers. The genericity assertion uses the classical Subspace Theorem
with finite places and algebraic linear forms. The prime multiplicity
bounds also use the bounded-degree assertion of [VojtaConjecture][V].
The [verification report][S] concerns the cited statements. It does
not cover the deductions below. We extend the two-date argument of
[Forest][F] using an exchange of linear forms as in [Giant][G].

## 1. Times, scale and conclusion

Use natural logarithms. Write
$$
  2^{a_t}x_{t+1}=3x_t+1,\qquad A_t=\sum_{k<t}a_k,\qquad
  s_t=2^{A_t}3^{-t},\qquad Z_t=s_t x_t ,
$$
where $a_t\ge1$. Define
$$
 C_{ij}=\sum_{i\le k<j}3^{j-1-k}2^{A_k-A_i},
 \qquad Z_j-Z_i=2^{A_i}C_{ij}/3^j.
$$
All $C_{ij}$ and all $x_t$ for $t>0$ are coprime to six.
We have $Z_{t+1}-Z_t=s_t/3$ and $Z_t\uparrow\beta<\infty$.
For the last fact see the elementary counting argument in §2.

Take any sequence $1\le i<j$ with $i\to\infty$ for which
$$
                  \log((\beta-Z_t)/s_t)=o(j)
                         \qquad(t=i,j).                         \tag{1}
$$
There is no restriction on the integer relations between $i$ and $j$.

**Genericity.** Every fixed nonzero rational polynomial $P$ in two
variables satisfies $P(Z_i,Z_j)\ne0$ eventually.

**Prime multiplicities.** Form the list
$$
                   x_i,\ x_j,\ C_{0i},\ C_{0j},\ C_{ij}.         \tag{2}
$$
For $p>3$ let $W_p$ be the largest sum of two orders at $p$ on the
list, except that we may not pair $x_t$ with $C_{0t}$ for the
same $t$. Under the extra input [V],
$$
  \sum_{p>3}(W_p-1)_+\log p
    \le \begin{cases}
          o(j) &\text{if $\beta$ is algebraic},\\
          \log x_j+o(j)&\text{in general}.
        \end{cases}                                             \tag{3}
$$
In particular, for algebraic $\beta$, the product $D$ of all five
labels satisfies
$$
                     \sum_{p^2\mid D}v_p(D)\log p=o(j).           \tag{4}
$$
The error terms are asymptotic along the chosen sequence.

If $\log x_t/t$ has a limit, **every** sequence of pairs meets (1).
Indeed $s_t=\exp(-\log x_t+O(1))$, and the tail $\sum_{k\ge t}s_k/3$
has the same limiting exponential rate as $s_t$. For positive limiting
growth use a geometric majorant with arbitrarily small loss in the
exponent. For zero growth use boundedness and the first term.

Without assuming any limiting growth, take the single set of times
$$
                 R=\{t\ge1:\ \beta-Z_t\le t^2s_t\}.
$$
Every pair from $R$ satisfies (1), and for $m\ge2$,
$$
  \sum_{\substack{t\ge m\\t\notin R}}s_t
       \le(\beta-Z_m)\sum_{t\ge m}t^{-2}
       \le\frac1{3(m-1)}\sum_{t\ge m}s_t.
$$
Thus these dates carry an asymptotically full fraction of the mass of
every tail, also with weights $1/x_t$ since $Z_t\to\beta>0$.

## 2. Convergence

Apply the shortcut map $T(y)=y/2$ for even $y$ and
$T(y)=(3y+1)/2$ otherwise. All shortcut states are distinct, since a
repetition would produce an odd repetition. Take states $y\le X$,
$k=\lfloor\log_2 X\rfloor$, and write $q$ for the number of odd
departures in the next $k$ steps. A given binary parity word determines
the state modulo $2^k$, by subtracting the recurrences. Choose
$1/2<u<\log_3 2$. At most $2X^{H_2(u)}$ states have $q>uk$ by the
binomial entropy bound, where $H_2$ is binary entropy in bits. The
other states have distinct images satisfying
$$
                   T^k(y)\le3^q(y/2^k+1)
                            \le3X^{u\log_2 3}.
$$
Both exponents are below one. Dyadic summation gives
$\sum_t1/x_t<\infty$. Since $Z_{t+1}/Z_t=1+1/(3x_t)$,
this proves convergence.

## 3. Reduction of a proposed dependence

Suppose a fixed nonzero polynomial vanishes infinitely often and
restrict to those pairs. Strip off all powers of $X-Y$ since $Z_i<Z_j$.
Specializing the remaining polynomial to the diagonal and passing to
the real limit proves that $\beta$ is algebraic. At three we have
$v_3(Z_i)=-i$, $v_3(Z_j)=-j$, so two distinct monomials with their
coefficients have equal least order. Passing to a subsequence,
$$
                       i=a k+u,\qquad j=b k+v
$$
for fixed integers $1\le a\le b$, $\gcd(a,b)=1$, $u,v$ and
$k\to\infty$. Further restrict so that the limits
$$
 L_t=\lim(t/j)\log3,\qquad
 K_t=\lim(A_t/j)\log2,\qquad
 H_t=\lim j^{-1}\log x_t=L_t-K_t
                 \qquad(t=i,j)
$$
exist. They are finite by boundedness of $Z_t$. Both $K_t$ are
positive and both $H_t$ are nonnegative.

If $H_i=H_j=0$ use the argument of [Forest][F] §4. The rational number
$R'=Z_i^b/Z_j^a$ has logarithmic height $o(j)$, since $bi-aj=O(1)$,
$(b A_i-a A_j)\log2=o(j)$, and both states have log size $o(j)$.
Group monomials $X^mY^n$ by $am+bn$. Within a group factor one
reference monomial, leaving a fixed nonzero Laurent polynomial in
$R'$. A nonzero evaluation has order $o(j)$ at three, whereas
reference orders for different groups are separated by $\Omega(j)$.
Thus every group vanishes. Pass to a constant value of $R'$ among
the finitely many possibilities. Taking limits gives $R'=\beta^{b-a}$,
contradicting $(Z_i/\beta)^b<(Z_j/\beta)^a$.

## 4. An exchange of rows

It remains to treat $\max(H_i,H_j)>0$. If $a<b$, use the two
coordinates $Y_1=Z_i,Y_2=Z_j$. Give them respective finite weight
vectors $w(Y)=(-K_t,L_t)$ and put $H(Y)=L_t-K_t$.
Assign the shift $c(Y)=\beta$ to each with $H(Y)>0$ and zero
otherwise.

If $a=b$, then $j-i$ is fixed. Here $s_j\le3(\beta-Z_i)$ and
$x_j\le 2^{j-i}x_i$ imply $H_i=H_j>0$. Use
$Y_1=Z_i,Y_2=Z_j-Z_i$. Both have weights $(-K_i,L_i)$,
since the numerator of their expressions with denominators powers
of three has exact order $A_i$ at two. Set $c(Y_1)=\beta$ and
$c(Y_2)=0$.

In both cases the coordinates are integral outside three, and for
$\ell=2,3$ they satisfy
$$
        \log |Y|_\ell=j\,w_\ell(Y)+o(j),\qquad
        \log |Y-c(Y)|\le-j\,H(Y)+o(j).
$$
The second bound follows from (1), including for $Z_j-Z_i$.
Extend weights additively to monomials $M$. The upper weights for
$M(Y)$ at two and three and $M(Y-c)$ at infinity sum to zero.

Take the smallest degree $d$ of a fixed rational polynomial relation
on an infinite subsequence in these coordinates and restrict to it.
For the vector of all monomials through degree $d$, take a rational
linear subspace of least dimension containing infinitely many such
vectors and pass to them. Choose a basis $B$ of coordinate functions
on that subspace from the monomials, including all lower degrees.
No fixed nonzero rational relation among these basis values can hold
infinitely often. The shifted monomials for $B$ are also a basis of
forms after extending scalars to the algebraic numbers, by triangularity.

At a single place a basis row cannot be replaced by a fixed algebraic
linear combination with nonzero coefficient on that row and strictly
smaller upper weight. Otherwise the product of absolute values of
the three local bases is at most $\exp(-\Omega(j))$. Clearing by
$3^{dj}$ gives integer coordinates and does not change this product.
Their height is $\exp(O(j))$. The classical Subspace Theorem with
finite places forces a fixed rational dependence infinitely often,
a contradiction. Here a proper algebraic linear subspace containing
rational points imposes a rational dependence by restricting to their
rational span. The dimension is at least two since $d\ge1$ and the
two coordinates cannot both be constant.

Choose a degree-$d$ monomial $M$ outside $B$ and express its relation
as $P(Y)=0$, where $P$ contains $M$ with coefficient one and all
other terms belong to $B$. At each finite place exchange any such
other term $T$ for $M$. This gives
$$
                    w_\ell(T)\le w_\ell(M),\qquad H(T)\le H(M).
$$
Now set $Q(W)=P(W+c)$. Its only monomial outside $B$ is still $M$.
Exchanging any other term $T$ of $Q$ for $M$ at infinity gives
$H(T)\ge H(M)$. Every strict drop of exponents caused by the shift
lowers $H$, since only variables with positive $H$ are shifted.
Consequently $Q$ consists exactly of the terms of $P$ of weight
$H(M)$ and all have the same finite weight vector as $M$.

In $P(Y)=Q(Y-c)$ every strict drop produces a term with strictly
larger weight at two, since the two $K$'s are positive. None can
survive. Hence $Q(Y-c)=Q(Y)$, which by iteration and differentiation
gives $\sum_{c(Y_t)\ne0}\partial_t Q=0$. When two variables shift,
their three-weights are distinct, so the derivative terms have
disjoint three-weights. Every shifted-variable derivative is zero.
At most one unshifted variable remains and its three-weight is
nonzero. Homogeneity for that weight makes $Q$ a single monomial.
This contradicts the relation, proving genericity.

## 5. Counting the repeated prime contacts

Here are the details of the extra input so the role of the algebraic
limit is explicit. Take $(\mathbb P^1)^2$ with coordinates $Y_1,Y_2$.
Use the divisors at $0,x_0,\infty$ for both coordinates, and their
diagonal. If $\beta$ is algebraic include the zeros of its rational
minimal polynomial $f$ for each coordinate. Resolve this fixed
boundary over $\mathbb Q$, with reduced inverse image $D'$ a simple
normal crossings divisor and an isomorphism away from the boundary.
Write $L=K+D'$ and take $A$ to be the pullback of $\mathcal O(1,1)$.
The big divisor $A$ has height $O(j)$ on the lifts of our pairs.
Genericity avoids every fixed proper closed exceptional set eventually.
The rational degree-one case of VojtaBothDegrees in [V] gives
$$
                     h_L\le N_{D'}^{(1)}+o(j)
$$
by taking one fixed tolerance at a time. We use ordinary Weil functions
from projective models away from finitely many places. The rational
root discriminant term is zero. This is the same use of the inequality
as in [Forest][F] §2.

For each of the functions
$$
                  Y_t,\quad Y_t-x_0,\quad Y_2-Y_1,
                         \quad f(Y_t)\ \text{if included},
$$
the logarithmic differential has at most logarithmic poles on the
resolution, since each function is a unit times a monomial in local
boundary parameters. Take all wedges of two such differentials.
Their coefficients in the frame $dY_1\wedge dY_2$ give a vector
whose projective height is at most $h_L+O(1)$. This follows even
if the sections have a base locus, by multiplying by a generating
set of a sufficiently positive auxiliary bundle and subtracting its
height.

At $p>3$, the logarithm of the maximum coefficient norm is at least
$W_p\log p$, using the two corresponding linear functions with
independent differentials. Outside finitely many primes the
truncated count contributes $\log p$ precisely if a linear function
or an added polynomial vanishes in reduction. If $W_p=0$ and an
added polynomial vanishes, its derivative is a unit outside finitely
many primes. Pair its differential with the logarithmic differential
of the other coordinate. The maximum then pays at least $\log p$
as well. Thus after subtracting the truncated count, the contribution
from $p>3$ is bounded below by the left side of (3) up to $O(1)$.
This use of reduction follows by spreading out the resolution and
the equality of supports of the inverse image boundary. At the
finitely many exceptional primes the truncation costs only $O(1)$.

At two and three use the two coordinate logarithmic differentials,
giving together $-\log x_i-\log x_j+O(1)$. At infinity pair
$Y_1$ and $Y_2-Y_1$ for a contribution at least $\log x_i+o(j)$ by
(1). When $f$ is included use the two polynomial differentials there.
Since $f$ has a simple root at $\beta$, these give at least
$\log x_i+\log x_j+o(j)$. This proves (3).

Outside the primes dividing $6x_0$, any two positive orders form an
allowed pair. Hence $W_p=1$ implies $v_p(D)=1$ there. For $W_p\ge2$
we have $v_p(D)\le5W_p\le10(W_p-1)$, which proves (4).

The estimates do not show algebraicity of $\beta$ or force enough
repeated prime contacts to contradict escape. They concern the scale
$j$ and can be weak for an individual label of logarithmic size $o(j)$.

[V]: https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/statements/VojtaConjecture.lean
[S]: https://math.mit.edu/~drew/alpoge-anon-claude/index.html
[F]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/orbit/FOREST.md
[G]: https://github.com/GettysburgResearch/collatz/blob/85dd712f8fe7bffcc672b74e1c7ffa0f9420df90/research/critical-20261213/cycle/GIANT.md
