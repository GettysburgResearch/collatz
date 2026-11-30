# Two ordinary half-lines in the Fourier profile of a rare grade event

**Outcome.** The limiting jump for the grade test below is exactly the natural density of the basin of one. The finite recursion determines the test, but its fixed-block macroscopic limit admits every jump amplitude in \([0,1]\). An explicit standard-cycle calculation defeats a sign-preserving comparison across neighboring ternary centers. These results leave the amplitude undetermined.

Use the signed shortcut \(T(2a)=a, T(2a+1)=3a+2\), and let \(Q_t(n)\) count odd departures through its first \(t\) steps. Put \(M=2^t\) and \(A_t(n)=1_{Q_t(n)\ge\theta t}\), a periodic Boolean function modulo \(M\). Write \(p\) for the natural density of positive integers reaching one. The external inputs are the existence of this density and the first-minimum clock law \(\tau/\log X\to\mu=2/\log(4/3)\) in probability on positive octaves at scale \(X\). On the standard basin this minimum is one. Mazur's positive predecessor floor gives \(p>0\), and applied to an odd ternary unit on any nonstandard positive orbit it shows that \(p=1\) implies full convergence. These inputs are used as written and were not independently formalized here. [Leen v2, clock and density theorems](https://doi.org/10.5281/zenodo.23269488) · [resident clock reconstruction](../explorer_c/MEAN_PARITY_IN_A_FIXED_DIFFUSIVE_WINDOW.md) · [Mazur, external formalization record](https://www.proofatlas.ai/proofs/artifact.collatz.predecessors_positive_lower_density.v001.html).

### The ordinary profile and its fixed-block equation

Choose \(1/2<\theta<\log2/\log(10/3)\) and positive \(c,\eta\) with
\[
 (1-\eta)\log2-c>\theta\log(10/3),\qquad
 1+\eta+\mu c<2\theta .
 \tag{1}
\]
Set \(X=e^{ct}\), \(h=\lfloor\eta t\rfloor\), and \(m=t-h\). On every compact rescaled interval, uniformly under *arbitrary* choices of integers \(j_n\), the empirical measures
\[
 X^{-1}\sum_{n\in\mathbb Z} A_t(n+j_n2^m)\,\delta_{n/X}
 \longrightarrow F_p(x)\,dx,\qquad
 F_p(x)=\begin{cases}1&x<0,\\1-p&x>0.\end{cases} \tag{2}
\]
Convergence is against continuous compactly supported tests. In particular an adversarial change of the highest \(h\) source bits cannot change this limit.

Indeed, all lifts share the first \(m\) parities. At negative ordinary \(n\), every state stays negative, giving \(1\le |T^m n|\le |n|3^{Q_m(n)}2^{-m}\). For positive \(n\) outside the standard basin every state is at least three, giving \(1\le T^mn\le n(10/3)^{Q_m(n)}2^{-m}\). Thus (1) implies \(Q_m(n)>\theta t\) on these two sets throughout \(0<|n|\le CX\) for each fixed \(C\) and large \(t\). On the positive basin of one, outside \(o(X)\) exceptions in each fixed positive rescaled octave, the first arrival \(\tau\) satisfies \(\tau\le(\mu c+o(1))t\) in the usual in-probability sense (any sufficiently small fixed slack suffices). The remaining path alternates. In particular \(\tau<m\) by (1), and every lift has
\[
 Q_t(n+j_n2^m)\le Q_m(n)+h\le (m+\tau)/2+1+h<\theta t .
\]
The ordinary positive-basin indicator has mean \(p\) on every fixed positive rescaled interval by natural density. Truncating \(|n|<\epsilon X\) and letting \(\epsilon\) decrease proves (2).

For \(A_{t,k}=1_{Q_t\ge k}\), the exact recursion reads \(A_{t+1,k}(2n)=A_{t,k}(n)\) and \(A_{t+1,k}(2n+1)=A_{t,k-1}(3n+2)\). Any fixed block acts on a source by a positive slope \(3^q/2^s\) plus a bounded intercept and changes the threshold and depth by bounded integers. The strict margins above absorb these threshold and depth changes, with either sign preserved at all nonzero rescaled source coordinates. If one keeps the residue class in a branch, the positive invariant-set density is the same on each fixed progression by Leen's progression theorem. On passing between the scales \(e^{c(t+1)}\) and \(e^{ct}\), the one-step equation has the form \(F(x)=\tfrac12 F(e^c x/2)+\tfrac12 F(3e^c x/2)\) away from zero. Accordingly the resulting branch profile equations are satisfied separately by the two constant values of \(F_p\), **for every choice of \(p\)**. The single point to which the ordinary cycle \(1,2\) shrinks has zero weight in those equations. This is a failure of identification in the limiting equations, not a family of alternative solutions to the exact finite recursion, which has fixed initial data.

