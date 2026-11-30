# The third rays carrying products are topologically generic and measure zero

Fix three positive odd ternary-unit roots \(a,b,c\). For independent natural inverse rays \(X,Y\) at nonperiodic \(a,b\), or independent canonical rays at arbitrary such roots, the following holds almost surely. Give the space of all infinite unit inverse rays from \(c\) its cylinder topology. The set of its rays containing infinitely many literal products of vertices of these two **fixed** factor rays is a dense \(G_\delta\) and has canonical measure zero. It also has natural measure zero when \(c\) is nonperiodic. A dense \(G_\delta\) subfamily may be required to have log-balanced factors, \(O(\log z)\) actual raw clocks from its product vertices \(z\), and an arbitrarily prescribed fixed power \(z^A\) as lower bound on every subsequent outward odd vertex at infinitely many of those products. These quantifiers concern the third ray while the whole pair \((X,Y)\) stays pinned.

There is a quantitative reason for the nullity. For **three independently sampled rays** at these roots, of the respective natural or canonical kinds just specified, almost surely for every \(\epsilon>0\) and all sufficiently high vertices \(z\) of the third ray,
\[
 \inf_{\substack{x\in X,\,y\in Y\\ 1/2\le z/(xy)\le2}}
       \left|\log\frac{z}{xy}\right|
    \gg_{\omega,\epsilon}(\log z)^{-1/2}(\log\log z)^{-2-\epsilon}.
                                                                        \tag{1}
\]
An infimum over an empty family is infinite. When \(\min(x,y)\ge(\log z)^2\) the exponent \(-2-\epsilon\) can be replaced by \(-1-\epsilon\). There is no assumption of canonical behavior for the topologically generic product rays. Equation (1) specifically concerns the independently sampled third ray.

## Residual in the actual cylinder space

By the [pathwise product recurrence](PRODUCTS_ON_TWO_INDEPENDENT_ORDINARY_INVERSE_RAYS.md), off one null event for \(X,Y\), their arbitrarily high log-balanced pairs have products reaching **every** fixed positive odd unit with \(O(\log(xy))\) raw clocks. For \(n\ge1\), take the union of the ordinary cylinders through every actual product \(z=xy>n\) on a ray from \(c\). This union is open. It is dense: any cylinder at \(c\) can be continued to a nonperiodic unit \(u\), and some arbitrarily large such product reaches \(u\). Its entire actual suffix supplies the required cylinder extension. A cylinder that has already traversed cycle edges is handled by first choosing a nonperiodic outward exit. Intersect over \(n\). The space is a closed path space in the countable discrete state product and hence Baire. Its limiting rays contain exactly the asserted infinite-depth products, apart from a possible infinite repetition of a bounded cycle, which never affects the increasing-height tests. Here and throughout “infinitely many products” means unboundedly many distinct product values.

For the additional controls, retain in the union only log-balanced products with a prescribed absolute logarithmic clock constant to \(c\), and shrink each selected product cylinder to one for a further immediate inverse unit \(w\) whose entire cone before reaching \(z\) avoids all odd vertices \(\le z^A\). Such a \(w\) exists for every nonperiodic \(z\), as proved in the recurrence note. The initial target prefix adds only a fixed time, absorbed by the absolute clock constant on choosing the new product sufficiently large. With a fixed harmless enlargement of the recurrence clock constant the new union is still open dense at every \(n\). Its intersection over \(n\) gives the strengthened residual subset. A path after an initial periodic phase may use a fixed finite number of complete laps; conditioning on its actual exit retains the same construction.

## A quantitative separation for three independent actual paths

