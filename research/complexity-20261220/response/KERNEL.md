# What one late parity bit measures on two affine inputs

**PROPOSED.** This is the local argument behind [the test with a common high word](PAD.md). In particular the comparison can use one *specified* output bit. The convergence result below has no component-density, Subspace Theorem or Collatz-convergence input.

Let $T(2x)=x,\ T(2x+1)=3x+2$, $Q_j$ the number of odd departures before j, and $f_j(x)=(-1)^{T^jx}$. Use two starts
$$
             A=3^a U+r,\qquad B=3^b U+s
$$
with nonnegative integral exponents, integral intercepts and $U$ uniform modulo $2^{h+1}$. Write $d=b-a$ and $J=\max(|r|,|s|)$. Then uniformly along sequences with
$\log(2+J)=o(h)$ and $|d|\le h^C$ for any fixed C,
$$
 \boxed{\displaystyle \mathbb E f_h(A) f_h(B)
        =\operatorname{erfc}(|d|/\sqrt h)+o(1).}                  \tag{1}
$$
Here $\operatorname{erfc}(z)=2\int_z^\infty e^{-u^2}\,du/\sqrt\pi$. The probability of equality by h of both the states and adjusted counts (initial counts $a,b$) is given by the same expression. In the second assertion use the actual integer pair with common variable U. Changing U by a multiple of $2^{h+1}$ does not affect this event. Agreement of the states *without* the counts is a different event. If $|d|/\sqrt h\to\infty$, the sign estimate requires **no** intercept restriction.

**Prior work.** The stopped-walk principle and close-pair bounds are from [Pair](../logspace_audit/PAIR.md), [PR 231, Clock][clock], and [PR 232, Spectrum][spectrum]. Compare the terminal sign bound in [Terminal](../prediction/TERMINAL.md) via [PR 233, Rates][rates] and [Wiener][wiener]. Here we give another proof of the deterministic-date step. A smooth positive test yields the near-optimal point bound directly from a qualitative estimate of the mean number of unequal departures. No strong approximation rate is needed. The Fourier input is Wiener (12), whose auxiliary pair estimate is available in this packet. See also [PR 230, Separation][sep] for a related error function on **eventual labels**.

## 1. A walk and its elapsed time

Extend U by fresh fair bits. Given the first j bits, each current state is affine with odd slope $3^{a+Q_j(A)}$ or $3^{b+Q_j(B)}$ in the unread integer. Hence
$$
     D_j=d+Q_j(B)-Q_j(A)
$$
moves by one with a fresh fair sign when the two parities differ, and otherwise stays put. Whether to move is known before the fresh bit. If the gap is nonzero keep the original dynamics until the first tie. For analysis only, after that tie continue the gap with independent lazy fair steps of variance $1/2$. Call this extended gap Z. If the initial gap is zero, the whole extension is lazy. The paths of D and Z up to and including the first tie agree.

**Block variance.** Over any block of length L begun with a fresh input and nonzero gap of size at most $L^C$, for any fixed C, the conditional variance of the increment of Z is
$$
                               L(1/2+o(1)),                        \tag{2}
$$
uniformly in all intercepts and the current history. This is immediate on the lazy part. Before a first tie use the line count in [Haar §2](../flip_audit/HAAR.md), with the following details for the change of starting slope.

At a gap $g\ne0$ let $\nu(g)=v_2(3^{|g|}-1)\le2+v_2(|g|)$. For R consecutive equal departures the states must coincide modulo $2^R$, by the parity bijection. Their affine difference has slope of valuation $\nu(g)$. Thus the conditional expected visit length including a jump is at most $\nu(g)+2$. The embedded moving walk takes fresh signs. In the first L dates the expected number of active dates at which $3^{D_j}$ has any one prescribed value modulo $2^\ell$ is
$$
                  O_C\left((1+\ell)L2^{-\ell}+\sqrt L\log(2+L)\right).
$$
Indeed the exponent is prescribed modulo the order of 3, comparable to $2^\ell$. Sum the holding bounds on the corresponding residue class in a length R interval inside $[-L^C-L,L^C+L]$. The sum is $O_C((1+\ell)R2^{-\ell}+\log(2+L))$, by counting successive divisibilities by two, omitting zero. Apply the binomial point bound on bands of width $\sqrt{j+1}$ at embedded step j, with Gaussian decay in the band number. Sum over $j\le L$. Conditioning at each entry allows its holding bound before enlarging to the unrestricted embedded walk. The estimate holds also after any stopping prefix with at most L dates remaining and a polynomial gap bound.

