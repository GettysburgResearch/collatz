# Two independent ordinary terminal observations have a density

**Explore · PROPOSED, conditional on [Terminal §2](Terminal.md).**
Use the positive shortcut $T(2x)=x,T(2x+1)=3x+2$.
For any two fixed data sets from Terminal §1, let
$\lambda_i=(g_i)_*\nu_{u_i}$. We propose
$$
                    \lambda_1*\lambda_2\ll dx .                  \tag{1}
$$
Here (1) means absolute continuity with respect to Lebesgue
measure. The data may use different targets, coordinates, cutoffs
and weights. For instance, two independent natural correction laws
conditioned on hitting their respective targets of positive mass
have a sum with a density. Differences also work. These may be
singular laws individually. This extends the three-copy argument of
[Smoothing](Smoothing.md) for these observations. We do not obtain
a square-integrable density here.

The idea is to approximate just **one** factor on a whole band of
frequencies. After a short list of possible times to a low cutoff,
we can afford to keep the exact integer where the orbit lands.
On each class the correction is an explicit smooth function of the
launch. A small set of omitted paths is charged once per band in
total variation. We need no second moment on that set.

## 1. First passage to a low cutoff

Use integral $N\to\infty$, $b=\lfloor(\log_2 N)/8\rfloor$, $B=2^b$,
$d=1-(\log_2 3)/2>0$. Put
$$
 \tau(x)=\inf\{i\ge0:T^i x\le B\},\qquad \inf\varnothing=\infty.
$$
In $[2^{4N-1},2^{4N+1})$ the following exceptions have cardinality
$O_A(2^{4N}(\log N)^{-A})$ for every fixed A,
$$
                |\tau(x)-4N/d|>\sqrt N\log N.                   \tag{2}
$$
Only the joint clock and trit input of Terminal §2 is needed here.

For real r sufficiently above b let $\pi_r$ be the law of
$\tau(\lfloor 2^v\rfloor)$ for v uniform on $[r,r+1]$.
Let S add one to a time, fixing infinity. With
$\beta=\log_2 3-1$ we have in total variation
$$
 \left\|\pi_r-\tfrac12(S_*\pi_{r-1}+S_*\pi_{r+\beta})\right\|
                     \ll_A (r-b)^{-A}.                          \tag{3}
$$
Here is the needed extension of Terminal (4)–(5). For any test
$h$ on the times of modulus at most one, apply the source-trit
argument there to $F(x)=h(1+\tau(x))$. As long as the first i
departures exceed B we have $F(x)=h(1+i+\tau(T^i x))$. On every
short clock in that argument the states before the endpoint exceed
B. Thus the weight at an odd endpoint w with total clock i is
$h(1+i+\tau(w))$, still bounded by one. The argument already
sums absolute values over **both** w and i before forgetting the
clock. Factoring out initial powers of two just adds their exponent
to i. This proves the same trit estimate on the required shell
subintervals, uniformly in h. For even launches in the original
time test use $h(\tau(x))=F(x/2)$, and for odd launches use
$h(\tau(x))=F((3x+1)/2)$. The odd images select one trit.
The interval comparison and logarithmic partial summation of
Terminal §4 give (3). There is no regularity assumption on h.

Iterate (3) with the ideal walk having increments $-1,\beta$
of equal probability. Start at $r=4N-1$ or $4N$, stop at the
first rank at most $a=b+b/100$, and cap at $\lceil40N\rceil$
steps. The accumulated variation error is $O_A(b^{-A})$. Indeed
the expected number of visits to any unit interval is bounded
independently of the initial point. After its first visit, a visit
j steps later requires a walk displacement of modulus at most one,
with exponentially small probability in j by negative drift and
Hoeffding. Consequently the sum of expected errors is bounded by
a constant times $\sum_{l\ge b/100-1}(1+l)^{-A-2}$, using (3)
with a larger exponent. This telescopes measures on a finite
binary tree. Each edge also adds one time unit. No independence
of ordinary trajectory increments is assumed.

With exception $O_A(N^{-A})$ the ideal walk stops at the lower
boundary and the time differs from $4N/d$ by less than
$\tfrac12\sqrt N\log N$. Bound deviations from the mean through
the cap by $(d/4)\sqrt N\log N$ and take a union bound.
At the terminal rank in $[a-1,a]$ the remaining ordinary time is
at most $l=\lfloor b/2\rfloor$ with failure $O(e^{-c b})$.
Indeed the probability of more than $0.55l$ odds in l steps is
exponentially small by the parity bijection on full periods of
length $2^l$, covering the interval and using its bounded relative
log density. Otherwise the multiplier is at most
$2^{-(1-0.55\log_2 3)l}$, while absence of a hit would bound
the relative additive factor by $\exp(l/(3B))$. Starting at most
at $2^{a+1}$ this would give an endpoint below B. This proves (2)
since the two log samples dominate counting measure divided by
$O(2^{4N})$.

