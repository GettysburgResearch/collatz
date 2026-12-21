# Conditioning on the entire incoming tree at each launch

**PROPOSED.** The approximation by ternary residues, the two-point Walsh degree law and the $2/3$ flip rate below are elementary. The conclusions for *eventual orbit labels and lags* also use the fixed-shift proof in [STREAM §4a](../space/STREAM.md) and the analytic inputs of [FLIPS](../landing/FLIPS.md) and [LAGS](LAGS.md). The [sparse-row refinement](ROWS.md) uses the rational Subspace Theorem separately.

Take $T(2v)=v,\ T(2v+1)=3v+2$ on ordinary positive integers. For each y define
$$
 I(y)=\mathbf1\{\exists\,0<x<y,\ j\ge1:\ T^j x=y\}.
$$
In particular $I(y)=0$ means y is the **least positive ancestor of itself**, over all incoming depths. This test is at the launch. It is different from asking for the least ancestor of a moving state $T^t y$ with $t>0$.

## 1. Three results

Let y be uniform in $[2^n,2^{n+1})$, and $y'=y\mathbin{\mathrm{xor}}2^i$ for $0\le i<n$. There is a constant $1/3\le\theta\le3/4$ such that, uniformly in **all** bit positions,
$$
 \begin{array}{c|cc}
             & I(y')=0 & I(y')=1\\ \hline
      I(y)=0 &(1-\theta)/3 & 1/3\\
      I(y)=1 &1/3 &\theta/3
 \end{array}
 \quad +\,o(1).                                                    \tag{1}
$$
Thus the flip changes this test with probability $2/3+o(1)$, and both launches have no smaller ancestor with probability at least $1/12-o(1)$.

