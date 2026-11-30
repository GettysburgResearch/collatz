# A fixed cycle is superlogarithmically separated from a disjoint ordinary inverse tree

**PROPOSED written theorem.** Use the shortcut map on positive integers, with even branch \(n/2\) and odd branch \((3n+1)/2\). Fix a positive integer cycle \(C\) of period \(P\), with \(q>0\) odd departures. Fix a starting phase. If a positive target \(b\) is outside the cycle, let \(D_b(N)\) be the least Levenshtein distance between the first \(N\) cycle parity symbols and the word of any ordinary positive path ending at \(b\). The comparison source and its depth may both change with \(N\). Then
\[
                 D_b(N)/\log(N+2)\longrightarrow\infty.                 \tag{1}
\]
The same conclusion holds after a fixed preperiod entering this cycle, by adding the bounded preperiod cost. Repetition is allowed on either arm.

With the escaping record bound of PR224, ordinary universal convergence is consequently equivalent to the following open covering assertion, with a source-dependent constant:
\[
   \forall x\in\mathbb Z_{>0},\qquad D_1(N;x)=O_x(\log(N+2)).            \tag{2}
\]
This removes the finite coefficient restriction from PR224. Constructing the covers in (2) remains open. [PR224, frozen proof and definitions, 897d387afab16df2479220f5c77ec4cd2d6c1cd8](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_b/ORDINARY_EDIT_DISTANCE_TO_INVERSE_TREES.md)

## The two local bounds

Fix a rational cycle with positive odd denominator \(d\), period \(P\) and \(q>0\) odd departures. Clear all phases with \(d\). In an alignment of a phase segment with a positive ordinary path \(y_0,\ldots,y_m\), suppose at most \(k\) columns are edited and no aligned vertex has equal values. Write \(a\) for the number of odd departures on the ordinary arm. For every fixed \(k\) and \(0<\eta<1\),
\[
 \begin{split}
 (1-\eta)m\log2&\le\log(1+y_0)+O_{C,k,\eta}(1),\\
 (1-\eta)a\log3&\le\log(1+y_m)+O_{C,k,\eta}(1).                        \tag{3}
 \end{split}
\]
The coefficients of \(m,a\) are independent of \(k\). The additive constants can depend arbitrarily on \(k\) and are ineffective here. Both endpoints belong to the same ordinary path. For an exact match the elementary divisibilities are \(2^m\mid d(y_0-x_0)\) and \(3^a\mid d(y_m-x_{\rm end})\).

