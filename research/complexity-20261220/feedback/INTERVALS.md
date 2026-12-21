# A polynomial probe bound for a typical Collatz input

**Proposed proof, 20 December 2026.** For uniform positive $N$-bit $X$ consider predicting the parity of $T^N(X)$, with the shortcut convention. The proof uses no unverified Collatz draft, switch compiler, entropy hypothesis or Diophantine approximation result.

* A predictor with success probability $1/2+\epsilon$, for any fixed $\epsilon>0$, must make $\Omega_\epsilon(N^{3/20})$ expected bit queries. This includes quantum queries. Both the input and any internal measurement or randomness enter the expectation.
* The absolute correlation of the correct sign with any nonuniform AC⁰ predictor is $O(N^{-3/40}\operatorname{polylog} N)$. Here AC⁰ means fixed depth, polynomial size, unbounded fan-in AND and OR with negations. The bound concerns average prediction even if every low bit is available to select the predictor of the high part as specified below.

The step here is an improved power in [the reciprocal transition estimate](POWER.md). We include a [rational and integer check](check_intervals.py) of the constants and small cases. The [carry inequality](../programs/CARRIES.md) removes a logarithmic loss in the probe conclusion.

## 1. Charge intervals from the beginning

Keep the notation, signed expansions and gap splitting of [POWER, sections 1–2](POWER.md). Let $\gamma=3/10$, $b=1/\gamma=10/3$, $\lambda=\log_2 3$. For every nonzero signed integer $u$ we prove
$$
        \sum_{q=0}^{H-1}s_\infty(3^q u)^{-1}\le C H^{1-\gamma}.       \tag{1}
$$
Here $s_\infty$ counts binary transitions starting against a zero below bit zero, with eventual sign extension. Divide out the power of two from $u$ so that it is odd. Use strong induction in $H$. For a base case up to an absolute threshold use $s_\infty\ge1$, enlarging $C$.

Skip the first 1,000 dates for a cost at most 1,000. Start an interval at the first unprocessed $q\ge1000$. The transition support starts at zero and its span is at least $\lambda q$ by the absolute size of $3^q u$. Cap the gaps between successive support points at $\lceil1.58 q\rceil$, and sort them as $g_1\ge g_2\ge\dots$. Their sum is at least $1.58 q$. There is an $i$ such that, with $J=i+1$ and $T=\lceil g_i/2\rceil$,
$$
                       J^b T\ge (.79/.15)q .                         \tag{2}
$$
Otherwise sum $g_i\le 2T$ and use $\sum_{j\ge2}j^{-10/3}<.15$. For the last bound sum through 10 and add $\int_{10}^\infty x^{-10/3}\,dx$.

Cut at these $i$ gaps to form $J$ groups. Their transition counts add exactly at dates $q+t$ for $0\le t<T$. In the proof in POWER, a group ending at $B$ now has largest index at most $B+\lfloor\lambda t+1\rfloor$. For $1\le t<T$ this is strictly below $B+g_i$ since $2t+1\le g_i$ and $\lambda<2$. At $t=0$ the groups are unchanged. The original signs at the group boundaries are preserved. All these arguments apply to signed integers, including a group with a single transition.

If $q+T\le H$, Cauchy–Schwarz on the reciprocal of the sum of the $J$ counts and induction on each group bound this interval's contribution by
$$
              C T^{1-\gamma}/J\le C T(.15/.79)^\gamma q^{-\gamma}.
$$
Since $T\le .79q+1$, Jensen's inequality gives
$$
           \int_q^{q+T} x^{-\gamma}\,dx\ge T(1.4q)^{-\gamma}.
$$
Charge the interval to this integral at rate $C(1.4\cdot .15/.79)^\gamma$. Advance by $T$ and start again.

If the last interval would overshoot $H$, let $R=H-q$ be its remaining length. Induction on the same $J\ge2$ groups costs at most $C R^{1-\gamma}/2$. Put $R=0$ if there is no such interval. This treats the final incomplete interval only once.

