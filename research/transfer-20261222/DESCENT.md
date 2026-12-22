# First descent is hard for constant-depth circuits with XOR gates

**PROPOSED, written proof.** Uses [Rows](ROWS.md), [List](LIST.md) and the unequal-angle form of Anthropic note 207 proved in [Parity §1](PARITY.md). There is no convergence, stopping-time or Brownian approximation hypothesis. We give an explicit distribution of ordinary inputs for every sufficiently large length. Uniform n-bit inputs would be an inappropriate hardness distribution for this question because early descent is typical.

Use $T(2u)=u,\ T(2u+1)=3u+2$ and $\gamma=\log_2 3$, $\mu=1-\gamma/2$. Put
$$
           G_n(X)=\mathbf1\{\exists\,1\le t\le n:T^t X<X\}
                       \qquad(2^{n-1}\le X<2^n).
$$
The n here counts shortcuts. For fixed $\eta>0$, let $1\le d\le n^{1/4-\eta}$. There is an explicit mixture of ordinary subcubes, each of dimension at least $\lfloor n/4\rfloor$, on which the accuracy of any adaptive predictor using at most $n^{1-\eta}/d^2$ expected degree-d polynomial questions modulo two is at most $1/2+o(1)$. We provide the component index to the predictor.

Consequently for every fixed depth $h\ge1$ and $\epsilon>0$, size $\exp(n^{1/(4h)-\epsilon})$ AND/OR/NOT/XOR circuits achieve at most $1/2+o(1)$ accuracy under this distribution. In particular exact circuits, or randomized ones succeeding with probability at least $2/3$ on every input, require larger size. This is a restricted circuit lower bound. It does not separate the problem from threshold circuits or give P-hardness.

## 1. Hold the height near the deadline

Let $M=\lfloor n/4\rfloor$, $B=\lfloor n/\log_2 n\rfloor$. Choose m uniformly in $[M,M+B)$ among integers. Define
$$
       p=n-m-1,\qquad r=\left\lfloor\frac{n-1}{\gamma}
                                           -\frac m2\right\rfloor .
$$
For large n we have $0<r<p$ and $\gamma r-p=\mu m+O(1)$. Let $a\in[0,2^p)$ be the unique residue with first p departure parities $1^r0^{p-r}$. Explicitly $a\equiv 2^r3^{-r}-1\bmod 2^p$. Take
$$
           X=a+2^p(2^m+y),\qquad 0\le y<2^m
$$
with y uniform. The free variables are literal bits. In particular no multiplication or arithmetic substitution is required of the circuit being tested. The length is exactly n. The prefix multiplier $3^{Q_t}/2^t$ first increases and then decreases, ending strictly above one. The positive additive corrections ensure that no prefix date gives descent.

At time p the state is $z=c_m+3^r y$ with $c_m=T^p a+3^r2^m$. Its next m departures are exactly independent fair bits W by the odd slope in y. One last departure remains, unrestricted. Write $S_j=\sum_{i<j}(W_i-1/2)$. At date $p+j$ the log multiplier in base two relative to launch is
$$
          H_j=\mu(m-j)+\gamma S_j+O(1),\qquad 0\le j\le m.
$$
If all $H_j>1$, no descent can occur including at the last date. If $H_m<-1$ then descent must have occurred. Indeed in the absence of descent every preceding state is at least X and the true trajectory differs multiplicatively from its linear part by a factor at most $(1+1/(3X))^n<2$.

For every $R>0$, $\Pr(\min_{j\le m} H_j < H_m-R)\ll e^{-cR}$ with absolute $c>0$. For a suffix of length l the difference $H_m-H_{m-l}$ is exactly a sum of l independent copies of $\gamma W-1$ with negative mean. Its exponential moment at some positive argument is less than one per step. Sum the geometric tail over l. Thus outside $o(1)$ probability the minimum is within $O(\log n)$ of $H_m$. Also $S_m-S_M=o_{\Pr}(\sqrt n)$ uniformly since $m-M=o(n)$. By binomial anticoncentration,
$$
                 G_n(X)=\mathbf1_{S_M<0}\quad\text{with probability }1-o(1).
                                                                         \tag{1}
$$
Thus most of the relevant uncertainty lies in **one fixed length M** of the random tape. Changing r over a long interval will spread the frequencies while keeping this same test.

## 2. A common list for the count threshold

