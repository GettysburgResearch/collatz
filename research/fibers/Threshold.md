# The sharp moment threshold and a one-power gain for survivors

**Explore · PROPOSED.** We combine [Positive](../cycle-obstruction/Positive.md)
with [Pressure](Pressure.md). Only the sharp **upper** bound on
the tail needs the pressure formula, hence the proposed Rényi
estimate of [Composite](../adversarial/Composite.md). The lower
bound, including divergence at the endpoint for ordinary
Collatz, is elementary and uses a first passage time.

## 1. Statement

Use the chronological map multiplicity $M_n$ of [Zero drift](ZeroDrift.md)
for the shortcut with fixed odd multiplier $a\ge3$, additive 1.
Sample independent parities of bias $p=\log_a2$, so the mean of
the log multiplier is zero. All logs below are natural.
There is a unique $q>1$ satisfying
$$
            \frac{(ap)^{1/q}}a+(1-p)^{1/q}=1.
$$
Put $\beta=q-1$. We have
$$
 \boxed{\quad
  z^{-\beta}(\log z)^{-\beta/2}\ll
    \Pr_p(M_\infty>z)\le z^{-\beta+o(1)}\quad(z\to\infty).
       \quad}                                                   \tag{1}
$$
Consequently $\mathbb E M_\infty^b$ is finite for $b<\beta$
and infinite for $b>\beta$. It is infinite also for $b=\beta$
if $\beta\le2$. For $a=3$,
$$
   p=0.6309297535\ldots,\qquad
   \beta=0.1234383446\ldots .
$$

There is a different bound with a surviving driver. Suppose a
sequence of length-$k$ laws gives each prefix of length $j\le k$
probability at most $C(j+1)^D$ times its iid critical probability,
with fixed $C,D$. Suppose also all its prefixes satisfy
$a^{Q_j}\ge 2^j$. Then with the **unrestricted** multiplicity
counting even rivals that have fallen below the threshold,
$$
       \boxed{\quad\sup_k\Pr(M_k>z)\le z^{-q+o(1)}.\quad}         \tag{2}
$$
In particular there is a uniformly bounded moment of order
**strictly above one**, whereas even the first moment is infinite
in the limiting iid model for 3. For $a=3$, the uniform laws on all
multiplier survivors at each length satisfy these hypotheses by
[Restart §5](Restart.md) and its cited Ballot estimate. The same
tail bound applies to their limiting process. We make no claim
that the exponent in (2) is sharp.

## 2. The change of bias

In the defining equation of §1, write $s=1/q$. The left side
is strictly convex in $s$, is $1+1/a$ at zero, and is 1 at
one with derivative $p\log a-H(p)=\log2-H(p)>0$, since $a$
is odd. This proves the assertion on the root. Write
$$
     u=(ap)^{1/q}/a,\qquad 1-u=(1-p)^{1/q}.
$$
Thus $p=a^{q-1}u^q$, $u<p$, $au>1$, and $u,v=p$ are exactly
the two thresholds of [Pressure (1)](Pressure.md).
Under the iid $u$ law the walk
$$
     A_j=-Q_j\log(au)-(j-Q_j)\log(1-u)
$$
has strictly positive mean increment
$d=H(u)-u\log a$, by the negative derivative at the interior
root in $s$. On every prefix,
$$
                   \Pr_p(w)/\Pr_u(w)=e^{-\beta A_j}.           \tag{3}
$$

Take $T=\log z$ large, $B=T+\tfrac12\log T+C_0$, and stop
the walk on first exceeding $B$. At the crossing date $j$,
$$
                  B<A_j\le B-\log(1-u).
$$
With probability at least $3/4$ under $u$ the crossing falls
within $K\sqrt T$ of $B/d$ for large fixed $K$ and all large
$T$. Indeed apply the maximal inequality to the centered
bounded walk through $\lceil2T/d\rceil$ steps. The constant
$K$ can be fixed before choosing $C_0$.