Let \(B_r\) be the positive real boundary value of a sampled ray at \(r\). Its large vertices \(v\) with odd index \(k_v\) and total raw clock \(s_v\) satisfy
\[
 \log v=\log B_r+s_v\log2-k_v\log3+O_\omega((\log v)^{C_\omega}/v),
 \qquad
 k_v=D^{-1}\log v+O_\omega\!\left(\sqrt{\log v\,\log\log\log v}\right)
                                                                        \tag{2}
\]
with \(D=\log(4/3)\). Small vertices are handled by an increase of path constants and nonnegative truncated iterated logarithms. PR222 supplies both the stationary-ray physical formula and the upper iterated-logarithm estimate. PR224 proves that every nonzero linear combination of two independent \(\log B_r\)'s has an absolutely continuous distribution. Hence \(\log B_c-\log B_a-\log B_b\) is absolutely continuous as well, by convolution with the independent third probability. All these claims allow the natural/canonical root conventions stated above. [PR222 stationary ray formula](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_STATIONARY_RAYS.md) · [PR222 inverse shell clocks](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_INVERSE_SHELLS.md) · [PR224 two-factor correction convolution and its two-ray separation (3)](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_c/TWO_TERMINAL_CORRECTIONS_SMOOTH.md)

Work on \(\mathbb R/(\log 2)\mathbb Z\), and use the dyadic **log-height** shells \(L=2^j\le\log z<2L\), taking \(j\) large. If \(z/(xy)\in[1/2,2]\), both factors satisfy \(\log x,\log y\le 2L+O(1)\), and
\[
      |k_z-k_x-k_y|\le M_\omega\sqrt{L\log\log L}
\]
by (2), with a finite random constant \(M_\omega\). First take \(x,y\ge L^2\). Their errors in (2) are \(O_\omega((\log L)^{C_\omega}/L^2)\), smaller than
\(r_L=L^{-1/2}(\log L)^{-1-\epsilon}\). For instance \(v^{-1}(\log v)^C\) is eventually decreasing, so its maximum on this range is achieved at \(L^2\) up to constants. If the desired gap fails, the circle representative of \(\log B_c-\log B_a-\log B_b\) is within \(2r_L\) of \(m\log3\) for some integer \(|m|\le M_\omega\sqrt{L\log\log L}\). For each fixed integer upper bound \(M\), these arcs have total length \(O_M(\sqrt{\log\log L}\,(\log L)^{-1-\epsilon})\). Their lengths sum over dyadic \(L\), since \(\log L\asymp j\). Borel–Cantelli for Lebesgue measure, the absolute continuity of the circle variable, and countable union over \(M\) exclude these failures eventually. This argument permits constants in (2) to depend on the whole sampled paths.

Next suppose the smaller factor is \(x<L^2\). Condition on the entire \(X\)-ray. It has at most \(O_X(\log L)\) vertices \(x\le L^2\) by (2), including its finite initial segment. Keep each such height as its exact ordinary integer. The other factor \(y\ge z/(2L^2)\), so its own error and that of \(z\) in (2) are exponentially small in \(L\). Also
\[
       |k_z-k_y-D^{-1}\log x|\le M_\omega\sqrt{L\log\log L}.
\]
For each of the \(O_X(\log L)\) candidates \(x\), use the circle centers \(\log x+m\log3\) with \(m\) in this corresponding integer band, by applying (2) only to \(y,z\). Conditional on \(X\), the variable \(\log B_c-\log B_b\) is still absolutely continuous since the other rays remain independent. At radius \(L^{-1/2}(\log L)^{-2-\epsilon}\) the total length of these arcs for a fixed integer bound on \(M_\omega\) is again \(O_{X,M}(\sqrt{\log\log L}(\log L)^{-1-\epsilon})\). The circle argument and conditional Fubini finish. The other ordering conditions on \(Y\) instead. The bounds for rational positive \(\epsilon\) imply all positive \(\epsilon\) after decreasing it. This proves (1), including possible very unequal factor heights.

For almost every triple the gap (1) is positive eventually, so at most finitely many distinct third-ray states are any exact products of first- and second-ray vertices, without an imposed clock or balance condition. Fubini gives the claimed nullity for almost every fixed pair of factor rays. Countably many prescribed initial roots and admissible laws can be included. The argument also works against a joint triple law dominated by the independent product in the sense of null events.

The avoidance conclusion does not prevent the ordinary \(G_\delta\) family just constructed in the same rooted tree. Both statements hold regardless of how many ordinary Collatz components there are. The infinitary count, measure and category claims are written mathematical consequences of the pinned estimates.
