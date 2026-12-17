# The critical transition on an ordinary interval, retaining its phase

**PROPOSED written theorem.** This argument uses the [local
progression estimate of PR 225, equation (1)][prog] and elementary
probability. Positivity of each component density uses in addition
the unrestricted [central first-arrival lower bound][arrive].
The optional large-prime application in §7 has its own stated inputs.
The [harmonic-band theorem][harmonic] gives a total variation
transition law with weights $1/x$ over a factor of three. The
[stopped path comparison][stop] explains how a fair path can
control genuine terminal observations. Here the starting law is
uniform on **$[N,4N)$**, so a periodic term in the contribution
of each possible escape must be retained. We calculate it.

We also give a version of the [single prime square](NINE.md)
and [nested trit tests](TRIT_TAIL.md) whose predicted excess
is comparable to the density of **all** failures.

## 1. Statement

Use $T(2x)=x$, $T(2x+1)=3x+2$, and let $X$ be uniform on
the integers of $[N,4N)$, with real $N\to\infty$. Put
$$
   a=\log2,\quad b=\log3,\quad \nu=a-b/2,\quad
   \sigma=b/(2\nu^{3/2}),\qquad L=\log N .
$$
Fix $\lambda\in\mathbb R$ and integer dates
$n=L/\nu+(\lambda+o(1))\sqrt L$. With $\phi,\Phi$ the standard
normal density and distribution function put
$$
  \alpha=\Phi(-\lambda/\sigma),\qquad
  h_N(s)=\frac1{\sigma\sqrt L}\phi\!\left(
                    \frac{s/\sqrt L-\lambda}{\sigma}\right),\qquad
  \theta_N=na-L\bmod b.
$$

A component $C$ consists of all positive integers whose paths
eventually meet one another. It has a natural density $d_C$,
and $\sum_C d_C=1$. Call it cyclic if it contains a periodic
orbit, and escaping otherwise. For a cyclic component let $U_C$
be the uniform probability on the cycle. For an escaping one fix
a reference integer in $C$, write $r_{C,s}$ for its state after
$s$ steps, and define $d(z)\in\mathbb Z$ by
$$
       T^s z=r_{C,s+d(z)} \quad\text{for all sufficiently large }s
                   \qquad (z\in C).
$$
This date offset is unique since there are no repeats.

The phase space below is $\mathbb R/b\mathbb Z$, with uniform
probability $du/b$. On it put
$$
  K(u)=b\sum_{l\in\mathbb Z}e^{u-lb}
       \mathbf1_{\{1/3\le e^{u-lb}<4/3\}} .
$$
This function has mean one, bounded variation, and
$$
                   b/3\le K(u)\le 2b .
$$
For example if $0\le u<b$ the term $l=1$ is always present and
the only possible extra term is $l=0$ for $u<\log(4/3)$.

For each escaping component there is a weak limit of measures
$$
  \Xi_C=\lim_{B\to\infty}\frac1B
       \sum_{\substack{e^B\le z<e^{2B}\\z\in C}}
            \frac1z\,\delta_{\log z+a d(z)\bmod b},
   \qquad
  W_C(u)=\int K(u+v)\,d\Xi_C(v).                                  \tag{1}
$$
The mass of $\Xi_C$ and the mean of $W_C$ are $d_C$, and
$b d_C/3\le W_C\le 2b d_C$ everywhere.

There is an explicit subprobability $\mathcal B_{N,n}$ defined
in §2, of mass tending to $\alpha$, such that in **sum norm
on the positive integers**
$$
 \boxed{\begin{split}
  \mathcal L(T^n X)
    ={}&\mathcal B_{N,n}+(1-\alpha)\sum_{C\ {\rm cyclic}}d_C U_C\\
       &+\sum_{C\ {\rm escaping}}\sum_{s\ge0}
          h_N(s)W_C(\theta_N-sa)\,\delta_{r_{C,s}}+o(1).
 \end{split}}                                                     \tag{2}
$$
In particular the error tends to zero against every bounded test,
uniformly for tests of norm at most one varying arbitrarily with $N$.
On projecting modulo **any** $M=M_N$ with $\log M=o(\sqrt L)$
one may replace $\mathcal B_{N,n}$ by $\alpha\pi_M$ in sum norm.
Here $\pi_M$ has the fair stationary ternary law of [Nine §1](NINE.md)
and independent uniform residues on the entire part prime to three,
including powers of two.

