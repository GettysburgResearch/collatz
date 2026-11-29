# A one-sided ordinary series and a continuum of ternary eigenmeasures

Two tests for an escaping component retain different parts of the integer diagonal. Its ordinary analytic generating series has a single logarithmic singularity modulo VMOA and obeys a homogeneous weighted Berg–Meinardus equation. Its positive sources, weighted by high powers of their survival, must exhibit a strict ternary bias at polynomially bounded moving heights. On the ternary space alone the subcritical tilted transfer has an interval of positive full-support absolutely continuous left eigenmeasures, including eigenvalue one. The construction uses the actual negative integer basin of \(-1\). These are written results. They give neither escape exclusion nor a conclusion about an additional cycle.

## The ordinary analytic series

Suppose \(C\) is an escaping positive component. Write \(F(n)=n/\xi(n)\) on \(C\), zero elsewhere, where \(\xi\) is the homogeneous corrected height. Set \(g(n)=F(n)/n\) for every positive integer. The physical shortcut identities give
\[
 g(2n)=\tfrac12g(n),\qquad 3g(3j+2)=2g(2j+1)\quad(j\ge0)
\]
with the first identity only for \(n\ge1\). The underlying height, positivity, simple-orbit reciprocal bound, and in particular \(F(U^j x)\uparrow1\) along the odd map on \(C\), are prior results. Conversely a nonnegative nonzero solution with \(g(n)\ll1/n\) cannot have all its support in cyclic components. A positive lap has homogeneous multiplier strictly below one because its odd steps each make a strictly positive additive correction. Transport of \(g\) around the lap thus forces zero on that cycle and its whole basin. The homogeneous equation detects escape under the quoted positivity input. [PR222, corrected height](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ESCAPE_GAIN_SPECTRUM.md)

