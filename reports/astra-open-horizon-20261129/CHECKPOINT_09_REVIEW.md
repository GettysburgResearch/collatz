# Checkpoint 9: product clock tests, pooled rectangles and arithmetic characters

**Coordinator reconstruction, 29 November 2026. VERIFIED at the stated source-qualified written level, with finite algebra checked separately. Collatz remains unresolved and the nine-hour search remains active.**

Frozen local agent snapshots:

| Agent | Local commit | Reviewed principal file |
|---|---|---|
| B | aa48a1e18582615064452ad9d4735064e082f895 | [Product clock synchronization](../../research/astra-open-horizon-20261129/explorer_b/PRODUCT_CLOCK_SYNCHRONIZATION.md) |
| C | 6294378af8933006d8d1f311b61c25dee8a29b7c | [Balanced rectangle and clock audit](../../research/astra-open-horizon-20261129/explorer_c/BALANCED_RECTANGLE_AND_CLOCK_AUDIT.md) |
| A | 6ffed7d6553d30e7078f1e24373b593cd1e772de | [Discrete characters of terminal marks](../../research/astra-open-horizon-20261129/explorer_a/DISCRETE_CHARACTERS_OF_TERMINAL_MARKS.md) |

These identifiers freeze the local reviewed objects. API publication creates a different commit ancestry with the same file tree. The [source fingerprint receipt](CHECKPOINT_09_SOURCE_FINGERPRINTS.json) identifies the exact principal-file blobs before the publication-link correction. Relative links above open the published files. This review does not extend to later agent continuations.

## A finite clock test for extra positive cycles

Let \(T\) be the shortcut map, \(Q_t(n)\) its odd-departure count, \(\tau(n)\) the first time of the global minimum, and \(k(n)=Q_{\tau(n)}(n)\). The source distribution is essential: two independent ordinary integers \(p,q\), harmonically sampled on the wide balanced boxes of checkpoint 8, with \(L=\log(PQ)\) and logarithmic width \(L^d\), \(2/3<d<1\).

Write \(b,c,e\) for the natural basin masses of the standard cycle, all other positive cycles, and escape. For \(1/2<\theta<1\), put
\[
 H=\left\lfloor \frac{2\log(pq)}{\log(4/3)}+L^\theta\right\rfloor .
\]
Two tests are decidable by finite ordinary iteration:

1. Find factor dates \(s,t\) with \(s+t\le H\), both factor endpoints equal to one, and \(Q_{s+t}(pq)=Q_s(p)+Q_t(q)\).
2. Use the factors' first visits to one, require their sum to be at most \(H\), and ask whether the product's odd count at that sum is strictly smaller than the sum of the factor counts.

The respective limiting frequencies are \(b^2c/2\) and \(b^2(b+c)/2\). The first is positive exactly when an additional cycle exists, using the named positive-predecessor theorem. This is an asymptotic characterization. The proof does not establish a positive frequency or an extra cycle.

### Why the diffusive law is a new required step

The previous fixed-character clock theorem cannot simply be evaluated at a moving character. Here the phase is \(\exp(iu k/\sqrt L)\), demodulated by \(n^{-iu\gamma/\sqrt L}\), where \(\gamma=1/\log(4/3)\). On a fixed minimum cell, the imported one-source clock theorem gives the low-frequency normal limit.

