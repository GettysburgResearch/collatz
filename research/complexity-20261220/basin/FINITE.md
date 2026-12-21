# Finite clocks and a constant term for each all-time minimum

**PROPOSED, conditional on [Entrance](ENTRANCE.md) and [Profile](PROFILE.md) with their inputs.** This gives a route from ordinary first entrances to a finite simulation through $5n$ on an octave with $n$ free bits. The observable is the **entire minimum**, including its entropy. A second result recovers that entropy from the constant term in a sum of transfers. The individual minimum labels give separate terms with a summable error. Only the last result uses [pair absorption (P)](../logspace_audit/PAIR.md). For the separate statement about two toggled copies we also use [Flips (2)](../landing/FLIPS.md).

Use the shortcut, the date $t_M$ and the landing label $Y_M$ from Entrance. Let
$$
 \lambda=\log_2 3,\qquad \mu=1-\lambda/2,\qquad
 \sigma=\lambda/(2\mu^{3/2}),\qquad \eta=.08873 .
$$
All logarithms without a base are natural. Write $e_M$ for the limiting probabilities of first entrance at threshold $M$.

## 1. Date and landing label

Let $x$ be uniform on the integers in $[X,2X)$, $L=\log_2(X/M)$. For sufficiently large $M,L$, $1\le u\le\sqrt L$ and every fixed $B>0$,
$$
  \Pr\big(|t_M(x)-L/\mu|>u\sqrt L\big)
   \ll_B e^{-cu^2}+(u\sqrt L)^{-B}+M^{-\eta}.                     \tag{1}
$$
The event includes misses. As $L\to\infty$ we also have, for fixed $v\in\mathbb R$,
$$
 \sup_{A\subseteq[1,M]}
   \left|\Pr\big(t_M(x)\le L/\mu+v\sigma\sqrt L,\ Y_M(x)\in A\big)
                         -\Phi(v)e_M(A)\right|\longrightarrow0,     \tag{2}
$$
where $A$ ranges over sets of integer labels and $\Phi$ is the standard Gaussian distribution function. This holds both for $M\to\infty$ and for fixed $M\ge1$. For fixed $M$ the missing probability can be positive. In particular (2) gives the central limit law conditional on any sequence of landing sets of probability bounded below.

**Proof of (1).** Use the cut of Entrance §2 with $\beta$ close to $\log_3 2$ and $\gamma=1-\lambda\beta$. Misses cost $O(M^{-\eta})$ by Entrance (1), conditioning on the octave at bounded cost. Set $D=u\sqrt L$. At a finite entrance write $z$ for the cut state, $t$ for the length of its strict prefix and $j$ for the number of remaining steps **before** the last halving. By Entrance (5) and the cone bound, $j\ge\epsilon D$ costs $O(e^{-c_1 D}+M^{-\eta})$ for any sufficiently small fixed $\epsilon>0$. Otherwise
$$
   0<\log_2(z/M)\le1+\gamma j,\qquad t_M=t+j+1.
$$
Thus $L_z=\log_2(X/z)$ is comparable to $L$ and the exceptional dates in (1) have $|t-L_z/\mu|\ge D/2$ for small enough $\epsilon$ and large $L$.

At $q$ odd departures in the strict prefix put $R=2^t3^{-q}$. The prefix obeys $R(z-C_\beta)\le x\le Rz$, hence $X/z\le R\le4X/z$ and
$$
                     L_z\le t-\lambda q\le L_z+2 .
$$
By [PR 237, Floor §2, (5) and the following recurrence](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/slopes/FLOOR.md), the number of starts of such a strict prefix at $(t,q)$ divided by $R$ is bounded by the convolution of the fair binomial kernel $K(t,q)=2^{-t}\binom tq$ with a nonnegative array $E_z(i,h)$ supported on $0\le h\le i$ with
$$
              \sum_{i,h}(1+i)^B E_z(i,h)\ll_B 1 .
$$
Here the array includes the initial unit atom and the shifted recurrence error. The moment bound at any $B$ uses the pointwise bound there with exponent greater than $B+2$.

For clarity, in any strip $s\le t-\lambda q\le s+2$ the kernel has total mass $O(1)$, uniformly even in translated strips. At each $t\ge1$ there are boundedly many $q$, giving $O(t^{-1/2}e^{-c_2(t-s/\mu)^2/t})$ by the Gaussian binomial bound. For positive $s$ comparable to $L$, the portion with $|t-s/\mu|\ge D/4$ is $O(e^{-c_3 u^2})$. Indeed in the central range $s/(2\mu)\le t\le2s/\mu$ sum a Gaussian tail on scale $\sqrt L$, while outside that range the exponent saves a constant times $s+t$. For bounded or negative $s$ one can simply sum the exponential tail at large $t$ to get the unrestricted strip bound.

