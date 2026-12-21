# A balanced-word test with almost every prefix constrained

**PROPOSED.** This refines [the central congruence](../signed/BRIDGE.md) using [Barrier §2](BARRIER.md). Both written inputs and their dependencies need review. The map is $T(2x)=x,\ T(2x+1)=3x+2$, and p denotes the ordinary density of reaching 1. Put $\gamma=\log_2 3,\ \mu=1-\gamma/2$.

Take $t=2m$ and integers $r=r(t)\to\infty$ with $r=o(t)$. For example r may grow as slowly as $\lceil\log\log t\rceil$ for large t. Let $\mathcal B_{t,r}$ be the binary words with exactly m ones such that
$$
                2Q_i(w)\ge i\qquad (1\le i\le t-r),
$$
where $Q_i$ counts the ones among the first i letters. For the ordered one positions $0\le i_1<\cdots<i_m<t$ set $D(w)=\sum_{j=1}^m2^{i_j}3^{m-j}$. Then
$$
 \boxed{\displaystyle
 \frac{3^m}{|\mathcal B_{t,r}|}
 \sum_{\substack{w\in\mathcal B_{t,r},\ w_{t-2}=w_{t-1}=0\\
                  D(w)\equiv 4^m\bmod 3^m}}
       \frac1{1-D(w)/4^m}
    \longrightarrow p\log(2/\sqrt3).}                             \tag{1}
$$
The normalization uses all words satisfying the balance and prefix conditions. Their number is asymptotic to $2^t\cdot 2\sqrt r/(\pi t^{3/2})$, a vanishing fraction of the balanced words. The sufficient lower bound of the central congruence thus survives an almost full prefix restriction. This still leaves the single-residue estimate open. We do not set $r=0$.

## 1. Peel away the constrained prefix

Use the harmonic first-arrival rows $u_{l,j}=\sum_{\tau(y)=l,\,Q_l(y)=j}1/y$ of [Bridge §2](../signed/BRIDGE.md). For $l\ge r$ and integer $a\ge0$ take $j=(l-a)/2$ and define $V_{l,a}$ by the same sum adding the tests
$$
                a+2Q_i(y)-i\ge0\quad (i\le l-r).
$$
Invalid count or negative a means zero. Thus $V_{r,a}=u_{r,(r-a)/2}$ on the valid sites, and the expression in (1) equals $2^t V_{t,0}/|\mathcal B_{t,r}|$ by the word identity in Bridge.

For $l>r\ge2$ and $0\le a\le l$ of the right parity, for every B,
$$
     V_{l,a}=\tfrac12(V_{l-1,a-1}+V_{l-1,a+1})+O_B(l^{-B}).        \tag{2}
$$
The even branch decreases a by one, the odd branch increases it. The argument for [Bridge (6)](../signed/BRIDGE.md) works because $\log_2(2^l3^{-j})=\mu l+\gamma a/2\in[\mu l,l]$. In detail, in the odd branch test the predecessor target z for first arrival at date $l-1$ with count $j-1$ by $T^{l-3}z=4,\ Q_{l-3}(z)=j-1$. Its extra barriers end by date $l-1-r\le l-3$. Replace weight $3/(2z-1)$ on class 2 modulo 3 by $3/(2z)$ as in Bridge, with exponentially small error. The class discrepancy is still rapidly decreasing after partial summation.

Indeed [Renewal (14)](../flip_audit/RENEWAL.md) allows the extra prefix tests here. In its first comparison block use the weighted one-block law of Barrier §2 on both classes. The model subprobability, including the weights on that block, is identical for both, and later tests use only the retained count and state. On partial blocks at the two ends of the interval use the same trivial bound as in Renewal. This extends the comparison to the stated barriers even in combination with the exact endpoint test. Invalid children such as the odd branch at $j=0$ are simply absent.

Let $p_i(a)$ denote fair simple-walk mass. The probability to stay nonnegative through i dates and end at height a is
$$
  K_i(a)=p_i(a)-p_i(a+2)=\frac{2(a+1)}{i+a+2}p_i(a),\quad a\ge0.
$$
Unrolling (2) gives
$$
      V_{t,0}=\sum_{a\ge0} K_{t-r}(a)u_{r,(r-a)/2}
                             +O_B(t^{-3/2} r^{-B})                \tag{3}
$$
with invalid terms zero. In fact a signed error at remaining length l is reached with weight $K_{t-l}(a)$ and occurs only at $a\le l$. For $l\le t/2$ the sum of these weights is $O((l+1)^2t^{-3/2})$ by the maximal binomial mass. For larger l use the bound 1. Increasing the input exponent proves (3). This weighting is why even extremely slow divergence of r suffices.

## 2. A first moment of the unconstrained rows