## 2. A signed approximation with bounded energy

Let $\lambda=\lambda_1$. Use its fixed cutoff $B_0$, weight u,
observation Z in the compact interval J and coordinate g.
For large N, $B>B_0$. At the shell $Y=2^{4N}$ form a signed
(or complex) measure $\sigma_N$ by integrating
$u(x)\delta_{g(Z(x))}$ at $x=\lfloor2^v\rfloor$ against
$$
 \frac{\mathbf1_{[4N-1,4N]}(v)-\mathbf1_{[4N,4N+\beta]}(v)}
      {1-\beta}\,dv .
$$
Endpoints of intervals here are immaterial. Omit all x failing
the time test of §1, meaning the exceptions (2). Thus its
variation is bounded by a constant and each source has weight
$O(1/Y)$ in absolute value.

Use the even smooth Fourier kernels $P_j$ in [Smoothing §1](Smoothing.md),
with transform one up to $2^j$ in absolute frequency and zero
beyond $2^{j+1}$. Then
$$
 \|(\lambda-\sigma_N)*P_j\|_1\ll_A(\log N)^{-A}
                         \qquad (j=N,2N).                       \tag{4}
$$
Indeed test against any measurable f of modulus at most one.
The smoothed test $h=f*P_j$ has bounded sup norm and derivative
$O(2^j)$. Thus $u(x)h(g(Z(x)))$ has step error at most
$O(2^{2N}/x)$ above the fixed cutoff. Terminal (6) compares its
mean to exactly the displayed flux before omissions, to error
$O_A(N^{-A})$ uniformly in f, since the available margin is
$2N-O(1)$. Now apply (2) to the omissions and take the supremum.

For $j=2N+2$ we claim
$$
                \|\sigma_N*P_j\|_2^2\ll B\sqrt N\log N.          \tag{5}
$$
For each retained x with nonzero weight, write $t=\tau(x)$,
$y=T^t x$, and let q count the odd departures through t.
By (1) of Terminal and the multiplicative identity there,
$$
           Z(x)=Z(y)+\log x-\log y+q\log3-t\log2.               \tag{6}
$$
The observation is defined along this whole path since the
weight is unchanged through the arrival. There are
$O(\sqrt N\log N)$ possibilities for t, at most B for y, and
only $O(1)$ for q given t and y, by boundedness of Z and the
fixed width of the log shell. On each such triple the numbers
$g(Z(x))$ have mutual separation $\gg 1/Y$ by (6) and the lower
derivative bound. Consequently the convolution from one triple
has bounded sup norm. Indeed summing
$O(2^j(1+2^j|z-g(Z(x))|)^{-2}/Y)$ over separated points costs
$O(1+2^j/Y)$. Sum over triples, then use the bounded integral
norm of the full smoothed measure. This proves (5).

## 3. Summing wide bands

Write $K=P_{2N}-P_N$ and $\Lambda=\lambda_1*\lambda_2$.
Using (4) costs $O_A((\log N)^{-A})$ in $L^1$ to replace
$\Lambda*K$ by $\sigma_N*\lambda_2*K$. The latter is
$\sigma_N*P_{2N+2}*\lambda_2*K$ by frequency support.
By Plancherel, (5) and Terminal (2) on $|\xi|\ge 2^N$,
$$
 \|\sigma_N*\lambda_2*K\|_2
       \ll_\epsilon (B\sqrt N\log N)^{1/2}N^{-1/2+\epsilon}.
$$
This saves a fixed power of N, for instance with $\epsilon=1/16$.
It controls the integral norm on a fixed compact interval.
Outside a sufficiently large such interval the integral norm
is $O(2^{-N})$ by the Schwartz tails of K, since both factors
before smoothing have uniformly bounded variation and support
in fixed compact sets.

We have proved $\|\Lambda*(P_{2N}-P_N)\|_1\ll_A(\log N)^{-A}$.
Take $N=2^l$ and $A=2$. The differences are summable in l, so
the smoothed measures converge in $L^1$ and weakly to $\Lambda$.
This proves (1).

**What this tests.** It follows, for example, that the sums of
two positive-mass measurable subsets of the respective laws
(for positive weights) cannot have Lebesgue outer measure zero.
The independence in the convolution matters. A pair of observations
on a common orbit may cancel exactly. The argument allows positive
mass in a hypothetical exceptional component, and does not show
that every ordinary start reaches one.
