# Sharp two-path estimates and a negligible third class

**PROPOSED.** These are binary tape estimates for use in [the adjacent-pair theorem](WINDOW.md). The clock estimates build on [PR 248, Pair][pair] (following Leen and PR 242), the block argument in [PR 248, Kernel §1][kernel], and the small-gap stopping argument in [PR 239, Dominance §4][dom]. We give details for the orders of limits here. We use only the ordinary random-walk invariance principle and elementary probability in these estimates. In particular there is no integer landing law in this file.

## 1. Setup and bounds

At a common date an arm has a grade $q\ge0$ and a state $3^q U+c$ for an integer c and one shared unread binary tape U of independent fair bits. The tape notation means compatible residues to any required precision. A step with parity a replaces the state by $(3^a x+a)/2$ and adds a to the grade. After revealing one bit, write U as that bit plus twice a fresh tape. The same chart holds again, with a new integer intercept. A class comprises both grade and state, equivalently grade and intercept. Once together, arms stay together.

For two arms, order by grade. Write their states as $X,3^h X+D$ with $h\ge0$ the gap and D integral. Set $V=|D|/3^h$. Let $\tau$ be the first grade tie and $\sigma$ the first equality of classes, including date zero. Write $\kappa=2/\sqrt\pi$. We use
$$
\begin{array}{rl}
 \Pr(\sigma>N)&\displaystyle\ll(1+h+\sqrt{\log(2+V)})/\sqrt N, \qquad N\ge1,\\
 \mathbb E\sqrt{|D_\tau|}&\displaystyle\ll 1+\sqrt V,\\
 \displaystyle\lim_{N\to\infty}\sqrt N\Pr(\tau>N)&=\kappa h,\\
 \displaystyle\limsup_{N\to\infty}\sqrt N\Pr(\sigma>N)
 &\displaystyle\le\kappa h+C(1+\sqrt{\log(2+V)}).
\end{array}                                                        \tag{1}
$$
The last two lines are for each **fixed** starting chart, with absolute C. The first line is uniform. For a moving initial gap $h/\sqrt N\to a>0$ the grade survival tends to $\operatorname{erf}(a)$ uniformly in the intercept. All uses of future bounds at a stopped prefix are conditional on the prefix only.

## 2. Holding and displacement

Until a tie let a and b be the two parities in order. The change indicator is known before the next bit, and the change when active has a fresh fair sign. The moving gap is a simple symmetric walk killed at zero. At a positive gap j, agreement for l consecutive bits is equivalent to equal states modulo $2^l$ by the parity bijection. It thus has conditional probability at most $2^{-(l-\nu(j))_+}$ with $\nu(j)=v_2(3^j-1)$, equal to 1 for odd j and $2+v_2(j)$ otherwise. The expected time at a visit, counting the jump, is at most $2+\nu(j)$. The expected number of visits is at most $2\min(h,j)$ by gambler's ruin. In particular, before reaching 0 or $M>h$ the expected duration is $O(hM)$, since $\sum_{j<M,\ j>0}(2+\nu(j))=O(M)$. Choosing $M=\lceil\sqrt N\rceil$ and using the upper exit probability $h/M$ yields $\Pr(\tau>N)\ll h/\sqrt N$, also trivially valid for larger h.

