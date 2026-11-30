# The ordinary octave clock for edit distance to paths ending at 1

**Written theorem with separate source dependencies.** Let \(n\) be uniform on the positive integers in \([X,2X)\), \(L=\log X\), \(\nu=\log2-\frac12\log3\), \(N=\lfloor\lambda L\rfloor\), and \(D(n,N)=D_1(w_N(n))\) for the positive shortcut map and all ordinary paths of arbitrary depth ending at 1. All logarithms without a subscript are natural. Put \(\alpha=\log_2 3\). Then:

1. For each \(0<\lambda<1/\nu\), there is \(c_\lambda>0\) such that \(\Pr(D(n,N)\ge c_\lambda L)\to1\). This part uses Inselmann's 2024 ordinary trajectory envelope and elementary counting. It holds with any prescribed positive endpoint in place of 1, uniformly in that endpoint.
2. For \(\lambda>1/\nu\), write \(\beta\) for the ordinary natural density of integers reaching 1, supplied here by Leen’s written minimum law. For every fixed \(0<\epsilon<1/\log\alpha\) and any real cutoffs
   \[
   1\le r_X\le(1/\log\alpha-\epsilon)\log L
   \]
   eventually, \(\Pr(D(n,N)\le r_X)\to\beta\). Under full convergence this gives \(D(n,N)\le1\) on density one for every such supercritical clock. Thus a positive part of the octave admits an actual uniformly bounded cover unconditionally on the stated sources. The unknown value of \(\beta\) matters.
3. At the same supercritical clock, full convergence is equivalent to **tightness in octave probability** of \(D(n,N)/\log L\), where tightness means \(\lim_{K\to\infty}\limsup_{X\to\infty}\Pr(D(n,N)>K\log L)=0\). If an escaping orbit exists, a positive fraction of **every** sufficiently large octave has \(D(n,N)\gg_{x,\lambda} L^{1/4}\), and a positive fraction of a sequence of octaves has \(D(n,N)\gg_\lambda\sqrt L\), with constants also allowed to depend on the chosen orbit. If a nonstandard cycle exists, a positive fraction of every sufficiently large octave has \(D(n,N)\gg\log L\log\log L\). The fractions can depend on the component. This part uses the referenced ordinary pointwise fixed-total precursor floor as well as PR224 and PR225.

The separate [random-cut first-hit theorem](SPARSE_CLOCKS_AT_AN_ORDINARY_FIRST_HIT.md) strengthens part 2 at every supercritical scale to all \(1\le r_X=o(\log L\log\log L)\), and to \(r_X=o(L^{1/4})\) in the absence of nonstandard cycles. That extension uses Weaver’s real-localized fixed-clock \(L^2\) bound and Explorer A’s new global quadratic sublevel theorem. On the escaping sector alone the \(o(L^{1/4})\) exclusion is unconditional on those source theorems.

No conclusion at \(\lambda=1/\nu\) is included in these statements.

## A suffix survives an arbitrary optimal alignment

If \(v=uw\), then \(D_b(v)\ge D_b(w)\). In an alignment of \(v\) against an actual path ending at \(b\), cut at a vertex after consuming \(u\) from the text. The remaining comparison is the suffix of that same ordinary positive path and still ends at \(b\). At most the original number of edits remain. Also \(|D_b(w_{i+1}(n))-D_b(w_i(n))|\le1\) by the ordinary edit triangle inequality. These properties are distinct: one trims a left prefix while keeping the right endpoint, and the other appends or removes one symbol on the right.

## An exponentially rare test for a short, uniformly distributed native word

Let \(M_j\) be the maximal number of length-\(j\) raw backwards paths from a positive endpoint. If the supplied endpoint is not \(2\bmod3\), only the even inverse is available. If it is \(2\bmod3\), the even inverse has residue \(1\bmod3\), so its next inverse must be even. The other child has at most \(M_{j-1}\) paths. Hence \(M_j\le M_{j-1}+M_{j-2}\) for \(j\ge2\), with \(M_0=1,M_1=2\). In particular \(M_j\le2\varphi^j\), \(\varphi=(1+\sqrt5)/2\).