Write $C=p\mu\log 2$. We need
$$
       \frac1{\sqrt r}\sum_{a\ge0}(a+1)u_{r,(r-a)/2}
                             \longrightarrow C/\sqrt{2\pi},       \tag{4}
$$
including tightness of these weighted sums on the scale $a=O(\sqrt r)$. Here are details to exclude a moving-tail issue in the local limit of Bridge.

On the strip $I_r=[.4r,.6r]\cap\mathbb Z$, [Bridge §3](../signed/BRIDGE.md) gives the expansion [Heat (6)](../signed/HEAT.md) into nonnegative sources of finite total mass and rapidly decreasing signed errors. For each fixed source $(i,j)$, the killed law of $(r-2Q_r)/\sqrt r$ converges to a standard normal times the probability of never exiting. This follows by subtracting at the first exit as in Heat (7), or by summing the local estimate on compact intervals. Second moments are uniformly bounded for this fixed source by comparison to the unrestricted walk. Its positive first moment therefore has the same limit multiplier times $1/\sqrt{2\pi}$.

For all upper-edge sources the normalized positive first moment is at most 1, since $i-2j\le0$ and the unrestricted increment has variance $r-i$. For the other sites a bound $1+i$ suffices. The lower-edge sources decrease faster than any power, as do the entries below the strip. Indeed for $j\le .4r+1$, the first-visit range has $y\in[R/K,R]$, $R=2^r3^{-j}$, for the absolute K of Bridge (5). Enclose it in a full binary interval of length comparable to R. Its log length is at least $(\mu+.1\gamma)r-O(1)$, so [Uniform (1)](../response/UNIFORM.md) and Markov at arbitrary fixed moments give the claimed bound for the harmonic weight at this count. These bounds permit summation and tail truncation over sources. The unit term in $a+1$ costs $O(1/\sqrt r)$ by bounded row mass. Using the total limiting strip mass C proves (4) with tightness.

## 3. Final normalization

On the correct parity and $a=O(\sqrt r)$, Stirling gives
$$
            K_{t-r}(a)\sim 2\sqrt{2/\pi}(a+1)t^{-3/2}
$$
uniformly on each fixed scaled compact, since $r=o(t)$. The same expression up to a constant bounds the whole range. Therefore (3)–(4) give
$$
               V_{t,0}=(C+o(1))\,2\sqrt r/(\pi t^{3/2}).
$$
Exactly $|\mathcal B_{t,r}|/2^t=\sum_a K_{t-r}(a)p_r(a)$. The same argument uses the ordinary fair positive first moment with $C=1$. This proves (1). [Replay](check_bridge.py) checks the word and harmonic identities, the boundary recurrence including its exact discrepancy, and the killed prefix weights.

## 4. The weight only needs the final r letters

There is also a deterministic gain from the prefix restriction. Retain only the terms with $i_j\ge t-r$ in $D(w)$, obtaining $D_r$. Keep the **full** congruence test in (1), but use $1/(1-D_r/4^m)$ as the weight. The limit in (1) is unchanged.

Indeed a letter with l later letters contributes at most $2^{-l-1}3^{l/2}$ to the normalized intercept when $l\ge r$. The prefix through that letter is protected, so at most $l/2$ ones are left. With $\lambda=\sqrt3/2$ this gives
$$
          0\le (D-D_r)/4^m\le\frac{\lambda^r}{2(1-\lambda)}
$$
on **every** protected word. On accepted words the full denominator is at least $1/K$ by Bridge (5), so the relative change in weight is $O(K\lambda^r)$. Thus the sufficient lower bound can use a table on arbitrarily slowly growing final strings. The ternary congruence still sees the entire word.

## 5. If r is held fixed first

For each fixed $r\ge2$ the expression on the left of (1) has a limit $L_r$. As $r\to\infty$, for every B,
$$
 L_r=\frac{\sum_{a\ge0}(a+1)u_{r,(r-a)/2}}
             {\sum_{a\ge0}(a+1)p_r(a)}+O_B(r^{-B}).              \tag{5}
$$
In fact in the proof of (3) each signed error is a fixed entry indexed by $(l,a)$ for this r. For every fixed admissible site, $t^{3/2}K_{t-l}(a)\to 2\sqrt{2/\pi}(a+1)$ through even t. Dominate the terms $l\le t/2$ by the same summable bound as in (3), and those with $l>t/2$ have vanishing total after rescaling. Thus the rescaled error has a limit with the stated decay. The denominator after rescaling has the corresponding exact limit by the finite sum in §3 and is bounded away from zero. Formula (5) follows. For $r=2$ the protected prefix on accepted words already implies protection through all t, since the last two letters are zero. No identification of that fixed-r coefficient with the unrestricted one is made here.