## 2. The fair process and the contribution before compression

Begin at $w=L+b$, with interval $J_w=[e^w/3,4e^w/3)$, and choose
$h(w)=\lfloor w/1000\rfloor$. At each step, when $w>B$ and
the remaining time is at least $1+h(w)$, take an independent
fair bit $\epsilon$ and replace $w$ by $w-a+\epsilon b$.
If $w\le B$ stop for width. Otherwise, when the remaining time
is less than $1+h(w)$ stop for time. Priority goes to the
width stop. At either stop sample a fresh uniform integer on
$J_w$ and run the remaining $l$ steps genuinely. We use large
$B$. Define $\mathcal B_{N,n}$ as the part of this law on the
time stop with the specific choice $B=L^{1/4}$.

With either stop retained jointly in this construction, the
**sum** of the two endpoint subprobabilities differs from the
actual endpoint law in sum norm by $O_A(B^{-A})$ for any $A>0$.
This follows by the replacement proof of [Nine §1](NINE.md).
The present $h$ still permits blocks of $2^{4h(w)}$ integers in
an interval of length comparable to $e^w$ with exponentially small
relative remainder. On each branch the law after $1+h(w)$ steps
can be transferred from the genuine start to the one-bit
replacement by [PR 225][prog]. Grade and endpoint at that date
suffice to continue. Sum the errors up to the stop using the
bounded expected number of visits to each unit strip of $w$.
Only the endpoint law is being approximated. We do not claim
the stopping rule is an exact stopping time of the original path.

Write $W_j=L+b-ja+bQ_j^*$ for the unstopped fair walk, where
$Q_j^*$ counts its ones. Then $W_n/\sqrt L$ tends to a normal
variable of mean $-\nu\lambda$ and standard deviation $b/(2\sqrt\nu)$.
The difference between $W_n$ and $\min_{j\le n}W_j$ is tight by
reversal and negative drift. On a time stop the remaining $l$
satisfies $h(w)-1\le l\le h(w)$ for large $N$ since the preceding
step was fair and $h$ changes by at most one. In particular no
remaining fair path can finish below $9w/10$. These facts show
that the probability of the time stop tends to $\alpha$, both for
fixed $B$ and for $B=L^{1/4}$. In fact at the first date of a
time stop the rule is independent of $B$ provided there was no
width stop by then. On a common fair walk the time-stop events
are nested, so replacing fixed $B$ by $L^{1/4}$ changes this
part of the endpoint law by $o(1)$ at fixed $B$.

On a time stop with $w\ge\eta\sqrt L$, $\eta>0$ fixed, the fresh
integer is uniform modulo $M2^l$ up to $O(M2^l e^{-w})$ in sum
norm. Its $l$ bits therefore have the fair law within this error.
Conditional on an exact word under the uniform residue law, the
binary quotient is uniform modulo $M$, and the terminal affine
slope in this quotient is $3^q$ with $q$ the word grade. Thus
the part of $M$ coprime to three is uniform. When $q\ge v_3(M)$
the trits depend only on the word, and the fair trajectory has
forgotten its initial trits. The binomial lower tail for the
remaining case tends uniformly to zero. Time stops with
$w<\eta\sqrt L$ have upper limiting mass $O_\lambda(\eta)$ by
the final fair width estimate. Sending $\eta$ to zero gives the
claimed projection for $\mathcal B_{N,n}$.

## 3. The fair crossing at individual dates

Let $\tau$ be the first date with $W_\tau\le B$ in the unstopped
fair walk. At a potential crossing date $j$ set
$$
            o_j=(B-L+ja)\bmod b\in[0,b).
$$
The crossing requires $o_j<a$, has overshoot exactly $o_j$ and
fixes the grade $q$ by $L+b-ja+bq=B-o_j$. The conditional
probability of no earlier crossing, given this grade, is the
probability that all the partial sums of the reversed increments
$a-b\epsilon$ are strictly greater than $o_j$. Define
$$
       R(o)=\Pr\{\ell a-b Q_\ell^*>o\text{ for every }\ell\ge1\},
                      \qquad 0\le o<b .
$$
This is decreasing and zero for $o\ge a$.