For each such date the overshoot interval permits at most
one grade $h$, since changing $h$ changes $A_j$ by
$\log(au)-\log(1-u)>-\log(1-u)$ in absolute value.
At most $a^h e^T$ words of this grade can have $M_j\le e^T$,
since there are at most $a^h$ maps. Their total $u$ probability
is at most $e^{T-A_j}\le e^{-C_0}/\sqrt T$. Summing over the
window and taking $C_0$ large leaves probability at least
$1/2$ on stopped prefixes with $M_j>e^T$. They are disjoint
cylinders. Use (3), the overshoot bound and monotonicity of
$M_j$ to obtain the lower bound in (1). In fact a finite
horizon $\lceil2T/d\rceil$ suffices. Tail integration gives
the endpoint assertion.

This proof also gives the displayed lower bound for any
$0<p<1$ with $H(p)<p\log a$, with the corresponding root
and the monotone limit allowed to be infinite. Compare the
fair-coin critical moment sum in
[Stabilization §2](../adversarial/Stabilization.md).

## 3. Preserving the exponent in the dyadic argument

At the critical bias $p=\log_a2$, [Pressure (1)](Pressure.md) gives
$$
                    \mathbb E_p M_m^\beta=e^{o(m)}.            \tag{4}
$$
Indeed for grade fraction $x$ the log rate after weighting is
$P_x(q)+x\log p+(1-x)\log(1-p)\le0$. The middle line is
exactly zero after weighting, and both concave pieces lie
below its continuation. Uniformity of the upper bound follows
by extracting a convergent subsequence of any maximizing grades.
There are only $m+1$ grades, and $M_m\ge1$.

One cannot send $m$ to infinity in (4) at a fixed tail
threshold. Instead set $N=\lceil T^4\rceil$.
[Positive (2)](../cycle-obstruction/Positive.md) gives
$\Pr_p(M_\infty>M_N)=e^{-\omega(T)}$ as an upper bound.
Fix $\epsilon>0$ small and use the one-step estimate
[Positive (8)–(9)](../cycle-obstruction/Positive.md) with parameter
$t=D_0 T$ for a sufficiently large constant $D_0$. On each step
$m\mapsto\lfloor m/2\rfloor$ with $m\ge L t$, it multiplies
the next probability by at most 4, adds an error $O(e^{-ct})$
and lowers the log threshold by at most
$$
           C\left(\log(em)+t\sqrt{t/m}\log(em/t)\right).
$$
Here $\delta=0$ in that proof. The constants are independent
of $L$ once it is sufficiently large. The lower restriction
$t\ge\log^2(eN)$ holds for all sufficiently large $T$.

Stop the iteration just below $Lt$. There are $O(\log T)$
steps so the probability factors cost only a polynomial in $T$.
The total threshold loss is
$$
                 O(\log^2 T)+O(t L^{-1/2}\log(eL)).
$$
This follows by summing in reverse order over at least
geometrically increasing ratios $m/t$. Choose $D_0$ so that
$cD_0>\beta+1$, and **then** take $L$ so large that the total
loss is at most $\epsilon T$ for all large $T$. At the remaining
length $m\asymp_{\epsilon,a} T$, Markov's inequality and (4)
give
$$
 \Pr_p(M_\infty>e^T)
 \le e^{-\beta(1-\epsilon)T+o(T)}+e^{-(\beta+1)T+o(T)} .
$$
Let $\epsilon$ decrease to zero. This proves (1).

## 4. Conditioning on survival

Take $m=\min(k,\lceil T^4\rceil)$. A change at any later
date $j$ is a cylinder event through that date, of iid
probability bounded by [Positive (2)](../cycle-obstruction/Positive.md)
at $j-1$. Multiplying by $C(j+1)^D$ and summing gives
$e^{-\omega(T)}$ as an upper bound, uniformly in $k$.

At length $m$ every surviving word has
$$
 S(w)=\sum_{i:w_i=1}2^i a^{-Q_{i+1}}\le m .
$$
By [Zero drift (3)](ZeroDrift.md), $r_w+S(w)$ is constant
in each map fiber and the $r_w$ are distinct integers.
Thus at most $m+1$ words in each fiber survive. Conditional
on a fiber the iid word is uniform, so
$$
 \Pr_p(M_m>e^T,\ \text{survival to }m)
     \le (m+1)e^{-T}\Pr_p(M_m>e^T).
$$
Multiply by the prefix density bound and use (1), absorbing
the polynomial in $T$. This proves (2). In particular one
gets convergence of every moment of order below $q$ if the
prefix laws converge, by the change-date bound and uniform
integrability. A single prescribed orbit need not obey the
density bound. The proof does not control its individual fiber.
