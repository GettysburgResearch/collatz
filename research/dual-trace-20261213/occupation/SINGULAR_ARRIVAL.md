# Resolving the odd-target excess into ternary residue classes

**Proposed written theorem.** Let $(R,Z)$ have the fair stationary
law on $\mathbb R\times\mathbb Z_3$ of [PHYSICAL_PAIR](PHYSICAL_PAIR.md),
with real density f. Fix
$$
       \log_2(10/3)<a<b<2,\qquad
       k\ge1,\qquad M=3^k,\qquad P=2\cdot3^{k-1}.
$$
For each $c\bmod M$, each nonnegative g and each integer n define
a direct probability test
$$
 \begin{split}
    \delta_{n,g}&=3^g 2^{-n},\\
    O^{\pm,c}_{n,g}
     &= M2^n\sum_{\substack{D\ge1\\D\ {\rm odd}}}
          \Pr\{0<\pm(D-R)<\delta_{n,g},\
              2^n(D-Z)\equiv3^g c\bmod 3^{g+k}\},\\
    A^{\pm}_{g,k}(c)&=\frac{P}{(b-a)g}
           \sum_{\substack{ag\le n<bg\\ n\equiv 2g\bmod P}}
                                                   O^{\pm,c}_{n,g}.
 \end{split}                                                        \tag{1}
$$
Endpoint conventions in the real interval do not matter. The
superscript + tests just **below** the integer, and the superscript
$-$ just **above**. The clock residue is part of the test.

Let $\mathcal B$ be the positive odd starts missing 1, let
$d$ be the ordinary density of all positive starts visiting 1, and
put $m=\sum_{x\in\mathcal B} f(x)$. For every fixed k, uniformly in c,
$$
     A^+_{g,k}(c)=d/2+B_{g,k}(c)+o(1),\qquad
     A^-_{g,k}(c)=B_{g,k}(c)+o(1)\qquad(g\to\infty).                 \tag{2}
$$
Here $B_{g,k}$ is nonnegative. It has average m both on the
entire residue grid and on its units. For each g,k there is a set
$E_{g,k}$ of at most $CM/\sqrt k$ residues such that
$$
      \frac1M\sum_{c\notin E_{g,k}} B_{g,k}(c)
                                    \ll \frac{\log(2k)}{\sqrt k}.   \tag{3}
$$
The constants in (3) are absolute. The order of limits in (2)
is important. For example the upper-side test converges in
probability to zero over uniform c as first g then k tend to
infinity, even if positive integers missing 1 exist.

There is a two-arm version of the lower-side test. For each
**unit** c choose any fixed outermost-first word u ending at its
k-th one, of length l, with $C_u/2^l\equiv c\bmod M$. Such a word
always exists. At each gap one may arrange $2^j c\equiv1\bmod3$
and, until the final gap, that $(2^j c-1)/3$ stays a unit, by
the powers of two modulo nine. Let $U_u$ have the fair stationary
law conditioned on that prefix, independent of $(R,Z)$. Replace
$O^{+,c}_{n,g}$ by the sum over the same odd positive D of the
continuous density of
$$
                        (R,Z)+2^{-n}3^g U_u
$$
at $(D,D)$. The first formula of (2) still holds, with exactly
the same $B_{g,k}(c)$.

In particular a sufficient and necessary condition for universal
convergence is
$$
 \boxed{\displaystyle
    \liminf_{k\to\infty}\frac1{\sqrt k}
          \liminf_{g\to\infty}\max_{c\bmod M,\ 3\nmid c}
                                  A^+_{g,k}(c)=0 .}                 \tag{4}
$$
The minus test and the conditioned two-arm test have the same
criterion. A second moment version replaces the maximum by the
mean square on units, retaining the divisor $\sqrt k$. These
criteria follow from (2)–(3) and strict positivity of f, by the
maximum bound or Cauchy–Schwarz on the exceptional set. More
explicitly, if $m>0$ then for all sufficiently large k at least
$m/2$ of the **normalized unit mass** lies on those exceptional
residues, and their relative number is $O(1/\sqrt k)$. The
small-maximum or small-moment bound is open.

