# The positive integer diagonal of the Haar-contracting inverse Green function

**Priority correction:** the component-spectrum and harmonic-renormalization mechanisms have direct earlier project sources. The [all-branch priority audit](../../../reports/astra-open-range-20261130/PRIORITY_AUDIT.md) separates the current clock-specific formulas from those prior results.

**PROPOSED written reduction, 2026-11-30.** The affine inverse kernel has a finite Haar resolvent and finite values at every ordinary positive integer. Its potential, after a first-visit normalization, has an explicit discrete spectrum of limiting *physical* values. The nonzero values are exactly the total corrected source weights of escaping ordinary components. Closing the corresponding pointwise bound remains OPEN.

For the shortcut map let \(q_t(x)\) count its odd departures through \(t\) steps and let \(a_t(x)=3^{q_t(x)}2^{-t}\). For \(s>1\) define the canonical extended-nonnegative function on \(\mathbb Z_3\)
\[
 \begin{split}
 L_s h(z)&=2^{-s}h(2z)+(3/2)^s1_{z=2\bmod3}\,h((2z-1)/3),\\
 H_s(z)&=\sum_{t\ge0}L_s^t1(z).
 \end{split}                                                            \tag{1}
\]
This is the monotone sum of actual finite cylinder functions, which defines its representative even at exceptional singleton inputs.

**Haar and physical regions.** For \(1<s<2\),
\[
 \int_{\mathbb Z_3}H_s\,dz=\frac1{1-\lambda_s},\qquad
 \lambda_s=2^{-s}+3^{s-1}2^{-s}<1.
 \tag{2}
\]
Haar invariance under multiplication by 2 and the odd inverse branch's domain of mass \(1/3\) give the eigenfunctional identity. Strict convexity of \(\lambda_s\) and \(\lambda_1=\lambda_2=1\) give the strict gap. The triangle inequality also gives \(H_s\in L^p\) whenever \(p>1\) and \(2^{-s}+(3/2)^s3^{-1/p}<1\), an open neighborhood of \(p=1\). At \(-1\), repeating the odd inverse gives \(H_s(-1)=+\infty\) for every positive \(s\). Thus (2) cannot be interpreted as a uniform pointwise bound.

Every inverse word in (1) legal at a positive integer consists entirely of positive integers. Its endpoint \(x\) has \(T^t x=n\), time \(t\) and weight \(a_t(x)^s\). Write
\[
 R_t(x)=\frac{a_t(x)x}{T^t x}
 =\prod_{\substack{i<t\\T^i x\ {\rm odd}}}
       (1+1/(3T^i x))^{-1}\in(0,1].
\]
Thus \(n^{-s}H_s(n)=\sum_{t,x:T^tx=n}x^{-s}R_t(x)^s\).

Let \(\tau_n(x)\) be the first visit to \(n\), whenever it exists. On a periodic ordinary \(n\) of least period \(\ell\) and grade \(k\), let \(\beta_n=3^k/2^\ell<1\), using the strict positive correction around the lap. Set \(\beta_n=0\) off positive cycles. The canonical first-visit potential is
\[
 B_s(n)=(1-\beta_n^s)n^{-s}H_s(n)
        =\sum_{x:\tau_n(x)<\infty}x^{-s}R_{\tau_n(x)}(x)^s
        \ \le\zeta(s).                                                  \tag{3}
\]
At a cycle, every further visit comes after some whole number of laps, multiplying \(R^s\) by the corresponding power of \(\beta_n^s\). Away from a cycle there is one visit at most. Formula (3) proves pointwise finiteness of (1) at **every** ordinary positive input for every \(s>1\), independently of the Haar restriction.

**Physical cluster law.** For a simple infinite ordinary orbit define \(R_\infty(x)=\lim_tR_t(x)>0\). Positivity uses the previously proved reciprocal summability for distinct positive orbit states; its uniform tail is stronger than needed. For an escaping component \(C\), let
\[
 b_s(C)=\sum_{x\in C}x^{-s}R_\infty(x)^s>0,\qquad
 \sum_{C\ {\rm escaping}}b_s(C)\le\zeta(s).                            \tag{4}
\]
Along the forward spine of any fixed \(v\in C\), \(B_s(T^jv)\to b_s(C)\). Indeed, any fixed \(x\in C\) reaches every sufficiently late point on that spine, at times tending to infinity; points outside \(C\) never reach it. Dominated convergence in (3) applies.

