# The grade posterior and the size of the common support

**PROPOSED written theorem.** Use the unrestricted affine maps
$F_e(a)=(3^e a+e)/2$ of [PACKING](PACKING.md), composed in
chronological order. Let $Q(w)$ count the ones in w. For a positive
integer a and a uniformly sampled length-n word w consider **all**
words v of length n with $F_v(a)=F_w(a)$. There is at most one v
per grade. We prove a limit theorem for the set of possible grades
with one atom per representation. This also gives an asymptotic
count of distinct outputs for random seeds exponentially large in n.

## 1. Laws

Write $\nu=\log2-(\log3)/2$. Take integer M with
$$
  \log M\gg n,\qquad \tau=n-\frac{\log M}{\nu}\gg 1,\qquad
  \frac{\tau}{\sqrt{n\log n}}\to\infty,\qquad
  \frac{\tau}{n}\to\beta .
                                                                  \tag{1}
$$
Thus $0\le\beta<1$. Let a be uniform in $[M,2M)$ and independent
of w. We also allow a uniform on the integers of **any one**
residue class of modulus m in any subinterval of integer length
J in that range, provided
$$
       \log(M/J)=o(\tau),\qquad
       \log m\le n^{1-\epsilon},\qquad
       v_2(m)\le\tau^{1-\epsilon}
                                                                  \tag{2}
$$
for some fixed $0<\epsilon<1$. Denote by $f(x)=\sqrt{2/\pi}\,
e^{-2x^2}$ the centered normal density of variance $1/4$.
Let $L<R$ have joint density
$$
          4(R-L)^2 f(L)f(R)\quad(L<R),                            \tag{3}
$$
the ordered eigenvalue law for a suitably scaled two by two
Gaussian unitary ensemble. Given these endpoints let U be
uniform on $[L,R]$. Take Z with density f independent of
$(L,R,U)$. Let $\Psi_\beta(x)$ denote the probability law of
$\sqrt\beta x+\sqrt{1-\beta}Z$.

The following joint limit holds, with weak convergence on
the space of finite positive measures. One may impose that
the first bit disagrees with a, or agrees, or leave it free.
$$
 \boxed{\displaystyle
 \left(
     \frac1{\sqrt\tau}\sum_{F_v(a)=F_w(a)}
                \delta_{(Q(v)-n/2)/\sqrt n},
     \frac{Q(w)-n/2}{\sqrt n}
 \right)
 \ \Longrightarrow\
 \left(
       \int_L^R \Psi_\beta(x)\,dx,\,
       \sqrt\beta U+\sqrt{1-\beta}Z
 \right).}                                                       \tag{4}
$$
In particular the number of representations divided by
$\sqrt\tau$ tends to the Maxwell law $4t^2 e^{-t^2}\,dt/\sqrt\pi$
for $t>0$. Dividing the limiting measure by its total mass
gives the posterior probability law of the second coordinate.
The convergence holds also **given a, in probability over a**,
meaning convergence in probability of the conditional expectations
of bounded continuous tests to the expectations in (4).

For any deterministic positive integers $a=\exp(o(n))$ we have
the same result with $\tau=n$, $\beta=1$. In this case (4)
gives Lebesgue measure on a random interval and a point uniform
on that interval. We make no assertion that the finite grade
set has no holes.

For the real endpoint take the limit V of fair bits applied
to zero in reverse chronological order, as in
[PR 229, DENSITY](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/arithmetic/DENSITY.md).
This limit can be adjoined to (4) as the limit of $F_w(a)$,
independent of all variables on the right.
Let $\mathcal U_n(a)$ consist of distinct $F_w(a)$ of exact
denominator $2^n$, now on the whole real line. Then for any
fixed interval I, including the whole line,
$$
 \boxed{\displaystyle
        \frac{\sqrt\tau}{2^n}|\mathcal U_n(a)\cap I|
             \ \longrightarrow\  \frac{\Pr(V\in I)}{\sqrt\pi}}
                   \qquad\text{in }L^1\text{ over a}.             \tag{5}
