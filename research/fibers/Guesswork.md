# Guessing the complete gap history from its trits

**Explore · PROPOSED.** There is a literal rank interpretation
of chronological multiplicity. We get an exact exponential
moment rate and all exponential upper-tail rates in the
observation depth. At ordinary zero drift, the limiting rank
is finite almost surely in a suitable coupling but has infinite
mean. In fact the mean number of guesses grows as
$(1.3652303186\ldots)^{h+o(h)}$.

The coding identity, monotonicity, and the exponential **lower**
bounds below are elementary. The exponential upper uses the
proposed Rényi rate of [Composite](../adversarial/Composite.md).
The limiting tail at zero drift also uses [Threshold](Threshold.md).

## 1. An exact identity, including the hidden clock

Use the iid positive geometric gaps of [Recovery](Recovery.md)
with parameter $0<p<1$. Allow a fixed odd multiplier $a\ge3$,
observing the address
$$
       Z_h=\sum_{j=1}^h a^{j-1}2^{-g_1-\cdots-g_j}\pmod{a^h}.
$$
At 3 these are $h$ trits. Given $Z_h$, a candidate gap history
of total length $n$ has posterior probability proportional to
$$
                      w_p(n)=p^h(1-p)^{n-h}.
$$
Order the compatible histories by decreasing probability,
breaking ties by any fixed rule. Put $G_h$ for the number of
guesses through the true history, starting at one. This ordering
minimizes the probability of failure after each fixed number
of guesses. Also let $R_h$ count **all** candidates with at
least the true posterior probability, including all ties.

Use the chronological binary word $W$ starting with a one,
whose successive zero runs after the ones have lengths
$g_h-1,\ldots,g_1-1$. It has length $n$. Then
$$
                         \boxed{R_h=M_n(W).}                     \tag{1}
$$
Indeed $Z_h=2^{-n}B(W)\bmod a^h$ is the canonical map constant.
Every candidate of length at most $n$ gives a word of length
$n$ in this same map fiber by padding with **leading zeros**
in chronological order. Each leading zero doubles $B$ and
adds one to the length, preserving the constant. Conversely
delete the leading zeros of each sibling, obtaining exactly
one candidate. These operations are inverse.

Conditional on $Z_h,n$, the rank $G_h$ is uniform on the last
tie block ending at $R_h$. In particular
$$
       \Pr(G_h\le x\mid Z_h,n)\le \min(1,x/R_h).                \tag{2}
$$
Its distribution does not depend on the tie rule. All statements
on actual simultaneous ranks below assume the tie rule fixed
independently of the sampled history.

For a coupling of the **one-depth laws**, start with a one and
then iid Bernoulli-$p$ letters in chronological order. Stop just
before the $(h+1)$st one, giving length $N_h$. The $h$ completed
gaps are independent geometric variables. Reversal preserves
their law, so (1) gives $R_h\stackrel{d}=M_{N_h}$ at each $h$.
These coupled ranks increase to $M_\infty$ conditioned on the
first letter being one. This coupling is different from keeping
one fixed sequence $g_1,g_2,\ldots$ and observing more trits.
Section 5 determines the extremes in that latter experiment.

## 2. Moment rates

For any $b\ge0$ let $q=1+b$, $r=1-(1-p)^{1/q}$. Then
$$
 \boxed{\displaystyle
  \lim_{h\to\infty}\frac1h\log\mathbb E G_h^b
  =\lim_{h\to\infty}\frac1h\log\mathbb E R_h^b
  =J(b)=\max\left(0,\log\frac{p\,a^{1-q}}{r^q}\right).}         \tag{3}
$$
Indeed put $m_n(z)=m_{n,h}(z)$ as in [Pressure](Pressure.md)
and $m_{h-1}=0$. The number of candidates of **exact** length
$n$ at $z$ is $m_n(z)-m_{n-1}(z)$ by (1). Thus
$$
 \mathbb E R_h^b=\sum_{n\ge h,z} w_p(n)
                            (m_n-m_{n-1})m_n^b .
$$