Let \(F_h\) be the set of residues mod \(2^h\) whose length-\(h\) parity word has \(D_b\le\lfloor h/100\rfloor\) for a given \(b\). The length-\(h\) parity code bijects the residues with the binary words. A matched comparison word has length \(m\) within \(s=\lfloor h/100\rfloor\) of \(h\). An alignment has at most \(h+s\) columns. Given the reference word, the column count, the at most \(s\) edited positions, and their types (delete, flip, insert zero or insert one), copying all other columns recovers the text. Consequently
\[
 |F_h|\le O((h+1)^4)\varphi^{h+s}4^s {h+s\choose s}.
\]
This is deliberately an overcount. The elementary binomial upper bound yields
\[
 2^{-h}|F_h|\le e^{-\kappa h}\quad(h\ \hbox{sufficiently large})
 \tag{1}
\]
for example with \(\kappa=0.12\), uniformly in \(b\). Indeed \(\log 2-1.01\log\varphi-.01\log4-.01\log(101e)>0.13\).

## Subcritical ordinary source sampling

Choose \(0<\eta<\lambda\) so small that \(\eta\log2<1-\nu(\lambda-\eta)\). Set \(h=\lfloor\eta L\rfloor,\ t=N-h\). For each fixed small \(\delta>0\), on a set of octave probability tending to one, the actual heights satisfy for every \(i\le t\)
\[
 ne^{-\nu i}n^{-\delta}\le x_i=T^i n\le ne^{-\nu i}n^\delta.
 \tag{2}
\]
This is directly inside the simultaneous range of Inselmann, Theorem 1.1. A natural-density-one set has probability tending to one in each ordinary octave. [Inselmann, arXiv:2402.03276v3, Theorem 1.1](https://arxiv.org/abs/2402.03276v3)

Write \(x_t=A n+E_t\) with \(A=3^{Q_t(n)}2^{-t}\). For pure gains \(G(i,t)=3^{Q_t-Q_i}2^{i-t}\), positivity gives \(G(i,t)\le x_t/x_i\). The affine correction is \(E_t=\tfrac13\sum_{i<t:\,x_i\ {\rm odd}}G(i,t)\). Hence (2) implies \(0\le E_t\ll_\nu X^{2\delta}\) by the decaying sum in \(t-i\). For good inputs, taking \(\delta\) small depending on \(\lambda,\eta\), the inequalities \(A\le1\) and \(A X\ge2^h\) follow. Indeed \(x_t=X^{1-\nu(\lambda-\eta)+O(\delta)+o(1)}\), with its lower side much larger than both \(E_t\) and \(2^h\).

Discard impossible grades and union over every one of the \(O(L)\) remaining values of \(A\), and over all \(O(X^{2\delta})\) integer displacements \(d=x_t-\lfloor A n\rfloor\). For fixed such \(A,d\), each occupied integer \(\lfloor A n\rfloor\) has at most \(1+1/A\) preimages. Its range of length \(AX+O(1)\) meets at most \(AX/2^h+3\) periods modulo \(2^h\). Thus
\[
 X^{-1}\#\{n:\lfloor A n\rfloor+d\bmod2^h\in F_h\}\ll |F_h|/2^h .
\]
The bound uses \(A\le1\) and \(AX\ge2^h\). It is applied before selecting the actual orbit's grade or displacement. By (1), the total after the union tends to zero if also \(2\delta<\kappa\eta\). The untouched suffix of length \(h\) is \(w_h(x_t)\), so suffix closure proves part 1, decreasing the positive linear constant slightly for rounding. No random choice of target, conditional independence of the suffix, or distribution on large binary completions is used.

## Exact limiting basin proportion above the clock

Write \(m(n)=\min_{i\ge0}T^i n\), and let \(\tau_*(n)\) be its first date. The written inputs from Leen’s ordinary minimum law are that the minimum has a tight limiting distribution, and
\[
 \Pr\big(\tau_*(n)>(1/\nu+\delta)L\big)\longrightarrow0
 \quad\hbox{for every fixed }\delta>0 .
 \tag{3}
\]
For clarity, (3) also follows from the pre-minimum upper centered-height tightness quoted in Paper 215, §8: evaluate it at \(\tau_*\), using \(\log m(n)\ge0\). Upper-tail probability estimates for uniform integers up to \(2X\) transfer to the octave with a bounded likelihood ratio. Since \(m(n)=1\) exactly on the ordinary basin of 1, its octave probability tends to \(\beta\). [Leen, Brownian motion in Collatz orbits, Theorem 1, v2](https://doi.org/10.5281/zenodo.23269488) · [Weaver, Paper 215 v1, §8, precise upper-height tightness and minimum-law inputs](https://rstation.ai/problems/collatz/papers/215/v1)

Fix \(\lambda>1/\nu\). Except on arbitrarily small probability we may take \(m(n)\) in a fixed finite set and \(j=N-\tau_*(n)\ge c_\lambda L\), by tightness and (3). If \(m(n)=1\) the native path is already on the standard cycle and \(D(n,N)\le1\). On any attained minimum \(a>1\), its forward orbit misses 1. For a fixed such \(a\) the PR224 bound at **every date** on escape is \(\log j/\log\alpha-O_a(\log\log(j+2))\); the nonstandard cycle case has the stronger PR225 superlogarithmic lower bound, including its fixed preperiod. The whole path from \(n\) has distance at least \(D_1(w_j(a))\) by suffix closure. Since \(j\ge c_\lambda L\), all members of the fixed finite set with \(a>1\) eventually exceed the cutoff stated in part 2. Let the discarded probability tend to zero. This proves the limit, with no unproved independence between arrival date and minimum. [PR224 at 897d387afab16df2479220f5c77ec4cd2d6c1cd8, all-date escape estimate](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_b/ORDINARY_EDIT_DISTANCE_TO_INVERSE_TREES.md) · [PR225 at bdcaaa01525a00fa1b07e5758eb42dbe7867e597, quantitative cycle separation](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/QUANTITATIVE_INVERSE_PERIODIC_PIECES.md)

## A narrow ordinary precursor clock and escape records

For each fixed positive ternary-unit target \(y\) and every fixed \(\zeta>0\), all sufficiently large octaves have a positive fraction \(p_{y,\zeta}\) of starts with a real visit to \(y\) at a clock \(j\) satisfying
\[
 |j-L/\nu|\le \zeta\sqrt L . \tag{4}
\]
Here the narrowness is arbitrary but fixed. It follows by retaining a shorter interval of grades in the **ordinary** proof of the short multiplicative window in PR225, without the prime or cofactor transfer. We spell out this restriction since a bound with one large unspecified clock constant would not give the result for an arbitrarily small gap \(\lambda-1/\nu\).

Choose the fixed nonperiodic odd unit \(z\ge4F\) mapping to \(y\) in \(e_0\) raw steps as in that proof. Put \(L_0=\log_2(2X/z)\), \(h_*=L_0/(2-\alpha)\). For each integer \(k\) with \(|k-h_*|\le c\sqrt L\) set \(s_k=\lfloor L_0+\alpha k\rfloor\). Choose \(c>0\) small enough (depending on \(\zeta\)) so that \(|s_k-2k|\le\sqrt k\) and \(|s_k+e_0-L/\nu|\le\zeta\sqrt L\) for all these \(k\) eventually. This uses \(2h_*=L/\nu+O_y(1)\). Keep the \(k\) with fractional part of \(L_0+\alpha k\) in \([1/8,3/8]\). The fixed irrational rotation has a positive asymptotic frequency on intervals of length \(2c\sqrt L+O(1)\), uniformly in the initial phase. The pointwise fixed-total atom floor at modulus one in PR225's argument gives \(\gg_y X/\sqrt L\) distinct odd positive sources in \([1.05X,1.95X]\) per retained \(k\), reaching \(z\) in exactly \(s_k\) raw steps and \(k\) odd-to-odd steps. Different \(k\) cannot count the same source since \(z\) is nonperiodic. Summing \(\gg_c\sqrt L\) such slices proves (4). The clocks are for actual visits; no first-visit or independence condition is required here. [PR225, short multiplicative window, exact pin](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_c/TARGET_UNIFORM_PRIME_PREDECESSORS.md) · [PR215, pointwise fixed-total floor (4)–(5)](https://github.com/GettysburgResearch/collatz/blob/8a50018b6a861e810b18512fdd59aaf45214bba1/research/astra-nine-hour-20261128/machinery/ARITHMETIC_PROGRESSION_FLOOR.md)

If a positive escaping orbit exists, fix a ternary unit \(y\) on it. Along record dates \(t_i\to\infty\) of this fixed tail, PR224 gives \(D_1(w_{t_i}(y))\ge c\sqrt{t_i}\) for a fixed \(c>0\). Set \(L_i=t_i/(\lambda-1/\nu)\), \(X_i=e^{L_i}\). Replacing \(X_i\) by its integer part if desired makes a vanishing clock error. At the positive mass of starts in (4) one has \(|N-j-t_i|\le\zeta\sqrt{L_i}+O(1)\). Choose \(\zeta<c\sqrt{\lambda-1/\nu}/3\). Lipschitzness in the terminal date and suffix closure give the asserted square-root separation on this positive fraction of each selected octave.

At **every** large octave, the retained grades in the proof of (4) provide at least \(c_1\sqrt L\) distinct arrival dates \(j_k=s_k+e_0\), each realized by at least \(c_2X/\sqrt L\) distinct ordinary precursors of \(y\) in this octave. Here \(s_k\) strictly increases with \(k\), since \(\alpha>1\), and the entire families of sources are mutually disjoint by the nonperiodicity of \(z\). At a supercritical clock all \(N-j_k\) are positive. [Explorer A's global quadratic sublevel theorem](../explorer_a/GLOBAL_EDIT_SUBLEVEL_COUNTS.md) bounds the number of these residual dates with \(D_1(w_{N-j_k}(y))\le s\) by \(C_y(s+1)^2\) because \(y\) escapes. Take \(s=\lfloor c_3L^{1/4}\rfloor\) with \(c_3\) small enough that at least half the dates remain for all large \(L\). Suffix closure and their disjoint precursor counts now give
\[
 \liminf_{X\to\infty}\Pr\big(D(n,\lfloor\lambda\log X\rfloor)\ge c_3(\log X)^{1/4}\big)>0.
\]
This conclusion uses a **lower** floor on genuine integer antecedents at individual exact clocks. It requires no local central limit upper bound on the distribution of a first-minimum date.

If instead a nonstandard positive cycle exists, choose a ternary-unit state \(y\) on it. Formula (4) with any fixed \(\zeta>0\) leaves \(N-j\asymp_\lambda L\) on a positive fraction of every sufficiently large octave. PR225's all-date cycle estimate and suffix closure give the claimed lower order there. Every nonconvergent positive source either escapes or eventually cycles. Under full convergence part 2 and (3) give \(D\le1\) in probability in the sense \(\Pr(D\le1)\to1\). This proves part 3.

**Open input.** None of these directions proves the required tightness above the clock. The unconditional sharp lower order before the clock also prevents extending such a criterion to every shorter observation time. PR226 has an earlier density-one, single-clock criterion for an exact additive representation count. Here the statistic is the ordinary edit distance to an actual terminal tree, and the positive-density visibility uses its suffix closure. [PR226, additive criterion at its frozen head](https://github.com/GettysburgResearch/collatz/blob/659b2cd58306ef98ba78571a73402f7da55d4107/research/astra-unbounded-20261130/explorer_c/EXACT_DATE_RETURN_RATE_RECOGNIZES_THE_ORDINARY_FATE.md).

**Finite formalization.** `InverseWordCount.lean` proves the Fibonacci upper bound for the inverse tree at every depth in Lean 4.36.0 with Std. The checked theorem counts actual positive inverse words from each root. Its proof splits the children by their actual branching condition. The analytic clock estimates and asymptotic entropy estimate above remain written proofs. The compiler and axiom report is in `reports/edit-cover-20261130/explorer_b/inverse-word-count-lean.txt`.
