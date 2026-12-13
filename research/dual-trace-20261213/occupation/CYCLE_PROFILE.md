# The distribution at one clock, including 1 and all cycle transitions

**Proposed written theorem.** We finish the single-clock description
of [SINGLE_CLOCK](SINGLE_CLOCK.md), using its notation and dependencies.
In particular $J_{n,g}$ is the density of $V+2^{-n}3^g U$ at
positive odd integers in the real and ternary product, with two
independent stationary arms. Put $\gamma=\log_2 3$,
$\omega=2-\gamma$. Use the shortcut T and next-odd map S.
The normalized real density of one arm is f.

## 1. Formula at 1

Write d for the natural density of the basin of 1, and
$\mathcal B$ for the positive odd integers outside this basin.
At first arrival at 1 from a positive odd x let $q(x)$ be
the number of odd departures, $\tau(x)$ the number of shortcut
steps and $u_x=x3^{q(x)}2^{-\tau(x)}$. Use the finite atomless
measure
$$
             \mu_1=\lim_{q\to\infty}
                    \sum_{q(x)=q}\frac1x\delta_{u_x}
$$
in the weak sense, of mass $(\omega\ln 2)d/2$, supported on
$[c,1]$ for some $c>0$. This is the first-arrival theorem of
[PR 229, ANNULUS §§1–3](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/ANNULUS.md),
with all its specified inputs. Its logarithmic density agrees
with the natural density by [EARLY_ARRIVAL §1](EARLY_ARRIVAL.md).

Define the continuous $\omega$-periodic function
$$
         F_1(v)=\sum_{l\in\mathbb Z}
             \int 2^{v-\omega l}u\, f(2^{v-\omega l}u)\,d\mu_1(u).
                                                                    \tag{1}
$$
It has mean $d/2$. For any $\log_2(10/3)<a<b<2$ uniformly in
integers $ag\le n\le bg$,
$$
 \boxed{\displaystyle
    J_{n,g}=F_1(n-\gamma g)\delta_1
        +S_*^g\big(\mathbf1_{\mathcal B}(x)\,
                         w_{2^{n-L_g(x)}}(x)\big)+o_{\ell^1}(1).}   \tag{2}
$$
The formula at 1 alone holds throughout
$\gamma<a<b<2$. The two terms are supported on disjoint sets.
The second, if nonzero, has mass bounded uniformly from below
by a positive constant depending only on the bad set. The
profile at 1 comes from the real marginal of the second arm.
The other term retains a ternary rotation. We do not assume
any nonconstancy of (1).

## 2. General cycle and an exact transition series

Let D be a point of a positive odd cycle C, of primitive
S-period p and corresponding shortcut time t. Write
$$
   \lambda=t/p,\qquad \Delta=t-\gamma p>0.
$$
Use q and $\tau$ at **first** arrival at D, allowing date zero.
The set of such x now means the entire odd basin of C.
Put $u_x=x3^{q(x)}2^{-\tau(x)}/D$. We use the analogous
measures
$$
   \mu_{D,q}=\sum_{q(x)=q}\frac1x\delta_{u_x}
              \ \Longrightarrow\ \mu_D,
       \qquad \|\mu_D\|=\tfrac12(\omega\ln 2)d_C,
$$
where $d_C$ is the natural density of the basin.
The support lies in $[c_D,1]$ with $c_D>0$, the masses are
uniformly bounded in q and the limit is atomless, by
[PR 229, SIDES §2](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/SIDES.md).
Define
$$
       F_D(v)=\sum_{l\in\mathbb Z}
               \int z_l(u)f(z_l(u))\,d\mu_D(u),\qquad
               z_l(u)=D u 2^{v-\Delta l}.                          \tag{3}
$$
This is continuous and $\Delta$-periodic. Indeed
$z f(z)\ll\min(z,1/z)$ gives uniform tail convergence on compact
intervals and the only possible discontinuities inside one
integral are at countably many u. Its mean is
$\omega d_C/(2\Delta)$ by unfolding the integral over one
period and using $\int_0^\infty f=1$.

Fix an integer residue $i\bmod p$ and real h with
$h+\lambda i\in\mathbb Z$. Set
$$
   K_{D,i}(h)=
       \sum_{q(x)\equiv i\bmod p}
               W_{h+\lambda q(x)-\tau(x)}(x).                      \tag{4}
$$
Only finite hits are included. This is a convergent nonnegative
series. For any fixed $\epsilon>0$, uniformly for all integers
$n\ge(\gamma+\epsilon)g$, put $i=g\bmod p$, $h=n-\lambda g$.
Then as $g\to\infty$,
$$
                 J_{n,g}(D)=K_{D,i}(h)+o(1).                       \tag{5}
