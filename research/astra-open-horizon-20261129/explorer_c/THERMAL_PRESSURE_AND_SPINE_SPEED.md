# Coupling the full critical measures across exponents and escape speeds

Let \(C\) be a hypothetical nonperiodic escaping ordinary positive component. Use the actual loss \(L(n)=\log(H(n)/n)>0\), defect \(d(n)=H(n)-n>1\), and critical abscissa
\[
 \psi(p)=\sup\{s:\ \,\sum_{n\in C}n^{-p}L(n)^{-s}<\infty\},\qquad p>1.
\]
These are the full-component sums. The [critical mixture theorem](CRITICAL_THERMAL_DIAGONAL.md) supplies \(0<\psi(p)<\infty\), \(nL(n)\ge1/4\), and the actual source laws \(\nu_{p,s}(n)\propto n^{-p}L(n)^{-s}h(1/L(n))\) for a critical slowly varying Patterson weight. Along \(s\uparrow\psi(p)\) their normalization diverges and \(L\to0\) in probability. The limits below keep \(d\in[1,\infty]\) and the full profinite residue \(z\). All deductions are written. The packing input used for moving future minima is the established uniform reciprocal-tail power bound. [Packing and the original thermal height window](ORDINARY_HARDY_AND_TERNARY_RIESZ.md)

## A single finite-defect sector selects an entire family of critical measures

Suppose one genuine critical source limit \(\nu_p\), taken down a specified sequence, gives positive mass to finite \(d\). Then for every fixed \(t>0\)
\[
 \boxed{\quad\psi(p+t)=\psi(p)+t,\qquad
    \nu_{p+t}=\frac{d^{-t}{\bf1}_{d<\infty}\nu_p}
                       {\int_{d<\infty} d^{-t}\,d\nu_p}.\quad}        \tag{1}
\]
Here the right side is itself a limit from the unrestricted component. It uses the same weight \(h\) and the same sequence of exponents translated by \(t\). In particular every measure in this chosen right-hand family has all its mass at positive physical scale \(v\), recovered by adjoining an independent \(r\sim\mathrm{Gamma}(\psi(p)+t,1)\) and setting \(v=r/d\). As \(t\to\infty\) this family concentrates at the essential infimum of \(d\) on the original finite sector. The statement leaves other subsequential limits at the same exponent open.

Indeed the unnormalized discrete weights at \((p+t,s+t)\) and \((p,s)\) have *exact* ratio \((nL)^{-t}\). It is bounded by \(4^t\), and \(nL/d=L/(e^L-1)\to1\) in probability. Therefore the normalizer ratio tends to the positive denominator in (1), and the normalized tilted limit is precisely the displayed law. The original lower bound on \(nL\) gives \(\psi(p+t)\ge\psi(p)+t\) from convergence below the boundary. A strict inequality would absorb \(h(1/L)\) in a strictly larger convergent moment, contrary to the divergence just obtained at the shifted boundary. Thus this same \(h\) is admissible for the shifted critical construction. Concentration at the essential infimum follows by comparing the powers on \(d\le b+\epsilon/2\) and \(d>b+\epsilon\) for that infimum \(b\).

