# Exact exponential rates for each fixed forward window

**PROPOSED, source-qualified.** This note assumes the finite-precision stationary-law theorem of [Lyapunov Weaver, paper 127, Theorem 5](https://rstation.ai/problems/collatz/papers/127) at cap at least six. The [finite policy proof in PR #244](https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/sustain/audit/POLICY.md) gives another route to the same input. We use the Haar regeneration and stationary averaging ideas of those sources. The minimum gap rate is the inverse of the optimal slope discussed in paper 127, §12. Here we also need an entropy-weighted rate, and we identify both with extremal rates of the two-coordinate hit test.

All logs are binary. Use $L=\log_2 3$, $\kappa=L-1$ and the constants $g_*,\tau_*$ from [Window](WINDOW.md). Units refer to $U=\mathbb Z_3^\times$ with its normalized Haar law $h$.

## 1. Two constants from finite rows

From $x\in U$, use inverse gaps $I_g(x)=(2^g x-1)/3$ with positive integer $g$, requiring a unit at every step including the output. Put
$$
 B_n(x,s)=\sum_{w}2^{s(Ln-S(w))},\qquad
 D_n(x)=\min_w S(w),\qquad s>0,
$$
over legal $n$-gap words of total $S(w)$. The empty word has cost zero. Both functions depend only on $x\bmod3^{n+1}$. The sum is finite in value, since the unrestricted sum is $(3^s/(2^s-1))^n$. At each step a legal gap at most six exists. Allowing a nonunit on just the last step changes $B_n$ by a factor at most $1+4^s$ and the minimum by at most two. Indeed a nonunit output $z$ is replaced by $4z+1$ by increasing that last gap by two. The replacement is injective on these words.

Define
$$
 \lambda(s)=\lim_n\frac1n\min_{x\in U}\log B_n(x,s),\qquad
 g_\infty=\lim_n\frac1n\max_{x\in U}D_n(x).
$$
These limits exist by superadditivity and subadditivity, respectively. Write $\rho=-\lambda(2)$ and $\eta=g_\infty-L$. We will prove for each **fixed** integer $T\ge1$,
$$
 \boxed{
 \begin{aligned}
 \lim_{J\to\infty}-J^{-1}\log\inf_m P_J^{[T]}(m)&=\rho,\\
 \lim_{J\to\infty} J^{-1}\sup_m d_J^{[T]}(m)&=\eta/\kappa .
 \end{aligned}}                                                    \tag{1}
$$
The extrema are over odd $m\ge33$. Both limits are unchanged if restricted to those $m$ that reach 1. The window includes all distinct marks through time $T$ and the inverse clocks are unlimited. In fact near extremizers for the two limits can be the same terminating launches. The result does not take $T=\infty$ or put a fixed $m$ inside the limit.

The available bounds are
$$
   2\tau_*\le\rho\le2\eta,\qquad
   \tau_*\le\eta,\qquad
   \rho\le0.259316,\qquad \eta/\kappa\le0.424593.                 \tag{2}
$$
The last two use the extra policy input of [Rate](RATE.md). In particular the uniform cost is genuinely linear. No exact numerical evaluation of $\rho,\eta$ is asserted.

## 2. The worst rate equals the Haar rate

For fixed $s>0$ we claim
$$
    \frac{\log B_n(x,s)}n\longrightarrow\lambda(s)
                   \quad\text{in }L^1(h).                         \tag{3}
$$
A finite policy chooses gaps through a fixed cap $r\ge6$, assigning positive probabilities to every legal one, using only finitely many digits of the current state. By the stated theorem its stationary law is unique. Thus for any bounded continuous function of state and chosen gap, averages converge in probability to the stationary mean **uniformly in the initial state**. Indeed from any sequence of starts, every limit in distribution of the random empirical measures is supported on stationary measures. To see this, test against a countable dense family of continuous functions and use bounded martingale differences and telescoping. The transition operator preserves continuity and the space is compact. The edge version follows by a second bounded martingale difference. This argument uses uniqueness, with no quantitative mixing rate.

For such a policy let $g$ be its stationary mean gap and $\beta$ its mean conditional choice entropy in bits. Under the policy a word with probability $p_w$ has $\log p_w$ equal to the sum of log transition probabilities. By the uniform convergence just proved, for every $\epsilon>0$ and every long enough horizon $n$, from every supplied unit there are at least
$$
 \tfrac12 2^{(\beta-\epsilon)n}
$$
words with all prefix sums $S_j$ within $\epsilon n$ of $gj$. Indeed the probability of the simultaneous prefix condition and $-\log p_w\ge(\beta-\epsilon)n$ tends uniformly to one. Use a fixed fine mesh of prefix dates and bounded gaps between mesh points. In particular $\lambda(s)\ge\beta+s(L-g)$.

We construct policies nearly attaining any long-block Haar average. For block length $b$, use the Gibbs distribution on legal words at $x$, with weights $2^{s(Lb-S(w))}$, first restricting all gaps to a fixed cap $r\ge6$. Denote the truncated sum by $B_b^r$. This choice depends only on $b+1$ trits. Starting from either Haar unit class modulo three, conditional on the initial $b+1$ trits and the word, the final state is uniform on its resulting unit class. The affine map has slope $2^{S(w)}/3^b$. The two-class transition matrix is positive since the last gap through six allows either output class. Start the block in its stationary mixture of the two Haar classes.

Choose a uniformly random position before a step of the block and take the joint law of the state and its next gap. Its two state marginals are the same by telescoping. Conditioning the gap on the state gives a stationary one-step policy. Conditional on the original $b+1$ trits and the whole word, the state at position $j$ is uniform on a cylinder of depth $b+1-j$. Thus the policy uses only $b+1$ trits. The contribution at position zero gives positive probability to every legal edge, since it admits a continuation, and positive density in every cell.

For this policy, $\beta$ is at least the original conditional block entropy divided by $b$. Further conditioning on the position, original state and earlier letters can only decrease entropy, and then the chain rule applies. The mean gap is the mean block total divided by $b$. Consequently
$$
 \lambda(s)\ge \beta+s(L-g)
       \ge b^{-1}\mathbb E_{\rm mixture}\log B_b^r(x,s).
$$
For fixed $b$, the logs converge uniformly as $r$ grows, by the finite number of input cells and monotone convergence. For $x\equiv1\bmod3$, the first gap must be even and reducing it by one gives a bijection to words from $2x$. Hence $B_b(x,s)=2^{-s}B_b(2x,s)$ in the uncapped problem. The two Haar class averages of its logarithm differ by exactly $s$. We conclude
$$
 \lambda(s)\ge b^{-1}\int\log B_b(x,s)\,dh(x)-s/b .
$$
The pointwise lower bound by the row minimum now proves (3) and the exact variational formula
$$
            \lambda(s)=\sup_{\rm finite\ policies}
                          \{\beta+s(L-g)\}.                       \tag{4}
$$

The analogous argument with minimum-cost blocks gives $D_n/n\to g_\infty$ in $L^1(h)$ and $\inf_{\rm finite\ policies} g=g_\infty$. For detail, at fixed $b$ a cap $6b$ includes every minimizer. Choose a minimizing word with probability $1-\epsilon$ and the uniform legal capped distribution otherwise. The same averaging gives a positive one-step policy. Its mean cost per letter is bounded by $b^{-1}\int D_b\,dh+1/b+6b\epsilon$, since the two class averages differ by one. Every policy has $g\ge g_\infty$ by the uniform word assertion. Send $\epsilon$ to zero and then $b$ to infinity, using the maximum as the other bound.

For any policy, the word assertion implies $\beta\le H_g-L$ by averaging over starting units. Each specified legal gap word has domain of Haar measure $3^{-n}$ on $U$, since its forward action maps $U$ to the legal domain with that Jacobian. At most $2^{n(H_{g+\epsilon}+o(1))}$ compositions have total at most $(g+\epsilon)n$ by the binomial bound. Let $\epsilon\downarrow0$, interpreting $H_1=0$. This gives $g\ge g_*>L$. Also $H_g-L-2(g-L)$ decreases for $g\ge g_*$ since $H'_g=\log_2(g/(g-1))<2$ there. Formula (4) now gives $\rho\ge2\tau_*$. Taking policies of mean approaching $g_\infty$ gives $\rho\le2\eta$.

## 3. Passing the rates to the hit test

For every finite policy apply the construction of [Rate §§2–3](RATE.md) to its uniform word assertion with count exponent $\beta$. It uses only mark 1. It gives uniformly in $m$
$$
   \limsup_J -J^{-1}\log \inf_m P_J^{[T]}(m)\le 2(g-L)-\beta,
   \quad
   \limsup_J J^{-1}\sup_m d_J^{[T]}(m)\le (g-L)/\kappa .
$$
Apply (4) and the minimum-cost conclusion of §2.

For the opposite inequalities select the trit residue in [Window §§1–3](WINDOW.md) through depth $J$. The good event has probability bounded below independently of $J$. Impose also that for each $1\le t\le T$, with
$$
                z_t=(3/2)^t(m+1)-1
$$
interpreted first in the trit ring, both $\log B_{J+t}(z_t,2)/(J+t)$ and $D_{J+t}(z_t)/(J+t)$ are within $\epsilon$ of their limits. The law of $z_t$ for uniform trit input $m$ is uniform on $-1+3^t\mathbb Z_3$, a fixed positive-measure subset of the units. Thus (3) and its minimum-cost version lose $o(1)$ mass for this finite list of tests. All conditions together use at most $J+1$ trits. Use the terminating realization from Window §4 at that precision, taking $m$ arbitrarily large. Mark 0 contributes no path since $3\mid m$. All other marks are true odd-run marks.

At mark $t$, an exact cut is a legal word of $t+J$ inverse gaps into $z_t$, with total $S$. If its endpoint $a$ is a nonunit, the two-step increase of the **last gap** described in §1 still gives the needed comparisons. By the real-coordinate estimate of Window §3,
$$
           a/m\ \ge\ 0.95\,(3/2)^t 2^{S-L(t+J)} .
$$
Indeed the first $t$ divisions use $t+b$ steps and the remaining $J$ use $S-(t+b)$ steps, so the displayed expression equals $0.95/R_J$. No earlier hit is possible. The continuation estimate and the minimum total now give
$$
 \begin{aligned}
 P_J^{[T]}(m)&\ll\sum_{t=1}^T (3/2)^{-2t}B_{J+t}(z_t,2)
                         \ll_T 2^{(-\rho+\epsilon)J},\\
 \log_2(a/m)&\ge(\eta-\epsilon)J-O_T(1).
 \end{aligned}
$$
A further inverse division multiplies $x+1$ by $2/3$, giving $d_J^{[T]}(m)\ge(\eta-\epsilon)J/\kappa-O_T(1)$. Sending $\epsilon$ to zero proves (1). The all-ones computation was used to exclude ordinary early hits, which an estimate on formal inverse weights alone would miss.

## 4. What the limits leave open

No matter how many fixed dates one includes, both exponential rates stay the same. For a genuine counterexample one would have the **same** positive launch at all scales, with every date available. Any use of (1) must respect this order of quantifiers. The constants in (4) are optimization formulas, not an effective convergence rate for approximating them by finite policies.