For one column put \(D=d(y-x)\), where \(x\) is the reference phase and \(y\) the current integer. Let \(\tau=1\) on an advancing ordinary column and \(0\) on a hold. Let \(z\) be its odd departure indicator, zero on a hold. If the next reference phase is \(x'\), possibly \(x\) on an insertion, then
\[
            2^\tau D'=3^z D+c,\qquad
            c=d(3^z x+z-2^\tau x').                                  \tag{4}
\]
The integer \(c\) belongs to a finite set. Matched columns have \(c=0\). On a block of ordinary length \(l\) and grade \(p\), composition gives \(2^lD'=3^pD+c_*\). A block of boundedly many columns has bounded \(c_*\).

If (3) fails, along a sequence one of its asserted additive errors tends to infinity and \(m\to\infty\). Retain a fixed number of edits. Each matching run has constant length or length tending to infinity after a subsequence extraction. Treat edits joined by constant runs as one block, fixing the bounded patterns and reference phases on a subsequence. Remove any bounded prefix through the first long matching run's start, and any bounded suffix after the last long run's end. At each end the log of one plus the ordinary height changes by a bounded amount, since a positive forward or backward step changes that quantity by a factor of at most two. Thus the violation persists. If edit blocks remain, the initial and terminal matching runs, and each run separating two blocks, tend to infinity. Their odd grades also tend to infinity by \(q>0\).

Let \(D_0,D_m\) be the trimmed differences. For each fixed edit block indexed by \(i\), let \(t_i\) be ordinary time just before the block, \(u_i\) the accumulated ordinary grade just after it, and \(c_i\) its fixed integer coefficient after composition. The identity is
\[
 A+\sum_i E_i=B,\qquad
 A=3^aD_0,\quad B=2^mD_m,\quad E_i=c_i2^{t_i}3^{a-u_i}.               \tag{5}
\]
Discard zero \(c_i\). Their possible occurrence includes legal phase changes, so nonvanishing of every individual edit coefficient is unnecessary. The endpoint differences are nonzero integers. If all \(c_i\) vanish, (5) gives both exact-match divisibilities. Otherwise \(n=1+\#\{i:c_i\ne0\}\ge2\). The gaps between successive retained \(t_i\), and between successive retained \(u_i\), tend to infinity. Also \(u_{\rm first}\to\infty\) and \(m-t_{\rm last}\to\infty\).

Use the rational \(p\)-adic Subspace Theorem with \(S=\{\infty,2,3\}\). In dimension \(n\), take as the forms at each place all but one of the \(n+1\) terms of (5). Each choice is independent on the relation hyperplane since all coefficients of its defining relation are nonzero. For the first inequality choose coordinates \((A,E_i)\), omitting \(B\) at infinity and 3, and omitting \(A\) at 2. The product of local form values is at most
\[
                   C_* |D_0|\,2^{-m}.                                  \tag{6}
\]
Indeed \(A\) occurs at infinity and 3, whose product is at most \(|D_0|\). \(B\) occurs only at 2. Each \(E_i\) occurs at all three places, with product at most \(|c_i|\). For the second inequality choose \((B,E_i)\), omitting \(A\) at infinity and 2, and omitting \(B\) at 3. The resulting product is at most
\[
                   C_* |D_m|\,3^{-a}.                                  \tag{7}
\]
Here \(A\) occurs only at 3 and \(B\) occurs at infinity and 2. The constants stay fixed on the chosen subsequence.

For a violation of the first estimate the right side of (6) is \(O(2^{-\eta m})\). For the second, (7) gives \(O(3^{-\eta a})\). The reference consumes \(m+O_k(1)\) bits of its periodic stream, and each edit changes the relative grade by at most one. Thus \(a=(q/P)m+O_{C,k}(1)\). In either case the relevant integer vector has sup norm at most \(\exp(O(m))\), since the corresponding endpoint is bounded by \(\exp(O(m))\) on a violating sequence. The product is at most a fixed negative power of the sup norm for all sufficiently large \(m\). For primitive-vector formulations divide by the common gcd \(g\). The total product scales down by \((g|g|_2|g|_3)^n\ge1\) and the required negative-power bound relaxes. The Subspace Theorem puts an infinite subsequence in one fixed proper rational linear subspace. The theorem is ineffective here. [Schlickewei's theorem in J.-H. Evertse, *The p-adic Subspace Theorem*, Theorem 1.1 with \(r=n\)](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf)

In coordinates \((A,E_i)\) no fixed rational relation can persist. In such a relation retain the last \(E_i\) with nonzero coefficient. Its 3-adic valuation is eventually strictly smaller than those of every preceding retained term, since the \(u_i\) are separated and the coefficients are fixed. It is also eventually smaller than that of the \(A\) term, by \(v_3(A)\ge a\) and \(u_{\rm first}\to\infty\). A unique smallest valuation is impossible in a zero sum. A relation supported on \(A\) alone is likewise impossible. In \((B,E_i)\) use the first retained \(E_i\), its 2-adic valuation \(t_i+v_2(c_i)\), and \(v_2(B)\ge m\). This rules out the exceptional subspaces and finishes (3).

## Blocks of fixed edit allowance

Read an alignment backwards from \(b\). Partition it into blocks of \(k\) edits each, allowing a shorter final block. At most \(s/k+1\) blocks suffice when the full edit count is \(s\) and \(k\ge1\). With \(\eta=1/2\), (3) and \(a=(q/P)m+O_{C,k}(1)\) yield on each block
\[
       m\le K\log(1+y_{\rm end})+C_k,\qquad K=2P/(q\log3).             \tag{8}
\]
A positive reverse ordinary step increases the height by a factor of at most two. Consequently, writing \(L=\log(1+y)\),
\[
        L_{\rm start}\le (1+K\log2)L_{\rm end}+C_k\log2 .              \tag{9}
\]
The multiplier \(\Lambda=1+K\log2>1\) is independent of \(k\). Starting at \(b\) and summing (8) gives total ordinary length at most \(C_{b,C,k}'\Lambda^{s/k+1}\). The reference length differs by at most \(s\). Hence
\[
        N\le s+C_{b,C,k}'\Lambda^{s/k+1}.
\]
A minimizing sequence therefore has \(s\to\infty\) with \(N\) and \(\limsup \log(N+2)/s\le(\log\Lambda)/k\). Let \(k\) grow **after** taking this limit. A comparison ending at \(b\) cannot meet the reference cycle if \(b\) lies outside it. This proves (1). Deleting a preperiod of length \(h\) changes the distance to the comparison language by at most \(h\). For an escaping source use PR224's square-root lower bound at unbounded height records. For a converging source all sufficiently long prefixes end at 1 or 2, hence have distance at most one. These exhaust positive forward trajectories and prove the equivalence (2).

## Prior work and boundaries

The fixed-block Subspace argument already appears in the project's superlogarithmic **Hamming** separation for a fixed forward source and an expanding periodic template. This includes the all-ones case. Weaver's forward periodic-dictionary theorem supplies stronger quantitative complexity bounds in its setting, including variable rational source height. His cap-five inverse theorem treats forced runs of one particular exponent in a prescribed inverse chain. Here the terminal-coordinate estimate is applied to arbitrary paths ending at a fixed \(b\), allowing insertions, deletions and uncapped inverse exponents, before minimizing over all comparison words. [Earlier forward proof, d0e7a4db0d6b147e427be45cd15746c4c43e8a85](https://github.com/GettysburgResearch/collatz/blob/d0e7a4db0d6b147e427be45cd15746c4c43e8a85/research/sparse-periodic-deviations/PROOF.md) · [Weaver, Paper 15 v2](https://rstation.ai/problems/collatz/papers/15) · [Weaver, Paper 129 v1, Theorem 2](https://rstation.ai/problems/collatz/papers/129)

The reference cycle is fixed. A changing period, denominator or growing set of reference phases requires another argument. The Subspace argument is a written proof. A nonstandard positive cycle is hypothetical, and no all-source upper covering result is inferred.
