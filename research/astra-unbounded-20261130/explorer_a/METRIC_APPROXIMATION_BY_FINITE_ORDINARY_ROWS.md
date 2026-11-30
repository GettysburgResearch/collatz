# The optimal exponential rate of approximation by finite ordinary inverse marks

Write \(d=\log(4/3)\), let \(T\) be the positive shortcut map and let \(J_s(z)\) count its odd departures before date \(s\). At a specified positive odd integer \(q\), put
\[
 E_m(q)=\{\,3^{J_s(z)}2^{-s}z:\ z\in\mathbb N,\ T^s z=q,\ J_s(z)\le m\,\}.
\]
One can allow repeated visits to \(q\). Initial pure halvings do not change the mark. In particular \(q\in E_0(q)\). Although every \(E_m(q)\) is countable, its elements include arbitrarily long division clocks.

**Metric theorem.** There is an absolute \(C\) such that, for each fixed \(q\), outside a set of zero Hausdorff measure for \(g(t)=t\sqrt{\log(1/t)}(\log\log(1/t))^3\), one eventually has
\[
             \operatorname{dist}(c,E_m(q))
                 \ \ge\ \exp[-dm-C\sqrt{m\log m}].                    \tag{1}
\]
The assertion holds simultaneously over all positive odd \(q\). The exceptional set remains null under Lebesgue measure and under every fixed nonconstant affine image of any canonical ordinary residual law or its absolutely continuous restrictions. In particular, if \(L_a\) is sampled from the natural ray of a fixed nonperiodic odd ternary unit \(a\), then almost surely
\[
     \lim_{m\to\infty}\frac{-\log\operatorname{dist}(L_a,E_m(a))}{m}
        =\log(4/3).                                                    \tag{2}
\]
The upper approximation in (2) uses one literal ancestor of \(a\) on the same infinite ray at every depth. The lower estimate tests *all* ordinary finite ancestors, at every division clock.

The proof uses PR214's cutoff moderate-deviation theorem and PR222's absolute continuity with respect to \(g\)-Hausdorff measure. These are written source-qualified inputs. The former uses Leen's genuine passage estimates. The lower estimate uses only excessively **fast** passages to a moving, still large height. [PR214, endpoint assertion 2](https://github.com/GettysburgResearch/collatz/blob/82d3aa03fbf21dcff4f941687f93bfc40678b50d/research/astra-critical-rigidity-20261128/ordinary/MODERATE_DEVIATIONS_AT_THE_MINIMUM.md) · [PR214, normalization and passage sources](https://github.com/GettysburgResearch/collatz/blob/82d3aa03fbf21dcff4f941687f93bfc40678b50d/research/astra-critical-rigidity-20261128/ordinary/CAPPED_FUNCTIONAL_MODERATE_DEVIATIONS.md) · [PR222, ordinary gauge bound at each fixed unit](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_REAL_FIBRE_DIMENSION.md).

## A physical count below a fixed target

