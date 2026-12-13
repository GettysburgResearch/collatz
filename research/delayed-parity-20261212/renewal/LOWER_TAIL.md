# A fair-binomial lower tail determines the standard basin

**PROPOSED written theorem.** Use the positive Collatz shortcut
$T(2x)=x,\ T(2x+1)=3x+2$ and let $q_n$ count odd departures on
n steps. No condition is placed on any subsequent step.
Put
$$
        k=\lfloor n/2-n^{3/4}\rfloor,\qquad
        X=2^{n-\lfloor n^{1/3}\rfloor}3^{-k}.
$$
Choose x uniformly from $1,\ldots,\lfloor X\rfloor$, and
let $Q_n$ be a fair binomial variable of length n. We obtain
$$
 \boxed{\displaystyle
     \frac{\Pr(q_n(x)\le k)}{\Pr(Q_n\le k)}
                           \longrightarrow d_1 ,}                \tag{1}
$$
where $d_1$ is the logarithmic density of starts reaching one.
Hence a **lower** bound by $1-o(1)$ for this ratio on any
unbounded sequence of dates would prove full convergence.
The upper limit bound by one is a consequence. The lower
bound remains open. Positivity of $1-d_1$ under any failure
uses [CURRENT §§2–4](../harmonic/CURRENT.md).

Here the binomial tail has log probability
$-(2+o(1))\sqrt n$. In contrast to counting starts on an
entire binary period, we sample integers having only about
$0.208n$ initial bits. Also the date n is **earlier** than
$(\log X)/\nu$ by order $n^{3/4}$, where
$\nu=\tfrac12\log(4/3)$. The measured tail lies far below
the resolution of a central limit theorem with polynomial
absolute accuracy. The proof uses the relative estimates
of [JETS](JETS.md) and the decomposition at four in
[ONE_GRADE](ONE_GRADE.md), with Tao's Proposition 7.3
as in [TAO](../harmonic/TAO.md). No additional analytic
hypotheses are needed.

## 1. Range and other tests

Write $R(n,k)=2^n3^{-k}$ and $\pi_n(k)=2^{-n}\binom nk$.
The general range giving (1) is
$$
 \begin{gathered}
   \sqrt n\log n\le n/2-k\le n^{1-\epsilon},\qquad
       r=\frac{k}{n-k},\qquad \theta=1-r,\\
   X=R(n,k)e^{-b},\qquad
      \frac{\theta b}{\log n}\to\infty,\qquad
      \theta^2 b\to0,                                             \tag{2}
 \end{gathered}
$$
for any fixed $0<\epsilon<1/2$ and integer k.
For example $b=\theta^{-1}(\log n)^2$ is always allowed.
The displayed example at the beginning satisfies (2)
with any fixed $\epsilon<1/4$. We have
$\log X=\nu n+(\log3)(n/2-k)-b\sim\nu n$ and $b=o(n)$. The general range need not give an earlier
date for every b. To require $b=o(n/2-k)$ one may use the
choice $b=\theta^{-1}(\log n)^{3/2}$ throughout.
The log-tail estimate in that example follows by Stirling,
or from the point estimate and at most n additional terms.

We also get the following consequences on this range.

* Replace $\{q_n(x)\le k\}$ and $\{Q_n\le k\}$ by
  $k-l<q_n(x)\le k$ and $k-l<Q_n\le k$ respectively for
  **any** positive integer $l=l_n\to\infty$.
* A single grade suffices with reciprocal weights in one
  interval of ratio $4/3$:
  $$
    \boxed{\displaystyle
      \frac{1}{\log(4/3)\pi_n(k)}
        \sum_{\substack{3X/4<x\le X\\q_n(x)=k}}\frac1x
                            \longrightarrow d_1 .}               \tag{3}
  $$
