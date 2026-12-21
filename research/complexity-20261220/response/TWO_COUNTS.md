# A two-count certificate at the critical date

**PROPOSED.** This is an ordinary positive-input test. It reads two counts of odd departures, with no high word, intermediate equality test, prescribed orbit, or stopping rule. The finite implication below uses elementary counting, a [Lean proof of the main implication](../lean/TwoCounts.lean) conditional on the distinct-segment estimate proved here, and a [small exact replay](check_counts.py). The limiting laws are separate written research claims.

Take the shortcut $T(2v)=v,\ T(2v+1)=3v+2$. Write $Q_t(x)$ for the number of odd departures before t. Put
$$
 \gamma=\log_2 3,\quad \mu=1-\gamma/2,\quad k=\lfloor n/\mu\rfloor,\quad
 s=\lfloor\sqrt k\rfloor,\quad L=1024s,\quad j=k-L.
$$
The time k can equivalently be taken as the greatest integer with $4^k\le 4^n3^k$. Use $s\ge2048$ throughout. Define the bit
$$
 \boxed{\displaystyle
       A_n(x)=
       [\,2Q_k(x)+s\le k\,]\cdot
       [\,100(Q_k(x)-Q_j(x))\le 51L\,].}                         \tag{1}
$$
The first comparison is one standard deviation below the fair count. The second excludes a high fraction of odd steps in the final window. Constants were chosen for a short proof, not an early onset.

**Results.**

* For **every** $0<x<2^{n+1}$, acceptance implies a visit to 1 by $k+150$. Even an unknown long nontrivial cycle cannot produce a false positive.
* For X uniform on $[2^n,2^{n+1})$, under [Renewal](../flip_audit/RENEWAL.md) and its inputs,
$$
              \Pr(A_n(X)=1)\ \longrightarrow\ p\,\Phi(-1),        \tag{2}
$$
where $p$ is the natural density of success and $\Phi$ is the standard normal cdf. The constant is $\Phi(-1)=0.15865525\ldots$. A matching **lower bound** on even one subsequence, with no $p$ factor, would suffice for Collatz.
* For an independent uniform middle-third toggle i, under the additional assumptions of [Single](../flip_audit/SINGLE.md),
$$
    \Pr(A_n(X)\ne A_n(X^i))\ \longrightarrow\
                pB+2p(1-p)J,\qquad B>2J>0.                        \tag{3}
$$
Here $B\simeq0.1706054$ and $J\simeq0.007865$ by numerical integration. B is the change rate at the Gaussian threshold alone. The difference from B is at least $(1-p)(B-2J)$. Thus in this formulation **loss of sensitivity** would detect failure. Proving sensitivity at least B along a subsequence would suffice. Compare the opposite direction for a direct hit bit in Single.

The time is roughly $4.819n$. We have not proved the lower bounds needed in (2) or (3). In particular, replacing $Q_k$ by a binomial variable on the whole sample at this date would assume a crucial part of the problem.

A variant with the second count taken later has **unconditional Lean soundness**. See [Guard §2](../flip_audit/GUARD.md) and the theorem later_certificate. It needs neither (4) nor the small replay. Its limiting law is the same under the written inputs.

## 1. The segment hypothesis for the earlier guard

For any segment of length d with pairwise distinct inputs $y_i=T^i y>4096$, $0\le i<d$, the assertion called SmallLoss is
$$
                  2^d T^d y\le 2^{64}3^{Q_d(y)}y .                \tag{4}
$$
The endpoint may be a repeat. The following deliberately loose estimate avoids any large enumeration or specialized residue estimate. Compare [Balance](../residue/BALANCE.md) for a much stronger result.

For each $m\ge12$ group the inputs in $[2^m,2^{m+1})$. At most m are among the final m positions. Of the rest at most $2^m e^{-m/50}$ have more than $.6m$ odd steps in their next m dates. Indeed there is one launch in the octave per parity word, and Hoeffding applies to the full octave, with no sampling assumption on the segment. For every remaining index i the later input satisfies
$$
 y_{i+m} < 2(3+1/4096)^{.6m}\le 2\cdot2^{.96m}.
