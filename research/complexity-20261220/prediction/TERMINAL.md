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

## 6. Uniformity in an initial affine slope and in fixed low digits

The same proof gives a stronger slice claim. Fix any $C>0$ and $0<\alpha<\beta<1$. On a full $h+1$ digit word $z$, take
$$
              g(z)=f_h(3^A z+b),\quad
              Y_h=\{i:\alpha h\le i\le\beta h\}
$$
with $0\le A\le Ch$ integral and arbitrary integer $b$. Write $\mu=1-(\log_2 3)/2$. Assume
$$
              \alpha + (\log_2 3) A/h\ge \mu+\theta
                                                                    \tag{7}
$$
for a fixed $\theta>0$. Then (6) holds with $g,Y_h$ in place of $f_n,Y$, uniformly in the indicated parameters. In particular $\alpha=0.80$, $\beta=0.95$ always works. Here is the required extension of the count input, using [FLIPS §§5,8](../landing/FLIPS.md) with its original dependencies.

Toggling two digits gives one of four additive displacements $3^A(\pm 2^i\pm 2^j)$ for the initial physical input $x=3^A z+b$. The latter is Haar. To bound a small-gap probability, drop the conditions on the two original digits and sum the four unrestricted displacement bounds. Fix their separation $j-i\ge\eta h$ and their signs. Exchanging arms if needed, write the displacement as $3^A2^i B_0$ with $B_0>0$ and $d=\lfloor\log_2 B_0\rfloor=j-i+O(1)$. The gap for the unrestricted pair is the difference of its two ordinary departure counts, as the initial exponent $A$ is common.

Restart at $s=\lfloor(1+\beta)h/2\rfloor$ and work to $k=h-\lfloor\sqrt h\rfloor$. At a tie of ordinary grade $K$ at time $u\in[s,k]$ the main term of the integer displacement is
$$
                       3^{K+A} B_0 2^{-p},\qquad p=u-i ,
$$
with the same additive error bound of $O(h^{10})$ on good prefixes as in FLIPS (7). Each marginal grade has the original binomial law. Under $|K-u/2|\le h^{2/3}$ we have
$$
 p-d\ge(1-\beta)h/2-O(1),\qquad
 (\log_2 3)(K+A)-p+d\ge\theta h-O(h^{2/3}+1).
$$
For the second inequality use $u\le h$ and (7). These positive margins are precisely those used to sample the changed bits on the board of $B_0/2^d$.

Use the rectangles of FLIPS §5 with scale $H=\lfloor\theta_0 h\rfloor$, for a sufficiently small fixed $\theta_0$, replacing the row $K$ by $K+A$ and taking $\lceil100(C+1)h\rceil$ rows. The corresponding three checks are as follows.

* Under a large tile the rounded approximation uses terms $3^{K'}$ and $3^{K'}2^{j-i}$, with the original signs, and $2^{p'}v$ for a nonzero integer $v$, where $K'=K+A+O(H)$, $p'=p+O(H)$. Their heights remain at most $2^{O_C(h)}$. The separated two-orders remain $0,j-i,\ge p'$ with linear gaps. The Subspace Theorem argument excluding this approximation in FLIPS §5 is unchanged.
* The vertical centers at fixed $u$ are $K+A-(p-d)/2$. They translate by the same $A$ for **all** varying $i$. The original binomial point-mass sum over locations is therefore unchanged, as are the uniform bad-band bounds before imposing a tie. This uses that a given affine coefficient is fixed for the whole experiment.
* A selected changed bit on row $K'$ now gives the fresh odd count $q=K'-(K+A)$, so both the centered rectangle estimate and the small relative error upon replacing the main term by the actual integer displacement hold as in FLIPS §5. The drift and conditional normal-limit argument of §8 there gives (4) with $h$ in place of $n$. Both time margins stay proportional to $h$, and the bounds are uniform for fixed $C,\alpha,\beta,\theta,\eta$.

After the exposed prefix the slopes in the two states have the same initial exponent $A$ plus their respective counts. Their difference is bounded by $h$ and §3 applies exactly as before. This proves the asserted affine form, with the top-bit restriction again handled outside $Y_h$.

For a fixed low word $x$ of $p$ bits of an ordinary $n$-bit launch, take $h=n-p$, $A=Q_p(x)$ and $b=T^p x$. If $h\ge c n$ for a fixed $c>0$, the hypotheses hold for the displayed band $(0.80,0.95)$ with constants depending only on $c$. Thus the linear lower bound holds for **each fixed low word** and uniform remaining high digits. This does not assert uniformity when $h/n\to0$, where $A/h$ can diverge. The separate spectral estimate in [Applications](APPLICATIONS.md) has no such restriction.

## 7. Erasures in the active band

With $Y$ as in §5 or an affine band as in §6, let $m_Y=|Y|$ and let the erasure probability be $p_Y$. The squared norm of the optimal conditional sign mean, averaged over the independent erasure pattern, equals $\mathbb E_S (1-p_Y)^{|S\cap Y|}$ by Walsh projection. The same quantity is the sign correlation with the launch obtained by resampling each erased digit independently. These identities hold on the true leading-digit slice. Thus
$$
 \lim \mathbb E_S (1-p_Y)^{|S\cap Y|}=e^{-t/2}
 \qquad\text{if }m_Yp_Y\to t\in[0,\infty],
$$
with value zero also for $m_Y p_Y\to\infty$, by the concentration (6). In particular erasing an unbounded expected number of digits in this band destroys every fixed predictive advantage, even when all other digits and the erasure pattern are disclosed. At a fixed number $r$ of uniformly chosen erasures without replacement, the corresponding limit is $2^{-r}$ by the hypergeometric avoidance probability. These are statements about squared conditional means. They do not identify the exact optimal success probability at a bounded positive erasure intensity.