For fixed K mix the conditional distributions of the next K-bit pairs of states over active dates with weight $1/L$ each, obtaining a random subprobability P. These laws are uniform on affine lines modulo $2^K$. Two such line laws have inner product times $4^K$ at most $1+\sum_{\ell=1}^K2^\ell\mathbf1$[slopes agree modulo $2^\ell$], by solving the intersection congruence. Conditioning at the earlier date and applying the occupation bound yields
$$
                   \limsup_{L\to\infty}\mathbb E[4^K\|P\|_2^2]
                                     \ll_C (1+K)^2 .
$$
A fraction at most $2e^{-2\epsilon^2K}$ of the word pairs have disagreement fraction outside $1/2\pm\epsilon$, by the parity bijection and Hoeffding. Cauchy–Schwarz bounds their expected P-mass by $O_C((1+K)e^{-\epsilon^2K})$ in limsup. For **mean** disagreement, the conditional probability on each active date can be averaged directly. Replacing the K-letter average by the single departure costs $O(K/L)$ since the active dates form an initial segment. Use the original arms for any overhang. Let L tend to infinity, then K to infinity, then $\epsilon$ to zero. The expected number of original jumps before stopping differs by $o(L)$ from half the expected active duration. Martingale orthogonality and the lazy continuation prove (2).

We also use its path version on the extension over h steps,
$$
             (Z_{\lfloor uh\rfloor}-d)/\sqrt h
                         \Longrightarrow W_u/\sqrt2,\quad 0\le u\le1.       \tag{3}
$$
For detail, divide into blocks of length $\lfloor\sqrt h\rfloor$. The gap is polynomially bounded in that length. Conditional means of the block sums of squared increments satisfy (2). Subtracting these means gives a martingale over blocks with total variance $O(h^{3/2})$. The maximal inequality and at most one partial block give uniform convergence in probability of cumulative squared increments divided by h to $u/2$. Replacing by predictable variances also costs $o_{\Pr}(1)$ since the differences are bounded martingale differences. Apply the bounded-increment martingale functional central limit theorem. Equivalently, the signs at jump times form a simple random walk, including on the lazy extension, and the normalized jump clock just proved converges to deterministic time $u/2$. The usual invariance principle and continuous time change give (3) without independence of the clock.

## 2. Point probabilities without a quantitative path comparison

For every $\epsilon>0$ we have
$$
                \sup_y\Pr(Z_N=y)\ll_{\epsilon,C} N^{-1/2+\epsilon}
                       \qquad (|d|\le N^C).                        \tag{4}
$$
It suffices to take $0<\epsilon<1/4$. Choose $1/2-\epsilon/2<\beta<1/2$, $2\beta<\gamma<1$, and a sufficiently large fixed integer B. Define
$$
 H(s,x)=s^{-\beta}(1+\gamma x^2/(Bs))^{-B}.
$$
For some $\eta>0$,
$$
            H_s-\tfrac14H_{xx}\ge \eta H/s .                       \tag{5}
$$
Indeed with $u=\gamma x^2/(Bs)$, divide by $H/s$ and multiply by $(1+u)^2$. The result is
$$
 (\gamma/2-\beta)
  +\left[B(1-\gamma)-2\beta-\gamma/2\right]u+(B-\beta)u^2,
$$
whose coefficients are strictly positive for this choice. Reducing them by the coefficients of $\eta(1+u)^2$ preserves positivity.

Choose $L=\lfloor N^\delta\rfloor$ for small fixed $\delta>0$, and let $s\ge L^2$. Conditional on the current prefix, for a block increment $\Delta$ of the extended process, (2), Taylor's theorem and the zero mean give
$$
 \mathbb E H(s,x+\Delta)
       =H(s,x)+\tfrac L4 H_{xx}(s,x)+o(L/s)H(s,x)
       \le H(s+L,x).
$$
The inequality holds uniformly for large N by (5). To check the remainder, the space derivatives of orders $i\le3$ are $O_{B,\gamma}(s^{-i/2}H)$ and the second time derivative is $O(H/s^2)$. Since $|\Delta|\le L\le\sqrt s$, every intermediate H is at most a fixed multiple of $H(s,x)$. The conditional third absolute moment is $O(L^{3/2})$ by bounded martingale increments. The block estimate is uniform because each possible starting gap is at most $N^C+N$, polynomial in L.