Set $A=(1.4\cdot .15/.79)^\gamma/(1-\gamma)$. The total cost is bounded by
$$
  1000+C\left(A(H-R)^{1-\gamma}+\tfrac12 R^{1-\gamma}\right)
 \le 1000+C(A^b+2^{-b})^{1/b}H^{1-\gamma}.
$$
The last step is Hölder. The constant in parentheses before taking the power $1/b$ satisfies
$$
       A^b+2^{-b}=\frac{1.4\cdot .15}{.79}\,(10/7)^{10/3}
                       +2^{-10/3}<.973 .
$$
This strict contraction absorbs the initial 1,000 for large $H$, proving (1) by a fixed base threshold and a sufficiently large absolute $C$.

## 2. Fixed width and the binomial mixture

The truncation argument of [POWER §4](POWER.md#4-keeping-only-the-low-bits) now gives
$$
       \frac1H\sum_{q<H}s_d(3^q v)^{-1}\ll H^{-3/10}
$$
for all $d\ge H$ and all odd $v\bmod 2^d$. In that argument the only scalar condition is $\sum_{i\ge1}(2i)^{-1/\gamma}<1$, true also here. One keeps the shorter intervals of length $\lceil g_i/8\rceil$ in the truncation step. No improvement there is needed.

Put $p=\lfloor N/2\rfloor$, $d=N-p+1$, $H=\lfloor\sqrt p\rfloor$ and let $Q$ have the binomial $(p,1/2)$ law. The binomial weighting argument of [POWER §5](POWER.md#5-consequence-for-ordinary-bit-length-parity) yields
$$
                 \sup_{v\ {\rm odd}}\mathbb E[1/s_d(3^Qv)]
                         \ll H^{-3/10}\ll N^{-3/20}.                \tag{3}
$$
Indeed the sum of the maxima of the binomial probabilities over consecutive intervals of length $H$ is bounded by $1/H$ plus twice the maximum point probability, by unimodality.

## 3. Prediction

For the residual sign $A_x$ on the cyclic group after fixing the low $p$ bits $x$, the squared Fourier weights are those of a common function permuted by multiplication of frequencies by $3^{Q(x)}$ as in [CORRELATION §2](../programs/CORRELATION.md#2-small-fourier-mass-of-the-true-residual-on-sparse-frequencies). The frequencies are odd and $Q(x)$ is binomial for uniform $x$. Thus (3) bounds the average inverse-transition-weighted Fourier mass by $O(N^{-3/20})$.

For any bounded real digit polynomial $P$ of degree $D$, $|P|\le1$ on the cube, mask to the true leading-bit interval as in [Uniform probes](../space/UNIFORM_PROBES.md). This costs at most two additional degrees in the high word. The sum of squared flip differences is at most $4(D+2)$ by Walsh Parseval. The [carry inequality](../programs/CARRIES.md) and cyclic Parseval then bound its transition-weighted mass by $O(D+2)$. The same reasoning gives $\operatorname{polylog}N$ for each high-bit AC⁰ predictor by the total influence bound cited in [CORRELATION](../programs/CORRELATION.md). This cost depends only on the high-bit functions, so all $p$ low bits may select them by an arbitrary rule, with common size and depth limits.

Weighted Cauchy–Schwarz, including the factor four for the masked leading-bit interval, gives
$$
          |\mathbb E_X P(X)(-1)^{T^N(X)}|\ll \sqrt{D+2}\ N^{-3/40}.
$$
The AC⁰ statement follows with the corresponding polylogarithmic factor. For bounded-query algorithms the expected sign is bounded by one and has degree at most twice the query cap. For expected cost, truncate at $\lceil 2\mathbb E[\text{queries}]/\epsilon\rceil$ and return an independent fair answer on truncation, losing at most $\epsilon/2$ in success. The displayed inequality forces the cap, hence the expected number of queries for fixed $\epsilon$, to be $\Omega_\epsilon(N^{3/20})$.

This is a bound on access to bits. It allows unlimited computation between queries. It leaves standard polynomial time and parallel arithmetic models open.
