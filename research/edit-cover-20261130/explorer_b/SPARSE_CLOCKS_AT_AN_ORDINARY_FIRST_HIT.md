# A sparse set of clocks misses an ordinary first hit

**Written theorem, using one external analytic estimate.** Fix \(0<\gamma<1\). Choose an arbitrary set \(A_X\subset[1,X^\gamma]\) of positive integers. For each \(y\in A_X\), choose any set \(E_X(y)\subset\mathbb Z\) of at most \(h_X=o(\sqrt{\log X})\) integers. Let \(n\) be uniform in the positive integer octave \([X,2X)\), let \(J\) be the first shortcut tick with \(T^J n\in A_X\), with \(J=\infty\) on failure. Then, uniformly in all the prescribed sets,
\[
 \Pr\{J<\infty,\ J\in E_X(T^J n)\}\longrightarrow 0.                 \tag{1}
\]
The target set may move and the sparse prediction may depend on the *actual* first-landing site. In particular the times can be selected separately for each supplied integer. No law for the fate of the source or for the target set is assumed in (1).

The \(\sqrt{\log X}\) scale in (1) cannot be enlarged to a sufficiently wide constant multiple in general. The [ordinary precursor floor at narrow clocks](ORDINARY_EDIT_CLOCK_TRANSITION.md) gives positive mass for a fixed target in that many consecutive ticks, by reaching a fixed nonperiodic precursor and then taking a bounded final arm. To ensure this is the **first** visit to the target, use the common first-entry construction in [the critical-clock note](CRITICAL_CLOCK_EDIT_POPULATIONS.md), for instance with target \(2\) and bounded terminal barrier \(2\).

## A random cut on the original integer path