Since $y^q-x^q$ is between $(y-x)y^{q-1}$ and
$q(y-x)y^{q-1}$ for $0\le x\le y$, telescoping gives
$$
   \frac pq S_h\le \mathbb E R_h^b\le p S_h,\qquad
           S_h=\sum_{n\ge h,z} w_p(n)m_n(z)^q .                 \tag{4}
$$
All sums converge by $m_n\le\binom nh$ at fixed $h$.
By (2) the moments for $G_h$ differ by at most a constant
factor. In fact replacing the difference times $m_n^b$ by
the difference of partial sums of $j^b$ gives
$\mathbb E G_h=(1+p S_h)/2$ at $b=1$.

With $\sigma_{r,h}$ the address law of bias $r$,
$$
    \sum_{n\ge h} w_r(n)m_n(z)=\sigma_{r,h}(z)/r
$$
by the same telescoping. Since $w_p(n)=(p/r^q)^h w_r(n)^q$,
$$
              S_h\le (p/r^q)^h r^{-q}
                        \sum_z \sigma_{r,h}(z)^q .
$$
For $q>1$ the log rate of the sum is
$\max((1-q)\log a,\log(r^q/(1-(1-r)^q)))$ by
[Composite §§1–4](../adversarial/Composite.md). The second
term cancels the tilt, giving the upper bound in (3).
The case $q=1$ is immediate.

For the lower bound use only $n$ nearest $h/r$.
By Jensen on $a^h$ cells this term contributes at least
$$
          (p/r^q)^h a^{(1-q)h}
                   \left(w_r(n)\binom nh\right)^q
$$
to $S_h$, and the last factor has log size $O_q(\log h)$
by Stirling. Both guess counts are at least one. This proves
(3). In particular at $p=\log_3 2$ the base for the mean is
$p/[3(1-\sqrt{1-p})^2]$.

## 3. The full tail in observation depth

First suppose $H(p)<p\log a$. Write $\beta$ for the positive root
in [Threshold §1](Threshold.md), with the present $p$.
For every $t>0$ and $A_h$ either $R_h$ or $G_h$,
$$
  \boxed{\displaystyle
    \lim_{h\to\infty} h^{-1}\log\Pr(A_h>e^{th})
                    =-\sup_{b\ge0}\{bt-J(b)\}.}                \tag{5}
$$
Indeed $J$ vanishes through $\beta$ by strict convexity in
$1/q$ as in Threshold. Above $\beta$,
$$
                   J'(b)=H(r)/r-\log a .
$$
This is strictly increasing to infinity, since $r$ decreases
to zero and the derivative of $H(r)/r$ in $r$ is
$\log(1-r)/r^2$. Its right limit $t_*$ at $\beta$ is positive
by the derivative sign at the root.

Markov gives the upper bound. For $t\ge t_*$ take any
$v>t$ and choose $b>\beta$ with $J'(b)=v$. Weight the law
by $A_h^b/\mathbb E A_h^b$. Then $h^{-1}\log A_h$ is within
any fixed $\epsilon>0$ of $v$ except for exponentially small
mass, by the estimates at $b\pm\delta$ for sufficiently
small $\delta>0$ and differentiability. Taking $\epsilon<v-t$
gives a lower rate $J(b)-b(v+\epsilon)$. Let $\epsilon$ tend
to zero and $v$ decrease to $t$.

When $0<t<t_*$ the asserted rate is $-\beta t$. Use $R_h$
first and take $k=\lceil th/t_*\rceil$. By the coupling in
§1 the probability in question is at least
$\Pr(R_k>\exp(t_* k))$. The case just proved gives the
required rate. For $G_h$, restrict to $R_h>\exp((t+\epsilon)h)$
and use (2), then let $\epsilon$ decrease to zero.

If $H(p)\ge p\log a$, (5) still holds. In this case the
untruncated log expression in (3) starts at zero with
derivative $H(p)/p-\log a\ge0$ and is strictly convex by
the same derivative calculation. Use the tilted proof above
for $t\ge J'(0+)$, including the endpoint by approach from
above. For $0<t<J'(0+)$ the rate is zero by comparison with
the endpoint and the upper bound one.