The concentration in (3) uses the compression argument of
[PR 229, Symbolic63Singular §2](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/symbolic/Symbolic63Singular.md).
Here it is applied simultaneously over all odd integers, with a
separately rotated trit observation at each integer. Other inputs
are [EARLY_ARRIVAL](EARLY_ARRIVAL.md), [LATE_ARRIVAL](LATE_ARRIVAL.md)
and their dependencies. The direct tests do not require the
integer local limit used for the conditioned two-arm version.

## 1. A finite conditional measure and the concentration bound

At an odd positive integer x use the ternary conditional
probability $\nu_x$ of $x-Z$ at $R=x$, specified as in
Symbolic63Singular §1. Explicitly for every residue z,
$$
 f(x)\nu_x(z\bmod M)
    =3^{-k}\!\!\!\sum_{\substack{v\ {\rm stopped\ at\ one}\ k\\
                        x-C_v/2^{|v|}\equiv z\bmod M}}
                       f\big((2^{|v|}x-C_v)/3^k\big).               \tag{5}
$$
Stopping at one k means stopping at the k-th one in the
outermost-first order. The right hand side is supported on
positive real arguments of f. Its sum over z equals f(x) by
the pointwise stopped density equation in LATE_ARRIVAL §2.
The same equation gives consistency of these probabilities in k.
The real density for each fixed ternary class of Z is continuous
at x. Indeed the terms of its stopped sum satisfy continuity
there since $(2^{|v|}x-C_v)/3^k$ has odd numerator and odd
denominator, so is nonzero and is either an integer or a
nondyadic rational. Use the continuity assertions in
[PR 229, DENSITY](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md).
The full sum f is continuous there, so positivity controls all
tails in a neighborhood by taking a sufficiently large finite
partial sum first.

Let S be the next-odd map and $L_g(x)$ its elapsed shortcut time
as in LATE_ARRIVAL. Put
$$
       B_{g,k}(c)=M\sum_{x\in\mathcal B} f(x)\,
                 \nu_x\{z:2^{2g-L_g(x)}z\equiv c\bmod M\}.         \tag{6}
$$
This has grid mean m. By (5) at $k=1$,
$f(x)\nu_x(3\mathbb Z_3)=(S_* f)(x)/3$, since precisely the
integral odd predecessors contribute. Averaging (6) over units
thus gives the total of $(3 f-S_*f)/2$ on $\mathcal B$, again
m by invariance. These assertions also hold with arbitrary
unit multipliers in place of the displayed powers of two.

We prove (3) for any such multipliers $u_x$, even if the sum
includes an arbitrary subset of the positive odds. Use rational
shortcut iteration from $p/M$, $p\ge1$ integral, with numerator
parity. Let $A(p)$ be the time to finish k odd departures and
end at the next odd state, with any initial halvings included,
and $Y(p)$ that state. It is a positive odd integer because the
denominator has been absorbed. The summands of (5) correspond
exactly to positive odd p with $Y(p)=x$. Indeed
$p=2^{|v|}x-C_v$ has initial odd parity and the word is forced
chronologically by successive reductions modulo two. Conversely
any such p gives a stopped word with $A(p)=|v|$. Its recorded
pair is
$$
           (Y(p),\,u_{Y(p)}\,2^{-A(p)}p\bmod M).                   \tag{7}
$$
Its weight in the normalized histogram is $M^{-1} f(p/M)$.

Use all integral $1\le p\le M$ to form (7), including even p.
For each distinct pair choose a representative of minimal A.
It must be odd by removing a halving. If $p/M$ and $p/M+1$
merge with equal counts by $\lfloor k/4\rfloor$ steps, they
have the same $A,Y$ since both finish later. Then $(p+M)/2$
is an integer at most M giving the same pair with A decreased
by one. Thus these representatives are all merger failures.
By the [counted merger estimate](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md)
as used in TWO_PROFILE §1, the failure proportion on any M
consecutive p is $O(1/\sqrt k)$. Multiplication by $M^{-1}$
permutes the binary classes, agreement depends only on the low
$\lfloor k/4\rfloor$ bits, and the incomplete period costs
$O(2^{k/4}/M)$. Enlarge constants for small k. Take $E_{g,k}$
to be the second coordinates of the resulting $O(M/\sqrt k)$
pairs.

For $jM<p\le(j+1)M$ compare to $p-jM$ in j successive shifts
of size M. A successful comparison retains the entire pair.
The failure fraction is $O(\min(1,j/\sqrt k))$ by summation.
Since $f(p/M)\ll(1+j)^{-2}$, the remaining normalized weight
is at most
$$
         C\sum_{j\ge1}(1+j)^{-2}\min(1,j/\sqrt k)
                                     \ll \frac{\log(2k)}{\sqrt k}.
