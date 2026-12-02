# Finite-scale avoidance of three physical grades and a moving-barrier progression estimate

**Priority correction after checkpoint a64669f7.** PR225's complete-future odd-class local law already gives a stronger progression estimate than (1) for any small fixed power modulus. The weighted geometric-clock bound (2) and the resulting finite probability for the first actual slope equality are an independent three-particle statement. The square-moment proof can now use the prior odd-class theorem directly. See [the shorter derivation](SHARPENED_MINIMUM_TRANSFER.md).

Let \(T\) be the positive one-halving shortcut, \(m(n)=\min_{j\ge0}T^j(n)\), and suppose the ordinary bound \(\#\{n\le X:m(n)>B\}\le K X B^{-c}\) holds for all \(B,X\ge1\), enlarging \(K\) to cover the endpoint convention. This is the pinned Nashida input. For integer \(U\) large, odd \(q\), \(0\le r<q\), and \(1\le B\le U^{1/2}\), put
\[
 L=\lfloor(\log_2 U)/8\rfloor,\qquad
 x=(1+\log(2q)+L^{1/4})/L.
\]
There are absolute \(C,\epsilon_0>0\) such that, when \(x\le\epsilon_0\),
\[
 \frac1U\#\{U\le v<2U:m(qv+r)>B\}
 \le C K B^{-c}+C x\log(e/x)+C\sqrt{\log(2L)/L}.                 \tag{1}
\]
The source-qualified estimate is uniform at the stated **finite** heights and barriers. The onset is ineffective through the imported invariance principle. Neither a convergence rate for that principle nor a limiting density involving a moving mark is assumed.

## First slope contact at a polynomial rate

Use [the joint physical-grade and first-resonance limit](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md) for three common-base arms on one fresh binary Haar variable. Their effective grades are their initial ternary exponents plus their actual counts of odd departures. Each individual subsequent grade increment over \(j\) dates is binomial \((j,1/2)\), conditional on the current binary prefix. A new argument iterates the fixed-ratio limiting theorem over geometric clock intervals.

Specifically, let \(t\) denote an integer scale, and \(R\) the range (maximum minus minimum) of three currently strictly ordered grades. Write \(w_t(R)=(1+R/\sqrt t)^{32}\). Fix a sufficiently large integer \(a\), independently of all other parameters. Conditional on any prefix where the rebased input offsets have logarithm \(o(t)\) uniformly when \(R/\sqrt t\) is bounded, one has for all sufficiently large \(t\)
\[
 \mathbb E\left[w_{at}(R')\,1_{\{\text{no grade equality in the next }(a-1)t\text{ dates}\}}\mid\text{prefix}\right]
 \le a^{-1} w_t(R).                                                   \tag{2}
\]
Here \(R'\) is the grade range at the block end. The large-\(t\) onset is uniform over any family with this uniform offset property.

To prove it put \(z=R/\sqrt t\). The unconditional \(s\)th moment of \(1+R'/\sqrt{at}\) is at most \(C_s(1+z^s a^{-s/2})\) for every fixed \(s\), by the individual binomial sub-Gaussian estimate and the triangle inequality. For \(z>H a^{1/32}\), first choose an absolute \(H\) sufficiently large and then choose \(a\) large. At \(s=32\) this bound is at most \(a^{-1}(1+z)^{32}\), even without killing. For \(z\le H a^{1/32}\) the \(256\)th moment is bounded absolutely. The invariance principle, applied to the two ordered successive gaps at starting scale \(t\), bounds the limsup of the no-equality probability by \(C(Ha^{1/32}/\sqrt{a-1})^3\). Indeed the first grade equality is a collision with the middle, and three ordered independent standard Brownian motions started with both gaps at most \(h\) survive to time \(s\) with probability at most \(C(h/\sqrt{s})^3\) for \(h/\sqrt s\le1\), by monotonicity, scaling, and the three-particle Brownian chamber estimate. The factor two between the normalized grades and the Brownian coordinates is absorbed. Uniformity follows by compactness of the starting gaps for this **fixed** \(a,H\), by joint first-resonance convergence, also at zero limiting gap, and by the absence of an atom of the first collision at \(a-1>0\). The limsup can be enlarged by \(a^{-2}\) for all sufficiently large \(t\). Hölder with exponents \(8,8/7\) gives \(C_{H}(a^{-3/2+3/32}+a^{-2})^{7/8}<a^{-1}\) on making the fixed \(a\) large. This proves (2). [Three-Brownian-particle chamber estimate](https://arxiv.org/abs/math/9708207)

## Three ordinary comparison sources

Take the three arms of [PR225's progression argument](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_c/THREE_ARM_PROGRESSION_TRANSFER.md). Choose a sufficiently large fixed \(C_0\), and put
\[
 b=\lceil C_0(\log(2q)+L^{1/4})\rceil,\qquad
 k=\lceil C_1\sqrt{b\log(eL/b)}\rceil .
\]
Take \(C_1\) sufficiently large. Shrinking \(\epsilon_0\) ensures \(b<L/8\). Split the original cofactor \(v=3^k n+l\) and condition on \(l\). The middle start is \(q3^k n+ql+r\). The outer starts are \(qn+J_-\) and \(q3^{2k}n+J_+\), where the \(J\)'s are independent uniform integers in \([0,q)\) and \([0,q3^{2k})\), respectively. Conditional on \(l\), each outer source is uniform on a consecutive interval with endpoint ratio \(2+o(1)\), uniformly since \(3^k=U^{o(1)}\). Each thus has probability at most \(C K B^{-c}\) of a minimum above \(B\). Every lower endpoint is at least \(U^{1-o(1)}\), and all three paths stay above \(U^{1/2}\) for the next \(b+L\) dates. Full binary prefix tests on \(n\) through this clock differ from Haar by \(O(2^{b+L}3^k/U)=O(U^{-1/2})\), uniformly in \(l,J_-,J_+\). Work first with Haar \(n\) at these fixed auxiliary parameters.

At date \(b\) require every individual ordinary grade to be within \(k/4\) of \(b/2\). Failure is \(O((b/L)^2)\) by Hoeffding. The effective grades are then strictly ordered and have range \(\le 3k\). For each arm \(q3^e n+d\), \(0\le d\le q3^{2k}\), let \(D_s\) be the physical intercept relative to \(q3^{e+g_s}2^{-s}n\). For fixed \(0<h<1\), fair independent individual parities yield
\[
 \mathbb E D_s^h\le d^h \rho^s+C_h,\qquad \rho=(1+3^h)/2^{1+h}<1.
\]
This follows by expanding the affine recurrence and using subadditivity of the \(h\)th power. Choose \(C_0\) large at the outset; \(k=o(b)\) uniformly, since \(b\gg L^{1/4}\). Hence \(d^h\rho^b\le1\). A union bound shows every \(D_s\le L^C\) for all three arms and \(b\le s\le b+L\), outside \(O(L^{-10})\), for a fixed \(C\).

At every surviving block boundary rebase on the state with lowest effective grade. Its coefficient on the unread bits is odd, so it is Haar conditional on that prefix. An arm at grade distance \(g\) has integer offset \(D_{i,s}-3^g D_{\rm low,s}\) relative to three to that power times the low state. For compact \(R/\sqrt t\) and the retained intercept bound its log size is \(O(R+\log L)=o(t)\) uniformly, since every scale below is \(\ge k^2\ge L^{1/4}\). For larger \(R/\sqrt t\) the unconditional branch of (2) needs no offset bound.

Start (2) at scale \(t_0=k^2\) and actual date \(b\). The initial weight is \(\le4^{32}\). Use consecutive scales \(t_j=a^jt_0\), with \((a-1)t_j\) real steps in each block. Kill a history at a grade equality or an observed bad boundary intercept. On survivors the tower property iterates (2). The largest \(t_j\le L/2\) gives probability \(O(t_0/L)\) of avoiding contact throughout the completed blocks and keeping the boundary bounds. If \(t_0>L/(2a)\), the same conclusion follows from the trivial probability bound with a larger absolute constant. The omitted bad-intercept probability is \(O(L^{-10})\). A first grade equality in this procedure concerns the middle and an outer arm, because until then their integer order persists (all pair gaps move by at most one per date). At that prefix their actual states differ by an integer of magnitude \(\le2L^C\), except on the same unconditional bad-intercept event. The [counted translation-fusion bound](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md) on the fresh binary tail gives subsequent actual fusion within \(L/2\) more dates except with probability \(O(\sqrt{\log(2L)/L})\). This last conditioning uses the first resonant prefix and its current offsets only. No future good-intercept condition is imposed.

A certified fusion before \(b+L\) equates the two actual minimum-above-\(B\) marks, since all earlier states exceed \(B\). Average over \(l,J_-,J_+\), sum the two outer rare-mark probabilities, and use \(t_0/L\ll x\log(e/x)\) to prove (1). Every use of the invariance principle is at a fixed ratio and a fixed compact set; the polynomial loss comes from (2), not a silently assumed convergence rate.