## 4. Typical ranks at zero drift

Now let $p=\log_a 2$. Both ranks converge in law to finite
random variables. For either limiting law $A_\infty$,
$$
      z^{-\beta}(\log z)^{-\beta/2}
         \ll\Pr(A_\infty>z)\le z^{-\beta+o(1)} .                \tag{6}
$$
The upper bound holds uniformly for finite $h$. The lower
bound also holds for every $h\ge C_a\log z$ with $z$ large.
For $a=3$, $\beta=0.1234383446\ldots$ and even the limiting
$\beta$-moment diverges.

Indeed the coupling in §1 bounds $R_h$ by $M_\infty$
conditioned on starting with one. [Threshold (1)](Threshold.md)
gives the upper bound after division by $p$. For the lower
bound use its stopping proof with crossing-window and
small-multiplicity errors each below $u/4$, where $u>0$
is the tilted bias there. We can therefore require an initial
one at constant cost. The lower bound is achieved within
$O_a(\log z)$ chronological letters, covered since $N_h\ge h$.
Use (2) with the cutoff $2z$ on $R_h$ to transfer the bound.

For convergence of $G_h$ in this coupling, separate the
strictly shorter candidates and those of the same length.
Both counts increase weakly as each new gap is appended
chronologically. Indeed extend each competitor by the same
chronological piece. Congruence of the addresses is preserved
at the increased precision by composition, and clock differences
do not change. Both counts thus eventually stabilize by (1).
A common uniform random number to select within the tie
block realizes all the one-depth laws, proving convergence.

Throughout the interval of [Tree](../cycle-obstruction/Tree.md)
the same argument gives finite limiting ranks with at least
one positive moment, without the claimed sharp exponent away
from zero drift. At 3, [Recovery](Recovery.md) also bounds
the conditional entropy of the entire hidden history. Bounded
entropy alone would not determine the mean search cost.

## 5. Extremes on a single infinite gap tape

Keep $p=\log_a2$. Now take the actual successive observations
on a single fixed realization of the infinite iid gap process.
For either rank, almost surely,
$$
 \boxed{\displaystyle
   \lim_{H\to\infty}\frac{\log\max_{H\le h<2H} A_h}{\log H}
       =\limsup_{h\to\infty}\frac{\log A_h}{\log h}
       =1/\beta .}                                              \tag{7}
$$
For the upper bound sum the uniform estimate in §4 at
$z=h^{1/\beta+\delta}$ and apply Borel–Cantelli.

For the lower bound take $L$ through powers of two. On any
fixed interval of indices of length comparable with $L$ in
$[L,4L]$, test disjoint groups of $\lceil C\log L\rceil$
successive gaps. At the end $h$ of each group its reversed
chronological word is a prefix of the full reversed word at
$h$. Thus its inclusive rank is at most $R_h$, by common
extension of siblings. The group ranks are independent
and by §4 each exceeds $L^{1/\beta-\epsilon}$ with probability
at least $L^{-1+\beta\epsilon+o(1)}$ for $C$ large.
The chance that none does so is summable over dyadic $L$.
For tie-broken ranks, the probability of **any** date in
$[L,4L]$ where
$$
       R_h>L^{1/\beta-\epsilon},\quad
       G_h\le L^{1/\beta-\delta}
$$
is at most $L^{(1+\beta)\epsilon-\delta+o(1)}$ by (2),
the upper tail in §4 and a union bound. Take
$0<\epsilon<\delta/(1+\beta)$ for summability.
Apply these bounds to all twelve consecutive intervals of
length $L/4$ partitioning $[L,4L)$. Every $[H,2H)$ with
$L\le H<2L$ contains at least one whole such interval.
Borel–Cantelli and then $\delta\downarrow0$ prove (7).

This distinction between the two couplings matters. The
chronological prefix process stabilizes almost surely.
On the actual nested trit observations the rank is tight in
law and nevertheless takes arbitrarily large values almost
surely. Both assertions concern random gap sequences.
