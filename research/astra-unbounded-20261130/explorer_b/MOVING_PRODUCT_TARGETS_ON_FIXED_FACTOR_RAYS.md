# Moving-target counts can concentrate on a vanishing set of complete factor paths

At each of three fixed nonperiodic positive odd ternary units \(a_i\), independently sample a natural inverse ray with law \(Q_{a_i}\). Write \(n=x_1x_2x_3\) for a literal product of one vertex from each sampled ray, \(P<x_i<2P\), \(L=\log P\). Let \(Z_{P,y}\) be the weighted count of such triples satisfying the first-entry and both clock and endpoint tests (2) of the [ordinary triple theorem](THREE_FACTOR_UNIFORM_MOVING_TARGETS.md), with weight \(\prod_i1/(x_i d(x_i))\). Either including its smooth factor cutoffs or omitting them gives the lower bounds below. The tests concern only the physical product, independently of the destinations \(a_i\).

For every fixed initial product cylinder \(\mathcal C\) of the factor rays there is an absolute \(c>0\) such that
\[
      \mathbb E[1_{\mathcal C}\, y Z_{P,y}]
                 \ \ge c\,\Pr(\mathcal C)\qquad (y\le P^\xi,\ (y,3)=1) . \tag{1}
\]
The onset can depend on the cylinder. Indeed if its terminal vertices are \(u_i\), the probability of selecting each deeper \(x_i\to u_i\), together with the cylinder, is exactly \(\prod_i d(x_i)/d(a_i)\). The finitely many earlier vertices drop out at large \(P\). The weights cancel these numerator probabilities, and \(x_i\in[P,2P]\) makes \(1/n\ge(2P)^{-3}\). The bound (1) is therefore precisely the ordinary lower count with its cylinder-linear root-density factor. Every individual \(Z_{P,y}\) is integrable by this same finite sum.

On the other hand, for a predetermined sequence of permissible \(P\to\infty,\ y=y(P)\) with
\[
                       y/\sqrt{L\log\log L}\longrightarrow\infty,
\]
one has
\[
                          \Pr(Z_{P,y}>0)\longrightarrow0.                \tag{2}
\]
Consequently \(yZ_{P,y}\) is **not uniformly integrable** in this regime, already on the unrestricted three-ray space and also after conditioning on any fixed positive cylinder. This explains why (1) alone cannot carry the rare target to almost every fixed triple of complete paths.

Write \(B_i>0\) for the real boundary parameter of ray \(i\), and \(j_i,s_i\) for the actual odd depth and raw clock of a vertex \(x_i\). The ordinary stationary-ray formula and its iterated-logarithm upper bound give
\[
 \log x_i=\log B_i+s_i\log2-j_i\log3
                  +O_\omega((\log x_i)^{C_\omega}/x_i),\qquad
 j_i=\frac{\log x_i}{D}+O_\omega(\sqrt{L\log\log L}),
 \quad D=2\nu=\log(4/3).
\]
The sum \(A_\omega=\sum_i\log B_i\), reduced to the circle of circumference \(\log2\), has an absolutely continuous distribution. Two independent coordinates already give absolute continuity and the remaining independent one convolves with it. These are the same pinned ray inputs used in the [earlier three-ray separation, (2)](PRODUCT_RAYS_ARE_RESIDUAL_AND_NULL.md). They also hold for the independently sampled canonical laws at arbitrary positive odd unit roots, allowing their finite initial cycle exits. We use the natural law at nonperiodic roots for the expectation identity (1).

