# Primes reaching one integer for the first time at a specified pair of clocks

**PROPOSED written corollary.** Use the shortcut map
$T(2v)=v,\ T(2v+1)=3v+2$, with $Q_t$ the number of
odd departures on t steps. Let $y\ge1$ be prime to 3 and
$$
           R=2^t/3^j,\qquad |j-t/2|\le C\sqrt{t\log t}.
$$
Write $U_{t,j}(y)$ for all positive x with $Q_t(x)=j$,
$T^t x=y$ and $T^i x\ne y$ for every $0\le i<t$.
For fixed $B,C,\epsilon>0$ we have as $t\to\infty$,
uniformly in this range of j and $y\le t^B$,
$$
 \boxed{\displaystyle
     \#\{p\in U_{t,j}(y):p\text{ prime}\}
       =\frac{\#U_{t,j}(y)}{\log R}
                   \big(1+O_{B,C,\epsilon}(t^{-1/12+\epsilon})\big),
       \qquad \#U_{t,j}(y)\gg_C R\,2^{-t}\binom tj .}             \tag{1}
$$
In particular there are primes making their **first**
arrival at one in exactly t steps with exactly j odd
steps, for every sufficiently large such pair. The same
formula applies with the first-visit condition removed.

For the strict record cell E of [CELLS](CELLS.md), with or
without first visit, one can allow $y\le R^\tau$ for each
fixed $0<\tau<13/47$ after replacing $\log R$ by
$\log(Ry)$ and allowing constants depending on $\tau$.
In all cases, if $y\le t^B$, the uniform integer starts
in the indicated cell also satisfy the prime-factor law
of [FACTORS](FACTORS.md) with threshold measured against
the enclosing length N below, including total variation
error $O_{B,C,\alpha,\epsilon}(t^{-1/4+\epsilon})$
on labels at least $N^\alpha$.

This uses [PRIMES](PRIMES.md), [FACTORS](FACTORS.md) and
the inverse estimates of CELLS with their dependencies.
A prime input conditioned on hitting an integer in
this range of clocks need not be typical of **all** primes.

## Proof

The count of E is $\asymp R\,2^{-t}\binom tj$ as in CELLS
by [JETS (2)](../renewal/JETS.md) and
[TAO §4](../harmonic/TAO.md), which apply on this wider
grade range as well. This is at least $R t^{-D_C}$ for
some fixed $D_C$ by Stirling. For $y\ge3$ the strict
condition already precludes an earlier hit. Indeed a
return would avoid $\{1,2\}$ and so have odd fraction
at least $\log 2/\log(10/3)>11/20$, contradicting
strictness on that suffix. For $y=1$ or 2 use a strict
cell with target 5 at $t-e,j-1$ then append the e steps
from 5 through 8 and 4 to the desired target, $e=4$ or
3 respectively. Every suffix is still strict in the sense
of odd density below $11/20$, and there was no earlier
visit to y since the path had to reach 5 first. This
gives a subset satisfying first visit with the same lower
bound up to constants, since both R and the binomial
probability change by bounded factors.

Without strictness all starts are in $[1,Ry]$ by the
nonnegative affine offset. Take $A=1$ and
$N=2^L$ the smallest power of two at least Ry, with
$y\le t^B$. With strictness take the enclosing interval
$[A,A+N)$ of CELLS, using $N\asymp R$ and $A\le Ry$,
and permit $y\le R^\tau$. Use any slightly larger fixed
exponent below $13/47$ in PRIMES if needed. In either
case the event of interest has uniform probability at
least $L^{-D}$ for some fixed D and
$$
             L=\mu t+O_{B,C}(\sqrt{t\log t}),
                        \qquad t-J_*\asymp\sqrt t\log t.
$$

Omit strict checks if applicable and first-visit checks
if applicable **only** at dates through $J_*$. Their
failure has negligible probability on the desired
terminal grade, meaning $O_a(t^{-a})$ for all fixed a.
For strictness use the binomial tail as in CELLS, since
the grade error $O_C(\sqrt{t\log t})$ is smaller than
the buffer of order $\sqrt t\log t$. For first visit
use [INTERVAL (3)](../trace/INTERVAL.md). At every
$i\le J_*$ the probability $T^ix=y$ is negligible,
since on each retained grade the channel weight per
point is at most $3^K 2^{-20\sqrt L\log_2 L}$ with
$K=\lceil L^{1/8}\rceil$. The sum over dates and grades
is harmless.

The relaxed event is a test of the terminal pair at
$J_*$. Thus PRIMES (1) and FACTORS (1) apply to it.
Restoring the discarded checks costs negligibly even
after dividing by the event probability and multiplying
by $\log(A+N)$. For the prime count without strictness
$\log(A+N)=\log R+O_B(\log t)$, and with strictness
$\log(A+N)=\log(Ry)+O(1)$. For FACTORS with $y\le t^B$
the size parameter $\eta$ is $O_B((\log t)/t)$.
These estimates prove the claims.