For each fixed \(q>0\) put \(a(n)=F(n)^q\) and denote its ordinary mean by \(b_q\). This mean exists by the previously sourced proper minimum law and the conditional terminal mark law. On the cell of minimum \(m\in C\), \(F\) is the survival up to first \(m\) times the fixed \(F(m)\); on all other cells it is zero. Truncation to finitely many minimum cells and then tightness prove existence. The prior lower endpoint estimate gives \(b_q\gg1/q\) for all sufficiently large \(q\) on each such component. [Weaver 175, terminal marks and minima](https://rstation.ai/problems/collatz/papers/175/v1) · [PR221, endpoint mass, pin 41d227c9](https://github.com/GettysburgResearch/collatz/blob/41d227c97dc6614f904d20c3b6529dbed57ecf7a/research/astra-nine-hour-resolution-20261128/analysis/ESCAPE_ENDPOINT_MASS.md)

Define \(G_q(z)=\sum_{n\ge1}a(n)z^n/n\). Then
\[
             G_q(z)=b_q\log\frac1{1-z}+H_q(z),\qquad H_q\in{\rm VMOA}.
                                                                    \tag{1}
\]
Here VMOA means that the analytic function has a boundary value of vanishing mean oscillation on the circle. No analytic continuation across any arc is asserted.

We give the details because a fixed additive frequency, or a fixed real dilation, would not suffice. Counted binary prefix fusion gives \(\sum_{X<n\le2X}|a(n+1)-a(n)|=o_q(X)\). Indeed for all but \(o(X)\) of the integers a common raw clock \(t\le\frac14\log_2 X\) merges the two orbits with equal odd counts. One may use the supplied counted version directly. At a merger the corrected heights agree if they escape in \(C\); the two marks differ by \(O_q(1/X)\), and both vanish outside \(C\). [PR146, complete binary fusion cylinders](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md)

On any fixed compact positive interval the functions \(h_X(v)=a(\lfloor Xv\rfloor)\) are consequently almost invariant in \(L^1(dv)\) under each dilation \(v\mapsto dv\), \(d\in 2^{\mathbb Z}3^{\mathbb Z}\). For dilation by two use the exact even identity for \(F\) and the adjacent variation to fill the other integer in the cell. For three use \(F(3n+2)=(1+1/(3(2n+1)))F(2n+1)\), the even identity, and fixed shifts by at most two; averaging variations over any one fixed residue class is bounded by a constant times the unrestricted average. Substitutions on compact intervals, composition, and inverse substitution give each stated \(d\).

We claim
\[
 \sup_{\theta\in\mathbb R,\, X\le B\le2X}
 \left|X^{-1}\sum_{X<n\le B}[a(n)-b_q]e(n\theta)\right|\longrightarrow0,
 \qquad e(t)=\exp(2\pi it).                                          \tag{2}
\]
On any putative countersequence take \(B/X\to v_0\in[1,2]\) and \(|\theta|\le1/2\). When \(|\theta|\) stays bounded below, summation by parts and adjacent variation give the result. When \(\theta\to0\), passing to the integral on \([1,v_0]\) with frequency \(k=X\theta\) costs \(o(1)\) by integer-cell discretization. Bounded \(k\) follows from the ordinary mean on every fixed subinterval. For \(|k|\to\infty\), let the absolute integral exceed \(\epsilon\) along a subsequence. Choose an arbitrarily large finite number of distinct \(d\in2^{\mathbb Z}3^{\mathbb Z}\) sufficiently close to one. By the preceding invariance and substitution each frequency \(k/d\) has absolute integral at least \(\epsilon/2\) on the same interval. The endpoint changes cost \(O(|d-1|)\). All pairs of these frequencies separate as \(|k|\to\infty\); their exponentials on the fixed interval have a Gram matrix tending to its scalar diagonal. Bessel's inequality for this finite family contradicts the common \(L^2\) bound once the number is large. This proves (2) without a uniform-in-\(q\) claim. Paper 221 already proves additive Fourier cancellation for bounded marks invariant above a finite cutoff using the same two- and three-dilation frequency separation. Here survival powers have summable high-edge toll instead, and the application uses the Hilbert block estimate to obtain VMOA. [Paper 221, additive characters](https://rstation.ai/problems/collatz/papers/221) The quantitative ordinary Gowers theorem in the current pass has a separate moving-band argument for exact invariant colors. [Dyadic Gowers bounds](../explorer_b/DYADIC_GOWERS_BOUNDS.md)

By partial summation, the \(j\)-th dyadic frequency block of \(H_q\) (indices \(2^j\le n<2^{j+1}\)) has sup norm \(o(1)\). Each block has global squared \(L^2\) norm \(O(2^{-j})\) by its coefficients. On an arc of length comparable to \(2^{-k}\), split the blocks at \(k-L,k+L\). The variation of the sum below \(k-L\) is \(O(2^{-L})\) by summing the elementary derivative bounds \(O(2^j)\). The at most \(2L+1\) middle blocks have sup norm \(o_L(1)\). The mean square on that arc of the sum above \(k+L\) is \(O(2^{-L})\) by global orthogonality and division by the arc length. Let \(k\to\infty\) then \(L\to\infty\). This proves (1).

Put \(G=G_1\), \(b=b_1\), \(\omega=e(1/3)\). The exact homogeneous identities on the disk are
\[
 \begin{split}
 G(z)+G(-z)&=G(z^2),\\
 G(z^2)+\omega G(\omega z^2)+\omega^2G(\omega^2z^2)
      &=z\,[G(z^3)-G(-z^3)].                                     \tag{3}
 \end{split}
\]
Extract the residue \(2\bmod3\) on the left of the second line and the odd coefficients on the right. Their real radial consequences include
\[
 \lim_{r\uparrow1}G(-r)=-b\log2,\qquad
 \lim_{r\uparrow1}2\Re[\omega G(\omega r)]=b\log(4/3).             \tag{4}
\]
In fact the ordinary mean and summation by parts give \(G(r^u)-G(r^v)\to b\log(v/u)\) at fixed \(u,v>0\), for example by summing bounded approximations to \((e^{-ux}-e^{-vx})/x\) against the rescaled counting measures. Use the first equation again at \(r^3\), noting that \((1-r)G(r^j)=o(1)\). The second limit is a single real linear combination, not an assertion that the complex radial limit at \(\omega\) exists.

Neklyudov's \(H^2\) fixed-point theorem concerns the *unweighted* Berg–Meinardus operator. Its coefficient fixed vectors are constant on forward components; a nonzero such vector cannot be square summable by the dyadic tower. Our weighted identities admit the factor \(1/2\) on that tower. The weighted transfer considered here is \(Wc(n)=\lambda(n)c(Tn)\), with \(\lambda=1/2,3/2\) on the two parities. On \(\ell(n)=1/n\), \((I-W)\ell\) is zero on evens and \(1/[n(3n+1)]\) on odds. If all orbits reach positive cycles, \(W^k\ell\) decreases coefficientwise to zero and in \(H^2\) by dominated convergence. This alone gives no inversion estimate on VMOA. Behani's Bergman-space hypercyclicity is likewise a different spectral statement. [Neklyudov, arXiv:2106.11859v9](https://arxiv.org/abs/2106.11859v9) · [Behani, arXiv:2303.03203](https://arxiv.org/abs/2303.03203)

## A moving ordinary source test

For fixed \(p>1\) and \(q\ge p\), give all positive integers the probability
\[
 P_{p,q}\{n\}=F(n)^q n^{-p}/Z_{p,q},\qquad Z_{p,q}=\sum_n F(n)^q n^{-p}.
\]
Since \(F<1\) at every positive integer and \(\sup F=1\), these measures escape every bounded set as \(q\to\infty\). For a finite set compare its maximal \(F\) to the strictly larger \(F\) of one fixed integer. The two exact residues satisfy
\[
 \begin{split}
 P_{p,q}(2\mid n)&=2^{-p},\\
 \mathbb E_{p,q}\!\left[{\bf1}_{n=2\bmod3}
       (1-1/(2n))^{q-p}\right]&=\frac{2^p-1}{3^p}.                \tag{5}
 \end{split}
\]
Write \(n=(3x+1)/2\) in the second sum, over odd \(x\); then \(F(x)=(1-1/(2n))F(n)\). This proves (5) with complete physical source normalization. For \(1<p<2\) strict concavity of \(v^{p-1}\) at \(1,3\) gives \(2^p>1+3^{p-1}\). Every weak ternary limit of the ordinary \(P_{p,q}\) therefore has strictly more than Haar mass on \(2\bmod3\), irrespective of the scale of \(q/n\). Finite-defect first-hit marks with \(F=1\) at an attained target have a different zero-temperature limit.

The bias can already be observed at polynomially bounded positive heights. Use the uniform packing estimate that a simple odd path entirely above \(M\) has \(-\log F\le C M^{-\sigma}\) for an absolute \(\sigma>0\). Past the last visit to \([1,M]\) on the chosen escaping odd ray the next state is at most \((3M+1)/2\) and exceeds \(M\). At \(M=\lceil q^{1/\sigma}\rceil\) this single source gives \(Z_{p,q}\gg_{p}q^{-p/\sigma}\) for all sufficiently large \(q\) (onset may depend on the component). Conversely \(F(n)\le(1+1/(3n))^{-1}\) by the first odd toll. Consequently, outside
\[
                \frac{q}{A\log q}\le n\le q^B,                     \tag{6}
\]
the unnormalized mass is \(o(q^{-p/\sigma})\) for fixed sufficiently large \(A,B\) depending on \(p,\sigma\). Use \(\log(1+1/(3n))\ge1/(4n)\) at the lower end and \(\sum_{n>X}n^{-p}\ll_pX^{1-p}\) at the upper. In particular some dyadic subinterval meeting (6) has relative \(F(n)^q n^{-p}\)-weighted ternary excess bounded away from zero, uniformly for every sufficiently large \(q\). This follows by partitioning the truncated interval and averaging (5); the subinterval may be truncated by (6) at its endpoints. The packet proves neither relative cancellation in this sparse ensemble nor a contradiction with (2), whose order of parameters is different.

## The negative integer eigenmeasure and Riesz transport

Let \(m\) denote normalized ternary Haar measure. On \(\mathbb Z_3\) use the odd inverse operator
\[
 K_p h(y)=\sum_{e\ge1,\ 2^e y=1\bmod3}(3/2^e)^p h((2^e y-1)/3),
 \qquad M_p=\frac{3^{p-1}}{2^p-1}.
\]
Then \(K_p^*m=M_p m\). On densities its measure adjoint acts by
\[
 D_p h(x)=3^{p-1}\sum_{e\ge1}2^{-pe}h((3x+1)/2^e).
\]
The \(p=2\) positive integer trace is Weaver 9, Proposition 11. PR223 already constructs the full family of finite *atomic* positive ordinary left eigenmeasures \( \sum_{x\in C,\text{ odd}}\xi(x)^{-p}\delta_x\) if a component escapes, and a positive right harmonic function. We use these operator and orientation conventions. [Weaver 9, §8.1](https://rstation.ai/problems/collatz/papers/9) · [PR223, ordinary tilted Green measures, pin 665e998b](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/wild/ORDINARY_TILTED_GREEN_MEASURES.md)

Take now the actual negative odd ancestors \(a\) of the fixed point \(-1\). If the first hit uses \(k\) odd steps with exponent sum \(S\), put \(w(a)=2^{p(k-S)}\) and \(w(-1)=1\). Appending the loop of exponent one preserves this weight. Every negative ordinary parent \(u=(2^e a-1)/3\) obeys \(|u|\le 2^{e-1}|a|\), since \(2^e|a|+1\le3\cdot2^{e-1}|a|\). Thus \(w(a)\le |a|^{-p}\) and \(\tau=\sum_a w(a)\delta_a\) is finite. Every legal inverse branch stays in this signed odd basin, and
\[
           w(u)=2^{p(1-e)}w(a),\qquad K_p^*\tau=(3/2)^p\tau.       \tag{7}
\]
The sum includes odd multiples of three if they occur as parents. Such atoms have no further parents but still have the unique succeeding negative odd vertex.

For \(0<\beta<1\) set \(I_\beta\tau(x)=\int |x-a|_3^{-\beta}\,d\tau(a)\). More generally the following identity holds for every finite positive ternary measure \(\tau\), as an extended positive identity:
\[
 D_p I_\beta\tau=3^{\beta-1}I_\beta(K_p^*\tau)+C_\tau,\quad
 C_\tau=3^{p-1}\sum_{e\ge1}2^{-pe}\tau\{a:2^e a\ne1\bmod3\}.    \tag{8}
\]
For a legal branch the difference between \((3x+1)/2^e\) and \(a\) has valuation one higher than the difference between \(x\) and its inverse image. Illegal branches have trit distance one. Tonelli proves (8). For the signed basin in (7), \(0<C_\tau<\infty\).

Write \(\lambda_0=(3/2)^p\). For **every** \(\lambda\in(M_p,\lambda_0)\) take
\(\beta=1+\log_3(\lambda/\lambda_0)\in(0,1)\). Positivity at the lower end follows from \(M_p>\lambda_0/3\). Then
\[
       h_\lambda= I_\beta\tau+\frac{C_\tau}{\lambda-M_p},
       \qquad K_p^*(h_\lambda m)=\lambda h_\lambda m.               \tag{9}
\]
This is an absolutely continuous finite full-support eigenmeasure. It can be normalized to mass one. The upper endpoint already has the finite atomic eigenmeasure \(\tau\), and the lower endpoint has Haar measure. For \(1<p<2\), \(M_p<1<\lambda_0\), so (9) includes an exact invariant probability.

The density belongs to weak \(L^{1/\beta}(m)\), to every \(L^r\) for \(1\le r<1/\beta\), and not to \(L^{1/\beta}\). For any measurable \(E\) of Haar mass \(v\), integration of \(\min(v,O(t^{-1/\beta}))\) over \(t>0\) bounds \(\int_E |x-a|_3^{-\beta}\,dm\ll_\beta v^{1-\beta}\), uniformly in \(a\). Sum over the finite measure and test upper level sets. The endpoint divergence follows from the one pole of mass one at \(-1\), summing its exact ternary annuli. At \(\lambda=1\), \(\beta=1-p\log_3(3/2)\). In particular the eigenmeasure even has an \(L^2\) density for \(p>\log(3)/(2\log(3/2))\) within \(1<p<2\).

The displayed representative is finite at **every rational point in \(\mathbb Z_3\) outside the signed pole set**, thus at all positive integers. Indeed if \(r=A/D\) is not a pole, \(3\nmid D\), negative atoms \(a\equiv r\bmod3^j\) satisfy \(3^j\mid Da-A\) with nonzero difference. For all large \(j\), their absolute sizes begin at \(\gg_D3^j\) and lie in one residue modulo \(3^j\), giving total weight \(O_{r,p}(3^{-jp})\). Sum the resulting valuation increments. Its ordinary positive diagonal even satisfies \(\sum_{n\ge1}n^{-p}h_\lambda(n)<\infty\). To see this for the pole part, write \(v=|a|\). Then
\(\sum_{n,v\ge1}n^{-p}v^{-p}|n+v|_3^{-\beta}\ll_p\sum_{N\ge2}N^{-p}|N|_3^{-\beta}<\infty\).
The convolution estimate follows by splitting at \(n=N/2\). The last sum follows by valuation, since \(\beta<p\).

This last integrability is on the *left density*. Transport by the right operator \(K_p\) would be needed for the supersolution pairing with a hypothetical positive atomic left eigenmeasure. More precisely (9) rules out every nonnegative right supersolution with a strict defect on a set of positive Haar measure and finite integral under \(h_1m\). Hölder suffices for the finite integral if it belongs to \(L^t(m)\) with \(t>1/(1-\beta)\). This does not rule out an irregular ordinary-only supersolution.

Our pole transform uses inverse images of the actual negative integer fixed point. PR218's right-operator construction instead transports dyadic poles *forward* from \(-1\); its high-valuation terms reproduce the true positive inverse graph. Prior rational trace work characterizes negative cyclic poles of the canonical \(p=1\) trace, including positive dyadic images. Paper 162's continuous-subinvariant obstruction concerns its two-coordinate renewal operator (5.1), with the positivity condition specified there. None of those statements is being relabeled as (9). Equally, the absolutely continuous measures in (9) have not been identified as limits of the ordinary probabilities in (5). [PR218, positive sampling, pin 960b4252](https://github.com/GettysburgResearch/collatz/blob/960b4252f9a787ab8d25e9e5894cb007d1b08977/research/astra-full-proof-20261128/parity/POSITIVE_SAMPLING.md) · [Rational phase trace, pin e1ae70ed](https://github.com/GettysburgResearch/collatz/blob/e1ae70edda09c8dd08b91fe52c218f3461f0b010/research/critical-orbit-mellin/RATIONAL_PHASE_TRACE.md) · [Mahler 162, §5](https://rstation.ai/problems/collatz/papers/162/v1)

[SignedRiesz.lean](SignedRiesz.lean) locally verifies the negative parent size inequality, its finite product iteration, the elementary separation of oppositely signed representatives at one conductor, and the cleared odd shortcut numerator. The [local Lean 4.36.0 axiom output](../../../reports/astra-open-horizon-20261129/explorer_c/SignedRiesz.lean.log) is for these four finite roots. It does not formalize (1)–(9).