In the convolution discard shifts $i\ge\epsilon' D$ by the full strip bound at cost $O_B(D^{-B})$. For smaller shifts the new strip has $s=L_z-i+\lambda h$ comparable to $L$, and the new date $t-i$ differs from $s/\mu$ by at least $D/4$, for sufficiently small $\epsilon'$. The sum at this $z$ therefore costs
$$
                   O_B\big((X/z)(e^{-c_3u^2}+D^{-B})\big)
$$
in counts. Sum using the bounded total reciprocal weight of eligible $z$ in Entrance (5), with $j=0$ treated trivially. This proves (1).

**Proof of (2).** Use the other slope $\beta_0=22/35$ and first truncate $j$ at a fixed bound. Then $L_z=L+O_j(1)$. [PR 231, Record cones (3) and its dated version](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md) apply to each strict prefix through both endpoints $X,2X$, with center $L_z/\mu+O(1)$ and scale $\sigma\sqrt{L_z+O(1)}$. A squeeze between fixed standardized dates $v\pm\epsilon$ handles the bounded changes in center and date, including $j+1$. Subtract the counts to obtain $\Phi(v)u(z)+o(1/z)$ in probability, uniformly over the retained $z$, with $u(z)$ the cone density from Entrance (7). These errors sum to $o(1)$. The discarded mass tends to zero as the truncation increases by Entrance (5) at $\beta_0$ for growing $M$. At any sufficiently large fixed $M$, use summability of $1/z$ and uniqueness of $j$ given $z$ instead. This proves (2) at these thresholds. For smaller fixed $M$, enter a sufficiently large fixed threshold first. Each of its finitely many landing labels either never reaches $M$ or requires a fixed extra time, which has no effect on the standardized cutoff. This proves the remaining case.

## 2. Finite minima retain all the entropy

Take $X=2^n$, $b>1/\mu$ fixed, and put
$$
             Z_n(x)=\min_{0\le i\le\lfloor bn\rfloor} T^i x,
       \qquad m(x)=\min_{i\ge0}T^i x .
$$
Then for any fixed $B>0$,
$$
  \Pr(Z_n>M)\ll_{b,B} M^{-\eta}+n^{-B},\qquad
  \Pr(Z_n\ne m(x))\to0.                                          \tag{3}
$$
For the first estimate replace $M$ by $\min(M,\lfloor2^{n/2}\rfloor)$, making $L\ge n/2$, and take $u=c_b\sqrt L$ in (1) for a sufficiently small fixed $c_b>0$. Bounded $M$ are harmless. For the second, use this estimate with an earlier constant $b'\in(1/\mu,b)$ and fixed large $M$. After first landing, the additional time to attain the all-time minimum is bounded on that finite set of possible states. No effective bound is used. Let $n$ and then $M$ grow. The argument also works for testing an eventual visit to a fixed target by $bn$, since $M$ can be taken above the target.

Thus $Z_n$ converges in total variation to the law $m=(m_s)_{s\ge1}$ of [Flow (3)](FLOW.md), and its entropy converges to $\mathcal H(m)=-\sum_s m_s\log m_s<\infty$. All fixed positive moments of $\log Z_n$ converge as well. Indeed on each shell $2^k\le Z_n<2^{k+1}$ the mass $h_k$ is $O_B(2^{-\eta k}+n^{-B})$. Entropy there is at most $h_k(k\log2-\log h_k)\ll (k+1)\sqrt{h_k}$ and $k\le n$. Taking $B$ large and summing gives negligible tails in the limit.

For $x'$ the uniformly toggled middle-third copy of [Flow §3](FLOW.md#3-exact-middle-bit-comparison), the same conclusions for entropy and total variation hold for $(Z_n(x),Z_n(x'))$ with limiting law
$$
                     (1-c)\operatorname{diag}(m)+c\,m m^{\mathsf T},
$$
assuming Flips and using the constant $c$ of Flow. Apply the same shell estimate to the maximum, using at most $4^{k+1}$ labels. In particular the limiting mutual information of these two finite minima is strictly positive exactly if some start fails to reach one. Indeed $0<c<1$ and the displayed joint law is a product exactly when $m$ is a point mass. By Flow this is equivalent to universal convergence. No lower bound on nonzero mutual information uniform in the first possible failure follows.

## 3. The constant term of the transfer sum

