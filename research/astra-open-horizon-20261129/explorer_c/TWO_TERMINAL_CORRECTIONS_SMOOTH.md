# Independent terminal corrections have an absolutely continuous sum

Let \(U(x)=(3x+1)/2^{v_2(3x+1)}\) on positive odd integers and let \(c(x)=3x/(3x+1)\). Use natural logarithms. For a finite forward segment write its correction as the sum of \(-\log c(x)\) over the departing vertices. The following is a written consequence of two prior ordinary-source estimates.

**Theorem.** Take any two of the following real log-correction laws, on independently sampled inputs. For every pair of nonzero real constants \(s,t\), the distribution of \(sL_1+tL_2\) is absolutely continuous with respect to Lebesgue measure.

* The natural correction strictly before the first hit of any specified odd ternary unit, conditional on that hit.
* The natural correction strictly before the first orbit minimum, conditional on any specified minimum cell of positive density. In particular both copies may use the minimum-one cell.
* The complete natural correction on any specified escaping component, conditional on membership, or on the whole escaping set if it is nonempty.
* The canonical inverse log residual \(L=-\log(B_a/a)\), \(B_a=a-R_\infty\), at any specified positive odd ternary unit \(a\), including a periodic root. One may also use its nonperiodic natural inverse law.

The conclusion includes differences and, by change of variable, products and ratios of the corresponding positive multiplicative marks. It holds for marginals sampled from a joint law dominated by the independent product, and for countable mixtures of the marginal laws. A countable partition of one input gives \(L^2\) convolution densities on the pieces when the other input obeys the uniform Fourier estimate below. The full result is absolute continuity; summability of the \(L^2\) norms is an additional issue. Each individual fixed-root real fibre and each individual positive-density minimum-cell mark in the statement is singular.

## Two estimates on the same native real coordinate

Put \(g(r)=r\sqrt{\log(1/r)}(\log\log(1/r))^3\) for sufficiently small \(r>0\). PR222 proves \(\operatorname{Law}(R_\infty)\ll\mathcal H^g\) at each positive odd unit under its canonical law, and under the natural inverse law \(Q_a\) when \(a\) is nonperiodic. On a simple first-hit segment the product of the \(c(x)\) is at least \(1/P_0>0\), uniformly in the segment, by reciprocal packing. The change \(R\mapsto-\log(1-R/a)\) is bi-Lipschitz on the resulting fixed-root compact interval. It preserves the gauge comparison. At a nonperiodic root the natural first-hit log law is exactly this \(Q_a\) pushforward by the first-hit cylinders and the uniform reciprocal tail. [PR222, fixed-root gauge and precursor exhaustion](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_REAL_FIBRE_DIMENSION.md)