$$
Here $(3+1/4096)^5<2^8$. These later inputs are all distinct as $i+m<d$. Consequently
$$
  \sum_{i<d}1/y_i \le
  \sum_{m\ge12}\left(m2^{-m}+e^{-m/50}+2\cdot2^{-m/25}\right)
                     < 1+51+74=126.
$$
Use $e^{-1/50}<50/51$ and $(37/36)^{25}<2$. Taking base-two logs of the correction product on the segment gives
$$
 \log_2\frac{2^d T^d y}{3^{Q_d(y)}y}
    =\sum_{i<d}\log_2\big(1+(y_i\bmod2)/(3y_i)\big)
    \le\frac1{3\log 2}\sum_{i<d}1/y_i<63
$$
where $\log$ without a subscript denotes the natural logarithm and $\log 2>2/3$. This proves (4).

## 2. Finite soundness

Suppose (1) accepts and every input before k exceeds 4096. The following deductions from (4) are verified in Lean with integer powers. Here is why the second count works.

1. A repeat at two dates $u<v\le j$ at distance $P\le128s$ would make the entire remaining path periodic with period P. Take $a=j+(L\bmod P)$, so $j\le a<j+128s$ and $T^a x=T^k x$. A return of length D on these states uses at least $3D/5$ odd departures. Indeed at each step $8(Ty)^3\le2^{5(y\bmod2)}y^3$ by the elementary even formula and $20Ty\le31y$ for an odd input here. Multiply over the return. This forces more than $.51L$ odd departures after j, contrary to (1).
2. Partition the first j dates into at most $\lfloor s/128\rfloor+2$ blocks of length at most $128s$, possible since $k<(s+1)^2$. Each has distinct inputs by step 1. Charge each 64 bits by (4). The last L steps need at most $\lfloor s/8\rfloor+1$ blocks of length at most 8192. Even allowing repeats, each costs at most one bit by $(12289/12288)^{8192}\le2$. Multiplication gives $2^k T^k x\le x3^{Q_k}2^c$ with
$$
                c=64(\lfloor s/128\rfloor+2)+\lfloor s/8\rfloor+1 .
$$
3. Since $T^k x\ge1$, $x<2^{n+1}$ and $2Q_k+s\le k$, squaring gives
$$
           4^k3^s <4^n3^k\,2^{2c+2}<4^k\,2^{2c+4}.
$$
Thus $3s<4c+8$ by $8<9$. This is impossible for $s\ge2048$.

This proves a visit to $[1,4096]$ before k. The exact small replay verifies the maximum additional time there is 150. The Lean theorem uses the weaker calendar inequality $4^n3^k<4^{k+1}$. It does not require the majorant in (4) for any repeating block.

## 3. One input at the critical date

Use the actual clock $S_0$ of [Window §§2–3](../flip_audit/WINDOW.md) when the remaining width in the renewal calculation first goes below $\lceil n^{1/4}\rceil$ bits. Let $f(X)$ be the indicator of ever reaching 1. Set
$$
        Z_n=\frac{S_0-k}{\sigma\sqrt n},
            \qquad \sigma=\frac{\gamma}{2\mu^{3/2}} .
$$
Window (4) gives joint convergence to a standard normal and an independent Bernoulli variable of mean p. The argument needs no independence of different launches. Its one-arm inputs are in Renewal alone.

We claim
$$
              A_n(X)= f(X)[Z_n\le-1]\quad
                     \text{except with probability }o(1).         \tag{5}
$$
On failures this follows **exactly** by §§1–2. On successes Window (5), (7) and its argument after (7) give
$$
 \frac{2Q_k-k}{\sqrt k}=Z_n+o_{\Pr}(1),\qquad
                    Q_k-Q_j-L/2=o_{\Pr}(\sqrt n) .