Let $H(r)$ be the entropy weight of [Weighted flips](WEIGHTED.md), and $H_*=\tfrac12\mathbb E W\log W$ the entropy deficit of [Profile (6)](PROFILE.md). In particular $H(r)/r$ is the entropy lost by merging the mass at $r$ into a finite lower site. It is zero at a non-descending launch. Define
$$
   A_M(s)=\sum_{2\le r\le M:\ m(r)=s}\frac{H(r)}r.
$$
Then, adopting $0\log0=0$,
$$
 \boxed{\displaystyle
     A_M(s)=m_s(\log M-H_*)+m_s\log m_s+\varepsilon_M(s),
               \qquad \sum_s|\varepsilon_M(s)|\to0.}              \tag{4}
$$
In particular
$$
   \mathcal H(m)=
     \lim_{M\to\infty}\left(\log M-H_*-\sum_{r=2}^M H(r)/r\right). \tag{5}
$$
The unlabelled identity (5) needs no pair absorption. By §2, $\mathcal H(m)$ also equals the entropy limit of the finite minima. Its vanishing is equivalent to Collatz. A leading asymptotic $\sum H(r)/r\sim\log M$ does not settle the constant term.

**Proof.** Track the finite-site entropy in each label,
$$
    B_M(s)=-\sum_{y\le M:\ m(y)=s} e_M(y)\log e_M(y).
$$
On lowering the threshold by one, a finite merge preserves the all-time minimum of each transferred trajectory. At a root $r$ without descent the mass $m_r$ disappears from the finite law. Thus [Flow (1)](FLOW.md) gives the exact identity
$$
              B_M(s)=A_M(s)-\mathbf1_{s\le M}m_s\log m_s.           \tag{6}
$$
The term at $s=1$ includes the initial entropy $-m_1\log m_1$. Summing over $s$ and using Profile (6) already gives (5) since $g_M=e_M(\infty)\ll M^{-\eta}$ and $g_M\log g_M=o(1)$.

The mass of finite landings with minimum $s$ equals $m_s\mathbf1_{s\le M}$ exactly, since the minimum is attained. Hence the remaining term to evaluate is
$$
 D_M(s)=\sum_{y\le M:\ m(y)=s} e_M(y)\log(M e_M(y)).
$$
We claim $D_M(s)\to m_s H_*$ in sum norm. First fix $s$. The natural mean $m_s$ of $\mathbf1_{m(y)=s}$ persists on every fixed progression in every fixed nonempty subinterval of $J_M$ of positive relative length. Indeed the indicator is invariant above $s$. By pair absorption (P), for each bounded integer shift $d\ge0$ the indicator changes at $y+d$ for only $o(M)$ sites in $J_M$. Use $\lfloor\tfrac12\log_2 M\rfloor$ steps as in [Weighted flips §2](WEIGHTED.md#2-small-moduli-with-an-arbitrary-local-rule), so both launches stay above $s$ and complete binary periods suffice. Comparing the translates of each progression shows all residues have the same mean up to $o(1)$, while their union has the asserted mean by natural density.

At fixed table depth in Profile, the scaled weight $M e_M(y)$ is approximated by a function of $2y/M$ and finitely many trits of $2y$, with mean absolute error tending to zero as first $M$ and then the depth grow. The table is piecewise continuous in the real variable with finitely many breakpoints. Thus the fixed-label assertion follows by first testing bounded Lipschitz functions of this scaled weight, using the progression means, and then taking $u\log u$ by uniform integrability from Entrance (6). The factor $1/2$ from $|J_M|/M$ gives precisely $H_*$.

For the tail over $s>R$, on a uniform site $y\in J_M$ the event $m(y)>R$ has probability $O(R^{-\eta})$ by Entrance (1) for the source interval through $M$ and cutoff $R\le M$. The absolute value of the scaled weight times its log is uniformly integrable, so the total absolute contribution tends uniformly to zero. This proves the claim. Finally $g_M\log M\to0$ and $\sum_{s>M}|m_s\log m_s|\to0$. Combining with (6) proves (4).

An equivalent reading of (4) uses $\pi_M=A_M/\sum_s A_M(s)$, the law obtained by sampling finite transfers proportionally to their entropy losses. In sum norm,
$$
          (\log M)(\pi_M-m)\longrightarrow
                       \big(m_s(\log m_s+\mathcal H(m))\big)_s .
$$
This describes the first bias from weighting by actual transfers. Both the weights and their partition by minimum use all-time information. The result supplies no effective error estimate for classifying unknown launches.

[check_finite.py](check_finite.py) checks the date cut on finite trajectories and the per-label entropy identity on finite decreasing record systems with several roots. It does not verify any limiting input.
