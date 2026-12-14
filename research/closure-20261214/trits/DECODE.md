# Recovering a growing integer path and a hidden shift from a finite real observation

**Proposed, source-qualified written theorem.** The qualitative theorem for exact observations is prior work. [PR 226, calibrated joining][D] proved almost-sure uniqueness and the time-and-grade alignment for fixed nonperiodic roots under the natural precursor laws. Its [phase application][P] recovers the minimum and a hidden integer shift from the exact phase. We follow its order argument. The extra assertion here is a *finite precision* decoder, with a power bound on the discarded probability, simultaneous over **all** positive unit roots for their strict laws. The path length recovered and the allowed clock shifts grow with the precision. Both the observations and the good-path tests may use finite words. This does not assert the existence of a trajectory missing 1.

Use [the joint block law](BLOCKLAW.md), with its definitions and dependencies. For the merger estimates we use [BLOCK][B] and [PAIR][A] from PR 242, themselves based on the synchronization work cited there. The argument for a tie in the central interval is a version of [D] for which the anchor need only have suitable binary digits after fixing its low trits.

## The assertion

For an inverse shortcut path $X$ from $y$, set
$$
     L_M(X)=y-\beta_M(X)=3^{q_M(X)}2^{-M} X_M,
          \qquad L_\infty(X)=y-\beta_\infty(X).
$$
There are absolute $c,C>0$ with the following property. For positive integers $K\le M$, at each positive unit root $y$ one can select a collection of good length-$M$ words. Under the strict law $P_y^\circ$,
$$
          P_y^\circ(\text{discarded})\le
                      C\left(K^{-c}+(K/M)^c\right).                \tag{1}
$$
For **any** two good words $X,Y$ from **any** positive unit roots, take integers $u,v$ with $|u|+|v|\le\sqrt K$. If
$$
                  |L_M(X)-2^u3^v L_M(Y)|\le 2^{-M/2},             \tag{2}
$$
then
$$
 \boxed{\quad X_i=Y_{i+u},\qquad
          q_i(X)=q_{i+u}(Y)+v
             \quad(\max(0,-u)\le i\le K).\quad}                   \tag{3}
$$
The choice of roots, paths and shifts in this implication may be adversarial. No union-bound cost proportional to the number of roots or shifts occurs in (1). For instance, with $K=\lfloor M^{0.9}\rfloor$, observing $L_M$ up to an additive error $2^{-M/2-1}$ determines the root and the first $K$ steps on the good set, when no scale factor is used.

The same conclusion holds if one uses $L_\infty$ on strict paths instead, at error $2^{-c_0 M}$ in (2), for some absolute $c_0>0$. Indeed $|\beta_M-\beta_\infty|\le C_0 e^{-\gamma M}$ on a strict path, with $\gamma$ as in BLOCKLAW. Use the finite proof below with the right side of (2) enlarged to $2^{-b M}$ for any fixed $b>0$, shortening the upper observation range by a fixed factor. Absorb the two strict tails and the allowed scale factor $2^{O(\sqrt M)}$ by taking $0<b<c_0<\gamma/\log 2$.

## 1. Two deterministic tests of a low binary block

Fix a positive integer $H$. At a positive integer $x$ consider all the arms
$$
       z=\frac{3^{s_+}x+d}{3^{s_-}},\qquad
       |s|\le H,\quad |d|\le 2^H,\quad
       s_+=\max(s,0),\ s_-=\max(-s,0)
$$
that are integers. Signed integers can be tested by continuing the same formula for $T$. Give $z$ the initial grade $s$ relative to $x$. A count tie at date $j$ means
$$
                   s+Q_j(z)=Q_j(x).
$$
A counted merger requires a tie and equality of states at the same date. It persists thereafter.

Fix **any** class $r$ modulo $3^H$, and choose $x$ uniformly modulo $2^{4h}$ within that class. This is the uniform law on the binary coordinate in the Chinese remainder description. For $h\ge C_1H$ with a sufficiently large absolute $C_1$ the following two failure estimates hold.
$$
 \begin{array}{ll}
 \Pr\{\text{some arm has not counted-merged by }4h\}
                   &\ll H/\sqrt h,\\[2pt]
 \Pr\{\text{some arm ties in }[2h,3h]
               \text{ and has not counted-merged by }4h\}
                   &\ll (1+H/\sqrt h)/\sqrt h .
 \end{array}                                                       \tag{4}
$$
Both tests depend only on the specified trit and binary coordinates. To see this write $x=3^H w+r$ with $0\le r<3^H$. All integral arms, including $x$, take the form $3^{H+s}w+d'$ with $|d'|\le 2^{4H}$, and the initial effective grades are $H+s$. The binary coordinate of $w$ is uniform. State equality at a count tie is a condition on the difference of two formulas of identical slope in the unread variable. Thus no higher bit of the lift is required. The first assertion follows from [B, (3)].

