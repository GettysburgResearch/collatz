# First arrival at a maximal-scale trit address

**PROPOSED written theorem.** Run the unrestricted affine walk
from a positive integer a using chronological fair bits,
$F_e(x)=(3^e x+e)/2$. Write $Y_j$ for the result after j bits.
Consider the countable exceptional set
$$
             \mathcal A=\{F_v(-1): v\text{ any finite word}\}.
$$
By [MAXIMUM (2)](MAXIMUM.md) these are exactly the trit addresses
y with
$$
             S(y)=\lim_{k\to\infty}(2/3)^k W_k(y)>0 ,
$$
where $W_k$ is the fair geometric density at trit depth k.
In particular $W_k(y)\to\infty$ on that set. It is absorbing
under both affine letters. Write $H(a)$ for its first arrival
date. This is a random walk with unrestricted letters, distinct
from the deterministic shortcut used to define ordinary escape.

## 1. Results

Use $\nu=\log 2-(\log3)/2$. For every positive integer a and
$0<r<3/2$,
$$
 \boxed{\displaystyle
  H(a)\ge\log_3 a,\qquad
  \Pr(H(a)>n)\ll_r
       \left(\frac{\log(2+a)}n\right)^r\qquad(n\ge1).}            \tag{1}
$$
In particular $\mathbb E H(a)\asymp\log(2+a)$.

Now take a uniform integer a in $[M,2M)$ independent of the
letters, with $M\to\infty$. One may use any subinterval of
integer length $J=M^{1-o(1)}$ there and prescribe any
one class modulo m with $\log m\le(\log M)^{1-\epsilon}$
for some fixed $\epsilon>0$. Write $t=(\log M)/\nu$. Then
$$
 \boxed{\displaystyle
        \frac{t}{H(a)}
             \ \Longrightarrow\ {\rm Beta}(3/2,1/2),
   \qquad
        \mathbb E H(a)\sim 2t .}                                 \tag{2}
$$
More explicitly the limiting density on $0<x<1$ is
$(2/\pi)\sqrt{x/(1-x)}$. For $0<p<3/2$,
$$
       \mathbb E (H(a)/t)^p\longrightarrow
         \frac{\operatorname{B}(3/2-p,1/2)}
                   {\operatorname{B}(3/2,1/2)},
$$
with $\operatorname B$ the beta integral. These moments
diverge in the limit at $p\ge3/2$. The limit (2) averages
over a. We do not claim the same law at every large a.

All statements hold if the first bit is fixed to one.
For the trit operator of [GRAM](GRAM.md),
$$
                P h(x)=\sum_{g\ge1}2^{-g}h((3x+1)/2^g),
$$
take $H_P(a)$ to be the first date in $\mathcal A$ under
the associated Markov chain. Then (1)'s probability bound
holds also for $H_P(a)$, and (2) with all the stated moments
holds with $2H_P(a)$ in place of $H(a)$. In particular the
mean number of gaps for arrival in this experiment is
asymptotic to $(\log M)/\nu$.

For the canonical pointwise representative $D=\liminf_k W_k$,
for each positive integer a we have $P^j D(a)=+\infty$
for all sufficiently large j. Indeed the probability of being
in $\mathcal A$ tends to one by (1). This concerns exceptional
addresses in the Haar-norm convergence of GRAM.
That convergence alone gives no pointwise evaluation here.

**Inputs.** We use [MAXIMUM](MAXIMUM.md) for the trit
interpretation. The probabilistic results use the two-arm
law and true-fusion estimate of [FUSION §4](../probe/FUSION.md),
the one-sided comparison [PACKING (5)](PACKING.md),
[PROGRESSIONS (1)](../local/PROGRESSIONS.md), and common
grids from [PR 232, DYADIC_CORES](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/grid/DYADIC_CORES.md).
We use the small-class argument of
[PR 230, MAXWELL](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/MAXWELL.md)
in §7 only, for (1) and convergence of the moments.

## 2. Encoding a hit

For any finite set of integers E put
$$
          \mathcal Y_n(E)=\{F_v(b):b\in E,\ |v|=n\}.