$$
In detail, the width identity gives $2Q_{S_0}-S_0=2\mu(S_0-k)/\gamma+O(n^{1/4}+1)$. Up to the fixed final floor, all centered changes from $k-\lfloor n^{2/3}\rfloor$ onward are $O_{\Pr}(n^{1/3}\sqrt{\log n})$ with the exceptional-cost convention of Window. Both j and k lie after this earlier date for sufficiently large n. If the floor comes earlier than either, a successful endpoint in the fixed finite set contributes only a bounded additional centered change, since after reaching 1 the bits alternate. Increase the fixed floor after taking n large. This proves the assertions on successes in unconditional exceptional probability. Rounding the threshold costs $o(1)$ by the normal marginal. The second guard thus accepts almost every success and (5) implies (2).

Under [Renewal §7](../flip_audit/RENEWAL.md), a single failure has an odd departure yielding a failing state coprime to three with positive basin density. So $p=1$ is equivalent to convergence of **every** positive input. The density argument matters. Without it, (2) could only test a density-one assertion.

## 4. One-bit sensitivity and a strict coefficient

Use the joint clock-and-mark argument of [Window §5](../flip_audit/WINDOW.md) with success in place of failure and standardized threshold $-1$. At a proportional position z in the band, the two scaled positions have standard normal marginals. In time scaled to $[0,1]$ they run together until $\mu z$, independently to z, then independently until meeting and together thereafter. On the terminal diagonal the bits in (5) agree in the limit. Off it the two success marks are independent of the positions and of each other, with common mean p. This last step needs the angular comparison. Applying (5) to both marginals, let B be the probability of straddling $-1$, and J the probability of **distinct** endpoints both below $-1$, averaged over z. A straddle contributes p, while two low distinct positions contribute $2p(1-p)$. This proves (3).

For explicit integrals put $\rho=\mu z$, $a=\sqrt{(1+\rho)/2}$, $b=\sqrt{(1-\rho)/2}$. For a nonnegative standard half-normal w, put
$$
 w_z^*=\operatorname{erf}\left(w\sqrt{(z-\rho)/(2(1-z))}\right),\quad
         P=\Phi((-1+bw)/a),\qquad R=\Phi((-1-bw)/a).
$$
Then $B=\mathbb E[w_z^*(P-R)]$, $J=\mathbb E[w_z^* R]$, using independent uniform z and half-normal w. Indeed prior to imposing survival of the difference, the endpoint center has law $N(0,a^2)$ independent of the whole difference process. The absolute half-difference is $bw$. Reflection after z gives survival weight $w_z^*$ by conditioning the normal difference at z on its endpoint. Equivalently this is [Single (9)](../flip_audit/SINGLE.md) after standardizing.

For strictness, at each z the weight increases in w, as does $P-R$, while R decreases. Thus $B_z-2J_z$ is bounded below by the mean weight times the **unweighted** expectation of $P-3R$. That expectation is $2q-4J_\rho$ for $q=\Phi(-1)$ and $J_\rho$ the joint lower tail of two standard Gaussians of correlation $\rho$. Differentiating the Gaussian density gives $\partial_\rho\phi_\rho=\partial_x\partial_y\phi_\rho$, so $J_\rho'= \phi_\rho(-1,-1)<1/5$ on $0\le\rho\le.14$. Here $\rho<.14$ since $\gamma>1.58$. Hence $J_\rho\le q^2+.028$. For example $1/8<q<1/5$ follows by integrating the alternating series for $e^{-u^2/2}$ from zero to one. Throughout this range $2q-4q^2-.112>0$. This proves $B>2J$ without numerical quadrature.

For just the upper bound $pB+2(1-p)J$ on the limiting superior, one may dispense with off-diagonal **two-mark** mixing. Use one success mark on a straddle and bound a discordant low pair by the sum of its two failure marks. A single mark in any fixed box in Single §4 averages to p by ordinary density alone, since integrating the translated mark against the bounded phase density uses interval means uniformly over translations by partial summation. This gives the same strict deficit criterion once the path and diagonal comparisons have been granted.

[The replay](check_counts.py) checks powers, segment inequalities and the short table. It estimates B and J by two midpoint quadratures. No exhaustive octave at the onset of (1) is feasible.