For any eligible product, write \(h,q\) for its product raw clock and odd grade to \(y\). The bounded positive endpoint correction implies \(\log y=\log n+q\log3-h\log2+O(1/y)\) for \(y\) large. The two clock conditions give
\[
 \left|q-\sum_i j_i+D^{-1}\log y\right|
                       \le M_\omega\sqrt{L\log\log L}.
\]
Thus \(A_\omega\) belongs to an arc near \(\log y+m\log3\) for an integer \(m\) within \(M_\omega\sqrt{L\log\log L}\) of \(D^{-1}\log y\) (reverse the sign of the grade difference). Each radius is \(O(1/y)+O_\omega(L^{C_\omega}/P)\). Truncate the finite random constants at a fixed \(M\), letting \(M\to\infty\) after the limit. The total Lebesgue length of these arcs is then \(O_M(\sqrt{L\log\log L}(1/y+L^M/P))=o(1)\). Absolute continuity, without any bounded-density assumption, proves (2). If nonnegative uniformly integrable random variables converge to zero in probability then their expectations tend to zero, contradicting (1). Every statement about an independently fixed factor tuple is separate from the hit rate for the full ordinary population.

## One whole forward orbit of moving targets

There is a uniform version of (2) **along an entire fixed simple positive forward orbit** \(\mathcal O\), with no bound on the corresponding odd indices on that orbit. Let \(0<\eta<1-H_2(\log_3 2)\), where \(H_2\) is binary entropy in bits. For almost every choice of the factor rays and each fixed \(\kappa>1/(2\eta)\), the following holds for all sufficiently large \(P\):
\[
 \begin{gathered}
   P<x_i<2P,\quad y\in\mathcal O,\quad
   (\log P)^\kappa\le y\le P^\xi\\
   \Longrightarrow\quad n=x_1x_2x_3
   \text{ has no visit to }y\text{ satisfying both estimates (2) of the triple theorem.}
                                                                         \tag{3}
 \end{gathered}
\]
Here \(\xi\) can be any fixed number in \((0,1)\) for the avoidance statement. This is a simultaneous physical restriction on those same rays, including when the candidate target is chosen after the paths are seen.

For detail, the deterministic simple-orbit octave packing from Weaver 28 gives \(\#(\mathcal O\cap[H,2H])\ll_\eta H^{1-\eta}\), and hence \(\sum_{y\in\mathcal O,\ y\ge M}1/y\ll_\eta M^{-\eta}\) for \(M\ge2\). It applies to the raw orbit by the same translated-interval image bound, with at most the last \(O((\log H)^2)\) visits excepted on a finite segment. Upper bounds on its odd states suffice if only odd targets are wanted. [Detailed simple-path packing and exponent](LACUNARITY_OF_NESTED_PRODUCT_RAYS.md)

Take dyadic log shells \(L_j=2^j\le\log P<2L_j\). For one \(y\), the range of grade differences is centered at \(D^{-1}\log y\), independent of the choice of \(P\) inside this shell; its width is \(O_M(\sqrt{L_j\log\log L_j})\). Factor errors are at most \(O_M(L_j^M e^{-L_j})\). Summing the \(O(1/y)\) radii uses the reciprocal tail at \(M_0=L_j^\kappa\). For the factor errors one may allow all up to \(e^{2\xi L_j}\) targets if \(\xi<1/2\); for arbitrary \(\xi<1\), split the log shell into a fixed finite number of subwindows \(L'\le\log P\le(1+\delta)L'\) with \((1+\delta)\xi<1\). This bounds the second contribution exponentially. The total arc length is
\[
       O_M\big(\sqrt{L_j\log\log L_j}\ L_j^{-\kappa\eta}
                            +e^{-c_{\xi} L_j}\big),
\]
summable in \(j\). Lebesgue Borel–Cantelli and absolute continuity prove (3). Countable intersection permits all fixed ordinary forward orbits, roots and rational \(\kappa\) above threshold, with eventual heights depending on the orbit and tuple. This proof concerns a bounded absolute endpoint error; where an orbit has a very low excursion before arriving at \(y\), that error test need not hold. The theorem does not rule out convergence, ordinary escape or a nontrivial positive cycle.

C obtains a different necessary restriction when *all factor destinations move together* and are required to be the same first-hit root within a polynomial source height. There even the target integer itself must lie in sparse neighborhoods of powers of two times powers of three. Here the three factor roots stay fixed and the high product destinations range down a prescribed ordinary orbit. [Common moving targets and physical descent](../explorer_c/SPARSE_MOVING_TRIPLE_TARGETS_AND_ORDINARY_DESCENT.md)