$$
For **all** positive seeds $a\le 2M$ in (1) the right side
plus $o(1)$ is a uniform upper bound. In fact there is a
common finite set of that asymptotic size on the same scale
in every I, containing each $\mathcal U_n(a)$ up to
$o(2^n/\sqrt\tau)$ exceptions per seed. Thus the typical sets
in (5) have symmetric difference $o(2^n/\sqrt\tau)$ from the
common set in expectation. We do not identify the exceptional
seeds or prove that a given escaping orbit samples typical ones.

**Inputs.** The fusion representation and the law of the total
mass in the physical unit cell are from
[PR 230, MAXWELL](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/MAXWELL.md).
We use the pair law and true-fusion error of
[FUSION §4](../probe/FUSION.md) and its stated inputs,
[PROGRESSIONS (1)](../local/PROGRESSIONS.md) and
[PACKING (5)](PACKING.md) for the random prefixes.
For (5) we use the common grids of
[PR 232, DYADIC_CORES](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/grid/DYADIC_CORES.md)
and the absence of atoms in DENSITY. In the subexponential
case (5) also follows from the proof below.

## 2. The arms and the cut

Write $T(2x)=x,\ T(2x+1)=3x+2$ for the shortcut at two
and $Q_s(x)$ for its grade through s steps. Take X binary
Haar independent of a and w the first n parities of X.
For every integer d set
$$
         Y_d=a+3^d(X-a),\qquad G_d(t)=d+Q_t(Y_d).
$$
Each $Y_d$ is binary Haar. Two arms fuse if at some date
their grades G and states agree, after which both agreements
persist. The alternatives v above are exactly the parity
words of arms d fused with arm zero by n. Indeed for such d
the two affine formulas agree on the common source $X-a$,
in slope and output, giving agreement at seed a. Conversely
put $d=Q(w)-Q(v)$. Equality at a gives
$F_v(Y_d)=F_w(X)\in\mathbb Z_2$, forcing v to be the parity
word of $Y_d$ by the denominator rule. All arms have the
same first parity as X. There are no alternatives with
$|d|>n$.

Under (1) choose B with
$$
  \sqrt{n\log n}+\log(M/J)=o(B),\qquad B=o(\tau).
$$
Use $l=\lceil\tau+B\rceil$ remaining letters and $s=n-l\asymp n$.
Expose a and X modulo $2^s$, meaning all of a and the low s bits
of X. Put
$$
 \begin{split}
   p_d&=Q_s(Y_d),\quad g_d=d+p_d,\quad
   z=(p_0-s/2)/\sqrt n,\\
   t_d&=d/\sqrt n,\qquad v_d=(g_d-g_0)/\sqrt l.
 \end{split}
$$
Conditional on this prefix information each state $T^sY_d$
is Haar, all driven by the same fresh tail with multipliers
$3^{g_d}$. For any $g_d\ge g_b$ the relation is
$$
     T^sY_d=3^{g_d-g_b} T^sY_b+c,\qquad
         c=F_{w_d}(a)-3^{g_d-g_b}F_{w_b}(a),                     \tag{6}
$$
where $w_i$ denotes the prefix word of arm i. The intercept
is an ordinary integer since it is dyadic and integral at two.

Fix a sufficiently large constant C. Outside probability
$o(n^{-2})$ all $|d|\le n$ have
$$
      |p_d-s/2|\le C\sqrt{n\log n},\qquad
      F_{w_d}(0)\le n^{12}.
$$
This uses only the marginal binomial tails, the uniform
square-root moment as in PACKING, and a union bound.
Then $F_{w_d}(a)\le\exp(O(B))$ by (1) and the choice of cut.
Thus $\log(2+|c|/3^{g_d-g_b})=o(l)$ uniformly in (6).
We may use the pair approximation of FUSION (6) conditionally
with error $o(1)$ uniformly for pairs in bounded ranges of
$v_d,v_b$. Its proof gives the same error for the probability
of a tie by the horizon without fusion there.