I read the earlier [synchronous-phase source](https://github.com/GettysburgResearch/collatz/blob/3d700eaf6aac6617cab81b59cbeb8f75c5d38aaf/research/astra-critical-rigidity-20261128/ordinary/SYNCHRONOUS_PHASE_DISPERSION.md) and the full [moving-band proof](https://github.com/GettysburgResearch/collatz/blob/b1f2276c45218b0a05a6c4c0e413fec1e4e4dd46/research/astra-wild-nine-hour-20261128/dynamics/MOVING_BAND_ENERGY.md). Its last section explicitly makes the bound uniform over every pair of unit branch twists, including twists changing with the source scale. Equal-date, equal-count fusion preserves the twisted mark exactly; the smooth demodulation changes it by a negligible amount. Thus the entire two-weight balanced-factor proof remains available.

For each fixed minimum triple the three centered odd clocks are jointly independent Gaussians on the \(\sqrt L\) scale. The product variance is \(v^2\); the factor variances add to \(v^2\), where
\[
 v^2=\frac{2(\log2)^2}{\log^3(4/3)}.
\]
Consequently \(\Delta k=k(pq)-k(p)-k(q)\) has limiting variance \(2v^2L\), and
\[
 \Delta\tau=\alpha\Delta k-\Delta S,\qquad
 \alpha=\log_2 3,\quad S(n)=\log_2n+\alpha k(n)-\tau(n).
\]
The simple-segment reciprocal estimate bounds \(\Delta S\) on each fixed minimum triple.

The Brownian minimum-time theorem itself remains an imported written result from [Leen's identified version](https://doi.org/10.5281/zenodo.23269488). Direct DOI and record retrieval failed in this coordinator session. The preceding repo source states the exact minimum-independent Gaussian input. I also read the [external minimum-law audit](https://rstation.ai/r/collatz/posts/124), which explicitly leaves the natural shortcut-clock transfer outside its checked scope. Neither that audit nor our finite Lean roots is represented as a fresh verification of the Brownian theorem.

### The integer phases remove a possible congruence loss

Suppose the product reaches a fixed extra cycle with \(U\) shortcut steps and \(K\) odd departures per lap. Every state is at least three, so the exact cycle product gives
\[
 \alpha K<U<2K.
\]
Put \(D=2K-U>0\). Relative to a fixed cycle phase, let \(d_t,d_k\) be the product's clock defects and \(K_r\) the odd count in a phase prefix of length \(r\). If \(h\) product laps and \(l\) total standard factor laps are used, both clocks match exactly when
\[
 Dh=d_t-2d_k+r-2K_r,\qquad l=d_k+Kh+K_r.
\]
The phase walk \(2K_r-r\) starts at zero, ends at \(D\), and moves by one in absolute value. It therefore covers all residues modulo \(D\) before its endpoint. A suitable phase always makes \(h\) integral; there is no additional factor \(1/D\) in the frequency.

Using \(d_t=\alpha d_k+O(1)\), both \(h\) and \(l\) become nonnegative for \(d_k\to-\infty\); for \(d_k\to+\infty\), \(h<0\). Eligibility of the factor dates is retained through \(l\ge0\). On the standard cycle \(D=0\), its two phases instead force the defect into a bounded set, which has vanishing Gaussian mass.

A matched endpoint before the product becomes periodic has bounded height: subtracting the three exact logarithmic identities leaves only the product's bounded simple-prefix correction above that height. At each fixed minimum, visits to finitely many such nonperiodic endpoints have only finitely many offsets from the first minimum. They again force a bounded clock defect. The numerical escape budget gives a stronger impossibility on escape, but the asymptotic theorem does not need that numerical input.

For the strict-sign test, the negative half of the defect reaches the product cycle before the aggregate factor date; the positive half does not. The coefficient \(1-\alpha K/U\) is positive on every positive cycle. This gives the second formula. A finite truncation of the proper minimum law makes all cycle-dependent offsets harmless. The extra deadline \(L^\theta\) exceeds the diffusive fluctuations and all retained offsets.

## Balanced pooled sources and the cost of iterating a chart

The identity
\[
 P(x,y)=3xy+x+y,\qquad 3P(x,y)+1=(3x+1)(3y+1)
\]
and its odd-map consequence predate this work. I checked the [original 2023 statement](https://math.stackexchange.com/questions/4740325/shortcut-collatz-function-satisfies-a-particular-functional-equation-has-this-a). No novelty is attributed to that identity.

For the four corners \(A=P(x,y),B=P(x+h,y+k),C=P(x,y+k),D=P(x+h,y)\), direct expansion gives \(CD-AB=hk\). At \(h=k=2\), the map \(x\mapsto AB\) sends odd binary Haar measure uniformly to one coset modulo four. Indeed, after \(x=1+2u\), its normalized difference is
\[
 \frac{AB(u)-AB(v)}4=(u-v)\,[b+c(u+v)]
\]
with \(b\) odd and \(c\) even. The second factor is always odd, proving permutation of every finite binary quotient. Thus the counted merger of \(AB\) and \(CD=AB+4\) fails by date \(t\) on at most \(O(t^{-1/2})\) of the parameter classes. I checked the relevant [primary scalar lemma](https://rstation.ai/problems/collatz/papers/124/v1); restriction to the fixed coset costs only four.

The ordinary inverse-ray transfer uses the same precise moderate iid tape and bounded-test telescope reviewed at checkpoint 7. Conditional on the second ray, a binary test of length \(t\) uses at most \(t+1\) forward odd gaps of the first. Split its tape into the \(t+1\) disjoint-window classes, apply concentration, and sum over the polynomially many requested rows and intervals. The shell endpoint cost is \(O(t/L)\). With \(t=L^\gamma\), \(0<\gamma<1\), these are summable shell exceptions after the prior telescope. The actual pooled sources start above \(9X_i^2\) and can decrease by at most \(2^t\), giving the claimed high physical merger.

This statement includes balanced factor depths but compares two pooled products. It does not identify the ordinary label or grade of an individual product \(X_iY_j\) with a pooled label.

The chart audit checks another exact restriction. For a bi-affine chart \(Axy+Bx+Cy+D\), \(A\ne0\), set \(b=B/A,c=C/A\). Under two genuine odd input steps and any nonzero affine output word,
\[
 b'=(3b-1)/2^f,\qquad c'=(3c-1)/2^e.
\]
Along the designated ordinary trajectories this implies
\[
 2^{S_n^y}(b_n+y_n)=3^n(b_0+y_0).
\]
Uniformly bounded powers of two in the reduced denominators of all \(b_n\), with \(y_n\) integral, force \(b_0=-y_0\) in the binary field; likewise \(c_0=-x_0\). A finite rational chart alphabet can therefore follow the pair only at the critical point of its initial chart. Allowing unbounded denominators or newly selected subcylinders changes this hypothesis.

The additional recharge audit correctly retains the forced low binary cylinder of holding lifts, the already published centered-return work, and the distinction between independent terminal samples and several factorizations of one shared integer. Its null-lattice observation is also valid: an infinite equality class of nonzero escape marks along \(x_j=(4/3)^j x_0\) would put a common value in the compact null simple-correction carrier. On every fixed escaping integer cell that mark is a nonconstant linear function of \(x_0\), so a countable union excludes such equality classes for Lebesgue-almost every \(x_0\). Arbitrarily long finite coherent runs remain possible.

## Exact arithmetic survives an ordinary terminal limit

The terminal triple law concerns the usual real topology. The new note keeps the source residues explicitly. On the previously proved unbalanced ordinary octaves,
\[
 (Z(p),Z(q),Z(pq),p,q,pq)
 \ \Longrightarrow\ 
 (\mathcal Z_1,\mathcal Z_2,\mathcal Z_3,V,W,VW),
\]
where the three terminal pairs have independent law \(\mu\), and \(V,W\) are independent additive Haar elements of the profinite integers, independent of the three terminal pairs.

I reconstructed the one-source residue statement by a fixed-date counted merger of adjacent starts. Truncate the minimum first; on the retained compact terminal range their marks differ by only \(\log_2(1+1/n)\). Adjacent residue-class averages consequently agree. The two arbitrary factor weights can then retain both residue tags in the product theorem. Tightness and finite quotient approximation give the profinite limit.

Unique factorization makes the prime logarithms rationally independent. A rational-linear functional on the reals can therefore take value \(1/2\) at \(\log_2\ell\), zero at every other prime logarithm, and extend to a basis. The resulting discrete character \(\chi\) kills \(\mathbb Z+\alpha\mathbb Z\) and satisfies
\[
 \chi(S(n))=(-1)^{v_\ell(n)}
\]
on every ordinary source. Its signs on the three sampled marks converge to \((\sigma,\tau,\sigma\tau)\), with independent \(\sigma,\tau\) and negative probability \(1/(\ell+1)\), independent of the usual terminal triple. The valuation-parity map is continuous away from the Haar-null zero coordinate, so the passage from profinite convergence is valid.

This is consistent even on the three minimum-one cells. It does not define a measurable character of each limiting real mark. In fact a character measurable for the completion of any conditional correction law, and trivial on the dense clock subgroup, must be trivial everywhere. Lusin supplies a positive-measure compact set on which it is continuous. The quotient property of addition on its square makes it continuous on the sumset. The already proved absolutely continuous self-convolution gives that compact sumset positive Lebesgue measure. Its difference set contains a neighborhood of zero; uniform continuity there forces continuity of the character at zero and globally. The dense subgroup then forces triviality.

Thus finite exact arithmetic graphs can have weak limits with nontrivial conditional randomness. Applying an unmeasurable character directly to the limiting real correction would be an invalid closing step.

## Local verification and remaining objective

The [fresh coordinator receipt](CHECKPOINT_09_COORDINATOR_REPLAY.json) records seven finite roots compiled with Lean 4.36.0 and warnings as errors, then imported from new temporary modules with their types and axioms printed separately. All reported axioms are standard. The cumulative selected finite/algebraic root count is **59**.

The exact Python replay checks 4,694 abstract admissible lap schedules, 288,010 cleared identities, 46,940 sign-feasibility cases, and 125,250 ordinary factor pairs. Its finite ordinary sample reaches the standard cycle; it does not test an unknown extra cycle or prove any limiting frequency.

The Gaussian inputs, harmonic sampling limits, inverse-ray concentration transfer and nonmeasurability argument remain written mathematics. The chief remaining question is still dynamical: how to force an actual bounded-height return or to exclude every ordinary divergent ray and every extra cycle. The present tests and transport results do not answer it. The team is continuing with many-factor constraints, positive frontier statistics, and other possible mechanisms rather than treating an equivalent criterion as completion.
