# From separated counts to linear average query complexity

**PROPOSED, with written inputs for review.** Use the shortcut $T(2x)=x$, $T(2x+1)=3x+2$, write $Q_t$ for the count of odd departures before time $t$, and $f_t(x)=(-1)^{T^t x}$. This proof is independent of [the spectral list argument](PATHS.md). It combines a count estimate from [the simultaneous flip argument](../landing/FLIPS.md) with the affine-pair estimates of PR 233. In particular these proposed inputs need review. No general-purpose time lower bound or theorem on eventual convergence follows.

**Result.** On a uniform positive $n$-bit start $X$, a predictor of the parity of $T^n X$ with any fixed advantage $\epsilon>0$ requires $\Omega_\epsilon(n)$ expected queries to individual bits, even quantumly. This many probes are required within
$$
                Y=\{i:0.80n\le i\le0.95n\}
$$
even when all bits outside $Y$ are free. Bit zero is the units digit. Reading the entire input gives the matching order. The central assertion is concentration of the Walsh degree in $Y$, proved below first on a full residue system so the last digits are fair.

## 1. Two dependencies for an affine pair

Take one fresh binary Haar input $z$ and two arms
$$
  x_l=3^{e_l} z + b_l,\qquad l=1,2,
$$
with nonnegative integer exponents and arbitrary integer intercepts. All statements through a finite time require only a finite uniform residue system. The gap is
$$
     D_u=e_2+Q_u(x_2)-e_1-Q_u(x_1).
$$
It is a martingale with increments bounded by one, since either arm's next bit is fair conditionally on the shared prefix. After any fixed prefix the remaining states have the same form on a fresh input with exponents updated to $e_l+Q_u(x_l)$.

