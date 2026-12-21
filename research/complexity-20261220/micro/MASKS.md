# The value of seeing almost all the binary digits

**PROPOSED, source-qualified.** This complements the positive-fraction mask result of [Masks](../landing/MASKS.md) with a vanishing-error regime. The hidden digits here are restricted to the lowest constant multiple of their number. We use [Redraw](REDRAW.md) and [Moving](MOVING.md), plus the averaged path input of [Flips §§2–6](../landing/FLIPS.md) for the lower bound over arbitrary masks. This last input is unnecessary for the error of the contiguous low block.

## 1. Result

Take the positive ordinary octave and the Boolean observations $F_n$ of Redraw §1, of limiting variance $V=p(1-p)$. These include the finite test for a visit to 5 by $5n$ shortcut steps. Write $\mu=1-(\log_2 3)/2$. Suppose $b\to\infty,\ b=o(n)$ and write $e_n=\sqrt{b/n}$. For a fixed $C\ge1$ hide a deterministic set S of b bit positions in $[0,Cb)$, showing all the others. Let $R(S)$ be the minimum mean squared error in predicting $F_n$ with unrestricted processing of the shown bits. Suppose $|S\setminus[0,b)|/b\to\eta$. Then
$$
     \boxed{\displaystyle
      \liminf_n \frac{R(S)}{e_n}
           \ge \frac{2V}{\pi}\sqrt{1+(1-\mu)\eta}.}              \tag{1}
$$
For the lowest b bits the limit is $2V/\pi$ by Redraw. Therefore when $V>0$ an asymptotically optimal mask to this order can omit only $o(b)$ of those lowest digits from its hidden set.

The lower bound (1) persists with **$o(b)$ worst-case additional queries** to the hidden digits, classical or quantum. For expected query cost the corresponding sufficient bound is $o(b e_n)$. For the contiguous low block and $V>0$, cutting the leading squared error by any fixed fraction strictly between zero and one requires and suffices to use order $b e_n$ expected queries. This is a bit-query result with uncharged preprocessing and computation.

## 2. A random sample of the hidden digits

Choose a fixed number h of positions uniformly without replacement from S, writing I for the resulting set. Show all except I. Two independent draws at I keep the other positions unchanged. Their squared-error risk is half the probability of different answers. We prove
$$
     \lim_{h\to\infty}\liminf_n
        \frac{\mathbb E_I R(I)}{e_n}
           \ge \frac{2V}{\pi}\sqrt{1+(1-\mu)\eta}.               \tag{2}
$$
The limit over h exists by monotonicity. Pass to a subsequence with $b^{-1}\sum_{i\in S}\delta_{i/b}$ converging weakly to a probability $\rho$ on $[0,C]$ of Lebesgue density at most one. The density bound follows by counting grid points in each interval. Thus $\rho([1,C])=\eta$.

