# A literal product on two independent ordinary inverse rays requires separated clocks

Fix positive odd ternary-unit roots \(a,b,c\). Sample two independent natural inverse rays at \(a,b\) when the roots are nonperiodic, or use either available canonical law, including at periodic roots. Write \(x_i,y_j\) for their positive odd vertices and \(s_i,t_j\) for their accumulated shortcut clocks, with odd counts \(i,j\). Let \(q_c(z)\) be the number of odd departures until the **first actual visit** to \(c\), defined only if that visit occurs. Logs are natural unless marked otherwise.

**Written theorem using the fixed-root estimates cited below.** Fix \(B>1\) and \(\epsilon>0\). Almost surely for all sufficiently large \(H\), every pair of vertices
\[
 H\le x_i,y_j\le H^B,\qquad z=x_i y_j\longrightarrow c
\]
satisfies
\[
 |q_c(z)-i-j|>
     \frac{\sqrt{\log H}}{(\log\log H)^{2+\epsilon}}.                 \tag{1}
\]
The inequality holds simultaneously for all such pairs, with no requirement that the products lie along one inverse ray. For every \(K(L)=o(\sqrt L/\log L)\), the probability that **any** pair with \(e^L\le x_i,y_j\le e^{BL}\) hits \(c\) and satisfies \(|q_c(z)-i-j|\le K(L)\) tends to zero. One may impose these conclusions for countably many fixed targets and polynomial balance constants. Nothing in (1) requires a probability law, normality or a tail rate for the product path.

There is a sharper one-scale version for product paths with controlled gaps. For some constants \(C_0,M<\infty\) and sufficiently small fixed \(\delta>0\), impose a raw clock at most \(C_0 L\) and a total of at most \(\delta L\) raw slots belonging to odd gaps longer than \(M\). Then
\[
 \lim_{\eta\downarrow0}\limsup_{L\to\infty}
 \Pr\{\text{at least one such product hit in the box with }
                  |q_c(x_i y_j)-i-j|\le\eta\sqrt L\}=0.               \tag{2}
\]
Here \(\delta\) may be chosen depending only on \(C_0\); the bound remains simultaneous over all hits satisfying the condition. In particular, a fixed positive success probability for a selectable \(o(\sqrt L)\) defect with uniformly integrable product gaps on these **same two fixed rays** would contradict (2). The [one-integer divisor result](../explorer_b/WHOLE_PRODUCT_GRADE_PATHS_ON_ONE_INTEGER.md) selects changing factors of a changing integer.

The arithmetic input in (1) is that the log product of the two independent limiting residuals is absolutely continuous. PR224 already deduced that a third arbitrary simple-path correction cannot match such a product with a bounded smooth clock displacement. The advance here is the diffusive-power, simultaneous **finite-source** obstruction. Its analytic ingredient is a finite-row neighborhood estimate obtained from Weaver's logarithmic telescope, including neighborhoods of finite terminal points at which its strict envelope has a pole. [PR224, independent corrections smooth and qualitative third-mark constraint](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_c/TWO_TERMINAL_CORRECTIONS_SMOOTH.md) · [Weaver 175, §§2–7, especially (4), (5), (B) and the finite-endpoint qualification after (6)](https://rstation.ai/problems/collatz/papers/175) · [PR212, a common compact null set for every simple positive correction](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-infinite-descent-20261127/escape/FAIR_CLOCK_DIFFUSION.md).

## Finite rows, unrestricted source height and fine neighborhoods

For an actual odd inverse prefix \(w\) from \(c\), let \(n=|w|\) count its odd gaps, \(h\) their raw total, \(X_w\) its integer source, \(A_w=3^n2^{-h}\) and \(R_w=c-A_w X_w\). At successive odd depths of a word,
\[
             R_0=0,\qquad R_k-R_{k-1}=A_k/3 .
\]
Define \(E_N(c)\) to be the set of \(R_w\) over every finite **first-hit** word of depth at most \(N\), with no cap on \(X_w\). Empty words are permitted. Write \(V_r(E)=\{u:\operatorname{dist}(u,E)<r\}\). For \(J=\log(1/r)\) sufficiently large and every \(N\ge1\),
\[
 |V_r(E_N(c))|\ll_c
  \min\!\left(1,\frac{1+\log(2N)+\log(2J)}{\sqrt J}\right).           \tag{3}
\]
The measure is ordinary real length. The bound also holds after the change \(R\mapsto\log_2(c-R)\) and folding modulo one, with the neighborhood taken **after** that change.

