# Two critical traces of finite ordinary parity permutations

**Priority correction:** the component-spectrum and harmonic-renormalization mechanisms have direct earlier project sources. The [all-branch priority audit](../../../reports/astra-open-range-20261130/PRIORITY_AUDIT.md) separates the current clock-specific formulas from those prior results.

**Proposed written theorem, 2026-11-30.** Both observables below sum over every fair binary word at one finite raw shortcut depth. The first has a limiting linear slope that detects positive escape. The second has a limiting quadratic coefficient that attains its explicit upper endpoint exactly when every positive source reaches 1. Directly estimating either coefficient from its finite word law remains OPEN.

Use natural logarithms. Put \(\chi=\log 2-\tfrac12\log3>0\). For a word \(w\) of length \(t\), let \(q\) be its number of ones, \(M=3^q\), and \(u\in[1,2^t]\) its least positive binary source. The binary parity bijection makes \(u\) uniform when \(w\) is fair. Let \(v\) be the least positive member of the ternary output class modulo \(M\) of this word. Set
\[
             X_w=u2^{-t},\qquad Y_w=v/M.
\]
These use the positive representative even in the modulus-one case. If \(j\) indexes the word from zero and \(q_{j+1}\) counts the ones through position \(j\), define its positive real offset
\[
         S_w=\sum_{j:w_j=1}2^j3^{-q_{j+1}}.
\]
The integer \(u\) is the positive representative of \(-S_w\bmod2^t\), where the odd denominator is a binary unit. The identities
\[
      v=T^t u,\qquad Y_w=X_w+2^{-t}S_w,\qquad
      X_w/Y_w=R_t(u)=\prod_{j<t:T^ju\ {\rm odd}}\frac{3T^ju}{3T^ju+1}       \tag{1}
\]
are exact. Indeed the affine word gives \(T^t u=M2^{-t}(u+S_w)>0\). The same word at \(u-2^t\le0\) gives \(T^t u-M\le0\), since all nonpositive integer orbits stay nonpositive. This proves the no-wrap upper bound \(v\le M\), including the all-even word. In particular the two real coordinates in (1) are ordered on every word.

## The harmonic discrepancy

Let \(h_t=L_1^t1\) with the raw ternary operator from [the Green note](ORDINARY_TERNARY_GREEN_DIAGONAL.md). This function is periodic on ordinary integers with period dividing \(3^t\) and has Haar mean one. At each word its contribution is \(2^{-t}M1_{n\equiv v\; (M)}\). The limit
\[
          D_t=\lim_{N\to\infty}\sum_{n=1}^N\frac{h_t(n)-1}{n}
\]
exists by periodicity. For \(0<z\le1\) put
\[
       K(z)=\frac1z+\sum_{j\ge1}\left(\frac1{j+z}-\frac1j\right),
       \qquad -1\le K(z)-1/z\le0 .
\]
The bound follows by comparison to \(\sum_{j\ge1}1/(j(j+1))\). Summing each arithmetic progression gives
\[
       D_t=\mathbb E_w[K(Y_w)-q\log3]
          =\sum_{u\le2^t}\frac{R_t(u)}u-\tfrac12t\log3+O(1).             \tag{2}
\]
For example, the progression with normalized density \(M1_{n\equiv v}\) gives harmonic sum \(\log(N/M)+\gamma+K(v/M)+o(1)\) when \(M\) is fixed. The last equality uses \(\mathbb E q=t/2\) and (1). The absolute error in (2) is at most one.

There is also an exact finite-depth difference
\[
    D_{t+1}-D_t=\chi-\sum_{n\ {\rm odd}\ge1}\frac{h_t(n)}{n(3n+1)} .    \tag{3}
\]
In \(\sum_{v\le N}h_{t+1}(v)/v\) the even inverse contributions give \(h_t(n)/n\) on even \(n\le 2N\). The odd contributions give \(h_t(n)/(n+1/3)\) on odd \(n\le(2N-1)/3\). Subtract the original sum through \(N\). Periodicity with odd period implies that the even and odd progressions have the same mean one for \(h_t\). The two boundary terms therefore tend to \(\tfrac12\log 2-\tfrac12\log(3/2)=\chi\). The absolutely summable interior difference is the loss in (3).