### Which frequencies carry the jump

With the normalized negative-sign discrete transform \(\widehat A_t(b)\), take centered representatives \(-M/2\le b<M/2\). For every \(g\in C_c^\infty(\mathbb R\setminus\{0\})\),
\[
 \sum_{\substack{b\bmod M\\2^h\mid b}}
       \widehat A_t(b)\,g(Xb/M)
       \longrightarrow -\frac{p}{2\pi i}\int_\mathbb R \frac{g(\xi)}{\xi}\,d\xi. \tag{3}
\]
The same limit holds on removing the divisibility condition. To see this, average the left source observable in (2) over all \(2^h\) upper-bit lifts. This projects its Fourier expansion exactly onto \(2^h\mid b\). Equivalently its value is the probability of \(Q_m(n)+\mathrm{Bin}(h,1/2)\ge\theta t\), since extending a fixed parity prefix bijects the remaining source residues with binary suffixes. Test its rescaled integer measure against \(\widehat g(x)=\int g(\xi)e^{-2\pi ix\xi}d\xi\). Its Schwartz tails are uniformly summable on the scaled grid. Poisson summation gives the left side of (3) exactly for large \(t\), since the other frequency translates are spaced by \(X\). To integrate the limit (2), use \(\int \widehat g=g(0)=0\), and insert \(e^{\epsilon x}\) on \(x<0\). The resulting multiplier \((\epsilon-2\pi i\xi)^{-1}\) tends to \(-1/(2\pi i\xi)\) on the support of \(g\).

This sum cannot be evaluated by just the bounded prime-to-six numerators. The fair parity-word bijection and the binomial Chernoff bound give \(|\widehat A_t(b)|\le \mathbb E A_t\le e^{-tD}\), where \(D=\theta\log(2\theta)+(1-\theta)\log(2(1-\theta))>0\). After removing powers of two and three from \(|b|\), each possible remaining integer contributes at most \(O(t^2)\) frequencies. All remaining integers up to \(e^{(D-\epsilon)t}\) together contribute \(o(1)\) to (3) for any fixed \(0<\epsilon<D\). For a nonnegative nonzero \(g\) supported on positive frequencies, the surviving limit has strictly positive imaginary part. This conclusion concerns a threshold of the *total grade*. Paper 95's individual-frequency binomial asymptotics concern the *terminal parity*. The earlier project obtains an unknown signed remainder for a harmonic terminal-parity test. [Wren and Weaver, Paper 95 v2](https://rstation.ai/problems/collatz/papers/95) · [PR225, harmonic Fourier test](https://github.com/GettysburgResearch/collatz/blob/5114d248f2016236417183c5ee9ba790fe7dfbae/research/astra-open-range-20261130/explorer_a/PARITY_HARMONIC_FOURIER_TEST.md).

### Moving a ternary center through an ordinary source

For a positive fixed source \(n\) put \(q=Q_t(n)\) and \(D_t=2^t/3^q\). In the binary integers \(n-D_t\equiv n\pmod {2^t}\), so the exact affine word gives
\[
                   T^t(n-D_t)=T^t n-1.
\]
When \(n<D_t\), keeping the rational pilot nonpositive through time \(t\) would thus force the positive integer endpoint to be one. The premise already fails at \(n=1\) for every odd \(t=2j+1\) with \(j\ge2\). Then \(D_t=(2/3)(4/3)^j>1\), while the pilot ends at one. At positive even \(t\) the pilot ends at zero. On any hypothetical nonstandard positive cycle, the full-lap inverse gain exceeds one by telescoping the positive odd-step corrections. Hence \(D_t>n\) eventually along every lap phase, yet the pilot ends at a positive integer on all such phases. A true negative-to-positive step for an odd-denominator rational can occur at an odd rational input in \((-1/3,0)\). Negative ordinary integers cannot make that transition.

Thus the adjacent-center computation returns the exact original endpoint. Extending the negative-integer sign estimate into those moving rational pilots would assume the very information needed at the positive source. No independent normalization of (3) to its value at \(p=1\) has been proved. [Earlier positive-grid and moving-root review](../explorer_b/POSITIVE_GRID_AND_MOVING_ROOT_REVIEW.md).
