# Joint digit windows and auxiliary residues on one simple orbit segment

**PROPOSED.** We apply the high-frequency rotation estimate in
[Power §1](../../rotation/POWER.md) to a single trajectory. The observation
may combine one real height interval with moving binary and ternary
windows and further coprime moduli. There is no averaging over launches,
moduli, word positions or cycles. The result gives a bound on
concentration in intervals of residues. It does not give uniformity
down to the final digit of an ordinary state.

Use either of two clocks, each with $N$ distinct positive integer states
$x_0,\ldots,x_{N-1}$.

| Base $B$ | Sampling | Rotation increment $\alpha$ modulo one |
| --- | --- | --- |
| 2 | successive odd states | $\log_2 3$ |
| 3 | successive shortcut states | $-\log_3 2$ |

A full primitive period on either clock is allowed. Put
$F=\min x_t$, $\theta=H_2(\log_3 2)$ where $H_2$ is binary entropy
in bits, and $e(v)=\exp(2\pi i v)$. Fix $\epsilon>0$ and $C>0$.
Write
$$
      L=N^{C},\qquad U=\min\{L,\ N^{-\epsilon}
                      \max(N^{1/\theta},F)\}.
$$
All estimates below are uniform in the segment and in any real
scale $H>0$. The implicit constants and positive exponents may
depend on the fixed parameters and the fixed number of tests.

## 1. A real frequency band

Let $v_t=\{\log_B(x_t/H)\}$ and let $J\subset[0,1)$ be an interval.
There is an $\eta>0$ such that for $1\le |A|\le U$,
$$
 \boxed{\quad
 \frac1N\left|\sum_{t<N}{\bf1}_J(v_t)e(A B^{v_t})\right|
                  \ll |A|^{-1}+N^{-\eta}.\quad}                  \tag{1}
$$
The zero-frequency average is $|J|+O(N^{-\eta})$. Arbitrary real
frequencies are allowed, including frequencies of either sign.

