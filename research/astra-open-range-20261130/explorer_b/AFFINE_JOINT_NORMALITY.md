# Independent paired parity words on a fixed multiplication line

**SOURCE-QUALIFIED written theorem, pending independent review.** Let
$T(x)=(3^b x+b)/2, b=x\bmod2$, on the binary integers. Let $P>1$ be a fixed odd integer prime to three, $d\in\mathbb Z$, and sample $x$ from normalized binary Haar measure. With probability one the *single pair* of true trajectories of $x,Px+d$ satisfies, for every pair of length-$k$ binary words $w,v$,
$$
 \lim_{N\to\infty}\frac1N\#\{0\le t<N:
       b_{[t,t+k)}(x)=w,\ b_{[t,t+k)}(Px+d)=v\}=4^{-k}.                \tag{1}
$$
Thus the mismatch frequency is $1/2$. The pair of centered odd-count processes has the functional central limit law of two independent standard Brownian motions after normalization by $\sqrt N/2$. These conclusions are compatible with the infinite recurrent visits of the affine relation to individual exact grade-balanced sections in PR224: such visits have zero asymptotic time frequency.

**Prior work.** The native-grade independent Brownian conclusion in this note was already proved for a stronger finite-family and moving-offset setting in [Independent Collatz path fluctuations, commit 13b0348](https://github.com/GettysburgResearch/collatz/blob/13b034867fc3cc94e84653c3b2fc2dae79bb7dcc/research/astra-critical-rigidity-20261128/literature/INDEPENDENT_MULTIPLIER_PATHS.md). That proof also establishes convergence in probability of the empirical joint level–offset law to product Haar. Conditional on the level, a uniform offset independent of the fresh lower input makes the ordered pair of state residues uniform. Bounded martingale differences on the disjoint length-$k$ blocks of each date class modulo $k$ therefore give the in-probability synchronized word law from that predecessor. The substantive distinctions here are the fixed-Haar-base almost-sure assertion and the quantitative extension used in the [actual minimum-clock proof](TRUE_PREMINIMUM_PAIR_WORDS.md). The finite-family Brownian and native in-probability statements carry prior credit.

The prior fixed-multiplier state and its symmetric embedded walk are in PR224 at $897d387afab16df2479220f5c77ec4cd2d6c1cd8$, [RECURRENT_PRODUCT_SECTIONS.md, §§1–3](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_b/RECURRENT_PRODUCT_SECTIONS.md). The proof below adds physical-time slope-residue bounds, Fourier control of every empirical limit, and maximal entropy. The only Diophantine estimate needed is a polylogarithmic upper bound for the valuation of a nonzero rational power difference. No RH or Collatz passage theorem enters (1).

## The fresh high part and the embedded clock

The natural filtration at date $t$ records $x\bmod2^t$. On every such cell write $x=r+2^t z$, with $z$ fresh Haar. If $A_t,B_t$ are the numbers of odd departures of the two arms before this date, their current states have the form
$$
                 u=u_0+3^{A_t}z,\qquad v=v_0+P3^{B_t}z.
$$
This follows by applying each parity branch to two representatives of the same initial cell, also on the second affine input. In particular $u$ itself is fresh Haar given the cell, and $v=a_t u+h_t$ with binary-integral intercept and slope $a_t=P3^{D_t}$, $D_t=B_t-A_t$. Negative powers of three are interpreted in the binary units. The next two bits are separately fair and their agreement is already determined before the new bit is seen. On a mismatch the two possible orientations therefore have conditional probabilities $1/2,1/2$.

Delete holding steps from $D_t$. At the start of the $i$-th holding period its level $S_i$ is an ordinary simple symmetric random walk started at zero. Write $W_i\ge1$ for the time through and including its next jump. More precisely the period starts just after the preceding jump, with date zero for the first period. Given the past there,
$$
      \Pr(W_i>u\mid\text{past})\le \min(1,2^{V(S_i)-u}),\quad
                 V(s)=v_2(P3^s-1).                                     \tag{2}
$$
Indeed no jump for $u$ steps means identical $u$-bit parity words, equivalently identical current states modulo $2^u$. The equivalence follows by the parity-word/residue bijection: the two lifts of each prefix have opposite next bits, since the current-state high slope is odd. Apply this to the fresh affine line. Its slope difference is nonzero for every integer level. Thus every holding time is finite a.s., the impending jump direction has a fresh fair sign, and the infinite embedded walk is defined. The conditional first and second moments of $W_i$ are at most $V(S_i)+2$ and $C(1+V(S_i))^2$, respectively.

For this fixed $P$,
$$
                         V(s)\ll_P (1+\log(2+|s|))^2.                 \tag{3}
$$
At negative $s$ use $v_2(P-3^{|s|})$; at positive $s$ use the same two-logarithm result with $P^{-1},3$, the binary norms of the cleared units being one. The two bases are multiplicatively independent since $P>1$ is prime to 3. If a version uses bases above one, use Yu's rational-unit multiplicative form, with signed exponents, directly. Modern bounds even give the first log power. The square suffices for every estimate here. This is an external conventional number-theoretic input. [Bugeaud and Laurent, *Minoration effective de la distance p-adique entre puissances de nombres algébriques*, J. Number Theory 61 (1996), 311–342](https://doi.org/10.1006/jnth.1996.0152) · [Bugeaud, *Linear forms in two m-adic logarithms and applications to Diophantine problems*](https://doi.org/10.1023/A:1015825809661) · [Kwok Chi Chim, *Lower bounds for linear forms in two p-adic logarithms*, Theorem 2.1](https://doi.org/10.1016/j.jnt.2024.07.012).

## A simultaneous slope bound in physical time

For every $k\ge3$, $M=2^{k-2}$ and integer $c$, almost surely
$$
 \limsup_{N\to\infty}\frac1N\sum_{t<N}1_{\{D_t=c\bmod M\}}
                                  \le C(k+1)/M.                        \tag{4}
$$
The constant is absolute; the random onset may depend on the fixed multiplier and modulus. We detail the uniformity needed to multiply residence times by binary valuations.

For the simple walk, simultaneously for every integer $n$ sufficiently large, every power of two $2\le m\le n^{1/8}$ and all residue classes $b$,
$$
        \left|\#\{i<n:S_i=b\bmod m\}-n/m\right|\le 2n^{3/4}.        \tag{5}
$$
For proof solve $(I-K)g=1_b-1/m$ on the cycle with symmetric walk kernel $K$. Nonconstant Fourier coefficients give
$$
  \|g\|_\infty\le m^{-1}\sum_{j=1}^{m-1}(1-\cos(2\pi j/m))^{-1}\ll m.
$$
The occupation discrepancy is a telescope of endpoints plus a sum of martingale differences $g(S_{i+1})-Kg(S_i)$, each $O(m)$. Azuma gives failure of (5) of probability $O(\exp(-c n^{1/4}))$ per class for large $n$. The number of tested classes is polynomial, so Borel–Cantelli over all $n$ proves the simultaneous assertion. Period two is harmless: the eigenvalue $-1$ contributes a finite summand.

For every $l\ge3$, the condition $V(s)\ge l$ picks at most one class modulo $2^{l-2}$. Indeed three has order $2^{l-2}$ modulo $2^l$, by $v_2(3^{2^j}-1)=j+2$ for $j\ge1$, obtained by successive squaring. Intersecting with $s=c\bmod M$ gives zero classes or one class of density at most $\min(M^{-1},2^{2-l})$. Sum (5) through $l_0=\lfloor(\log_2 n)/8\rfloor$; $k$ is fixed before $n\to\infty$. The sum of its error proportions is $O((\log n)n^{-1/4})$. The levels $l>l_0$ together cost $O_P((\log n)^2)(2^{2-l_0}+2n^{-1/4})=o(1)$ by (3), $|S_i|\le n$, and (5) for the single class at $l_0$. Hence the limsup of
$n^{-1}\sum_{i<n}1_{S_i=c\bmod M}(V(S_i)+2)$ is at most $C(k+1)/M$.

The centered residence times $1_{S_i=c\bmod M}(W_i-\mathbb E[W_i\mid\text{past}])$ are martingale differences at the successive jump dates. Equations (2)–(3) make the sum of their second moments divided by $(i+1)^2$ finite. Martingale convergence for the weighted series and Kronecker's lemma give $o(n)$ for the partial sums a.s. Finally, no more than $N$ holding periods can start before physical time $N$; extending the last one and taking the first $N$ entire periods bounds its occupation above. This proves (4) simultaneously at every fixed tested conductor. No independent holding-time model enters.

## Entropy turns high-conductor separation into exact independence

Take any pathwise weak subsequential limit $\nu$ of the empirical pair of actual states in the compact space $\mathbb Z_2^2$, on the full-probability event just described. It is $T\times T$-invariant by telescoping. For primitive pair character $(u,v)\bmod2^k$, conditional averaging of its value at date $t$ over the fresh high input gives zero unless
$$
                           u+vP3^{D_t}=0\bmod2^k.                       \tag{6}
$$
Primitivity means that at least one of $u,v$ is odd. When their parities differ there is no solution; when both are odd there is at most one class modulo $2^{k-2}$. This conditional expectation can be used for *pathwise* empirical Fourier coefficients: the difference between the observed character and its expectation given the prefix at $t$ is bounded and measurable at date $t+k$. Splitting $t$ into its $k$ classes modulo $k$ gives bounded martingale differences with average tending to zero a.s. Intersect these countably many events. By (4), for every primitive pair character of conductor $2^k$,
$$
                             |\widehat\nu(u,v)|\ll (k+1)2^{-k}.       \tag{7}
$$
Conductor one or two bits is covered by increasing the absolute constant.

Let $p_k$ be the mass function of $\nu$ modulo $2^k$ in both coordinates. Finite Fourier Parseval with all characters sorted by their exact conductor gives
$$
   4^k\sum_z p_k(z)^2
       \le 1+C\sum_{j=1}^k4^j(j+1)^2 4^{-j}
       \ll(k+1)^3.
$$
Consequently its Shannon entropy $H_k\ge-\log\sum p_k^2\ge k\log4-O(\log(k+1))$. The two-coordinate residue partition equals the two-coordinate length-$k$ parity-word partition up to relabeling. Invariance implies $H_{k+l}\le H_k+H_l$, and always $H_k\le k\log4$. If $H_r<r\log4$ for even one $r$, the sequence $k=mr$ contradicts the lower bound. Thus all $4^k$ cells have equal mass for every $k$, giving exactly product Haar. Compactness proves (1) for the full sequence. The proof yields actual joint normality even though, at each fixed finite time, conditioning on the shared initial low bits leaves just *one* free high variable.

## Joint grade and ordinary samples

The two centered next bits form bounded martingale differences for the *same* prefix filtration. Conditional variances are $1/4$ and the conditional cross-covariance is $+1/4$ at a predictable agreement, $-1/4$ at a predictable mismatch. By (1) the realized mismatch proportion tends to $1/2$ a.s.; it is exactly the predictable mismatch indicator. The predictable quadratic covariation divided by $N$ thus converges to zero, and the marginal brackets are exactly $t/4$. This holds uniformly over partial times after scaling to $[0,1]$ by the usual partial-sum consequence of Cesàro convergence. The bounded-jump martingale functional CLT gives the claimed independent Brownian pair. Only cross-covariance of the increments would not suffice for (1). [Rebolledo, *Central limit theorems for local martingales*](https://doi.org/10.1007/BF00587353).

For $n$ uniform in an ordinary octave $(X,2X]$, let $N=N(X)\to\infty$ with $2^{N+k}=o(X)$ for fixed pattern length $k$. The first $N+k$ bits on the two arms depend only on the one initial residue modulo $2^{N+k}$. The distribution of this residue has total variation error $O(2^{N+k}/X)$ from Haar. Consequently (1) holds **in probability** in this moving ordinary sample and the joint grade fluctuation processes converge in law with the same Brownian limit. For the frequency conclusion alone $2^{N+k}=O(X)$ suffices by bounded domination. If $n$ is instead a uniform prime in that octave and $N\le(1-\epsilon)\log_2 X$, Brun–Titchmarsh bounds the prime mass of any binary class by $O_\epsilon(2^{-N-k})$, transferring the frequency convergence in probability. It does not by itself transfer the nondegenerate Gaussian probabilities. All fixed initial low-bit restrictions of positive Haar measure retain (1). The martingale CLT also holds under conditioning on a fixed initial cylinder by discarding a fixed prefix.

A fixed positive integer has zero Haar mass. Equation (1) even fails for, e.g., $x=1,P=5,d=0$, where both ordinary trajectories become periodic. The transferred statements concern the growing source and its native finite observation window. The lower probability of a component's entrance and the CLT for a single all-source first minimum do not extend that joint window to prescribed post-minimum tails.

The six local finite Lean roots and the two Python replays are documented in [the polynomial companion](POLYNOMIAL_DIAGONAL.md#local-finite-checks). The pathwise entropy and probability theorems above have written proofs.