Uniformly for $|j-L/\nu|\le C\sqrt L$ at fixed $B,C$ the
conditional probability differs from $R(o_j)$ by $o(1)$. Indeed
any fixed number of the final bits tends in total variation to
independent fair bits under the central-grade conditioning.
For the remaining prefix lengths $\ell$ larger than this number
the crossing failure probabilities have exponentially summable
bounds. For $\ell\le j/2$ the law of these $\ell$ bits is dominated
by a constant times the fair law, by the upper binomial atom bound
for the remaining bits divided by the central atom of order
$j^{-1/2}$. For $\ell>j/2$ simply divide the exponentially small
fair tail by that atom. This proves uniformity including at
possible jumps of $R$.

By the local binomial estimate from Stirling's formula we have,
in sum norm on integer $j$,
$$
 \Pr\{\tau=j\}
       =\frac b{\nu}\,R(o_j)\,
        \frac1{\sigma\sqrt L}
        \phi\!\left(\frac{j-L/\nu}{\sigma\sqrt L}\right)+o(1).      \tag{4}
$$
Here $\tau$ is evaluated even past $n$. To pass outside the central
window, use the final normal law and tightness of the drawdown
from the final width to its previous minimum, now at the two
endpoints of that window, then send $C$ to infinity. The right
side has Gaussian tails without any discrepancy estimate.

We repeatedly use the following elementary averaging fact. For
every bounded Riemann-integrable periodic $F$ of period $b$,
$$
    \sum_{s\ge0} h_N(s)F(\theta-sa)
         =(1-\alpha)\frac1b\int_0^b F(u)\,du+o(1)                  \tag{5}
$$
uniformly in $\theta$. This remains true on restricting to
any fixed arithmetic progression of $s$ with the right side
divided by its step. For a trigonometric polynomial use the
geometric sum on each nonconstant frequency and partial summation
of the Gaussian. The rotation is irrational by unique
factorization. Bracket a Riemann-integrable function by continuous
majorants and minorants with arbitrarily close integrals. The same
argument applies to a whole Gaussian without the half-line cutoff,
with factor one. Applying it to the sum of (4) gives
$\int_0^b R(o)\,do=\nu$.

For fixed $B$ one may use (4) for the width stop at $j\le n$
with total error $o(1)$. Indeed a time stop with $w>2B$
cannot then be followed by a fair crossing of $B$ before $n$.
A time stop with $w\le2B$ has probability tending to zero by
the final normal law. For such a crossing $j=n-s$, translating
the Gaussian in (4) to $h_N(s)$ costs $o(1)$ in sum norm.
The width-stop contribution is consequently
$$
    \frac b\nu\sum_{s\ge0} h_N(s)R(o_{n-s})\,
           (T^s)_*\operatorname{Unif}(J_{B-o_{n-s}}\cap\mathbb Z)
                +o(1) .                                          \tag{6}
$$
Representatives $o_j$ for negative $j$ are given by the same
formula. Those terms cost $o(1)$ in total.

## 4. Density of the components

For this paragraph one may take $n=\lfloor 2L/\nu\rfloor$.
The chance of a time stop tends to zero. Use (4) over all the
central crossing dates. The component label is unchanged by all
subsequent genuine steps. Thus for fixed large $B$ the vector
of probabilities of the components of $X$ differs in sum norm,
up to $O_A(B^{-A})+o_B(1)$, from
$$
       \frac1\nu\int_0^b R(o)\,
                \mathcal L(\operatorname{component}(Z_{B-o}))\,do ,
       \qquad
       Z_w\sim\operatorname{Unif}(J_w\cap\mathbb Z).
$$
Here $o_B(1)$ tends to zero as $N\to\infty$ at fixed $B$.
Only finitely many labels occur in this integral, whose entries
are Riemann integrable. This follows from (5) with the whole
Gaussian. Letting $B$ grow proves convergence in sum norm to
a probability vector. Partition $[1,X_0)$ geometrically into
intervals with endpoint ratio four. Retain a fixed number of the
largest intervals then send this number to infinity to identify
the limit with the natural densities $d_C$. In particular the
same vector is obtained under weights $1/z$ over
$e^B\le z<e^{2B}$ by partial summation.

For positivity take any ternary unit $v$ in $C$, available by
following any start to an odd number and taking its shortcut.
The [unrestricted central first arrivals][arrive] to $v$ at
$\lfloor\sqrt L\rfloor$ distinct central dates give
$\gg N/v$ starts in $[N,4N)$ by the clock selection of
[Nine §2](NINE.md). This proves $d_C>0$.

## 5. Calculating the phase term