For example let $d=d(N)\to\infty$ be the number of digits skipped
**after the leading digit**. The frequency of any specified word of
length $m$ in the next $m$ base-$B$ digits differs from $B^{-m}$ by
$$
                         O(B^{-d}+N^{-\eta'})                     \tag{2}
$$
when $B^d\le N^{1/\theta-2\epsilon}$ and $B^{d+m}\le
N^{1/\theta-\epsilon}$. The error is absolute, so the assertion
has relative content for $m$ a sufficiently small fraction of these
logarithmic scales and $m<d$ with $d-m\to\infty$. States too short
for the word count as misses. The power $1/\theta$ is about $1.053$.
A large floor extends the range by (1), for polynomial frequencies.

Indeed the word test takes $H=1$ and cuts the fractional part
$\{B^d B^{v_t}\}$ into intervals of length $B^{-m}$. The discrepancy
inequality of Erdős and Turán through $\lfloor N^{\epsilon/2}\rfloor$
uses (1) at $A=h B^d$, the term $1/|A|$ costing $O(B^{-d})$
after summing with weight $1/h$. Increase $C$ if necessary.
The number of states too short is $O((B^{d+m})^\theta)$ by
the count in §3. It costs at most $O(N^{-\epsilon\theta})$ in
the average. The same computation with a separate $J$ gives a
joint limit with the leading significand.

## 2. Several moduli at the very same dates

Take a fixed number $s\ge1$ of pairwise coprime integers $m_i>1$.
Put $P=\prod_i m_i$ and $m_*=\min_i m_i$. Assume $m_*\ge N^\epsilon$ and
$$
                         H/P\ge N^\epsilon,\qquad
                     H/m_*\le U N^{-\epsilon}.                   \tag{3}
$$
For intervals $I_i\subset[0,1)$, some $\delta>0$ gives
$$
 \boxed{\quad
 \frac1N\#\{t<N:\ x_t\in H B^J,\ \{x_t/m_i\}\in I_i\ (1\le i\le s)\}
       \ \le\ |J|\prod_i |I_i|+O(N^{-\delta}).\quad}             \tag{4}
$$
Here $H B^J=\{H B^v:v\in J\}$. On the whole orbit, with $v_t\in J$
and $x_t$ **replaced inside the residue tests** by
$Y_t=H B^{v_t}$, the upper bound becomes an equality up to the
same error. This comparison uses only the nonnegativity of the box test.

To check this, let $0<\|h\|_\infty\le N^{\epsilon/2}$ for a vector
$h\in\mathbb Z^s$. By coprimality
$\sum_i h_i/m_i$ is nonzero, since vanishing would force
$m_i\mid h_i$ for every $i$. Thus
$$
          N^\epsilon\le H/P\le
          |A|=H\left|\sum_i h_i/m_i\right|
                       \le sN^{\epsilon/2}H/m_*\le U .
$$
Apply (1) at this frequency and use the zero-frequency estimate
for $J$. The Erdős–Turán–Koksma bound for boxes costs at most
$O_s((1+\log N)^s)$ times the largest error plus
$O_s(N^{-\epsilon/2})$. Equivalently apply the ordinary probability
version to the points in $J$ and multiply by their proportion,
taking the empty case directly. This proves the folded assertion.
Restricting to $x_t\in H B^J$ gives $Y_t=x_t$ there. Positivity
permits this restriction for the upper bound. There is no assumption
that selecting an octave is independent of the digit tests.

For example take $m_1=2^a,m_2=3^b$ both of order $N^{1/3}$,
$H=N$, and either clock. For small fixed $\epsilon$, (3) and the
minimum-modulus condition hold. Consequently the count in the
height interval and in **any** binary word of $l$ bits immediately
below position $a$ and **any** ternary word of $j$ trits immediately
below position $b$ is at most
$$
                         N(|J|2^{-l}3^{-j}+O(N^{-\delta})).
$$
One can also take $H=N^{1.1}$ with the same moduli, where the
origin count alone need not force the entire height interval to be
sparse. Extra prime powers can be included under (3). Increments
at the two small primes are observed on ordinary states, not on
an independent product of inverse and forward words.

## 3. Cost of replacing the real phase by a rotation

The exact increments are
$$
         v_{t+1}=v_t+\alpha+\lambda_t\pmod1,\qquad
            0\le\lambda_t\le C_0/x_t ,
$$
where $\lambda_t=\log_B(1+1/(3x_t))$ at odd departures and is zero
at even ones. On either clock the number of states at most $Z$ is
$O(Z^\theta)$ uniformly for $Z\ge1$. This follows, for example,
from [Critical](../renewal/CRITICAL.md) or the origin recursion in
[Norm §4](NORM.md) with the last $\lfloor\log_2 Z\rfloor$ dates
discarded at each recursive call. For odd sampling one may fill
in the intervening shortcut states. A repeat before the final odd
state would repeat an odd state at or before that endpoint.
Consequently, by dyadic summation and alternatively by the floor,
$$
          \sum_{t<N}\min(1,Y/x_t)
                       \ll\min(Y^\theta,NY/F),\qquad Y\ge1.      \tag{5}
$$

Partition into blocks of $T=\lfloor N^\tau\rfloor$ consecutive dates
with $0<\tau<\min(1/2,\epsilon\theta/3)$. Within a full block use
the exact initial angle and then constant rotation. If
$E=\sum\lambda_t$ in this block, the normalized error in the
exponential is $O(\min(1,|A|E))$ outside angles within $E$ of the
cut or of the endpoints of $J$. The proportion of exceptional angles
is $O(\min(1,E)+N^{-c})$ by rotation discrepancy, for some $c>0$.
Hence replacing the angles throughout, including the final incomplete
block at its trivial cost, costs
$$
     \ll T/N+N^{-c}+\frac{T}{N}\sum_{t<N}\min(1,|A|/x_t).
$$
For zero frequency use $1$ in place of $|A|$. When $|A|\le U$
the last term saves a fixed power by (5), using the first bound
if $N^{1/\theta}\ge F$ and the second otherwise. At zero the first
bound alone suffices. This localized error estimate is useful when
a few states are far smaller than the tested real frequency.

## 4. The rotation estimate used above

Here are details for both bases, following [Power §1](../../rotation/POWER.md)
with the scale changed. We use only the finite-type estimate
$\|q\alpha\|\gg q^{-D}$ for a fixed $D\ge1$, as in that note
by the classical linear forms in logarithms bound. The reciprocal
rotation has the same property by taking the nearest integer and
interchanging the numerator and denominator.

For $v_t^*=\{v+t\alpha\}$, the geometric sum estimate and Erdős–Turán
through $T^{1/(2D+2)}$ give interval discrepancy $O(N^{-c})$ with
some $c>0$. Write $S(A)$ for the normalized sum on the left of
(1) on this mechanical block with $v_t^*$ in place of $v_t$.
For $1\le |A|\le N^{c/4}$, replacing the sum by the integral
costs $O((1+|A|)N^{-c})$ by bounded variation. The integral is
$O(1/|A|)$ by integration by parts.

For larger frequencies choose $0<\xi\ll c/(D+1)$ with
$3D\xi<c/8$ and $2\xi<\tau$. Dirichlet gives $q\le N^\xi$
and $q\alpha\equiv\zeta\pmod1$ with
$N^{-2D\xi}\le|\zeta|\le2N^{-\xi}$. Average over shifts
$jq$, $0\le j<Q=\lfloor N^{\xi/3}\rfloor$. Crossing either end
of the block costs $O(Qq/T)$ and crossing any angular endpoint
costs $O(Q|\zeta|+N^{-c})$. On the remaining terms the amplitude
is multiplied by $B^{j\zeta}$ without changing the interval test.
Cauchy–Schwarz in time and expansion of the square then give
$$
      |S(A)|^2\ll N^{-c'}+
             \max_{0\le j<l<Q}|S(A(B^{j\zeta}-B^{l\zeta}))|
$$
for some $c'>0$, including the diagonal cost $1/Q$. The ratios
of new to old absolute frequencies lie between $N^{-3D\xi}$
and $N^{-\xi/2}$ for large $N$. Starting below $N^C$ we therefore
reach the integral range after boundedly many steps, landing above
$N^{c/8}$. Taking the successive square roots still saves a fixed
power of $N$. This proves the estimate required in §3 and hence (1).

## 5. Limits and comparison

[L. Weaver, paper 170](https://rstation.ai/problems/collatz/papers/170)
studies binary windows in the two-adic setting averaged over heights
and gives a biased-parity obstruction. [Freelan Lab, paper 203](https://rstation.ai/problems/collatz/papers/203)
treats words appearing somewhere in a fixed number of leading digits,
also in other bases. The tests above fix a growing offset or several
ordinary moduli, using the high-frequency estimate of Power. No
priority claim is intended.

Even the folded equality controls interval counts to an **absolute**
error $O(N^{-\delta})$. Covering arbitrary sparse sets of permitted
low-bit itineraries by too many intervals loses that estimate.
The result gives no conditional independence from the remaining
lower digits and does not settle escape or the cycle problem.

[check_bands.py](check_bands.py) checks exact folded words, combined
frequencies, and both one-step identities on finite inputs.
