# Incoming logarithmic corrections at a high downward landing

Use the positive shortcut map \(T\). The logarithmic correction of a finite segment from \(x\) to \(y=T^s x\) is
\[
 L(x,s)=\sum_{0\le i<s,\ T^ix\ {\rm odd}}\log(1+1/(3T^ix))
        =\log y-\log x-Q_s(x)\log3+s\log2 .
\]
Let \(K(y)\) be the closure of these values over finite first-hit segments ending at \(y\), including the empty segment. Write \(U(y)=\sup K(y)\) and \(M(y)=\min_{t\ge0}T^t y\). All these sets lie in a common compact interval.

**Written result.** For every fixed \(B\), uniformly as \(y\to\infty\) over \(M(y)\le B\), \(U(y)\to0\). Thus even a freely resampled incoming path at such a high landing supplies a vanishing normalized logarithmic correction. The uniformity extends to the entire closed support. This concerns the first arrival and the logarithmic normalization.

## Deterministic argument and the source of uniformity

For fixed \(R,B\), there are only finitely many \(y\) for which *both* some \(x\le R\) reaches \(y\) and \(y\) reaches some \(b\le B\). For each of the finitely many \(x\), its orbit either eventually repeats or has distinct states throughout. In the first case the whole orbit is finite. In the second case only finitely many terms belong to \([1,B]\), and the segment up to their last such term is finite. This proof gives no effective uniform height for the connecting segments.