$$
For any integer a an n-letter output in $\mathcal A$ belongs
to $\mathcal Y_n(\{-1\})$. Indeed $-1$ has legal first letter
one, which fixes it. Remove the initial ones in any
representation from $-1$. The remaining length is exactly
the exponent of the reduced denominator, as a wrong branch
starts that exponent at one and both letters increase a
positive exponent by one. Hence the remaining length is
at most n and one may pad at the start by ones. Thus
$$
                 \{H(a)\le n\}
                   =\{Y_n\in\mathcal Y_n(\{-1\})\}.
$$
At a hit $a2^{-n}\le Y_n\le(3/2)^n$, the upper bound
following for example by starting the comparison at zero
and taking all ones. This gives the lower bound in (1).

In fact (2) also holds for the first date with
$Y_n\in\mathcal Y_n(E)$ for **any** nonempty set of integers
$E\subset[-V,V]$ with $V=M^{o(1)}$, $V\ge1$. Membership
persists at later dates by adjoining the same new letter.
For the moment assertions below one can take $-1\in E$.
We prove the distributional assertion in this generality.

As in [POSTERIOR §2](POSTERIOR.md), take binary Haar X and use
its shortcut parity word as the letters, with
$T(2v)=v,\ T(2v+1)=3v+2$, $Q_s$ counting odd departures.
Set $Z=X-a$. Use one arm for each pair $(b,d)\in E\times
\mathbb Z$, with initial point $b+3^d Z$ and initial grade d.
At date s its grade is
$$
                g=d+Q_s(b+3^d Z).
$$
A class at a date consists of all arms of identical grade
and state. Call their agreement fusion, which is permanent.
The center starts at X with grade zero. Membership at n
means precisely fusion with some arm by n. Indeed substituting
$Z$ for a common variable, the center and arm n-step formulas
at equal grade g have common slope $3^g2^{-n}$ on Z and
intercepts $Y_n$ and $F_v(b)$ for the arm word v. Conversely
given such equality take $d=Q_n(X)-Q(v)$ with $Q(v)$ the
number of ones. The required arm formula on Z is then
integral at two, so v is that arm's actual parity word by
the denominator rule.

## 3. Counting the classes of candidate arms

First consider only the arms, without the center. Suppose
$Z$ is Haar, or Haar with one prescribed low bit,
$s\to\infty$, $\log V=o(s)$. We claim, uniformly in E, that
for every fixed real $x<y$,
$$
 \boxed{\displaystyle
  \Pr\{\text{no arm grade }g\text{ with }
           x<(g-s/2)/\sqrt s<y\}
                     \longrightarrow \operatorname{erfc}(y-x).} \tag{3}
$$
Here $\operatorname{erfc}(v)=(2/\sqrt\pi)\int_v^\infty
e^{-u^2}\,du$. For a precise count at fixed integer g there
is a useful identity. Each $z\in\mathcal Y_s(E)$ gives one
class of grade g exactly when
$$
                      3^g Z\equiv -2^s z\bmod 2^s.                \tag{4}
$$
Indeed for each representation of z take $d=g-Q(v)$ and
use integrality as above. All these representations at
that grade give the same state, and distinct z give
different states. Each class at grade g is accounted for.
Let $N_s(g)$ count these classes. We shall use the bound
$$
                   \mathbb E N_s(g)
                      \le (2/\sqrt\pi+o(1))/\sqrt s               \tag{5}
$$
uniformly in g. For Haar Z equation (4) weights each output
by $2^{-s}$. With one low bit fixed, it weights the outputs
of matching parity of $2^s z$ by $2^{1-s}$, and the others
by zero.