$$
This includes bounded h, even exact equality of n with the
cycle clock. In the two unbounded limits the same function
satisfies
$$
 \begin{split}
  K_{D,i}(h)&=F_D(h+(\lambda-\gamma)i)+o(1)
                                         &&(h\to-\infty),\\
  K_{D,i}(h)&=\sum_{q(x)\equiv i\bmod p}
         w_{2^{h+\lambda q(x)-\tau(x)}}(x)+o(1)
                                         &&(h\to+\infty).
 \end{split}                                                       \tag{6}
$$
The argument of F in (6) agrees with $n-\gamma g$ modulo
$\Delta$. This gives (2) by SINGLE_CLOCK (3).

## 3. Positive indices and removal of the first-hit cutoff

By the stopped expansion LATE_ARRIVAL (4), the exact expression
for $J_{n,g}(D)$ is (4) with $q(x)\le g$ imposed. Indeed the
elapsed time is $\tau(x)+\lambda(g-q(x))$ whenever this
path reaches D on date g.

On each octave $X\le x<2X$ with $q(x)\equiv i\bmod p$
the values of $\tau(x)-\lambda q(x)$ number
$O_D(X^{1-\delta})$ for some absolute $\delta>0$. This
follows as in SINGLE_CLOCK (8), taking
$k=\lfloor\log_2 X\rfloor$. First hits by k use at most
$(1+k)^2$ pairs. Otherwise $(Q_k(x),T^k x)$ determines both
q and $\tau$, and these pairs satisfy the bound there.
It follows by exactly the proof of SINGLE_CLOCK (7) that
the weights $w_{2^{h+\lambda q(x)-\tau(x)}}(x)$ have uniformly
power-small tails on these x, with constants allowed to depend
on D. At nonnegative indices, (2) of that note replaces the
phase weights by $W_j(x)$ with a summable upper bound on the
total error over j. More explicitly,
$$
       \sum_{x>X}\sum_{j\ge0}|W_j(x)-w_{2^j}(x)|=o(1)
                                              \qquad(X\to\infty).
$$
Consequently the entire nonnegative-index sum is tight
uniformly in h. The part $q(x)>g$ vanishes uniformly as
$g\to\infty$, since each fixed x in the basin has finite q.
As $h\to-\infty$ the whole nonnegative part tends to zero.
As $h\to+\infty$ it gives the second line of (6), by (2)
there at each fixed x and tightness.

At negative indices put
$$
       r=\tau(x)-\lambda q(x)-h\ge1,\qquad
       z=\frac{x}{2^r}=D u_x 2^{h+(\lambda-\gamma)q(x)}.           \tag{7}
$$
We will show that for $r\ge R$ in this sum one can replace
$\beta_r(x)=W_{-r}(x)$ by $2^{-r}f(x/2^r)$ with **total**
error $O_{A,D}(R^{-A})$ for arbitrary A. This means an
error on the sum with the indicated first-hit constraint,
uniform in h,i and in an optional cutoff $q\le g$ or $q>g$.
It is not a total variation approximation for arbitrary
tests of x.

## 4. Trit removal with summable errors

For any interval I of $2^l$ consecutive positive integers,
any $1\le m\le l^{1/4}$ and any bounded function F with norm
at most one, we have
$$
      2^{-l}\sum_{\substack{x\in I\\x\ {\rm odd}}}
         \left(F(Q_l(x),T^l x,x\bmod3^m)
                       -\overline F(Q_l(x),T^l x)\right)
                                          \ll_A (1+l)^{-A}.        \tag{8}
$$
Here the bar averages the last argument over all residues.
To check this, repeat
[INVERSE_EXCESS §2](../labels/INVERSE_EXCESS.md) for odd
inputs only, with $b=\lfloor l/32\rfloor$ gaps,
$M=3^b$ and elapsed time $s\le4b$. Its binomial tail and
boundary removal cost exponentially little. For a given
$s,y=S^b x$ one has $x=2^s(y-Z_b)/M$, so $Z_b\bmod M$
is specified and the next m trits determine the last
argument by an affine permutation. Conditional on $s,y$
the other two arguments are fixed. In the count of words
use the difference between the joint mass of $(s,Z_b\bmod
3^{b+m})$ and its average over lifts modulo M. Each word
has probability $2^{-s}$. For each residue modulo M the
number of y in the replacement interval is at most
$1+2^{l-s}$. Thus the absolute error after summing against
F is bounded before normalization by
$$
     \sum_{s\le4b} 2^s(1+2^{l-s})
          \sum_{a\bmod 3^{b+m}}|\Delta p_s(a)|,
$$
using the notation there for subtraction of the lift average.
Use [RAPID_LAW §1](RAPID_LAW.md). In particular the estimate
uses no factor $3^m$ for the trit test.