With $Z=D/3^j$ the update is
$$
     j'=j+b-a,\qquad Z'=3^a Z/2+b/(2\cdot3^{j'})-a/2 .
$$
Choose $(1+\sqrt3)/(2\sqrt2)=\chi<\rho<1$. The conditional expectation of $\rho^{j'}\sqrt{|Z'|}$ is at most $(\chi/\rho)\rho^j\sqrt{|Z|}+\rho^{j-1}$. The expected sum of the last terms until a tie is bounded absolutely by $\sum_{j>0}2j(2+\nu(j))\rho^{j-1}$. Stopping at a bounded time first and using Fatou proves line two of (1).

Here are details for the first line. At successive grade ties orient the displacement to be $d\ge0$. From positive even d it becomes $d/2$ or $3d/2$ with equal probability. From odd d, after one step there is gap one with absolute normalized displacement at most $d/2+1/6$. By the preceding proof the conditional expectation of the square root of the next tie displacement is at most $\chi\sqrt d+C$ in either case. Consequently the expected number of ties before absorption is $O(1+\sqrt d)$. Indeed outside a fixed finite interval the square root has drift at most $-1$ until return. From inside that interval always choosing the lower state even reduces even d. For odd d this creates gap one with offset $(3d+1)/2$, which one halves while even and then returns to a tie by taking the lower-grade arm odd. The new d is at most $(3d-1)/4$. Thus a fixed number of bits has uniformly positive probability to absorb from that interval. Using a fixed number of tie transitions for each trial keeps the unconditional expected square root at the trial end bounded by the drift estimate, and the number of trials has a geometric tail.

Each tie transition has conditional duration truncated at N of expectation $O(\sqrt N)$ by the preceding hitting bound. Summation, including the first approach from h, gives $\Pr(\sigma>N)\ll(1+h+\sqrt V)/\sqrt N$. To replace the last term, run $l=\lceil C_0\log(2+V)\rceil$ steps first, assuming $l<N/2$ since otherwise the claim is trivial. If the counts added are $u,v$ and the real affine additive parts are $B_1,B_2$, the new absolute normalized displacement is at most $3^u 2^{-l} V+B_1+B_2$. Indeed in either order the term from D has coefficient $3^v 2^{-l}/\max(1,3^{h+v-u})$. The square-root expectations of the additive parts are bounded by the contraction $\chi$, as is the first term's square-root expectation for sufficiently large $C_0$. Each marginal count is binomial, so the expected new gap is at most $h+O(\sqrt l)$. Restart the previous bound.

## 3. The sharp hitting constant

For clarity we detail the variance argument used in [Kernel §1][kernel]. After the first tie continue the signed gap with independent increments equal to zero with probability $1/2$ and each of $\pm1$ with probability $1/4$. For any block of L steps started at positive gap at most $L^C$, the expected number of jumps of this extension is $L/2+o(L)$ uniformly in the chart, for each fixed C.

To verify this, call dates before the first tie active. For $m\ge1$ the expected number of active dates before L at which $3^j$ has a specified residue modulo $2^m$ is
$$
               O_C((1+m)L2^{-m}+\sqrt L\log(2+L)).                 \tag{2}
$$
In the embedded walk there are at most L entries to consider, plus the initial entry. The allowed positive j form one class of modulus $2^{m-2}$ for $m\ge3$, by the formula for $\nu$. Weight each entry by $2+\nu(j)$. On an interval of length R the sum of these weights on that class up to height $L^C+L$ is $O_C((1+m)R2^{-m}+\log(2+L))$ by summing divisibilities by two. At embedded date i the killed probabilities are bounded by the unrestricted simple-walk probabilities. Use the binomial point bound $O((i+1)^{-1/2}\exp(-c(j-h)^2/(i+1)))$, summing on bands of width $\sqrt{i+1}$, then sum on i. This proves (2).

Fix K. Mix the conditional laws of the next K low bits of the two states at all active dates in the block with weight $1/L$ each, giving a random subprobability P. Each such law is uniform on an affine line of slope $3^j$ modulo $2^K$. The inner product of two line laws multiplied by $4^K$ is bounded by $1+\sum_{m=1}^K2^m\mathbf1_{\rm slopes\ agree\ mod\ 2^m}$ by solving their intersection congruence. Conditional on the earlier prefix, use (2) for the later dates, extending their horizon to L. This gives
$\limsup_L\mathbb E[4^K\|P\|_2^2]\ll_C(1+K)^2$ with counting norm. Of all pairs of K-bit states, at most a fraction $2\exp(-2\epsilon^2 K)$ have parity lists with disagreement fraction outside $1/2\pm\epsilon$, by the parity bijection. Cauchy–Schwarz bounds their expected P-mass by $O_C((1+K)e^{-\epsilon^2K})$ in limsup. In this calculation the original arms continue for K steps even past the tie. Replacing each length-K average of disagreements by the disagreement at its first date changes the **sum** by at most $2K$ along each tape, since active dates form an initial interval. Take K large and then $\epsilon$ small. The extension has the correct rate already, proving the block assertion.

Divide N steps into blocks of length $\lfloor\sqrt N\rfloor$. All possible gaps in the application are polynomial in the block length. Subtract the conditional expected block jump totals. The resulting martingale has terminal variance $O(N^{3/2})$, so its maximum divided by N tends to zero in probability. The normalized jump clock therefore converges uniformly in probability to half time. The jump signs form a simple random walk. Its invariance principle and continuous time change give Brownian motion of variance rate $1/2$ for the centered extended gap scaled by $\sqrt N$. No independence of the time change is needed. For $h/\sqrt N\to a>0$, reflection gives the claimed $\operatorname{erf}(a)$ limit. The threshold has no atom.

For fixed $h>0$ stop at zero or $M=\lceil a\sqrt N\rceil$, with a small positive constant. The upper exit probability is $h/M$, and the probability of still running at $\sqrt a N$ is $O(h\sqrt a/\sqrt N)$ by §2. At early upper exit bound remaining survival from below by that for N steps and from above by that for $\lfloor(1-\sqrt a)N\rfloor$ steps. Uniformity in the chart applies. After multiplication by $\sqrt N$ the bounds are $h\operatorname{erf}(a)/a$ and $h\operatorname{erf}(a/\sqrt{1-\sqrt a})/a$ up to $O(h\sqrt a)$ in the N limit. Let a decrease to zero. This proves line three of (1).

For the last line, ties by $N/2$ cost at most $C(1+\sqrt{\log(2+V)})/\sqrt N$ in surviving pairs, by the first two lines and Jensen applied using $\log(2+|D_\tau|)\le 2\log(2+\sqrt{|D_\tau|})$. On $N/2<\tau\le(1-\epsilon)N$ the same estimate with a factor depending on $\epsilon$ is little-oh of $1/\sqrt N$ for fixed chart by dominated convergence on the integrable tie cost. Ties in the last $\epsilon N$ cost at most the difference of the two grade tails there. Use line three and then let $\epsilon$ decrease to zero. When $h=0$, $\tau=0$ and the same conclusion follows directly.

## 4. Three surviving classes

For any fixed finite family of starting charts the probability that **three or more** distinct classes survive to N is $o(N^{-1/2})$. It suffices to consider a triple. First run m steps, fixed while N grows. If the three are still distinct, sort them anew by grade, with arbitrary tie breaking. The indicator of three different final classes is at most
$$
        \mathbf1_{1\ne2}+\mathbf1_{2\ne3}-\mathbf1_{1\ne3} ,
$$
where comparisons at N use this order. Apply line four of (1) to the first two pairs at the cut and line three to the last as a lower bound. In the scaled limsup the terms $\kappa h$ cancel exactly. Only the two displacement errors remain, multiplied by the event of three distinct classes at m.

To bound those errors, substitute a fixed nonnegative real for the initial common tape in the starting affine charts, large enough that all initial real values are positive. Evolve these values along the sampled parities. At any date their real values R have bounded square-root expectations, with constants depending on the starting charts, by the contraction $\chi$. At any cut the normalized displacement V is bounded by the sum of the two R's, since their common linear part cancels. Thus the logarithmic error terms above have bounded second moments. The probability of three classes at m is $O(1/\sqrt m)$ by line one of (1). Cauchy–Schwarz now makes their expected cost vanish as m grows. The order of limits allows every application at a fixed cut to use only finitely many charts.

[pair]: https://github.com/GettysburgResearch/collatz/blob/4968953493a9005fb31779d90ebee0fc37fb428e/research/complexity-20261220/logspace_audit/PAIR.md
[kernel]: https://github.com/GettysburgResearch/collatz/blob/87e7db387993bb1c89671c7d26862f72177a9b70/research/complexity-20261220/response/KERNEL.md
[dom]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/grid/DOMINANCE.md