$$
This proves (3).

## 2. Positive indices for the direct tests

Let $U^{\pm,c}$ have independent coordinates, real uniform on
$(0,1)$ or $(-1,0)$ according to the sign, ternary Haar on
$c+M\mathbb Z_3$. The sums in (1) are exactly sums of densities
of $(R,Z)+2^{-n}3^g U^{\pm,c}$ at $(D,D)$, by the real interval
length and ternary volume. These densities are continuous since
R has no atoms. Put $W^{\pm,c}_j(x)$ for this density with
$g=0,n=j$ at positive odd x. The stopped formula gives
$$
               O^{\pm,c}_{n,g}
                =\sum_{x\ge1,\ x\ {\rm odd}}
                         W^{\pm,c}_{n-L_g(x)}(x).                 \tag{8}
$$
Indeed stop the stationary arm on its g-th one. Its probability
$2^{-|v|}$ cancels the corresponding volume factor as in
LATE_ARRIVAL (4). The incoming trit condition forces
$x=(2^{|v|}D-C_v)/3^g$ to be integral and the parity word
is that of x. It is odd and positive because nonpositive
integers stay nonpositive. This also follows directly by
countable conditioning in (1), with nonnegative summands.

By continuity in §1 and the direct interval formula, as
$j\to+\infty$,
$$
   W^{\pm,c}_j(x)=M f(x)\nu_x\{z:2^j z\equiv c\bmod M\}+o(1).
                                                                    \tag{9}
$$
For fixed k the error tends to zero in sum norm over odd x.
Indeed the relevant densities are bounded by f before the
restriction and factor M, giving the summable bound
$O(M(1+x)^{-2})$ for the weights and the comparison.

On the standard basin $L_g(x)=2g+O_x(1)$, so each fixed good x
eventually has no terms with $j=n-L_g(x)\ge0$ in (1). For
$x\in\mathcal B$ each odd step has $3y+1\le(10/3)y$, giving
$$
                      L_g(x)\le g\log_2(10/3)+\log_2 x .
$$
Thus for each fixed bad x the index j tends to infinity
uniformly on the tested interval, with residue
$2g-L_g(x)\bmod P$. Summing (9) on the clock progression
with the normalization of (1), then using the summable tail,
gives precisely (6) up to $o(1)$ for the nonnegative indices.

## 3. A clock residue for the negative indices

For a standard-basin start x put
$$
             \kappa(x)=\tau(x)-2q(x),
$$
where $\tau,q$ count respectively raw shortcut steps and odd
departures to the first visit to 1. On these hits the residues
of $\kappa$ modulo P have equal ordinary densities $d/P$.
To prove it take $z^P=1$ and use
$H(u)=2^{-u}\sum_{1\le x<2^u,\ {\rm hit}}z^{\kappa(x)}$.
As in EARLY_ARRIVAL §1 the trit estimate gives
$$
       H(u)=\tfrac z2 H(u-1)+\tfrac{z^{-1}}2 H(u+\gamma-1)
                                         +O_A(u^{-A}),             \tag{10}
$$
where $\gamma=\log_2 3$. In fact the update from an even input adds one to
the clock difference, and the step from an odd input subtracts one. The trit comparison is legitimate because
a prefix of h prescribed raw steps contributes $h-2Q_h$ to
$\kappa$ before any visit. Each subsequential translate limit
H of (10) satisfies $H(u)=z^{-2}H(u+\gamma)$ by iteration
and binomial translation. Hence $H(u)=zH(u-1)$, giving the
two periods P and $P\gamma$. The limit is constant and vanishes
for $z\ne1$. For $z=1$ the limit is d by ordinary density.
Remove the even inputs by $\kappa(2x)=1+\kappa(x)$ to obtain
$d/(2P)$ for odd hits in each class, measured against all starts.

For $r\ge1$ and the direct tests put
$\beta_r^{\pm,c}(x)=W^{\pm,c}_{-r}(x)$. On every fixed
proportional interval $\epsilon 2^r\le x<C2^r$, away from a
fixed arbitrarily small neighborhood of $x/2^r=1$, we have
uniformly
$$
  2^r\beta_r^{+,c}(x)
      =\mathbf1_{x<2^r}\rho_k(x-2^r c)+o(1),\qquad
  2^r\beta_r^{-,c}(x)=o(1).                                        \tag{11}
