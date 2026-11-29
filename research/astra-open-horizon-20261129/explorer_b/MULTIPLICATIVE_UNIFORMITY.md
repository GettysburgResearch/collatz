# Two marked prime factors and multiplicative functions on ordinary integers

**Proposed written theorem with explicit ordinary-source inputs.** Use the positive shortcut Collatz map. A component mark \(f\) satisfies \(f(Tn)=f(n)\), \(|f(n)|\le1\). Write
\[
 A_Z(f)=Z^{-1}\sum_{Z<n\le2Z}f(n).
\]
Fix \(2/3<a<b<1\), let \(L=\log Y\), \(Y\) a positive integer tending to infinity, and let \(\mathcal P=\{p\ {\rm prime}:\exp(L^a)<p\le\exp(L^b)\}\). Allow any odd positive \(D\) with \(\log D\le\eta(Y)L\) for a fixed \(\eta(Y)\to0\). All estimates below are uniform over these \(D\), all component marks \(f\), and the stated complex weights of modulus at most one, each of which can vary with \(Y\).

**Semiprime rectangle theorem.** For arbitrary \(v_p,w_q\),
\[
 {1\over Y}\sum_{\substack{Y<pq\le2Y\\p\in\mathcal P,\ q\ {\rm prime}}}
 v_p w_q\,[f(Dpq)-A_{DY}(f)]
       =o\!\left({\log L\over L}\right).                              \tag{1}
\]
This band has \((b-a+o(1))Y\log L/L\) pairs, an asymptotic proportion \(b-a\) of the squarefree semiprimes in the octave. Equation (1) is uniform in every product of a test of the smaller prime and a test of the larger prime. In particular the product's basin bit is asymptotically independent in total variation of **the pair of finite-valued factor marks** whenever the numbers of values are bounded. Each factor mark may be its own genuine convergence bit. The joint law of the two factor marks can be kept at its empirical value. For arbitrary exact factor identities (1) is a rectangle, or cut-norm, statement. The ordered identities determine the product.

**Ordinary multiplicative-function theorem.** Let \(G\) range over *all* complex 1-bounded multiplicative functions on the positive integers, with multiplicativity only required for coprime inputs. Then
\[
 \sup_G \left|{1\over Y}\sum_{Y<n\le 2Y}
       [f(Dn)-A_{DY}(f)]G(n)\right|=o(1).                            \tag{2}
\]
In particular this holds at \(D=1\) for arbitrary bounded choices of prime values and prime-power values consistent with multiplicativity. It covers Möbius, Liouville, Dirichlet characters including moving moduli, and archimedean characters \(n^{it}\) including moving \(t\). The extension to all integer cofactors before removing the prime multiplicity appears in §5.

Explorer A's separate weighted-factor estimates introduced the band, kernel and sparse counted-fusion lifting used here. The new large-value argument permits both independent weight choices simultaneously. A separately obtained a Boolean obstruction from the two one-factor estimates. Its additional triangle argument is unnecessary for (1)–(2). The imported Collatz results are written source-qualified statements. None of the classical number theory here assumes RH.

## 1. An ordinary continuous Mellin estimate