Fix \(H_2(\log_3 2)<\eta<1\), where \(H_2\) is binary entropy in bits. The prior uniform simple-path estimate bounds the number of odd states of any nonrepeating ordinary segment in \([H,2H)\) by \(C_\eta H^\eta\). Summing its dyadic tail gives for every such segment
\[
 \sum_{z\ {\rm odd}\ \text{on the segment},\ z>R}\log(1+1/(3z))
                                      \le C'_\eta R^{\eta-1}.                     \tag{1}
\]
A finite first-hit segment is simple, since a repeat strictly before its first hit would trap the orbit on a cycle it would already have traversed before arriving. For each sufficiently large \(y\) with \(M(y)\le B\), the preceding finite-set argument excludes every vertex \(\le R\) from every segment ending at \(y\). Hence \(U(y)\le C'_\eta R^{\eta-1}\); now let \(R\to\infty\). The support bound in terms of the lowest ancestor and the requisite simple-path estimate are prior. [PR224, uniform incoming support bound (2), commit 67bfd79](https://github.com/GettysburgResearch/collatz/blob/67bfd79cc212d795961dc8965e65cda1f15b0340/research/astra-open-horizon-20261129/explorer_c/MOVING_REAL_FIBRE_LIMITS.md) · [PR224, orbit count (3), with its earlier Weaver/Faulconer sources](https://github.com/GettysburgResearch/collatz/blob/67bfd79cc212d795961dc8965e65cda1f15b0340/research/astra-open-horizon-20261129/explorer_c/NATIVE_REAL_FIBRE_SPIKE_AVOIDANCE.md).

There is a global description of all possible nonzero Hausdorff limits. In any escaping component \(C\), let \(L_\infty(x)\) be its complete forward correction and put \(K_C=\overline{\{L_\infty(x):x\in C\}}\). On every fixed forward ray \(y_j\) of \(C\), \(K(y_j)\to K_C\) in Hausdorff distance. Indeed \(L_\infty(y_j)\to0\) by summability, and
\[
 K(y_j)+L_\infty(y_j)=\overline{\{L_\infty(x):x\text{ reaches }y_j\}}.
\]
The compact sets on the right increase and their union is dense in \(K_C\), because every vertex of \(C\) eventually meets the ray. Finite nets give Hausdorff convergence. Conversely, if \(y_j\to\infty\) and \(U(y_j)\ge\epsilon\), choose \(R\) by (1) so that each \(y_j\) must have a predecessor \(\le R\). After passage to a subsequence all lie on a single forward ray from one such predecessor. The ray is escaping and the first assertion applies. Only finitely many components can occur for each \(\epsilon\). Hence every Hausdorff accumulation set at high ordinary sites is either \(\{0\}\) or one of the \(K_C\). Every escaping \(C\) occurs, with nonzero \(K_C\) since its ray has an odd departure. For example, \(\{0\}\) occurs at high powers of two by their bounded future minimum. This is the support version for finite first hits. The earlier fixed-component measure and canonical normalization results are stronger in their probabilistic directions and explicitly distinguish cycle laps. [PR222, fixed-root support and escaping-component exhaustion](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_REAL_FIBRE_DIMENSION.md) · [PR193, closed escaping carrier](https://github.com/GettysburgResearch/collatz/blob/100ba857239a180840930765047d65ede92abeec/research/astra-six-hour-20261127/escape/CLOSED_CORRECTION_SUPPORT.md).

## A two-squaring experiment and its actual missing scale

For a possible directed square closure, let \(f\) be a full binary component mark such that \(f(x)=1\Rightarrow f(x^2)=1\). This also describes the complement under the opposite directed premise. Starting with any marked root \(a\), one can take a predecessor \(n\to a\), then square \(n\), run its trajectory to a state \(m\), take an independent incoming path \(r\to m\), and square \(r\). Every one of these operations legitimately preserves mark one in the stated direction.

In additive coordinates it was tempting to choose \(m\) at the first crossing below \(a\). If the two corresponding first-segment inverse and direct formulas are \(n=C(a-\beta_1)\) and \(m=A(a-\beta_1)^2+E\), then the derivative in \(\beta_1\) has magnitude \(2A(a-\beta_1)\). When \(a-\beta_1\asymp a\), \(m\asymp a\), and the relative forward correction is small, this derivative has constant order. A second absolute incoming carry at \(m\) is thus in the same additive units as the first, unlike a direct quartic expansion at height \(a^2\).

Take any ordinary octaves \(N_j\to\infty\), thresholds \(a_j\to\infty\), and any conditioning events \(F_j\) on odd or prime parameters \(n\in(N_j,2N_j]\) whose probabilities have a common positive lower bound. Assume \(n^2>a_j\) on the selected sample (or remove a vanishing exception). The global minima of the squares remain tight under these conditionings, by the unconditioned tight minimum on the corresponding population. Consequently with probability tending to one the first downward landing \(m_j\le a_j\) exists, and \(a_j/2<m_j\le a_j\), since a single shortcut decreases by at most a factor of two. For every fixed \(B<a_j/2\), whenever the square's minimum is \(\le B\) it lies at or after the landing, so \(M(m_j)\le B\). The proven deterministic statement implies
\[
 U(m_j)\longrightarrow0\quad\hbox{in conditional probability}.
\]
Also \(L(n^2\to m_j)\ll_\eta a_j^{\eta-1}\) by (1), because the whole pre-landing segment stays above \(a_j\). In particular the conclusion is uniform over the second incoming path, however selected. For ordinary sources, reaching a moving unit site \(a_j\) on the forward ray of a fixed ternary unit \(a_0\) is an admissible conditioning on every sufficiently large source octave: its cone contains the positive-lower-octave cone of the one fixed \(a_0\). This uniform positive lower bound does not require estimating the date of arrival. If the construction also requires a controlled travel clock to the moving site, that is an additional condition. [Tight square minima and fixed-cut estimates](../explorer_b/SQUARE_GRADE_AND_MINIMUM.md) · [Actual minimum clocks and the ordinary/prime populations](ACTUAL_MINIMUM_CLOCKS_ON_SQUARES.md).

More explicitly, eliminating the actual integer states from the three finite affine equations gives
\[
       \log r^2 =4\log a-4L(n\to a)+2L(n^2\to m)-2L(r\to m)+\lambda,
                         \qquad \lambda\in\mathbb Z\log2+\mathbb Z\log3.
\]
At these matched downward landings both middle and second incoming **logarithmic** noises vanish in the indicated limit. Thus the prior absolute-continuity theorem for two independent nondegenerate fixed-root log laws cannot be applied as that limit. The lattice displacement \(\lambda\) is also unconstrained. Absolute carries of the form \(m(1-e^{-L(r\to m)})\) need not vanish, since \(m\to\infty\); their unit-scale distribution and the branch-dependent physical multipliers are separate unresolved issues. At fixed supplied unit roots there is already an interval in the sum of 33 absolute support sets. Its construction selects independent coordinates, whereas the stage roots and contraction factors in this experiment are chosen by the preceding physical paths. [PR224, two independent corrections](https://github.com/GettysburgResearch/collatz/blob/67bfd79cc212d795961dc8965e65cda1f15b0340/research/astra-open-horizon-20261129/explorer_c/TWO_TERMINAL_CORRECTIONS_SMOOTH.md) · [PR215, 33 positive first-hit correction sets](https://github.com/GettysburgResearch/collatz/blob/121054cf6569859585ede5c2d6e024eb2d97bbc5/research/astra-nine-hour-20261128/machinery/phase6/POSITIVE_CORRECTION_SUMS.md).
