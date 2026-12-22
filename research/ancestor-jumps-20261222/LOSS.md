# A uniform loss at the next step, even when growth loses nothing

**PROPOSED.** Write $G_n$ for all strict growth survivors through
$n$ below $2^n$ and $A_n$ for their least-ancestor subset. We use
the arithmetic transfer of [Count](COUNT.md), [Transfer](TRANSFER.md)
and [Labels](LABELS.md). The mechanism for strict loss is elementary
on the limiting measure.

There exists $\epsilon>0$ such that for **every sufficiently large**
$n$,
$$
   \frac{\#\{x\in A_n:\ x\text{ still qualifies at date }n+1\}}
        {|A_n|}\le1-\epsilon.                                   \tag{1}
$$
Qualification here means strict growth and least ancestry, still
using the original launch bound $2^n$. In contrast, whenever
$\{pn\}<1-p$, the corresponding retention fraction for $G_n$
tends to one. In particular
$$
                      |A_n|/|G_n|\quad\text{does not converge}.   \tag{2}
$$
Thus although both profiles have dense jumps, they cannot be proportional.

## 1. The one-step identity

Let $x\in[0,1)$, $f=1-x$, $s_k=k+f$ for integers $k\ge0$.
Use the history measure $\nu$ of [Walk](WALK.md) and the maximum
$M(Y)$ of [Matching](MATCH.md) at its ternary endpoint $Y$.
Let $Y_e=F_e(Y)$ be the endpoint after appending $e=0,1$ and
$\sigma(e)=e-p$. Then
$$
 M(Y_e)\ge M(Y)+\sigma(e).
$$
Appending an actual letter need not preserve optimality. Define
$$
 B_k=\{M(Y)<s_k\},\qquad
 D_{k,e}=\{M(Y_e)<s_k+\sigma(e)\}\subseteq B_k.
$$
Every such event is evaluated on the original histories.
The splitting law in Walk §2 says the measure of an endpoint event
is the sum over the two appended letters of its preimage masses
times $1-p,p$. In particular pulling an event back by $j$ zeros
costs at most $(1-p)^{-j}$ times its mass.

The profile in [Sizes (1)](SIZES.md) satisfies
$$
 2^{H-1} F(\{x+p\})=
    \frac{\kappa}{2}\sum_{k\ge0}\rho^{s_k}
                     \big(\nu(D_{k,0})+\nu(D_{k,1})\big).         \tag{3}
$$
Indeed apply the splitting law to $\Phi$ on the new score grid.
For a specified letter subtract its score to return to the old grid.
New thresholds that are nonpositive give empty events. A nonpositive
old threshold gives an empty event by the extension inequality.
This accounts also for wraparound and exact zero. Finally
$2^H P(e)\rho^{\sigma(e)}=1$ for either letter. The common factor
$c_\infty$ in $F_A=c_\infty F$ cancels in retention ratios.

## 2. A strict deficit independent of the phase

Let $a_k=\nu(B_k)$ and $b_k=\nu(B_k\setminus D_{k,0})$.
The endpoint is a ternary unit almost surely. Indeed there is a last odd
letter and its output is $2\bmod3$, followed only by divisions by two. For a unit $Z$,
$$
 Z\equiv2\bmod3\ \Longrightarrow\
 M(Z)\ge1-p,\qquad M(Z/2)=\max(0,M(Z)-p).                        \tag{4}
$$
The first assertion uses the eligible one-letter odd arrival. For the
second, $Z/2\equiv1\bmod3$ permits only an even last letter in a
nonempty arrival, with predecessor $Z$. Division is in $\mathbb Z_3$.

Starting in $B_k$, either the first even append fails its test or
$M(Y_0)<s_k-p<s_k$, so we can apply the **same** test at $Y_0$.
If the first two tests pass, both $Y/2$ and $Y/4$ have maximum
strictly below $s_k-p$. One of the two is $2\bmod3$. For $k=0$
this is impossible by (4), since $s_0-p\le1-p$. For $k\ge1$ divide
that endpoint by two again. By (4) its maximum is strictly below
$s_k-1=s_{k-1}>0$ because $2p>1$. Thus either $Y/4$ or $Y/8$
belongs to the preceding sublevel set. The comparison here is
between sets on the **same** old grid. It does not assume two
successive physical phases agree.

Putting $u=(1-p)^{-1}$, the preimage bound gives
$$
        a_k\le (1+u)b_k+(u^2+u^3)a_{k-1},\qquad a_{-1}=0.        \tag{5}
$$
Choose a fixed integer $K$ with $\Phi(K)>0$, possible by finiteness
on the probability section $\eta$. Then $a_K\ge\Phi(K)$ for all
phases. Iteration of (5) gives a strictly positive phase-independent
lower bound on $\sum_{k=0}^K b_k$. Since $\rho^{s_k}\ge\rho^{K+1}$
on this range, (3) yields
$$
         \sup_{x\in[0,1)}
          \frac{2^{H-1}F(\{x+p\})}{F(x)}<1,                     \tag{6}
$$
using the uniform upper bound on $F$. No size for $K$ is required.

## 3. Transfer to ordinary fractions

Qualifying at the next date implies qualifying now because a smaller
arrival would extend by one step. The numerator of (1) is therefore
$|A_{n+1}\cap[1,2^n)|$. By Labels (1) with one leading zero it is
$(1/2+o(1))|A_{n+1}|$. Count (1) and (6) prove (1).

For $G_n$, every positive word of length $n$ has two positive
extensions if $\{pn\}<1-p$ because its final score is at least
$1-\{pn\}>p$. The physical discrepancy is exponentially small by
Count §1 and $|G_n|\asymp 2^{Hn} L_n$ by Walk (1)–(2).
Thus $|G_{n+1}|/|G_n|=2+o(1)$ on these dates. Early (1) with a
single leading bit and the positivity restrictions, converting by
the score weight as in Transfer §1, gives the asserted retention in
the original interval. On this infinite set of dates,
$$
          \frac{|A_{n+1}|}{|G_{n+1}|}
                  \le (1-\epsilon/2)\frac{|A_n|}{|G_n|}
$$
for large $n$. Since these fractions are bounded below, (2) follows.
The one-step loss is a population result. It cannot be iterated
indefinitely on a single fixed interval without further control of
the transported population.
