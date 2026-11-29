# Native component marks at semiprimes with an arbitrary marked smaller prime

**PROPOSED, source-qualified written theorem.** All number-theory estimates below are unconditional. For Collatz the proof imports the counted pair-fusion estimate of Leen. The native shortcut is \(T(2n)=n,\ T(2n+1)=3n+2\). A component mark \(f\) is a function on positive integers, real with \(|f|\le1\), satisfying \(f(Tn)=f(n)\). Write \(A_Z(f)=Z^{-1}\sum_{Z<n\le2Z}f(n)\) for integer \(Z\).

Fix \(2/3<a<b<1\), put \(L=\log Y\), and let \(\mathcal P_Y\) consist of the primes in \((\exp(L^a),\exp(L^b)]\). Let \(D\) be odd and positive, and let \(\log D\le \eta(Y)L\) with any fixed function \(\eta(Y)\to0\). Uniformly over all such \(D\), all component marks \(f\), and all complex numbers \(|v_p|\le1\), one has
\[
 \frac1Y\sum_{\substack{Y<pq\le2Y\\p\in\mathcal P_Y,\ q\ {\rm prime}}}
          v_p f(Dpq)
 =
 \frac{A_{DY}(f)}{L}\sum_{p\in\mathcal P_Y}\frac{v_p}{p}
       +o_{a,b,\eta}\left(\frac{\log L}{L}\right).                    \tag{1}
\]
Here \(Y\) tends to infinity through integers. The weights, marks and odd multiplier may all change with \(Y\). The prime \(q\) is larger than \(p\) throughout for large \(Y\).

Taking \(D=1\), this family contains an asymptotic fraction \(b-a\) of the squarefree semiprimes in the octave. Under uniform sampling in this family, the product mark and an arbitrary bounded statistic of the smaller prime factorize to additive error \(o(1)\). For a Boolean product mark, the joint law of its bit and the *exact smaller prime* differs in total variation by \(o(1)\) from their product law. Indeed, taking the sign of each individual signed discrepancy in (1) bounds the sum of the absolute errors. Applying (1) to \(f=1\) controls the actual smaller-prime marginal. No limiting prime marginal is required. For one \(p\) the absolute error in (1) is too large for a relative conclusion.

Mertens' theorem gives \(\sum_{p\in\mathcal P_Y}1/p=(b-a)\log L+O(1)\), and Landau's asymptotic gives \(Y\log L/L\) squarefree semiprimes in the octave. Thus a counterexample component of positive ordinary density remains visible, with its ordinary density and independently of the indicated smaller-factor weights. Positivity of a specified predecessor set and existence of a limiting ordinary mean are separate inputs when invoked.

## Arithmetic smoothing

Choose \(b<c<1\) and \(1-a<\sigma<1/3\). Set \(H=\exp(L^c)\), \(h=H/Y\), \(V=\exp(L^\sigma)\), and \(d=V^{-3}\). Partition the smaller-prime range by dyadic intervals \((P,2P]\), retaining its original endpoints by setting weights zero. In one such interval use
\[
 B(t)=\sum_{p\sim P}v_p p^{-1-it},\qquad
 C(t)=\sum_{Y/(4P)<q\le 4Y/P}q^{-1-it},\qquad
 B(t)C(t)=\sum_s c_s s^{-1-it}.
\]
The \(q\) sum is over primes and splits into four complete dyadic intervals. On the range of interest \(c_s\) is exactly the weighted semiprime indicator for this smaller-prime block. Globally its support lies in \([Y/4,8Y]\). Write
\[
 F_r(x)=\frac1r\sum_{x<s\le e^r x}\frac{c_s}{s}.
\]
For each fixed \(K>0\), uniformly in the block and the weights,
\[
 \int_0^\infty |F_h(x)-F_d(x)|^2\,\frac{dx}{x}\ll_{K,a,b,c,\sigma}L^{-K}.       \tag{2}
\]

In logarithmic coordinates the Fourier multiplier is, up to the common choice of sign, \(K_r(t)=(e^{itr}-1)/(itr)\). Plancherel bounds the left side using the integral of \(|B C|^2|K_h-K_d|^2\). At \(|t|\le V\) its contribution is \(O(d^2V^3)=O(V^{-3})\), since \(|B|,|C|\ll1\). At \(|t|>Y^2\) it is \(O((h^2Y^2)^{-1})=O(H^{-2})\), since \(h<d\).