Here are the support estimates proving (5). The outputs
of exact denominator $2^s$ number at most
$(1/\sqrt\pi+o(1))2^s/\sqrt s$ by DYADIC_CORES (1) for
nonnegative seeds. The same bound holds with **all signed**
seeds up to V in absolute value in their union. For the
negative ones, while the state remains negative its absolute
square root killed on exit contracts in expectation by
$\rho=(1+\sqrt3)/(2\sqrt2)<1$, since the affine correction
can only reduce the negative part. Take
$\log V+\log s=o(k)$ with $k=o(s)$. At date k, among paths
still negative, the probability of magnitude at least $1/3$
is at most $\sqrt{3V}\rho^k$. Otherwise the first subsequent
one enters $[0,1)$, except with probability at most $2^{-k}$
of all zeros over the next k dates. An earlier exit from
the negative half-line also enters $[0,1)$. Hence apart
from $o(2^s/\sqrt s)$ words even after summing these
exceptions over seeds, the negative seeds' outputs of
exact denominator $2^s$ are in
$\bigcup_{s-2k\le j\le s}K_{s,j}(1)$ of DYADIC_CORES.
For all nonnegative seeds use the same argument with
first visit to $[0,H_0)$ for a large fixed $H_0$ and
the contraction in §1 of PACKING. Thus one common union
of grids with $H_0$ suffices, with the stated size bound
by DYADIC_CORES (3), (6).

For denominator $2^{s-j}$ with $1\le j\le k$, the first
j letters are legal and their possible states have
magnitude bounded by $2^j(V+1)$. Use the exact denominator
bound just proved with length $s-j$ and this new
subexponential seed bound. Summing geometrically in j
gives $(1/\sqrt\pi+o(1))2^s/\sqrt s$ as an upper bound
for this part too. Larger j cost at most
$O((V+1)2^{s-k})$ by the legal prefix rule. This proves
(5), also with either prescribed bit.
## 4. A finite mesh gives the full count

To prove (3) fix **one** $b\in E$ and a mesh
$z_i=i\delta\in[-K,K]$, with $K/\delta$ integral. Use the
arms $d_i=\lfloor z_i\sqrt s\rfloor$ of this b. At fixed
mesh, the probability that any pair ties without fusion
by date s tends to zero by FUSION §4. Indeed for $d_j>d_i$
the two sources have the form $X',3^{d_j-d_i}X'+c$ with
$c=(1-3^{d_j-d_i})b$ and
$\log(2+|c|/3^{d_j-d_i})=o(s)$. With one bit of Z given,
discard the common known first parity first. The new pair
has the same slope and intercept
$(1-3^{d_j-d_i})F_e(b)$ for that parity e, still integral
and with the same log bound, on fresh Haar tails.
Consequently the mesh's final grades are ordered up to
probability $o(1)$, since a crossing must first pass through
equality.

For two consecutive mesh positions $z,z+\delta$ the joint
law of the two scaled final grades $u,v$ on the event of
distinct classes converges to the measure on $u<v$ of density
$$
 k_\delta(z;u,v)=
    f(u-z)f(v-z-\delta)-f(v-z)f(u-z-\delta),\qquad
              f(x)=\sqrt{2/\pi}\,e^{-2x^2}.
$$
This is the killed binomial pair in FUSION (6) by the
central limit theorem. For the number of distinct mesh
classes ending in the scaled interval I, count the first
mesh point if it ends there, then each new point ending
there whose class differs from its predecessor. This is
exact on the ordering and true-fusion event just described.
The first point has limiting position distributed as
$-K$ plus a variable of density f. Thus, sending s to
infinity, then $\delta$ to zero and K to infinity, the
limiting expected number for a bounded interval I is
$$
   \int_{v\in I}\int_{u<v}\int_{\mathbb R}
               4(v-u)f(u-z)f(v-z)\,dz\,du\,dv
                               =\frac{2|I|}{\sqrt\pi}.            \tag{6}
$$
Here $k_\delta/\delta$ tends to the integrand by differentiation.
The Riemann limit at fixed K follows from Gaussian domination
including the differentiated kernels. For the last equality
use $\int f(u-z)f(v-z)\,dz=e^{-(v-u)^2}/\sqrt\pi$.

By (5) the upper limit for **all classes** in that interval
is no larger than (6). The number of additional classes
is nonnegative, so the probability of even one extra
class vanishes in these iterated limits. This step is
important since presence of a single class would invalidate
a claim of emptiness.

