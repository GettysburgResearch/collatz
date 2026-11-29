# Real and binary evaluation of a parity series

López and Stoll's Theorem 1 asserts that the lower asymptotic density of odd departures of every divergent odd-denominator rational trajectory equals \(\log_3 2\). The proof in §6 invokes Monks–Yazinski for the lower bound. Its other direction depends on a comparison between the real and binary values of the same formal series. The upper bound is excluded from the inputs to this pass for the reason below. [López and Stoll, *The 3x+1 Periodicity Conjecture in R*, arXiv:2101.12747v1, Theorem 1 on printed p. 6, equations (15)–(16) on pp. 7–8, proof on pp. 29–30](https://arxiv.org/pdf/2101.12747)

For an infinite word with ones at \(d_0<d_1<\cdots\), its rational length-\(\ell\) partial sum is
\[
 P_\ell=-\sum_{d_i<\ell}2^{d_i}3^{-i-1}.
\]
Its residues modulo \(2^\ell\) are compatible, because every new term has binary valuation at least \(\ell\). They determine the binary limit \(\Phi_2\), regardless of real convergence. In the supercritical-density case the paper obtains a finite real limit \(\Phi_{\mathbb R}\) and invokes a real-orbit accumulation lemma. At the step from its real conclusion \(\Phi_{\mathbb R}\notin\mathbb Q_{\rm odd}\) to the assertion that \(\Phi_2\) has an aperiodic binary expansion, the cited equations specify the residues of the **partial sums**. They do not establish that a rational binary limit forces their real limit to be the same rational, or even a rational. The eventual periodicity of a binary expansion characterizes the binary number represented by those residues.

For an explicit comparison with matching denominator support, monotonicity, and exponential convergence in both completions, set \(F_j=\lfloor(3/2)^j\sqrt2\rfloor-2\) and \(u_j=-(2/3)^jF_j\), for \(j\ge3\). The binary valuations satisfy \(v_2(u_j)\ge j\). In the real norm
\[
 2(2/3)^j\le u_j+\sqrt2<3(2/3)^j.
\]
Thus \(u_j\to0\) in \(\mathbb Z_2\) and \(u_j\downarrow-\sqrt2\) in \(\mathbb R\). More precisely, \(u_j-u_{j+1}=2^j c_j/3^{j+1}\), with \(c_j=2F_{j+1}-3F_j\in\{1,2,3,4\}\). Writing \(\theta_j=\{(3/2)^j\sqrt2\}\) gives \(c_j=2+3\theta_j-2\theta_{j+1}\in(0,5)\). Even rational partial sums of this restricted shape can have a rational binary value and an irrational real value. The example has free integer digits \(c_j\). The Collatz parity series has a single power of two per successive ternary denominator and strictly increasing exponent positions. This comparison invalidates a generic argument from convergence and compatible residues. It does not refute Theorem 1 or exhibit a divergent rational Collatz trajectory.

There is an exact description in the positive-integer case which displays the extra arithmetic a proof would have to use. For a hypothetical escaping source \(x\), set \(a_\ell=3^{Q_\ell(x)}2^{-\ell}\), \(y_\ell=T^\ell x\). The finite affine identity gives \(P_\ell=x-y_\ell/a_\ell\), so \(P_\ell\to x\) in \(\mathbb Z_2\). Telescope the one-step real multiplicative corrections instead and obtain
\[
 \lim_{\ell\to\infty}P_\ell=x-H(x),\qquad
 H(x)=x\prod_{y\in O(x),\,y\ {\rm odd}}(1+1/(3y))>x.
\]
The reciprocal sum is finite by uniform simple-orbit packing. Real convergence therefore already follows along *every* positive escape, including a putative trajectory at the critical lower density. The issue is to exclude the positive diagonal integer \(x\) for this particular parity word. The fixed word has a positive binary value and a negative real value under the escape hypothesis. [Prior real-mirror and gain-spectrum proof, PR222](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ESCAPE_GAIN_SPECTRUM.md)

The completion issue was previously identified in Lyapunov Weaver's Paper 69, §B.8, and restated with the ordinary mirror in Paper 168, §2. The bounded-digit monotone sequence above is included as an elementary comparison. [Paper 69, *Algebraic extremal morphic densities and rational Collatz parity*](https://rstation.ai/problems/collatz/papers/69) · [Paper 168, *Mahler's reduction for the Collatz map*](https://rstation.ai/problems/collatz/papers/168/v1)
