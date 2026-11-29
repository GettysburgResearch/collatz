# Moving ordinary real fibres along cycles and escaping components

At a positive odd ternary unit \(a\) use the canonical inverse law \(P_{h,a}\) for the geometric Syracuse operator and its positive real residual \(B_a=a-R_\infty\). The stationary interpretation, first-exit decomposition on a periodic root and change from the natural-density inverse law at a nonperiodic root are Weaver's formulas (F3), (F11), (F13). The fixed-root canonical measure is singular of dimension one by the closed null carrier and dimension results in PR222. [Weaver 19/v2, §9.2](https://rstation.ai/problems/collatz/papers/19) · [PR222, fibre dimension](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_REAL_FIBRE_DIMENSION.md) · [PR222, closed carriers and earlier sources](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_REAL_FIBRE_SUPPORT.md)

## Uniform distribution in the limit of distinct cyclic components

Let \(C\) be an ordinary positive cyclic component and \(m(C)\) its least positive odd integer, over the entire component. Fix \(\eta_*<\eta<1\), where \(\eta_*=H_2(\log_3 2)\). Uniformly over **every odd periodic phase** \(a\in C\),
\[
 W_\infty\big(\mathcal L_{P_{h,a}}(B_a/a),\operatorname{Unif}[0,1]\big)
                         \ll_\eta m(C)^{\eta-1}.                       \tag{1}
\]
Here \(W_\infty\) takes the infimum over couplings of their essential maximal displacement. Reflection gives the same bound for the normalized real intercept \(R_\infty/a\). At every **nonperiodic unit** \(b\in C\) the full residual support instead satisfies
\[
       \operatorname{supp}(B_b/b)\subseteq [1-O_\eta(m(C)^{\eta-1}),1].
                                                                         \tag{2}
\]
The same support bound holds for a nonperiodic root in any component with that lower bound on its ordinary vertices. It suffices for (2) to use the minimum of the actual ancestor cone of \(b\). Different components are disjoint sets of positive integers, so their minima tend to infinity along every sequence of distinct components. The estimates therefore have weak-limit content if there are infinitely many positive cycles. Each individual measure in (1) is still singular.

Indeed a simple positive orbit segment, including arbitrarily long finite initial segments of an inverse ray, contains at most \(O_\eta(H^\eta)\) odd members in \([H,2H]\) by the uniform physical orbit count. Summing octaves gives a uniform \(O_\eta(M^{\eta-1})\) bound on the sum of the reciprocals of its states of size at least \(M\). For the cyclic lap, use the distinct states of one circuit. Consequently any product of the factors \(c(x)=3x/(3x+1)\) over such a segment inside \(C\) lies in \([1-O_\eta(m(C)^{\eta-1}),1]\). Product limits prove (2). [The count and its prior simple-path source](NATIVE_REAL_FIBRE_SPIKE_AVOIDANCE.md)

