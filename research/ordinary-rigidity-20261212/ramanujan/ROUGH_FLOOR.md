# First arrivals with a large rough part

**Proposed written theorem, conditional on the cited results.** In [FLOOR](../arrival/FLOOR.md) keep (1)–(3), including all the uniformities in the clocks, target, prefix and starting residue. Replace the smoothness hypothesis by
\[
          a_{S'}\ \le\ \left(\frac{Y}{2^e a}\right)^{1-\kappa},
                 \qquad 0<\kappa<1 \text{ fixed}.                    \tag{1}
\]
Here \(e=0\) without a prefix, \(S\) is the given fixed set containing 2 and 3, and \(a_{S'}\) is the full factor outside \(S\), with multiplicities. Constants and onset may depend on \(\kappa\). In particular every odd modulus below \(Y^{1/2-\delta}\) is allowed without a prefix, for each fixed \(0<\delta<1/2\). The argument gives no effective onset.

We replace only the cell input and the size of the simultaneous family in FLOOR. We use the two-dimensional arithmetic estimate of [PR225, Large smooth progression restarts](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LARGE_SMOOTH_PROGRESSION_RESTARTS.md), the same physical grade induction on a translated cell, and [PR225, Positive supply, (3)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/ALL_ARM_POSITIVE_COMPONENT_SUPPLY.md). In particular the proof does not require the total variation comparison in PAIR.

## 1. A translated cell estimate

Write \(\nu=\log 2-\tfrac12\log 3\). Use \(T,Q\) of FLOOR. Fix positive \(\lambda,C_0,\gamma\) with \(\gamma<1\). Let \(t\le C_0 n\), and set
\[
 k=\lfloor t/2-R_0\sqrt n\rfloor,\quad W=2^t/3^k,\quad V=W/a,
 \quad L=\log V .
\]
Assume \(L\ge\lambda n\), \(k\ge0\), \(a\ge1\) odd and \(a_{S'}\le V^{1-\gamma}\). Take one residue modulo \(a\) in any cell \(Wb\le x<W(b+1)\) of positive integers, with \(b\ge1\) arbitrary. Sample uniformly on that row. There are fixed \(R_0,K\), depending on the fixed parameters only, such that, uniformly as \(n\to\infty\), with probability at least \(1/2\),
\[
 Q_t(x)=k+u,\qquad T^t x=3^u b+c,\qquad
          0\le u\le K\sqrt n,\qquad 0\le c\le \exp(K\sqrt n).          \tag{2}
\]
The choice of \(R_0\) is made before imposing the hypotheses on any individual cell.

Here are details to check the uniformity in the translation. Write \(x=av+r\), with \(v\) in an arbitrary interval of real length \(V\). Then \(L\asymp n,\ t\asymp n,\ a\le V^{O(1)}\). At a proposed cut \(s\ge L/5\) with \(t-s>\sqrt n\), consider
\[
 |g-s/2|\le B\sqrt n,\quad h=\lfloor c_1\min(L,t-s)\rfloor,\quad
 P=2^h,\quad A=a3^g/2^s,\quad z=\lfloor3^g x/2^s\rfloor .
\]
Choose \(c_1>0\) small depending on \(\gamma\) only and \(R_0>B+1\). The law of \(z\bmod P\) has total variation \(O(e^{-c_2\sqrt n})\) from uniform for some \(c_2>0\), simultaneously as a bound for every specified \(s,g\).

Indeed take \(\zeta=\gamma/1000,\ c_1\log 2<\min(\zeta,\nu/2)\). If \(A\ge V^{-1/10}\), the arithmetic estimate (5) of Large smooth progression restarts gives
\[
       \|m A/P\|\ge V^{-1+\gamma/2}\qquad(1\le m\le V^{4\zeta}).
\]
Its proof uses \(s\ge L/5,\ s,g=O(L),\ h\log 2\le\zeta L\), oddness and the bounds on \(a\). It has no dependence on \(b\), or on any upper limit for the starting integer. Erdős–Turán with cutoff \(\lfloor V^{3\zeta}\rfloor\) on \((Av+3^g r/2^s)/P\) gives error
\(O(P(V^{-3\zeta}+L V^{-\gamma/2}))\) for any union of the \(P\) bins, since the geometric sums are bounded independently of their starting phase. If \(A<V^{-1/10}\), the image has length
\[
       AV=W3^g/2^s\ \ge\
              \exp(\nu(t-s)+(R_0-B)\log 3\sqrt n).
\]
Deleting two partial periods costs \(O(P/(AV))\) in real measure. Counting integer parameters on the \(O(AV+1)\) unit bins costs \(O(A+1/V)\) after normalization. These estimates give the asserted comparison in both regimes.

Start with \(s_0=\lfloor L/4\rfloor\). The odd spacing gives the fair binary law up to \(O(2^{s_0}/V)\) in total variation through \(s_0\). In particular one can bound the maximal grade deviation by \(O(\sqrt n)\) with failure below \(1/16\). The affine remainder
\[
             E_s=T^s x-3^{Q_s(x)}2^{-s}x
\]
is nonnegative and has fair mean \(s/4\), so \(E_{s_0}\le n^{12}\) except on a set of vanishing probability. Iterate the deterministic cuts \(s\mapsto s+h\) while \(t-s>\sqrt n\). The following two tests at each cut are made for all candidates before looking at the physical path.

* Split the centered band of radius \(B\sqrt n\) into \(J_i\ll1+B\sqrt{n/h}\) groups of \(\lceil\sqrt h\rceil\) consecutive grades on block \(i\), using the bottom grade \(g\) of each group. With incoming remainder at most \(n^{12}\), the physical state for grade \(g+d\) is \(3^dz+w\) with \(0\le w\le 3^d+n^{12}\). Since \(h\gg\sqrt n\), this is inside the family with parameter 3 in [PR225, Sub-Gaussian grade scan (1)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/SUBGAUSSIAN_GRADE_SCAN.md). Thus outside a set of probability \(O(\exp(-c D_i^2))+O(e^{-c_2\sqrt n})\) per group, all centered increments at every date of this block have size \(O(D_i\sqrt h)\). Use \(D_i=C_1\sqrt{1+\log(2+J_i)+\log(i+2)}\) with \(C_1\) large to pay less than \(1/8\) total failure.
* For each exact proposed grade \(g\), test all \(z+w\) with \(0\le w\le n^{12}+1\). At \(h\) steps require the residual relative to \(z\), namely \(T^h(z+w)-3^{Q_h(z+w)}2^{-h}z\), to be at most \(n^{12}\). This bounds the actual new remainder because \(z\le3^g x/2^s\). This too is a \(P\)-residue test. Under fair bits its failure is \(O(n^{-5})\). In fact the [PR222 packing estimate, as specialized in PR225](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_c/DIFFUSIVE_TOWERS_AND_ALL_INTERCEPTS.md#packing-with-an-initial-grade-range) bounds the expected sum of \(1+\sqrt{\text{residual}}\) over distinct labels by \(O(\rho^h n^{18}+h+1)\) with fixed \(\rho<1\). Apply Markov at \(n^6\). The comparison error and this failure sum to \(o(1)\) over grades and cuts.

There are boundedly many blocks before the remaining time falls below \(L\), followed by geometrically decreasing lengths. Consequently \(\sum_i D_i\sqrt{h_i}\ll(1+\sqrt{\log(2+B)})\sqrt n\), with constants independent of \(R_0,B\). Choose \(B\) large enough to cover the initial bound, this sum including its constant, and \(\sqrt n\) final deterministic ticks. Then choose \(R_0>B+1\). Induction gives \(|Q_t-t/2|\le B\sqrt n\) and \(E_t\le(3/2)^{\lceil\sqrt n\rceil}(n^{12}+1)\) on the simultaneous good set. Since \(3^k x/2^t\in[b,b+1)\), this proves (2) with fixed \(K\).

## 2. From the cell to a prescribed first arrival

First take \(e=0\) in (1). Set \(\theta=\epsilon\kappa/4,\ t=\lfloor(1-\theta)s\rfloor\) at the clocks of FLOOR. Use \(k,W,V\) of §1 and put \(R=Y/W\). For any fixed \(R_0\),
\[
 W=Y^{1-\theta+o(1)},\qquad R=Y^{\theta+o(1)},\qquad
 V\ge(Y/a)^{1-\kappa/3}.
\]
In particular \(L\gg_{\epsilon,\kappa} n\) and (1) gives \(a_{S'}\le V^{1-\kappa/2}\). Thus the constants of §1 can be fixed in advance and every eligible cell supplies \(\gg W/a\) starts as in (2).

Use [FLOOR §3](../arrival/FLOOR.md#3-counting-cells-where-every-listed-continuation-works), taking \(H=\lfloor c_0 n\rfloor\) with \(c_0>0\) small enough in terms of \(\theta\) and the small-modulus exponent \(\xi\) there. All arms in (2), including \(u=c=0\), lie in the rectangle of grades up to \(A\sqrt H\) and offsets up to \(\exp(A\sqrt H)\) for some fixed, possibly large \(A\). By Positive supply (3) the probability for Haar binary \(b\) of simultaneous agreement of states and effective grades by \(H\) is at least \(p>0\) for all large \(H\). To see the parameter match, take its auxiliary octave size \(2^{mH}\) and deadline fraction \(1/m\) for a fixed sufficiently large integer \(m\), increasing its fixed rectangle parameter if necessary. Chebyshev for \(Q_H(b)\) gives at least \(p/2\) of all residues with agreement and \(|Q_H(b)-H/2|\le C_p\sqrt H\).

The rest of FLOOR §3 applies with this fixed fraction, \(k=t/2+O(\sqrt n)\), and \(\log R\sim\theta\log Y\). In particular \(s-t-H\) and \(n-k-Q_H(b)\) are positive linear clocks in the central range, and the small-modulus comparison supplies \(\gg R/(2^H\sqrt n)\) cells on each good binary residue. Multiplication proves the floor. Finally [FLOOR §4](../arrival/FLOOR.md#4-initial-words-and-ternary-lifts) pulls back a prescribed prefix. Its new scale and modulus satisfy \(Y''/(3^h a)=Y/(2^e a)\), and \(3^h a\) has exactly the same part outside \(S\). This preserves (1).
