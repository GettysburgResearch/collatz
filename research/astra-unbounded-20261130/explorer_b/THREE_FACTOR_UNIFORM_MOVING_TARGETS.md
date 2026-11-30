# A polynomially moving first landing with three prescribed ordinary factors

Let \(Tn=n/2\) for even \(n\) and \(Tn=(3n+1)/2\) for odd \(n\). Write \(Q_s(n)\) for the number of odd departures in its first \(s\) steps and \(\nu=\log2-(\log3)/2\). For three fixed positive odd ternary units \(u_i\), write \(d_i=d(u_i)>0\) for the ordinary natural density of integers eventually visiting \(u_i\).

**Written theorem.** There are absolute \(c,\xi,C>0\) such that for all sufficiently large \(P\) and every positive integer \(y\le P^\xi\) coprime to three, at least
\[
                       c\,d_1d_2d_3 P^3/y                         \tag{1}
\]
ordered triples \(P<x_1,x_2,x_3<2P\) of odd integers coprime to three have \(x_i\to u_i\) for every \(i\), and \(n=x_1x_2x_3\) first enters \([1,y]\) at \(y\) itself. Its first-entry date \(s\) and grade \(q=Q_s(n)\) satisfy
\[
 |s-\log(n/y)/\nu|+|q-s/2|\le C\sqrt{\log P},\qquad
                   0\le y-3^q2^{-s}n\le C.                       \tag{2}
\]
The onset may depend on the three fixed factor roots. The constants in (1)–(2) are independent of them. In particular they apply unchanged when these roots are the specified ends of arbitrarily long **fixed** cylinders on three independently sampled ordinary inverse rays. The \(x_i\) may be required to be distinct: the diagonal cost \(O(P^2)\) is negligible. We use the reported fixed-target density existence/positivity and the written ordinary source inputs linked below. No RH or GRH enters. The asymptotics have no new local Lean proof.

Each factor cone may further be restricted by a test deleting \(o(P)\) of its sources on each octave, with an onset depending on those tests. This permits, for example, a slowly widening centered root-clock window \(B(P)\sqrt{\log P}\), \(B(P)\to\infty\), for all three factor hits. The fixed-root first hit and first-minimum times differ by a bounded root-dependent amount on any visiting orbit, so this example follows from the ordinary first-minimum clock law. The test must be placed on each *individual factor* before the argument below. Subtracting its aggregate count from the rare product event in (1) would lose the \(1/y\) floor. [Source clock and fixed-root comparison](PRODUCTS_ON_TWO_INDEPENDENT_ORDINARY_INVERSE_RAYS.md)

## Full-frequency input and pointwise multiplication

Take \(L=\log P,\ b=\lfloor L/4\rfloor,\ B=2^b\) and \(G=(\mathbb Z/B)^\times\). Give \(G\) probability Haar measure. Fix smooth \(0\le\chi\le1\), compactly supported in \((1,2)\), strictly positive on \([1.1,1.85]\). Write \(g(s)=e^s\chi(e^s)\). The real triple convolution \(g^{*3}\) is smooth and bounded below on the logs of some fixed closed nondegenerate interval \(J\subset(1,8)\). Enlarge \(J\) slightly while keeping its support inside this positive range.

Use additive log coordinates and multiplicative residues. Define a positive measure on \(\mathbb R\times G\) by putting mass \(\chi(x/P)/P\) at \((\log(x/P),x\bmod B)\) for each \((x,6)=1,\ x\to u_i\) that survives the optional \(i\)-th filter. Convolve in the real coordinate with a nonnegative \(C^\infty\) probability kernel supported in \([-w,w]\), \(w=P^{-0.80}\), obtained by rescaling one fixed kernel. Denote its density against \(ds\,d{\rm Haar}_G\) by \(A_i\). Uniformly in \(P\) its \(L^\infty\) and \(L^2\) norms are bounded absolutely. Indeed a smoothing interval includes \(O(1+Pw/B)\) eligible integers in one residue; the prefactor for the probability-Haar density is \(O(B/(Pw))\). Here \(B\le P^{(\log2)/4}\) and \(Pw/B\) tends to infinity with a power margin. Its real support is bounded.