For cyclic $C$ choose any offset $d(z)$ that puts the late
trajectory on the chosen cycle, taking $r_{C,s}$ on the cycle
itself. At fixed large $B$ only finitely many $z$ occur in (6).
For each, replace $T^s z$ by $r_{C,s+d(z)}$, discarding boundedly
many initial indices at cost $o_B(1)$. Reindex to the new date
and translate the Gaussian back at another cost $o_B(1)$.
Thus (6) has the form
$$
    \sum_{C,s\ge0} h_N(s)\,W_{B,C}(\theta_N-sa)\,
                     \delta_{r_{C,s}}+o_B(1),
$$
where the sum ranges over all components and $s\ge0$ and
$$
  W_{B,C}(u)=\frac b\nu\sum_{z\in C}
   \frac{R(o)\mathbf1_{\{z\in J_{B-o}\}}}
        {|J_{B-o}\cap\mathbb Z|},
       \qquad o=(B+u+d(z)a)\bmod b .
$$
This sign of $d(z)$ comes from replacing the old index by
$s-d(z)$. The $s$-dependent phase cannot be averaged out
against arbitrary observations on an escape.

Average this formula in $B\in[D,2D]$ and divide by $D$.
The endpoint law being approximated is independent of $B$,
the error $O_A(B^{-A})$ is uniform and the other errors vanish
for fixed $D$ as $N\to\infty$, by bounded convergence. The
background can be kept equal to $\mathcal B_{N,n}$ as in §2.
Replacing the denominator inside $W_{B,C}$ by $e^{B-o}$
costs $O(e^{-D})$ in sum over components uniformly in $u$.

For each fixed $z,u$ take a full period in $B$, writing
$B-o=lb-u-d(z)a=w$. In that period the integral of $R(o)$
is exactly $\nu$, whereas $e^{-w}\mathbf1_{\{z\in J_w\}}$
is constant. The surviving periods are precisely those with
$1/3\le z e^{u+d(z)a-lb}<4/3$. Except when $\log z$ is within
a bounded distance of $D$ or $2D$, either all these periods
occur, for $D\le\log z<2D$, or none occur. The two boundary
ranges cost $O(1/D)$ after summation since each term is
$O(1/(Dz))$. Hence uniformly in $u$, in sum over components,
$$
   \frac1D\int_D^{2D}W_{B,C}(u)\,dB
      =\int K(u+v)\,d\Xi_{D,C}(v)+O(1/D),                         \tag{7}
$$
where $\Xi_{D,C}$ is the finite measure in (1) before the limit,
using $B=D$.

Take a common subsequence in $D$ with weak limits $\Xi_C$
for all components by compactness. Their masses are $d_C$
by §4. Convolution with $K$ then converges in $L^1$ on the
circle, by approximating $K$ in $L^1$ by trigonometric polynomials
and using the uniform bound on the masses. Each limiting and
approximating convolution has bounded variation. Thus at fixed
$D$ their absolute difference is Riemann integrable and (5)
controls the sum-norm effect of the replacement. Tails of
components can be dropped uniformly along the subsequence by
the sum-norm convergence in §4 and the bound on $K$. First
let $N$ increase and then let $D$ grow along the subsequence.
For cyclic components (5) on each progression modulo the
period leaves just the mean $d_C$. This proves (2).

For escaping components two choices of the subsequential limit
give the same $W_C$ in $L^1$. Indeed compare the formulas (2).
The distinct dates on one escaping reference path have distinct
integer states, disjoint from the other components. The
sum-norm difference of its terms is precisely the average in (5)
of the absolute difference of the two weights. The integral of
that difference must vanish. Each Fourier coefficient of
$K$ is nonzero, since at $\xi=2\pi k/b$ it equals
$$
      \int_{\log(1/3)}^{\log(4/3)}e^{(1-i\xi)u}\,du
       =\frac{(4/3)^{1-i\xi}-(1/3)^{1-i\xi}}{1-i\xi}.
$$
Uniqueness of Fourier coefficients on the circle gives uniqueness
of $\Xi_C$ on escapes. This proves the asserted full weak limit.

## 6. A gap proportional to the failure density