On the middle range use the ordinary Dirichlet-polynomial mean value inequality
\[
 \int_{-U}^{U}|C(t)|^2dt \ll (U+Y/P)\sum_{q\asymp Y/P}q^{-2}
       \ll 1+UP/Y .
\]
A dyadic sum above \(1/h\) gives
\[
 \int_\mathbb R |C(t)|^2\min(1,(h|t|)^{-2})dt\ll1+P/H\ll1.
\]
Where \(|B|\le L^{-K-2}\), this suffices directly. On the rest of \([-Y^2,Y^2]\), take \(k=\lceil 2L/\log P\rceil\). The coefficients of \(B^k\) are indexed by products of \(k\) primes. Each integer has at most \(k!\) ordered presentations, including repetitions, so the sum of their squared moduli is at most \(k!(\sum_{p\sim P}p^{-2})^k\le k!(2/P)^k\). The same mean value inequality, now at length \((2P)^k\ge Y^2\), yields
\[
 \operatorname{meas}\{\,|t|\le Y^2:\ |B(t)|>L^{-K-2}\,\}
   \ll L^{(2K+4)k}4^k k!
   \le \exp(O_K(L^{1-a}\log L)).                                    \tag{3}
\]
This bound allows signed weights and assumes no cancellation over the small primes.

