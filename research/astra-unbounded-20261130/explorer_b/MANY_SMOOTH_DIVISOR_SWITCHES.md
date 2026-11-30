# A full normal-order exponent of calibrated balanced factorizations

A typical integer has substantially more divisors than the square root of its logarithm. Keeping almost all of its small prime factors available as independent *arithmetic choices* supplies a list of actual balanced factorizations of that size with prescribed true minimum, clock and path tests. The main step is to condition on the entire small-prime portion first, including all of its exponents. This avoids weighting integers by the number of divisors they happen to possess.

Fix prime anchors $u\mid N$, $X^{\theta_1}<u\le X^{\theta_2}$ with $0<\theta_1<\theta_2<1/2$, as in [the balanced-cut theorem](BALANCED_FACTORS_AT_THE_TRUE_PRODUCT_CUT.md). Put $L=\ln X$ and $z=\exp(L/(\ln L)^2)$. Single out the band of switch primes
$$
  \mathcal S=\{s\text{ prime}: L^{.78}<\ln s\le L^{.78}\exp(\sqrt{\ln L})\},
  \qquad \lambda=\sum_{s\in\mathcal S}1/s\sim\sqrt{\ln L}.
$$
For all sufficiently large $X$ this band lies below $z$ and has log sizes between $L^{.77}$ and $L^{.81}$. Let $\mathcal P$ consist of the odd primes $\ell\le z$ outside $\mathcal S$, and let $M=M(N)=\prod_{\ell\in\mathcal P}\ell^{v_\ell(N)}$. Let $\mathcal D(M)$ consist of the positive divisors of $\operatorname{rad}(M)$, including one. On each anchored integer take
$$
    p=u d s,\qquad q=N/(u d s),\qquad d\in\mathcal D(M),\quad
                 s\in\mathcal S,\ s\mid N/u .                           \tag{1}
$$
These are distinct ordered factorizations as $(d,s)$ varies.

**Source-qualified written theorem.** For almost all anchored integers in the incidence probability sense, (1) contains $L^{\ln 2+o_{\Pr}(1)}$ distinct factorizations. Fix the two positive-mass minimum labels, the four clock residues modulo a fixed $B$, a positive path and time tolerance, and an allowed exceptional proportion. On the remaining anchored integers, $\gg \lambda\#\mathcal D(M)$ distinct rows satisfy all the simultaneous chronological count-path and raw-duration inequalities of [the full-path theorem](WHOLE_PRODUCT_GRADE_PATHS_ON_ONE_INTEGER.md) at their *own* first genuine product landing in $[p,2p)$. Either sign of each duration error is independently available. For every fixed $c<\ln2$, shrinking accuracy and exceptional mass on a sufficiently slow diagonal still gives at least $L^c$ successful distinct rows. In particular one can take $c>1/2$. Alternatively one may use any fixed positive-mass pair of open path-mark cells. The selected rows give no independence claim about their clock errors across different divisors. No RH is needed.

## A prime times a sifted cofactor

Write $\rho=\prod_{\ell\in\mathcal P}(1-1/\ell)\gg 1/\ln(2z)$. An integer is called sifted here if it is divisible by none of the primes in $\mathcal P$. The dimension-one fundamental lemma gives
$$
  \#\{a<n\le a+V:n\equiv b\bmod R,\ n\text{ sifted}\}
       =(1+o(1))\rho V/R                                                 \tag{2}