$$
Indeed the ternary test uses $Z\equiv x-2^r c\bmod M$ and
the real restriction differs from the indicated constant
test only on R exceeding a fixed multiple of $2^r$.
The functions on the left are bounded by M and the normalized
mass above $x>Y2^r$ for $Y\ge2$ is $O_k((Y2^r)^{-1})$ by
the tail of R and at most $1+2^r$ integers per interval at
each R. Thus the small omitted neighborhoods have negligible
limiting cost as their widths tend to zero.

In testing odd hits, their $\kappa$ residues and their q
concentration, the periodic factor in (11) may be replaced
by its mean one. Indeed use the counted translation of
EARLY_ARRIVAL §2 with a uniform even shift modulo M. The
merger happens before the first visit, and equality of the
raw time and count then gives equal $\kappa$ as well. Thus
the plus weights have odd hit mass $d/(2P)+o(1)$ in each
residue class, with $q=r/(2-\gamma)+o(r)$ in measure on
the finite hits. The minus weights have negligible total
positive mass.

Here is the negative-index summation explicitly. Restrict to
$r\le 100g$, since for $r>100g$ one may discard $x>2^{1.1r}$
by the tail just proved, and on the rest $L_g(x)>r$ requires
at most g ones in the first r parities. The binomial bound
and the supremum estimate in (11) give an exponentially small
sum there over all such r. For $r/g\to v>0$, if x has not
visited 1 by the g-th next-odd step then
$$
                 L_g(x)-r\le g\log_2(10/3)+\log_2(x/2^r).
$$
Consequently these x carry negligible mass in the indicated
n range by tightness. On the other starts
$L_g(x)-r=2g+\kappa(x)-r$. The log identity in EARLY_ARRIVAL
(7) and clock concentration show this divided by g tends to
$2-v$ in the tested measure on hits. The constraint $q\le g$
costs negligible hit mass if $v<2-\gamma$ and leaves negligible
mass if $v>2-\gamma$. The congruence on n is exactly
$\kappa(x)\equiv r\bmod P$. It follows as in EARLY_ARRIVAL
§3 by bounded convergence in v that the limiting contribution
in the plus case is
$$
             \frac P{b-a}\int_{2-b}^{2-a}\frac d{2P}\,dv=d/2.
$$
The minus case costs zero in the limit. This proves (2) for
the direct tests.

## 4. Retaining a specified stationary prefix

Use the fixed u from the statement. The continuous densities
exist by expanding a finite number of letters of either arm
until their remaining binary scalings agree, then applying
PHYSICAL_PAIR as in LATE_ARRIVAL §1. They are bounded by
$2^l$ times the unconditioned densities, first almost
everywhere and then everywhere by continuity. In particular
the stopping remainders for (8) vanish by the same domination.
Use $W^u_j$ for the corresponding weights.

### Negative indices

For $r\ge l$ the weights $\beta_r^u=W^u_{-r}$ have the formula
$$
     \beta_r^u(x)
      =2^{l-r}\sum_{\substack{|w|=r\\w\ {\rm starts\ with}\ u}}
                                      h_{q(w)}(x-C_w).
$$
They are dominated by $2^l\beta_r$ in the notation of
EARLY_ARRIVAL. The proof of LAUNCH_PROFILE (2) gives the
same result for $2^r\beta_r^u$ with the profile of that note
conditioned on the initial word u of **the first endpoint**
in its (1). Here are the required checks. Replace the word
expectation in its §3 by conditional expectation on this
event. The squared circle norm in its (7) is at most $2^{2l}$
times the old one by fixed-count distinctness. Count tails
and the exceptional probability of too few ones cost at most
$2^l$ times the original bounds. The remaining real tail of
the r letters is still independent with original marginal f.
The truncation of its §2 now uses a prefix longer than l for
large r, so conditioning multiplies the density and discarded
event upper bounds by at most $2^l$. The translation comparison
after conditioning on the longer prefix still uses f, exactly
as in that proof. The new real marginal before truncation is
$$
             f^u(t)=2^l3^{-k} f((2^l t-C_u)/3^k),
