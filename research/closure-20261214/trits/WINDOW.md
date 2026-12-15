# A linear-length parity test with a sharp threshold

**PROPOSED written theorem, source-qualified.** The following
uses one ordinary octave, one binary place, one trit and a
linear statistic of subsequent parity bits. At short horizons
there is cancellation **regardless of any failure**. At every
fixed ratio above a specific threshold the same cancellation
would imply all positive starts reach one. The first integral
ratio in that range uses only $7n$ parity bits for numerators
in $[2^{3n},2^{3n+1})$.

Use [RESPONSE](RESPONSE.md), [ENERGY](ENERGY.md),
[PR 230, FLOW][F], [PAIR][P], [RECORD_CONES][E]
and [SURVIVORS §4](SURVIVORS.md), with their analytic inputs.
Compared with [FINITE](FINITE.md), the additional binary sign
removes the need for polynomial separation of lengths and
makes the position of the transition accessible. We do not
prove cancellation above the threshold.

## 1. A test with no unspecified constants

Draw m uniformly from the integers in $[2^{3n},2^{3n+1})$.
Put
$$
    a=\lfloor m/2^{2n}\rfloor,\quad
    \sigma(m)=(-1)^{\lfloor m/2^{2n-1}\rfloor},\quad
    \chi(m)=3\mathbf1_{3\mid m}-1 .
$$
Thus a runs over $[2^n,2^{n+1})$ and the sign uses the next
binary place after this prefix. For $L=\lfloor cn\rfloor$,
$c>0$ fixed, form the shortcut parity bits $e_j$ of $m/3^n$,
starting at $j=0$. Equivalently iterate the ordinary shortcut
from the representative of $m\,3^{-n}$ modulo $2^{2n+L}$.
Write
$$
   Z_{n,c}(a)=\mathbb E\left[
      \chi(m)\sigma(m)\,\frac1L
             \sum_{j=2n}^{2n+L-1} e_j\ \middle|\ a\right],
       \qquad \mu=1-\tfrac12\log_2 3 .
$$
Use n large enough that $L\ge1$. There is **no normalization**
inside the conditional expectation other than the ordinary
arithmetic averages. Define $J_{n,c}=n^{3/2}\mathbb E_a Z_{n,c}(a)^2$.

* If $0<c\le1/\mu$, then $J_{n,c}\to0$ unconditionally.
* If $c>1/\mu$, then
$$
 \boxed{\displaystyle
    \text{every positive integer reaches one}
                \ \Longleftrightarrow\,
                 \liminf_{n\to\infty} J_{n,c}=0 .}                 \tag{1}
$$
  In the convergence case the limit is zero. In case of any
  failure the lower limit is positive and the upper limit is
  finite, even when escaping trajectories need not have limiting
  frequencies. In particular one can take $c=5$.

Thus the RMS threshold for the raw conditional means is
$n^{-3/4}$. The statistic is finite but the direct table is
exponentially large.

Here is a variance formula. Choose one odd anchor $y_C$ in each
ordinary component as in [FINITE §2](FINITE.md), and write $p_C$
for its natural density. Put
$$
 t_n=(L-\lfloor n/\mu\rfloor)_+,\qquad
 f_{C,n}=\tfrac12+
               \frac{Q_{t_n}(y_C)-t_n/2}{L}.
$$
Then whenever a failure exists, with $\beta>0$ defined by
[ENERGY (3)](ENERGY.md),
$$
 \boxed{\displaystyle
        J_{n,c}=\frac{\beta}{\pi}
                       \operatorname{Var}_{(p_C)} f_{C,n}+o(1).}   \tag{2}
$$
Neither the choice of anchors nor the variance is used to
compute the test. The excess odd frequency on every failing
anchor is at least $22/35-1/2$ in the lower limit by
[RECORD_CONES §1][E]. Thus if $c>1/\mu$ the separation
from the standard component is at least
$(1-1/(\mu c))(22/35-1/2)$ in the lower limit, giving (1)
by the positive component densities. The standard anchor 1
has frequency tending to $1/2$.

## 2. The invariant response at one scale

Take any real bounded invariant mark F of absolute value at
most one, extended by first landing to denominators powers
of three. Write V for its ordinary variance, which exists
by the component densities and their sum one as in FINITE.
We claim
$$
   \sqrt n\,\mathbb E_a|\mathcal B(F,a)|^2\longrightarrow \beta V
                                                                    \tag{3}
$$
when a failure exists. A constant mark always gives zero.
Here $\mathcal B$ is [RESPONSE (2)](RESPONSE.md).

First, the pair argument of [ENERGY §§2–4](ENERGY.md)
shows the limit exists with some universal coefficient.
We specify the details that change. The arguments of F
in the rows are of the forms
$$
      (a+b)/3^r,\qquad a+b,\qquad
                T^l(2^l a+b+j),\quad 0\le j<2^l .
