# A simple random walk coupled to the inverse history at a fixed target

**Proposed written theorem, with external analytic input.** Let H be the stationary ternary density from [PR 231, TERNARY_TRACE](https://github.com/GettysburgResearch/collatz/blob/a73ba296/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md). Condition the reverse shortcut history on **one fixed target** z by the H-transform below. The target can be any positive integer prime to three, including an integer on an exceptional orbit if one exists.

The inverse history and a simple symmetric random walk W can be coupled so that almost surely, for every $\epsilon>0$,
$$
             \max_{0\le t\le N}|R_t-W_t|=O_\omega(N^{\epsilon}),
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

Indeed read the reverse bits to the first visit of R to $+1$. In forward order their excess of odd over even bits is one and every nonempty prefix has strictly positive excess. The last inverse bit is odd. The preceding bit, if present, is odd too since an even bit there would require an earlier visit to $+1$. Thus the shortcut source is $3\bmod4$. In forward odd gaps the prefix condition is exactly that of a single edge of ANCHORS, including at the intermediate even steps because they lower the excess. The word has $2n-1$ bits, n odd, and weight $A_w=\lambda_n$. By (1) all positive levels are reached almost surely, for example by the law of the iterated logarithm for W. Summing (2) on the first-passage cylinders gives (3). Iterating gives $2N_h-h$ as the first visit to h. The reflection principle for W and its ordinary central limit theorem give (4) via (1), using any $\epsilon<1/2$.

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

## 5. Coupling by replacing a short terminal block

The coupling argument here was developed jointly with the [forward coupling in this pass](../trits/STOP.md). It relies on the **present count** in (9). A bound for the distant past alone would not justify keeping the current total in the replacement.

Take integers $1\le r_t\le t$ for $t\ge1$, with $t-r_t$ nondecreasing to infinity and $r_t=t^{o(1)}$, so that the error in (9) at $r=r_t$ decays faster than every power of t. These choices can be uniform in z. For example, on $T_j\le t<T_{j+1}$ use $r_t=\lceil t^{1/j}\rceil$, starting with $j=2$ after a bounded initial range. Take the successive $T_j$ large enough that (9) with $B=j(j+2)$ bounds the error there by $t^{-j}$. Dropping the exponent at a threshold preserves the required monotonicity of $t-r_t$.

Define law $L_t$ on infinite sign sequences by sampling the first t signs with their actual strict law $P_z^+$, and all subsequent signs independently and fairly. In particular $L_0$ is entirely fair. Couple $L_t$ to $L_{t+1}$ as follows.

* The joint marginal of the prefix through $t-r_t$, the total through t, and sign $t+1$ differs between the two laws in total variation by at most the error from (9). Indeed the first two coordinates have the same marginal. Conditional on them the final sign is fair under $L_t$, and (9) bounds the mean absolute conditional bias under $L_{t+1}$ by testing its sign.
* Couple these observations maximally, then sample the remaining parts through date $t+1$ according to their respective conditional laws. Use identical fair signs after $t+1$ even in case of disagreement. For the initial link from $L_0$ to $L_1$ one may resample the first sign without any estimate.

Join the successive couplings as a Markov chain of sequences, starting at $L_0$. On a successful link t the prefix through $t-r_t$ is unchanged. Also every total at dates $n\ge t$ is unchanged, because the total through t and all later signs agree. Only finitely many links fail almost surely, by Borel–Cantelli. Hence each prefix eventually stabilizes and the limiting sequence has law $P_z^+$ since all its finite marginals agree. Use the initial sequence to define W.

For a fixed date n, successful links through $t<n$ preserve its total. Each failed link in this part changes it by at most $2(t+1)$. For $t\ge n$ a successful link preserves all signs through $n-r_n$ by monotonicity. If every link from n onward succeeds, the total can therefore change by at most $2r_n$ over **all** those links combined. In general one may instead begin this last comparison after the final failure. Writing M for the last failed link, including the initial one, we have simultaneously for all n
$$
             |R_n-W_n|\le 2r_n+O((1+M)^2).
$$
For $n\le M$ use the trivial $2n$ bound. The tail of M decays faster than every power, uniformly in the unit target of the strict law. This proves (1) for all positive exponents simultaneously under that law. For (2) sample the finite initial word of §2, apply the coupling conditionally to its strict continuation, and prepend independent fair signs for that finite duration. This proves (1).

### A uniform consequence for strict histories

For any $\eta,B>0$, uniformly in the starting unit of the strict law,
$$
      \Pr\!\left\{\max_{t\le n}|R_t-W_t|>n^\eta\right\}
                         \ll_{\eta,B} n^{-B}.                         \tag{11}
$$
This follows from the displayed bound using $r_t=t^{o(1)}$ and the tail of M. In particular, for fixed $0<\eta<1/2$, uniformly at integer heights $n^\eta\le h=o(\sqrt n)$, the probability under $P_z^+$ of failing to reach h by time n is asymptotic to $\sqrt{2/\pi}\,h/\sqrt n$. Apply (11) with exponent $\eta/2$ and compare to a fair walk at heights $h\pm\lceil n^{\eta/2}\rceil$. The reflection principle reduces those probabilities to a central window for a fair sum, where the binomial formula and Stirling give the asymptotic. In (2) the finite initial word need not have a uniform tail, so (11) is only asserted here for the strict law.

## Scope

Equation (3) is exact on individual targets. Its change of measure uses H, which can carry large values on the integer diagonal. The argument supplies no uniform approximation at a target moving along its own forward orbit and gives no summable positive weight as requested at the end of ANCHORS.

## Finite checks

Run [ladder.py](ladder.py) with Python 3.11 or later. It verifies the finite last-minimum and barrier decompositions directly and compares inverse first passages against forward paths in ANCHORS. It does not test the analytic inputs or the asymptotic coupling.