Here are details for the second. Keep only distinct pairs (effective grade, state). After $j$ revealed bits their formulas are $3^k2^{-j}w+b$, with $k$ the updated effective grade and $b$ a dyadic number. Denote the list by $\mathcal L_j$, and write $M_j=\sum_{\mathcal L_j}\sqrt{|b|}$. By [B], $\mathbb E|\mathcal L_h|\ll1+H/\sqrt h$. The list size never increases. The next parity of each entry is fair because the coefficient in the unread variable is odd. Updating $b$ by $b\mapsto(3^e b+e)/2$ gives
$$
          \mathbb E(M_{j+1}\mid\text{prefix})\le
                       \chi M_j+|\mathcal L_j|,
            \qquad \chi=(1+\sqrt3)/(2\sqrt2)<1.
$$
Since $|\mathcal L_0|+M_0\le2^{O(H)}$, this gives $\mathbb E M_{2h}\ll1+H/\sqrt h$ by using the list bound from $h$ onward. For the offset $b_*$ of the distinguished arm $x$ we also have
$$
            \mathbb E\left[|\mathcal L_{2h}|\sqrt{|b_*|}\right]
                        \ll 1+H/\sqrt h .
$$
Indeed bound the size by $|\mathcal L_h|$, and condition there. The expected square root at $2h$ is at most a constant plus $\chi^h$ times its value at $h$. For that last term bound the list by its initial size and use the single-entry drift up to $h$, enlarging $C_1$ if needed.

Compare each delegate at $2h$ against $x$. Orient by lower effective grade. If the gap is $j$, the comparison is of the form $Z,3^j Z+B$, with $Z$ fair in the unread bits and $B$ integral. Then $\sqrt{|B|/3^j}\le\sqrt{|b_*|}+\sqrt{|b|}$. At the first count tie $\tau$, [A, positive gaps] bounds the expected square root of the state difference by $O(1+\sqrt{|B|/3^j})$. This holds also for an initial tie. One may extend the fair tape beyond the test to use that expectation. For ties within the next $h$ steps apply [A, (1)] from the tie with at least $h$ fresh steps, giving probability $O((1+\sqrt{|B|/3^j})/\sqrt h)$ for the tie and subsequent failure. Summing using the last two expectation bounds proves (4).

[B]: https://github.com/GettysburgResearch/collatz/blob/85dd712f8fe7bffcc672b74e1c7ffa0f9420df90/research/critical-20261213/mergers/BLOCK.md
[A]: https://github.com/GettysburgResearch/collatz/blob/85dd712f8fe7bffcc672b74e1c7ffa0f9420df90/research/critical-20261213/mergers/PAIR.md
[D]: https://github.com/GettysburgResearch/collatz/blob/beed887c472e693b61921034cf47f1406b1f575c/research/astra-unbounded-20261130/explorer_a/REAL_BOUNDARY_DETERMINES_THE_RAY.md
[P]: https://github.com/GettysburgResearch/collatz/blob/beed887c472e693b61921034cf47f1406b1f575c/research/astra-unbounded-20261130/explorer_c/WANDERING_CLOCK_PHASE_AND_PROFILE_INVERSION.md
## 2. Order on an entire interval of scales

In what follows, it suffices to work with $K$ large and the ratio $M/K$ larger than a sufficiently large absolute constant. Outside this range take the good sets empty and enlarge $C$.

Require at **every** $K\le n\le M$ on each word
$$
       |q_n-n/2|\le\sqrt n\log n,\qquad
       R_{n,M}=(\beta_M-\beta_n)/A_n\le n^{C_2}.                    \tag{5}
$$
The failure probability is $O(K^{-4})$ by (1) of BLOCKLAW. At any anchor date $2K\le n\le M/4$, set
$$
      s(n)=q_n(X)-q_{n+u}(Y)-v.
$$
Under (2), $x=X_n$ and $z=Y_{n+u}$ satisfy
$$
             z=3^{s(n)}x+R_{n+u,M}(Y)-3^{s(n)}R_{n,M}(X)+E,\quad
             |E|\le 2^{n-M/2}3^{-q_{n+u}(Y)-v}.                    \tag{6}
$$
All subscripts are valid since $|u|\le\sqrt K$. By (5), $|s(n)|\ll\sqrt n\log n$. Multiplying by $3^{s(n)_-}$ in (6) shows that $z$ is an integral arm in §1 with
$$
                       H=\lceil C_3\sqrt n\log n\rceil .
$$
The bound on its integer offset uses both polynomial remainders and $2^{n-M/2}3^{O(\sqrt n\log n)}=o(1)$. There is no factor proportional to either root.