Here is a short derivation from the prior estimate. At \(0<u<c\) put
\[
 \psi_{k,Q}(u)=\sup_{\substack{|v|=k,\ X_v\le Q\\R_v<u}}
          \log\!\left(1+\frac{A_v}{3(u-R_v)}\right),
\]
taking zero when the supremum is empty. Weaver's (5) gives
\[
 \int_0^c\sum_{k\le N}\psi_{k,Q}(u)\,du
 \ll_c\sqrt{\log(2Q)}
         \,[1+\log(2N)+\log\log(2Q)] .                                \tag{4}
\]
It uses the earlier equal-state/equal-count comparison of adjacent integer sources. Its reciprocal-tail estimate (B), or the prior elementary octave packing variant, supplies \(\sum_{k:X_k>Q}X_k^{-1}\ll Q^{-\kappa}\) on every first-hit word for a fixed \(\kappa>0\). The same estimate and the finite small-height contribution bound \(c-R_w\) away from zero, uniformly over the first-hit words at this fixed \(c\). [Weaver 175, §§2–4 and §6](https://rstation.ai/problems/collatz/papers/175) · [PR212, simultaneous simple-path control and precise sources](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-infinite-descent-20261127/escape/FAIR_CLOCK_DIFFUSION.md).

Fix a word of depth \(m\le N\). Test points \(u\in[R_w+r,R_w+2r]\), strictly past its endpoint. For sufficiently small \(r\) they lie in \((0,c)\). Telescoping gives the exact identity
\[
 \sum_{k=1}^m\log\!\left(1+\frac{A_k}{3(u-R_k)}\right)
                              =\log\frac{u}{u-R_w}.                    \tag{5}
\]
At \(R_w\ge\sqrt r\) the right side is at least \(J/2-\log2\). Set \(Q=\lceil r^{-2/\kappa}\rceil\). The terms with \(X_k>Q\) cost at most \(C_c Q^{-\kappa}/r=O_c(r)\), since \(u-R_k\ge r\) and \(A_k\le c/X_k\). Each remaining term is bounded by its strict envelope. Consequently \(E_N(c)+[r,2r]\), apart from \([0,\sqrt r+2r]\), lies in the set where the integrand of (4) exceeds \(J/3\). Markov's inequality gives the desired length. Two translates of \(E_N(c)+[r,2r]\) cover \(E_N(c)+[-r,r]\), up to endpoints; taking slightly larger \(r\) covers the open neighborhood of the closure too. This proves (3), including the trivial cap by bounded support. The logarithm has bounded derivative and bounded inverse derivative on the compact range at this root. Enlarging \(r\) by a fixed factor transfers the neighborhood estimate. Reduction modulo one can only lower the measured length of a subset that is already thickened on the line.

## The two actual incoming paths

The fixed-root ray laws give positive residuals \(L_a,L_b\) and, almost surely along the entire two paths,
\[
 \begin{split}
 x_i&=2^{s_i}3^{-i}L_a+O_\omega((2+i)^C),\\
 y_j&=2^{t_j}3^{-j}L_b+O_\omega((2+j)^C),\\
 \log x_i&\sim i\log(4/3),\qquad
 \log y_j\sim j\log(4/3).
 \end{split}                                                          \tag{6}
\]
The estimate only needs an \(x_i^{o(1)}\) physical error and its second-arm counterpart. The canonical and natural log residuals and their absolute-continuity transfer, including periodic canonical roots, are treated in the fixed-source comparison cited by PR224. In particular
\[
               Z=\log_2(L_a L_b)\pmod1
\]
has an absolutely continuous distribution, by independence. [PR224, exact factor-ray formulas, product smoothing and source pins](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_c/TWO_TERMINAL_CORRECTIONS_SMOOTH.md).

Suppose \(e^L\le x_i,y_j\le e^{BL}\) and their physical product \(z\) first hits \(c\) at odd depth \(q\) and raw time \(s\). Its mark \(R=c-3^q2^{-s}z\) lies in \(E_q(c)\). Set \(D=q-i-j\), \(\alpha=\log_2 3\). Direct division of the **finite** multipliers followed by (6) gives, uniformly over pairs in the box for each typical sample,
\[
        \operatorname{dist}_{\mathbb R/\mathbb Z}
           \big(Z,\ \log_2(c-R)-D\alpha\big)\le e^{-L/2}               \tag{7}
\]
for all sufficiently large \(L\). In particular the raw difference has disappeared by an exact integer translation. For \(|D|\le\sqrt L\), (6) ensures \(q\le C_B L\) eventually, with deterministic \(C_B\). Equation (3) and a union over \(|D|\le K\le\sqrt L\) show that (7) puts \(Z\) in a deterministic set of length
\[
                         \ll_{a,b,c,B}(1+K)\frac{\log(2L)}{\sqrt L}.   \tag{8}
\]
Take \(K=o(\sqrt L/\log L)\) for the one-scale claim and use absolute continuity; the exceptional onsets in (6) have probability tending to zero. For the almost-sure claim take \(L=2^m\), widen \(B\) to \(2B\), and take \(K=3\sqrt L/(\log L)^{2+\epsilon}\). The right side of (8) is summable in \(m\). Lebesgue Borel–Cantelli followed by absolute continuity applies even without a bounded density for \(Z\). Every sufficiently large \(\log H\) falls between a dyadic \(L\) and \(2L\), and the constants allow for this comparison. This proves (1).

The same reasoning works for a fixed product \(\lambda\prod_{k=1}^d x_{i_k}^{m_k}\) of finitely many independent fixed-root ray vertices with positive integer exponents, at least two factors, and a fixed positive rational \(\lambda\), whenever the resulting source is an odd positive integer. The grade difference is \(q-\sum m_k i_k\). The first two scaled log residuals already have an absolutely continuous sum, and convolution with the remaining independent laws preserves this property. A multiplicative relative error \(O(e^{-\gamma L})\) in the actual product source also works for fixed \(\gamma>0\), by reducing the exponential rate in (7). A single repeated ray used for all factors needs a separate smoothing argument.

## A sharper finite cover under a physical gap condition

For completeness we prove the improvement used in (2). Consider a first-hit word with \(e^{2L}\le z\le e^{2BL}\), raw total \(s\le C_0L\), and \(\sum_{g_i>M}g_i\le\delta L\), where \(g_i\) are its outward odd gaps, \(H_n=\sum_{i\le n}g_i\), \(q\) its depth. Put
\[
 v_n=H_n\log2-n\log3-dn,\qquad b_n=\min_{n\le j\le q}v_j,
\]
where \(d>0\) is fixed with \(d C_0<1/16\). Since \(A_q z=c-R_q\le c\), one has \(b_q=v_q\ge 2L-\log c-dC_0L\); also \(b_0\le0\). The nondecreasing \(b_n\) must cross \([L/8,L/4]\). Each positive increment occurs with \(v_n=b_n\) and has size at most \(g_{n+1}\log2\). The long-gap increments together have size at most \(\delta L\log2\). Choose \(\delta\log2<1/32\). Apart from those increments, and at most \(2M\log2\) for bounded boundary jumps, positive increments starting inside the displayed band have total at least \(L/16\) for all large \(L\). There are at least \(c_M L\) such distinct depths \(n\), all positive.

At each of these depths \(A_{n+h}/A_n\le e^{-dh}\) for every remaining \(h\), because \(v_n\) is a suffix minimum. Hence \(R_q\) belongs to \([R_n,R_n+L_0 A_n]\) with the fixed \(L_0=\max(1,[3(e^d-1)]^{-1})\). At these depths
\[
 A_n^{-1}=\exp(v_n+dn)\le e^{5L/16},\qquad
 X_n=(c-R_n)/A_n\le c e^{5L/16}.
\]
Use only the intervals from actual words satisfying these last two bounds for the grid cover. For each \(n\), their union is contained in Weaver's source-capped \(U_{n,Q}^{L_0}\) with \(Q=\lceil c e^{5L/16}\rceil\). Each eligible interval has length at least \(e^{-5L/16}\). Thickening the union by \(e^{-L/2}\) increases its length by at most a factor three, by thickening its connected components. This holds also for a countable union, or follows by finite exhaustion. The sum of the thickened lengths over \(n\ge1\) is \(O_{c,C_0}(\sqrt L)\) by (4) in Weaver's paper. The \(e^{-L/2}\)-neighborhood of all eligible **finite terminal marks** lies in at least \(c_M L\) of these thickened unions at each of its points, up to taking a limiting closure. Its total length is \(O_{c,C_0,M}(L^{-1/2})\). A fixed constant increase in the thickening radius has the same bound, so the logarithmic coordinate and (7) retain it. Equation (8) now improves to \(O((1+K)/\sqrt L)\). Uniform absolute continuity of \(Z\)'s probability measure and \(K=\eta\sqrt L\) give (2).

These are estimates at fixed ordinary targets under the cited synchronization and ray inputs. They constrain the clocks of actual products, and do not assert that those products avoid a nonstandard component.
