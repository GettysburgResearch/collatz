# Persistence with full knowledge of the low tape

**Explore · PROPOSED.** Finite prefix. Inputs are [Layers §§1–3](Layers.md),
[Window §§2–3](Window.md), [PR 248, Pair][pair] and the clock
[PR 252, Collisions (6)][coll]. We obtain a relative asymptotic
even when the persistence probability goes to zero. This concerns
merger in state and multiplication count. Destination marks require
a separate argument.

## 1. Formula

Take $n$ independent fair input bits. Spend at most $K\ge1$
violations through division $h\le n$ and then proceed ordinarily.
Fix $K$. Let $P(n,h,K)$ be the probability **some** such path,
with hindsight over all $n$ bits, remains distinct from the ordinary
path at $n$. Distinct means different state or grade. Use
$$
      D_K=Y_K^+(1)-Y_K^-(1)
$$
from Layers (1), and set
$$
   F_K(b)=\mathbb E\operatorname{erf}
                    \left(D_K\sqrt{\frac{b}{1-b}}\right)
          \quad(0\le b<1),\qquad F_K(1)=1 .
$$
Then, along **every** sequence $h\to\infty$, $n\ge h$,
$$
              \boxed{P(n,h,K)\sim F_K(h/n).}                       \tag{1}
$$
In particular for one violation,
$$
 \boxed{\displaystyle
    P(n,h,1)\sim\frac{2}{\pi}
      \left(\arcsin\sqrt{\frac hn}+\frac{\sqrt{h(n-h)}}{n}\right).} \tag{2}
$$
For $h=o(n)$ this is $(4/\pi)\sqrt{h/n}$ to first order.
Each formula holds with at most one violation per division too.

Indeed by [Optimal (1)](Optimal.md) the two one-edit gaps have
joint density $4(r+s)e^{-(r+s)^2}/\sqrt\pi$ on the positive quadrant.
Thus $D_1$ has Maxwell density $4x^2 e^{-x^2}/\sqrt\pi$. It is
positive almost surely, so $D_K\ge D_1>0$ almost surely as well.
Differentiating $\mathbb E\operatorname{erf}(aD_1)$ in $a$ gives
$4/(\pi(1+a^2)^2)$ by integration. Integrating back from zero and
putting $a=\sqrt{b/(1-b)}$ gives (2).

## 2. Two arms, including rarely surviving pairs

Start two arms on fresh digits with gap $g\ge0$, states $X$ and
$3^gX+d$, $d$ any integer. Use $\tau$ for their first grade tie
and $A$ for merger. Write $H(g,m)=\operatorname{erf}(g/\sqrt m)$.
For every $\eta>0$ and all sufficiently large $m$, uniformly in
$g,d$,
$$
 \begin{aligned}
 (1-\eta)H(g,m)&\le\Pr(\tau>m)\le\Pr(A>m)\\
 &\le (1+\eta)H(g,m)
       +\frac{C_\eta}{\sqrt m}
            \left(1+\sqrt{\log(1+|d|/3^g)}\right).                 \tag{3}
 \end{aligned}
$$

First $\Pr(\tau>m)\sim H(g,m)$ uniformly for $g\ge1$. Along
$g/\sqrt m\to x\in(0,\infty)$ this follows by the mismatch clock
up to first tie, [Collisions (6)][coll], and reflection of a fair
walk. The clock proof uses only the slope for positive gaps and is
uniform in $d$. For $x=\infty$ both quantities approach one by
the maximal inequality. To cover $x=0$, stop instead on first
reaching zero or $L=\lceil\epsilon\sqrt m\rceil>g$. The probability
of reaching $L$ first is $g/L$. The mean date of exit is at most
$CgL$ by the visit and holding bounds in [Pair][pair]. At an upper
exit use the positive scaled gap case on fresh bits. Requiring
survival for a full $m$ additional steps suffices, even if the exit
itself occurred after $m$. Conversely, except for an exit later
than $\delta m$, survival requires the upper exit and then at
least $\lfloor(1-\delta)m\rfloor$ further steps without a tie.
Hence
$$
 \frac gL(\operatorname{erf}(\epsilon)+o(1))
 \le\Pr(\tau>m)\le
 \frac gL\left(\operatorname{erf}
      \left(\frac{\epsilon}{\sqrt{1-\delta}}\right)+o(1)\right)
      +\frac{CgL}{\delta m}.
$$
Divide by $g/\sqrt m$ and let $\epsilon\downarrow0$ followed by
$\delta\downarrow0$. Both bounds give $2/\sqrt\pi$. This proves
the asserted uniform equivalent by subsequences. At $g=0$ the tie
time is zero.

After a tie by $(1-\delta)m$, use [Pair (P)][pair] on at least
$\lfloor\delta m\rfloor$ fresh digits. For the integer tie displacement
$D$, [Pair (1)][pair] gives
$\mathbb E\sqrt{|D|}\le C+\sqrt{|d|/3^g}$. In particular
$$
   \mathbb E\sqrt{\log(1+|D|)}
    \le\sqrt{2\log(1+\mathbb E\sqrt{|D|})}
    \le C'\big(1+\sqrt{\log(1+|d|/3^g)}\big)
$$
by Jensen. The late-tie term is bounded by the uniform equivalent
at $\lfloor(1-\delta)m\rfloor$. The error function is concave on
the positive axis and vanishes at zero. Thus for sufficiently small
$\delta$ its inflation factor there is at most $1+\eta/2$ for
large $m$. This proves (3).

## 3. A window occupying a positive fraction