Choose a small constant $\zeta>0$ with $4\zeta<\delta/4$ and $\zeta<1/100$, using BLOCKLAW's $\delta$. Put $h=\lfloor\zeta n\rfloor$. Require the second test in (4) to succeed at $x=X_n$ at a geometric mesh of anchors from $2K$ through $M/4$ with successive ratio $1+\zeta/10$, rounding down. For each such $n$, BLOCKLAW applies to $4h$ bits and $H$ trits. It makes the binary variable uniform independently of the trits, up to total variation $O(n^{-1/2})$. Therefore the total probability discarded is
$$
            O\left(\sum_{\rm mesh} (\log n)/\sqrt n\right)
                     =O((\log K)/\sqrt K).                        \tag{7}
$$

Assume (3) fails. A counted merger by $4h$ at any mesh anchor would give (3), because the effective grade lead after $j$ forward steps is precisely $s(n-j)$ and $n-4h\ge K$. Equal states propagate toward the roots and their aligned grade difference stays zero. Thus no such merger occurs. By the second test in (4), $s$ has no zero at any integer date in $[n-3h,n-2h]$. The intervals overlap successively for large $K$, covering $[4K,M/8]$. Since $s$ changes by at most one in a step, it has **one strict sign on this entire interval**.

## 3. Many smaller tests and cancellation of the centered counts

Choose a small absolute $c_1>0$. At a second set of anchors
$$
        n_i=2^{i-1}n_1,\qquad n_1=\lceil C_4 K\rceil,\qquad
        1\le i\le J,\qquad n_J\le M/8<2n_J,
$$
use $h_i=\lfloor\zeta n_i\rfloor$ and $H_i=\lfloor c_1\sqrt{n_i}\rfloor$. These anchors lie in the sign interval when $C_4\ge4$. In (4) the first failure bound is below $1/8$ for every trit class when $c_1$ is sufficiently small and $K$ is large. For each good word require the following two properties.

* At least half the anchors pass the first test in (4) for $H_i,h_i$.
* With $b=c_1/10$,
$$
                \left|\frac1J\sum_{i=1}^J
                     \frac{q_{n_i}-n_i/2}{\sqrt{n_i}}\right|
                        \le b/16.                                 \tag{8}
$$

By (2) of BLOCKLAW the joint experiments at these anchors can be replaced in total variation, at cost $O((\log K)/\sqrt K)$, by independent block experiments. The digit budgets $4h_i,H_i$ fit. In the replacement the probability of failing the first requirement is $O(e^{-c_2 J})$ by the binomial tail bound for independent trials with failure probabilities at most $1/8$. For the second, the counts have the joint law of independent fair binary increments summed to $n_i$. In the unaveraged sum an individual bit in the $i$-th increment has coefficient $\sum_{j\ge i}n_j^{-1/2}\ll n_i^{-1/2}$. Thus the sum of squared coefficients is $O(J)$. The bounded independent sum inequality gives failure probability $O(e^{-c_3J})$ for (8). Independence of the two requirements from each other is unnecessary.

At any of these anchors, if $|s(n_i)|\le b\sqrt{n_i}$, (6) shows that the arm fits even the smaller budget $H_i$, because
$$
 \log_2(1+|d|)\le |s(n_i)|\log_2 3+O(\log n_i).
$$
At a successful anchor for $X$ this would imply (3). Under failure of (3), at least half the anchors therefore have $|s(n_i)|>b\sqrt{n_i}$. The sign interval yields
$$
             \left|\frac1J\sum_{i=1}^J s(n_i)/\sqrt{n_i}\right|
                            > b/2.
$$
On the other hand (8) on both paths bounds this by $b/8+2\sqrt{K/n_1}$ because $|q_{n_i+u}(Y)-q_{n_i}(Y)|\le|u|$. Take $C_4$ sufficiently large in terms of $b$. This is the desired contradiction. Combining (5), (7), and the two final error bounds proves (1), since $J=\log_2(M/K)+O(1)$. For an error $2^{-b'M}$ with any fixed $b'>0$, use $n\le \min(1/4,b'/2)M$ in the first mesh and half that upper bound in the second. Only constants change.

## 4. A restriction on approaches to closure

At $u=v=0$ an overlap of the good real observations forces **identical roots**. For example, let distinct positive unit roots be chosen by any rule depending on $M$, with each of the two strict laws sampled at its chosen root. At resolution $2^{-M/2}$ (bins of that length) their finite residual histograms have total variation distance at least $1-O(M^{-c'})$ for some absolute $c'>0$. Use $K=\lfloor\sqrt M\rfloor$ and the disjointness of the bins meeting good words at the two roots. This separation holds even when the roots belong to the same ordinary component. A lower bound on overlap between *unshifted* real residuals at different roots cannot therefore test component connectivity.

A shift can join different roots. For instance, if $u\ge0$, (3) requires $Y_u=X_0$ and $q_u(Y)=-v$. Thus an overlap larger than the error at one of the allowed shifts certifies an actual finite directed path with both counters prescribed. Finding such overlap without presupposing those finite paths, or proving that any two target basins meet after different admissible shifts, remains open.
