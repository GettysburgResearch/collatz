# Which primes carry the rank on a single ordinary orbit?

**PROPOSED synthesis.** This applies [Profile §3](PROFILE.md) at precisely the prime powers detected by the ordinary anchor of [One tensor](ONE_TENSOR.md). It compares two readings of one and the same segment. We obtain a large set of *expensive* local descriptions, without any assertion that a counterexample would force cheap ones.

## 1. One launch at two time scales

On a fixed hypothetical escaping shortcut orbit choose successive future minima X tending to infinity. Such minima exist since the positive integer orbit leaves every bounded set. Each is odd, since an even state would be followed by a smaller one. Restart notation at such a date, writing $z_0=X$ and $z_t$ for the shortcut states. Take
$$
 B=\log X,\qquad n=\lceil16\log_2 X\rceil,\qquad
 m=\left\lfloor\sqrt{2B/\log(9/2)}\right\rfloor,\qquad
 l=\lfloor\alpha\sqrt B\rfloor
$$
with a sufficiently small fixed $\alpha>0$ so $n\ge C l^2$ in Profile. Record the first m subsequent odd states $x_i=z_{T_i}$, $T_0=0$, $x_0=X$. Each odd arc uses $a_i=v_2(3x_i+1)$ shortcut steps and $T_{i+1}=T_i+a_i$.

The real rotation and its binary and ternary clocks obey
$$
  0\le\log\frac{2^{T_i}x_i}{3^iX}
       =\sum_{j<i}\log(1+1/(3x_j))\le m/(3X)\qquad(i\le m).
$$
In particular $T_m\le m\log_2 3+m/(3X\log2)=o(n)$ by the floor, so **all these states are inside the same tested prefix**. The slopes $2^{T_i}x_i/3^i$ have binary order $T_i$ and ternary order $-i$ for $i\ge1$. Their auxiliary-prime orders are those of $x_i$. For $i<j$, a common factor of $x_i,x_j$ divides the arc intercept
$$
              \sum_{i\le k<j}3^{j-1-k}2^{T_k-T_i}.
$$
The bound on accumulated rotation error controls this sum, which is the overlap estimate of [Anchor §2](adelic/ANCHOR.md).

Now take the set of actual local layers
$$
        \mathcal L=\{(p,a):1\le a\le\max_{1\le i\le m}v_p(x_i)\},
        \qquad W=\sum_{\mathcal L}\log p .
$$
Only primes $p>3$ occur. By the elementary lcm estimate of Anchor, $W\gg B^{3/2}$. The reverse bound follows from $\log x_i\le B+O(m)$. On the entire shortcut cube $A_{ijk}=z_{i+j+k}$ of side n the height satisfies $H\le B+3n\log 2=O(B)$.

## 2. Little average rank saving at these layers

For every $(p,a)$ let $d_{p,a}$ be the infimum of
$$
                \min\{l,\ r+K l^6\epsilon\}
$$
over all allowed fits at this layer in [Budget §1](BUDGET.md), with slice rank r and failed fraction $\epsilon$. Use the absolute K of Profile. Each layer can choose its own optimal model and failed cells. Then
$$
              \boxed{\quad
        \frac{\sum_{\mathcal L}(\log p)(l-d_{p,a})}{W}=O(1).
              \quad}                                             \tag{1}
$$
Indeed Profile (3) bounds the numerator by $l(H+\tfrac12\log l)=O(B^{3/2})$, even if the infima are approached separately. Divide by W. In particular for every fixed $\eta>0$, all but $O_\eta(B)$ log weight of these actual prime-power layers require
$$
                        r+K l^6\epsilon\ge (1-\eta)l .
$$
Thus a vanishing fraction of the precision, in log weight, permits a fixed proportional rank saving at sufficiently small error. Equivalently the mean loss from the tested threshold l stays bounded in **absolute rank units** while $l\to\infty$. This is a lower bound relative to that threshold, not a statement that l is maximal rank on the n-cube. The use of future minima on a fixed escape does not quantify over a different orbit at every scale.

**Larger error at lower rank.** Shrink $\alpha$ if necessary. By [Wrapped §7](rank/WRAPPED.md), layers admitting fits with rank at most $\lfloor l/10^6\rfloor$ and failed fraction at most $c l^{-4}$ have total log weight $O(B)$ for a sufficiently small absolute c. Indeed each such layer contributes at least $(\log p)/2$ in that estimate. The stronger near-l conclusion in (1) uses the fifth-power threshold.

**Conditional single-digit version.** Under the moving-forms hypothesis and its application in Anchor §3, the same proof works using only the first digit at the distinct primes dividing $\prod_{i=1}^m x_i$. The elementary result above counts all layers and needs no such external input.

## 3. Direction of the inequality

The anchor really does find $\gg B^{3/2}$ local weight at a real log height $O(B)$. But at almost all of it, the time-sum cube must be hard to represent. An argument predicting a proportional saving on even a fixed positive share of this weight would rule out escape. A congruence for just one state does not predict that saving. Any successful construction must pass from a divisibility event at an identified date to a constraint on most entries of the same cube, while accounting for the shift-dependent intercepts.