Define \(F(u)=\lim_tR_t(u)\). It vanishes on periodic basins, and is positive on all escaping orbits by distinct-positive-orbit reciprocal summability. Its natural mean \(\bar F\) exists by the physical survival-mark law. The inputs on this mean and on octave clocks are given below. Then
\[
                     \lim_{t\to\infty}D_t/t=\chi\bar F.                 \tag{4}
\]
Consequently \(D_t=o(t)\) is equivalent to the absence of positive escape. A single escaping component has positive native density and hence positive mean survival. To justify the last implication directly, every escaping source has the uniform survival floor on a simple orbit, and every escaping component contains a ternary unit to which the positive predecessor floor applies. Equations (3)–(4) also evaluate the Cesàro limit of the absolutely convergent time-slice losses as \(\chi(1-\bar F)\).

## A logarithmic trace detecting all nonstandard components

Let \(L(u)=\lim_t-t^{-1}\log R_t(u)\). For a periodic basin this is the mean logarithmic loss per raw period. It is zero for an escaping source, since the first \(t\) distinct positive inputs have reciprocal sum at most \(1+\log t\) even without the stronger summability theorem. Write \(\bar L\) for its natural mean. It exists because \(L\) is bounded and all its level sets are invariant, so the theorem on densities of invariant labels applies by finite quantization. On the 1–2 cycle \(L=\frac12\log(4/3)=\chi\). On every other positive cycle each odd input is at least 3, hence the per-raw-step mean is at most \(\log(10/9)<\chi\). Thus \(0\le L\le\chi\), with a uniform gap on the full nonstandard sector.

The following observable is fully specified at finite word length:
\[
   A_t=\mathbb E_w\!\left[\frac{1}{X_w}\log\frac{Y_w}{X_w}\right]
      =\sum_{u\le 2^t}\frac1u\log(1+S_w/u).
\]
It satisfies
\[
              \boxed{\ \lim_{t\to\infty}\frac{A_t}{t^2}
                       =\frac{\chi\bar L}{2}\le\frac{\chi^2}{2}.\ }     \tag{5}
\]
Equality is equivalent to the full ordinary positive Collatz conjecture. Indeed if one ordinary source fails to reach 1, its component contains a ternary unit with positive predecessor density. The uniform gap on that component forces \(\bar L<\chi\). Conversely convergence gives \(L=\chi\) everywhere. The use of positive, ordered source representatives in (1) is essential.

## Proof of the two scaling limits

Let \(m(u)\) be the smallest state ever attained and \(\tau(u)\) its first date. For \(u\) drawn from an octave at scale \(Z\to\infty\), \(m(u)\) is tight and \(\tau(u)/\log u\to1/\chi\) in probability. For any fixed \(0<s<1\), the first date of reaching \(u^{1-s}\) or the global minimum, whichever comes first, divided by \(\log u\) tends in probability to \(s/\chi\). These are direct weaker consequences of the published shortcut first-passage law. The statements transfer to the logarithmic probability weights proportional to \(1/u\) on each octave by bounded likelihood ratio. A bounded function with natural mean has the same limiting logarithmically weighted octave mean by partial summation.

In a sequence of octaves with \(\log Z/t\to c\in(0,\log2)\), and \(c>\chi\), choose \(s\in(\chi/c,1)\). With probability tending to one, the first \(t\) states are above \(u^{1-s}\). The logarithmic correction is at most \(t/(3u^{1-s})\), so the mean of \(R_t\) tends to one. For \(0<c<\chi\), with probability tending to one the minimum occurred before \((1-\delta)t\) for some \(\delta>0\). Restrict to \(m(u)\le M\). For all of these finitely many terminal sources \(r\), uniformly at \(j\ge\delta t\), \(R_j(r)-F(r)\to0\). Multiplying by the preminimum correction, which is at most one, gives \(R_t(u)-F(u)\to0\) in probability after removing the tightness truncation. Thus the mean tends to \(\bar F\).

