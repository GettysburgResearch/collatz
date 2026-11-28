# A joint lower bound for ordinary landings transfers a moving Fourier profile

Let \(f:\mathbb N\to\{0,1\}\) be an invariant coloring of the positive shortcut map. At dyadic \(Y\), use the log-mantissa profile \(a_Y(t)=f(\lfloor Y2^t\rfloor)\) on \(-1\le t<0\), extended periodically. Norms are in \(L^2(\mathbb R/\mathbb Z)\). Set \(\theta=\log_2 3\), and let \(E_Y(J)=\sum_{|\nu|>J}|\widehat a_Y(\nu)|^2\).

There are absolute constants in the following comparison. Take dyadic \(M,X\) with \(M\to\infty,\ X/M\to\infty\). There is one integer interval \(D\) of length comparable with \(\sqrt{\log(X/M)}\), centered at \(\log(X/M)/\log(4/3)+O(1)\), for which every trigonometric polynomial \(g\) of degree at most \(T\) satisfies
\[
 \frac1{|D|}\sum_{k\in D}
   \|a_M(\cdot)-g(\cdot-(k+1)\theta)\|_2^2
 \ \ll\ \|a_X-g\|_2^2+(T/M)^2\|g\|_2^2
                    +(1+\log M)^{-1/2}.                              \tag{1}
\]
The selected landing label and depth are independent under the constructed finite submeasure, even though they are dependent on the original positive trajectories.

## A product submeasure of first hits

Use the proof of Weaver's first-landing lower bound, including its written retained joint floor. For each odd ternary unit \(y\in(M/2,M]\), choose the one odd predecessor \(r=(2^ey-1)/3\) constructed there, in the prescribed unit cylinder and in \((cM,CM)\). The constants are absolute and this \(e\) is bounded. At \(r\), take \(k\) inverse odd steps of total \(s\), where
\[
       \log_2(X/r)-1<s-k\theta\le\log_2(X/r).
\]
All \(k\) in one interval \(D\) as above satisfy \(|s-2k|\le2\sqrt k\) for every selected \(r\), since changing \(r/M\) shifts the center by a bounded constant. The geometric sum probability at such a central total is \(\gg1/\sqrt k\), uniformly by Stirling's bounds. The retained joint floor (39) gives at least \(c X/(M|D|)\) distinct positive odd sources \(n\in(X/4,X]\) for each \((y,k)\). Every earlier odd state exceeds \(M\), and the first hit on \(y\) has odd depth \(k+1\). The real forward intercept at \(r\) is at most the absolute \(B_0\) of (39). The subsequent step to \(y\) makes the total intercept at most \((1+3B_0)2^{-e}=O(1)\). [Weaver 12/v1, Lemma 13 and proof of Theorem 14, (39)–(41)](https://rstation.ai/problems/collatz/papers/12/v1).

