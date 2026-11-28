# The ordinary source series at one terminal residue

Use the companion [adaptive sign barrier](../wild/ADAPTIVE_SIGN_BARRIER.md). A binary Haar input chooses a fair shortcut word. Its affine action through date \(t\) is \(F_t(v)=A_t(v+K_t)\), where \(A_t=3^{Q_t}2^{-t}\) and \(K_t\) increases. At a real barrier \(H>0\) use \(\tau=\inf\{t:K_t\ge H\}\), \(R=F_\tau(-H)\), and the least positive terminal residue \(J\bmod 3^{Q_\tau}\). The stop is finite almost surely and \(0\le R<1/2\). A positive integer belongs to \(B_1\) when its true trajectory reaches 1.

**The unshifted transform.** For every fixed real \(\lambda>0\), put \(h_0=\max(2,4/\lambda)\). Use the barrier \(H=h\) separately inside the following integral. Then
\[
 \lim_{X\to\infty}\frac1{\log X}\int_{h_0}^{X}
  \lambda\,\mathbb E\!\left[
        2^\tau (hA_\tau/2)^{\lambda h}\mathbf1_{\{J=2\}}\right]dh
   =\frac1{\log(4/3)}\sum_{v\in B_1} e^{-\lambda v}.             \tag{1}
\]
Apart from the barrier test, the integrand uses just the terminal clock, odd count and residue. There is no real-coordinate denominator to estimate. At any fixed positive endpoint \(y\), replace \(2\) in \(hA_\tau/2\) and in the event \(J=2\) by \(y\). If \(y\) lies on a positive cycle \(C\) and its incoming cycle edge is odd, the answer is \(\sum_{v\ {\rm reaching}\ C}e^{-\lambda v}/\log r_C\), where \(r_C=2^{\ell_C}/3^{p_C}>1\) uses its length and odd count. At every other \(y\) the limit is zero.

In particular the \(\lambda\downarrow0\) residue of (1) gives the ordinary density of the basin of one divided by \(\log(4/3)\), using its source-qualified existence. The identity for each positive \(\lambda\) itself needs no outside density theorem. The companion [stationary Mellin residue](../wild/CYCLE_MELLIN_RESIDUE.md) uses a fixed-root stationary inverse law and a singular real test. Here the clock is the adaptive forward stop, the terminal weight has no real shift, and its logarithmic barrier average recovers the ordinary series at every interior point \(e^{-\lambda}\).

## Ordinary proof of the transform

Every stopped leaf of length \(t\) has probability \(2^{-t}\). There is exactly one ordinary source \(v\) in \((-h,2^t-h]\) whose native word is that leaf. Its endpoint is \(J\), since \(F_t(-h)\in[0,1/2)\) and the output progression has stride \(3^{Q_t}\). Ordinary nonpositive inputs stay nonpositive, so \(v>0\). Conversely, a positive source with native endpoint \(y\) at the stop gives \(J=y\) whenever \(3^{Q_t}>y\). This last condition always holds for \(y=2\), because the crossing step is odd.

Fix \(v\in B_1\). Only genuine \(1\to2\) steps from this source can contribute in (1). At any such date set \(L=2/A_t\). The necessary and sufficient barrier window, including at the first such step, is
\[
                         3L/4-v<h\le L-v .                        \tag{2}
\]
Indeed \(K_t=L-v\), while \(K_{t-1}=1/A_{t-1}-v=3L/4-v\). The successive values of \(L\) form a geometric progression of ratio \(4/3\). The probability of each leaf cancels \(2^\tau\) exactly. For each complete late window its contribution to the unnormalized integral is
\[
                  \int_{3L/4-v}^{L-v}\lambda(h/L)^{\lambda h}\,dh
                  \longrightarrow e^{-\lambda v}.
\]
Substitute \(u=L-h\). On each fixed \(u\) the integrand tends to \(\lambda e^{-\lambda u}\), and the limiting integration runs from \(v\) to infinity. For late windows \(h\ge L/2\), so \(\lambda e^{-\lambda u/2}\) is an integrable majorant. The number of complete windows below \(X\) is \(\log X/\log(4/3)+O_v(1)\).

For any fixed endpoint \(y\) reached on an odd step, its unique odd predecessor is \(z=(2y-1)/3\). Replacing \(L\) by \(y/A_t\) changes \(3/4\) in (2) to \(c_y=1-1/(2y)\). If the marked edge is on a cycle its successive \(L\)'s have ratio \(r_C\), and \(3^{Q_t}>y\) eventually. Otherwise each positive source uses that edge at most once. This gives the claimed individual limits, including zero for an absent odd predecessor.