## 3. The cloud of grades at the cut

Write $\lambda=1-\beta>0$ and
$f_\lambda(x)=\lambda^{-1/2}f(x/\sqrt\lambda)$.
We claim that on bounded rectangles in $(t,v)$ the measure
$$
           \frac1{\sqrt l}\sum_{|d|\le n}\delta_{(t_d,v_d)}
$$
differs in probability from the measure of density
$$
                        f_\lambda(z-t+\sqrt\beta\,v)              \tag{7}
$$
by $o(1)$ when tested against indicators of any fixed
rectangles. Thus even if $\beta=0$, any fixed open interval
in v has many arms with bounded t, with probability tending
to one. The statements concern joint probability over
a and the binary source.

Here is the required two-arm calculation. With
$\pi_s(r)=2^{-s}\binom sr$, uniformly for $|b|,|d|\le
3C\sqrt{n\log n}$, $b<d$, and central grades
$|r_i-s/2|\le C\sqrt{n\log n}$,
$$
 \begin{split}
  \Pr(p_b=r_1,p_d=r_2)
       &=\pi_s(r_1)\pi_s(r_2)(1+O(\eta_n))+O_A(n^{-A}),\\
  \eta_n&=\sqrt{(1+\log n+v_2(m))\log n/n}.
 \end{split}                                                     \tag{8}
$$
Given $Y_b$, the variable a is still independent with its
original law and $Y_d=3^hY_b+(1-3^h)a$ for $h=d-b$.
Put $e=v_2(3^h-1)+v_2(m)=O(\log n)+v_2(m)$.
The first e bits of $Y_d$ are then fixed. With u their
grade, the values of $T^eY_d$ form a progression of odd step
$$
               W=3^u(3^h-1)m/2^e
$$
in an interval of length $N W$ where $N=J/m+O(1)$ is the
number of allowed seeds. Use large positive representatives
throughout. By (1), (2) we have
$\log(N W)=\log M+o(n)$ and
$\log W\ll n^{1-\epsilon'}$ for some $\epsilon'>0$.
At horizon $s-e$ the time condition of PROGRESSIONS (1)
holds since $s\sim(\log M)/\nu$. Drop the modulus with
error $O_A(n^{-A})$ for any A. The terminal width
$$
       N W 3^{r_2-u}2^{-(s-e)}
          = N m(3^h-1)3^{r_2}2^{-s}
                       \ge \exp(\nu B/2)
$$
allows PACKING (5). Thus the conditional mass at $r_2$
is at least $\pi_{s-e}(r_2-u)-O_A(n^{-A})$.
Its mean conditional on just the first e bits of $Y_b$
is exactly that binomial mass by the odd multiplier and
the prescribed class of a. Hence the replacement by the
binomial has $O_A(n^{-A})$ error in mean absolute value.
This remains valid after multiplying by $1_{p_b=r_1}$.
The grade u is marginally binomial at length e. Except
with probability $O_A(n^{-A})$ it is within
$O_A(\sqrt{e\log n})$ of $e/2$. On this range Stirling
gives $\pi_{s-e}(r_2-u)=(1+O_A(\eta_n))\pi_s(r_2)$.
This proves (8), allowing the constant in the relative
error to depend on A.

To prove (7), first replace $z\sqrt n$ in the definition of
$v_d$ by a fixed real y with $|y|\le K\sqrt n$. For a bounded
rectangle, the expected mass is the corresponding integral
of (7) with $z=y/\sqrt n$, up to $o(1)$ uniformly in y.
Indeed the binomial local limit gives density $f_\lambda$
at $(p_d-s/2)/\sqrt n$ and the two meshes are $1/\sqrt n$
and $1/\sqrt l$. By (8) the variance is
$O(l^{-1/2}+\eta_n)$, as the diagonal contribution is
bounded by the mean divided by $\sqrt l$. Test y on a grid
of step $\delta\sqrt l$. A union bound works since
$$
          \sqrt{n/l}\,(l^{-1/2}+\eta_n)=o(1)
$$
by (1), (2). Between grid points enlarge and shrink the
v-interval by $\delta$ and use boundedness of the limiting
density. Send $\delta$ to zero, then K to infinity by
tightness of z. This proves (7) with the random center.
All these convergence-in-probability assertions persist
after first-bit conditioning, whose probability is one half.

For later use the fused mass outside bounded rectangles is
tight in the following sense. The expected number of d fused
with zero by n and with $|t_d|>K$ or $|v_d|>K$, divided by
$\sqrt l$, is $o_K(1)$ as $K\to\infty$, uniformly in the
limit. Indeed $|d|>3C\sqrt{n\log n}$ costs negligibly even
after summing through n by the two marginal final count tails.
For the remaining d use the marginal binomial tails to
drop exceptional prefix grades, then (8) for d and zero
in the appropriate order, omitting the single term $d=0$.
Given the prefixes, fusion requires a difference of final
l-letter counts of absolute size $|g_d-g_0|$, hence has
probability at most $4e^{-c v_d^2}$. Thus the desired
tail is bounded, up to $o(1)$, by the sum with mesh volume
$1/(n\sqrt l)$ in $(t_d,z,v_d)$ of
$$
           C' \exp\big(-c'[z^2+
                   (z-t_d+\sqrt{l/n}\,v_d)^2+v_d^2]\big).