The mesh misses $(x,y)$ exactly when the extreme mesh points
are both on one side or some consecutive pair straddles it,
up to the vanishing ordering error. In the same limits the
extreme exceptions vanish, while the sum of the straddling
probabilities tends to
$$
    \int_{u\le x,\ v\ge y}
           \frac4{\sqrt\pi}(v-u)e^{-(v-u)^2}\,du\,dv
                       =\operatorname{erfc}(y-x).
$$
This gives (3). The choice of open or closed endpoints
makes no difference by (5). These probabilities converge
uniformly when the endpoints vary over compact sets, by
a finite grid and the same expected count bound on
short intervals.

## 5. Position of the center at the cut

Fix $u>1$ and take $n=\lfloor u t\rfloor$. Take
$s=\lfloor t-B\rfloor$, $l=n-s$, where
$$
          \sqrt{t\log t}+\log(M/J)=o(B),\qquad B=o(t).
$$
We use the prefix information of all arms through s, namely
the low s bits of Z. Given Z, the center grade $p=Q_s(X)$
has law differing from the binomial $\pi_s$ by $o(1)$ in
**mean sum norm** over Z. The conclusion holds also if the
first bit of X is fixed.

Here are the details. We may first fix the parity of a
and independently the low bit of Z. For $X=Z+a$ this fixes
the low bit of X and conditioning on that bit alone is
a mixture of these cases. The possible seeds form a
progression of step $m'=\operatorname{lcm}(m,2)$ in the
original interval. Write $e=v_2(m')$ and let D denote
the grade of the first e steps of X, known given Z.
The states $T^eX$ lie on a progression of odd step
$W=3^D m'/2^e$, with $N=J/m'+O(1)$ terms. This is
the same calculation as [POSTERIOR §3](POSTERIOR.md).
Drop the modulus in the interval of length $N W$
by PROGRESSIONS (1) at horizon $s-e$, at cost
$O_A(s^{-A})$ for any A. Indeed $\log W\ll s^{1-\epsilon}$
and $\log(N W)\sim\log M\sim \nu s$. Representatives
can be taken positive. At any central target r with
$|r-s/2|\le C\sqrt{s\log s}$ the terminal width is
$$
             N W3^{r-D}2^{-(s-e)}
                    = N m' 3^r2^{-s}\ge \exp(\nu B/2).
$$
By PACKING (5) the probability conditional on Z is at least
$\pi_{s-e}(r-D)-O_A(s^{-A})$. Averaging given just the
first e bits of Z gives exactly $\pi_{s-e}(r-D)$ by
the fresh binary tail, so the error is small in mean
absolute value. Sum over central r, using binomial tails
for the rest since X is Haar with its low bit prescribed.
The average distance of $\pi_{s-e}(\cdot-D)$ to $\pi_s$
is $O((1+\sqrt e)/\sqrt s)=o(1)$ by telescoping shifts
of the unimodal binomial and comparing D with an independent
e-bit grade. This proves the asserted independence estimate.

Let $A_s,D_s$ denote the nonnegative distances from p
downwards and upwards to the nearest candidate grades at s,
divided by $\sqrt s$, including zero on equality.
Both sides exist since d runs through all integers and
$0\le Q_s\le s$. The probability of equality tends to zero
by (5) and the preceding estimate. By (3), with p first
made independent of the cloud of grades and then restricted
to a bounded number of standard deviations from the center,
$$
       \Pr(A_s>x,\ D_s>y)\ \longrightarrow\
               \operatorname{erfc}(x+y)\qquad (x,y\ge0).          \tag{7}
$$
Take the bound on the number of standard deviations to
infinity at the end. In particular the limiting pair
$(A,D)$ has density
$$
               \frac4{\sqrt\pi}(x+y)e^{-(x+y)^2}
                        \qquad (x,y>0).
$$

## 6. Fusion during the remaining l steps

Now condition on the full seed a and the first s digits of Z.
As in POSTERIOR (6), every pair of current states ordered
by grade is of the form $X',3^h X'+c$ with $X'$ fresh Haar,
h the nonnegative grade difference and c an ordinary integer.
The normalized absolute intercept $|c|/3^h$ is bounded by
the sum of the absolute real affine outputs on the two
prefix words from their respective seeds.

It suffices to consider candidate classes with
$|g-s/2|\le K\sqrt s$ for large K. Indeed p is central
within $K\sqrt s/2$ except on a vanishing tail as K grows.
For a more distant g, the conditional probability of fusion
with any specified class there is bounded by
$4\exp(-c_0(g-s/2)^2/l)$ on this event, by the two
marginal future binomial tails. Sum against (5). Since
$l/s\to u-1$, the total tends to zero as K grows.
In the retained interval the number of classes is tight
by (5). By (7), up to a further error vanishing as K grows,
the two nearest candidate grades lie in this interval.

For these classes the log of two plus the normalized
intercept is $o(l)$ with probability tending to one,
uniformly. Indeed every possible arm in the interval
has $|d|\le 2s$. On the arm prefixes the real affine
outputs have bounded absolute square-root moments since
$\rho^s\sqrt V=o(1)$ and the intercept has bounded
square-root moment. Sum a Markov bound over $O(s(V+1))$
arms, using for instance the cutoff
$\exp(\sqrt{s\log(s(V+2))})$. For the center, the seed
term has log $O(B+\sqrt{s\log s})$ with high probability
by the marginal count bound. The real intercept again
has bounded square-root moment.

On the resulting prefixes, restrict first to a fixed
bound on the number of classes. With conditional probability
$1-o(1)$ no pair among them and the center can tie by the
horizon without being fused there by FUSION §4. On this
event order is preserved weakly, and if the center fuses
with any candidate it fuses with a nearest one. It fuses
with both nearest ones precisely if these fuse with each
other. The limit for a single pair with gap h is
$\operatorname{erfc}(h/\sqrt l)+o(1)$ by that same
two-arm law and reflection, uniformly for bounded
$h/\sqrt l$. Thus the conditional probability of **no**
arrival is, with $\lambda_s=\sqrt{s/l}$,
$$
  1-\operatorname{erfc}(\lambda_s A_s)
    -\operatorname{erfc}(\lambda_s D_s)
    +\operatorname{erfc}(\lambda_s(A_s+D_s))+o(1).
$$
Here and above the approximation ignores classes outside
the retained interval at the stated cost in expectation.
Remove the bound on the class count, then let K grow.
With $\lambda=1/\sqrt{u-1}$, equation (7) gives for the
limiting probability
$$
           \frac2\pi\left(\arctan\lambda-
                            \frac{\lambda}{1+\lambda^2}\right).  \tag{8}
$$
For instance the marginal density of A is
$2e^{-x^2}/\sqrt\pi$, while $A+D$ has the Maxwell density
$4x^2e^{-x^2}/\sqrt\pi$. Integrating the complementary
error functions, or differentiating in $\lambda$, gives
(8). The expression tends to one as $u\downarrow1$,
so earlier dates are covered by monotonicity. Substituting
$x=1/u$ gives the beta distribution in (2).

This also shows that the first matching dates of any fixed
finite list of nonempty candidate families in $[-V,V]$
differ by $o_{\Pr}(t)$ under this experiment. Take the
union, whose date is their minimum with the same limiting
law. In any joint subsequential limit each date is at
least the minimum and has the same law as the minimum,
forcing equality.
## 7. The uniform tail and the geometric clock

Here are details of the adaptation of MAXWELL §§3–4 for
(1). In the notation of §2 take two test arms with seed
$-1$ at each scale, and the center at a. Fix $p=2r<3$.
As in MAXWELL choose K a sufficiently large fixed integer
and $B=K^\eta$ for small fixed $\eta>0$. Set
$$
         L=\lceil C_0\log(2+a)\rceil,\qquad
         t_j=L K^{2j},\qquad j=0,1,\ldots .
$$
For each j take arbitrary deterministic test indices
$d_j^\pm$ with positive and negative signs and absolute
values in $[B\sqrt{t_j},2B\sqrt{t_j}]$. Write $E_j$ for
the event that neither arm has fused with the center
by $t_{j+1}$. No arrival by n implies all $E_j$ with
$t_{j+1}\le n$.

At $t=t_j$ call the three observed grades, **without**
their initial shifts, good if each lies within
$(B/4)\sqrt t$ of $t/2$. Outside an event of probability
$O(e^{-c\sqrt t})$ all three prefix intercepts from
zero have absolute value at most $e^{\sqrt t}$ by the
square-root moment. On good grades the contributions
of the seeds themselves are at most
$$
                   (1+a)\exp(-\nu t+O_B(\sqrt t))\le 1
$$
for $C_0$ sufficiently large. This is where L permits
a growing seed. Hence the log heights for every pair of
the three arms at this date are $O_B(\sqrt t)$ as
in §6. The shifted grades have the center between the
other two with gaps at most $3B\sqrt t$.
The conditional probability of $E_j$ is then
$O((B/K)^3)$, uniformly for fixed B and K with $C_0$
large enough. Indeed use FUSION through the next
$(K^2-1)t$ dates on all three pairs, as in §6.
The sum of the error terms tends uniformly to zero with t
and can be made smaller than $(B/K)^3$. The constant and
linear terms of the three complementary error functions
cancel. The cubic error has an absolute constant since
the arguments are $O(B/K)$.

For clarity, the iteration from MAXWELL §4 uses normalized
absolute deviations $Z_j(d)$ of the unshifted grades
from $t_j/2$, divided by $\sqrt{t_j}$. Use index zero
for the center. With a large integer R put
$$
  V_j=1+Z_j(0)^R+
             \sum_{h\ge j}2^{j-h}
                   (Z_j(d_h^+)^R+Z_j(d_h^-)^R).
$$
For fixed $b>1$, conditional on the binary prefix
$\mathcal F_j$ through $t_j$, the marginal fresh pieces
are fair. Consequently
$$
       \|V_j\|_b\ll_{R,b}1,\qquad
       \|V_{j+1}\|_{b\mid\mathcal F_j}
                   \ll_{R,b}1+K^{-R}V_j .
$$
These follow by the binomial moment bounds and
Minkowski, since earlier deviations enter divided by K
and each future weight at most doubles. On bad grades
$V_j\ge (B/4)^R$. Therefore off the exceptional prefix
event, conditional Hölder gives
$$
   \mathbb E[1_{E_j}V_{j+1}\mid\mathcal F_j]
       \ll_{R,b}\big((B/K)^{3(1-1/b)}
                               +B^{-R}+K^{-R}\big)V_j.
$$
Choose $\eta$ small and b large so that
$3(1-\eta)(1-1/b)>p$, then R with $\eta R>p$, then
K sufficiently large to make the multiplier at most
$K^{-p}$. Choose $C_0$ last. The exceptional prefix
costs $O(e^{-c'\sqrt{t_j}})$ in unconditional expectation
by Hölder. Iterating with the earlier events, which are
$\mathcal F_j$-measurable, gives
$\Pr(\bigcap_{i<j}E_i)\ll_p K^{-jp}$.
Take j largest with $t_j\le n$, or the trivial bound for
$n<L$. This proves (1). Conditioning the first bit costs
at most a factor two.

For the geometric walk, use fair letters with first letter
one and stop just before the $(k+1)$-st one. This date
$S_k$ is a sum of k independent geometric variables with
probabilities $2^{-g}$, and the state realizes k jumps
of P. By absorption $H_P=\min\{k:S_k\ge H\}$.
Since $S_k\ge k$, the tail bound follows. The law of large
numbers, $S_k/k\to2$, gives $2H_P/t$ the same limit as
$H/t$ by squeezing at fixed multiples of t. No independence
from H is required. Finally (1) with any $r\in(p,3/2)$
gives uniform integrability of both scaled p-th powers.
For $p\ge 3/2$ use bounded truncations and the infinite
limiting moment. This proves the moment assertions.