To sum the individual limits, all candidate windows have \(L\ge v\) since the affine offset is nonnegative. For \(L\le2v/c_y\), the number of such windows per source is bounded in terms of the fixed endpoint, by the geometric progression or the one-visit alternative. On \(h\ge h_0\) their integrand is at most \(\lambda(1+v/h_0)^{-\lambda h_0}\), since \(h\log(1+v/h)\) increases in \(h\). Their combined length is \(O_y(v)\). These contributions admit a summable bound \(O_{y,\lambda}((1+v)^{-3})\). On all other windows \(h\ge c_yL/2\), so the integral per window is at most \(2e^{-\lambda c_y v/2}/c_y\). At most \(O_y(1+\log X)\) of these windows can intersect \([h_0,X]\), uniformly in \(v\). Division by \(\log X\) now supplies a summable majorant for every source. This proves (1) and the other endpoint statements.

## The unaveraged shifted moment and the conformal deficit

For \(s>1\), the Hurwitz zeta function \(\zeta(s,u)=\sum_{l\ge0}(l+u)^{-s}\) also records every positive alias of every stopped residue. There is an exact identity
\[
 W_s(H):=\mathbb E\!\left[2^{(1-s)\tau}
       \zeta\!\left(s,{J-R\over3^{Q_\tau}}\right)\right]
     =\sum_{\substack{v\ge1\\\text{the true word of }v\text{ crosses }H}}
           (H+v)^{-s}.                                          \tag{3}
\]
On a leaf its positive sources are \(v+l2^t\), \(l\ge0\), and
\((J-R)/3^{Q_t}=(v+H)/2^t\). Sources on infinite branches contribute nothing to the expectation.

Finite-cycle sources cross every barrier. On an escaping positive orbit put \(\xi(v)=v+\lim K_t(v)\); the [uniform simple-path estimate](FINITE_CREST_CLASSES.md) gives \(v<\xi(v)\le C v\). Such a source never crosses \(H\) exactly when \(H\ge \xi(v)-v\), since there are infinitely many strictly increasing odd contributions. Thus for \(s>2\), integrating the positive deficit gives
\[
 \int_0^\infty [\zeta(s,H+1)-W_s(H)]\,dH
       ={1\over s-1}\sum_{v\ {\rm escaping}}\xi(v)^{1-s}.        \tag{4}
\]
The right hand side is the total ordinary conformal mass at exponent \(s-1\) from [PR221, pin f8602319](https://github.com/GettysburgResearch/collatz/blob/f8602319553c29b7ed11d180369f7ef381fb0c5e/research/astra-nine-hour-resolution-20261128/arithmetic/ORDINARY_CONFORMAL_PRESSURE.md).

Suppose \(H\to\infty\), \(s=s(H)\to\infty\), and \(M=H/s\to\infty\). Under the normalized weights \((H+v)^{-s}/\zeta(s,H+1)\), the source \(v/M\) tends in law to a rate-one exponential. More precisely the discrete distribution differs by \(o(1)\) in total variation from the weights proportional to \(e^{-v/M}\). On \(v\le KM\) the logarithm differs from \(-v/M\) by \(O(K^2/s)\) after removing \(H^{-s}\). The tail at \(KM\) is bounded by the decreasing integral, then \(K\) can tend to infinity. Hence any source set of ordinary natural density \(d\) gets asymptotic mass \(d\), by partial summation.

At \(v\le KM\), all true prefixes up to first entrance into a cycle, as well as all prefixes of an escape, have \(K_t(v)\le C'v<H\) eventually, by the simple-path product estimate. Consequently (3), divided by \(\zeta(s,H+1)\), tends to the ordinary density of all cyclic sources, using the existence of that density. Restricting to the fundamental term with \(J=2\) gives the density of \(B_1\):
\[
 \frac{\mathbb E[2^{(1-s)\tau}(3^{Q_\tau}/(2-R))^s
                        \mathbf1_{\{J=2\}}]}{\zeta(s,H+1)}
              \longrightarrow d_1.                              \tag{5}
\]
On the standard cycle every crossing occurs on \(1\to2\), and no other component can hit 2. Formula (1) removes \(R\) by averaging across complete laps. Neither formula supplies the lower bound \(d_1=1\). Both describe precisely which stochastic estimates would need to distinguish the actual positive inputs.