* The uniform law in (1), including the first bullet, also
  holds on $(aX,b'X]$ for any fixed $0\le a<b'<\infty$.
  This follows by subtraction since a constant rescaling
  changes b by only $O(1)$.

The reason for placing X a little below $R(n,k)$ is that
every contributing path must repeat. A simple path of length
n satisfies $x/R(n,q_n(x))\ge e^{-9}$ by
[WINDOW §1](WINDOW.md). The binomial tilt r below one makes
the contribution of any extra cycles negligible, **even
relative to the tiny tail**. In the standard basin a single
grade with uniform weights can retain a periodic dependence
on b. Summing adjacent grades averages that phase.

## 2. A uniform tilted bound and the hit at four

Use a fixed strict record slope $\beta=11/20$. The bound
in JETS has the consequence that at any length $0\le m\le n$,
any grade h and any target z,
$$
    B_{m,h}(z,\mathbb R)
               \ll (1+m)^{-1/2}\lambda(r)^m r^{-h},
                  \qquad \lambda(r)=(1+r)/2.                    \tag{4}
$$
Indeed $|r-1|\le6n^{-\epsilon}$ for large n. Use the
frequency-circle estimate at the end of JETS §6 for length m
and this r, before the grade is extracted. The bound on the
integrand is $O(e^{-cm v^2}+m^{-2})$ for $|v|\le\pi$, so
extracting **any** coefficient on this circle gives (4).
The constants at bounded m are harmless. The same assertion
holds for any $r\le1$ with $1-r\le6n^{-\epsilon}$.

Let $H_{t,h}$ be the measure of first visits to four at length
t and grade h with mass $1/x$ at $U=x/(4R(t,h))$. The support
is in $[e^{-9},1]$. For $0\le t\le n$, $h\le t/2$,
$$
        \|H_{t,h}\|\ll (1+t)^{-1/2}\lambda(r)^t r^{-h}.           \tag{5}
$$
In fact cut at the first maximum of $\beta i-q_i$ through t.
The suffix from its start z has a fixed length j since z
visits 4 at most once. Its grade u satisfies
$q_i(z)\ge\beta i$ for every $i\le j$, in particular
$u\ge\beta j$. Thus $m=t-j\ge(1-1/(2\beta))t$.
The set of such roots z has $\sum_z1/z<\infty$ by
[INTERVALS §2](INTERVALS.md). By the simple-path bound,
$x\ge e^{-9}zR(m,h-u)$. Applying (4) to the prefix gives
the contribution at z bounded by the right side of (5)
times $O(z^{-1}\lambda(r)^{-j}r^u)$. Here
$$
                \lambda(r)^{-j} r^u\le e^{-c\theta j}           \tag{6}
$$
by $\beta>1/2$ and expansion at $r=1$. This proves (5).

There is the following relative extension of ONE_GRADE (3).
Uniformly for $t\to\infty$, $0\le t/2-h\le t^{1-\epsilon}$
and intervals I,
$$
       H_{t,h}(I)=\pi_t(h)\big(\sigma(I)+o(1)\big),\qquad
                        \|\sigma\|=\nu d_1 .                      \tag{7}
$$
Indeed use the same decomposition with $r'=h/(t-h)$
in place of r. For each root the bound just proved is
$O(\pi_t(h)/z)$ by Stirling. At fixed z the ratio
$\pi_{t-j}(h-u)/\pi_t(h)\to1$ by the binomial formula.
The prefix contribution divided by $\pi_t(h)$ converges
by JETS (2), applied with a slightly smaller exponent
$\epsilon$ if needed. More explicitly, the prefix
displacement B gives $U=(1-B/z)U_z$ with $U_z$ the
correction on the fixed suffix. The test interval
therefore pulls back to an interval and the weight changing
the normalized count to a reciprocal sum is
$1/(z(1-B/z))$. On $1-B/z\ge e^{-9}$ its variation and
supremum are $O(1/z)$. We may restrict to this range
since the prefix is simple. The cut is exact by
[MOMENTS §2](MOMENTS.md), since 4 is nonperiodic.
Partial summation thus gives convergence uniform in I.
The summable bound permits taking the limit over roots.
This limit is independent of the chosen h sequence, so at
$h=\lfloor t/2\rfloor$ it is exactly the measure $\sigma$
of ONE_GRADE (3). This proves (7).

## 3. Paths ending above two

For a tested grade $q\le k$, write
$$
       b_q=b+(k-q)\log3,\qquad X=R(n,q)e^{-b_q}.
$$
If $x\le X$, $q_n(x)=q$ and $T^n x>2$, then there has
already been a repetition on an extra cycle. Cut at the
first maximum of $\beta i-q_i$ through date n. Let the cut
state be y, with suffix length j and suffix grade u. We have
$u\ge\beta j$, $n-j\ge(1-1/(2\beta))n$. The prefix is strict
and simple. Indeed a repeat before the cut would place an
entire extra lap at its end, violating strictness since an
extra lap has odd fraction $>\beta$ by WINDOW §1. Thus
$$
       x/R(n,q)=yU\,3^u 2^{-j},\qquad e^{-9}\le U\le1 .
$$
It follows that $j\ge(b_q-9)/\log2$. For large n the
suffix itself contains a repetition, for otherwise the
two simple-path bounds would give $x/R(n,q)\ge e^{-18}$.
As in [CROSSING §4](CROSSING.md), each such y satisfies
$q_i(y)\ge\beta i$ at **all** i. This holds through j
from the cut and then on the repeated lap by its positive
odd excess above $\beta$. The sum of $1/y$ over these
possible y is finite by the elementary binary period bound
at $\lfloor\log_2 y\rfloor$.

Applying (4) to the strict prefix at y and using (6)
we obtain, uniformly for $q\le k$,
$$
 \begin{aligned}
  \sum_{\substack{x\le X,\ q_n(x)=q\\T^n x>2}}\frac1x
    &\ll \pi_n(k) r^{k-q}
           \sum_y\frac1y\sum_{j\ge (b_q-9)/\log2}e^{-c\theta j}\\
    &=o(\pi_n(k) r^{k-q}).                                      \tag{8}
 \end{aligned}
$$
Here $\lambda(r)^n r^{-k}/\sqrt n\asymp\pi_n(k)$ by Stirling
and $\theta^{-1}e^{-c'\theta b}=o(1)$ by (2). The bound
includes uniform weights $1/X$ since $x\le X$.

## 4. Uniform counts in the standard basin

Set
$$
  V_n(q)=X^{-1}\#\{x\le X:q_n(x)=q,\ T^n x\le2\},\qquad
                 A=\log(4/3)=2\nu .
$$
We may ignore the starts 1 and 2 since their grades exceed k.
The first visit to 4 occurs $j\ge1$ steps before date n.
Write $j=2l+i$ with $l\ge0$ and $i=1,2$. There are l odd
departures from 4 in these j steps. By the affine formula
at that hit,
$$
      v=\log(x/X)=b_q+\log(a_i U)-lA,\qquad
                            a_1=2,\quad a_2=1 .
$$
With $f(v)=e^v\mathbf1_{v\le0}$ this gives the exact identity
$$
           V_n(q)=
          \sum_{\substack{i=1,2;\ l\ge0\\j=2l+i\le n}}
                  \int f(b_q+\log(a_i U)-lA)\,
                                 dH_{n-j,q-l}(U) .                \tag{9}
$$
The supremum over $U\in[e^{-9},1]$ of these tests has a sum
over l bounded uniformly in $b_q$, by a geometric series.

First we have the uniform bound
$$
                    V_n(q)\ll\pi_n(k)r^{k-q}\qquad(q\le k).       \tag{10}
$$
Indeed $q-l\le(n-j)/2$ since $n/2-k>1$. Use (5) to bound
the measure in (9) by
$$
 C\pi_n(k) r^{k-q}
             \sqrt{\frac n{1+n-j}}\,\lambda(r)^{-j}r^l .
$$
Here $\lambda(r)^{-j}r^l\ll \exp(-c\theta^2 j)$ since
$\sqrt r/\lambda(r)\le e^{-c\theta^2}$. The square root
cost is bounded at $j\le n/2$ and absorbed at $j>n/2$
by $\theta^2 n\gg(\log n)^2$. This proves (10).

For fixed $C>0$ and $0\le k-q\le C/\theta$ we claim
$$
 \begin{split}
      V_n(q)&=\pi_n(q)\big(F(b_q)+o(1)\big),\\
      F(w)&=\sum_{i=1}^2\int
                     \sum_{l\in\mathbb Z}
                   f(w+\log(a_i U)-lA)\,d\sigma(U).              \tag{11}
 \end{split}
$$
To see this, restrict first to $|lA-b_q|\le K$ for a
large fixed K. The omitted part costs
$O(e^{-K}\pi_n(k)r^{k-q})$ in (9) by the proof of (10).
All retained indices satisfy $j=o(n)$ and $\theta^2j=o(1)$
by (2). The ratio
$$
                  \pi_{n-j}(q-l)/\pi_n(q)=1+o(1)                \tag{12}
$$
holds uniformly there. Indeed at each removal of two steps
and one odd count from length t and grade h its factor is
$4h(t-h)/(t(t-1))=1+O(\theta^2+1/n)$ since the distance
$h-t/2=q-n/2$ is unchanged through the paired removals.
Each of the final i removals of zero has factor
$2(t-h)/t=1+O(\theta)$. Thus (7), with a slightly smaller
$\epsilon$, applies uniformly. Its interval errors also
apply to these tests by partial summation since their
variation is bounded. All retained indices are available
for large n as $b_q\to\infty$ and $b_q=o(n)$.
For $0\le d=k-q\le C/\theta$ the binomial formula gives
$$
                 \pi_n(k-d)=(1+o(1))\pi_n(k)r^d                 \tag{13}
$$
because $d^2/n=o(1)$ and the one-step ratio at grade h
is $h/(n-h+1)$. This absorbs the tail comparison as K
tends to infinity and proves (11).

With a reciprocal test on $3X/4<x\le X$, replace f by
$\mathbf1_{-A<v\le0}$ in (9) and take $q=k$.
Then exactly one l occurs at each U for each i, and only
boundedly many l are possible on the full support. Applying
(7) and (12) gives $2\|\sigma\|\pi_n(k)+o(\pi_n(k))$.
Together with (8) this is (3).

## 5. Rotation over adjacent grades

The bounded function F in (11) is periodic of period A
and has bounded variation on a period. This follows by
summing the geometric translates of f and integrating.
Its mean is
$$
           A^{-1}\int_0^A F(w)\,dw
               =\frac2A\|\sigma\|\int_{-\infty}^0 e^v\,dv
               =d_1 .
$$
Since $\log3/A$ is irrational by unique factorization,
consecutive averages of $F(b+d\log3)$ tend to $d_1$
uniformly in b. This follows first for trigonometric
polynomials by a geometric sum, then for continuous
functions by approximation, and finally for this
Riemann-integrable function by continuous upper and lower
bounds with arbitrarily close integrals.

Take a grade window $0\le d=k-q<l$ with $l\to\infty$,
including the full tail by taking $l=k+1$. Truncate it
to $d\le C/\theta$ for a fixed $C\ge1$. On this initial
part apply (8), (11), and (13). The probability divided by
the corresponding binomial sum tends to $d_1$ by partial
summation with the decreasing weights $r^d$. Explicitly
the sum of the weights diverges and their maximum is one,
so any fixed initial number of terms is negligible, and
all longer running averages have the uniform rotation bound.
Replacing $1/X$ by $1/\lfloor X\rfloor$ costs a factor
$1+O(1/X)$.

If there is an omitted tail, the retained binomial mass
is $\gg\pi_n(k)/\theta$, and the discarded masses are
$O(e^{-C}\pi_n(k)/\theta)$ by (8), (10) and the binomial
ratio bound $\pi_n(k-d)\le\pi_n(k)r^d$. Thus letting C
grow proves (1) and the stated window version.