$$
The last is an integer arm $3^g a+e$ with
$0\le g\le l$ and log intercept $O(l+\log_2(2+b))$.
In all rows use the cost
$1+r+\log_2(2+b)$ or $1+l+\log_2(2+b)$.
The sum of absolute coefficients times cost is at most a
constant times $1+r$ or $1+l$. For the low rows this is
the estimate of ENERGY §3 using the quadratic tail after
$b>2^{3r+5}$. For the other rows use $p_b\ll(1+b)^{-2}$
and $|w_{0,b}|\le p_b$ in RESPONSE.

Since $\mathcal B(1,a)=0$, center every row at $F(a)$.
Each row at index i has expected absolute value
$O((1+i)/\sqrt n)$ by the fusion estimates in ENERGY §2.
It has supremum $O_A((1+i)^{-A})$ for all A by RESPONSE.
Thus the $L^2$ tail multiplied by $n^{1/4}$ is uniformly
small, by taking the geometric mean of the bounds and summing.
Within finitely many rows the same scaled norm allows
truncation of b by absolute cost summability.

In a finite truncation the coefficients depend on a only
through $a\bmod3$. Condition on each such class by writing
$a=3w+z$. On either ordinary arm this adds one to the grade
and changes the intercept. On rational arms stop after the
displayed number of odd departures before applying the
ordinary comparison. The two-arm limits of ENERGY §2 still
exist. Indeed w is uniform on a fixed proportional interval
up to rounding, which can be split at the octave boundary
for [ROUGH (2)](ROUGH.md). The fair input $3w+z$ has a full
binary dictionary. The stopping time truncation and tail
bounds of ENERGY apply without change. For real-valued
marks use the polarization argument in [FINITE §5](FINITE.md).
It follows by the zero-sum coefficient identity
[ENERGY (9)](ENERGY.md) that the scaled limit exists and
is a universal constant times V.

To identify the constant write
$\widetilde Q(x)=xP_F(\log_2 x)$. The response equals its
signed dyadic slope increment by [RESPONSE (3)](RESPONSE.md).
If $\widetilde S_n$ denotes the slope on a dyadic cell in
$[1,2)$, then $\widetilde S_n(x)$ equals the slope of
$Q(u)=uP_F(\log_2(3u))$ on the corresponding interval
of length $2^{-n}/3$ at $u=x/3$. Dilate this interval by
two or four to place the observation inside $[1,2)$
using $Q(2u)=2Q(u)$. The slope differs by $O(1)$ from
the depth-n slope there. Indeed [ZYGMUND](ZYGMUND.md)
gives the secant comparison of [ENERGY §6](ENERGY.md)
also for Q on a compact neighborhood of this interval,
by the smooth change of variable and its log-Lipschitz
first difference. Splitting at the change of octave,
[ENERGY (10)](ENERGY.md) and the same polarization give
$$
        n^{-1/2}\mathbb E_{[1,2)}\widetilde S_n^2\to2\beta V.
$$
Martingale orthogonality and $\sum_{i\le n}i^{-1/2}\sim2\sqrt n$
now identify the one-scale limit as (3), since that limit
was already shown to exist.

## 3. What the unweighted count can resolve

Take a subsequence on which $f_{C,n}\to f_C$ simultaneously
on all components. Put $F(x)=f_{C(x)}$, extended to the
rational states as above. For $g_L(x)=Q_L(x)/L$ we prove
$$
         n^{1/4}\|\mathcal B(g_L,a)-\mathcal B(F,a)\|_2\to0 .
                                                                    \tag{4}
$$
The mark in the first term is evaluated directly on the
possibly rational argument. It can use bits **before** its
denominator clears. One cannot replace a finite mark at this
scale just by ordinary convergence in mean with no rate.

Consider any arm X in §2 of cost B. Put $K=g_L-F$. Then
$$
       \mathbb E_a |K(X)-K(a)|\ll_c B/\sqrt n .                    \tag{5}
$$
In fact give X initial grade $-r$ for the rational argument,
0 for $a+b$, and g for $3^g a+e$. The common fair input has
n bits. At a counted fusion by time
$\lfloor\min(n,L)/2\rfloor$ both F values agree and
the counts through L differ by at most the absolute initial
grade, by equality of the remaining paths. Nonfusion costs
$O_c(B/\sqrt n)$ as in [ENERGY (5)](ENERGY.md), first allowing
a rational arm half the available time to clear. This proves
(5). For fixed arguments the improvement we need is
$$
                \mathbb E_a|K(X)-K(a)|=o(n^{-1/2}).               \tag{6}
$$