Write \(L=\log X\). First take odd sources. Write \(U(m)=(3m+1)/2^{v_2(3m+1)}\) for odd \(m\). Uniformly and independently choose an integer
\[
 k\in {\cal K}=[aL,bL]\cap\mathbb Z,\qquad 0<a<b,\qquad 4b\log2<1-\gamma .
\]
Let \(s\) be the sum of the first \(k\) actual valuations and \(v=U^k n\). We prove
\[
 \sup_{\# B_X(v)\le h_X}\Pr\{s\in B_X(v)\}=o(1),                      \tag{2}
\]
where one may give **every exact positive state** \(v\) its own list of proposed raw clocks. The allowed list depends on the state and the scale but does not receive the independently selected depth \(k\). The estimate fails without that distinction: at fixed \(k\), the endpoint size itself locates \(s\) up to a bounded number of values in an octave.

Let \(e_1,\ldots,e_k\) be the valuations in reverse order and
\[
 D_i=\sum_{j\le i}e_j,\qquad B_k=\sum_{i=1}^k 3^{i-1}2^{-D_i}.
\]
The exact affine relation is \(n=2^s3^{-k}(v-B_k)\); integrality forces \(v\equiv B_k\bmod 3^k\). For a specified \(v,k,s\), each admissible word gives at most one \(n\). In the comparison model the \(e_j\) are independent positive geometric variables of mass \(2^{-e}\), so each word with total \(s\) has probability \(2^{-s}\). Write \(\pi_k(s)=\Pr(D_k=s)\) in this model.

Fix constants \(C,B\ge1\). Discard \(s>4k\), \(|s-2k|>C\sqrt k\), and \(B_k>B\). For each \(k\) their union under the actual octave law has probability bounded by
\[
 O(C^{-2}+B^{-1/2})+o(1),
\]
uniformly in \(k\in{\cal K}\). Indeed the initial odd valuations under odd binary Haar measure are independent geometrics; reversing a fixed number preserves their joint law. Their total has variance \(2k\). Subadditivity and independence bound \(\mathbb E B_k^{1/2}\) by a constant times \(\sum_{i\ge1}\rho^i<\infty\), where \(\rho=\sqrt3/(2^{3/2}-1)<1\). The event \(s>4k\), and every test of the retained gaps on \(s\le4k\), is decided by \(4k+1\) native binary digits. Uniform odd sources in the octave approximate this finite binary Haar law in total variation to \(O(2^{4k+1}/X)=o(1)\).

On \(s\le4k\), the contributing endpoints lie in
\[
 I_{k,s}=[V_{k,s},3V_{k,s}],\qquad V_{k,s}=3^kX/2^s.
\]
Indeed \(v=3^k2^{-s}n+B_k\), \(0<B_k<3^k\), and \(2^s\le X\). Two elementary counting facts drive the argument. For fixed \(v,s\), at most two integer depths \(k\) give \(v\in I_{k,s}\). On this interval \(V_{k,s}^{-1}\le3/v\). Across all retained pairs, the endpoints lie between \(X^\gamma\) and \(X^{O(1)}\).

Consider the finite nonnegative comparison measure
\[
 \mu(k,s,v)=|{\cal K}|^{-1}\pi_k(s)V_{k,s}^{-1}\mathbf1_{v\in I_{k,s}}
\]
on all integer endpoints, keeping only the retained central totals. Its total mass is bounded by an absolute constant. The elementary negative-binomial local bound \(\sup_s\pi_k(s)\ll k^{-1/2}\) follows from \(\pi_k(s)=2^{-s}{s-1\choose k-1}\) and the central binomial bound. The two facts about the interval give
\[
 \mu\{s\in B_X(v)\}\ \ll\
 \frac{h_X}{|{\cal K}|\sqrt L}
 \sum_{X^\gamma\le v\le X^{O(1)}}v^{-1}
 \ \ll_{a,b,\gamma}\frac{h_X}{\sqrt L}.                               \tag{3}
\]

## Comparing actual paths on every endpoint residue

Use full ternary Haar probability and its normalized finite quotients. At a central total let
\[
 G_{k,s}(z)=3^k\Pr(B_k\le B,\ B_k\equiv z\bmod3^k\mid D_k=s).
\]
Weaver’s real-localized central-slice theorem gives
\(\|G_{k,s}\|_2\le C_C(1+B)^{1/2}\), uniformly in \(k,s\). In that theorem the stationary ternary offset \(Z\) agrees mod \(3^k\) with \(B_k\). This is the only outside Collatz analytic input in (1). [Weaver, Paper 9 v2, Appendix C, Theorem 18 (C2)](https://rstation.ai/problems/collatz/papers/9/v2)

The elementary full-period count on \(I_{k,s}\) shows
\[
 V_{k,s}^{-1}\sum_{v\in I_{k,s}}G_{k,s}(v)^2
 \le (2+2^s/X)\|G_{k,s}\|_2^2\ll_C 1+B .
\]
Each residue occurs at most \(2V_{k,s}/3^k+1\) times. Hence the \(L^2(\mu)\) norm of the function \((k,s,v)\mapsto G_{k,s}(v)\) is uniformly bounded with \(B,C\) fixed. The retained physical probability at a specified \((k,s,v)\) is bounded by a constant times \(\mu(k,s,v)G_{k,s}(v)\), since the number of eligible words is \(2^s\pi_k(s)3^{-k}G_{k,s}(v)\) and the odd source octave has order \(X\) elements. Cauchy–Schwarz and (3) bound the retained prediction probability by
\[
 O_{B,C,a,b,\gamma}\big((h_X/\sqrt L)^{1/2}\big).
\]
Take the upper limit in \(X\), then send \(B,C\) to infinity. This proves (2). The proof used the full-period comparison in a macroscopic interval before the terminal rule was applied. It does not require a uniform pointwise upper bound on the ternary atom at a specified root.

Through a retained cut all native states are at least \(X/2^{4k}>X^\gamma\), so any first hit occurs after the cut. From \(v\), the future landing site \(y(v)\) and remaining first-hit time \(j(v)\) are deterministic when finite. Set \(B_X(v)=E_X(y(v))-j(v)\), or use the empty set on failure. Thus (2) proves (1) for odd starts. For the full octave condition on the initial valuation \(d=v_2(n)\). Each fixed \(d\) gives an odd octave at \(X'=X/2^d\); absorb any fixed factor in the target-height bound by increasing \(\gamma\) slightly. For all large \(X\) these initial halvings exceed the target barrier, and their clock just translates the predictions by \(d\). Finally let the fixed cutoff on \(d\) grow, since \(\Pr(d>D)=O(2^{-D}+X^{-1})\). This proves (1).

## The fixed ordinary escaping tails in a supercritical octave

Put \(\nu=\log2-\frac12\log3\), fix \(\lambda>1/\nu\), and set \(N=\lfloor\lambda\log X\rfloor\). Let \(D(n,N)\) be ordinary edit distance to the full positive tree ending at 1. Under the external minimum law and clock envelope specified in [the octave note](ORDINARY_EDIT_CLOCK_TRANSITION.md), the following conclusions hold at **every sufficiently large octave in the limiting statements**.

* For **every** \(1\le r_X=o((\log X)^{1/4})\),
\[
 \Pr\big(D(n,N)\le r_X,\ \text{the ordinary orbit of }n\text{ escapes}\big)\longrightarrow0 .
\]
* Write \(\beta\) for the natural density of the basin of 1. For every \(1\le r_X=o(\log\log X\cdot\log\log\log X)\),
\[
 \Pr(D(n,N)\le r_X)\longrightarrow\beta .
\]
If no nonstandard positive cycle exists, the same limit holds for \(r_X=o((\log X)^{1/4})\).

To prove the first assertion, discard arbitrarily small mass so that the actual first global minimum \(y\) belongs to a fixed finite set and its first date \(J_y\) leaves \(N-J_y\ge c_\lambda L\). This uses exactly the ordinary source and clock statement in the octave note. If \(y\) escapes, [Explorer A’s global sublevel bound](../explorer_a/GLOBAL_EDIT_SUBLEVEL_COUNTS.md) gives
\[
 \#\{t\ge0:D(y,t)\le r_X\}\ll_y(1+r_X)^2=o(\sqrt L).
\]
A cheap comparison for the full word forces its native suffix starting at this true first visit to be equally cheap. Hence \(J_y\) belongs to \(N-\{t:D(y,t)\le r_X\}\), a permitted sparse list in (1) for the singleton target \(y\). Sum over the finitely many minima and release the discarded mass. On a fixed nonstandard eventually periodic minimum, [PR225’s all-date lower bound](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/QUANTITATIVE_INVERSE_PERIODIC_PIECES.md) excludes all \(o(\log L\log\log L)\) cutoffs on the long native suffix. On the standard basin the source has already reached 1 with probability tending to its basin density, and \(D\le1\). This proves both assertions.

**Open positive input.** The clock dispersion measures an entire fixed escaping population if one exists. It does not prove that this population is empty or that every fixed source has a cheap comparison.

**Finite formalization.** `RandomCutDepth.lean` derives the physical interval from a finite sequence of actual odd-edge identities and proves that a prescribed raw clock and endpoint allow at most two consecutive depths, including equality at a shell boundary. Lean 4.36.0 compiled these results locally; the axiom readout is in `reports/edit-cover-20261130/explorer_b/random-cut-depth-lean.txt`. The comparison of measures and the quoted analytic estimate are outside this finite formalization.