Conversely, if \(n_i\to\infty\) and \(B_s(n_i)\ge\epsilon>0\), select \(M\) with \(\sum_{x>M}x^{-s}<\epsilon\). Each \(n_i\) then occurs on one of the first \(M\) ordinary trajectories. Passing to any subsequence of \(B_s(n_i)\) with a nonzero limit, a further subsequence lies on one fixed unbounded ordinary trajectory. The previous paragraph identifies that limit. Zero is actually attained as a limit: at \(n=3^j\) every predecessor is obtained by repeated doublings, for which \(R=1\), and \(B_s(3^j)=(1-2^{-s})^{-1}3^{-js}\). Therefore
\[
  \operatorname{Clust}_{n\to\infty} B_s(n)
       =\{0\}\cup\{b_s(C): C\ {\rm escaping}\}.                         \tag{5}
\]
In particular \(B_s(n)=o(1)\) is equivalent to absence of a positive escaping orbit. For each fixed \(\epsilon\), the entire superlevel set, outside a finite set, is contained in finitely many actual escaping spines. This is a statement about the **original ordinary positive integers**. It remains valid if there are infinitely many positive cycles of arbitrarily large period. The first-visit removal in (3) matters for this cyclic case.

**An unconditional weighted potential bound.** Even without first-visit removal,
\[
 \sum_{n\ge1} n^{-s-1}H_s(n)\le C_s\zeta(s).                            \tag{6}
\]
For any odd input \(u\ge1\) and \(R^{-}=R_i(x)\), the next step decreases \((R^{-})^s\) by
\((R^{-})^s[1-(1+1/(3u))^{-s}]\ge c_s(R^{-})^s/u\), for some \(c_s>0\) uniform on \(u\ge1\). The even inputs immediately preceding this odd input have the same \(R\), and their reciprocal sum is at most \(1/u\) by the geometric series. Every finite starting segment terminates in a next odd state since the inputs are positive. Hence the full sum \(\sum_i R_i(x)^s/T^ix\) is at most \(2/c_s\) even on cycles or escape. Use Tonelli and the physical expansion following (2). The same loss formula gives the exact nonnegative escape flux
\[
 \sum_{C\ {\rm escaping}}b_s(C)
 =\zeta(s)-\sum_{\substack{u\ge1\\u\ {\rm odd}}}
 \bigl[1-(1+1/(3u))^{-s}\bigr]u^{-s}H_s(u).                            \tag{7}
\]
A cyclic tail makes \(R_i(x)\to0\) by its strictly subunit lap gain. Equation (7) follows by telescoping all individual sources. Terms on the right are absolute nonnegative losses.

**Where the Haar contraction loses the integer.** Group the cylinder expansion in (1) by grade. All words having exactly \(k\) odd inverse steps depend only on \(z\bmod3^k\); infinite sums over intervening doublings have this same dependence. The total across grades at most \(k\) is nonnegative and bounded above by \(H_s\). For any permitted \(p>1\), Hölder and (2) therefore bound this truncated potential on a specified class by \(3^{k/p}\|H_s\|_p\). At \(k\le\log_3 n\) its normalized contribution is \(O_s(n^{1/p-s})\), uniformly tending to zero. At a nonzero cluster in (5), the excess comes from grades deep beyond this physical ternary depth. Along an actual escaping spine from a fixed small source the number of odd steps is at least \(\log_{3/2}(n/(x+1))-O(1)\), since \(T(y)+1\le(3/2)^e(y+1)\) on either parity. Thus the Haar contraction, the pointwise finiteness and the physical integrability (6) all permit nonzero escape spikes on an increasingly thin collection of classes.

**Sources and distinction.** PR223's [ordinary tilted Green measures](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/wild/ORDINARY_TILTED_GREEN_MEASURES.md) studies corrected-height eigenmeasures and their path biases. PR224's [ordinary Hardy and ternary Riesz comparison](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_c/ORDINARY_HARDY_AND_TERNARY_RIESZ.md) works with the homogeneous left branch equation and physical survival. The simple-orbit reciprocal estimate is already available from [Weaver, Paper 28 v3, Corollary in §5](https://rstation.ai/problems/collatz/papers/28/v3). Here the nonhomogeneous potential is defined on the *full ternary space* before evaluation at the ordinary diagonal. The proof of (5) and (7) uses actual forward uniqueness, positivity and ordered integer summability. A pointwise bound on its remaining high-grade contribution, and a separate exclusion of other cycles, remain OPEN.