Let $h/n\to b\in(0,1)$ and write $m=n-h$. At $h$ the span of
all reachable grades is $D_h$ in unscaled counts, with
$D_h/\sqrt h\Rightarrow D_K$ by Layers. Choose the two extremal
arms on this prefix. If their grades do not tie in the remaining
$m$ steps, persistence holds. Formula (3) gives the claimed lower
bound in the limit.

For the upper bound enlarge the entering grade interval by
$\lceil\epsilon\sqrt h\rceil$ on each side. Run two ordinary
comparisons from those outer endpoints, using states
$\lfloor3^p2^{-h}x\rfloor$ at the corresponding grades $p$.
Tightness of the centered extrema allows omission of negative
grades with vanishing error. Their relative displacement divided
by the slope ratio is at most one in absolute value. By (3),
the probability they have not merged after
$\lfloor(1-\delta)m\rfloor$ steps tends to
$$
   \mathbb E\operatorname{erf}
           \left((D_K+2\epsilon)\sqrt{\frac{b}{(1-b)(1-\delta)}}\right).
                                                                    \tag{4}
$$
On merger, simultaneous approximate order as in [Optimal §3](Optimal.md)
puts every hidden grade in a band of width $o_{\Pr}(\sqrt n)$ there,
outside an event of vanishing probability. Indeed all initial
residuals are polynomial with high probability and the entering
grades have tight centered range. Future residuals through this
observation are again polynomial by the moment union over schedules
and the two comparisons.

To obtain exact merger use the still unread digits. More explicitly
select prefixes through this observation with span at most
$\rho\sqrt n$ and residuals bounded by a fixed polynomial. For
$\lceil C_0\log n\rceil$ ordinary steps the span can increase by at most
that many. Residual contraction [Window (5)](Window.md) with unit
weights therefore reduces the expected total square-root cost of
the distinct labels to $O(\rho\sqrt n+\log n)$ for sufficiently large
fixed $C_0$. Neighbor summation, Window (4), then bounds the chance
of any remaining distinction by $O_{b,\delta}(\rho)+o(1)$. This
last argument is conditional only on the observed prefix, with
no conditioning on future good events. Send $\rho$ to zero, then
$\epsilon,\delta$ to zero in (4). This proves (1) in the interior.
For $b=1$, the two actual extreme grades cannot tie except with
vanishing probability since $D_K>0$ almost surely, by the fair-sign
maximal bound for $m=o(h)$, also covering $m=0$.

## 4. A vanishing fraction

Now $h=o(n)$ and $h\to\infty$. By moment convergence in Layers,
$\mathbb E D_h/\sqrt h\to\mathbb E D_K$ and
$\mathbb E D_h^2=O_K(h)$. The no-tie lower bound from the actual
extremes and (3) gives
$$
   \liminf P(n,h,K)/\sqrt{h/n}
                     \ge 2\mathbb E D_K/\sqrt\pi.                  \tag{5}
$$
Indeed $\operatorname{erf}(x)=2x/\sqrt\pi+O(x^2)$ on $x\ge0$.
To avoid losing the relative error in the upper bound, let all
labels continue ordinarily for $l=\lceil\delta h\rceil$ steps
before summing neighbor probabilities, for fixed $\delta>0$.

At $h+l$ let $N$ be the number of distinct labels, $M$ their total
square-root cost, and $D'$ their grade span. We have
$$
       \mathbb E N=O_{K,\delta}(1),\quad
       \mathbb E M=O_{K,\delta}(\sqrt h),\quad
       \lim_{\delta\downarrow0}\limsup_{h\to\infty}
                   \mathbb E|D'-D_h|/\sqrt h=0.                   \tag{6}
$$
For the first use Window (4) after averaging over the cost
$O_K(\sqrt h)$ in expectation at $h$ by Window (8). For the second
one can apply Window (8) directly through $h+l$, allowing the
same total budget through that entire interval. For the third,
split the entering labels at $h$ into cells of width
$W=\lceil\sqrt l\rceil$. Applying Window (6) to each with budget
zero bounds the expected exponential of a small constant times
the maximum centered movement divided by $W$ by
$C_K(1+\sqrt h/W)$. Indeed the sum of the initial factors is at
most two plus the span divided by $W$ plus the total cost divided
by $W$. The starting cell width only costs a constant in this
exponential. Jensen gives an expected maximum movement
$O_K(W(1+\log(1+\sqrt h/W)))$. The span can change by at most
twice that maximum. This proves (6).

Sort the remaining labels at $h+l$ by grade. For a neighboring
pair with residuals $B_i,B_j$ the shift in (3) has
$|d|/3^g\le B_i+B_j$. The expected sum of the additive numerators
$1+\sqrt{\log(1+|d|/3^g)}$ in (3) is at most
$$
   C\mathbb E\sum_i(1+B_i^{1/4})
       \le C'\sqrt{\mathbb E N\,\mathbb E M}
       = O_{K,\delta}(h^{1/4})=o(\sqrt h).
$$
The sum of the leading terms is at most
$(1+\eta)2D'/\sqrt{\pi(n-h-l)}$ since the gaps telescope.
If all neighbors merge then the whole family merges. Apply the
union bound, send $h$ to infinity, then $\eta,\delta$ to zero
in (6). This gives the upper bound matching (5).
Dominated convergence gives
$F_K(b)/\sqrt b\to 2\mathbb E D_K/\sqrt\pi$ as $b\downarrow0$.
The three ratio regimes prove (1) by subsequences.

Neither exact merger nor its failure here is a claim that a given
positive integer has two distinct ultimate destinations. In particular
the lower bound counts trajectories that may merge later.

[pair]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/PAIR.md
[coll]: https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/COLLISIONS.md
