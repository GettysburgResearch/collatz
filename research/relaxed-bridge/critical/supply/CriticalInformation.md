# Critical information and the running minimum

**Explore · PROPOSED.** Sample independent gaps at the entropy
boundary and observe the ternary address they produce. We obtain
a one-sided pathwise approximation unconditionally. If the
derivative limit from [CriticalTree](CriticalTree.md) is nonzero,
we get a matching approximation on the entire diffusive time
scale and a sharp entropy asymptotic. Positivity itself remains
open. An additional finite-law criterion for positivity uses
ordinary independent gaps conditioned only up to the observation
date.

## 1. Setup

Use the notation of [CriticalTail](CriticalTail.md). Thus
$\beta=a_*$, $p_g=\beta^{-1}(1-1/\beta)^{g-1}$,
$\lambda=\log(\beta/(\beta-1))$ and independent increments
$\delta_g=\lambda(g-\beta)=-\log(3p_g)$ have mean zero and
variance $\sigma^2=\lambda^2\beta(\beta-1)$. Write
$$
 S_j=\sum_{i=1}^j g_i,\quad V_j=\lambda(S_j-\beta j),\quad
 A_j=-\min_{0\le i\le j} V_i,\quad
 Y_j=\sum_{i=1}^j3^{i-1}2^{-S_i}\bmod3^j.
$$
The density relative to ternary Haar probability $H$ on this
trit partition is $F_j(y)=3^j\Pr_p(Y_j=y\bmod3^j)$.
Put $I_j=\log F_j(Y_j)$ with $I_0=0$. Then
$$
 \mathbb E_p I_j=j\log3-\mathcal H(Y_j),\qquad
 -\log\Pr_p(g_1,\ldots,g_j\mid Y_j)=V_j+I_j,                     \tag{1}
$$
evaluating the conditional probability at the actual word.
Write $D$ for the almost sure limit under Haar of the signed
derivative martingale in [CriticalTree §1](CriticalTree.md).
In this note nonzero means nonzero on a set of positive Haar
measure.

The unconditional bound, for $t\ge0$, is
$$
            \Pr_p\{\max_{j\le n}(A_j-I_j)>t\}
                    \le(n+1)^2 e^{-t}.                           \tag{2}
$$
If $D$ is nonzero, we have the following stronger conclusions.
$$
 \boxed{\begin{aligned}
    &\mathbb E_p\max_{j\le n}|I_j-A_j|=o(\sqrt n),\\
    &\mathcal H(Y_n)=n\log3-\sigma\sqrt{2n/\pi}+o(\sqrt n),\\
    &\mathcal H(g_1\mid Y_n)\sim\sigma/\sqrt{2\pi n}.
 \end{aligned}}                                                  \tag{3}
$$
Thus $I_n$ records the depth of the lowest cost excursion, while
the information still missing about the word is given by the
rise from that minimum, both up to $o(\sqrt n)$ in mean absolute
error. By the invariance principle the processes in (1),
namely $(I_j,V_j+I_j)$ at $j=\lfloor nt\rfloor$, divided by
$\sigma\sqrt n$, have joint limit
$$
        \left(-\min_{s\le t}W_s,\quad W_t-\min_{s\le t}W_s\right)
                    \quad(0\le t\le1)
$$
for standard Brownian motion $W$.

## 2. Prefix and suffix bounds

Write $I_l^{(i)}$ for the log density calculated from the
$l$ fresh gaps starting immediately after position $i$.
At each $i\le j$, retain the actual prefix of $i$ gaps among
all words with code $Y_j$. The remaining code is acted on by
a translation and the multiplier $3^i2^{-S_i}$, so
$$
                     I_j\ge -V_i+I_{j-i}^{(i)}.                 \tag{4}
$$
Each last term is below $-t$ with probability at most $e^{-t}$
by integrating its density on that event. A union bound gives
(2). We also have, for deterministic $l\le m$,
$$
                  \Pr_p(I_m<I_l-t)\le e^{-t}.                   \tag{5}