$$
uniformly for $R=1$ or any power of two, whenever $\ln(V/R)/\ln z\to\infty$. All applications below have $V/R\ge\exp(c L/(\ln L)^{1/2})$ or larger with fixed $c>0$. Indeed the cited theorem has relative error $O(w^{-w/2})+O((V/R)^{-1/4+o(1)}/\rho)$ with $w=\ln(V/R)/\ln z$. The odd sifting primes are coprime to $R$. Both the location $a$ and the sifting subset are uniform. The restricted single-cofactor marginal previously appeared in PR224; we require its two-coordinate rectangle version and use the log smoothing width to obtain it. [Granville and Soundararajan, Theorem 1.4.2](https://dms.umontreal.ca/~andrew/PDF/Book.To2.1.pdf) · [PR224, erasing selected prime factors](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_b/ERASING_PRIME_FACTORS.md)

Take a short prime variable $v\asymp P$ in the switch band and a long sifted variable $w\asymp Q$ with $\ln Q\asymp L$, normalized to uniform probability on fixed-relative-width intervals. Let $Y=PQ$ and $D$ be odd with $\ln D\le L/\ln L$. The written path rectangle theorem, including arbitrary bounded separate coordinate tests, holds at $Dvw$ with the same ordinary law $\Gamma_B$ as before, uniformly in these ranges. Here and below the fixed-ratio intervals may be shortened by a fixed factor before taking the asymptotic limit.

To prove the assertion, use the Mellin proof of PR224 (3)–(9), replacing the long Dirichlet polynomial by
$$
       C(t)=\rho^{-1}\sum_{w\text{ sifted}} b_w w^{-1-it},\qquad |b_w|\le1 ,
$$
on the same long interval. Formula (2) bounds its supremum uniformly. The short prime polynomial and its large-value estimate are unchanged. For the log-interval smoothing kernel $K_h$ take $H=\exp(L/\sqrt{\ln L})$, $h=H/Y$. The inverse Fourier transform of $C(t)K_h(t)$ in log coordinates is, up to reflection and normalization, the function $h^{-1}\rho^{-1}\sum_{e^v<w\le e^{v+h}} b_w/w$ on a log interval of bounded length. Where the cell meets $w\asymp Q$ its length in ordinary integers is $\asymp hQ=H/P$, with $\ln(H/P)/\ln z\to\infty$. An endpoint truncation only decreases the absolute upper bound given by the full cell. Formula (2) bounds this inverse transform uniformly by $O(1)$. Plancherel thus gives $\|C K_h\|_2=O(1)$ directly. This proves every required long-polynomial estimate, even with arbitrary coefficients. The high-, small- and exceptional-frequency split and the continuous native Mellin bounds are those in the [time-weighted proof](TIME_WEIGHTED_NATIVE_MELLIN_TRANSFER.md) and the frozen per-block calculation. [PR224, marked product convolution and its normalization](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_b/MULTIPLICATIVE_UNIFORMITY.md)

For undoing the point smoothing, take $k_0=\lfloor L/(\ln L)^{1/4}\rfloor$ fresh binary dates. We have $\ln(2+DH)=o(k_0)$ and $k_0=o(L)$. At $R=2^{k_0}$ formula (2) bounds each long residue class by $O(\rho Q/R)$. Since $vD$ is odd, this gives bounded domination of the ordinary binary classes for each fixed short prime and each fixed translation. The counted-fusion failure is $o(1)$ after normalization; the two initial centered weighted prefixes are $o_{\Pr}(\sqrt L)$ on this horizon by the marginal second moment argument of the time-weighted proof. Boundary strips in the product kernel cost $Y^{-1+o(1)}$ after the normalization by $(\ln P)/\rho$. This proves the signed rectangle estimate for the smooth chronological characteristics. For full path tightness shift by $1\le j\le Y^{\delta_0}$ with fixed small $\delta_0>0$. Holding the shorter prime fixed, every possible shifted ordinary point allows a $w$-interval of length $\asymp Y^{\delta_0}/(Dv)$, and (2) bounds its count by $O(\rho Y^{\delta_0}/(Dv))$. The shifted source distribution is dominated by ordinary uniform measure on a comparable octave with a fixed interval-width constant. Binary classes for the initial fixed short fraction of $L$ have the same bounded domination by (2). Apply the tightness transfer of the time-weighted proof. All displayed normalizations survive the division by the thin long-variable density.

## Conditioning on the small-prime part of the same product

Ordinary multiple counting gives
$$
   \mathbb E\ln M\ll \ln z+o(1),\qquad
   \mathbb E\omega(M)=\ln L+o(\ln L),\qquad
   \operatorname{Var}(\omega(M))=O(\ln L)+o(1).
$$
For the first estimate, sum $(\ln\ell)\sum_{j\ge1}\Pr(\ell^j\mid N)$ over the relevant primes. The main sum is bounded by $\sum_{\ell\le z}(\ln\ell)/(\ell-1)=O(\ln z)$; the endpoint errors for all powers $\ell^j\le2X$ total $O(\pi(z)L/X)$. The mean of $\omega$ is $\ln\ln z-\lambda+O(1)=\ln L+o(\ln L)$ by Mertens. The variance bound follows by counting multiples of pairs, with total rounding error $O(z^2/X)$. Thus $\ln M\le L/\ln L$ except on probability $O(1/\ln L)$, and $\#\mathcal D(M)=2^{\omega(M)}=L^{\ln2+o_{\Pr}(1)}$. All these ordinary high-probability conclusions transfer to the anchored incidence measure since its marginal on $N$ is bounded. The switch count $V(N)=\#\{s\in\mathcal S:s\mid N/u\}$ satisfies $V/\lambda\to1$ in the same way, or by the conditional incidence moments below. Multiplicities beyond the radical in $M$ are kept entirely in the complementary factor.

Fix henceforth an allowed $M$ in the displayed log bound and any $d\mid\operatorname{rad}(M)$. The condition $M(N)=M$ says exactly that $N/M$ is sifted and integral. The total number of anchored incidences in this stratum is uniformly
$$
   (1+o(1))\rho\frac X M\sum_{X^{\theta_1}<u\le X^{\theta_2}}^{\rm prime} 1/u,
$$
by (2) on the residual interval at each anchor. The sum tends to the positive constant $\ln(\theta_2/\theta_1)$. For the distinct-pair part of the second moment over switches one has
$$
   N=M u r s_1s_2,\qquad
   (p_1,q_1,p_2,q_2)=(d u s_1,(M/d) r s_2,d u s_2,(M/d) r s_1).
$$
Here $r$ is sifted, $u,s_1,s_2$ belong to their prime ranges, and there is no further coprimality restriction on $r$, even at these three primes. Apply the balanced C4 rectangle calculation conditional on $M,d$. The two marks involving $u$ use the prime-prime rectangle estimate with multiplier $d$; the two involving $r$ use the sifted rectangle just proved, with multiplier $M/d$. Every such multiplier is odd. Both long variables have logarithm comparable to $L$. Requiring the switch primes to be distinct may be dropped during the product-cell averaging at relative cost $o(1)$ by (2) and the reciprocal square sum. The same moment terms with one shared switch cost $O(1/\lambda)$ relative to the squared switch normalization.

For more detail on the weighted counts, divide all prime ranges into cells of ratio $1+\xi$ and enclose the resulting $r$ interval by its shrunken and expanded fixed-ratio counterparts, as in the balanced proof. All their lengths at a fixed positive relative width are $X^{1-\theta_2-o(1)}$ or larger, and (2) gives normalized boundary cost $O(\xi)+o_\xi(1)$ relative to the full conditional count. One may freeze a common interior interval, discarding the small shell at both ends, before applying arbitrary signed tests. The unweighted multiple counts for the repeated and distinct switches have the same normalized main terms $\sum1/s=\lambda$ and $\sum_{s\ne s'}1/(ss')\sim\lambda^2$, now each with common prefactor $\rho X/M$ times the anchor mass and relative errors $o(1)$. On fixed cell tuples use the four rectangle estimates successively; the other marks become separate tests of the two free coordinates at each peeling step. This proves first and second moment concentration for the switch empirical measure at the fixed $M,d$, uniformly over both. Endpoint cells of the prime bands cost $O_\xi(1/\ln P)$ harmonic weight at height $P$, and one sends $\xi$ to zero last. The argument applies to a fixed finite number of bounded continuous mark tests. For positive open marks one can choose lower continuous tests supported inside them.

For any fixed accuracy test on the switch empirical measures let $E(N,u,d)$ be its failure indicator. The preceding conditional result gives, uniformly over admissible $M,d$,
$$
        \mathbb E[E(N,u,d)\mid M(N)=M]=o(1)
$$
under the anchored incidence law. Average this over $d\mid\operatorname{rad}(M)$ with weight $1/\#\mathcal D(M)$ *inside that stratum*. Integrating over the actual marginal of $M$ and applying Markov's inequality shows that $1-o_{\Pr}(1)$ of the divisors $d$ pass the test on the **same** anchored integer. This reasoning makes no independence assumption between different $d$ on that integer. The switch list size $V(N)$ is common to every $d$ and concentrates. Thus any fixed positive-mass product cell receives $\gg\lambda\#\mathcal D(M)$ distinct factorizations. The empirical marginal law over the full set (1) also converges weakly in probability to $\Gamma_B\otimes\Gamma_B$ by the bounded-test conclusion and its compact tightness argument.

## Physical thresholds and unresolved lattice resolution

Let $s_a$ be the first shortcut date with $T^{s_a}N<2a$. Uniformly over $d\mid\operatorname{rad}(M)$ and all possible switch primes, $\ln(ds)\le L/\ln L+L^{.81}=o(L)$ on the good ordinary set. The ordinary preminimum straight-chord estimate, $t(N)/L\to\mu$, and $a\le T^{s_a}N<2a$ show that all these cuts precede the minimum and
$$
              \max_{d,s}|s_{uds}-s_u|=o_{\Pr}(L).
$$
Indeed $a$ lies between $X^{\theta_1}$ and $X^{\theta_2+o(1)}$, the ordinary global minimum is tight, and the uniform log-height deviation from $\ln N-j/\mu$ up to that minimum is $O_{\Pr}(\sqrt L)$. The logarithmic sizes of both true factors divided by $L$ stay bounded away from zero. Joint tightness of the complete product count path thus places its two normalized segments at $s_{uds}$ within $o_{\Pr}(1)$ of their common anchor-target curves at $s_u$, uniformly in both indices. A finite compact mesh and the preceding many-divisor positive-cell result now give the prescribed physical comparisons. The conversion from path endpoints to true duration errors, their optional one-sided signs, and same-raw-date alignment is exactly the gain-identity argument in the full-path theorem. This proves the claims for (1).

If the two factors have minimum one, exact equality of both clock sums would force $m(N)=1$ under the cited sharp positive gain bound. The cardinality in (1) exceeds $\sqrt L$, but it does not count distinct *clock sums*. Many rows may occupy the same lattice sites and all tested cells here have fixed accuracy before the source limit. A specific near-resonance is visible even in testing only the odd-count defect. In the native notation $S(x)=\log_2 x+\alpha k(x)-t(x)$, $\alpha=\log_2 3$, one has for every integer $j$
$$
  e^{2\pi i j\alpha(k(N)-k(p)-k(q))}
     =e^{2\pi i j(S(N)-S(p)-S(q))},                                   \tag{3}
$$
since $N=pq$ and the three durations are integers. Thus factor/product terminal corrections can enter at the exact nonzero Fourier frequencies $j\alpha\bmod1$ in a local count. The written proofs do not give a local limit or positivity for the lattice site with both defects zero. No ordinary convergence conclusion follows from the size of the list alone.

## An exactly repeated clock pair and deliberately chosen small-prime parts

For an ordinary anchored integer with the positive fraction of selected rows just constructed, prescribe the two factor minima $a,b$ and both duration errors within $O(\sqrt L)$. Truncate the ordinary product minimum at a fixed constant before selecting. Define
$$
 I=k(p)+k(q)-k(N),\qquad J=t(p)+t(q)-t(N).
$$
For each of the selected rows $|J|\ll\sqrt L$. The exact gain identity and bounded corrections at these fixed or truncated minima give $|\alpha I-J|\ll1$, since $\log_2 p+\log_2 q=\log_2 N$. There are consequently only $O(\sqrt L)$ possibilities for the **joint** pair $(I,J)$. At least one exact pair occurs for $L^{\ln2-1/2-o(1)}$ distinct rows outside any fixed allowable exceptional mass; one can equally state an arbitrary fixed exponent below $\ln2-1/2$ with an exceptional mass tending to zero. If the path and clock tolerance requirements are present, start with all selected rows satisfying them, then pigeonhole within that list. The common pair may depend on $(N,u)$. On its rows the two true rational gains
$$
       G(x)=\frac{2^{t(x)}m(x)}{3^{k(x)}x}
$$
satisfy $G(p)G(q)=$ a single *exact rational number*, since $p q=N$, the minima and both clock sums are fixed. Neither the particular pair $(0,0)$ nor the rational $G(N)$ has been selected by this count.

One can also prescribe the entire small-prime part $M=M_X$ in advance. Assume it is supported in $\mathcal P$ and $\ln M\le L/\ln L$. All the conditional moment estimates above already hold in that stratum. To see that the product itself still has its ordinary path-mark distribution there, first omit the anchor. Under uniform sampling on the sifted $N/M$ in its octave, the switch count $V/\lambda$ tends to one in $L^2$ by (2) on the intervals of multiples of single and double distinct switches. Weight $N$ once by $V/\lambda$ and write it as $M s r$, with $s\in\mathcal S$ prime and $r$ sifted. The proven rectangle theorem with multiplier $M$ gives the ordinary path-mark law for $N$ on these incidences; subdivision into fixed-ratio switch cells and then removing the weights uses the same endpoint and $L^2$ bounds. Thus $W_N$ is tight and $m(N)$ has the proper ordinary law, uniformly for the prescribed strata. The clock law $t(N)/L\to\mu$ also transfers either by that rectangle proof or the endpoint gain on tight minima and $W_N(1)$.

Restoring the anchor preserves high-probability conclusions by the bounded number of anchors and their conditional mean bounded below. Moreover in every such stratum any prescribed positive-mass product minimum label has a positive proportion of anchored members, on choosing $\theta_1$ sufficiently small before the limit. Indeed $\lambda_A=\sum_{X^{\theta_1}<u\le X^{\theta_2}}1/u\to\ln(\theta_2/\theta_1)$, and the conditional mean and variance of its anchor count are $\lambda_A+o(1)$ and at most $\lambda_A+o(1)$ by (2) for one or two primes, since $2\theta_2<1$. The conditional no-anchor mass is then at most $1/\lambda_A+o(1)$. The full calibrated-row and target-mesh conclusions therefore hold within prescribed strata on nearly all their anchored incidences, with the actual list size $\#\mathcal D(M)\,V(N)$. The conditioned integers can form a thin subset of the ordinary octave. Their number of divisors need not have the ordinary normal order.

For instance take $M$ to be the product of all odd primes $\ell\le L^{1/2}$. These primes lie in $\mathcal P$, $\ln M=O(L^{1/2})$, and the prime number theorem gives $\#\mathcal D(M)=\exp((2\ln2+o(1))L^{1/2}/\ln L)$. In each fixed positive-mass minimum class there are consequently arbitrarily large anchored products with superpolynomially many calibrated rows sharing **all four** individual raw and odd minimum clocks exactly and simultaneously. On the rows selected by the full path comparison, each of these four integers is $O(L)$, outside the fixed arbitrarily small exceptional proportion. Pigeonholing into $O(L^4)$ clock quadruples costs only a polynomial factor. Some quadruple contains at least $\exp((2\ln2-o(1))L^{1/2}/\ln L)$ distinct factorizations with the same factor minima, the specified coarse physical path comparisons and those exact four individual clocks. This example illustrates why even a very large exact multiplicity does not on its own identify the product's own pair of clocks.