For \(V\le |t|\le Y^2\), the prime-polynomial estimate of Jain, Lemma 2.6, applied with ambient parameter \(Y^2\), gives on the four long-prime blocks
\[
 |C(t)|\ll \exp(-c_0 L^{1/3}/(\log L)^{1/3})+L^3/V .
\]
Indeed the logarithm of each block length is \(L-O(L^b)\), above the size threshold in that lemma. Since \(1-a<\sigma<1/3\), the square of this bound times (3) is \(O_K(L^{-K})\). This proves (2). The two strict exponent inequalities explain the small-prime band. [S. Jain, *Existence of Smooth Numbers in Short Intervals*, Lemma 2.6](https://doi.org/10.1093/qmath/haag010) · [H. Montgomery and R. Vaughan, *Hilbert's inequality* and the Dirichlet polynomial mean-value estimate](https://doi.org/10.1112/jlms/s2-8.1.73).

For \(Y\le x\le2Y\), the long interval catches primes \(x/p<q\le e^d x/p\) inside the chosen long-prime range. Quantitative PNT with the classical de la Vallée Poussin remainder, followed by partial summation, gives uniformly in \(p,x\)
\[
 d^{-1}\sum_{x/p<q\le e^d x/p}\frac1q
  =\frac1L+O\!\left(L^{b-2}+\frac{\exp(-c_1\sqrt L)}{d}\right).
\]
Here \(\log(x/p)=L+O(L^b)\). The term \(d^{-1}\exp(-c_1\sqrt L)\) tends to zero faster than any logarithmic power. Thus \(F_d(x)\) is within the displayed error times \(\sum_{p\sim P}1/p\) of \(L^{-1}\sum_{p\sim P}v_p/p\). Summation of (2) in \(L^1(dx/Y)\) over the \(O(L^b)\) blocks is valid with \(K\) arbitrarily large. Mertens bounds the total deterministic error by \(o(\log L/L)\). If \(F_h^{\rm all}\) denotes the sum over all blocks, we have proved
\[
 \frac1Y\int_Y^{2Y}
  \left|F_h^{\rm all}(x)-\frac1L\sum_{p\in\mathcal P_Y}\frac{v_p}{p}\right|dx
    =o(\log L/L).                                                     \tag{4}
\]

## Removing the smoothing on the actual trajectories

Put \(t=\lfloor(\log_2 Y)/4\rfloor,\ Q=2^t\). The imported counted-fusion estimate says that for any integer \(j\), all but
\[
 O\!\left(Q\sqrt{(1+\log(1+|j|))/t}\right)
\]
binary residues are guaranteed to have \(T^t n=T^t(n+j)\) for every positive lift with both inputs positive. The uniform constant and the counted (equal-grade) cylinder statement are essential. [Leen, pair-cylinders, dictionary and uniform tail](https://doi.org/10.5281/zenodo.23268751) · [PR217, exact use of these inputs](https://github.com/GettysburgResearch/collatz/blob/3d700eaf6aac6617cab81b59cbeb8f75c5d38aaf/research/astra-collision-factor-bridge-20261128/SEMIPRIME_SUFFICIENCY.md).

Uniformly in a unit residue \(u\bmod Q\), the unweighted semiprimes of the entire band in \([Y/2,3Y]\) in that residue number
\[
 \ll \frac{Y}{Q L}\sum_{p\in\mathcal P_Y}1/p\ll \frac{Y\log L}{Q L}.
\]
For each \(p\), apply Brun–Titchmarsh to the single residue for \(q\), with \(Y/(pQ)\ge Y^{1/2}\) eventually. There are no even semiprimes in this band. This sparse upper estimate charges the bad lifts on their actual sampling scale. [Montgomery and Vaughan, *The large sieve*](https://doi.org/10.1112/S0025579300004708).

Integrate \(f(D\lfloor x\rfloor)F_h^{\rm all}(x)\) over \([Y,2Y]\) with \(dx/Y\). For an internal \(s\) its kernel is \(1/(hs)\) on \([se^{-h},s)\), of mass \((1-e^{-h})/h=1+O(h)\). The two boundary strips contain \(O(H+1)\) candidate integers and cost \(O(H/Y)\), since there is at most one allowed factorization at an integer. In comparing \(f(D\lfloor x\rfloor)\) to \(f(Ds)\), group by \(j=s-\lfloor x\rfloor\le4H+2\). Each such cell has length at most one. A disagreement costs only a failing residue for the shift \(Dj\) from \(D(s-j)\). Multiplication by odd \(D\) and translation permute the \(Q\) residues of \(s\). By the last sparse upper bound the total comparison error after division by \(Y\) is
\[
 O\!\left(\frac{\log L}{L}\sqrt{\frac{1+\log(1+D(4H+2))}{t}}\right)
       +O(H/Y)=o(\log L/L).
\]
The \(O(H)\) choices of \(j\) cancel the per-cell factor \(O(1/H)\). Thus (4) gives the desired weighted sample with the mean \(Y^{-1}\sum_{Y\le u<2Y}f(Du)\).

Average \(f(Du+r)\) over \(0\le r<D\). For fixed \(r\), disagreement with \(f(Du)\) is again supported on the failing residues, which occupy a fraction \(O(\sqrt{(1+\log(1+D))/t}+Q/Y)\) of the ordinary parameters \(u\). These intervals of length \(D\) tile \([DY,2DY)\). The choice of endpoint changes the mean by \(O(1/(DY))\). Multiplying its \(o(1)\) comparison error by the bounded-by-\(O(\log L/L)\) coefficient proves (1).

The same proof applies to any bounded mark of \(T^K n\) at a common deadline \(K\ge t\), including a scale-dependent terminal set. It also applies to the indicator of visiting a specified \(z\le(DY)^{1/2}\), either eventually or by such a common deadline. All compared source values are at least \(DY/2\); their values through time \(t\) are at least \(DY/(2Y^{1/4})>(DY)^{1/2}\) eventually. Thus a tested target cannot have been visited on just one prefix before the guaranteed merger. One may combine any number of such observations in a single bounded mark that agrees after fusion. Unlimited observation of general low-time statistics would require a separate argument.

## What this changes in the factor question

PR217 uses an unweighted short-interval lower bound for smaller factors of polylogarithmic size. Formula (1) uses a larger factor band, gives an asymptotic identity, and permits adversarial smaller-factor weights. Paper 233 gives full ordered-prime-factor independence with RH, including individual prime sampling at growing multipliers. Formula (1) leaves open the marginal law of individual primes and an asymptotic over all squarefree semiprimes. Factorization supplies no path from \(pq\) to \(p\), \(q\), or 1. [PR217](https://github.com/GettysburgResearch/collatz/blob/3d700eaf6aac6617cab81b59cbeb8f75c5d38aaf/research/astra-collision-factor-bridge-20261128/SEMIPRIME_SUFFICIENCY.md) · [Paper 233, §§3–4](https://rstation.ai/problems/collatz/papers/233).

For a direct consequence, let \(b_1\) be the ordinary density of the known basin, assuming its existence, and color each smaller prime arbitrarily with 0 or 1, even using its actual convergence bit. The error probability when predicting the product's basin bit by this color has asymptotic lower bound \(\min(b_1,1-b_1)\). Given the prime, the true conditional success probability differs from \(b_1\) by \(o(1)\) on average. Hence any sequence of predictors using only the exact smaller prime with a vanishing error rate would force \(b_1=0\) or \(b_1=1\). The former is excluded by positive predecessors of 1, and the latter excludes counterexamples by positive predecessors of an odd unit along any bad orbit. A decisive predictor or another argument forcing vanishing error is open.