Apply this with $l=\lfloor r/4\rfloor$ to replace the trits
in the profile of LAUNCH_PROFILE on
$2^{r/2}\le x\le 2^r r^B$. The initial cutoff costs
exponentially little by LATE_ARRIVAL (10), and the upper tail
costs any desired power of r by that estimate on taking B
large. The same is true for the comparison density f.
In this interval no hit of D is possible in l steps for
large r by the halving bound. Thus the test in (7) for
prescribed r, including the residue and any cutoff in q,
is determined by $(Q_l,T^l)$.

By RAPID_LAW §2 the profile $G_r$ of LAUNCH_PROFILE replaces
$B_r$ here with normalized summed absolute error smaller than
every inverse power of r, using Cauchy–Schwarz on this
polynomially enlarged range. Split into full intervals of
length $2^l$ and a possible remainder. Freeze the real
argument of $G_r$ on each at exponentially small cost by
LAUNCH_PROFILE (5). Its supremum is polynomial in r and
the trit depth is $\lfloor r^{1/20}\rfloor$, so (8) permits
replacing it by its trit average with arbitrary power accuracy.
Unfreeze and apply LAUNCH_PROFILE (3),(5) to replace that
average by f. To justify this last replacement on the grid,
the integral of the absolute difference is smaller than every
inverse power, and $G_r$ has the stated derivative bound.
For f use RAPID_LAW §3 at $L=\lfloor r/4\rfloor$ to compare
with the integral on each mesh cell of length $2^{-r}$,
discarding the exponentially small dyadic exclusions there.
The resulting per-r error is summable with every polynomial
weight. This proves the assertion after (7).

## 5. Summing fixed first-hit grades

For each fixed r the total contribution and its replacement
are finite by the tail bounds. After the replacement, summing
at grade q with (7) gives an integral of $z f(z)$ against
$\mu_{D,q}$, restricted to $r\ge R$ if that cutoff is in force.
It is bounded by
$$
                     C_D\,2^{-|h+(\lambda-\gamma)q|},              \tag{9}
$$
even with the cutoff, by the compact support and uniform mass.
This proves convergence of the series. It also proves negligible
cost for $q>g$ in (5), as
$h+(\lambda-\gamma)g=n-\gamma g\ge\epsilon g$. Indeed first
take R large to make the approximation error small. For the
finitely many $r<R$, tightness of the weights and the first-hit
cutoff give vanishing cost. This proves (5).

In either unbounded limit in h the part $1\le r<R$ vanishes
for fixed R, since each fixed x drops out and the weights are
summable. For $h\to+\infty$, (9) now removes all negative
indices up to an error tending to zero as $R\to\infty$.
For $h\to-\infty$, bounded values of $h+(\lambda-\gamma)q$
force $q\to\infty$. In this central range, $r\ge R$ becomes
automatic since $x/2^r$ is bounded and the smallest x at
first-hit grade q tends to infinity. Replace $\mu_{D,q}$
by $\mu_D$ with error tending to zero. This is uniform in
the bounded scale parameter. Indeed from any sequence take
a converging subsequence of that parameter and use weak
convergence with bounded integrands converging along every
convergent sequence of u outside the countable discontinuity
set at the limiting scale. Equivalently couple the normalized
laws by their inverse distribution functions on the unit
interval and apply dominated convergence. A zero limiting
mass is immediate. The omitted scales have uniformly small
sum by (9). As q runs through its residue, the parameter
runs in steps of $\Delta$, and extending the scale sum to
all integer steps costs $o(1)$ by (9). This proves (6).

## 6. Including the remaining odd line

For $n\ge(\gamma+\epsilon)g$ let $\mathcal C_\epsilon$ be
the union of the actual cycle states with
$\lambda_C\ge\gamma+\epsilon/2$. It is finite by
[ALL_TARGETS §1](ALL_TARGETS.md). On its complement,
uniformly in such n,
$$
   \left\|\mathbf1_{D\notin\mathcal C_\epsilon}J_{n,g}-
      S_*^g\left(\mathbf1_{\{S^g x\notin\mathcal C_\epsilon\}}
                         w_{2^{n-L_g(x)}}(x)\right)\right\|_1=o(1).
                                                                    \tag{10}
$$
Indeed if the endpoint lies outside the listed cycles, the
uniform bound (3) of ALL_TARGETS holds with slope at most
$\gamma+\epsilon/2$. This includes the simple segment of a
path eventually reaching a listed cycle, as long as it has
not entered that cycle. The negative-index part and the
nonnegative-index approximation therefore follow exactly
as in SINGLE_CLOCK §4. Each fixed x still present has
$n-L_g(x)\to+\infty$ along these indices. Combining (10)
with (5) gives the entire distribution in sum norm.

This description uses the unknown first-hit laws and the
true evolving integer states. It does not determine the
ordinary basin density independently or exclude any
nonstandard component.
