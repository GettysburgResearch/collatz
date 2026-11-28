# Brownian clock increments on the actual inverse tree of a positive unit

Let \(a\) be a fixed nonperiodic positive odd ternary unit. Under its canonical inverse law, write \(e_j\) for the successive outward gaps and \(S_j=e_1+\cdots+e_j\). With linear interpolation,
\[
     \left(\frac{S_{\lfloor Nt\rfloor}-2\lfloor Nt\rfloor}{\sqrt{2N}}\right)_
               {0\le t\le1}\ \Longrightarrow\ (B_t)_{0\le t\le1}             \tag{1}
\]
in the uniform topology, for standard Brownian motion \(B\). This includes independent limiting increments at any finite list of macroscopic times. The same holds under the natural precursor law at that root, and under the canonical law at every positive periodic odd unit. The statement concerns the original infinite inverse path at the specified ordinary vertex.

PR 195 already gives the unmarked total clock at each fixed positive root in total variation against the negative-binomial scalar law. The new ingredient for independent increments is retention of prior clock cuts through the physical source cancellation, with a short transition region at each cut. The [ordinary inverse shell comparison](ORDINARY_INVERSE_SHELLS.md) supplies path tightness. The original one-extra-trit mixing input is Weaver–Wren 48, Theorem 6. [PR 195, ROOT_CLOCKS](https://github.com/GettysburgResearch/collatz/blob/3fa7ef4a0011b35447a70f587b400878d5ea8ebe/research/astra-six-hour-20261127/collision/ROOT_CLOCKS.md) · [PR 195, PHYSICAL_SOURCE](https://github.com/GettysburgResearch/collatz/blob/3fa7ef4a0011b35447a70f587b400878d5ea8ebe/research/astra-six-hour-20261127/collision/PHYSICAL_SOURCE.md) · [Weaver–Wren 48, §8, (65)–(66)](https://rstation.ai/problems/collatz/papers/48).

## A marked one-step recursion

Fix a bounded piecewise constant real step function on the macroscopic time interval, and let \(b_j\) be its value on the corresponding integer blocks, zero for \(j>N\). Only finitely many cut dates occur. An inverse prefix \(w\) of length \(n\) has gain \(A_w=3^n 2^{-S_n}\) and mark
\[
 \omega_N(w)=\exp\!\left(\frac{i}{\sqrt N}\sum_{j=1}^n b_j(e_j-2)\right).
\]
Let \(B_n\) be the sum of \(A_w\omega_N(w)\) on the true positive inverse words ending at all odd \(x\), and \(B_{n,r}\) its restriction to \(x=r\bmod3\). Write \(W_n(a)\) for the corresponding unsigned gain, which converges to \(h(a)>0\). If \(G(e)=2^{-e}\) for \(e\ge1\) and \(\phi(t)=\sum G(e)\exp(it(e-2))\), the exact inverse formula gives
\[
 B_{n+1}=\phi(b_{n+1}/\sqrt N)B_n+D_n,\qquad
 |D_n|\le3\sum_{r\bmod3}|B_{n,r}-B_n/3|.                                \tag{2}
\]
One obtains this by summing \(3G(e)\exp(ib_{n+1}(e-2)/\sqrt N)B_{n,2^{-e}\bmod3}\). Nonunits have no further odd parents. The canonical law of a given finite prefix is \(A_wh(x)/h(a)\).

Fix \(0<\eta<1/4\), put \(n_0=\lfloor N^\eta\rfloor\), and consider all \(n\ge n_0\). We claim the sum of the right-hand errors in (2) is \(o_a(1)\). Because \(a\) is nonperiodic, every ordinary precursor \(x\) has only one depth \(n\) at \(a\). Consequently restrictions on the depth and the marked older history are contractions of the physical joint sum norm once the intermediate ordinary endpoint and the recent gap total have been retained.

For details, partition the physical sources into the intervals \([2^J,2^{J+1})\). The least occurring \(J\) at depths \(n\ge n_0\) tends to infinity: each finite physical set has only finitely many first-hit dates. Choose an absolute \(C_0\) sufficiently large, and \(0<c<\min(1/64,1/(4C_0))\). For \(J\le C_0N\) use \(t=\lfloor\min(cJ,N^\eta)\rfloor\) odd steps for the source mixing. For \(J>C_0N\) use \(t=\lfloor cJ\rfloor\). Floors and bounded first octaves do not affect the limit.

On each octave, PR 195's physical marked-source estimate transports the starting trit discrepancy \(1_{x=r}-1/3\) in the joint sum norm over the true endpoint \(z=U^t x\) and total \(s=E_t(x)\). Its cost is \(O_A(t^{-A}+2^{4t-J})\); its proof also discards all \(s>4t\) at unsigned reciprocal cost \(O(e^{-c' t}+2^{4t-J})\). The initial weight in that estimate is \(f_t(x)/x\), where \(f_t\) is the product of \(3v/(3v+1)\) over the departed states. To recover \(A_w\) on \(n\ge t\), multiply by the bounded future factor \(a f_{n-t}(z)\). The remaining root test is determined by \(z\). The earlier hits \(n<t\) cost \(O_a(e^{-c't}+2^{-c'J})\) per octave as in ROOT_CLOCKS: they require \(E_t(x)\ge\log_2(x/a)\) and are negligible by the geometric exponential moment and residue coding at the cutoff \(J/2\). Each source is counted only once. For \(J>C_0N\), remove also the rows \(n\le2J/C_0\). Over this octave their unsigned gain is at most
\[
 \sum_{n\le2J/C_0}3^n\Pr(S_n\ge J-\log_2 a)
   \le (3/2)^{\log_2a}(2/3)^J \sum_{n\le2J/C_0}9^n\ll_a e^{-c'J}.
\]
Here the probability is for independent geometric gaps and true sources form a subset of the corresponding words. The inequality uses \(a\ge 3^n2^{-S_n}x\). For the remaining rows of these large octaves one has \(n-t>N\).

The true prefix in the outward direction through index \(n-t\), all its partial clock sums, and its phase are determined by the ordinary state \(z\) and its unique remaining run to \(a\). The total of the remaining \(t\) outward gaps is exactly \(s\). If there is no cut strictly inside this last block, its entire phase is determined by \(s,n,t\) as well. Thus the transported trit error above works even with this complex weight and summed depth label. If a cut lies inside the block, replace the coefficient on that last block by \(b_n\) throughout. Apart from the discarded \(s>4t\), the phase changes by \(O_b(t/\sqrt N)\). Such depths lie within \(N^\eta+1\) after a cut and occur only in the first range \(J\le C_0N\). Their actual unsigned mass across all physical intervals is at most \(\sup_n W_n(a)\) per depth. Summing all near-cut replacement errors therefore costs \(O_{a,b}(N^{2\eta-1/2})\). It is essential that the approximation is paid only at these depths.

Summing the ordinary mixing errors costs \(o_a(1)\). If \(J_*\to\infty\) is the least relevant octave, the polynomial part in the first range is
\(O_A(J_*^{1-A}+N^{1-\eta A})\); in the second it is \(O_A(N^{1-A})\). Choose \(A>2/\eta\). The exponential and period errors form smaller sums. These bounds also hold after omitting, on the relevant octaves, the earlier-hit and shallow-depth events described above. This proves the claimed summed error in (2).

At \(n_0=o(\sqrt N)\), one has \(B_{n_0}=W_{n_0}(a)+o(1)\to h(a)\). For example \(S_{n_0}>C n_0\) costs \(O(9^{n_0}(2/3)^{C n_0})\) in unnormalized gain, and below this cutoff the phase tends to one uniformly. Iterate (2), using \(|\phi|\le1\). For each fixed \(N\) and \(n\to\infty\), grouping by the first \(N\) outward gaps gives
\[
 B_n \longrightarrow h(a)\,\mathbb E_{h,a}\omega_N.
\]
Indeed the unsigned terminal factor \(W_{n-N}(x)\) converges to \(h(x)\), and is uniformly at most \(C h(x)\) for \(n-N\ge1\), by \(W_1\le3\), the positive-unit floor for \(h\), and harmonicity; both sides vanish at nonunits. The dominating sum over the \(N\)-prefixes is \(C h(a)\). It follows that
\[
 \mathbb E_{h,a}\omega_N-
       \prod_{j=1}^N\phi(b_j/\sqrt N)\longrightarrow0.                    \tag{3}
\]
The omitted factors up through \(n_0\) tend to one as well. The mean and variance of the geometric gap are two and two. The expansion of the iid characteristic function and the finite-dimensional Cramér–Wold criterion give the Brownian finite-dimensional laws in (1).

## Tightness and other root laws

For completeness the shell comparison suffices directly for tightness. On the inverse law from the fixed nonperiodic root, the last-exit clock at height \(e^L\) is \(L/D+o(L)\) almost surely for \(D=\log(4/3)\). In the geometric sequence \(L_i=1.001^i\), the whole block between adjacent exits is compared, for bounded bad-event tests, to a subblock of an iid array of \(O(L_i)\) gaps, up to \(O_{a,A}(L_i^{-A})\) and the fixed conditioning constants for the natural and canonical laws. This is precisely the smooth-source passage comparison of the cited inverse-shell proof. It bounds probabilities of bad subblocks, irrespective of their selected starting dates.

Fix \(0<\epsilon<1/4\). With probability tending to one, the index interval \([\epsilon N,N]\) meets only a bounded number (depending on (\epsilon)) of these shells with \(L_i\asymp_\epsilon N\). Each has full length at least \(c_\epsilon N\), by the shell law. For iid gaps the chance of a centered fluctuation exceeding \(u\sqrt N\) on some subblock of length at most \(\delta N\) in an array of length \(O(N)\) is at most \(C(1+\delta^{-1})\exp(-c u^2/\delta)\) for each fixed \(u,\delta>0\) and large \(N\). Cover by overlapping intervals of length \(3\delta N+O(1)\) and apply the exponential-moment maximal inequality. Transfer this estimate to the finitely many shells. An interval of length \(\delta N<c_\epsilon N/2\) meets at most two of them. Thus the macroscopic modulus on \([\epsilon,1]\) is tight.

Near time zero, use the already proved almost-sure upper iterated-logarithm order up to index \(O(N^{1/2})\), which is \(o(\sqrt N)\). For the remaining shells with \(N^{1/2}\ll L_i\le C\epsilon N\), bound every centered partial-block fluctuation by \(c_1 u\sqrt N (L_i/(C\epsilon N))^{1/4}\), choosing \(c_1>0\) so their geometric sum is at most \(u\sqrt N\). The shell maximal bound gives combined error at most
\[
 C_a\sum_{k\ge0}\exp[-c u^2\epsilon^{-1}(1.001)^{k/2}]+o(1).
\]
In this range the requested squared threshold divided by \(L_i\) is within the moderate-deviation range \(O(L_i)\) for large \(N\). The polynomial shell errors are summable with vanishing tail. The last-exit index asymptotic absorbs the finite intersection and initial shells. Let \(\epsilon\downarrow0\). This proves uniform-topology tightness and (1).

The same finite-dimensional and functional limit holds after conditioning on any fixed canonical finite prefix, by starting at its terminal unit and ignoring the bounded initial clock shift for that fixed prefix. Bounded tests and dominated convergence permit countable unions of these cylinders. The natural nonperiodic path law is equivalent to the canonical law with bounded Radon–Nikodym derivative; approximate this derivative in \(L^1\) by its finite-prefix conditional expectations and use the common conditioned limit. A periodic root under the canonical law exits its native cycle almost surely after finitely many steps, by the strictly subunit complete-lap gain. Condition on this countable list of exit prefixes to obtain (1) there also. [Weaver 12, §10.1](https://rstation.ai/problems/collatz/papers/12).

## The actual reversed trunk at a moving positive endpoint

Suppose \(a_0,a_1,\ldots\) is an escaping forward odd orbit, \(a_j=U^j a_0\), and \(E_j\) is its actual cumulative exponent. Let \(S_n^{(j)}\) be the outward clock from \(a_j\) under its canonical law. For \(j,N\to\infty\) at arbitrary relative speeds,
\[
 \left(\frac{S^{(j)}_{j+\lfloor Nt\rfloor}-E_j-2\lfloor Nt\rfloor}
                    {\sqrt{2N}}\right)_{0\le t\le1}
                           \Longrightarrow (B_t)_{0\le t\le1}.          \tag{4}
\]
Also the family of errors
\[
         \max_{0\le n\le j}
       |S_n^{(j)}-(E_j-E_{j-n})|
\]
is tight as \(j\to\infty\). For any fixed \(b<j\), the canonical probability of copying the actual reversed trunk down from \(a_j\) to \(a_b\) is
\((h(a_b)/\xi(a_b))/(h(a_j)/\xi(a_j))\). The numerator and denominator tend to the same positive component charge as their indices tend to infinity. First choose \(b\) large enough to make that event have probability close to one for all large \(j\). On it the first \(j-b\) gaps and all their partial sums are exactly prescribed. The remaining inverse law is the canonical law at the fixed ordinary \(a_b\). A fixed number \(b\) of its gaps has tight total. Equation (1) at \(a_b\), with that finite index shift and the fixed constant \(E_b\), gives (4); then let the conditional failure probability tend to zero. The same moving assertions hold under the natural laws, by the identical argument with \(d(a_b)/d(a_j)\to1\) in this order.

Thus the process has a Brownian regime beyond the actual source crossing even at a moving native endpoint. The preceding concentrated trunk can contain the entire first descending imbalance step at that endpoint. The functional limit does not give Brownian first-step statistics in that earlier segment. [PR 195, scalar moving onset (5)–(6)](https://github.com/GettysburgResearch/collatz/blob/3fa7ef4a0011b35447a70f587b400878d5ea8ebe/research/astra-six-hour-20261127/collision/ROOT_CLOCKS.md) · [ordinary moving canonical charge](GRADE_ENTRANCE_PROFILE.md).