$$
Indeed integrate the depth-$m$ density on the cylinders
where $F_m<e^{-t}F_l$, and then bound by the integral of
$e^{-t}F_l$. This applies to shifted copies as well.

## 3. An upper bound from the derivative mass

Assume $D$ is nonzero. For $a\ge0$ let $B_a$ be the event
under $H$ that **all** words admitted at a source have every
$V_j\ge-a$. We use the following results of
[CriticalTail §§3–5](CriticalTail.md), with
$d_0=\lambda(\beta-1)$.

* $H(B_a^c)\le e^{-a}$ and
  $\int\min(D,e^a)\,dH=a+o(a)$ as $a\to\infty$.
* There is a nonnegative integrable $D^a$, equal to $D$ on
  $B_a$, of integral $h(a)$ with $a<h(a)\le a+d_0$.
  For every event $E$ on the first $n$ trits,
  $$
    \mathbb E_p[\mathbf1_{\{Y_n\in E,\ A_n\le a\}} h(a+V_n)]
                            =\int_E D^a\,dH .                    \tag{6}
  $$
  Here $h(v)=v-\mathbb E_p[v+V_{\tau_v}]$ at $v\ge0$, where
  $\tau_v$ is first passage strictly below $-v$.

Consequently for every event $E$ as in (6),
$$
 \int_E D^a\,dH\le
     h(a)-\int\min(D,e^a)\,dH+1+e^aH(E).                         \tag{7}
$$
Indeed bound the integral of $D^a$ over $E^c$ below by the
truncated integral over $B_a\cap E^c$. This is where full
normalization of the critical tail in [CriticalTail (2)](CriticalTail.md)
matters.

Let $a=c\sqrt n$ for any fixed $c>0$ and take
$E=\{F_n>e^{a+\delta\sqrt n}\}$, $\delta>0$. Then
$H(E)\le e^{-a-\delta\sqrt n}$, so (7) is $o(\sqrt n)$.
On $A_n\le a$ and $V_n+A_n\ge\epsilon\sqrt n$,
$h(a+V_n)\ge\epsilon\sqrt n$. Thus (6) shows
$$
     \Pr_p(I_n>a+\delta\sqrt n,\ A_n\le a,\
                         V_n+A_n\ge\epsilon\sqrt n)\to0.
$$
Use a finite mesh of positive $c$ spaced by $\delta$ up to
a large fixed $K$, starting at $\delta$. This bounds the
probability of $I_n>A_n+2\delta\sqrt n$ up to the events
$A_n>K\sqrt n$ and $V_n+A_n<\epsilon\sqrt n$.
Both $A_n/\sqrt n$ and $(V_n+A_n)/\sqrt n$ individually
converge in distribution to $\sigma|N|$ for a standard normal
$N$, by reversing increments for the second, the invariance
principle and the reflection principle. Taking $K$ large and
$\epsilon$ small, then using (2), proves
$(I_n-A_n)/\sqrt n\to0$ in probability.

The maximum on $0\le j\le n$ satisfies the same convergence.
Use deterministic mesh dates $\lfloor i n/m\rfloor$ for
$0\le i\le m$ and bound each $I_j$ by the next mesh value
plus $3\log(n+1)$ by (5), off a set of probability tending
to zero. The maximum increase of $A$ within one mesh interval
divided by $\sqrt n$ tends to zero in probability as first
$n\to\infty$, then $m\to\infty$, by the invariance principle
and continuity of Brownian paths. Apply (2) to the other side.

## 4. From tightness to mean convergence

For clarity, the following upgrade uses only tightness of
$I_n/\sqrt n$ and the independent gap law. We claim
$$
               \sup_{n\ge1}\Pr_p(I_n>t\sqrt n)\ll t^{-2}
                                      \qquad (t\ge1).             \tag{8}
$$
Choose $K$ large and fixed. For large $t$ put
$k=\lfloor t^2/K^2\rfloor$, $N=kn$.
For the $k$ disjoint length-$n$ blocks, (4) and (5) give,
outside an event of probability at most $k e^{-t\sqrt n/3}$,
$$
       I_N\ge\max_{0\le i<k}\{I_n^{(in)}-V_{in}\}-t\sqrt n/3.