For completeness the comparison also passes to the natural minimum laws. On a positive-density minimum-\(r\) cell, Weaver 175 constructs a probability on infinite first-hit rays from \(r\). Its cylinder masses are precisely the corresponding limiting natural cell masses, normalized by the cell mass. The cell correction law is the pushforward by \(-\log(1-R_\infty/r)\). Every such ray reaches a nonperiodic vertex \(y\) in a finite initial prefix: if \(r\) is itself nonperiodic take the empty prefix. If it is periodic, first-hit words cannot make a complete cycle lap, and the only periodic inverse edge at any phase is the preceding cycle edge. A nonunit endpoint has no inverse continuation. Partition the probability by its first such prefix, of which there are countably many. On each part the log correction is the fixed prefix correction plus the first-hit log correction to \(y\). The natural mass on that part is dominated by the unrestricted natural precursor mass to \(y\): this follows for the finite-source correction against every nonnegative continuous test by omitting the minimum restriction, followed by the two natural limits. Equivalently use the same domination on all fixed cylinders and then their generated sigma field. Thus the cell law is dominated by a countable sum of translates of measures absolutely continuous with respect to \(\mathcal H^g\), in the sense of null sets. This proof includes the minimum-one cell. For a first hit to an arbitrary periodic target \(a\), partition its sources by their orbit minimum \(r\le a\) and by which of \(r,a\) occurs first. On every used part the first-hit correction to \(a\) equals the first-minimum correction plus or minus one constant, the fixed directed segment between \(r\) and \(a\). Limits on the parts are dominated by the finitely many full minimum-cell measures, using a common weakly convergent subsequence if required. The known first-hit mean therefore inherits the gauge. [Weaver 175/v1, §§8–9](https://rstation.ai/problems/collatz/papers/175/v1) · [PR222, finite minimum partition](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_REAL_FIBRE_SUPPORT.md)

On the cone of sources hitting an escaping unit \(a\), the whole forward correction is the first-hit correction plus the constant future correction of \(a\). Along a forward escaping spine the unnormalized cone measures increase in total variation to the full component law by PR222. The full component law, and its countable union version, consequently have the same gauge comparison.

For the second input PR215 proves that the actual natural log-correction law \(\nu\) of a first hit, a fixed minimum cell, or an escaping component satisfies, for every \(\epsilon>0\),
\[
 |\widehat\nu(\tau)|\ll_{\nu,\epsilon}(1+\log(2+|\tau|))^{-1/2+\epsilon}.       \tag{1}
\]
The proof applies at one defective target edge for first visits, on edges above a fixed minimum, and without defects for the complete escape correction. Its last case also bounds the sum of absolute unnormalized amplitudes over all escaping components, so their full mixture qualifies. Constants may depend on the normalizing mass. This is high-frequency decay on the ordinary log mark itself. [PR215, physical log-Fourier estimate (1) and its consumers](https://github.com/GettysburgResearch/collatz/blob/121054cf6569859585ede5c2d6e024eb2d97bbc5/research/astra-nine-hour-20261128/escape/phase6/LOCAL_TRIT_AND_RAJCHMAN.md)

At a nonperiodic root the canonical residual law in this log coordinate is the natural first-hit law weighted by a constant times \(e^{-L}\). Its support is compact. A smooth compactly supported multiplier equal to this weight on the support preserves (1), by convolution with a Schwartz transform. At a periodic root the canonical law is a countable mixture over the first exit from the cycle, allowing any finite number of laps. Each piece on the log scale is a translate of the canonical law of the nonperiodic exit vertex, since normalized residuals multiply under legal concatenation. The probability of no exit is zero by the strictly subunit full-lap weight. We use the pieces separately when the periodic canonical law occupies the Fourier input. [Weaver 19/v2, formulas (F11) and (F13)](https://rstation.ai/problems/collatz/papers/19) · [Moving-root law and lap normalization](MOVING_REAL_FIBRE_LIMITS.md)

## A logarithmic energy argument

Let μ be a finite measure with \(\mu\ll\mathcal H^g\), and let ν satisfy (1). Nonzero scalings, translations and reflections do not change either hypothesis, up to constants. Fix \(1/2<h<1\) and \(0<2\epsilon<1-h\), and set \(g_h(r)=r(\log(e/r))^h\) at small scales. Then \(g\ll g_h\). The set where \(\limsup_{r\downarrow0}\mu(B(x,r))/g_h(r)=\infty\) has zero \(\mathcal H^{g_h}\) measure. Indeed, for each \(M\) and each fine mesh cover it by fivefold expansions of disjoint balls with \(\mu(B)>M g_h(\operatorname{rad}B)\). Doubling of the gauge bounds the cover cost by \(C\mu(\mathbb R)/M\). Let the mesh tend to zero and \(M\to\infty\). It is then \(\mathcal H^g\)-null and μ-null. Splitting the complement by an integer upper density bound and onset scale, then disjointifying, writes μ as a countable sum of restrictions \(\sigma_j\) satisfying
\[
  \sigma_j(B(x,r))\le C_j r(\log(e/r))^h\qquad(0<r<1/2,\ x\in\mathbb R).
\]
For centers outside the piece use a ball of twice the radius centered on the piece whenever the first ball intersects it.

Majorizing the band indicator by a Gaussian and transforming gives, for \(T\ge2\),
\[
 \int_{-T}^T|\widehat\sigma_j(\tau)|^2d\tau
 \ll T\iint e^{-cT^2|x-y|^2}d\sigma_j(x)d\sigma_j(y)
 \ll_j (\log(e+T))^h .                                                \tag{2}
\]
For the last inequality sum the ball of radius \(1/T\) and the annuli of radii \(2^k/T\), with Gaussian weight \(e^{-c4^{k-1}}\); use finite total mass on the far tail. On the frequency shell \(e^{2^k}\le|\tau|< e^{2^{k+1}}\), (1) and (2) bound the squared Fourier integral for \(\sigma_j*\nu\) by \(O_j(2^{-k(1-2\epsilon-h)})\). The sum converges. Plancherel for finite measures now gives an \(L^2\) density for every \(\sigma_j*\nu\). Their sum is a finite absolutely continuous measure. For a dependent pair with law absolutely continuous with respect to the independent product, take inverse images of Lebesgue-null sets under the sum map. This proves the theorem.

## Ordinary inverse rays avoid projective alignment

At any two specified positive odd ternary units \(a,b\), choose independent canonical inverse rays (or either applicable natural law), with integer states \(X_k,Y_l\). Fix \(p>0\), \(A>1\), and \(\epsilon>0\). Almost surely for all sufficiently large \(H\), whenever \(X_k,Y_l\in[H,AH]\),
\[
    \inf_{d\in\mathbb Z}\left|\frac{2^d X_k}{pY_l}-1\right|
      \gg_{\omega,p,A,\epsilon}
      (\log H)^{-1/2}(\log\log H)^{-1-\epsilon}.                      \tag{3}
\]
A countable collection of multipliers can be imposed simultaneously. The roots may agree; their incoming paths are sampled independently.

Indeed \(Z=\log_2(B_a/(pB_b))\bmod1\) has an absolutely continuous law on the circle by the theorem. For \(\alpha=\log_2 3\) the sum of the lengths of the arcs centered at \(m\alpha\) with radii \(1/(|m|(\log |m|)^{1+\delta})\) over \(|m|\ge2\) is finite for every \(\delta>0\). Borel–Cantelli and absence of exact resonances give, simultaneously for all integers \(m\),
\[
 \|Z-m\alpha\|_{\mathbb R/\mathbb Z}
  \gg_{\omega,\delta,p}[(2+|m|)(\log(2+|m|))^{1+\delta}]^{-1}.          \tag{4}
\]
The PR222 ordinary stationary-ray identity gives \(X_k=B_a 2^{S_k}3^{-k}+O_\omega((k+2)^C)\) and likewise for \(Y_l\). Its upper iterated-logarithm estimate gives \(\log X_k=Dk+O_\omega(\sqrt{k\log\log k})\), \(D=\log(4/3)>0\). Thus comparable heights imply \(k,l\asymp\log H\) and \(|k-l|=O_{\omega,A}(\sqrt{\log H\log\log\log H})\). The log-ratio of the physical states modulo one equals \(Z-(k-l)\alpha+O_\omega((\log H)^C/H)\). Substitution of (4) with \(0<\delta<\epsilon\), and absorption of the third iterated logarithm, proves (3). [PR222, integer stationary-ray identity](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_STATIONARY_RAYS.md) · [PR222, ordinary inverse-ray fluctuations](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_INVERSE_SHELLS.md)

## Constraint on a third correction

Let \(K\) be the common compact Lebesgue-null carrier for the corrections of simple positive segments and their limits. For any two independent laws in the theorem and any countable \(D\subset\mathbb R\),
\[
      \Pr(sL_1+tL_2\in K+D)=0 .                                      \tag{5}
\]
In particular this applies to \(D=\mathbb Z\log2+\mathbb Z\log3+d_0\) for each fixed \(d_0\). An identity coupling such an independent pair to an arbitrary third \(K\)-valued correction by an actual countable-valued shift is impossible. In an empirical sequence, a shift in this dense group can drift through unbounded integer grades before taking a real limit. Hence identities with unrestricted finite-source grades do not by themselves imply (5)'s forbidden event. The minimum-one example already exhibits a singular natural correction with an absolutely continuous two-copy sum under ordinary positive inputs. Equation (3) also shows why incoming-path samples from a shared component need not have nearby physical endpoints at a matched octave. No conclusion on the existence of a second positive component follows here. [PR212, common compact simple-segment correction carrier](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-infinite-descent-20261127/escape/FAIR_CLOCK_DIFFUSION.md)

The probability and Fourier arguments above are written proofs with the indicated prior analytic inputs. No local formalization of these analytic inputs or conclusions is claimed.
