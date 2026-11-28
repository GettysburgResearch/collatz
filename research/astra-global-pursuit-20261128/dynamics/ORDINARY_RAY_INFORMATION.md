# Information and harmonic weights along an actual ordinary inverse ray

Fix any positive odd ternary unit \(a\) and its canonical inverse ray \(X_0=a,X_1,\ldots\) of law \(P_a\). Put \(A_j=3^j2^{-S_j}\), and let \([w_j]\) be the length-\(j\) cylinder actually followed. There is an absolute \(B<\infty\) such that almost surely,
\[
 h(X_j)=O_\omega((2+j)^B),\qquad
 -\log P_a([w_j])=S_j\log2-j\log3+O_{\omega,a}(\log(2+j)).           \tag{1}
\]
The pathwise information rate is therefore \(\log(4/3)\) nats per gap. The centered information, divided by \(\sqrt{2N}\log2\) after subtracting \(j\log(4/3)\), has the ordinary Brownian functional limit of the actual clock. There is also a density bound at the critical logarithmic scale. Almost surely, for every \(\epsilon>0\) some finite \(K_{\omega,\epsilon}\) satisfies
\[
 \limsup_{N\to\infty}N^{-1}
 \#\{2\le j\le N:\ h(X_j)>K_{\omega,\epsilon}\sqrt j(\log(2+j))^3\}
                                      <\epsilon.                       \tag{2}
\]
In particular the indices with \(h(X_j)>j^{1/2+\epsilon}\) have asymptotic density zero. The constants in the statements can depend on the starting root where indicated. [Weaver 12, Corollary 12](https://rstation.ai/problems/collatz/papers/12) bounds the entropy of one outgoing transition at each ordinary unit. [Weaver 127](https://rstation.ai/problems/collatz/papers/127) studies stationary inverse entropies. Here (1) concerns the cylinder probability in the actual path law from one specified ordinary integer. It can coexist with empirical iid geometric finite-word frequencies along almost every such ray.

Write \(R_j=\tfrac13\sum_{i=1}^j A_i\), \(R_\infty=\lim R_j\), and \(R^{(j)}=(R_\infty-R_j)/A_j\). Use the [ordinary stationary suffix theorem](ORDINARY_STATIONARY_RAYS.md). For fixed \(\log_2 3<b<2\), its pathwise bound gives
\[
 S_{j+k}-S_j\ \ge\ b k-C\log(j+k+2)
\]
for all \(k\ge1\) and all sufficiently large \(j\), with an absolute \(C\) after fixing \(b\). Thus \(R^{(j)}=O_\omega(j^{C_1})\) for an absolute \(C_1\). The same bound gives, after choosing a sufficiently large absolute \(C_2\),
\[
    0\le R^{(j)}-R_{d_j}^{(j)}\le j^{-2},\qquad
             d_j=\lceil C_2\log(2+j)\rceil,                            \tag{3}
\]
eventually, where the truncation retains the first \(d_j\) suffix terms. Indeed sum the geometric tail of \((j+k+2)^{C'}(3\,2^{-b})^k\), splitting \(k\le j\) and \(k>j\) if needed. Also \(-\log A_j/j\to D=\log(4/3)>0\).

Let \(\nu_a\) be the law of \(R_\infty\). It is absolutely continuous with respect to Hausdorff measure of gauge \(g(r)=r\sqrt{\log(1/r)}(\log\log(1/r))^3\) by the [ordinary real-fibre estimate](ORDINARY_REAL_FIBRE_DIMENSION.md). It admits countably many full-cover pieces \(E'\) on each of which \(\nu_a(E'\cap I)\le K g(|I|)\) for all sufficiently small intervals \(I\). To see this, the set where \(\limsup_{r\downarrow0}\nu_a(B(x,r))/g(r)=\infty\) has zero gauge Hausdorff measure by the disjoint Vitali ball selection and small-scale doubling of \(g\). For each fixed arbitrarily large ratio \(K\), disjoint balls in a fine cover cost \(O(\nu_a(\mathbb R)/K)\) after fivefold enlargement. Absolute continuity makes the exceptional set \(\nu_a\)-null. On the complement localize the finite upper density, constants and onset, centering at a point of \(E'\cap I\).

Cover a full set of rays by countably many measurable pieces \(E\) on each of which \(R_\infty\in E'\), the polynomial bound \(R^{(j)}\le K j^{C_1}\), (3), and \(Dj/2\le-\log A_j\le2Dj\) all hold uniformly after a fixed date. For almost every ray belonging to each fixed \(E\), \(P_a(E\mid[w_j])\to1\) by martingale convergence. On such a ray the \(R_\infty\) values from its current cylinder restricted to \(E\) lie in an interval of length \(A_j K j^{C_1}\). Using \(P_a([w_j])=A_j h(X_j)/h(a)\) and the localized gauge gives
\[
      \tfrac12 A_j h(X_j)/h(a)
         \le \nu_a(E'\cap I)\ll_E A_j j^{C_1+1/2}(\log(2+j))^3 .
\]
This is the polynomial upper in (1). The harmonic unit floor bounds \(h(X_j)\) away from zero. Taking logarithms gives the second assertion, and the [inverse clock functional limit](INVERSE_CLOCK_INVARIANCE_PRINCIPLE.md) absorbs the uniform \(O_\omega(\log N)\) error.

For the refinement let \(p_j(M)=P_a(R^{(j)}>M\mid[w_j])\). At each positive continuity point \(M\) of the stationary real geometric law \(\mu\), almost surely
\[
                   N^{-1}\sum_{j<N}p_j(M)\ \longrightarrow\
                                      \mu((M,\infty)).                 \tag{4}
\]
Here is a verification retaining the true future. For either fixed threshold \(v\), compare the indicator \(1_{\{R^{(j)}_{d_j}>v\}}\) with its conditional probability given \([w_j]\). In a dyadic block \(2^t\le j<2^{t+1}\), split starting dates into \(O(t+1)\) arithmetic classes of spacing at least \(\max d_j\) there. Within each class the differences are bounded martingale differences on successive disjoint intervals. The maximal exponential inequality and a union bound show their cumulative differences up to every endpoint of the block are \(o(2^t)\) almost surely, by summing \(O((t+1)e^{-c_\delta 2^t/(t+1)})\) for each fixed rational \(\delta>0\). Dyadic summation gives zero Cesàro difference. Along the ray, (3) and the already proved empirical real suffix law identify the limiting observed frequency at every such continuity point \(v\). Finally on the fixed piece \(E\), the conditional probability that (3) fails at date \(j\) is at most \(1-P_a(E\mid[w_j])\to0\). Squeeze the original conditional tail at \(M\) between the truncated tails at \(M\) and \(M-\delta\), with this vanishing error. Let \(\delta\downarrow0\) through continuity points. A common full set suffices for any chosen countable family of thresholds.

Now choose a large fixed \(M\) with \(\mu((M,\infty))<\epsilon/8\). By (4), the dates where \(p_j(M)>1/2\) have upper density at most \(2\mu((M,\infty))\). Off those dates the conditional probability of \(E\cap\{R^{(j)}\le M\}\) in the current cylinder is at least \(1/3\) eventually. Its real image lies in the interval from \(R_j\) to \(R_j+A_jM\), and in the same \(E'\). The localized gauge argument now bounds \(h(X_j)\ll_{a,E,M}\sqrt j(\log(2+j))^3\) there. This proves (2).

On a putative forward escaping odd spine \(a_j\), \(h(a_j)/P(a_j)\to H_C>0\) by the [ordinary grade profile](GRADE_ENTRANCE_PROFILE.md), with \(P(a_j)\ge a_j\). For every \(0<\delta<1\), at most \(N^{1-\delta}\) of the distinct first \(N\) sites can satisfy \(a_j\le j^{1-\delta}\). Thus \(h(a_j)\gg_C j^{1-\delta}\) on a set of density one. This separates the harmonic-weight behavior of a continuing escape spine from that on a typical ray going outwards from any fixed ordinary target. Neither path law samples the other orientation at a fixed start.