Choose $\delta=\min(c/20,1/10)$ and $m_0=\lfloor\delta n\rfloor$.
Use fusion only through $m_0$, still at cost $O_c(B/\sqrt n)$.
Discard initial words on which either arm's $m_0$-step count
differs from $m_0/2$ by more than $n^{2/3}$. This costs
exponentially little in $n^{1/3}$ by the fair marginal parity
dictionary, and for fixed arguments ensures clearance. On a
retained unjoined prefix either state is
$$
     Y=3^s w+b',\qquad w\ \text{uniform on }[2^{n-m_0},2^{n-m_0+1}),
     \quad s=m_0/2+O(n^{2/3}),\quad 0\le b'\ll 3^s .
$$
Here the effective initial grades are fixed and the intercept
bound follows as in [FINITE §3](FINITE.md).
The remaining time is $t=L-m_0$.

By [PAIR (1)][P] the full pair $(Q_t(Y),T^tY)$ is within
$o(1)$ in total variation of that on the full ordinary
interval of length $3^s2^{n-m_0}$ at the corresponding
location, uniformly in the retained prefixes. Indeed the
spacing is a power of three bounded by a fixed power of the
cofactor length, and $t-(s\ln3)/(\mu\ln2)\gg_c n$
by the choice of $\delta$. The full interval has log size
$$
              N=n-m_0+s\log_2 3=n-\mu m_0+o(n)
$$
and lies at distance comparable to its length from zero.
The comparison permits retaining F because $F(Y)=F(T^tY)$.

On that full interval we claim
$$
            \mathbb E\left|
                 \frac{m_0/2+Q_t(Y)}{L}-F(Y)\right|=o(1).          \tag{7}
$$
If $c<1/\mu$, then $t/N$ stays strictly below $1/\mu$.
The first assertion of [FLOW][F] gives
$Q_t=t/2+o_{\Pr}(n)$, and F is constant $1/2$.
Bounded time perturbations on the $o(n)$ scale only cost
$o(n)$ in counts. At equality take a slightly earlier
strictly precritical time and let the relative gap decrease
to zero. This proves (7) for $c\le1/\mu$.

For $c>1/\mu$ restrict first to a finite list of record
roots, then remove that restriction with arbitrarily small
error. On failures use [RECORD_CONES (3),(5)][E]. On
successful starts the same tightness and the estimates
below follow from [SURVIVORS §4](SURVIVORS.md) with its
record argument. In detail the first maximum of the
record score before reaching 1 or 2 has a tight distribution
of sites, and the segment to each site is a strict record
word. At any fixed site the time $\tau$ of this record
obeys $\tau=N/\mu+o_{\Pr}(n)$ outside negligible mass by
the one-site count theorem, and the grade is
$\tau/2+o_{\Pr}(n)$ by the affine multiplier and bounded
relative correction. These facts apply to the full interval
by using a bounded number of octaves of comparable size.
The record time is below t except on a negligible part.
The remaining segment has length
$$
        t-\tau=L-n/\mu+o_{\Pr}(n)=t_n+o_{\Pr}(n).
$$
Starting it at the chosen component anchor instead changes
its count by at most a bounded amount for each fixed site
since the paths meet after fixed times. Hence
$(m_0/2+Q_t(Y))/L$ differs from $f_{C(Y),n}$ by
$o_{\Pr}(1)$ there. Use convergence for the finitely many
retained components and then boundedness. This proves (7)
also in the postcritical case, without convergence of
the odd frequencies on any individual component.

Restoring the measured prefix count costs $o(1)$ in the
fraction. Thus (7) and PAIR give mean absolute error $o(1)$
for each arm on every retained unjoined prefix, uniformly
by taking sequences. Multiply by the $O(1/\sqrt n)$ cost
of nonfusion. On fusion the cost is $O(1/L)$ for fixed
arguments. This proves (6).

Finally use centering at K(a) in the series for
$\mathcal B(K,a)$, since $\mathcal B(1,a)=0$.
Estimate (5) gives the same scaled tail bound as in §2,
by the uniform row bounds of RESPONSE. Each fixed finite
truncation tends to zero in the scaled $L^2$ norm by (6)
and boundedness. This proves (4).

## 4. Conclusion

By [RESPONSE (1)](RESPONSE.md) with $d=n$ and
$\epsilon<1/4$,
$$
             n^{1/4}\|b_n^{-1} Z_{n,c}(a)-\mathcal B(F,a)\|_2
                                                       \to0
$$
along the selected subsequence. Use (3), (4) and
$b_n^2\sim1/(\pi n)$. If there is a failure, the limit of
$J_{n,c}$ is $\beta\operatorname{Var}_{(p_C)} f_C/\pi$.
By boundedness and $\sum_C p_C=1$ the selected variances
in (2) converge to the same variance as the limiting
labels. Every subsequence admits such a further subsequence,
so (2) holds on the original sequence. When F is constant
the response is exactly zero, giving the zero limits of §1.
This proves the stated threshold.

[F]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md
[P]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/PAIR.md
[E]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md