$$
The positive quadratic form is uniformly coercive for
$0\le l/n\le1$, so the sum on the tails tends to zero.
## 4. From a finite mesh to the random interval

Write
$$
           U_n=(Q_n(X)-p_0-l/2)/\sqrt l .
$$
Consider finitely many mesh points in v including zero.
At each nonzero point take an arm with closest $v_d$
among $|t_d|\le 1$, resolving ties by smaller d.
Use arm zero at zero. By (7) these choices converge to
the mesh positions in probability. Indeed (7) gives
strictly positive mass to each fixed neighborhood with
$|t|\le1$, uniformly when z is bounded. Choices use only
prefix information.

Suppose the two extreme mesh positions in any chosen subset
including zero are $-a',b'$ with $a',b'\ge0$. Given typical
prefixes, the event that all those arms fuse with zero differs
from fusion of the two extremes with probability $o(1)$.
In fact, in each pair a tie without fusion by the horizon
has probability $o(1)$ by (6) and FUSION. Barring all
such exceptions, order of the final grades agrees weakly
with the initial order, since pair differences move by at
most one and crossing needs a tie. Equal final grades
force fusion.

For the two extremes, subtract the lower initial grade.
With initial gap D the diagonal mass at $(j,j)$ in the
comparison of FUSION (6) is
$$
       \pi_l(j)\Pr(B_l\le j-D)
            +\pi_l(j-D)\Pr(B_l>j),\qquad
                       B_l\sim{\rm Bin}(l,1/2).
$$
This is the expansion in [EDGE §5](../local/EDGE.md).
On the fusion event the central arm has this same final
grade up to the common initial shift, except for the
$o(1)$ exception above. Since
$D/\sqrt l\to a'+b'$ and the lower initial grade is
$g_0-(a'+o(1))\sqrt l$, the limiting subprobability
density of $U_n$ on simultaneous fusion is
$$
   f(u+a')\Phi(u-b')+ f(u-b')(1-\Phi(u+a')),                     \tag{9}
$$
where $\Phi$ has density f. This follows by the binomial
central limit theorem and is valid also with just zero
in the subset.

