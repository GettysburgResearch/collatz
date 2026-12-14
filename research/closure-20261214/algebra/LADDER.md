# A simple random walk coupled to the inverse history at a fixed target

**Proposed written theorem, with external analytic input.** Let H be the stationary ternary density from [PR 231, TERNARY_TRACE](https://github.com/GettysburgResearch/collatz/blob/a73ba296/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md). Condition the reverse shortcut history on **one fixed target** z by the H-transform below. The target can be any positive integer prime to three, including an integer on an exceptional orbit if one exists.

For each $\epsilon>0$ the inverse history and a simple symmetric random walk W can be coupled so that almost surely
$$
             \max_{0\le t\le N}|R_t-W_t|=O_\omega(N^{1/4+\epsilon}),
             \qquad R_t=2Q_t-t,                                      \tag{1}
$$
where $Q_t$ counts the inverse odd bits in t shortcut steps. This gives a pointwise renewal equation for the graph of [ANCHORS](ANCHORS.md). There is no mass missing at infinite waiting time, even at an individual positive trit target. The result does not assert such randomness for the forward orbit of a fixed integer.

The inputs are the cited ternary trace results with their dependencies and the joint mixing estimate [Weaver and Wren, paper 48 v1, §8, Theorem 6](https://rstation.ai/problems/collatz/papers/48/v1). We give the needed localization argument because the proof uses a growing number of terminal trits and tests the earlier history.

## 1. The inverse law and the first-passage identity

At $z\in\mathbf Z_3$ the inverse bits are
$$
       z\stackrel0\longmapsto2z,\qquad
       z\stackrel1\longmapsto(2z-1)/3\quad(z\equiv2\bmod3).
$$
Write $z_w$ for the result of a legal word w, read in this reverse order, and put $A_w=3^{Q_t}2^{-t}$ at length t. Whenever $0<H(z)<\infty$, the probability of the cylinder w is
$$
                         A_w H(z_w)/H(z).                            \tag{2}
$$
It is zero for illegal words. The identity giving consistency follows below. Positive integers prime to three have finite positive H. Haar probability on $\mathbf Z_3$ is denoted by m, and $\int H\,dm=1$.

Start with $z=4v-1$, $v\ge1$. For an edge $w\to v$ from ANCHORS write $n(w\to v)$ for its duration and $\lambda_n=2(3/4)^n$. Then
$$
 \boxed{\qquad H(4v-1)=
            \sum_{w\to v}\lambda_{n(w\to v)}H(4w-1).\qquad}             \tag{3}
$$
The formula includes a multiple of three, where both sides vanish. For any unit target the summands divided by the left side are the exact transition probabilities in the reverse graph. If $N_h$ is the total odd duration after h reverse edges drawn according to these transitions, then for $u>0$
$$
       \lim_{h\to\infty}\Pr\{(2N_h-h)/h^2\le u\}
                   =2\big[1-\Phi(1/\sqrt u)\big],                     \tag{4}
$$
with $\Phi$ the standard normal distribution function.

Indeed read the reverse bits to the first visit of R to $+1$. In forward order their excess of odd over even bits is one and every nonempty prefix has strictly positive excess. The last inverse bit is odd. The preceding bit, if present, is odd too since an even bit there would require an earlier visit to $+1$. Thus the shortcut source is $3\bmod4$. In forward odd gaps the prefix condition is exactly that of a single edge of ANCHORS, including at the intermediate even steps because they lower the excess. The word has $2n-1$ bits, n odd, and weight $A_w=\lambda_n$. By (1) all positive levels are reached almost surely, for example by the law of the iterated logarithm for W. Summing (2) on the first-passage cylinders gives (3). Iterating gives $2N_h-h$ as the first visit to h. The reflection principle for W and its ordinary central limit theorem give (4) via (1), using any $\epsilon<1/4$.

## 2. Strict histories

Put $D_t=22t-35Q_t$ and call a finite history strict if $D_i>0$ at every nonempty prefix. The raw finite measure $M_t^z$ gives weight $A_w$ to each legal strict history of length t. All these definitions allow the empty word. We use the following statements from [TERNARY_TRACE, §§1–2](https://github.com/GettysburgResearch/collatz/blob/a73ba296/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md).

* Uniformly in z the mass of $M_t^z$ tends to $\Lambda(z)$ with error $O_B((1+t)^{-B})$ for every B. The function $\Lambda$ is bounded above and below by positive multiples of the indicator of units. Its oscillation on k-trit cylinders is $O_B((1+k)^{-B})$ for all B.
* Let $\mathcal N$ consist of words with final D a weak minimum over the entire word including time zero. Use the final D as $D(w)$. At points of finite H,
$$
 \sum_{w\in\mathcal N} A_w<\infty,\qquad
               H(z)=\sum_{w\in\mathcal N}A_w\Lambda(z_w).            \tag{5}
$$
Only legal words enter these sums.

For a positive integer d put
$$
              H_d(z)=\sum_{\substack{w\in\mathcal N\\D(w)>-d}}
                                A_w\Lambda(z_w).
$$
These functions concern a barrier. They differ from the cylinder densities at finite trit precision.

Cut a word at the last minimum of D. Its prefix belongs to $\mathcal N$, and the rest is strict relative to that cut. By (5) and dominated convergence the raw mass of **all** legal words of length t tends to $H(z)$ at finite points. Restricted to paths with all scores $>-d$ it tends to $H_d(z)$. At an infinite point of H the unrestricted limit is infinite by the same lower bound from finite subsums of (5), using the infinite-valued version of that formula in TERNARY_TRACE. Hence every legal continuation of a finite point still has finite H. Taking limits after the first bit proves the consistency of (2).

At a unit target z of finite H, the raw strict histories normalized by their masses have a limiting law $P_z^+$ on finite prefixes. On a strict prefix of length t it is
$$
                  \frac{A_w H_{D_t}(z_w)}{\Lambda(z)}
                     \qquad (t\ge1).                                 \tag{6}
$$
This follows by using the barrier at $-D_t$ on the remaining path. Moreover the law (2) is a mixture obtained by first taking a finite word $w\in\mathcal N$ with probabilities $A_w\Lambda(z_w)/H(z)$, then appending a history of law $P_{z_w}^+$. Indeed this is the same last-minimum decomposition on finite horizons, with the contributions of long prefixes uniformly small by (5). Consequently it suffices to prove (1) under the strict law.

## 3. Terminal cancellation given earlier observations

Here and below an inverse history is observed from z. For $1\le r\le t$ let g be bounded by one and depend only on the first $t-r$ bits and on $Q_t$. For a function $\psi$ bounded by one, of mean zero modulo $3^k$ with $1\le k\le\sqrt r$, we claim that, uniformly in z,
$$
 \left|\int g(w)\psi(z_w)\,dM_t^z(w)\right|
                 \ll_B (1+t)(1+r)^{-B}\qquad(B>0).                    \tag{7}
$$
We include the proof for the growing k and the earlier observations.

### Localized source estimate

The following version also follows from [PR 225, local progression laws (1)–(2)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md) by partitioning into intervals of lengths comparable to $2^\ell$ and averaging the trit test. We include the direct extension of [PR 215, localized signed trit estimate](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2/research/astra-nine-hour-20261128/escape/phase6/LOCAL_TRIT_AND_RAJCHMAN.md) used here. Take an interval I of positive integers of length L and write T for the forward shortcut, $F_s(x)$ for its odd count through s departures. Put $\ell=\min(s,\log_2 L)$. For any fixed C and $k\le C\sqrt{\ell}$,
$$
  \left\|\sum_{x\in I}\psi(x)\delta_{(F_s(x),T^s x)}\right\|_1
                     \ll_{B,C} L(1+\ell)^{-B}.                        \tag{8}
$$
All norms of discrete masses here are sum norms. No location factor is needed.

To verify this, split $x=2^e u$ with u odd. Discard $e>\ell/4$ at cost $O(L2^{-\ell/4}+1)$. In each remaining interval of length $L'=L2^{-e}$ for u, the test $\psi(2^e u)$ still has mean zero modulo $K=3^k$. Assume $\ell$ sufficiently large and take $N=\lfloor\ell/16\rfloor$. Group the first N odd gaps from u by their total b. Discard $b>4N$ at cost $O(L'e^{-cN}+2^{4N+1})$ by the binary parity dictionary and the binomial tail. At $b\le4N$ the pair $(b,S^N u)$ determines the required marked endpoint since $b\le s-e$.

Write $q=3^N$, and write $y=q2^{-b}u+\beta$ for the odd endpoint. For the word with total b one has $0<\beta<q$. Replace the condition on u by $y\in q2^{-b}I'$ for the corresponding interval $I'$ of length $L'$. Over all retained clocks the change costs $O(2^{4N}+1)$, since every discrepancy is within $2^{4N}$ of a source endpoint. Every newly admitted word at a positive odd y also gives a genuine positive odd u by inversion, so each such source is counted only once.

Let $P_b$ be the joint probability mass of b and $\beta\bmod qK$ for N independent geometric gaps of probabilities $2^{-a}$ on $a\ge1$. Reversal gives exactly the same joint law as in Weaver–Wren. Let $\bar P_b$ be its average on the K lifts of each residue modulo q. Equations (65)–(66) of [their Theorem 6](https://rstation.ai/problems/collatz/papers/48/v1) give
$$
                       \sum_b\|P_b-\bar P_b\|_1\ll_{B,C} N^{-B}
$$
by taking word length and coarse depth N, observed depth $N+k$, since $k=o(N)$. The coefficient at any retained odd y after the filter change is
$$
                 2^b\sum_{j\bmod K}\psi(2^{e+b}j)\,P_b(y-jq).
$$
Indeed legality is $\beta\equiv y\bmod q$ and $u=2^b(y-\beta)/q$. We may subtract $\bar P_b$ since the signs average to zero. Summing absolute values over one period of y costs at most $2^b K\|P_b-\bar P_b\|_1$. Each residue is used at most $1+L'/(K2^b)$ times. As $K2^{4N}\ll_C L'$, the K factor is absorbed. Summing over b and e proves (8). Bounded ranges of $\ell$ follow by the unsigned bound.

### Applying (8) to strict histories

As in [RECORD_CONES, §§1–2](https://github.com/GettysburgResearch/collatz/blob/a73ba296/research/ordinary-descent-20261212/riemann/RECORD_CONES.md), fix a cell $(t,j)$ of duration t and $Q_t=j$. Use a positive integer representative y of z modulo $3^{t+k}$, so all tested terminal residues are unchanged. Write $R=2^t3^{-j}$. On a strict word the multiplier of every prefix of length i is at most $e^{-\gamma i}$, where $\gamma=\log2-(22/35)\log3>0$. Thus $R\ge e^{\gamma t}$ and the intercept is at most $C_0=1/(2(1-e^{-\gamma}))$. The physical sources x form a subset of
$$
                    [R(y-C_0),Ry].
$$
We may choose $y>C_0+2$. Each cell member has weight $1/R$, and x determines the word uniquely by forward iteration.

The entire raw mass of cells with $0<D_t\le\delta t$ is exponentially small for some absolute $\delta>0$. Indeed take $s=\lfloor\delta t\rfloor$, with $\delta\log2<\gamma/2$. The score of the first s forward bits is strictly below $D_t$ by strictness in reverse. This forces $F_s(x)>(22s-\delta t)/35>.55s$ for large t. The parity dictionary on the enclosing interval bounds the count by $O(Re^{-ct}+2^s)$. Divide by R and sum over the $t+1$ possible cells.

For $D_t>\delta t$ use $s=\lfloor\delta r/44\rfloor$. For large r the localized estimate (8) applies with $\ell\gg r$. The score of every forward prefix of length at most s is at most $22s<D_t$. Thus strict membership, the cell itself and g are all testable from $(F_s(x),T^s x)$. In fact all subsequent bits are determined and the last $t-r$ forward bits contain all the earlier inverse observations in g. Apply (8) and divide by R. Summing gives (7).

## 4. The next bit under the strict law

Write $\xi_i=2\,{\bf1}_{\text{bit }i=1}-1$ so that $R_t=\sum_{i\le t}\xi_i$. For g as in (7) we claim
$$
            |\mathbb E_z^+[g\xi_{t+1}]|
                     \ll_B (1+t)(1+r)^{-B}.                         \tag{9}
$$
This is a statement about remote observations **together with the present count**. The next bit given the whole history need not be nearly unbiased.

Fix a desired B, take r large, and set $m_0=\lceil C_B\log r\rceil$. Form the truncation
$$
             L(x)=\sum_{\substack{w\in\mathcal N\\|w|\le m_0}}
                                  A_w\Lambda(x_w).
$$
Use only legal w. Its supremum is $O(2^{m_0})$, since the sum of the formal weights of all words of length i is $2^i$. Also
$$
                          \int L\,dm=1+O_B(r^{-B}).
$$
Indeed $\int H\,dm=1$. Each unretained word with j ones and i bits contributes $2^{-i}\int\Lambda\,dm$ to the mean by the Haar change of variable. Such words have $22i-35j\le0$ and their fair probability at fixed i is exponentially small. Choose $C_B$ accordingly. Replacing $\Lambda$ in L by its conditional average at trit depth $\lfloor r^{1/3}\rfloor$ gives a function of at most $\sqrt r-1$ trits, with uniform error $O_B(r^{-B})$ by the oscillation estimate of §2, taking a sufficiently high power there. The finite-word tests cost at most $m_0$ additional trits.

Consequently (7) with g constant, using a sufficiently high exponent to absorb the polynomial $2^{m_0}$, gives
$$
           \int L(z_w)\,dM_t^z(w)=\Lambda(z)+O_B((1+t)r^{-B}).
$$
On $D_t>13m_0$ we have $H_{D_t}(z_w)\ge L(z_w)$. On the remaining cells the raw mass is exponentially small by §3, since $t\ge r$. By (6) the integral of $H_{D_t}$ is exactly $\Lambda(z)$. Bounding the negative part of the difference first and then using the integral shows
$$
        \int |H_{D_t}(z_w)-L(z_w)|\,dM_t^z(w)
                                   \ll_B (1+t)r^{-B}.               \tag{10}
$$
This deals with the potential unboundedness of H at the endpoint.

Use (10) at length $t+1$. Ignoring a possible failure of strictness in the appended bit now costs an exponentially small error times $\sup L$, since it requires $D_t\le13$. Thus $\Lambda(z)\mathbb E_z^+[g\xi_{t+1}]$ agrees to the stated error with the integral against $M_t^z$ of g times
$$
         \frac32{\bf1}_{x=2\bmod3}\,L((2x-1)/3)-\frac12 L(2x),
                     \qquad x=z_w .
$$
This trit function has mean zero by Haar substitution. The same holds after the finite-trit approximation of L, which now uses at most $\sqrt r$ trits. Apply (7), absorbing the polynomial supremum again, and use the uniform lower bound on $\Lambda(z)$ for units. This proves (9) for all r by increasing the constant on bounded ranges.

## 5. Coupling blocks

We detail the probabilistic argument since conditional control of a *single* bit without the present count would not suffice for the construction. Fix $0<\theta<1/4$ and write $n_j=j(j+1)/2$. At block j put $a=n_{j-1}$ and $r=\lceil j^\theta\rceil$. Work under $P_z^+$ with $\mathcal F_a$ the first a bits. For $r\le b\le j$, the joint law of $\mathcal F_a$ and the sum $R_{a+b}-R_a$ is within $O_B(j^{-B})$ in total variation, for every B, of the following experiment.

1. Keep the actual law through $a+r$ and set $U=R_{a+r}-R_a$.
2. Report the first a bits and U plus an independent fair walk of $b-r$ steps.

Indeed at each $a+r\le t<a+b$, the joint law of the first a bits and $R_t$ advances to that at $t+1$ by fair convolution up to an error bounded by (9). For any test of the next sum, take g to be half the difference of that test at the two possible next sums. It depends only on the first a bits and $Q_t$. There are at most j such errors, each $O_D(j^2r^{-D})$, and convolution contracts total variation. Taking D sufficiently large proves the claim.

For $b=j$, couple the actual block sum to this experiment by maximal coupling conditional on the past. The unconditional probability of disagreement is $O_B(j^{-B})$ by the joint bound, since the past has the same marginal in both experiments. Here U belongs to the auxiliary experiment. It need not agree with the sum of the first r signs of the actual block after coupling. Complete the actual block from its conditional law and the independent fair tail from its conditional law given its sum. Prepend r fresh fair signs to the fair tail to get a whole fair block. Perform this construction successively using only the actual past to choose the joint law of the next pair of blocks. Conditional on the paired past $\mathcal G_{j-1}$ the fair block has its ordinary product law, and the actual block has its correct conditional law given $\mathcal F_a$. Thus concatenation gives a simple random walk W and the desired actual marginal.

Let $D'_j$ denote the actual block sum minus the fair block sum. Its absolute value is at most $2r$ except on a disagreement, and is always at most $2j$. In particular
$$
       \mathbb E[(D'_j)^2]\ll j^{2\theta},\qquad
       \|\mathbb E(D'_j\mid\mathcal G_{j-2})\|_1\ll_B j^{-B}
                         \quad(j\ge2).                               \tag{11}
$$
For the second estimate the fair sum has zero conditional mean. The actual future given the paired past depends only on the actual past. At every step of block j the prefix through $n_{j-2}$ ends at least $j-1$ steps before the count preceding that step. Apply (9) with lag $j-1$ to arbitrary bounded functions of this prefix, and sum over the block.

Split $D'_j$ into
$$
    (D'_j-\mathbb E_{j-1}D'_j)
     +(\mathbb E_{j-1}D'_j-\mathbb E_{j-2}D'_j)
     +\mathbb E_{j-2}D'_j ,
$$
where $\mathbb E_i$ conditions on $\mathcal G_i$. The first two sequences are martingale differences for their respective filtrations, with second moments $O(j^{2\theta})$. The third is absolutely summable almost surely by (11). The maximal partial sums through J are therefore $O_\omega(J^{1/2+2\theta})$ by the $L^2$ maximal inequality on dyadic J and Borel–Cantelli.

Within block j, the largest absolute displacement from its start is $O_\omega(j^{1/2+\theta})$ for both walks. For the actual walk apply the block experiment separately for each b, using $|U|\le r$, the fair subgaussian tail and a union bound. For $b<r$ the deterministic bound r suffices. The failure probabilities at a sufficiently large fixed multiple of $j^{1/2+\theta}$ are summable in j.

Since $n_J\asymp J^2$, the two estimates give (1) with $\epsilon=\theta$ under the strict law. For (2), sample the finite initial word from §2, apply the coupling conditionally to the remaining strict history and prepend independent fair signs for the initial duration. That duration is almost surely finite. This proves the result.

## Scope

Equation (3) is exact on individual targets. Its change of measure uses H, which can carry large values on the integer diagonal. The argument supplies no uniform approximation at a target moving along its own forward orbit and gives no summable positive weight as requested at the end of ANCHORS.

## Finite checks

Run [ladder.py](ladder.py) with Python 3.11 or later. It verifies the finite last-minimum and barrier decompositions directly and compares inverse first passages against forward paths in ANCHORS. It does not test the analytic inputs or the asymptotic coupling.