Fix \(A>0\), write \(L=\log B\), and take
\[
                  m\le L/d-D_A\sqrt{L\log L}.                          \tag{3}
\]
With \(D_A\) sufficiently large, the number of positive \(w\le B\) reaching the fixed \(q\) with at most \(m\) odd departures is \(O_{A,q}(B L^{-A})\). For a proof discard \(w<B/L^{A+1}\), and let \(s\) be the first visit of any retained \(w\). The preceding states are distinct. With \(j=J_s(w)\), the positive shortcut product gives
\[
  s\log2=\log(w/q)+j\log3+
         \sum_{\substack{0\le n<s\\T^nw\text{ odd}}}
             \log(1+1/(3T^nw))
       \le L+j\log3+O(\log(2+j)).
\]
The last inequality even allows \(q=1\), since any \(j\) distinct positive integers have reciprocal sum at most \(1+\log(1+j)\). As \(2/d=(\log_2 3)/d+1/\log2\), (3) puts \(s\) below \((2/d)\log w-D_A'\sqrt{L\log L}\), where \(D_A'\) grows without bound with \(D_A\). The first shortcut passage at or below \(\exp((\log w)^{1/4})\) has occurred by \(s\) for large \(B\). The endpoint lower-tail bound from the cited cutoff principle at speed \(\log\log B\), applied to uniform integers up to \(B\), gives absolute probability \(O_A(L^{-A})\) for such an early date. Indeed the energy infimum on paths with endpoint at most \(-u\) is \(u^2/2\), and we can increase \(D_A'\) to absorb its fixed normalization. Replacing the centering by the log distance to the cutoff changes it by only \(O(L^{1/4})\). This proves the count. The stopping time capped at the first minimum equals the ordinary first passage on the tested sources because they visit \(q\) below that cutoff.

## Covering all division clocks, including arbitrarily large ones

Take any mark \(u\in E_m(q)\), remove initial powers of two, and read its odd path outward from \(q\). Let \(w\) be its **last** odd vertex at most \(B\) in this direction, allowing \(q\) itself. Let \(u'\) be the inverse mark from \(w\) to \(q\) on that path. Both marks are \(q\) times the product of \(3v/(3v+1)\) over the odd departures of their respective forward paths. Every extra factor of \(u/q\) belonging to the outward tail is from \(v>B\), and there are at most \(m\) of them. Hence
\[
                  0\le u'-u\le qm/(3B).                              \tag{4}
\]
This estimate uses the actual vertices and still holds if the finite path repeats. At a fixed \(w\), each possible odd count \(0\le j\le m\) determines at most one such mark, since \(q\) is odd and \(w\) is odd. By the physical count, \(E_m(q)\) is covered by \(O_{A,q}((m+1)B L^{-A})\) intervals of radius \(qm/B\). This removes any need for a uniform bound on inverse exponents.

Choose \(B=\exp(dm+C\sqrt{m\log m})\). Choosing absolute \(C\) sufficiently large ensures (3) with, for instance, \(A=7\) for all sufficiently large \(m\). Enlarge the cover intervals by \(1/B\). Their diameters tend to zero. Their total \(g\)-cost is
\[
 O_q\big((m+1)^2 L^{1/2-A}(\log L)^3\big),
\]
summable over \(m\). The limsup of these enlarged covers has zero \(g\)-Hausdorff measure, proving (1). The gauge at a fixed constant multiple of \(t\) is comparable with \(g(t)\). The ordinary real residual is an affine image of the intercept with the gauge absolute continuity of PR222, and the natural and canonical laws are equivalent at each nonperiodic unit.

For (2) take the actual inverse ray \(X_m\), with total clock \(S_m\) and \(A_m=3^m2^{-S_m}\). Then \(A_mX_m\in E_m(a)\). The finite remainder \(A_m X_m-L_a\) equals \(A_m\) times a nonnegative \(O_\omega(m^{C_\omega})\) quantity eventually, by the polynomial tail bound at that actual ray. Its clock satisfies \(S_m=2m+O_\omega(\sqrt{m\log\log m})\). Consequently
\[
       \operatorname{dist}(L_a,E_m(a))
         \le \exp[-dm+O_\omega(\sqrt{m\log\log m})].
\]
Together with (1) this proves (2). [PR222, actual suffix remainder and clock inputs](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_RAY_INFORMATION.md) · [Raw-clock derivation used in this packet](REAL_BOUNDARY_DETERMINES_THE_RAY.md).

## A quadratic onset at a moving ordinary target

Suppose an ordinary component escapes. Take its true forward odd-unit spine \(y_i=U^ia\), \(a=y_0\), and give \(y_i\) absolute odd grade \(i\). Use the positive corrected height \(H(x)\) with \(H(Ux)=3\,2^{-e(x)}H(x)\), extend it through even vertices by doubling, and put \(F(x)=x/H(x)\). Then \(F=1\) in the limit at the forward end and \(F(x)<1\) at each finite vertex. For a ray sampled once at \(a\) and extended by the true trunk to every \(y_i\), the normalized residual is the same real
\[
              c=L_a/H(a)=L_{y_i}/H(y_i)
\]
at every \(i\). Fix \(D<\infty\). Almost surely there is a constant \(c_0>0\) such that for every sufficiently large \(i\), **any** integers \(k,s,z\) with \(k\ge0,\ z\ge1\) satisfying
\[
 \begin{split}
       |s-2k|&\le D\sqrt{k+1},\\
       |z-2^s3^{-k}L_{y_i}|&\le \exp(D\sqrt{k+1}),\\
       T^s z&=y_i,\qquad J_s(z)=k
 \end{split}                                                          \tag{5}
\]
obey
\[
                     k\ge c_0\,i^2/\log(2+i).                         \tag{6}
\]
The constant \(c_0\) can be taken absolute for every fixed \(D\), after changing the onset. New sampling independently at each moving root gives the probability version: under \(Q_{y_i}\), the probability that any test in (5) violates (6) tends to zero. [Previous bounded-grade compact spectrum](https://github.com/GettysburgResearch/collatz/blob/100ba857239a180840930765047d65ede92abeec/research/astra-six-hour-20261127/escape/GRADED_CORRECTION_SETS.md) · [PR222, inclusion of all odd/even marks](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/GRADE_ORDERED_REAL_SPECTRA.md).

Indeed the true hit gives \(H(z)=2^s3^{-k}H(y_i)\). Thus
\[
       |F(z)-c|\le H(y_i)^{-1}\exp[-dk+O_D(\sqrt{k+1})].              \tag{7}
\]
Here \(H(y_i)\ge y_i\to\infty\), with no rate presupposed. The right side tends to zero uniformly in \(k\) as \(i\to\infty\), since the exponential factor is bounded over all \(k\). Almost surely \(c<1\), in fact \(L_a<a\) and \(F(a)<1\). By the simple-path high-vertex reciprocal tail, all \(z\) with marks sufficiently close to \(c\) have a positive odd vertex \(q\) below one finite bound on their forward path. This is the same finite-low extraction underlying the cited grade spectrum. The high, escaping forward tail from \(y_i\) misses that bounded set eventually. Hence \(q\) occurs by the visit to \(y_i\). The odd depth from \(z\) to \(q\) is
\[
                  m=k-i+g(q),
\]
where \(g(q)\) denotes its fixed absolute grade. Also \(H(q)F(z)\in E_m(q)\) by exact transport. For each one of the finitely many possible \(q\), (1) applies to the fixed affine image \(H(q)c\) of the residual. We may impose the conclusions for every integer \(q\) in the component before choosing this finite set. The null set also excludes its membership in the closure of any bounded \(E_m(q)\): these sets are nested, so such membership would violate (1) at every later \(m\). Therefore \(m\to\infty\) on all these candidate subsequences, by (7). This handles small \(k\), including \(k\le i-O(1)\).

Combine (1) and (7), discarding the favorable factor \(1/H(y_i)\le1\), to obtain
\[
              d i\le C\sqrt{m\log m}+O_D(\sqrt{k+1})+O_{q}(1).
\]
Since \(m\le k+O_q(1)\), this implies (6). For example, if \(k\ge i^2\) there is nothing to prove. Otherwise \(\log k\le2\log i\) and the \(O_D(\sqrt k)\) term is absorbed in \(\sqrt{k\log k}\) eventually. This proof permits the arbitrary finite set of low \(q\) and an onset depending on the sampled real while giving an absolute positive coefficient in (6).

For the moving-law assertion one can sample a natural bilateral path in the component. Here is the elementary coupling explicitly. At a given odd grade zero, give each ordinary odd ternary unit \(x\) weight \(d(x)\), its natural predecessor density. The sets \(\{x:U^ix=y_i\}\) increase to that entire grade, since members of one component eventually coalesce with aligned grades. Their sums are \(d(y_i)\) by the exact natural cylinder weights of \(Q_{y_i}\), hence have a positive finite limit. Normalize all the grade-zero weights by this limit and sample the true incoming ray at the selected \(x\). On \(U^ix=y_i\), appending its actual trunk gives precisely \(Q_{y_i}\) after conditioning and mixing over these \(x\). The conditioning has probability tending to one. The almost-sure conclusion for the countable mixture follows by the same proof at each \(x\), since its grade is zero and its future eventually agrees with the given spine. This proves the assertion in probability. [Prior ordinary and canonical trunk-copy probabilities](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MOVING_FIRST_ASCENT.md).

Finally let \(K_i\) be the **first full calendar rectangle** at \(y_i\) for this extended same ray, using a sufficiently small absolute parameter \(\theta'>0\) in the [fixed-source rectangle theorem](CRITICAL_CALENDARS_AT_A_FIXED_REAL_SOURCE.md). The lower bound (6) applies to its central clock and one nearest integer. Almost surely
\[
                  \liminf_{i\to\infty}\frac{\log K_i}{\log i}=2.       \tag{8}
\]
In fact \(K_i\ll i^2\) on a set of \(i\) of positive upper density. To see this, take a good rectangle at \(a\) of central depth \(n\) and width parameter \(\theta>0\) from the fixed-source theorem. Set \(i=\lfloor\epsilon\sqrt n\rfloor\) for a small fixed absolute \(\epsilon>0\), and append the true trunk from \(a\) to \(y_i\) of odd/raw clocks \(i,t_i\). One has \(i\le t_i\le i\log_2 3+O_a(1)\) from \(H(y_i)=3^i2^{-t_i}H(a)\ge1\). At the new center \(k=n+i\), moving \((j,s)\) to \((j-i,s-t_i)\) and using \(L_{y_i}=3^i2^{-t_i}L_a\) leaves the **physical** center exactly the same. With \(\theta'=\theta/4\) and \(\epsilon\) sufficiently small, all these shifted pairs fit in the original rectangle, since \(|2i-t_i|\le i+O_a(1)\). Its spatial radii fit too. Every hit then extends along the same positive trunk. The good \(n\)'s have positive upper density, and among \(n\le N\) the map \(n\mapsto\lfloor\epsilon\sqrt n\rfloor\) takes each value at most \(O_\epsilon(\sqrt N)\) times. A positive upper fraction of \(i\)'s therefore inherit \(K_i\ll_\epsilon i^2\). The fixed-source theorem also gives \(K_i<\infty\) for every \(i\) almost surely, by absolute continuity on its prescribed trunk cylinder, or by shifting the arbitrarily large good rectangles at \(a\).

At each prescribed \(k_i=\lfloor K i^2\rfloor\), for all sufficiently large absolute \(K\), the full rectangle at \(y_i\) has probability bounded below away from zero in the moving law as \(i\to\infty\). Use the positive lower limit of fixed-root rectangle probabilities at \(a\) for \(n=k_i-i\), the same trunk shift, and the probability \(d(a)/d(y_i)\) of copying that particular trunk. For a lower bound independent of the chosen component, copy instead to a fixed later \(y_b\), apply the root-independent limiting lower bound there, and then send \(b\) to infinity; \(d(y_b)/d(y_i)\) tends to one in those successive limits. This is a positive success probability at an individual scale, and (8) is a pathwise lower-limit exponent. Neither assertion gives an upper bound on the first rectangle at *every* later \(y_i\).

PR222 previously obtained a quadratic Brownian first-upward time on specially selected escape records for the **sampled native path's own imbalance**. Here (6) constrains existence of any nearby rounded integer hitting an arbitrary spine site with the specified count, even when its word differs completely from the sampled ray. The matching upper uses the true fixed-source calendars. A uniform finite-root donor lower bound, without a moving natural residual, does not impose this same event. These conclusions remain consistent with an escaping component.
