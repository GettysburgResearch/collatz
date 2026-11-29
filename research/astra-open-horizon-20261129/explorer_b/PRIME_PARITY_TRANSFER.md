# Odd counts and first descent on genuine prime starts

Use the shortcut map \(T(n)=n/2\) at an even input and \(T(n)=(3n+1)/2\) at an odd input. Set \(b_j(n)=T^j(n)\bmod2\) and \(Q_j=\sum_{i<j}b_i\). Choose a prime uniformly from \((X,2X]\). Its reference word of length \(t\) has first bit one and its remaining bits independent and fair.

* For each fixed \(\beta<2/3\), the joint law of the odd counts in any fixed number of deterministic blocks up to \(t\le\beta\log_2X\) differs from the reference law in total variation by \(O_{B,\beta,d}((\log X)^{-B})\), for every fixed \(B\). The block cuts may move. The same estimate holds for every bounded test with polynomially many continuation functions in the sense below.
* Put \(\alpha=\log_3 2\), \(I=1+\alpha\log_2\alpha+(1-\alpha)\log_2(1-\alpha)\), and \(\beta_*={2}/{[3(1+2I)]}=0.6060116\ldots\). For fixed \(0<\beta<\beta_*\) and \(t=\lfloor\beta\log_2X\rfloor\), the probability that an actual prime has **not yet descended strictly below its starting value** by date \(t\) is \((1+o(1))\) times the exact odd-source fair-word survival probability. This is relative accuracy for an event of probability \(X^{-\beta I+o(1)}\).
* For independent ordinary odd factors in fixed multiplicative octaves, with both factor sizes at least a fixed constant times \(X^{1/3}\) and product scale \(X\), the block-count law up to the same \(\beta<2/3\) horizon is independent in rectangle tests of **arbitrary bounded marks on both individual factors**, provided the first block length tends to infinity. This includes two factors of size comparable to \(\sqrt X\). The error is uniform over the two factor weights and every bounded test of the count vector.