For (5) the preminimum log loss through any \(j\le\min(t,\tau)\) is \(O(\log(2+t))\), because this segment has distinct positive inputs. For bounded \(r=m(u)\), uniformly over \(0\le i\le t\),
\[
           -\log R_i(r)=iL(r)+o_M(t).
\]
This follows from the defining limit for each of the finitely many \(r\); small \(i\) cost \(o(t)\) as well. Consequently \(-t^{-1}\log R_t(u)\) differs in octave mean from \((1-\tau(u)/t)_+L(u)\) by \(o(1)\), first at fixed \(M\) on the retained set and then by tightness. Both observables are bounded uniformly, since each log loss costs at most \(\log(4/3)\). The first-minimum clock yields octave limit \((1-c/\chi)_+\bar L\).

Finally divide \([1,2^t]\) into the \(t\) dyadic octaves. Each has harmonic mass \(\log2+o(1)\) at large scale. The preceding octave limits hold on every sequence with \(\log Z/t\to c\) at an interior continuity point. The scales near zero, \(\chi\) and \(\log2\) have arbitrarily small total logarithmic width. Boundedness and an ordinary Riemann sum give
\[
 \begin{split}
 t^{-1}\sum_{u\le2^t}R_t(u)/u &\longrightarrow
                \log2-\chi+\chi\bar F,\\
 t^{-2} A_t &\longrightarrow
                \bar L\int_0^\chi(1-c/\chi)\,dc=\chi\bar L/2.
 \end{split}
\]
This proves (4) and (5). In particular (5) does not assume any positive minimum-time moment or logarithmic survival law for each fixed seed.

## Sources and open arithmetic step

The shortcut first-passage clock and the invariant-set density theorem are from [David Leen, *Brownian motion in Collatz orbits*, v2](https://doi.org/10.5281/zenodo.23269488), Theorem 1 (Fate–clock invariance principle, source label `thm:main`) and Theorem 2 (Invariant sets, `thm:invariant`), with \(\mu=2/\log(4/3)\). The first gives the all-positive dyadic octave version used here by subtracting the counting measures through \(Z\) and \(2Z\), since the normalized process is defined for each individual integer. The level sets of \(L\) are invariant for the ordinary map as well, since an extra halving leaves the limiting loss rate unchanged. The [prior real-fibre theorem, physical survival section](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_REAL_FIBRE_DIMENSION.md) gives the limiting natural law of \(F\). Strict positivity on simple forward paths uses [Weaver 28 v3](https://rstation.ai/problems/collatz/papers/28/v3), and the absolute precursor density floor is [Wren 10 v3](https://rstation.ai/problems/collatz/papers/10/v3). [The earlier fair-weight finite rows](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-infinite-descent-20261127/escape/FAIR_CLOCK_DIFFUSION.md) use a supremum over first-visit grades and dates, a different physical statistic. No analytic limit here has been Lean checked.

A sufficient direct lower bound for (5) is \(A_t\ge(\chi^2/2-o(1))t^2\). A fair independent word has \(S_w=\exp((\chi+o(1))t)\) in probability: its running exponent has the ordinary strong law with positive drift, and a one occurs at \(t-o(t)\) with probability tending to one. This does not bound the expression in (5). Its main harmonic mass comes from sources \(u\le\exp((\chi-o(1))t)\), an exponentially small proportion of words whose positive representatives are fixed by that same word. The real inequality \(Y_w\ge\max(X_w,3^{-q})\) gives a candidate lower bound, but binomial concentration of \(q\) under uniform words cannot be applied after that singular reweighting. Controlling this joint lower tail, or finding another route to the endpoint, remains OPEN.