$$
which has the same boundedness, integrability and translation
properties for fixed u. These observations prove the asserted
conditional comparison including its real trit average and
derivative bounds.

Thus the counted translation argument of EARLY_ARRIVAL §2
applies to $\beta_r^u$ and to the $\kappa$ residue as in §3.
The real marginal $f^u$ is supported on the positive axis and
has integral one. Tightness and the bounds needed for
$r>100g$ follow by domination by $2^l\beta_r$ and
LATE_ARRIVAL (10). This proves the same $d/2$ contribution.

### Nonnegative indices

We show for each fixed residue $j_0\bmod P$ that
$$
   \frac P N\sum_{\substack{0\le j<N\\j\equiv j_0\bmod P}}
               W^u_j(x)
        \ \longrightarrow\
          M f(x)\nu_x\{z:2^{j_0}z\equiv c\bmod M\}                \tag{12}
$$
in sum norm over positive odd x. Expand $j+l$ letters v of
the first arm, writing $q=q(v)$, $b_0=\min(q,k)$. As in
LATE_ARRIVAL §1 we obtain the sum over all v of
$$
        \mathbf1_{D\in\mathbb Z}\,h_{|q-k|}(D),\qquad
                 D=(2^{j+l}x-C_v-C_u)/3^{b_0}.
$$
For fixed q and positive D the pair $(v,x)$ occurs at most
once in this expression across all j. Indeed
$y=(3^{b_0}D+C_u)/3^q$ has odd denominator, its parities
are forced chronologically and the arrival at an odd state
with q departures determines the date. This is the injection
in LATE_ARRIVAL (8) with this rational y. Thus all $q<k$
terms cost $O_k(1)$ before dividing by N, and for $q\ge k$
we may replace $h_{q-k}(D)$ by
$$
              3^{k-q}\rho_m(D)
                        f\big((3^k D+C_u)/3^q\big)                 \tag{13}
$$
with limiting sum-norm error zero as first $N\to\infty$ then
$m\to\infty$. In fact (7) there gives this for $C_u=0$
in (13). For fixed m the bounded weight $\rho_m$ and Riemann
integrability of f on compact intervals, with its decaying
envelope, let us displace the grid by the fixed fraction
$C_u/3^k$ of its mesh. The normalized sum of the absolute
changes tends to zero as $q\to\infty$, by upper and lower
Riemann sums on a bounded interval and truncation of the
tails. This includes the finitely many new nonpositive D
with positive shifted argument. We include them when using
(13). The injection still holds there since that argument
is positive. Summing the errors over $q\le N+l$ gives the
claim.

For fixed m the expression after replacement differs by
$o(1)$ in sum norm as $j\to\infty$ from
$$
  M f(x)\int
    \mathbf1_{2^j z\equiv c\bmod M}\,
    \rho_m\big((2^{j+l}z-C_u)/3^k\big)\,d\nu_x(z),                 \tag{14}
$$
where the integrand is taken as zero off the indicated class.
Indeed on reaching $k+m$ ones in v the trit arguments are
settled. At fixed x the remaining real terms of the expansion
of f sum to their stopped weights by the pointwise density
equation. The contribution not yet reaching that count in
either sum is bounded by $M3^m$ times the corresponding
remaining mass of f at x. This tends to zero in sum norm by
the stopped expansion and summability of f on positive odds.

The integrand in (14) is periodic in j modulo
$2\cdot3^{k+m-1}$. On the progression $j\equiv j_0\bmod P$
its indicator is fixed. When this indicator is one, z is a
unit since c is. The units $2^{j+l}z$ run through all lifts
of $C_u\bmod M$ uniformly over the period, by the order of
two modulo powers of three. Hence $\rho_m$ has period mean one
there. This proves (12) after the two limits.

Finally (12) implies Cesàro tightness and allows either
endpoint of a partial sum on the progression to vary between
zero and $bg$ with error $o(g)$ on a fixed x. Apply (8) with
these weights. The index $j\equiv2g-L_g(x)\bmod P$ may vary
with g, but there are only P choices. Exactly as in §2 the
nonnegative-index contribution is (6) up to $o(1)$, proving
the conditioned version.

The concentration estimate compares phase tests of the
integer targets against the trit grid. It cannot be applied
to a trit residue chosen after inspecting the trajectory as
if that residue were independent and uniform.