The first-meeting clock of Freelan's Paper 209 has an unrestricted competing smaller source and is different from the first strict descent on one's own orbit. Its §5 transfers the former using a \(2^t3^R\) modulus and the powerful-modulus prime number theorem. That prime number theorem by itself transfers arbitrary odd-word tests through every fixed horizon below \((5/12)\log_2X\). The proof here limits the number of continuation functions of a test and obtains cancellation above that modulus range. Bondurant-David studies almost-bounded orbit minima on prime starts. The present results concern the joint finite-time law on one prime octave. [Freelan, Paper 209, §§2 and 5](https://rstation.ai/problems/collatz/papers/209) · [Bondurant-David, November 2026 preprint](https://doi.org/10.5281/zenodo.24286158) · [Thorner and Zaman, Corollary 3.1 and (3.2)](https://arxiv.org/pdf/2108.10878)

## 1. A primitive multiplicative Fourier coefficient

Parity words of length \(t\) are in bijection with residues modulo \(2^t\). Indeed, if the first \(s\) bits of \(c\) have grade \(a=Q_s(c)\), then for every nonnegative integer \(j\)
\[
 T^s(c+2^sj)=T^s(c)+3^a j.                                      \tag{1}
\]
The first \(s\) bits agree, by induction on the date. At the next bit the lift from either residue modulo \(2^s\) to its two residues modulo \(2^{s+1}\) toggles the parity since \(3^a\) is odd. Restricting the initial residue to be odd gives precisely the reference law.

Let \(H\) be a possibly complex function of this word with \(|H|\le1\). Group the length-\(s\) prefixes according to their grade and their **entire continuation function** \(v\mapsto H(wv)\) on suffix words of length \(t-s\). Write \(S_s\) for the number of such groups among the odd prefixes. We assume \(S_s\le C(s+1)^D\), uniformly in \(t\) and the test, for \(1\le s\le t\). For \(d\) deterministic blocks, recording the \(d\) elapsed block counts determines both the grade and the continuation. This gives \(S_s\le(s+1)^d\) for *every* bounded function of the final vector. A moving lower cumulative-grade barrier needs only the present grade and a flag saying whether the path has already crossed, so \(S_s\le2(s+1)\).

View \(H\) as a function on \(G_t=(\mathbb Z/2^t)^\times\). Write \(\widehat H(\chi)=\mathbb E_{G_t}H\overline\chi\), using normalized counting measure, and let \(p_2=\mathbb E_{G_t}|H|^2\). For a character with exact conductor \(2^k\), \(2\le k\le t\), set \(s=\lceil k/2\rceil\), \(r=k-s\). Then
\[
 |\widehat H(\chi)|\le (2^{1-r}S_s p_2)^{1/2}
 \ll_{C,D}(k+1)^{D/2}2^{-k/4}\sqrt{p_2}.                      \tag{2}
\]
To see this, first condition on the initial \(k\) parity bits. All subsequent bits are free fair bits. Write the initial residue modulo \(2^k\) as \(c+2^sj\), with \(c\) odd modulo \(2^s\) and \(j\) uniform modulo \(2^r\). The subgroup \(1+2^s\mathbb Z\) modulo \(2^k\) has additive parameter \(h\bmod2^r\), since \(2s\ge k\). Restricted to that subgroup the character equals \(e(\kappa h/2^r)\), where \(e(u)=\exp(2\pi i u)\). Primitivity forces \(\kappa\) odd since \(1+2^{k-1}\) is the nonidentity element in the kernel of reduction to \(G_{k-1}\). Thus
\[
 \chi(c+2^s j)=\chi(c)e(\kappa c^{-1}j/2^r).
\]
For a prefix of group \(\ell\), let \(g_\ell(u)\) be its continuation averaged over all fair bits after its next \(r\) bits, taking these next \(r\) bits to be the parity word of \(u\bmod2^r\). Changing variables by (1) inside the \(j\)-average gives, up to a unit phase, the normalized additive Fourier coefficient of \(g_\ell\) at
\[
 \nu(c)=\kappa(c3^a)^{-1}\pmod {2^r}.
\]
Holding \(\ell\) fixed also fixes \(a\). There are at most \(2^{s-r}\) odd \(c\) in that group at any specified frequency. If \(P_\ell\) is the prefix-group probability, Cauchy–Schwarz within each group and additive Parseval bound the absolute coefficient by
\[
 \sum_\ell\sqrt{P_\ell\,2^{1-r}\,\|g_\ell\|_2^2}
 \le\sqrt{2^{1-r}S_s\sum_\ell P_\ell\|g_\ell\|_2^2}.
\]
The final sum inside the square root is at most \(p_2\) by conditional Jensen. This proves (2), including the gain for sparse events.

## 2. A single modulus level on an ordinary product

Let \(m,n\) run in intervals contained in \([M,2M]\), \([N,2N]\). Extend arbitrary complex weights \(u_m,v_n\) by zero to even inputs. Normalize \(\|u\|_{2,M}^2=M^{-1}\sum_m|u_m|^2\), and similarly for \(v\). Orthogonality of all characters of \(G_k\) and Cauchy on each residue class give
\[
 \sum_{\chi\bmod 2^k}\left|M^{-1}\sum_m u_m\chi(m)\right|^2
 \ll(1+2^k/M)\|u\|_{2,M}^2.                                   \tag{3}
\]
Indeed each class has \(O(1+M/2^k)\) representatives. Expanding the exact-conductor part of \(H(mn)\), applying (2) once and Cauchy–Schwarz to the two character sums, its normalized bilinear average in modulus \(R=2^k\) is bounded by
\[
 \ll(k+1)^{D/2}\sqrt{p_2}\,R^{-1/4}
 (1+R/M)^{1/2}(1+R/N)^{1/2}\|u\|_{2,M}\|v\|_{2,N}.           \tag{4}
\]
All constants may depend on \(C,D\).

Suppose \(MN\asymp X\), \(\min(M,N)\gg X^{1/3}\), and \(R\le X^\beta\). Apart from constants, the conductor-dependent factor in (4) is at most \(R^{-1/4}\) below the shorter length, \(X^{\beta/4-1/6}\) between the lengths, and \(X^{3\beta/4-1/2}\) above both lengths. Each exponent in the last two cases is negative for \(\beta<2/3\). Consequently, for levels \(R>K\) the sum in (4) saves any prescribed power of \(\log X\) when \(K=(\log X)^A\) for sufficiently large fixed \(A\), allowing fixed polylogarithmic weight norms. For \(K=X^\eta\), the corresponding bound before weight norms is
\[
 \sqrt{p_2}\,X^{o(1)}
 \max(X^{-\eta/4},X^{\beta/4-1/6},X^{3\beta/4-1/2}).          \tag{5}
\]
Rounding \(K\) down to a dyadic power affects constants only.

## 3. Prime transfer

Let \(H_0\) be the projection onto conductors at most \(K\), capped at \(2^t\). Equivalently it is the conditional expectation of \(H\) given the residue modulo that dyadic power, so \(|H_0|\le1\) and \(H_0\ge0\) whenever \(H\ge0\). Extend \(H,H_0\) by zero to even integers. The difference \(F=H-H_0\) has sum zero over a period \(2^t\). Write \(p_1=\mathbb E_{G_t}|H|\). The sum of \(|F|\) over a period is at most \(2^t p_1\), by conditional Jensen and \(|G_t|=2^{t-1}\).

We bound the sum of \(\Lambda(n)F(n)\) over any subinterval of \((X,2X]\). Write \(*\) for Dirichlet convolution, \(1\) for the constant-one sequence, and use subscripts to truncate at \(U=V=\lfloor X^{1/3}\rfloor\). The identity
\[
 \Lambda=\mu_{\le U}*\log-\mu_{\le U}*\Lambda_{\le V}*1+
          \Lambda_{\le V}+(\mu_{>U}*1)*\Lambda_{>V}             \tag{6}
\]
follows from \(\log=1*\Lambda\) and \(\mu*1\) equal to the convolution identity. The third term is absent on the octave. In the first two terms write the variable as \(dm\), where the short coefficient has support respectively \(d\le U\) and \(d\le UV\); its absolute size in the second case is at most \(\sum_{v\mid d}\Lambda(v)=\log d\). If \(d\le X^{1/3}\) and is odd, a complete \(m\)-period cancels, since multiplication by \(d\) permutes residues. An incomplete period costs \(O(2^t p_1)\), including any interval with two incomplete ends. A \(\log m\) weight costs \(O(\log X)\) by partial summation. All short \(d\) together therefore cost \(O(X^{1/3}2^t p_1\log X)\). Even \(d\) give zero.

For the rest of the second term, \(d\ge X^{1/3}\), \(d\le X^{2/3}\) and \(m\gg X^{1/3}\). In the last term of (6) both factors are larger than \(U\), and their coefficients are bounded by \(\tau(d)\) and \(\log X\). All the normalized second moments on dyadic intervals are polylogarithmic. For the divisor bound, \(\sum_{n\le x}\tau(n)^2\le x\sum_{a,b\le x}1/[a,b]\ll x(1+\log x)^3\), on extracting \((a,b)\). Split into \(O((\log X)^2)\) rectangles and apply (4) on each. A product endpoint \(mn\le Z\) costs one more logarithm: take the half-integer cut \(\lfloor Z\rfloor+1/2\), apply truncated Perron's indicator integral on the line \(1/\log X\) to height \(X^3\), and absorb the separable factors \(m^{-it}n^{-it}\) into the two weights. On a contributing rectangle every product is comparable to \(X\), so its distance from the half-integer cut is at least \(1/2\) and the pointwise truncation error is \(O(X^{-2})\). The factors with real exponent are uniformly bounded after including the endpoint numerator. This justifies the same bound uniformly over interval endpoints. Prime powers of exponent at least two cost \(O(\sqrt X(\log X)^2)\) before normalization.

With \(K=(\log X)^A\), we have thus proved \(\sum_{X<p\le Z}(\log p)F(p)\ll_B X(\log X)^{-B}\) for arbitrary fixed \(B\) on taking \(A\) large enough. For \(H_0\), Siegel–Walfisz on the single dyadic modulus gives the corresponding estimate for \(H_0-\mathbb E_{G_t}H\) on odd primes: sum over at most \(K\) residues and take the original error exponent larger than \(A+B+2\). Partial summation and the prime number theorem now give the claimed superlogarithmic absolute probability estimate. All bounds are uniform over the tests with the stated \(C,D\), which gives total variation for every block-count vector. None of (1)–(6) uses RH.

There is also weak functional convergence of the linearly interpolated centered path \((2Q_{\lfloor ut\rfloor}-\lfloor ut\rfloor)/\sqrt t\), \(0\le u\le1\), to Brownian motion when \(t\to\infty\) in this range. Finite-dimensional convergence follows from the count law and the classical independent-walk central limit theorem. For tightness, subdivide time into a fixed number of equal intervals. The indicator that in one specified interval the centered path ever differs from its value at the left endpoint by more than \(\lambda\sqrt t\) needs only the grade, the interval-start grade and one crossing flag; its continuation count is polynomial. Union bound over the intervals and use the independent-walk maximal bound \(O(\exp(-c\lambda^2/\delta))\) on intervals of relative length \(\delta\) as \(t\to\infty\), then send \(\delta\downarrow0\). A pair of points within one mesh width is controlled by at most two adjacent interval oscillations, up to an absolute factor.

## 4. Relative survival and the ordinary height

For a nonnegative indicator \(H\) of fair-word probability \(p\) we have \(p_2=p_1=p\). Take \(K\) to be the largest dyadic power at most \(X^{1/4}\), again capped at \(2^t\). By the uniform fixed-kernel prime number theorem of Thorner and Zaman, the sum of \(\log p'\) over primes \(p'\in(X,2X]\) in **each** odd residue class of this modulus is \((1+o(1))X/\varphi(K)\) (using the capped modulus). Its squarefree kernel is 2; there is a fixed exponent margin below \(5/12\). Thus the normalized log-weight average of the nonnegative \(H_0\) is \((1+o(1))p\), uniformly even for small \(p\). If the modulus stays bounded use the ordinary progression prime number theorem. By (5) and (6), the remaining normalized error on the octave has bound
\[
 X^{o(1)}\big[
 \sqrt p\max(X^{-1/16},X^{\beta/4-1/6},X^{3\beta/4-1/2})
 +pX^{\beta-2/3}+X^{-1/2}\big].                               \tag{7}
\]
When the low projection exhausts the modulus the high part is zero. [Thorner–Zaman, §3.1, especially formula (3.2)](https://arxiv.org/pdf/2108.10878)

For the application, take the path event \(3^{Q_j}>2^j\) for every \(1\le j\le t\). Equality is impossible at positive dates. Its fair odd-source probability is \(2^{-It+O(\log(t+1))}\). The upper bound follows by the terminal binomial upper tail at \(Q_t\ge\alpha t\). For the lower bound, among words of grade \(\lceil\alpha t\rceil\) at least a proportion \(1/t\) have every partial sum of \(b_i-\alpha\) positive: rotate a word to start at its least prefix sum over dates \(0,\dots,t-1\). All prefix sums are distinct since \(\alpha\) is irrational, and the full sum is positive. Every resulting good word starts with one, so the restriction to odd sources changes only the constant normalization. Stirling's formula supplies the displayed exponent. This event has the polynomial continuation bound in §1.

It is also exactly the ordinary no-descent event on this octave. The affine numerator at each date is
\[
 2^j T^j(n)=3^q n+A_j,\qquad
 A_j=\sum_{i=1}^q2^{d_i}3^{q-i}
 \le2^{j-q}(3^q-2^q),\qquad q=Q_j,                          \tag{8}
\]
with zero-based one positions \(d_1<\cdots<d_q<j\). The upper bound moves the ones to the last \(q\) positions. When \(3^q<2^j\), we have \(A_j\le2^{(2-\alpha)j}<X\) for large \(X\) in the entire \(\beta<2/3\) range. The integer gap \(2^j-3^q\) is at least one, hence \(T^j(n)<n\). When \(3^q>2^j\), the endpoint exceeds \(n\). This checks the comparison at *every* date in the path, including the affine correction.

Here \(p=X^{-\beta I+o(1)}\). For \(\beta<\beta_*\) the first two terms inside the maximum in (7) beat \(\sqrt p\), since \(1/16>\beta I/2\) and \(1/6-\beta/4>\beta I/2\); the third saves still more than the second for \(\beta<2/3\). All of (7) is \(o(p)\). As the original test is nonnegative and \(\log p'=\log X+O(1)\) on the octave, weighted and unweighted relative survival probabilities agree to factor \(1+o(1)\). This proves the stated relative first-descent law.

## 5. Uniform factor marks on ordinary fixed octaves

Let \(P,Q\) be independently uniform among odd integers in \((M,2M]\), \((N,2N]\), with \(MN\asymp X\) and \(\min(M,N)\gg X^{1/3}\). Let \(u(P),v(Q)\) be arbitrary complex weights bounded by one. For a bounded test \(H\) of \(d\) block counts whose first block has length \(l\to\infty\), one has
\[
 \mathbb E[u(P)v(Q)H(PQ)]
 =\mathbb E[u(P)]\mathbb E[v(Q)]\mathbb E_{G_t}H+o(1).       \tag{9}
\]
The error is uniform in the weights, the cuts satisfying the growth condition, and the entire unit ball of tests of the count vector. To see this, use (4) for all large conductors. The sum over \(K<R\le\min(M,N)\) is bounded by \(O_d(\sum_{k>\log_2K}(k+1)^{d/2}2^{-k/4})\); the other two ranges contribute \(o(1)\). For any fixed nontrivial conductor \(2^k\), condition on the first \(k\) bits. Their total perturbs the remaining \(\mathrm{Bin}(l-k,1/2)\) count in the first block by at most \(k\). The total variation distance between a binomial distribution and its translate by one is its largest point probability, by unimodality. The first-block conditional laws for all prefixes therefore differ by \(O_k((l-k)^{-1/2})\). The later blocks are untouched independent counts. Hence the coefficient of every fixed nontrivial character tends uniformly to zero, using its zero mean. Sum the finitely many small conductors, then let \(K\to\infty\); the principal term yields (9). The qualification on the first block is essential if an observer on a factor chooses a low-conductor character. The independence is tested by a product of two factor weights. The complete ordered factor pair determines its product.

These finite horizons end while a start of size \(X\) is still large, since \(T^j n\ge n/2^j\). The proof provides no individual prime termination criterion. In particular it does not give a prime marginal for a complete component label by substituting that label for a polynomial-width parity test.

The analytic results above are written proofs. Local Lean 4.36.0 with Std compiled `PrimeParitySplit.lean`, which verifies the affine lift and constant grade in (1), the exact dyadic-unit linearization with its discarded multiple of the modulus, and the final integer-gap descent implication. The Python replay checks the character phases and frequency multiplicities using integer discrete logarithms on all odd residues at levels 2 through 14. Its prime-octave statistic is an illustration. The local transcript is retained under `reports/astra-open-horizon-20261129/explorer_b/prime-parity-replay.txt`.