We use two statements pinned at [PR 233, 52975dae3138620482529508193c898321e9c367](https://github.com/GettysburgResearch/collatz/tree/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward).

1. [RATES (3)][R] for two arms implies the following. If $h<|D_0|\le h^C$ for fixed $C$, then uniformly in the intercepts and every interval $J$,
$$
     \Pr(D_h\in J)\ll_C |J|/\sqrt h+h^{-\gamma},                 \tag{1}
$$
for some $\gamma>0$. Here $|J|$ is real length. No equality can occur by $h$ because increments are bounded by one. Thus the coupled process uses the true arms throughout. The terminal Gaussian difference has variance $h/2$. Enlarge $J$ by $2h^{1/2-\gamma}$ at each endpoint and add the failure probability to obtain (1).
2. For
$$
   A_L(d)=\sup_{b\in\mathbb Z}
        |\mathbb E_z f_L(z) f_L(3^d z+b)|
$$
use modular inverses for $d<0$. By [WIENER (12)][W] this is periodic in $d$ with a period $P\le 2^{L+1}$ and average over a full period $\ll\rho^{2L}$ for some absolute $0<\rho<1$. Indeed dropping the count labels is allowed by the triangle inequality. For arbitrary initial slopes, change variables to the first arm modulo $2^{L+1}$ to see that $A_L(D_0)$ controls the pair. A scalar synchronization input to WIENER is also given in [PAIR](../logspace_audit/PAIR.md).

A direct application of (1) at a single date has a power error that may swamp the saving from WIENER. The following iteration removes that issue.

## 2. A point probability on a deterministic date

**Claim.** Let $m=\lfloor n^{1/3}\rfloor$ and $L=\lfloor(\log_2 n)/8\rfloor$. Uniformly for $2m<|D_0|\le2n$ and all intercepts,
$$
            \max_d\Pr(D_{m-L}=d)\ll_\tau n^{-1/6+\tau}             \tag{2}
$$
for each fixed $\tau>0$. Only the regime of large $n$ matters.

Put $r_0=m-L$ and $R=\lceil(\log n)^B\rceil$ for a fixed large $B$. Take $r_{j+1}=\lfloor r_j/R\rfloor$ until the last retained value $r_J\ge n^a$, for fixed small $0<a<1/3$. Then $r_J<(n^a+1)R$ and $J\le \log n/(B\log\log n)$. For a proposed terminal value $d$ consider the constraints
$$
       |D_{r_0-r_j}-d|\le \sqrt{r_j}\log n,\qquad 1\le j\le J .
$$
If the value $d$ occurs but any constraint fails, the absolute increment over that deterministic suffix is larger than $\sqrt{r_j}\log n$. By Azuma and the union bound this costs $O(J e^{-\log^2 n/2})$.

For each next constraint condition on the prefix through $r_0-r_{j-1}$. The next block length $h=r_{j-1}-r_j$ is at least $n^a$. The current absolute gap lies between $m$ and $3n$ and is strictly greater than $h$, even for the worst history. Thus (1) applies with a fixed $C$ depending only on $a$. The conditional probability of satisfying this constraint is at most
$$
       C_a\left(\log n\sqrt{r_j/r_{j-1}}+n^{-a\gamma}\right)
                   \le C'_a\log n\sqrt{r_j/r_{j-1}}.
$$
We used $r_j/r_{j-1}\ge 1/(2R)$ at retained steps. Iteration gives at most
$$
        (C'_a\log n)^J\sqrt{r_J/r_0}
                   \le n^{-1/6+a/2+1/B+o(1)}.
$$
Taking $a$ small and $B$ large proves (2). The proof does not condition the gap distribution on a future no-collision event.

## 3. Vanishing correlation on a short final tape

For the same inputs as in (2), the terminal signs satisfy
$$
          |\mathbb E_z f_m(x_1)f_m(x_2)|\ll n^{-c_0}               \tag{3}
$$
for some absolute $c_0>0$. Condition at $m-L$. The absolute conditional expectation is at most $A_L(D_{m-L})$. Except at probability $O(e^{-\log^2 n/2})$ the gap is in an interval of length $O(\sqrt m\log n)$ by Azuma. The sum of $A_L$ on that interval is $O((\sqrt m\log n+P)\rho^{2L})$ by periodicity and nonnegativity. Multiply by the point probability (2). Since $P\ll n^{1/8}$ and $\rho^{2L}$ saves an absolute power, taking $\tau$ small enough proves (3). The estimate is uniform over offsets and thus applies even if both offsets were generated by a long correlated history.

## 4. The earlier separation that is needed

Take $x$ uniform modulo $2^{n+1}$, $i<j$ in $Y$, and $x'=x\mathbin{\mathrm{xor}}(2^i+2^j)$. Let $k=n-\lfloor\sqrt n\rfloor$. The precise count input is
$$
 \lim_{b\downarrow0}\ \limsup_{n\to\infty}\frac{1}{n^2}
  \sum_{\substack{i<j\text{ in }Y\\j-i\ge\eta n}}
  \Pr\big(|Q_k(x')-Q_k(x)|\le b\sqrt n\big)=0                   \tag{4}
$$
for each fixed $0<\eta<1/20$. See [the flip proof, §8](../landing/FLIPS.md). This is the only input here concerning simultaneous physical flips. Count separation at this deterministic date is essential. A time-averaged statement about separation cannot be substituted directly.

The bits $i,j$ have already been exposed at $k$ for large $n$. The states after $k$ are affine in the same fresh binary input with slopes $3^{Q_k}$, since all later bits are unchanged. For fixed $b>0$, on prefixes with absolute gap above $b\sqrt n$ the gap at $n-m$ still exceeds $2m$ in absolute value except with probability $O(\exp(-c b^2\sqrt n))$ by Azuma. Its upper bound is at most $2n$. Apply (3) conditionally at $n-m$, then use (4). The omitted pairs with separation below $\eta n$ number $O(\eta n^2+n)$. Sending $\eta$ to zero gives
$$
          \sum_{i<j\text{ in }Y}|\mathbb E_x f_n(x)f_n(x')|=o(n^2).
                                                                    \tag{5}
$$
This step is the reason for reserving a short, but growing, final tape after the count theorem.

## 5. Walsh weights and the actual launch distribution

On the full $n+1$ digit cube, sample a subset $S$ with probabilities $|\widetilde f_n(S)|^2$ given by normalized Walsh coefficients. A simultaneous flip of $i,j$ multiplies a character by $(-1)^{1_{i\in S}+1_{j\in S}}$. Thus
$$
  \mathbb E_S\left(1-2|S\cap Y|/|Y|\right)^2
    =\frac{1}{|Y|}+\frac{2}{|Y|^2}
            \sum_{i<j\text{ in }Y}\mathbb E_x f_n(x)f_n(x')=o(1).      \tag{6}
$$
This conclusion needs only two simultaneous flips, with no hypothesis of independent Walsh coordinates. For every fixed $\xi>0$ the squared Walsh mass outside $|S\cap Y|/|Y|\in[1/2-\xi,1/2+\xi]$ tends to zero.

The desired distribution fixes bits $n,n-1$ to $0,1$. For any real polynomial $P$ of degree at most $(1/2-\xi)|Y|$ in $Y$ and arbitrary dependence on all other bits, with squared norm at most one on this slice, extend it by zero off the slice. This preserves the degree in $Y$ and gives full-cube norm at most $1/2$. Multiplying the full-cube correlation by four and applying Cauchy–Schwarz to (6) shows that the slice correlation tends to zero uniformly over such $P$. The same argument bounds high-degree tails and works for any fixed positive-probability restriction outside $Y$.

The [query polynomial argument](../space/IP.md#5-polynomial-degree-and-arbitrary-probes) gives degree at most $2q$ in $Y$ for a quantum algorithm with at most $q$ queries there. It holds for each fixed outside input, so unlimited free outside access is allowed. For a variable number of queries of mean $Q$ at advantage $\epsilon$, truncate at $\lceil 2Q/\epsilon\rceil$ queries in $Y$ and toss a fair coin on truncation. Markov's inequality loses at most $\epsilon/2$ in success. Equation (6) and the slice argument therefore force $Q=\Omega_\epsilon(n)$. Classical adaptive and randomized queries are included.

In particular the total influence on $Y$ alone for the slice is $(1/2+o(1))|Y|$, since (6) transfers both tails to the slice. The total influence of any sign predictor at fixed positive correlation is $\Omega(n)$ by projecting onto degrees at least $|Y|/4$ in this segment. The bounded-depth influence inequality cited in [CARRIES §3](../programs/CARRIES.md) then requires size $\exp(\Omega_d(n^{1/(d-1)}))$ at each fixed depth $d\ge2$ for unbounded fan-in AND/OR circuits with negations. With no rate in (4), the vanishing-correlation conclusion here is qualitative.

[R]: https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/RATES.md
[W]: https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/WIENER.md
