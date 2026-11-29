# Products of ordinary inverse rays have forbidden clock strips and coherent long subblocks

Let \(Uu=(3u+1)/2^{v_2(3u+1)}\) on odd positive integers and let \(T\) be the one-halving shortcut map. Take independent ordinary inverse rays \((X_k),(Y_l)\) from specified positive odd ternary units \(a,b\) under their canonical laws, with the natural predecessor law also allowed at a nonperiodic root. Let \(S_k,S'_l\) be their accumulated halving counts. All assertions below concern the actual positive integers \(Z_{k,l}=X_kY_l\).

## A forbidden strip on the entire joint tail

Almost surely, for every finite set \(M\) of positive odd targets and integer \(D\ge0\), there is a \(K\) such that for **every** \(k,l\ge K\), no simple odd orbit segment from \(Z_{k,l}\) to \(m\in M\) has a number of odd departures in \([k+l-D,k+l+D]\). This includes every first hit to a bounded target. In addition, for every fixed escaping component \(C\) and any choice of its absolute signed odd grade \(b_C\),
\[
 \inf\{|b_C(Z_{k,l})+k+l|: k,l\ge K,\ Z_{k,l}\in C\}\ \longrightarrow\infty,
\]
where the empty infimum is infinite. The two factors may lie in any rooted components.

Indeed, on every joint tail the positive number
\[
 A_{kl}=3^{k+l}2^{-S_k-S'_l}Z_{k,l}
      =(a-R_k)(b-R'_l)\longrightarrow B_aB_b>0
\]
by the ordinary inverse identity. The limit has an absolutely continuous law by the [two-terminal convolution theorem](TWO_TERMINAL_CORRECTIONS_SMOOTH.md). All simple positive segments have normalized multiplicative corrections in one compact Lebesgue-null \(K_0\subset[c,1]\). If a segment to \(m\) uses \(k+l+d\) odds and \(s\) raw ticks, its exact formula is
\[
 A_{kl}=m\,3^{-d}2^{s-S_k-S'_l} f,\qquad f\in K_0.
\]
With \(m,d\) bounded, positivity of the limit bounds the integer exponent of two on any infinite such subsequence. A further subsequence fixes the discrete data and puts \(B_aB_b\) in a countable union of dilates of \(K_0\), an event of probability zero. On an escaping component write \(Z=H_{C,0}2^i3^{b_C(Z)} f_\infty(Z)\), with \(f_\infty(Z)\in K_0\) by partial-segment limits. The same argument gives the second assertion, simultaneously over the countably many actual components and integer origins. [PR212, compact ordinary simple-segment carrier](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-infinite-descent-20261127/escape/FAIR_CLOCK_DIFFUSION.md) · [PR223, absolute component grades](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/wild/RANKWISE_MINIMA.md)

## Exact transport over unbalanced long subblocks

Fix \(0<\beta<\gamma<1\). Use the PR222 shells \(L_i=1.001^i\), \(H_i=e^{L_i}\), and the last exit \(v_i=\max\{k:X_k\le H_i\}\). Put \(I_i=(v_i,v_{i+1}]\cap\mathbb Z\), \(L=L_i\) and \(t=\lfloor L^\gamma\rfloor\). Almost surely, in every sufficiently late shell, **uniformly** for every \(0\le l\le L^\beta\) and \(1\le r\le L^\beta\), all but \(o(|I_i|)\) indices \(k\in I_i\) have the following property. With \(p=Y_l\), \(s=S_{k+r}-S_k\), two actual paths from \(pX_{k+r}\) and \(pX_k\) meet at the respective raw dates \(s+t,t\). Their accumulated odd counts at this meeting differ by **exactly** \(r\), with the higher-index starting point accumulating the additional \(r\). Their prefixes to this meeting stay above \(\exp((1-o(1))L)\). The analogous vertical theorem holds on interchanging the rays. Countably many rational exponents can be imposed simultaneously. Here the uniform claim bounds the worst *per-pair fraction* of bad indices. It allows different exceptions for different \((l,r)\).

In particular every common finite-target first-hit suffix after this high merger has exactly the native difference in both odd and raw clocks. Membership in an escaping component agrees between the two endpoints, and on such a component both normalized integral height coordinates are constant across each of these blocks:
\[
 b_C(pX_{k+r})+(k+r)=b_C(pX_k)+k,\qquad
 a_C(pX_{k+r})-S_{k+r}=a_C(pX_k)-S_k .
\]
Here \(H(x)=H_{C,0}2^{a_C(x)}3^{b_C(x)}\). For the finite-target assertion fix the height cutoff before taking large shells.

### A single rooted-word test

Start this calculation with an odd binary-Haar input \(u\), a fixed odd positive \(p\), and \(s\) the raw time of the \(r\)-th odd-to-odd step. Thus \(T^s u\) is odd, and exactly \(r\) odds departed before date \(s\). Let \(q\) count the odds of \(pu\) before that date. Write \(u=\rho+2^s z\) with \(0\le\rho<2^s\). Conditional on \((s,\rho)\), the requirement that \(T^s u\) be odd fixes one parity of \(z\); the remaining digits are fair. The words through raw date \(s\) on both arms are already fixed. For positive lifts, as well as over the binary integers, the true ensuing pair is
\[
 T^s(pu)=T^s(p\rho)+p3^q z,\qquad pT^s(u)=pT^s(\rho)+p3^r z.
\]
Order the arms by their powers of three. Their relation is \(v,3^{|q-r|}v+d\), with initial effective grades \(q,r\) attached to the two respective arms. The choice of \(z\) makes \(v\) Haar on one parity class, because its slope is odd. The normalized offset \(|d|/3^{|q-r|}\) is bounded by \(C(p+1)3^{s+1}\): both displayed intercepts satisfy this crude bound by the positive raw affine formula with \(\rho<2^s\). The counted fusion estimate from a canonical affine state therefore bounds conditional failure by time \(t\) by
\[
  C\min\left(1,\frac{1+|q-r|+\sqrt{s+\log(2+p)}}{\sqrt{t+1}}\right).
\]
One parity condition costs a factor of at most two in this unconditional Haar upper bound. Successful fusion means equality of both the values and the effective grades. The successful cylinder yields these exact equalities on every positive lift. [Weaver 124/v1, Lemma 2 and the canonical grade convention](https://rstation.ai/problems/collatz/papers/124/v1) · [PR146, growing gaps on complete binary cylinders](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md)

Here \(s\) is the sum of \(r\) iid geometric gaps of mean two and variance two. Also \(\mathbb E|q-r|\ll\sqrt r\), uniformly in odd \(p\). To check the latter despite the dependent clock, extend the parity filtration of \(u\) through its \((r+1)\)-st odd bit, at raw index \(s\); the number of exposed bits \(s+1\) is a stopping time. Beyond the prescribed first odd bit, the centered parity bits of \(pu\) are martingale differences of absolute value \(1/2\) for this same filtration. Indeed multiplication by an odd integer permutes the two lifts of every binary prefix, and the next shortcut parity bit also permutes the lifts. Optional second-moment summation up to \((s+1)\wedge N\), followed by Fatou and \(\mathbb E(s+1)=2r+1\), yields \(\mathbb E|q-s/2|\ll\sqrt r\), including the bounded final-bit adjustment. Use \(\mathbb E|s-2r|\le\sqrt{2r}\). Consequently the failure probability for the complete word test is
\[
        \ll \sqrt{\frac{1+r+\log(2+p)}{t+1}}.                         \tag{1}
\]
The test depends only on the first \(r+t+1\) odd gaps of \(u\): the first \(r\) determine the stopping clock, and the next \(t+1\) are more than sufficient to expose the additional raw digits. No independence of the two product arms is used.

### Transfer to actual fixed-target inverse paths

For a fixed nonperiodic root use the natural inverse law first. Condition independently on a typical entire second ray. The PR222 height law gives \(\log(2+Y_l)\le C_\omega(1+l)\), so (1) is \(O_\omega(L^{-(\gamma-\beta)/2})\) for the indicated rows. Apply the last-exit passage comparison of PR222 to the following bounded bad-shell test. In chronological forward order, discard indices whose full \((r+t+1)\)-gap windows are not contained in the shell segment and count failures of (1) inside. The discarded fraction is \(O((r+t+1)/L)\) on a shell of length \(\asymp L\). On the actual reversed ray a window starting at \(X_{k+r}\) is read inward; it tests exactly the pair with endpoint \(X_k\).

In the moderate smooth-source comparison the entire shell is a subinterval of an iid tape of \(J=\lfloor L/10\rfloor\) geometric gaps except with probability \(O_A(L^{-A})\), in the sense of the PR222 proof. Its length is \(\gg L\) with the same exception. On the tape, for each \(p,r\) all starts in one class modulo \(m=r+t+1\) use disjoint independent windows with the same failure probability (1). For any interval of \(\gg L\) starts, a fraction exceeding its mean by \(\epsilon\) has probability at most \(m\exp(-c\epsilon^2 L/m)\), by the bounded-variable Hoeffding inequality in each class. A polynomial number of possible intervals, multipliers \(Y_l\), and block lengths \(r\) suffices. Taking \(\epsilon=L^{-(1-\gamma)/4}\) makes the union error smaller than every inverse power of \(L\). The selected random crossing subinterval is covered by this simultaneous bound.

The smooth-source telescope for bounded tests and division by the target's positive precursor density now give the same summable shell bound, with its fixed-root constant, on the actual natural law. Borel–Cantelli, equivalence with the nonperiodic canonical law, and then Fubini undoing the second-ray conditioning prove the assertion. A periodic canonical ray exits its cycle in finite depth almost surely. Condition on this countable initial prefix and use the nonperiodic result on the continuation. A fixed finite shift of the depth origins changes none of the bounds, using a slightly larger inner exponent if necessary. Finally the eventual PR222 maximum gap is \(O_\omega(\log L)\) in these shells, giving \(s\ll_\omega L^\beta\log L=o(L)\). Since both physical starts are at least \(e^L\) on the retained portion, every state before the two merger dates is at least \(e^L2^{-s-t}\). [PR222, fixed-root last-exit transfer including the moderate-source tape and uniform bounded-test telescope](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_INVERSE_SHELLS.md)

## The balanced deadline obstruction

At a single inverse edge of gap \(g\), the actual integers after the first product odd departure and on the dyadically inflated shorter arm satisfy
\[
 T(pX_{k+1})=2^{g-1}pX_k-(p-1)/2.
\]
To counted-fuse these two states of initial equal grade at date \(t\), their two words must have the same odd count \(q\) and have normalized intercept difference exactly \((p-1)/2\). For a word \(w\) of length \(t\) and positive grade \(q\), its normalized intercept satisfies
\[
 0<N(w)/3^q=\sum_{j=1}^q 2^{i_j}/3^j
 \le 2^{t-q}(1-(2/3)^q)\le 2^t/6.
\]
Here \(i_j\le t-q+j-1\) is the raw index of the \(j\)-th odd bit. The final bound is equality at \(q=1\), and the right-hand expression decreases thereafter, as is seen by subtracting consecutive terms. Grade zero cannot fuse a nonzero shift. In particular every such one-edge fusion for \(p>1\) requires \(2^t\ge 3(p-1)\), on every genuine positive lift. Clock-unbalanced meetings or a grade change are different events. At balanced factor heights this necessary deadline already reaches the number of available binary digits of one factor. Further, on any words with all prefix counts within \(E\) of one half their length, their normalized intercepts are \(O(3^{E}(2/\sqrt3)^t)\), by geometric summation. The corresponding necessary clock is \((\log p-O(E+1))/\log(2/\sqrt3)\).

The horizontal and vertical density estimates apply on opposite unbalanced parts of the grid. They do not supply transport through comparable factor depths, along every successive edge, or from an actual growing product to a bounded target. The forbidden strip itself applies even to products in the standard basin. The exact infinite-tail and empirical probabilistic arguments here are written mathematics, using the stated prior estimates.

The [Std Lean kernel](BalancedProductDeadline.lean) constructs a cleared trace for every genuine raw shortcut trajectory, proves its affine identity and the universal normalized intercept bound, and deduces the necessary counted-fusion and product deadlines. This kernel compiled locally with Lean 4.36.0. Its printed axiom lists are in the [run log](../../../reports/astra-open-horizon-20261129/explorer_c/balanced-product-deadline.log).
