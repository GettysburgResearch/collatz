# Near-equal prime factors on actual first-passage paths

**SOURCE-QUALIFIED written theorem using ordinary RH.** Fix \(0<b<1\). There is a constant \(C\) such that the squarefree semiprimes
\[
 {\cal E}_b=\{pq:p<q\text{ primes},\quad
          q-p\le C\sqrt{pq}\exp[-(\log(pq))^b]\}                      \tag{1}
\]
form a sufficient family for ordinary Collatz convergence. If any orbit misses one then a positive proportion of this family misses one in every sufficiently large octave. The sources can be chosen in disjoint clusters of pairwise coprime products, with a common early physical endpoint and odd grade and with a prescribed first landing. The same method supplies clusters of actual primes. For a fixed first-landing threshold the exponent saving in the factor gap can even be a small fixed power, depending on the threshold.

The arithmetic argument below is conditional on the conventional Riemann hypothesis for \(\zeta\). As of this pass MIT's verification file reports a standard-axiom Lean proof of this exact hypothesis at the pinned ShortGRH release. We use it as an externally reported input; we have not built that Lean project locally. The written ordinary Collatz inputs, Weaver 12 and counted binary fusion, remain separate. Neither the prime-sampling argument nor the Collatz asymptotics below have been Lean-compiled. [MIT verification record](https://math.mit.edu/~drew/shortgrh/) · [Pinned ShortGRH source 72fead102f663d5c7a407964a13dc0cf9d977207](https://github.com/lsernau/grh-lean/tree/72fead102f663d5c7a407964a13dc0cf9d977207)

## 1. A small-window prime product theorem under RH

Take \(I=(X,2X]\), \(L=\log(2X)\) and \(P=\sqrt X\). For
\[
  X^{-1/32}\le\Delta\le 1/100,\qquad H=\Delta^{-4}L^{10},
                                                                    \tag{2}
\]
the following holds for all sufficiently large \(X\), with absolute constants. Outside \(O(X(L^{-4}+H/X))\) integer centers \(m\in I\), the interval \([m-3H-2,m]\) contains
\[
                     \gg H\Delta/L^2                                \tag{3}
\]
distinct \(p q\in I\), where \(p<q\) are primes and
\[
             c\Delta\sqrt{pq}\le q-p\le C_0\Delta\sqrt{pq}.          \tag{4}
\]
An absolute fixed subinterval of allowable \(\Delta\)'s suffices for a comparable-factor version. The proof below also works with \(\Delta\) decreasing at a subpower or sufficiently small fixed-power rate. The least prime factor of every selected product is \(\gg\sqrt X\).