For middle-third bit flips, the pair in (1) is asymptotically **independent of the two trajectories from date n onward**, in total variation. This is uniform in i in that band. In particular if p is the success density and C the coefficient of [LAGS §1](LAGS.md), then
$$
 \boxed{\displaystyle
 \lim_n\Pr\big(\mathbf1_{\rm hits\ 1}(y)\ne\mathbf1_{\rm hits\ 1}(y')
                       \mid I(y)=I(y')=0\big)=2(1-C)p(1-p).}        \tag{2}
$$
Here i is sampled uniformly in the middle third. This remains true for any of the other three conditioning events in (1), for finite success by $5n$, and with the corresponding law for every lag statistic of LAGS. In particular the criterion of LAGS (1) survives restriction to two least ancestors. The equality in (2) gives a negative result for an approach to a strict deficit via selecting such pairs. It neither gives a deficit nor decides whether p equals one.

Finally write $\widehat I_n(B)$ for the probability-normalized Walsh coefficients on the n free bits of y. There is a **two-atom limit**
$$
 \sum_{B\ne\varnothing}|\widehat I_n(B)|^2\delta_{|B|/n}
       \ \Longrightarrow\
       \frac{\theta(1-\theta)}3\,\delta_{1/2}
       +\frac{2(1-\theta+\theta^2)}9\,\delta_{3/4}.                \tag{3}
$$
Both masses are strictly positive. Thus the normalized degree threshold for vanishing mean-square error is $3/4$ in the sense of a strict gap on either side. This differs from the $1/2$ threshold for the eventual marks in [BINARY](../landing/BINARY.md). Moreover even an adaptive classical algorithm leaving any diverging number of these bits unread on every input has no limiting advantage over the majority guess for I. We quantify this in §5.

## 2. Finite trit approximations even with unlimited incoming time

Write $\gamma=\log_2 3,\ \alpha=1/\gamma,\ H=h_2(\alpha)<1$, with entropy in bits. Let $I_J$ use only $1\le j\le J$. For fixed J, except on finitely many small y this test is a function $F_J$ of $y\bmod3^J$. Indeed a chronological word w of t binary branches with q odds gives
$$
          x=(2^t y-B_w)/3^q,\qquad B_w\ge0 .
$$
The condition is precisely $2^t y\equiv B_w\bmod3^q$ and $3^q>2^t$ for sufficiently large y. The congruence gives an integer. It has the required parity word because reducing the defining identity modulo $2^t$ gives the unique residue for that word. Positivity and the comparison $x<y$ follow for all sufficiently large y from the slope.

We claim
$$
 \lim_{J\to\infty}\limsup_n \Pr(I(y)\ne I_J(y))=0 .               \tag{4}
$$
If a smaller launch reaches y, take the **last** state x below y before that arrival. Then $x\ge (2y-1)/3\ge y/2$ for these large y. Every subsequent state through the arrival is at least y. If the time t from x is at most n, its word has $\gamma q\ge t-1$ for large n. Indeed the logarithmic corrections at all these steps sum to at most $O(n2^{-n})$. There are $O(2^{Ht})$ such words by the binomial bound. For example weight each by its Bernoulli-$\alpha$ probability, at least a constant times $2^{-Ht}$ throughout this count range. Each word restricts y to one class modulo $3^q\ge2^{t-1}$, so the fraction of y with such a witness at $J<t\le n$ is at most
$$
                    O\left(\sum_{t>J}2^{-(1-H)t}\right).
$$

For $t>n$ the first n parities of x again have $\gamma q\ge n-1$, so there are only $O(2^{Hn})$ possible x by the parity bijection and $x<2^{n+1}$. On the full octave, outside an exponentially small exceptional set, $T^n y<y/2$. Indeed the fair first n parities have $Q_n/n$ near $1/2<\alpha$ with exponentially high probability. The affine residual satisfies
$$
               0\le T^n y-3^{Q_n}2^{-n}y\le (3/2)^{Q_n}-1 ,
$$
by deleting all even attenuations from the residual recursion. Thus the first drop of x below itself occurs **after** t and at most n steps later. Its date is fixed by x, so at most n candidate endpoints y arise per x. This gives $O(n2^{-(1-H)n})$ additional probability. This last-entrance argument, also used in [TAIL §4](../growth/TAIL.md), proves (4) without assuming any bound on the original witness time or even that x eventually hits 1.

On uniform consistent ternary residues the $F_J$ increase to a Boolean F. By (4) its mean is the limiting mean of I. It vanishes on residue 0 modulo three and equals one on residue 2. The incoming odd predecessor on 2 is $(2y-1)/3$, and a multiple of three has only even predecessors indefinitely. Write $\theta$ for the conditional mean on residue 1. On $y\equiv4\bmod9$, the reverse chain
$$
           y,\ 2y,\ (4y-1)/3,\ (8y-5)/9
$$
gives a smaller ancestor, so $\theta\ge1/3$.

For the upper bound, among the reverse readings of words reaching a positive score $\gamma q-t$, keep just those crossing strictly above zero for the first time at the end. If any word works, its shortest such final suffix works. On a random ternary target the probability of permitting a given crossing word is $3^{-q}$. On a **separate** fair-bit experiment, $3^{Q_t}/2^t$ is a nonnegative martingale. Stop at the first positive score or at a finite cap. The one-step crossing consumes expectation $3/4$. Each later crossing word consumes $2^{-t}3^q/2^t\ge 3^{-q}$. Thus the sum of these later ternary bounds is at most $1/4$, also after removing the cap. The one-step crossing allows mass $1/3$. Hence $(1+\theta)/3\le1/3+1/4$, as claimed.

## 3. Flips, and what conditioning cannot achieve

For fixed J and i, condition on the original value of bit i. Then $y\bmod 3^J$ is asymptotically uniform, uniformly in i. One of the two free contiguous blocks on either side has length at least $(n-1)/2$, and its spacing is invertible modulo $3^J$. The second argument is a fixed unit translation $y\pm 2^i$ on this ternary group. Addition of a unit permutes the three first-trit classes as a 3-cycle. One class has value zero, one has value one, and the two comparisons involving the remaining class see its same conditional mean. Thus (1) holds with $\theta_J$ for the two $F_J$ tests. Both marginals y and $y'$ are uniform before conditioning. Equation (4) gives (1) on sending J to infinity.

Here is a useful stronger version of the independence argument. For any fixed $0<\xi<1/2$ and $\xi n\le i\le(1-\xi)n$, let
$$
                          W=(T^n y,T^n y').
$$
For any fixed odd modulus m the pair of residues $(y,y')\bmod m$ conditional on bit i is asymptotically independent of W in total variation. To see this, add the **same** independent uniform $h\in[0,m)$ to both launches. Except with probability $O(m/2^i)$, the conditional input domain, the digit and the flip relation are preserved, with a total variation change bounded by the same order by counting endpoints of the runs. Meanwhile $W$ is unchanged except with probability $o(1)$ by [STREAM §4a](../space/STREAM.md). Specifically its proof for neighboring launches gives expected time to counted joining truncated at n of $O(\sqrt n)$ on fair low bits. Thus the probability of failing to join by n is $O(n^{-1/2})$. The join event with equal counts is a low-n-bit test, valid on every ordinary lift. Telescope over fixed shifts, paying a factor at most two for the conditioned digit. With W left unshifted and the residues shifted, the first residue is uniform independent of W, and the second differs by the fixed translation. This proves the assertion. The same proof allows $m=o(\sqrt n)$ by the same telescoping bound.

For $m=3^J$ the conditional distribution of the two $F_J$ tests is the table computed above, independent even of the choice of sign. Thus we may remove the bit conditioning without affecting independence. Take J large using (4). Future trajectories are functions of W. A trajectory reaching 1 already stays on the $1,2$ cycle, hence the eternal and the $5n$ success labels are functions of W. Uniformity in i and the positive lower bounds for the four table entries give (2) by [FLIPS (2)](../landing/FLIPS.md). There is no exceptional-location claim about the conditional **value** of the success disagreement prior to averaging.

For the lag statements use the same deadline k as [LAGS](LAGS.md). Every lag of absolute size at most $k-n$ is read at the far edge of the meeting square using dates at least n. With probability tending to one there is no loss in testing for the smallest absolute lag or for any meeting at all in that window. Indeed the cycle part in LAGS is tight among finite lags by finite component truncation, the escape singleton is $O_{\Pr}(\sqrt n)$ on the event of a meeting, and the empty case has no lag. Thus all the fixed-window, minimum-lag and scaled tests there are read from W with vanishing error. This proves the conditional assertion.

## 4. The Walsh law

For a fixed ternary modulus $3^J$, use the ordinary Fourier basis on its cyclic group. A pure frequency $\exp(2\pi i k y/3^J)$ with reduced denominator $3^j$ has a product distribution of squared Walsh coefficients. Bit i belongs independently with probability $\sin^2(\pi k2^i/3^J)$ by expanding the two-value factor on that bit. Doubling generates the unit group modulo $3^j$. Indeed $v_3(4^{3^l}-1)=l+1$ by cubing inductively, and the order modulo three is two. For $j=1$ these probabilities are $3/4$, while for $j\ge2$ their average over the period is $1/2$, since the sum of primitive $3^j$-th roots of unity is zero. The independent sum has variance at most $n/4$, so normalized degree concentrates at the indicated point.

Any fixed linear combination of modes of the same type has the same concentration, by the triangle inequality after projecting away from its band. Distinct ternary modes are asymptotically orthogonal on the ordinary octave by periodic averaging. The two limiting bands and the constant are separated. For $F_J$ the energy in the $3/4$ band is therefore the variance of its projection onto residue modulo three, the variance of $(0,\theta_J,1)$ with uniform weights. The remaining centered energy is $\theta_J(1-\theta_J)/3$. For any two Boolean tables the sum of absolute differences of their squared Walsh coefficients is at most twice their $L^2$ distance by Cauchy–Schwarz and Parseval. Use (4) and let J tend to infinity to obtain (3).

## 5. Reading cost in source bits

A classical adaptive transcript leaving at least $m_n\to\infty$ free bits has a uniform completion on those bits. For any fixed J the sum of the unread powers of two with independent fair coefficients is asymptotically uniform modulo $3^J$, uniformly in their positions. Indeed at each nonzero Fourier mode every factor has magnitude at most $\cos(\pi/3^J)<1$. Thus for the $F_J$ table such a transcript leaves the success probability at the prior mean up to $o(1)$. For I the same holds **in mean absolute error over such transcripts**, by (4) and conditional expectation, with no pointwise assertion for an unusually rare transcript.

Let $b=\max((1+\theta)/3,(2-\theta)/3)$ be the limiting majority accuracy. For every fixed $b<s\le1$, the optimal limiting expected fraction of bits queried to achieve accuracy at least $s-o(1)$ is
$$
                              \frac{s-b}{1-b}.
$$
Indeed on paths reading more than $n-\lceil\sqrt n\rceil$ distinct bits charge full asymptotic cost and allow accuracy one. On the rest the preceding bound limits the contribution to b times their probability plus $o(1)$. The argument permits private randomness by conditioning on it. The bound is attained by mixing full observation with a constant majority guess. This is a query statement, with unrestricted computation after observation. The test with deadline n is finite and already has the same conclusions by (4). It need not decide unlimited ancestry on every input.

[Finite replay](check_ancestors.py) tests finite ternary tables, exact shift identities on their periods, the martingale bound and bounded searches on small ordinary inputs.