$$
Indeed apply (4) at $in$ and then (5) on the suffix from
length $n$ to length $N-in$.
By tightness and the square maximal inequality for the walk,
both $I_N$ and $\max_{i<k}V_{in}$ are at most $t\sqrt n/3$
with joint probability at least $3/4$ for sufficiently large
$K$, since $t\sqrt n\ge K\sqrt N$. It follows that for large
$t$,
$$
       (1-\Pr_p\{I_n>t\sqrt n\})^k
       =\Pr_p\{\max_{i<k}I_n^{(in)}\le t\sqrt n\}\ge1/2 .
$$
This proves (8). The same bound holds for
$\max_{j\le n} I_j$ with a change of constant, by (5) at final
date $n$ and a union bound with error $(n+1)e^{-t\sqrt n/2}$.
By (2) and the square maximal inequality for $A$,
$\max_{j\le n}|I_j-A_j|/\sqrt n$ is uniformly integrable.
This proves the first line of (3).

The second line follows by (1) and
$\mathbb E_p A_n/\sqrt n\to\sigma\sqrt{2/\pi}$, again using
the square maximal inequality. For the last line note that
$$
      \mathbb E_p I_n-\mathbb E_p I_{n-1}
                       =\mathcal H(g_1\mid Y_n).
$$
Indeed $\mathcal H(g_1)=\log3$, and given $g_1$ the remaining
$n-1$ trits are an affine unit image of the corresponding
independent code. The differences are nonincreasing by
conditioning. Taking difference quotients over lengths
$\lfloor(1\pm\eta)n\rfloor$ and $n$, then sending $\eta$ to
zero gives the stated equivalent. Unconditionally (2) still
gives $\liminf_n\mathbb E_p I_n/\sqrt n\ge\sigma\sqrt{2/\pi}$.

## 5. Observing a walk conditioned only to the current date

Use the law of the independent gaps conditional on $A_n=0$.
There is a dichotomy for $X_n=\sqrt n F_n(Y_n)$ under these
finite conditional laws.

* If $D=0$ almost everywhere under $H$, $X_n\to\infty$ in
  probability.
* If $D$ is nonzero, $X_n$ and $1/X_n$ are both tight.
  Equivalently $I_n+\frac12\log n$ is tight.

To prove this, observe
$\Pr_p(A_n=0)\asymp n^{-1/2}$.
The upper bound is [CriticalTree (5)](CriticalTree.md).
For the lower bound, the first moment of
$V_n\mathbf1_{\{A_n=0\}}$ tends to $h(0)>0$ by stopping,
while its second moment is $O(\sqrt n)$ by
[CriticalTree §4](CriticalTree.md). Apply Cauchy–Schwarz.
Consequently the conditioned trit density is bounded above
by $C\sqrt n F_n$. This gives the tightness of $1/X_n$
in either case. If $D=0$, $\sqrt n F_n\to0$ in Haar probability
by [CriticalTree §4](CriticalTree.md), so
$\int_{\sqrt n F_n\le K}\sqrt n F_n\,dH\to0$ for every fixed
$K$, proving the first case.

If $D$ is nonzero then under the conditioning the probability
of $V_n<\epsilon\sqrt n$ is $O((\epsilon+n^{-1/2})^2)$ by
the local barrier bound of [CriticalTree (5)](CriticalTree.md),
summing the possible heights at spacing $\lambda$.
On the complement (6) at $a=0$ and $h(V_n)\ge\epsilon\sqrt n$
show that the conditional probability of $X_n>K$ there is
at most
$$
                     \frac C\epsilon
                          \int_{\sqrt n F_n>K} D^0\,dH .
$$
This tends to zero uniformly in $n$ as $K\to\infty$, by
Haar tightness of $\sqrt n F_n$ and integrability of $D^0$.
Taking $\epsilon$ small proves the second case.

These are results for random trit addresses. The entropy
asymptotic in (3) requires the nonzero alternative. The
finite conditional test does not establish that alternative,
and the running minimum comparison does not apply to a fixed
positive target.