Start after the first $N\bmod L$ dates. Iterate this inequality backwards from terminal test $H(L^2,Z_N-y)$ through all full blocks. Its expectation is $O(N^{-\beta})$ and its value at y is $L^{-2\beta}$. Choose $\delta$ with $\beta(1-2\delta)>1/2-\epsilon$ to obtain (4).

## 3. A specified terminal date

We detail the use of [Wiener (12)][wiener] to avoid any claim of averaging over the requested date. Put $l=\lfloor(\log_2 N)/4\rfloor$, and
$$
 A_l(g)=\sup_v|\mathbb E_z f_l(z)f_l(3^g z+v)|,
$$
using reduction modulo $2^{l+1}$ for negative exponents. This function takes values in $[0,1]$, has period at most $2^{l+1}$ and mean over the period at most $C_0\rho^{2l}$ for absolute $\rho<1$. This is exactly the full-period slope average in that estimate. The supremum is taken before averaging.

Take initial $N<|d|\le N^C$. There is no tie by N. Conditional on the prefix through $N-l$ the absolute sign correlation is at most $A_l(D_{N-l})$. By Azuma, outside probability $O(e^{-c\log^2 N})$, that gap lies within $\sqrt N\log N$ of d. The sum of $A_l$ over this interval is $O(\sqrt N\log N\,\rho^{2l})$. Applying (4) at $N-l$ with sufficiently small $\epsilon$ shows
$$
     |\mathbb E f_N(A)f_N(B)|\ll N^{-c_1}
                      \qquad (N<|d|\le N^C)                       \tag{6}
$$
for some $c_1>0$, uniformly in the intercepts. This replaces the use of quantitative path coupling in Terminal §§1–3.

## 4. The first tie gives the limit

If $|d|/\sqrt h\to\infty$, reserve the last $N=\lfloor h^{1/3}\rfloor$ steps. By the martingale maximal inequality the probability of ever coming within $2N$ of zero is $O(h/d^2)$. Apply (6) to the reserved block on the remaining prefixes. This proves the large-gap case, with error $O(h/d^2+h^{-c_2})$ for some $c_2>0$.

Otherwise pass to a subsequence with $d/\sqrt h\to z$ finite. Let $\tau$ be the first count tie. By (3) and reflection, $\Pr(\tau\le uh)\to\operatorname{erfc}(|z|/\sqrt u)$ at fixed $u>0$, including $z=0$ by immediate Brownian crossing. A tie occurs at exact equality since jumps have size one. Initial ties are included.

At any tie the integer offset is
$$
        3^{Q_\tau(B)}2^{-\tau}s-3^{Q_\tau(A)}2^{-\tau}r
                  +E_\tau(B)-E_\tau(A),
$$
where E records the additive contributions. The U terms cancel. Uniformly for $j\le h$, with probability $1-o(1)$ each count is within $h^{2/3}$ of $j/2$ and each additive term at most $h^{10}$. Use binomial tails and the bounded half-moment from the recurrence $E\mapsto (3^e E+e)/2$ with fresh fair e. Thus the logarithm of one plus the absolute offset is $o(h)$ on these good prefixes. At ties by $(1-\delta)h$ apply [Pair (P)](../logspace_audit/PAIR.md) on fresh digits with this observed offset. Failure of full absorption by h then costs $o(1)$ for each fixed $\delta>0$. This does not condition on a future good event.

For histories with no tie through $h-N$, the probability of ending that prefix with absolute gap $\le N$ is $o(1)$ by (3) and the atomless Gaussian marginal of Z. On all other such prefixes use (6) on the last N steps. The probability of a tie between $(1-\delta)h$ and h vanishes as $\delta\downarrow0$ after h tends to infinity. This proves (1) and the absorption assertion. In particular, when $d=o(\sqrt h)$, using Pair (P) directly gives the quantitative error
$$
       O\big((1+|d|+\sqrt{\log(2+J)})/\sqrt h\big),
$$
since after removing the common exponent the larger arm has intercept relative to the smaller bounded by $(1+3^{|d|})J$.

[clock]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/CLOCK.md
[spectrum]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/capacity/SPECTRUM.md
[rates]: https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/RATES.md
[wiener]: https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/WIENER.md
[sep]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/SEPARATION.md