Let $d$ be the natural density of starts missing one. Recall the
nested sets $P_k$ of [Trit tail](TRIT_TAIL.md). For all sufficiently
large $N$ and all $2\le k\le\sqrt L/1000$, uniformly in $k$,
$$
 \boxed{\quad
  c_\lambda d-o(1)
     \ \le\ \Pr\{T^n X\bmod 3^k\in P_k\}
                     -\alpha\pi_{3^k}(P_k)
     \ \le\ (1-\alpha)d+o(1)
     \quad}                                                       \tag{8}
$$
for an absolute $c_\lambda>0$ at fixed $\lambda$.

Indeed the background assertion follows at fixed $k$ by §2
and uniformly over larger $k$ by nesting and the exponentially
small fair mass proved in [Trit tail §2](TRIT_TAIL.md).
For instance, beyond a fixed cutoff use its event as an upper
bound at every higher label. The cycle of one contributes zero.
The total remaining mass in (2) is $(1-\alpha)d+o(1)$ by (5).

For the lower bound, for each nonstandard cycle or escape
choose a reference path starting at its component minimum,
taking the minimum of the cycle itself in the periodic case.
No state on such a component is at most $100$ by the elementary
base check. The record count in
[Trit tail §3](TRIT_TAIL.md) gives $\gg\sqrt L$ dates
$s\le\sqrt L$ on this reference satisfying every test in (8).
On an escape $W_C\ge b d_C/3$ and $h_N(s)\gg_\lambda1/\sqrt L$
on that range. For a periodic path this record bound gives a
positive fraction of its cycle for each fixed $k$, by sending
$L$ to infinity with the cycle fixed. The fraction is bounded
below independently of $k$, since the same constant works at
every fixed level. Sum over the components. This proves (8)
without requiring a convergence rate for the component laws.

The phase terms therefore reinforce the lower bound even on
an unsmoothed interval. They are compatible with a positive
failure density in this formula. No upper bound implying $d=0$
has been obtained.

## 7. Prime observations in the transition

Here is an application using [Clusters](CLUSTERS.md) for the large
primes. Fix finitely many nonconstant $F\in\mathbb Z[X]$ squarefree
over $\mathbb Q$. For each $F(z)$ retain its orders at two and
three and every pair $(p,v_p)$ with order at least two, using a
separate symbol at zero. In (2) one can project to this whole
record, evaluating it literally on every displayed cycle or
escaping path. The projected background is, in sum norm up to $o(1)$,
$\alpha$ times the following law.

At $3$ evaluate $F$ on the fair stationary ternary variable,
given by the infinite series in [Trit tail §2](TRIT_TAIL.md)
converging in $\mathbb Z_3$. At all other primes evaluate on
independent Haar variables of $\mathbb Z_p$, independent also
of that ternary variable. All polynomials at a prime use the
same input. This gives almost surely finite records by Clusters (7)
and the absence of atoms at three from the trit estimate.

Indeed every finite list of congruences has the desired limiting
law by §2. The probability of reaching an arbitrarily high order
at any fixed prime tends to zero in the iterated limit because
the limiting variable gives zero mass to the finitely many roots.
It remains to control a repeated prime $p>P$ uniformly as
$P$ grows. At a time stop with large $w$, condition on the whole
final parity word of length $l\le w/1000$. By the replay formula
the output ranges over an arithmetic progression with step
$3^q\le3^l$, of $\gg e^w/2^l$ terms and with all entries below
$e^{2w}$. For $P<p\le e^{w/8}$, $P\ge3$, counting modulo $p^2$
and applying Clusters (7) costs $O(1/P)$ after summation.
For larger primes apply Clusters §1 with $X=e^{2w}$,
$\gamma=1/16$, $J=128$. Consecutive groups of
$\lfloor e^{w/1000}\rfloor$ terms have image diameter below
$e^{2w/J}$, so there are $O(1)$ exceptions in each group.
This proves the required tail estimate since the stopping width
on the background tends to infinity. If all polynomials are
linear, the large-prime estimate can instead be obtained by
counting one residue per $p^2$ for all sufficiently large $p$.
Here the output is actually $\ll e^{(1+1/1000)w}$ by the bound
on $l$, so the total endpoint loss per progression is negligible
even summed up to the square root of the largest absolute value.
That special case needs no geometric hypothesis.

The numerical and finite checks for the prime-square tests of
§6 are listed in [Trit tail §5](TRIT_TAIL.md). Formula (2) and
the estimates here are written arguments.

[prog]: https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md
[arrive]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/arrival/FLOOR.md
[harmonic]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/algebra/HARMONIC_BAND.md
[stop]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/trits/STOP.md
