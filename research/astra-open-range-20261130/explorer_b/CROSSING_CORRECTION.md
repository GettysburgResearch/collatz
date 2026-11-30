# The ordinary heights at the first resonance recover the infinite survival factor

**SOURCE-QUALIFIED written consequence.** Use the sampling, growing $r$, deterministic deadline $N^+$, two trajectories and first passage $\sigma=\sigma_r$ of [the first-crossing theorem](RESONANT_FIRST_CROSSING.md). Put $x_t=T^tq$, $y_t=T^t(3^r q)$. On an escaping orbit write
$$
  C_t(n)=\frac{2^tT^tn}{3^{Q_t(n)}n},\qquad
  H(n)=nC_\infty(n),\qquad F(n)=n/H(n).
$$
Outside an event of probability $o(1)$ on escape, the first crossing occurs before the larger arm's first global minimum date and $F(q)<y_\sigma/x_\sigma<1$. In either ordinary or prime sampling,
$$
 \Pr\{q\text{ escapes},\ \sigma\le N^+,
             |y_\sigma/x_\sigma-F(q)|>\epsilon\}\ \longrightarrow 0
       \qquad (\epsilon>0).                                             \tag{1}
$$
Both numerator and denominator tend to infinity on the escaping event, as does the minimum of the entire larger-arm prefix up to the first crossing. No typical speed of the escaping spine is required.

### An ordered word inequality

Let $u,v$ be binary words of length $t\ge1$ for which $Q_i(u)-Q_i(v)$ first reaches $j\ge1$ at $i=t$. Set $a=Q_t(u)$, $b=Q_t(v)=a-j$. Index odd locations from one and dates from zero, writing $u_1<\cdots<u_a$ and $v_1<\cdots<v_b$. For $1\le m\le b$ one has $u_{m+j}>v_m$. Indeed, at an earlier winning location $u_{m+j}<t-1$, the new losing count must already exceed $m$, else the lead has reached $j$. At $u_{m+j}=t-1$, the last column must be $(1,0)$, and the loser has accumulated all its $b=m$ ones before it.

The affine intercept $E(u)$ of this shortcut word is $2^{-t}\sum_{i=1}^a2^{u_i}3^{a-i}$. The last $b$ numerators dominate twice the corresponding numerators for $v$. Consequently
$$
   E(u)\ \ge\ 2E(v)+2^{-t}\sum_{i=1}^j 2^{u_i}3^{a-i}.                 \tag{2}
$$
At the coupled integer resonance the two initial-source slope terms agree, so (2) gives the genuine range
$$
 \frac{x_\sigma}{C_\sigma(q)}\le y_\sigma
      < \frac{x_\sigma}{2}\bigl(1+C_\sigma(q)^{-1}\bigr)<x_\sigma .      \tag{3}
$$
In particular if the winning path has already departed an odd $a$, then $x_\sigma-y_\sigma>x_\sigma/(6a+2)$. Formula (2) applies to every integer realization and never invokes Haar parities.

### Why the larger prefix is wholly high

Write $\tau,\tau'$ for the first global minimum dates on the smaller and larger arms. The first-crossing theorem proves $\tau<\sigma\le\tau'$ outside probability $o(1)$ on escape. In detail, $D_t=O_{\Pr}(\sqrt L)$ uniformly through $\tau$, and $D$ changes by at most one per step, so $\sigma-\tau\ge r-O_{\Pr}(\sqrt L)$. The global minimum $a=m(q)$ is tight. On the escape event a retained fixed $a$ goes to infinity along every sequence of dates tending to infinity. Truncating $a$ to a finite set gives $x_\sigma\to\infty$ on escape. Here and below the probability of the intersection with each contrary event tends to zero, without assuming a positive lower escape probability.

Fix $B$. If the larger prefix visits $y_t\le B$ at $t\le\sigma\le\tau'$, its uniform preminimum log-height estimate gives
$$
 t=\mu(\log X+r\log3)+O_{\Pr,B}(\sqrt L),\qquad
 t-\tau=\mu r\log3+O_{\Pr,B}(\sqrt L).
$$
This is uniform over such selected times. Thus $x_t\to\infty$ on these escaping selections, by the same finite-label truncation. On the other hand $D_t\le r$, and exact division of the two positive product formulas gives
$$
          y_t/x_t=3^{r-D_t}C_t(3^rq)/C_t(q)\ge C_*^{-1}.
$$
Here $C_*$ bounds the simple-path correction, as in the first-crossing paper. This excludes a visit to $[1,B]$ with probability bounded away from zero. The larger prefix is simple through $\tau'$. On simple segments with all heights $>B$, the cumulative log correction is $o_{B\to\infty}(1)$ uniformly. Indeed [Weaver 28/v3, Theorem 1](https://rstation.ai/problems/collatz/papers/28/v3) bounds the sum of reciprocals above $B$ by the summable tail of $O(2^{-(1-\theta)k}+k^2 2^{-k})$ over octaves $2^k\gg B$, with $\theta<1$, through the distinct-image argument recorded in the first-crossing paper and [PR224's finite-path argument](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_b/ORDINARY_EDIT_DISTANCE_TO_INVERSE_TREES.md). It follows that $C_\sigma(3^rq)\to1$ in probability on escape.

Likewise $H(x_\sigma)/x_\sigma\to1$ on the escaping selections. For each of the finitely many retained labels $a$, the whole tail after $\sigma-\tau\to\infty$ leaves each fixed interval forever, and the same reciprocal estimate controls its remaining infinite correction. At equality the two native source slopes agree, and multiplication of the exact identities yields
$$
      \frac{y_\sigma}{x_\sigma}
             = F(q)\,\frac{H(x_\sigma)}{x_\sigma}\,C_\sigma(3^r q).
$$
The middle factor is strictly larger than one, since a positive escaping tail has odd departures. This proves (1) and the strict lower bound. Equation (3) gives the upper bound.

The selected point of the larger arm occurs at an adaptive time determined by both arms. Its distribution has not been identified with an independent first-landing measure. In particular a thin support for $F(q)$ would need a new simultaneous estimate over the possible dates and heights before it could imply that the crossing is rare on ordinary inputs.

[Exact finite replay](check_crossing_and_reset.py) enumerates all 349,524 nonempty word pairs through length nine and checks the strict doubled-intercept bound at every one of the 33,098 positive first-record endpoints. Equations (1)–(3) are written arguments.