At a cyclic phase, let \(\lambda=\prod_{x\text{ on lap}}c(x)\in(0,1)\). The probability of a whole lap under the canonical law is exactly \(\lambda\), by telescoping the harmonic factors. The number \(G\) of complete laps before exit has \(\Pr(G=g)=(1-\lambda)\lambda^g\), and
\[
                   B_a/a=\lambda^G V,                                \tag{3}
\]
where \(V\) is independent of \(G\) and is the normalized residual conditional on leaving during the first lap. This is precisely the prior first-exit decomposition. The entering prefix, the exit and the entire remaining path in (3) together have no repeated vertex: the prefix uses strictly fewer than one lap, and the nonperiodic parent at exit and its ancestors cannot lie on the cycle. The preceding reciprocal bound therefore gives both \(1-\lambda\ll_\eta m(C)^{\eta-1}\) and \(1-V\ll_\eta m(C)^{\eta-1}\) everywhere on such an exit ray. Couple a uniform \(U\in(0,1)\) to \(G\) by \(\lambda^{G+1}<U\le\lambda^G\), independently of \(V\). Then \(|\lambda^G V-U|\le(1-\lambda)+(1-V)\), proving (1). The earlier linear endpoint bounds at a fixed phase give a different conclusion from (1). Using only the cyclic minimum in (2) or for the whole exiting ray would require control below the cycle among its ancestors. [Weaver 19/v2, (F9)–(F13)](https://rstation.ai/problems/collatz/papers/19)

## The size-biased limit on each ordinary escaping spine

Suppose \(C\) is an ordinary escaping component, \(y_i=U^i(y_0)\) a forward ray of units, \(f(v)=\prod_{n\ge0}c(U^nv)\) its positive survival mark, and \(H(v)=v/f(v)\) its homogeneous corrected height. Let \(\nu_C\) be the unnormalized natural odd-relative distribution of \(f\) on \(C\). Then
\[
 \mathcal L_{P_{h,y_i}}(B_{y_i}/H(y_i))
       \ \longrightarrow\ \frac{z\,d\nu_C(z)}{\int z\,d\nu_C(z)}
                    \quad\text{in total variation}.                  \tag{4}
\]
This identifies the limiting probability at the moving specified roots, including its change of sampling law. The limit is singular and exact dimensional of dimension one. It is independent of the forward ray chosen in that component. Since \(H(y_i)/y_i\to1\), the laws of \(B_{y_i}/y_i\) converge weakly to the same limit. Total variation is asserted at the displayed corrected scaling in (4).

For a unit vertex \(y\), let \(\nu_y\) be the corresponding unnormalized natural mark distribution restricted to the precursor cone of \(y\), of mass \(d(y)\). Under its natural inverse law \(Q_y\) the variable \(Z_y=B_y/H(y)=f(y)B_y/y\) has law \(\nu_y/d(y)\). This is the earlier fixed-root survival identification. The Radon–Nikodym derivative of \(P_{h,y}\) with respect to \(Q_y\) is proportional to \(B_y/y\), hence proportional to \(Z_y\). Normalizing its total mass immediately gives
\[
             \mathcal L_{P_{h,y}}(Z_y)=\frac{z\,d\nu_y(z)}{\int z\,d\nu_y(z)}.
\]
Along the forward ray the \(\nu_{y_i}\) increase to \(\nu_C\) in total variation. For this last statement the existing proof uses monotonicity of physical precursor cones and the natural minimum law to exhaust the full component, including its marks. Multiplication by \(0<z\le1\) is a bounded operation on finite measures, and the limiting denominator is positive. This proves (4). All component marks lie on the compact null set constructed from simple positive segments and are bounded below by an absolute constant. The size-biased law and the natural mark law therefore have the same dimension and null sets. [Weaver 19/v2, (F13)](https://rstation.ai/problems/collatz/papers/19) · [PR222, survival-law equation (4) and component exhaustion](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_REAL_FIBRE_DIMENSION.md)

In particular every accumulation law of \(B_y/y\) along odd positive \(y\to\infty\) with \(h(y)/y\ge\delta>0\) is either uniform on \([0,1]\) or is one of the finitely many singular size-biased escaping-component laws at this threshold. Indeed cyclic vertices of unbounded height escape every fixed finite list of cycles. The nonperiodic high-trace roots lie on finitely many forward trajectories by precursor superlevel finiteness. Each such trajectory either visits finitely many vertices or is an escaping ray. The classification does not assert that either type of unbounded sequence exists. Equality \(h(y)/y\to0\) for all ordinary positive units would eliminate both types of infinite macroscopic sequence and still allow finitely many exceptional cycles. [PR223, full precursor superlevels](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/wild/HEAVY_ORDINARY_PRECURSOR_ROOTS.md) · [PR222, uniform cyclic trace floor](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/FINITE_ATOM_FLOOR.md)

These are source-qualified written proofs. No Lean compilation of the probability limits or of their fixed-root dependencies is claimed here.