Redrawing at I is the same as applying a random XOR mask which keeps each index of I independently with probability $1/2$. For the whole random perturbation let $A_h$ be the limiting expected absolute count gap on an extended fair tape, with n and the rule held fixed as the tape length increases. In this calculation choose a fixed integer $D>C/\mu$ sufficiently large and read $Db$ steps. Then
$$
    A_h=\mathbb E|Q_{Db}(X)-Q_{Db}(X')|+O(1) .                   \tag{3}
$$
Indeed the initial absolute displacement is at most $2^{Cb+1}$. As in Moving §2 the residual square-root expectation is bounded by an absolute constant after Db steps by taking D sufficiently large, and [Tail §1][tail] bounds the remaining increase. The first Db steps are read exactly from fair bits.

Take h independent positions $z_i$ of law $\rho$ and retain each with probability $1/2$. Write
$$
                E_h=\bigcup_{i\ {\rm retained}} (\mu z_i,z_i).
$$
Then
$$
       \liminf_n A_h/\sqrt b\ \ge\
          \frac{1}{\sqrt{\pi\mu}}\,\mathbb E\sqrt{|E_h|},         \tag{4}
$$
where $|E_h|$ means ordinary length. To see it, use the averaged two-path statement (3)–(5) of [Flips](../landing/FLIPS.md) through Db steps on an auxiliary octave with $(D+1)b$ free bits. This octave gives exactly the same pair of counts. All read bits are below Db. For each fixed nonzero number of retained positions, their law on distinct tuples has bounded density relative to the unrestricted uniform tuple law on the auxiliary octave, since S has size b. Hence the zero-density exceptional tuples and the arbitrarily small margins at the endpoints and coincidences can be discarded, with uniformly integrable absolute differences by the binomial marginals. Sampling without replacement converges to independent $\rho$ draws at this fixed h. In units of time $\mu t/b$ and difference divided by $\sqrt b$ the limit has independent increments on each active interval, with difference variance rate $1/(2\mu)$. In each complementary interval the difference runs at that same rate until hitting zero and then waits there. This is the process in Flips §1 rescaled to end at $\mu D$. The expectation is continuous at distinct interior cut configurations by the Brownian transition rule, and coincidences of cuts have probability zero.

Use one Brownian motion in accumulated running time. The terminal running time is a bounded stopping time between $|E_h|$ and $\mu D$ for fixed intervals. Indeed each active piece adds a deterministic duration, and each inactive piece adds the smaller of its duration and the waiting time to the next zero, including a current zero. The absolute value is a submartingale. Its expected value is therefore at least its normal mean at time $|E_h|$, giving (4). The empty mask contributes zero.

For fixed $h\ge1$ the lower bound in (4) is positive since $\rho$ has no atom at zero. Also $A_h=O_C(\sqrt b)$ by (3). Now use Moving §§2–4 with the entire random perturbation and the color comparison of Redraw §3. The rule uses only $O_C(b)$ low digits. Both marginals are fair on the tape, the common unread variable is fresh after these digits, $A_h\asymp_{C,h}\sqrt b$ along this subsequence, and $b\log(2+\sqrt{n/b})=o(n)$. These are exactly the hypotheses used there. Consequently
$$
           \mathbb E_I R(I)
                   =2\sqrt{\mu/\pi}\, V A_h/\sqrt n+o(e_n).       \tag{5}
$$

## 3. The interval length

In an infinite sample the retained positions are almost surely dense in the support K of $\rho$. Thus $|E_h|$ increases to the length L of $E=\bigcup_{z\in K}(\mu z,z)$. Let $z_*=\max K\ge1+\eta$ by the density bound. If the components of E are $(\mu a_i,b_i)$, then the corresponding supporting positions lie in $[a_i,b_i]$. Indeed the generating intervals belonging to one component have infimum of left endpoints $\mu a_i$ and supremum of right endpoints $b_i$. These closed spans cover the positive support and are disjoint except possibly endpoints. Their total length is at least one. Therefore
$$
    L=\sum_i(b_i-a_i)+(1-\mu)\sum_i a_i
        \ge 1+(1-\mu)\sum_i a_i,\qquad
    z_*\le L+\mu\sum_i a_i .
$$
The second inequality already follows from the component with right endpoint $z_*$. Hence $L\ge \mu+(1-\mu)z_*\ge1+(1-\mu)\eta$.

For clarity about the order of limits in (2), if the claimed inequality failed one could choose a sequence of n and unbounded h with the normalized risks below the bound by a fixed margin. Every fixed smaller sample size would have the same upper bound along that sequence. Extract $\rho$ once and apply (4)–(5) for each fixed sample size, then monotone convergence of the interval lengths, a contradiction. This proves (2) and hence (1).

## 4. Additional bit queries

Write $\widehat F_n(B)$ for probability-normalized Walsh coefficients and $d_B=|B\cap S|$. By orthogonal projection,
$$
 R(S)=\sum_{d_B>0}|\widehat F_n(B)|^2,\qquad
 \mathbb E_I R(I)=
     \sum_B |\widehat F_n(B)|^2
            \left(1-\binom{b-d_B}{h}/\binom bh\right).
$$
The second weight is at most $h d_B/b$. By monotonicity $R(S)\le R([0,\lceil Cb\rceil))=O_C(e_n)$ from Redraw. For any $D_n=o(b)$, the contribution of $d_B\le D_n$ to the second sum is thus $o(e_n)$ at each fixed h. The degree tail beyond $D_n$ carries the full lower bound in (2).

A predictor using at most q queries has expected output of degree at most $2q$ in the hidden bits, allowing arbitrary functions of the shown bits as coefficients. For the quantum version a bit query has matrix entries affine in the corresponding bit indicators, so the state amplitudes have degree at most q before a final measurement and outcome probabilities have degree at most $2q$. Intermediate choices can be retained in extra registers. For a classical tree the bound q follows by expanding its leaves. Jensen's inequality and projection give (1) for $o(b)$ worst-case queries.

For expected cost $o(b e_n)$ truncate at a budget $o(b)$ large enough that the probability of exceeding it is $o(e_n)$ by Markov. Output values can be clipped to $[0,1]$ without increasing error. Replacing the output on the truncated runs costs $o(e_n)$, proving the expected-cost assertion. The lower order requirement for a fixed improvement follows also on subsequences.

Finally take the contiguous low block. Calculate its conditional success probability $P_n$ by unrestricted preprocessing from the high digits. When $\epsilon<P_n<1-\epsilon$ read every remaining bit and give the exact answer. Otherwise output $P_n$. By Redraw (2) the expected cost is $O_\epsilon(b e_n)$. By the weighted law Redraw (1), the remaining squared error divided by $e_n$ can be made arbitrarily small in limsup by choosing a sufficiently small fixed $\epsilon$. This proves the matching order for each prescribed fractional improvement.

[Checks](check_redraw.py) exercise the order-statistic and finite-bit identities in these two notes.

[tail]: https://github.com/GettysburgResearch/collatz/blob/0975ce790877a59bfa4fed416fb190f0e9d79e0c/research/tate-20261220/adjacent/TAIL.md