In each cell assign its sources equal weights with total \(c'/(M|D|)\). The individual weights are at most \(1/X\) on decreasing the absolute \(c'>0\). Source sets for different cells are disjoint by the uniqueness of the first-hit label and depth. The source marginal is therefore dominated by the ordinary \(1/X\) counting measure. The target marginal on the indicated integer unit labels and depths has exactly constant product weights. On every selected pair, with some integer \(s'\),
\[
   f(n)=f(y),\qquad
   \log_2 n=\log_2 y-(k+1)\theta+s'+O(1/M).                          \tag{2}
\]
The last error follows from \(n=2^{s'}3^{-(k+1)}(y-B)\), \(0\le B=O(1)\).

For completeness, on a log grid \(t_z=\log_2(z/M)\), \(M/2<z\le M\), every fixed \(C_0\) gives
\[
  \frac1M\sum_z\max_{|h|\le C_0/M}|g(t_z+h)-g(t_z)|^2
                      \ll_{C_0} M^{-2}\|g'\|_2^2 .
\]
Apply Cauchy–Schwarz to the derivative integral on each short interval; the intervals have bounded overlap. The estimate allows a common rotation of the entire grid and remains valid for its subset of odd unit labels. By Bernstein's inequality \(\|g'\|_2\le2\pi T\|g\|_2\). Thus removing the last error in (2) costs \(O((T/M)^2\|g\|_2^2)\) in the product average. On the source side, the full upper-octave grid counting norm is bounded by the corresponding integral plus the derivative error on its mesh. Lower-octave integer \(n\) uses the upper-octave point \(2n\), which has the same color and log mantissa. This bounds the source error by the first two terms of (1).

Finally, the full target profile differs from the one sampled on nearest odd unit labels of its octave at only \(O(M/\sqrt{\log M})\) integer sites, apart from bounded endpoint effects. The distance to such a label is bounded. Each fixed neighboring pair counted-fuses outside a set of that size on the octave by the scalar theorem, taking a small fixed fraction of the available raw binary precision. Apply the log-grid derivative estimate once more for the smooth test, then integrate on the unit cells. This proves (1). [Scalar input and the quantitative multi-site version](../dynamics/GROWING_BLOCKS.md).

## A moving color spectrum must have an upper tail at much higher frequencies

If \(X_i\to\infty,\ J_i\to\infty,\ K_i\ge1,\ K_iJ_i=o(X_i)\), and \(\log K_i=o(\log J_i)\), then for a common absolute constant
\[
                       \limsup_i E_{X_i}(J_i)
                              \le C\limsup_i E_{X_i}(K_iJ_i).          \tag{3}
\]
Indeed take \(g=P_{\le T}a_X\) with \(T=\lfloor KJ\rfloor\). Choose dyadic \(M\) such that \(M/T\to\infty,\ M=o(X)\) and \(\log(M/J)=o(\log M)\). This is possible by increasing the ratio \(M/T\) sufficiently slowly. Choose integers \(H\) with \(H J/M\to\infty\) and \(\log H=o(\log M)\). Compare \(a_M\) to its average over torus translations in \([-H/M,H/M]\). Jensen bounds the squared \(L^2\) change by the average of the squared translation changes. At a fixed source each offset of absolute size \(j\le C H\) has translation weight \(O(1/H)\), and the seam costs \(O(H/M)\). At a fixed offset the scalar nonfusion probability up to \(t=\lfloor(\log_2 M)/3\rfloor\) is \(O(\sqrt{(1+\log(2+j))/\log M})\), including ordinary rounding \(O(2^t/M)\). Thus the squared change is \(o(1)\). This uses the stronger individual-offset estimate; all offsets need only be averaged. [Weaver 124/v1, Lemma 2, equation (5)](https://rstation.ai/problems/collatz/papers/124/v1) · [PR 221, block-variance proof, equation (4)](https://github.com/GettysburgResearch/collatz/blob/0df68e7ceedacf7d8e12c741e87a80da83a6a455/research/astra-nine-hour-resolution-20261128/analysis/BLOCK_VARIANCE_FLUX.md). The Fourier multiplier of the interval average has absolute value \(O(M/(H J))\) above \(J\). Hence \(E_M(J)=o(1)\). Project (1) onto \(|\nu|>J\); torus rotation preserves the Fourier tail of \(g\). The triangle inequality, followed by adding its omitted tail, gives (3).

For example, suppose that along a subsequence \(J_i=o(X_i)\) is an unbounded scale with \(\lim_{K\to\infty}\limsup_i E_{X_i}(KJ_i)=0\). Then \(E_{X_i}(\varepsilon J_i)\to0\) for every fixed \(\varepsilon>0\), by applying (3) with cutoff \(\varepsilon J_i\) and arbitrary fixed ratio \(K/\varepsilon\). This excludes a nonconstant fixed shape with its frequency scale tending to infinity, including a binary shape with infinitely many harmonics. It permits energy distributed across many separated scales.

## The finite-edge calibration

The same asymptotic comparisons hold for the actual observable \(f_5(n)={\bf1}_{\{\text{the orbit of }n\text{ visits }5\}}\). Its one exceptional shortcut edge leaves 5. Every selected first-landing path stays above \(M>5\) until hitting its indicated high target. The local fusion used at scale \(M\) can be confined to \(t\le(\log_2 M)/3\) raw steps, when every such native value is at least \(M^{2/3}/3\). Exact dyadic doubling still preserves \(f_5\). Both outcomes have positive lower density, from the predecessor cones of the units 5 and 85 respectively. The latter goes directly to 1 and misses 5, and the orbit from 5 misses 85, so these cones are disjoint. The positive ordinary unit-cone floor applies to both. [Weaver 12/v1](https://rstation.ai/problems/collatz/papers/12/v1).

Thus large-scale transfer alone admits a nonconstant observable in the ordinary standard component. Resolving the exact-invariance case requires control of the low-root contribution, or of a condition distinguishing a full component from this single-root cone. Earlier current and variance balances isolate that low-edge issue. [PR 221, block variance flux](https://github.com/GettysburgResearch/collatz/blob/0df68e7ceedacf7d8e12c741e87a80da83a6a455/research/astra-nine-hour-resolution-20261128/analysis/BLOCK_VARIANCE_FLUX.md) · [PR 221, recurrent component current](https://github.com/GettysburgResearch/collatz/blob/0df68e7ceedacf7d8e12c741e87a80da83a6a455/research/astra-nine-hour-resolution-20261128/analysis/RECURRENT_COMPONENT_CURRENT.md).