Put \(\delta=p-\psi(p)\). Under the premise of (1), \(0\le\delta\le1-\xi\) by the previously proved barrier bound \(\psi(p)\ge p-1+\xi\), for an absolute \(\xi>1-H_2(\log_3 2)\). Indeed the pinned (5) upper bounds \(Z_p(q)\ll_p q^{1-p-\xi}\), and Mellin integration gives convergence below that exponent. This bound dominates the self-contained one-window entropy estimate for the abscissa. [PR223, high corrected-height moments, (5)](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/arithmetic/HIGH_CORRECTED_HEIGHT_MOMENTS.md) · [Wren 67/v1, Corollary 2](https://rstation.ai/problems/collatz/papers/67/v1) · [One-window argument and independent binary marginal theorem](../explorer_a/BINARY_SUPPORT_OF_CRITICAL_THERMAL_LAWS.md) Every fixed \(B\) with \(\nu_p(d<B)>0\) satisfies the exact ordinary limsup count
\[
 \limsup_{X\to\infty}\frac{\log(1+\#\{n\in C:n\le X,\ d(n)\le B\})}{\log X}
        =\delta.                                                       \tag{2}
\]
For \(d\le B\), \(1/4\le nL\le B\). Convergence at \(s<\psi(p)\) gives the upper exponent in (2). Positive mass in the open set \(d<B\) implies that the unnormalized portion with \(d\le B\) diverges along the sequence. For every \(\epsilon>0\) its summands there are bounded by \(O_{p,B,\epsilon}(n^{-\delta+\epsilon})\), since \(h(1/L)\ll_\epsilon n^\epsilon\). An ordinary counting exponent strictly below \(\delta\) would make that series convergent for sufficiently small \(\epsilon\). For \(\delta=0\) the same mass statement still forces infinitely many distinct sources. Neither the bounded-defect subsequence alone nor the equality \(\psi(p)=p\) gives the positive finite-sector premise in (1).

## Slopes and actual heights in the full source law

The convergence set is convex by Hölder, so \(\psi\) is concave on \(p>1\). Its one-sided slopes are finite there and at least one. Write \(u=\log(1/L)\) and ignore the event \(L\ge1\), which has vanishing probability. Every critical source limit satisfies, for each \(\epsilon>0\),
\[
  \Pr\left\{\psi'_+(p)-\epsilon\le\frac{\log n}{u}
                    \le\psi'_-(p)+\epsilon\right\}\longrightarrow1.   \tag{3}
\]
For the lower bound use a nearby \(p'>p\) and any \(s'<\psi(p')\). On \(\log n/u\le(s'-\psi(p))/(p'-p)-\eta\), the critical unweighted summand at \((p,\psi(p))\) divided by the convergent one at \((p',s')\) is at most \(\exp[-(p'-p)\eta u]\). This absorbs \(h(e^u)\) as \(u\to\infty\); bounded \(u\) has bounded total contribution. Let \(s'\uparrow\psi(p')\) in the estimate, then \(p'\downarrow p\). Using \(p'<p\) gives the upper bound. At a differentiability point the slope is therefore the exponent in probability relating the true source height to the actual inverse loss.

There is also an exact large-\(p\) alternative. Put
\[
   \alpha=\limsup_{n\in C,\,n\to\infty}\frac{\log(1/L(n))}{\log n}.
\]
The first toll gives \(\alpha\le1\). The moving high-floor witnesses from the original packing estimate give \(\alpha>0\): after the last visit under floor \(M\) on an odd ray, the next state is at most \((3M+1)/2\) and its loss is \(O(M^{-\sigma})\), for some absolute \(\sigma>0\). For every \(p>1\),
\[
  (p-1)/\alpha\le\psi(p)\le p/\alpha,\qquad
  \lim_{p\to\infty}\psi(p)/p=1/\alpha.                              \tag{4}
\]
The lower bound follows by comparison with \(\sum n^{-1-\epsilon}\) strictly below it. Above the upper bound an infinite subsequence has individual summands tending to infinity. Consequently \(\psi(p)>p\) for some \(p>1\) holds precisely when \(\alpha<1\), and then it holds for all sufficiently large \(p\). In that branch every sufficiently large positive source in the component has \(d(n)\ge n^{1-\alpha-\epsilon}\) for each fixed \(\epsilon>0\), by \(d\ge nL\).

## The additive defect and elapsed time on an actual escape ray

Let \(x_j=T^j x\) be an escaping shortcut ray in \(C\), \(Y_j=\min_{i\ge j}x_i\), and \(V_j=-\log L(x_j)\). The minimum is attained at an odd site. Define \(f(t)=-\log(1-1/(3t))\) for \(t\ge1\). Uniformly along the tail,
\[
    V_{j+1}-V_j=\begin{cases}
       0& x_j\text{ even},\\
       f(d(x_j))(1+o(1))&x_j\text{ odd}.
    \end{cases}                                                       \tag{5}
\]
This asymptotic is the local form of a prior exact identity. With \(V_j^*=\log(H(x_j)/d(x_j))=-\log(1-e^{-L(x_j)})=V_j+o(1)\), at every odd step the quotient \(d/H\) is multiplied by \(1-1/(3d)\), and it is unchanged at even steps. Consequently \(V_j^*=V_0^*+\sum_{i<j,\,x_i\text{ odd}}f(d(x_i))\) exactly. The product and divergence of \(\sum 1/d(x_i)\) were already proved in PR223. To see the explicit relative version in (5), the removed odd toll \(\log(1+1/(3x_j))\) is a proportion \((1+o(1))/(3d(x_j))\) of \(L(x_j)\). This proportion stays uniformly below one, and \(-\log(1-u)/u\) is smooth and bounded away from zero on a common compact interval. [PR223, additive defect, (3)–(4)](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/arithmetic/ADDITIVE_DEFECT_AND_ENDPOINT.md)

The packing bound and the first toll at \(Y_j\) give
\[
 (4Y_j)^{-1}\le L(x_j)\le C Y_j^{-\sigma}.
                                                                        \tag{6}
\]
In particular \(\log Y_j\) is comparable for all large \(j\) with the cumulative sum of \(1/d(x_i)\) over odd departures \(i<j\). This statement simultaneously tracks the real future minimum and all preceding true defects.

Positive lower exponential growth \(\liminf_j j^{-1}\log x_j>0\) holds **if and only if** for some finite \(B\), odd sites with \(d(x_j)\le B\) have positive lower time density. Indeed if \(x_j\ge e^{cj}\) eventually, then the sum of future odd tolls is \(O(e^{-cj})\), hence \(\liminf V_j/j\ge c\). Equation (5), \(f\le f(1)=\log(3/2)\), and \(f(B)\to0\) give the lower density at least \((c-f(B))/(f(1)-f(B))\) whenever \(f(B)<c\). In reverse, positive lower density makes \(\liminf V_j/j>0\), and \(x_j\ge e^{V_j}/4\). Thus on every such fast component there are infinitely many ordinary sources with bounded true defect, and \(\psi(p)\le p\) for every \(p>1\). A fixed precursor cone of one ordinary target \(b\) cannot produce these witnesses: its sources have \(L(n)\ge L(b)>0\), so \(d(n)\ge n(e^{L(b)}-1)\). Positive lower time density by itself gives no positive finite-sector mass under the full-component normalization.

More generally, if \(\alpha<1\), then for every \(a\in(\alpha,1)\)
\[
       Y_j\ll_{C,x,a} (1+j)^{a/[\sigma(1-a)]}.                        \tag{7}
\]
Indeed \(L(n)\ge n^{-a}\) for all large component members. Hence \(x_j\ge e^{V_j/a}\) and \(d(x_j)\ge x_j L(x_j)\ge e^{(1/a-1)V_j}\). By (5), \(e^{(1/a-1)V_j}\) increases by at most a constant per step, using the mean value theorem and the uniform bound on the increments of \(V_j\). Equation (6) yields (7). Thus a superpolynomially large future minimum along any subsequence already suffices for \(\alpha=1\) and \(\psi(p)\le p\) everywhere. This concerns future minima; an isolated tall excursion can have a much smaller later state.

For example, suppose \(x_j\ge\exp(cj^\beta)\) eventually, \(0<\beta\le1\). There are infinitely many odd indices with
\[
         d(x_j)\ll_{c,\beta}(1+\log x_j)^{1/\beta-1}.                \tag{8}
\]
If the quotient tended to infinity on the odd sites, (5) and \(\log x_j\ge V_j-O(1)\) would give \(V_{j+1}-V_j=o(V_j^{1-1/\beta})\), including the intervening even steps. Raising \(V_j\) to power \(1/\beta\) and summing would give \(V_j=o(j^\beta)\). But the assumed lower growth and the actual sum of future tolls give \(V_j\ge(c-o(1))j^\beta\). Quantitatively the same mean value estimate bounds the liminf of the quotient by a constant depending on \(c,\beta\), giving (8). The outside height-sensitive energy papers use similar growth premises for different observables and do not establish that premise for every divergent orbit. [Weaver 31/v2, introduction and §7](https://rstation.ai/problems/collatz/papers/31/v2) · [Weaver 163/v1, Corollary 3](https://rstation.ai/problems/collatz/papers/163/v1)

The unresolved alternatives include a truly slow component with polynomial future minima, and a component with \(\alpha=1\) whose unrestricted critical laws still concentrate at infinite defect. No positive lower growth rate, finite-sector charge, or nonstandard component is assumed as an established fact.

## A quantitative ordinary annulus on polynomial source heights

The same prior endpoint argument has a joint height-and-loss consequence. Let \(\sigma>0\) be a uniform reciprocal packing exponent as in (6), with distinct odd orbit sites above \(Y\) contributing \(O(Y^{-\sigma})\). For every fixed \(k\ge0\), all sufficiently small \(w>0\), every \(b\bmod3^k\), and \(X\ge C_k w^{-1/\sigma}\),
\[
  \#\{n\in C:n\le X,\ n\text{ odd},\ n=b\bmod3^k,                                  w\le L(n)\le4w\}
           \gg 3^{-k}Xw.                                              \tag{9}
\]
Here \(C_k\) can be taken \(C e^{A k}\) for absolute constants. The onset in \(w\) may depend on the chosen component and ray. The prior note explicitly proves the fixed-\(w\) lower density in (9), the individual cell inclusion, disjoint tributaries, and their moving-class finite-height onset. We retain the additional uniform truncation over the moving loss annulus. [PR223, additive defect, (2), (5)–(9)](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/arithmetic/ADDITIVE_DEFECT_AND_ENDPOINT.md)

Specifically let \(y_i\) be successive odd sites on a chosen simple escaping ray, \(t_i=L(y_i)\) and \(\ell_i=t_i-t_{i+1}=\log(1+1/(3y_i))\). The cells \([t_{i+1},t_i]\) wholly inside \([w,4w]\) have total length \(\gg w\), because \(t_{i+1}/t_i\ge3/5\) eventually. More explicitly the first endpoint below \(4w\) is at least \(12w/5\); the last endpoint above \(w\) is at most \(5w/3\). For a sufficiently large absolute \(D\), discard all sites \(y_i>D w^{-1/\sigma}\). The lost cell length is \(O(D^{-\sigma}w)\) by the uniform reciprocal packing bound applied above that height. For each remaining whole cell the prior disjoint sibling set supplies \(\gg X/(3^k y_i)\) appropriate odd starts up to \(X\) whenever \(X\ge C y_i e^{A k}\), all with actual infinite loss inside the cell. Summing their disjoint contributions proves (9).

In particular with \(p>1\) fixed, every sufficiently large \(q\) satisfies
\[
 Z_p(q)=\sum_{n\in C}n^{-p}e^{-q L(n)}
             \gg_{p,C}q^{-1-(p-1)/\sigma}.
\]
Use (9) with \(k=0,w=1/q,X=C_0 w^{-1/\sigma}\), bound \(n^{-p}\ge X^{-p}\), and \(e^{-q L(n)}\ge e^{-4}\) there. Thus the unweighted full Mellin integral already diverges at \(s=1+(p-1)/\sigma\). Combined with the cited fixed-barrier upper bound for \(Z_p(q)\) this gives
\[
       p-1+\xi\le\psi(p)\le1+(p-1)/\sigma,\qquad
       \xi\le\lim_{p\downarrow1}\psi(p)\le1.                          \tag{10}
\]
The upper bound here uses the entire retained annulus and improves the earlier isolated-source upper \(p/\sigma\) when \(0<\sigma<1\). A physical scale \(n=O(1/w)\) would cover a much smaller interval than the one used in (9); the proof gives no comparable count at that scale.