For Fourier transform in both coordinates,
\[
 \sup_{\tau\in\mathbb R,\ \psi\in\widehat G}
 \left|\widehat A_i(\tau,\psi)-
      (d_i/3)\widehat g(\tau)1_{\psi=1}\right|=o(1).                \tag{3}
\]
For the marked-to-unmarked replacement before smoothing, apply PR224 (2) at \(D=1\) to the moving multiplicative function \(1_{(x,6)=1}\psi(x)x^{i\tau}\), extending \(\psi\) by zero on nonunits. Its constant \((1/P)\sum_{P<x\le2P}1_{\{x\to u_i\}}\) tends to \(d_i\). The proof of that input also applies to our single-defect observable. Its ordinary profile bound invokes PR219, expressly valid for finitely defective marks. Its sample-point lift uses only short counted-fusing paths remaining above \(u_i\). Every other step is a weighted arithmetic count. To justify inserting the fixed \(\chi\), use dyadic decomposition to pass the uniform centered octave test to initial intervals (small octaves contribute their total length), difference for fixed relative intervals, then fixed step-function approximation. The optional filter costs \(o(1)\) in every Fourier coefficient. These errors need no prescribed rate. [PR224 multiplicative uniformity, (2) and §§1–5](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_b/MULTIPLICATIVE_UNIFORMITY.md) · [PR219 finitely defective input](https://github.com/GettysburgResearch/collatz/blob/b1f2276c45218b0a05a6c4c0e413fec1e4e4dd46/research/astra-wild-nine-hour-20261128/dynamics/MOVING_BAND_ENERGY.md)

For the unmarked comparison at \(|\tau|\le P^{.81}\), each class of \(G\) splits into two allowed classes modulo \(3B\). Partial summation in each progression replaces the \(P^{-1}\)-weighted sum by its integral main term with total error \(O(B(1+|\tau|)/P)=o(1)\) after all classes. Orthogonality leaves \(\widehat g(\tau)/3\) only at the trivial character. For \(|\tau|>P^{.81}\), smoothing multiplies the bounded discrete transform by \(O_A((w|\tau|)^{-A})\). Replacing the smoothed smooth main by the unsmoothed \(g\) costs \(O(w)\) in \(L^1\). This proves (3).

Fourier inversion and Plancherel now give
\[
 \left\|A_1*A_2*A_3-
                 (d_1d_2d_3/27)g^{*3}\right\|_\infty=o(1),          \tag{4}
\]
the comparison function being constant on the whole finite coordinate. Telescope one factor at a time, bound its transform error by (3) and integrate the absolute product of the other two transforms by Cauchy–Schwarz. The constants in Plancherel are independent of \(B\) with probability Haar on \(G\) and counting measure on its dual. The real smoothing yields a continuous representative so the bound holds at every point. The third independent variable is important: two arbitrary \(L^2\) norms absorb the complete frequency sum after one supremum estimate. Throughout the interior log window from \(J\), the result is between \(c_1d_1d_2d_3\) and \(C_1d_1d_2d_3\) **pointwise**, for sufficiently large \(P\). In particular the non-effective error in (4) is spent just once; it will not be summed over shrinking exceptional sets.

## Actual octaves on each thin product fibre

Put \(\beta=.12,\ t=\lfloor(3-\beta)L/\nu\rfloor,\ k_*=\lfloor t/2-R\sqrt L\rfloor,\ \alpha_*=3^{k_*}2^{-t},\ Y=\alpha_*P^3=P^{\beta+o(1)}\). The fixed \(R\) is chosen after the model domination constants. For interior \(v/Y\in J\), let
\[
              {\cal D}_v=\{x_i\in(P,2P):v\le\alpha_*n<v+1\}.
\]
Use the product of the three nonnegative marked weights \(\chi(x_i/P)1_{(x_i,6)=1,\ x_i\to u_i}\) with any indicated factor filters. On each \({\cal D}_v\), its total weighted triple count is comparable to \(d_1d_2d_3\,P^3/Y\), with absolute comparison constants. Indeed, undoing the independent jitter displaces the sum of logs by at most \(3w\); integrate (4) on the inner and outer log intervals of length \(\asymp1/Y\). On the same fibre a prescribed set of initial binary classes \(n\bmod B\) has conditional proportion at most \(C_2\) times its fair-model probability among all \(B\) classes. The residue is unchanged by the jitter, units have Haar mass \(2/B\), and the same real-interval sandwich applies. This includes sets of arbitrarily tiny mass.

For \(L/5\le s'\le t,\ |k-s'/2|\le(3R/4)\sqrt L\), put \(\alpha=3^k2^{-s'},\ Z=\alpha P^3\). At clock \(h\le c_2\min(L,t-s')\) consider *any* test \(\lfloor\alpha n\rfloor\bmod B'\in E\), \(B'=2^h,\ \rho=|E|/B'\). We prove on every marked fibre
\[
 {\Pr}_v(\lfloor\alpha n\rfloor\bmod B'\in E)
                   \le C_3\rho+O_{u_i,R,A}(L^{-A})                 \tag{5}
\]
for every \(A\), uniformly over the grids and the sets. The dominating constant and the fixed small \(c_2\) are absolute.

If \(Z<P^{.75}\), the continuous image of the fibre in the variable \(\alpha n\) is an interval of length \(V=Z/Y\), with log-Jacobian varying by relative \(O(1/Y)\). Deleting its two partial periods loses \(O(B'/V)\). The lower grade margin gives
\[
 \log V\ge\nu(t-s')+\tfrac14R(\log3)\sqrt L-O(1).
\]
Choose \(c_2\log 2<\nu/2\). To return from the actual sampled test to the jittered comparison, enlarge the log fibre by \(3w\) and include the \(3w\)-neighborhood of every tested grid boundary. There are \(O(1+V+Zw)\) such boundaries on the expanded interval; after division by its original log width the extra cost is \(O((Y+Z)w(1+Yw))=O(P^{-.04})\). Equation (4) upper bounds **all** those regions by an absolute multiple of \(d_1d_2d_3\) times their measure. This proves (5) in the low range, including all singleton sets.

For \(Z\ge P^{.75}\), partition \((P,2P)^3\) into grid cubes of side \(H=\lfloor P^{.80}\rfloor\), leaving boundary slabs. Count partial cubes by a real boundary-neighborhood estimate. In these coordinates each graph \(x_3=v/(\alpha_*x_1x_2)\), or its upper counterpart, has bounded slopes wherever it meets the enlarged octave, and the normal fibre width is \(\asymp P/Y\). The two curved boundaries cost \(O(P^2H)\) volume. Parts cut by the octave faces have the same upper bound. Thickening by a unit box also bounds the number of lattice triples. Relative to \(P^3/Y\) the loss is \(O(HY/P)=O(P^{-.07})\). Since the tests and weights are bounded, this applies to them too.

On any full cube, let \(a_p,b_q,c_r\) be arbitrary separate weights with absolute value at most one. For \(1\le j\le P^{.001}\), \(B'\le P^{.00001}\), put \(\lambda=j\alpha/B'\). Uniformly \(\lambda\le P^{-.019}\) for all large \(P\), since \(s'\ge L/5\) and \(\nu/5>.028\). Also \(\lambda H^3\ge P^{.149}\) for large \(P\), since \(Z\ge P^{.75}\). We claim a power saving for the mean of \(a_p b_q c_r e(\lambda pqr)\), \(e(z)=e^{2\pi iz}\). Split the \(p\) interval into balanced integer blocks of length comparable to \(J_0=\min(H,P^{-.004}/\lambda)\), rounding with a bounded factor. Then \(J_0\gg P^{.014}\), \(\lambda J_0H^2\gg P^{.148}\). Cauchy–Schwarz over \((q,r)\), throwing away their weights, bounds the squared block mean by
\[
       J_{\rm block}^{-2}\sum_{p,p'}
          \left|\mathop{\rm avg}_{q,r}e(\lambda(p-p')qr)\right|.
\]
Pairs of distance at most \(J_{\rm block}P^{-.001}\) cost \(O(P^{-.001})\). For the others, \(\theta=\lambda|p-p'|\ll P^{-.004}\) and \(\theta H^2\gg P^{.146}\). The \(r\)-sum is bounded by \(\min(1,(2H\|\theta q\|)^{-1})\). On an interval of \(H\) consecutive \(q\), counting \(\theta q\) at distance in \([j'/H,(j'+1)/H)\) from an integer costs \(O((1+\theta H)(1+1/(H\theta)))\) points per \(j'\), including zero. Sum with weight \(O((1+j')^{-1})\), then divide by \(H\). The total is
\[
               O\big((\theta+1/H+1/(\theta H^2))\log(2H)\big).
\]
Thus the trilinear exponential mean is \(O(P^{-.00049})\), including arbitrary weights, uniform in the cube and the grid. Applied to the nonnegative actual marked weights, weighted Erdős–Turán bounds each interval discrepancy for \(\{\alpha n/B'\}\) by \(O(P^{-.00047})\) relative to the cube's *unweighted* size. This version follows by integrating the usual trigonometric majorant and minorant for an interval. The union for \(E\) has at most \(B'\) intervals. Sum over cubes and restore the partial ones, taking \(c_2\log2<.00001\). The main is \(\rho\) times the actual total weighted sum; the absolute power error is relative to \(P^3/Y\), and its division by the true fibre mass costs at most \(O(1/(d_1d_2d_3))\). This dependence occurs solely in the remainder. This finishes (5).

## Physical landing and absolute endpoint error

The two fibre laws just proved meet the inputs of PR225's deterministic shrinking-block scan. More explicitly, the first \(b\)-tick parity/offset tests cost at most a fixed multiple of their Haar probability. Starting there use blocks \(h=\lfloor c_2\min(L,t-s')\rfloor\) until at most \(\sqrt L\) ticks remain. Cover the prospective grade band by consecutive intervals of width \(\lceil\sqrt h\rceil\). On any such interval, conditional on the physical intercept at most \(L^{D_0}\), every possible current state lies among \(3^e z+d,\ 0\le e\le\sqrt h+1,\ d\le e^{3\sqrt h}\), where \(z=\lfloor 3^{k_{\rm base}}2^{-s'}n\rfloor\). The all-arm subgaussian grade bound and simultaneous intercept reset tests apply to **preassigned** sets of \(z\bmod2^h\). Apply (5) before selecting the actual group. As in PR225 §§3–4, the bad grade rates can be assigned a summable budget over the blocks and groups, the reset additive errors are negligible after polynomially many tests, and the total grade tolerance is \(O_{c_2}((1+\sqrt{\log(2+R)})\sqrt L)\). The initial and final blocks cost \(O(\sqrt L)\). Fix \(R\) sufficiently large; the constants multiplying these costs have no dependency on the factor marks. Therefore at least half the weight in **each** interior fibre has
\[
 \max_{j\le t}|Q_j(n)-j/2|\le(R/2)\sqrt L,\qquad
 E_t(n)\le \exp(C_R\sqrt L),\qquad T^j(n)=3^{Q_j(n)}2^{-j}n+E_j(n).
\]
The bounds are on the same true trajectory. The early states all exceed \(P^{\beta-o(1)}\). Its endpoint is \(3^e v+d\) for \(0\le e\le A\sqrt{\log Y}\), \(0\le d\le\exp(A\sqrt{\log Y})\) with one absolute \(A\). [Subgaussian scan and reset, PR225 §§3–4](https://github.com/GettysburgResearch/collatz/blob/def68702/research/astra-open-range-20261130/explorer_b/PRIME_SQUARE_FIXED_TARGETS.md)

Apply PR225's uniform all-arm supply, including its near-central and first-entry qualifications. For \(y\le Y^\lambda\), it gives \(\gg Y/y\) favorable \(v\) with \(v/Y\in J\), where every displayed arm first enters \([1,y]\) exactly at \(y\). Its proof localizes to any fixed \(J\) as used here: choose the bounded legal adapter exponent large enough that the offset \(F/z\) is smaller than a fixed fraction of the relative \(J\)-width, and choose the phase interval of the irrational rotation in the central-depth argument inside that cropped window. Equivalently rescale the reference \(Z\) in the floor (2) by a fixed constant, and take a smaller phase interval. The irrational rotation visits it with a uniform positive lower frequency, including every initial phase. The bounded binary cylinder adjustments fit the same margins. Constants remain absolute for the fixed \(J\). The arm fuses in \(b'=\lfloor\eta\log_2Y\rfloor\) steps to a common state \(X\), then an inverse-floor word runs to \(z=(2^{e_0}y-1)/3\asymp y\), and exactly \(e_0=O(1)\) more steps send \(z\) to \(y\). This gives the first two clock estimates of (2) by the arithmetic in PR225 (4), with initial log size \(3L+O(1)\). The first entry is genuine on the whole path by the preceding early lower bound and the explicit floor-word lower bound on all intermediate states in PR225. Take \(\xi\) small with respect to \(\lambda,\eta,\beta\).

For the last inequality in (2), the prefix intercept up to \(X\) is \(E\le(3/2)^{b'}(\exp(C_R\sqrt L)+1)\) up to an absolute factor by the affine recurrence. Also \(X\gg Y2^{-b'}\). The small \(\eta\) in the uniform supply may be decreased once, giving \(E/X\le Y^{-1/2}\) for large \(P\). The core row from \(X\) to \(z\) has positive intercept \(\le F\) in the exact formula \(z=\sigma X+\beta_{\rm core}\); hence \(\sigma\le z/X\). The final adapter slope is \(3/2^{e_0}\) with intercept \(2^{-e_0}\). Propagate the previous \(E\) through both segments. The complete intercept is nonnegative and at most \(O(1+yE/X)=O(1)\) after decreasing \(\xi\) once more. Each favorable fibre retains \(\gg d_1d_2d_3P^3/Y\) eligible triples. Summing disjoint fibres gives (1).

[PR225 uniform all-arm supply and first entry, (2)–(4) and final paragraph](https://github.com/GettysburgResearch/collatz/blob/def68702/research/astra-open-range-20261130/explorer_c/TARGET_UNIFORM_PRIME_PREDECESSORS.md) · [PR215 fixed-total ordinary inverse-word floor](https://github.com/GettysburgResearch/collatz/blob/8a50018b6a861e810b18512fdd59aaf45214bba1/research/astra-nine-hour-20261128/machinery/ARITHMETIC_PROGRESSION_FLOOR.md)

Equation (1) supplies polynomially moving **product** targets and three fixed factor destinations. Simultaneously moving those factor destinations would require uniform Fourier and onset estimates for rare marks. Even the three factor selections for one growing product target cannot in general be fixed independently in advance as entire natural paths. The accompanying ray estimate explains how the growing-target first moment can concentrate.