Formula (9) is precisely the density of U restricted to
$R-U\ge a'$ and $U-L\ge b'$ in (3). Indeed its mixed
derivative in $a',b'$ is
$4(a'+b') f(u+a')f(u-b')$, and it vanishes at either
infinite boundary. This also checks normalization of (3).
Thus the whole vector of mesh fusion indicators converges
jointly with $U_n$ to membership in
$$
                         [U-R,U-L]                               \tag{10}
$$
jointly with U, by inclusion-exclusion. The conditional
expectations of bounded continuous tests given the prefix
converge in probability to the corresponding fixed numbers.
Here we used only the uniform pair theorem on good prefixes
and convergence of the mesh positions.

Now test all arms in a fixed bounded rectangle with a bounded
continuous function of $(t_d,v_d)$. Round each v to a mesh
of spacing $\delta$. The corresponding proxy arm and the
original arm have starting gap at most
$(\delta+o(1))\sqrt l$ on good prefixes. By the same pair
law their conditional probability of failing to fuse with
each other by n is $O(\delta)+o(1)$. This follows by summing
the diagonal formula, or by the binomial maximum applied
to the gap of two independent binomials in its reflection
formula. Hence replacing each fusion indicator by the proxy's
costs $O(\delta)+o(1)$ in conditional expected absolute
error on prefixes where the scaled mass on the rectangle
is bounded by a fixed constant. Such bounds follow from (7).
There is no independence assumption between the arms.

For fixed mesh, (7) replaces each scaled count in its cells
by the integral of (7), also with a bounded continuous
test by uniform approximation there. The mesh computation
then gives (7) restricted to (10), jointly with U in the
limit $\delta\downarrow0$. The expected tail estimate of
§3 removes the rectangle. These arguments give convergence
also for the total mass. More explicitly, tightness of the
random finite measures follows from bounded mass in
probability and the tail estimate on successively larger
compact sets by Markov and the tightness criterion for
finite measures. Joint laws of finitely many bounded
continuous integrals determine the limit.

The center z converges to $\sqrt\lambda Z$ independently of
$(L,R,U)$, since the mesh law given the prefixes has the fixed
limit, and for each a the marginal prefix grade is binomial,
up to one prescribed bit under conditioning. The same limits
hold in probability over a for the conditional laws. Indeed
every prefix exception of probability $o(1)$ has conditional
probability $o(1)$ in probability over a. For bounded tests
the mesh replacement errors on the retained prefixes are
uniform, and the expected tail errors can be made arbitrarily
small before using Markov over a. The remaining integration
over z uses its conditional binomial law just noted.

Finally the sampled grade in (4) is
$z+\sqrt{l/n}\,U_n$ and the alternative grade is this quantity
minus $t_d$. In (7), changing variable from t to that
alternative grade y gives density
$$
                   \int_{U-R}^{U-L}
                    f_\lambda(y-\sqrt\beta(U-v))\,dv .
$$
This is exactly the density in (4). The replacement of
$\sqrt l$ by $\sqrt\tau$ has vanishing relative cost.
The length law follows from
$\int f(x)f(x+t)\,dx=e^{-t^2}/\sqrt\pi$.

## 5. Deterministic subexponential seeds and real endpoints

If $\log a=o(n)$ set $s=1$ and $l=n-1$. Now all first
parities agree, so $g_d-g_0=d$ and the conditional law on
any finite mesh in §4 follows exactly as there. Relation
(6) has normalized log height $o(l)$ since the first
affine output is at most $2a+1$. The count of arms in v
is deterministic with mesh $1/\sqrt l$ and $t_d=\sqrt{l/n}\,v_d$.
Instead of (7) use Lebesgue measure in v with $t=v$
in the limit. The Gaussian tail bound of §3 follows just
from the remaining-count requirement. Thus (10) and the
change to $y=U-v$ give (4) in this case too.