Let \(Z=DY\) and put
\[
 W_Y(x)=1_{[Y,2Y]}(x)\,{x\over Y}\,[f(\lfloor Dx\rfloor)-A_Z(f)] .
\]
Take the Fourier transform on the log coordinate, \(\widehat W_Y(t)=\int_0^\infty W_Y(x)x^{-it}dx/x\). We require
\[
 \|\widehat W_Y\|_\infty=o(1),\qquad \|\widehat W_Y\|_2=O(1).         \tag{3}
\]
The second estimate is Plancherel. For the first, write \(x=Y2^u,\ 0\le u\le1\). Fixed bounded \(t\) are handled uniformly by the all-subinterval discrepancy for actual invariant marks on \([Z,2Z]\), followed by integration by parts on the integer cells. The discrepancy from the octave average is \(o(Z)\), as follows by comparing it with the average up to \(2Z\). The pinned estimates are uniform in binary marks and extend to real marks in \([-1,1]\) by integration of threshold indicators, then to complex marks by real and imaginary parts. [PR200, macroscopic rigidity §1](https://github.com/GettysburgResearch/collatz/blob/39918be724038ac550d77c7fc95d17e05251dfc6/research/regularity-rigidity-20261124/continuation/MACROSCOPIC_RIGIDITY.md)

For large \(|t|\), the moving-band theorem of PR219 bounds the sum of squared nonzero integer Fourier coefficients of \(u\mapsto f(\lfloor Z2^u\rfloor)\) in a band \(k\le |\ell|\le K\) uniformly in \(Z\) and \(f\). Taking \(k=K\) gives a uniform \(o_{|\ell|\to\infty}(1)\) bound for individual coefficients. Subtracting \(A_Z(f)\) does not change any nonzero integer mode. Let \(\ell\) be the nearest integer to \(t\log2/(2\pi)\). The residual multiplier
\[
 u\longmapsto 2^u\exp[-i(t\log2-2\pi\ell)u]
\]
has uniformly bounded total variation on the circle, including its possible jump at the seam. It is uniformly approximable in \(L^1\), to any prescribed error, by trigonometric polynomials with a fixed frequency cutoff and uniformly bounded coefficients. For example Fejér convolution has \(L^1\) error \(O(\log J/J)\) for this bounded-variation class. The profile has bounded supremum norm, and only finitely many shifts of the large integer mode remain. This proves (3) for continuous frequencies, even above the ordinary discrete sampling scale. The estimate needs PR219's signed native joint parity-count and terminal-state input, stronger than approximate doubling and tripling alone. [PR219, moving-band energy, equation (1) and its source gates](https://github.com/GettysburgResearch/collatz/blob/b1f2276c45218b0a05a6c4c0e413fec1e4e4dd46/research/astra-wild-nine-hour-20261128/dynamics/MOVING_BAND_ENERGY.md)

## 2. Boundedly many exceptional frequency intervals for the shorter polynomial

Split \(\mathcal P\) into dyadic prime blocks \(P<p\le2P\), inserting zero weights at the two band endpoints. Set \(Q=Y/P\) (the larger factor scale) and
\[
 B(t)=(\log P)\sum_{P<p\le2P} v_p p^{-1-it},\qquad
 C(t)=\kappa_Q\sum_{Q/4<q\le4Q}w_q q^{-1-it}.                        \tag{4}
\]
For prime \(q\) take \(\kappa_Q=\log Q\); for unrestricted integer \(q\) take \(\kappa_Q=1\). Always \(|B|,|C|\ll1\) by the elementary prime upper bound in dyadic intervals.

For each fixed \(\delta>0\), the set \(\{|t|\le Y^2:|B(t)|>\delta\}\) lies in a bounded number of intervals of bounded total length, both bounds depending on \(\delta,a,b\) only. To see this, use the Hilbert space of prime-indexed vectors with weights \((\log P)/p\) on the **entire** dyadic block. Both the vector of weights \(v_p\) and the characters \(p^{it}\) have norm bounded by an absolute constant \(C_0\). Inner products of two characters are the unweighted sum
\[
 (\log P)\sum_{P<p\le2P}p^{-1-i(t-t')}.
\]
For any \(\varepsilon>0\), there is \(A(\varepsilon)\) so that its absolute value is at most \(\varepsilon\) uniformly for \(A(\varepsilon)\le|t-t'|\le2Y^2\) and \(Y\) large. For \(|u|=|t-t'|\le L^6\), the quantitative PNT with the de la Vallée Poussin remainder replaces the normalized sum by the integral with density \(dx/\log x\), with error \(O((1+L^6)(\log P)^C e^{-c\sqrt{\log P}})=o(1)\). In log coordinates that integral is \(O(1/|u|)\) by one integration by parts, uniformly in \(P\). At \(|u|\ge L^6\), use Jain's Lemma 2.6 with ambient parameter \(3Y^2\). Its bound before normalization is
\[
 \ll \exp[-c(\log P)L^{-2/3}(\log L)^{-1/3}]+L^3/(1+|u|).
\]
The lemma's size threshold is satisfied uniformly since \(a>2/3\). Multiplying by \(\log P\ll L\) still gives \(o(1)\).

For \(m\) exceptional frequencies separated by at least \(A(\varepsilon)\), the character vectors have Gram matrix with operator norm at most \(C_0^2+(m-1)\varepsilon\), by its absolute row sums. Hence \(m\delta^2\le C_0^2(C_0^2+m\varepsilon)\). Taking \(\varepsilon<\delta^2/(2C_0^2)\) bounds \(m\). A maximal separated subset covers the whole exceptional set by intervals of radius \(A(\varepsilon)\). This step applies the unweighted prime estimate solely to inner products, preserving arbitrary \(v_p\). [S. Jain, Lemma 2.6](https://arxiv.org/pdf/2502.10530)

## 3. Uniform second moment for the longer weighted polynomial

For \(U\ge1\) one has
\[
 \int_{-U}^{U}|C(t)|^2\,dt\ \ll\ 1+U\kappa_Q/Q.                       \tag{5}
\]
In each of the four dyadic \(q\)-blocks apply the sparse Dirichlet-polynomial mean value bound (Jain, Lemma 2.2). This gives \(O(U\sum |a_q|^2)\) and \(O(U\sum_{1\le j\ll Q/U}\sum_q |a_q a_{q+j}|)\), where \(a_q=\kappa_Qw_q/q\). Sum the four bounds using Cauchy–Schwarz. The diagonal is \(O(U\kappa_Q/Q)\). For unrestricted \(q\) the off-diagonal is \(O(1)\) by counting integers. For primes, use the unconditional upper-bound sieve for prime pairs, \(\#\{q\asymp Q:q,q+j\text{ prime}\}\ll Q\mathfrak S(j)/(\log Q)^2\) for positive \(j\ll Q/U\), with \(\sum_{j\le J}\mathfrak S(j)\ll J\). For bounded \(U\) the direct supremum bound suffices; for larger \(U\) the shifts are smaller than the left endpoint of the dyadic \(q\)-block as required by the cited version. Odd shifts contribute zero here for large \(Q\). The two normalization logarithms cancel. This gives (5), including arbitrary signed or complex weights. The estimate is an upper second moment and requires no asymptotic for primes in almost all short intervals. [Jain, Lemma 2.2](https://arxiv.org/pdf/2502.10530) · [N. Evans, *Correlations of almost primes*, Lemma 2.1](https://doi.org/10.1017/S0305004122000251)

Choose \(b<c<1,\ H=\exp(L^c),\ h=H/Y\). The Fourier multiplier of the multiplicative interval smoothing used below has absolute value \(|K_h(t)|=|(e^{iht}-1)/(iht)|\ll\min(1,(h|t|)^{-1})\). Equation (5) up to \(1/h\) and dyadic summation above it yield
\[
 \int_{\mathbb R}|C(t)K_h(t)|^2dt
   \ll 1+\kappa_Q/(hQ)=1+P\kappa_Q/H=O(1).                            \tag{6}
\]

## 4. Pair the product convolution with the exact ordinary log profile

Give each pair \(p,q\) in (4) coefficient \(c_{pq}=(\log P)\kappa_Q v_pw_q\), *summing* coefficients of different presentations of the same integer when the cofactor is unrestricted. Define
\[
 S_h(x)=h^{-1}\sum_{x<s\le e^h x} c_s/s .
\]
Its Mellin transform is \(B(t)C(t)\) times the normalized interval multiplier, up to the sign convention on that multiplier. Plancherel and (3),(6) control
\[
 \left|\int_0^\infty W_Y(x)S_h(x)\,{dx\over x}\right|=o(1)           \tag{7}
\]
uniformly in both weights, the block and the allowed mark. Indeed on \(|t|\le Y^2,\ |B|\le\delta\) the integrand's absolute integral is \(O(\delta)\) by Cauchy–Schwarz. On the exceptional intervals it is \(o_\delta(1)\) by (3), the bounded total length and the bounded suprema of the two polynomials. For \(|t|>Y^2\), the bounded suprema and \(\int_{|t|>Y^2}|K_h(t)|^2dt\ll1/(h^2Y^2)=H^{-2}\) give an \(O(1/H)\) error against \(\|\widehat W_Y\|_2\). Fix \(\delta\) first and then let it decrease. Conjugation or reversal of any Fourier variable is immaterial to these absolute estimates.

To recover the point samples we use the actual counted-fusion input of PR146 and A's sparse transfer. Write \(t_0=\lfloor(\log_2 Y)/4\rfloor,\ R=2^{t_0}\). For every fixed shift \(e\ge0\), all but \(O(R\sqrt{(1+\log(1+e))/t_0})\) residues modulo \(R\) guarantee a same-clock meeting of \(n,n+e\) by \(t_0\) on all positive lifts. In each residue of \(s\bmod R\), the number of admissible pairs with \(Y/2\le s=pq\le3Y\) is
\[
 \ll {Y\over R(\log P)\kappa_Q}.                                       \tag{8}
\]
For prime \(q\), the nonunit residues contribute zero. For each fixed odd \(p\) solve for the residue of \(q\) and apply Brun–Titchmarsh, since \(\log(Y/(pR))\asymp\log Q\) and \(\varphi(R)=R/2\). Sum \(1/p\ll1/\log P\) over the block. For integer \(q\), the corresponding single-residue count is \(O(Y/(pR)+1)\); the sum of the unit errors is absorbed since \(P=Y^{o(1)}\). This proof counts representations when there is more than one. [PR146, growing additive gaps and the complete binary cylinders](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md) · [Montgomery–Vaughan, *The large sieve*](https://doi.org/10.1112/S0025579300004708)

In (7) the pair \(s=pq\) is integrated over \(se^{-h}\le x<s\), intersected with \([Y,2Y]\), with kernel \(1/(Yhs)\) multiplying \(f(\lfloor Dx\rfloor)-A_{DY}\). For interior \(s\) the total mass is \(Y^{-1}(1-e^{-h})/h=(1+O(h))/Y\). On the cell where \(e=Ds-\lfloor Dx\rfloor\), the integration length in \(x\) is at most \(1/D\), and \(0\le e\le4DH+2\). For any fixed \(e\), a disagreement \(f(Ds-e)\ne f(Ds)\) can occur only on failing residual classes of \(s\), since \(D\) is odd. Use (8) on those classes, bound each pair coefficient by \((\log P)\kappa_Q\), and sum the \(O(DH)\) cells with kernel \(O(1/(YHD))\) after their lengths. The total normalized error is
\[
 \ll \sqrt{(1+\log(2+DH))/t_0}=o(1).
\]
Both boundary strips have \(O(H+1)\) possible \(s\). Each \(s\asymp Y\) has at most \(O(L/\log P)\) small prime divisors from the block, each contributing at most \((\log P)\kappa_Q\), so their combined normalized cost is \(O((H+1)L^2/Y)=o(1)\). Endpoint conventions have the same bound. All relevant larger factors \(q\) are in \((Q/4,4Q]\) for \(s\in(Y,2Y]\). By (7) this proves the uniform per-block estimate
\[
 {(\log P)\kappa_Q\over Y}
 \sum_{\substack{Y<pq\le2Y\\p\text{ in the block}}}
 v_p w_q [f(Dpq)-A_{DY}(f)] =o(1).                                   \tag{9}
\]
Zeros on truncated small-prime blocks can be part of \(v_p\).

Summing (9), use \(\sum_P1/\log P\asymp_{a,b}\log L\) on the dyadic block indices and \(\log Q\sim L\) uniformly. This proves (1). The unweighted pair count follows by summing the PNT estimate \(\#\{Y/p<q\le2Y/p\}\sim Y/(pL)\) over the small primes and applying Mertens. It is compared with Landau's ordinary squarefree semiprime asymptotic. For two factor color partitions, apply (1) to each rectangle defined by one color from each partition, summing over the fixed finite collection. Centering at the actual semiprime product mean is permitted since \(v=w=1\) in (1) compares it to the ordinary octave mean with error \(o(1)\).

**Finite product tables.** Fix \(0<\rho<\sqrt2-1\), choose any \(P\) with \([P,(1+\rho)P]\) fully inside the small-prime band, and take independent uniform primes \(p_i\in(P,(1+\rho)P]\), \(q_j\in(Q,(1+\rho)Q]\), \(Q=Y/P\). All entries \(p_iq_j\) lie in \((Y,2Y]\). Fix finite numbers of rows and columns and prescribe one invariant binary mark and one requested bit at each entry, allowing different component marks. Then the probability that the entire table has the prescribed pattern equals the product of the corresponding ordinary octave bit probabilities, up to \(o(1)\) uniform in \(P\) and the chosen marks. One may use unrestricted integer \(q_j\) as well. To prove this, restrict (9) by inserting the two interval masks into the factor weights; at most two dyadic blocks cover the selected \(p\)-interval. The PNT (or an integer count for \(q\)) shows that the number of selected pairs is comparable to the block mass \(Y/[(\log P)\kappa_Q]\). Thus the centered mark or its complement at any entry has mean \(o(1)\) against any two separate 1-bounded tests of its row and its column. Telescope the finite product one entry at a time. After freezing all row and column inputs except the selected two, every other factor in this error term depends on at most one of the two free inputs. They supply exactly two bounded test weights, so each telescoping error is \(o(1)\). In particular the four actual marks at the corners of a multiplicative rectangle sample independently in this sense, despite the exact identity \((p_1q_1)(p_2q_2)=(p_1q_2)(p_2q_1)\). Distinct rows and columns can be required at a vanishing sampling cost.

## 5. A global conclusion via the ordinary cofactor

For arbitrary integers \(q\), summing (9) instead gives
\[
 Y^{-1}\sum_{\substack{Y<pq\le2Y\\p\in\mathcal P}}v_p w_q
       [f(Dpq)-A_{DY}(f)]=o(\log L).                                  \tag{10}
\]
Let \(G\) be any 1-bounded multiplicative function, and set \(v_p=G(p)\), \(w_q=G(q)\). The pairs with \(p\mid q\) cost \(O(\sum_{p\in\mathcal P}p^{-2}+\#\mathcal P/Y)=o(1)\) after normalization by \(Y\), allowing the difference between the two bounded weights. All remaining products equal \(G(pq)\). Put
\(\lambda=\sum_{p\in\mathcal P}1/p\sim(b-a)\log L\) and \(V(n)=\#\{p\in\mathcal P:p\mid n\}\).
On the uniform ordinary octave, \(\mathbb E V=\lambda+o(1)\) and \(\mathbb E(V-\lambda)^2\ll\lambda+o(1)\). To verify these bounds sum the elementary divisibility proportions \(1/p+O(1/Y)\) and \(1/(pp')+O(1/Y)\) for distinct primes. The combined rounding error is at most \(O((\#\mathcal P)^2/Y+\lambda\#\mathcal P/Y)=o(1)\). Cauchy–Schwarz gives \(\mathbb E|V/\lambda-1|=o(1)\). Dividing (10) by \(\lambda\) and removing this multiplicity proves (2).

For example, a bounded multiplicative classifier, even chosen separately at each scale, cannot have nonzero limiting covariance with the genuine centered basin bit. Formula (1) also controls any fixed finite sum of products of separate factor tests. Conditional on positive predecessor density at 1 and at an odd unit on a nonconvergent orbit, a nontrivial standard basin has variance bounded below on octaves once one uses the macroscopic subinterval discrepancy. A factor-bit truth table achieving vanishing error for that basin, or a genuine finite-complexity multiplicative predictor with nonvanishing covariance, would therefore settle convergence under these inputs. No such predictor is presently constructed.

**Many simultaneous missed factor orbits on ordinary integers.** Suppose Collatz fails and use the reported fixed-target predecessor lower densities. For the standard basin bit \(f\) there is \(\gamma>0\) such that both colors have proportion at least \(\gamma\) on every sufficiently large ordinary octave. Indeed the lower densities for 1 and a nonconvergent unit give both colors up to \(2X\), and PR200's interval discrepancy transfers this to \((X,2X]\). Fix \(D=1\). Let
\[
 M_Y(n)=\#\{p\in\mathcal P:p\mid n,\quad f(p)=f(n/p)\ne f(n)\}.
\]
For each \(p\), at least a fraction \(\gamma-o(1)\) of integers \(q\in(Y/p,2Y/p]\) have \(f(q)=f(p)\), uniformly since \(Y/p\to\infty\). This also holds at noninteger octave endpoints by a two-endpoint rounding error. The total number of such incidences is at least \((\gamma-o(1))Y\lambda\). Split into the two common colors. In (10) use their indicators separately for the prime and cofactor weights. On each rectangle the product has the opposite color with fraction given by its corresponding ordinary octave fraction, up to additive \(o(Y\lambda)\) in the count. Consequently
\[
   Y^{-1}\sum_{Y<n\le2Y}M_Y(n)\ \ge\ (\gamma^2-o(1))\lambda .
\]
Moreover \(M_Y(n)\le V(n)\), and \(\mathbb E[V1_{V>2\lambda}]=o(\lambda)\) by the preceding variance estimate. On the remaining set \(M_Y\le2\lambda\). It follows, for example, that for every sufficiently large \(Y\), at least \(\gamma^2Y/8\) ordinary integers \(n\in(Y,2Y]\) satisfy \(M_Y(n)\ge\gamma^2\lambda/2\). Each such \(n\) has \(\gg_\gamma\log\log Y\) distinct factorizations in which **neither factor's ordinary forward orbit meets the product's orbit**. The factors on the opposite color need not themselves meet. This is a lower natural-density obstruction in every octave. An upper bound contradicting this abundance for actual missed-factor pairs would rule out a counterexample. It remains open.

## 6. Why the specifically native Mellin input matters

There is an explicit screen that fails if (3) is removed. Let \(k\to\infty\) run through continued-fraction denominators of \(\log_2 3\), take \(\log Y=k^2\), and set \(F_k(n)=\exp(2\pi i k\log_2 n)\). Doubling is exact, the tripling error is \(O(1/k)\), adjacent differences are \(O(k/n)\), and the primitive discrepancy on every octave of size \(Z\) in any of the three factor/product bands is \(O(1/k+k/Z)\) after normalization. The two shell tests used in the additive nilsequence proof consequently hold at all three scales. Yet \(F_k(pq)\overline{F_k(p)F_k(q)}=1\) identically. The ordinary odd shortcut equations fail for this example, and its log-height profile retains a single large Mellin mode. Source-qualified PR219 rules out such concentration for the actual component marks. Its genuine one-defective-edge visit-5 observable still has two positive-density colors, so (1)–(2) themselves allow nontrivial color variance. Full Collatz remains **OPEN**.

**Verification scope.** Analytic assertions here are written arguments. Both ordinary and optimized Python reproduced 19,425 finite sample-point checks, 9,016 prime divisor presentations and 884 cases with a repeated prime. A synthetic XOR table has zero separate-factor covariance and joint signed rectangle covariance −1/2. These checks distinguish the two statistical tests and verify elementary incidence bookkeeping. The ordinary proof uses classical prime estimates and the pinned Collatz inputs. No Lean compilation of the asymptotic statements is claimed.