**Smoothed prime block.** With \(v\) in a fixed compact interval, fix a nonnegative \(C^\infty_c((-1,1))\) bump \(a\) of positive integral and put \(b_0(u)=a((u-v)/\Delta)\). A second allowed bump is any fixed smooth compactly supported function. Write \(\widehat b_0(t)=\int b_0(u)e^{-itu}\,du\). Under ordinary RH, uniformly for \(|t|\le X^2\) in (2),
\[
 B_{P,b_0}(t):=\sum_{p}\frac{\log p}{p} b_0(\log(p/P))
                e^{-it\log(p/P)}
       =\widehat b_0(t)+O(P^{-1/2}L^2).                              \tag{5}
\]
Indeed apply the smoothed explicit formula first with von Mangoldt weights. The pole at 1 gives exactly \(\widehat b_0(t)\). A zero \(\rho=1/2+i\gamma\) contributes, up to sign,
\[
 P^{\rho-1}\int b_0(u)e^{-u/2} e^{-i(t-\gamma)u}\,du .
\]
After \(u=v+\Delta z\) the integral is \(O_A(\Delta(1+\Delta|t-\gamma|)^{-A})\) for every fixed \(A\). The zero count in a unit interval at \(\gamma\) is \(O(\log(2+|\gamma|))\) including multiplicities. Summing the decaying kernel gives \(O(\log(2+|t|+\Delta^{-1}))=O(L)\) before the \(P^{-1/2}\) factor, uniformly in the bump center. The trivial zero terms are \(O(P^{-3})\), since all \(u\) stay in a fixed compact set. Removing powers \(p^k\), \(k\ge2\), costs \(O(P^{-1/2}\log^2 P)\) even on the whole fixed compact block. This proves (5). In particular the loss is uniform as the bump narrows. The global supremum of the prime polynomial is \(O(1)\) by Chebyshev. [Smoothed explicit formula, B. Green's *Prime numbers*, §7](https://people.maths.ox.ac.uk/greenbj/papers/primenumbers.pdf)

**Mean square after taking a product.** Use \(P=\sqrt X\) for both factors, let \(h=H/X\), and let \(c_0\in C^\infty_c((-3,3))\) be nonnegative and identically one on \([-1,2]\). Denote its corresponding prime polynomial by \(C_P\). The average on a log interval of length \(h\) has Fourier multiplier \(K_h(t)\) with \(|K_h(t)|\le\min(1,2/(h|t|))\). We use
\[
 \|C_PK_h\|_2^2\ll L(1+P/H).                                       \tag{6}
\]
For example the ordinary Dirichlet-polynomial mean value bound gives \(\int_{-U}^U|C_P|^2\ll(U+P)\sum_{q\asymp P}(\log q/q)^2\ll(U+P)L/P\). It applies to the fixed compact range after changing the constant. Sum the intervals above \(1/h\) dyadically with the square of the multiplier. This proves (6), without needing a prime-pair estimate. Alternatively the elementary mean-square bound \(O((U+P\log P)\sum|a_q|^2)\) follows by integrating each pair and summing \(1/|q-q'|\) by \(2|a_qa_{q'}|\le |a_q|^2+|a_{q'}|^2\); this costs one additional \(O(L^2)\) term in (6) and leaves the estimates below unchanged at (2). The same bounds apply when \(C_P\) has an extra arbitrary 1-bounded factor weight, although the positive local minorant below takes unweighted primes.
On the \(u=\log(x/X)\) line, let \(S(u)\) be the density of the product of the two prime measures smoothed by the one-sided log interval of length \(h\):
\[
 S(u)=\frac1h\sum_{u-h<\log(pq/X)\le u}
        \frac{\log p\log q}{pq}\, b_0(\log(p/P))\,c_0(\log(q/P)).
\]
Its Fourier transform is \(B_{P,b_0} C_P K_h\), up to a harmless convention for \(K_h\). Set \(S_0=(b_0*c_0)*k_h\), where \(k_h=h^{-1}{\bf1}_{[0,h]}\). On \(|t|\le X^2\), first replace \(B_{P,b_0}\) by \(\widehat b_0\) using (5)–(6), then replace \(C_P\) by \(\widehat c_0\) using (5) and \(\|\widehat b_0\|_2=O(1)\). For \(|t|>X^2\) all unsmoothed transforms have supremum \(O(1)\), and \(\|K_h1_{|t|>X^2}\|_2\ll 1/H\). Plancherel yields
\[
        \|S-S_0\|_2^2\ll L^5(P^{-1}+H^{-1})+H^{-2}.                 \tag{7}
\]
The elementary mean-square alternative above adds \(O(L^6/P)\), equally adequate. This step estimates an actual smoothed counting function. An upper bound for a single Fourier mode would not suffice.

**Factor gap and integer centers.** Partition \([0,\log 2]\) into \(O(1/\Delta)\) cells of width at most \(\Delta\), say width between \(\Delta/2\) and \(\Delta\). On a cell centered at \(u_0\), choose \(v=u_0/2-4\Delta\). If \(u\) belongs to that cell and \(u-h<\log(pq/X)\le u\), every pair in the support of the bumps has
\[
 \log(p/P)=u_0/2-4\Delta+O(\Delta),\qquad
 \log(q/P)=u_0/2+4\Delta+O(3\Delta/2+h).
\]
Here \(h=o(\Delta)\) uniformly in (2). In particular \(q>p\), the gap satisfies (4) with absolute constants, and unique factorization makes every counted product distinct. For all \(u\) in the cell, the broad bump is one throughout the continuum convolution, even after smoothing. Thus \(S_0(u)=\int b_0\gg\Delta\). By Chebyshev's inequality, (7) and summation over the cells, the fraction of real \(x\in I\) with insufficient \(S\) is
\[
  \ll \Delta^{-3}\big[L^5(P^{-1}+H^{-1})+H^{-2}\big]\ll L^{-4}.
\]
The Jacobian \(dx=Xe^u\,du\asymp X\,du\) is uniform on the octave. Each pair before smoothing has weight \(O(L^2/X)\), so a good \(x\) has \(\gg H\Delta/L^2\) distinct products in \((xe^{-h},x]\). A good point in \([m,m+1)\) places its products in \([m-3H-2,m]\), independent of which log cell supplied it. Only \(O(XL^{-4})\) whole integer cells can lack a good point. Discard \(O(H+1)\) centers at the lower endpoint to keep all products in \(I\). This proves (3).

## 2. Sparse counts in each original binary cylinder

Set \(S_{X,\Delta}=\{pq\in I:p<q,\ q-p\le C_0\Delta\sqrt{pq}\}\), with prime factors; retaining only the lower-and-upper gap subfamily (4) can only decrease the upper bound. For \(R=2^t\le X^{1/4}\) and every residue \(r\bmod R\),
\[
                 \#\{n\in S_{X,\Delta}:n\equiv r\bmod R\}
                        \ll {\Delta X\over R L^2}.                     \tag{8}
\]
Partition the log-product octave again into cells of width comparable to \(\Delta\). In one cell the allowed smaller primes \(p\) lie in an interval of length \(O(\Delta P)\) at size \(\asymp P\), by the gap condition. This follows, for example, from \(\log(q/p)=O(\Delta)\), with constants depending only on \(C_0\). Under (2), Brun–Titchmarsh at modulus one bounds their number by \(O(\Delta P/L)\). For each such \(p\), the product cell forces the prime \(q\) into an interval of length \(O(\Delta P)\) in the residue \(r/p\bmod R\). Increase the length to a fixed positive constant times \(\Delta P\) whenever necessary. The short-interval Brun–Titchmarsh bound gives \(O(\Delta P/(RL))\), because \(\Delta P/R\ge X^{7/32}\). A nonunit residue contributes zero. Multiply the bounds and sum over \(O(1/\Delta)\) cells to get (8). The modulus imposes only one condition on the product; no independence of the two prime residues and no prime number theorem in these progressions has been used. [Montgomery and Vaughan, short-interval Brun–Titchmarsh](https://doi.org/10.1112/S0025579300004708)

## 3. Common clocks, moving first landings, and convergence tests

Apply the sparse counted-merger transfer in the companion §1 with \(D=\Delta/L^2\), window \(3H+2\), (3) and (8). Except for
\[
   O\!\left(X[L^{-4}+H/X+\sqrt{(1+\log H)/t}]\right)               \tag{9}
\]
integer centers, at least \(cH\Delta/L^2\) near-equal prime products in the short window have exactly the same \(T^t\) and odd grade as the center itself. All are pairwise coprime, since the window is shorter than any of their prime factors throughout (2). This statement applies to every \(1\le t\le\frac14\log_2X\) with the displayed exceptional bound. [Sparse transfer and first-landing proof](ROUGH_TWO_FACTOR_PREDECESSORS.md)

Choose \(K\) sufficiently large and \(t=\lceil K M^2(1+\log H)\rceil\). For every
\[
                   1\le M\le c_1\sqrt{L/(1+\log H)}                 \tag{10}
\]
with \(c_1\) sufficiently small, the deadline is permitted, and the exceptional count is smaller than half the \(cX/M\) folded first-landing centers of Weaver 12 Theorem 14. The absolute \(O(H/X+L^{-4})\) terms in (9) are negligible uniformly in (10). Consequently **each** odd \(a\le M\) prime to three has
\[
                   \gg {\Delta X\over M L^2}                         \tag{11}
\]
distinct near-equal \(pq\in I\) whose first odd state at most \(M\) is exactly \(a\), with the physical and odd clock windows (2) of the companion. There are \(\gg X/(MH)\) disjoint intervals supplying clusters as above for that atom. The exceptional set is common to all \(a\) for the fixed \(X,M,\Delta,t\). These estimates meet the actual diagonal with a specified positive first passage. They assert a lower bound at the indicated sparse counting scale without giving an asymptotic distribution of both factors' marks. [Weaver 12, equations (40)–(41)](https://rstation.ai/problems/collatz/papers/12)

For \(\Delta=\exp(-L^b)\) with \(0<b<1\), (2) holds eventually and \(H=\exp(4L^b)L^{10}\). Thus \(M\ll_b L^{(1-b)/2}\) is allowed with a sufficiently small constant. The ratios \(\exp(-(\log n)^b)/\Delta\) for \(n\in I\) tend uniformly to one. With an absolute \(C\) larger than \(2C_0\) all the products in (11) lie in (1). Conversely, (8) with modulus two and an enlarged gap constant shows that the whole test family in \(I\) has \(O_b(X\Delta/L^2)\) members. This upper bound sums to \(O_b(Y\exp(-(\log Y)^b)/\log^2Y)\) through \(Y\): below \(\sqrt Y\) use the trivial bound, while on the larger octaves the variation of \(u^b\) in log scale has derivative \(o(1)\), so the dyadic sum decreases geometrically backwards. If a source fails to converge, choose a fixed odd unit \(a\) on its orbit and set \(M=a\). All first-landing sources in (11) then fail. The upper relative density of convergence on \({\cal E}_b\) is strictly below one. This proves the reduction, including its every-octave form.

For a fixed \(M\), choose instead \(\Delta=X^{-\eta}\) for any sufficiently small fixed \(0<\eta\le c_2/M^2\). Then \(H=X^{4\eta}L^{10}\), and (10) still holds for all large \(X\) upon choosing the absolute \(c_2\) small. Equation (11) supplies \(\gg X^{1-\eta}/(M L^2)\) actual \(pq\) for each atom with \(q-p\asymp X^{1/2-\eta}\), in every sufficiently large octave. The exponent allowed by this fixed-power conclusion depends on the target threshold. It does not give a common fixed \(\eta>0\) covering all thresholds. With a sufficiently small fixed \(\Delta\) instead, (11) gives \(\gg X/(M L^2)\) comparable-factor sources for \(M\ll\sqrt{L/\log L}\).

## 4. Genuine prime pooling under the same RH input

Take \(H_1=L^{10}\) and \(P_1=X\) in the smooth explicit formula (5), with a fixed nonnegative bump identically one on a neighborhood of \([0,\log 2]\). For the single prime measure, Plancherel gives squared \(L^2\) error \(O(L^4/H_1+H_1^{-2})\) after smoothing on log length \(h_1=H_1/X\): below \(X^2\) use \(X^{-1/2}L^2\) times \(\|K_{h_1}\|_2=O(h_1^{-1/2})\), and above it use the same bounded-supremum tail as in (7). The continuum density is one throughout the octave for large \(X\). Hence all but \(O(X L^{-6}+H_1)\) integer centers have \(\gg H_1/L\) primes in \([m-3H_1-2,m]\cap I\). This deliberately uses a nonoptimal log exponent. The classical sharper prime input is Selberg's theorem under RH, with the fixed-length variance form in Saffari–Vaughan, Lemma 6. [Saffari–Vaughan, *On the fractional parts of x/n and related sequences II*, §6](https://www.numdam.org/article/AIF_1977__27_2_1_0.pdf)

Brun–Titchmarsh gives \(O(X/(RL))\) primes per binary residue. The same counted transfer now gives \(\gg H_1/L\) **distinct actual primes** with exact common grade and clock at all but \(O(X[L^{-6}+H_1/X+\sqrt{\log L/t}])\) centers. Equations (2)–(3) of the companion hold for moving first-landing atoms with \(\gg X/(ML)\) prime sources. The clock for pooling can again be taken \(O(M^2\log L)\). Prime supply for a *fixed* target and prime convergence sufficiency under RH were known: Paper 233 records Paper 221's GRH result, gives an ordinary-RH prime comparison for products, and credits Paper 209 on consecutive primes. Our additions are the simultaneous short-window pools with physical and grade equality, the moving first-landing atoms with both clocks, and the near-equal prime products. [Paper 233, §2 and prime comparison](https://rstation.ai/problems/collatz/papers/233) · [Paper 209](https://rstation.ai/problems/collatz/papers/209) · [Paper 221](https://rstation.ai/problems/collatz/papers/221)

A separate recent balanced-semiprime result under RH obtains an explicit interval above **every** sufficiently large \(x\), with a much longer interval than here; it has a different exceptional-center quantifier. The PR217 reduction used exact semiprimes with logarithmic smaller factor, and the present pass's RH-free polynomially rough \(P_2\) theorem allows primes as well. [Balanced semiprimes in short intervals under RH](https://hexagonmath.org/pdf/2611.00808v1) · [PR217 sparse family](https://github.com/GettysburgResearch/collatz/blob/3d700eaf6aac6617cab81b59cbeb8f75c5d38aaf/research/astra-collision-factor-bridge-20261128/SEMIPRIME_SUFFICIENCY.md) · [RH-free results](ROUGH_TWO_FACTOR_PREDECESSORS.md)

**Remaining global question.** No estimate here proves that the primes in a cluster reach one, or that the orbit of either near-equal factor meets its product's orbit. Both factors and their difference can still grow without bound. A sufficient extra input is an upper bound smaller than (11) for nonconvergent near-equal products in some fixed test family (1), for infinitely many octaves. No such bound has been established.