For either case let $j=\lfloor n^{1/4}\rfloor$.
At date $n-j$ the theorem (4) already proved applies
with the same parameters to relative error $o(1)$ in
the mass scale. In (1) replace $\tau$ by $\tau-j$ and
in (2) slightly decrease $\epsilon$ if necessary. The set
of d fused with zero there is contained in the final set.
The scaled sizes have the same continuous limiting law, so
their nonnegative difference tends to zero in probability.
This follows by taking joint subsequential limits, where
order and equality of the marginal laws force equality.
On the earlier set the additional j letters change all
grades by at most j, negligible at scale $\sqrt n$.
Consequently the earlier posterior and sampled grade can
replace the final ones in the weak limit.

The real affine state at $n-j$ is tight. Its seed term
tends to zero in probability by the binomial count tails
and $\tau\gg\sqrt n$, using the growth condition in (1),
or directly in the subexponential case. The intercept has
bounded square-root moment. Thus contraction in probability
of the remaining j-letter slope shows that the final
output differs by $o_{\Pr}(1)$ from those last j letters
applied to zero. Their law tends to V and they are
independent of the earlier observations. The errors just
used vanish in conditional probability in probability over
a as well, proving the claimed joint convergence.

## 6. Matching support and reciprocal weights

First establish the sharp uniform upper bound. For (1)
take the date
$$
                 t=\lceil(\log M)/\nu+B\rceil .
$$
For each $a\le 2M$ the seed contribution at t is at
most one except on probability $O(e^{-cB^2/n})$ by the
binomial tails. The intercept is at most $e^{\epsilon' B}$
except on probability $O(e^{-\epsilon' B/2})$ by its
square-root moment, where $\epsilon'>0$ is a small constant.
Let $H_0$ be a fixed large integer. As in PACKING §1 the
remaining fair path enters $[0,H_0)$ within $\lceil B\rceil$
further letters except with exponentially small probability
in B, choosing $\epsilon'$ small. All these exceptional
probabilities are smaller than every fixed inverse power
of n. Thus apart from $o(2^n/\sqrt\tau)$ outputs per seed
we may take the following common set in DYADIC_CORES notation,
using the exact denominator rule at the visit,
$$
         \mathcal K_n=\bigcup_{n-t-\lceil B\rceil\le j\le n}
                              K_{n,j}(H_0).
$$
Its intersection with I has size
$(\Pr(V\in I)/\sqrt\pi+o(1))2^n/\sqrt\tau$ by (3), (6)
there, since the lower index is asymptotic to $\tau$.
For $\log a=o(n)$ use any $M\ge a$ with $\log M=o(n)$
and the same argument with $B=n^{3/4}$ and $\tau=n$
when normalizing.

Let $D_n$ be the number of representations of the sampled
output. With the first bit wrong, and with expectation over
the word given a, exactly
$$
       \frac{\sqrt\tau}{2^n}|\mathcal U_n(a)\cap I|
        =\frac12\mathbb E\left[
             1_{F_w(a)\in I}\frac{\sqrt\tau}{D_n}
                                      \ \middle|\ a\right].       \tag{11}
$$
Every representation of such an output has the same
denominator and hence the same wrong first bit.
For a lower bound truncate the reciprocal on the right
at any fixed height. Use (4), independence of V and its
absence of atoms, then let the truncation grow. The Maxwell
reciprocal mean is $2/\sqrt\pi$. The resulting lower
limit in expectation over a coincides with the uniform
upper bound already proved. This proves (5) in $L^1$,
the symmetric difference assertion and uniform integrability
of the scaled reciprocals under the joint law with wrong
first bit.

In particular if one samples an output **uniformly among
distinct outputs of exact denominator** at the given seed
and then a representing word uniformly, (4) still holds
in probability over a with the limiting law biased by
$\sqrt\pi/(2(R-L))$. This follows from (11), truncation
using the uniform integrability and division by (5) on
the whole line. The limiting length now has density
$2t e^{-t^2}$ on $t>0$.