On the cyclic group of order $2^M$, write $A(z)=\mathbf1_{\{Q_M(z)<M/2\}}-\Pr(\operatorname{Bin}(M,1/2)<M/2)$. Its input is the state at the beginning of the fair tape. Decompose by the martingale of the conditional expectations given the successive departure parities. At step $j=0,\ldots,M-1$ the difference is
$$
                 D_j(z)=(-1)^{T^j z}\,g_j(Q_j(z)).
$$
Here $g_j(q)$ is half the probability that a binomial $(M-j-1,1/2)$ equals $\lceil M/2\rceil-1-q$, so $\sup|g_j|\ll (M-j)^{-1/2}$. The sum of the $D_j$ is A. The spectra are disjoint by antiperiodicity on the respective moduli $2^{j+1}$. In modulus $2^M$ every such frequency has valuation exactly $M-j-1$.

Fix a small $\delta>0$. Dropping $j<\delta M$ costs $O(\delta)$ in squared norm by summing $\sup|g_j|^2$. Dropping $j>(1-\delta)M$ costs $o_{\delta\downarrow0}(1)+o_{n\to\infty}(1)$ in squared norm. Indeed the conditional mean at that cut is the best mean-square predictor from the prefix. Predict by the sign of its centered count instead. The chance the remaining fluctuation exceeds $\delta^{1/4}\sqrt M$ is $O(\sqrt\delta)$ by variance, and the earlier count lies within that distance of zero with probability $O(\delta^{1/4}+M^{-1/2})$.

For each remaining j apply [List](LIST.md) with squared error $\epsilon$ after dividing by $\sup |g_j|$, skipping zeros. A real vector in $[-1,1]$ is an average of sign vectors, so the same projection bound follows by convexity with the common list there. Multiply back and sum over disjoint spectra. The total extra squared error is $O(\epsilon \log(2/\delta))$. We obtain a common list of size $\exp(O_\epsilon(\sqrt n))$ including the union over j, on which every frequency has at least $\delta M$ active digits in the sense $j+1\ge\delta M$. We have discarded the mean. Each retained cyclic character has form $e(kz/2^{j+1})$ with k odd.

## 3. Spread the same list over the subcubes

Write $u=y\bmod2^M$ and even give the predictor all higher digits of y. The frequencies of A on u after the affine substitution are multiplied by $3^r$ and translated in phase, with no change of squared weights. Set $L=\lfloor B/4\rfloor$, which is eventually smaller than $\delta M-2$. As m varies, r occupies an interval of length at most $B/2+2$, with at most two choices of m per r. By [Rows (1)](ROWS.md) on boundedly many consecutive intervals of length L, for any fixed $\xi>0$, uniformly in odd k and retained j,
$$
 \Pr_m\left\{\sum_{i=0}^{M-1}\sin^2(\pi 2^i3^rk/2^{j+1})<n^{1-\xi}\right\}=o(1).
$$
Indeed at least half the count of changes on the lowest L bits contributes to this sum, and $L^{1-\xi/2}/2>n^{1-\xi}$ eventually. The numerator weights in the cyclic expansion of A are common to all m. Summing the exceptional probabilities against those **squared** weights deletes the bad characters at mean-square cost $o(1)$ on the mixture. This is why we first replaced the varying threshold by the fixed M one.

Apply [Parity (2)–(3)](PARITY.md) in the M raw bits for each fixed m and outside word. With $\xi=\eta/3$ and a cap $q'=\lceil n^{1-2\eta/3}/d^2\rceil$, the sum of the bounds on all retained good frequencies is at most
$$
              \exp(O_\epsilon(\sqrt n)+q'\log 2-c n^{1-\xi}/d^2)=o(1).
$$
Truncation of the original expected budget costs $o(1)$ by Markov. The discarded parts enter only once by Cauchy–Schwarz against the whole bounded predictor. Take n large, then $\epsilon$ small at fixed $\delta$, then $\delta$ small. This gives vanishing correlation with A. Its uncentered mean before subtraction is $1/2+O(M^{-1/2})$ by symmetry and the binomial point bound. Equation (1) proves the prediction result. The circuit consequence follows by the randomized polynomial substitution of [Parity §5](PARITY.md), with one question. The argument is uniform over predictors chosen separately on every subcube.

In particular for each sufficiently large n **there exists a single fixed prefix** on which even the best degree-d question tree with the stated worst-case cap has vanishing advantage, choosing such prefixes as n grows. Otherwise picking a best tree for each m would contradict the mixture statement. This does not give a uniform algorithm for finding that prefix.
