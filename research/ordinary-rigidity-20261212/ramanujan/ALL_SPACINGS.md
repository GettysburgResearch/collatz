# Removing all arithmetic restrictions on the spacing for invariant marks

**PROPOSED. Written theorem using the inputs of [PROGRESSIONS.md](PROGRESSIONS.md).** In particular we use the extra-trit estimate of Weaver–Wren as recorded in [PR225, equation (2)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md). We do **not** need the Subspace Theorem in this extension.

Fix \(C<\infty\), let \(V\) tend to infinity through integers, and use any real \(1\le a\le V^C\). Suppose \(|f|\le1\) has ordinary mean \(d\) and satisfies \(f(Tx)=f(x)\) for every integer \(x>M\). The mean exists in particular for a complete bounded invariant by [PR215, (4) with trivial twists](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase5/NATIVE_MELLIN_RIGIDITY.md). Write
\[
 U_{a,V}(z)=\frac1V\sum_{V\le v<2V} f(\lfloor a(v+z)\rfloor),
 \qquad 0\le z<1.
\]
Then
\[
           \boxed{\quad\sup_{1\le a\le V^C}\|U_{a,V}-d\|_{L^2[0,1]}\to0.\quad}       \tag{1}
\]
For an integer \(a\), this integrates over every residue with its exact equal weight. In particular there is no exception for even, prime, or highly composite spacings. The conclusion is in mean square, not uniform in the **residue**. The proof specifically uses invariance and the existence of the common ordinary mean when removing powers of two.

## A short descent when the Fourier points separate

Put \(L=\log V\), and fix a small \(0<\tau<1/8\). Use \(t=\lfloor\tau L\rfloor\), \(\beta=c_*\tau/4\), \(H=V^\beta\), with \(c_*=\nu/4\) as in PROGRESSIONS. Say the spacing is separated if the numbers \(2^t l/a\bmod1\) for integers \(|l|<a/2\) have pairwise distances at least
\[
                              2^t V^{-1+\tau}/a.                         \tag{2}
\]
Every **odd integer** spacing is separated, since distinct points then have distance at least \(1/a\).

Let \(E_V(a)=\|U_{a,V}-d\|_2\). Uniformly in separated \(1\le a\le V^C\), we have
\[
 \begin{aligned}
 a\le H &: \qquad E_V(a)=o(1),\\
 a> H &: \qquad E_V(a)\le o(1)
          +\sup_{1\le b\le a/\sqrt H} E_V(b).                              \tag{3}
 \end{aligned}
\]
Here and below the little-oh may depend on \(f,C,\tau\). For (3), only the direct implication of (2) for the large sieve in [PROGRESSIONS, §2](PROGRESSIONS.md#2-dispersion-at-the-spacings-used-by-renewal) is needed. The off-diagonal row sum divided by the diagonal is \(O(V^{-\tau}\log(2+a))\). All the remaining estimates in that section, including (7), apply to real \(a\). The circle mean of \(U_{a,V}\) differs from \(d\) by \(o(1)\) uniformly, as it integrates the ordinary mark over \([aV,2aV)\). This proves the first case. For the second case use (10) there and **one** width descent as in §3, stopping the width when it first reaches \(\sqrt H\) or below. With the time capped at \(\lceil L\rceil\) the probability of failing to cross is exponentially small by the negative drift \(-\nu\), since \(\beta/2<\nu\). On success the new spacing lies in \([a/(2\sqrt H),a/\sqrt H]\). The mark stays the same and subtraction of the constant \(d\) commutes with all the probability averages. This proves (3) without any separation assumption on the new spacing.

## A binary prefix does not concentrate on thin ternary rows

Here is the uniform integrability needed at even spacings. Let \(P\) be uniform on \(0,\ldots,2^u-1\), set \(G=Q_u(P)\), and let \(B\) be the residue of \(T^u P\) modulo \(3^G\). As \(u\to\infty\), for sets \(A_g\subset\mathbb Z/3^g\mathbb Z\),
\[
              \max_g |A_g|3^{-g}=o(1)
               \quad\Longrightarrow\quad \Pr(B\in A_G)=o(1).             \tag{4}
\]
It suffices that the hypothesis hold on every fixed central window \(|g-u/2|\le R\sqrt u\), by the binomial tail.

The binary word of \(P\) is fair. Extend its **reversal** by independent fair bits. The positions of ones, numbered from one, are \(S_j\) with independent positive geometric gaps of probabilities \(2^{-e}\). Put
\[
        Z_N=\sum_{j=1}^N 3^{j-1}2^{-S_j},\qquad
        W_N(z)=3^N\Pr(Z_N\equiv z\bmod3^N).
\]
Then \(G=\#\{j:S_j\le u\}\) and \(B=Z_G\bmod3^G\) by the exact affine identity.

First, \(W_N\) as functions on normalized ternary Haar space are uniformly integrable. Indeed the extra-trit theorem with just one extra digit bounds the sum-norm cost of replacing \(Z_N\bmod3^{N+1}\) by a uniform lift of its residue modulo \(3^N\), retaining \(S_N\), by \(O(N^{-3})\). Add the next term \(3^N2^{-S_N-e}\) using an independent geometric gap \(e\). It preserves uniformity of the top trit. Consequently \(\|W_{N+1}-W_N\|_1=O(N^{-3})\), proving \(L^1\) convergence. In particular if \(0\le h\le1\) and \(\int h\le x\), then \(\sup_N\int W_N h\le\omega(x)\) for some \(\omega(x)\to0\) as \(x\downarrow0\).

Fix \(R\) and choose \(N=\lfloor(1/2-c)u\rfloor\) with \(c>0\) so small that for every central \(g\) and large \(u\), \(0\le g-N\le\delta_3 N\) in the same extra-depth estimate with accuracy exponent three. For this \(g\) replace \(Z_N\bmod3^g\) by a uniform lift of its first \(N\) trits, retaining \(S_N\), and continue with independent bits after \(S_N\). The probability cost is \(O(u^{-3})\) at that \(g\). On \(G=g\) the extra contributions to \(Z_g\) preserve the uniform lift, conditional on \(S_N\), the first \(N\) trits and the continuation bits. Thus membership has conditional probability
\[
 h_g(z)=3^{N-g}\#\{b\in A_g:b\equiv z\bmod3^N\}.
\]
This function has Haar mean \(|A_g|3^{-g}\). Except with exponentially small probability \(S_N\le(1-c)u\), by the lower tail of the number of ones among the first \(\lfloor(1-c)u\rfloor\) bits. Given such \(S_N\), the probability of \(G=g\) is at most \(C_c/\sqrt u\) by the remaining binomial maximum atom. We have proved
\[
 \Pr(G=g, B\in A_g)\le
     C_c u^{-1/2}\omega(|A_g|3^{-g})+O(u^{-3}).
\]
Sum over the \(O_R(\sqrt u)\) central values, then increase \(R\). This proves (4).

## From odd spacings to arbitrary integers

Suppose \(E_V(q)\to0\) uniformly on **odd integers** \(q\le V^D\), for some fixed \(D>0\). We claim the same for all integers \(Q\le V^{D'}\), \(0<D'<D\). Write \(Q=2^u d_0\) with \(d_0\) odd. A uniform row is \(2^u b+p\), with \(0\le b<d_0\) and \(0\le p<2^u\) independent and uniform. Put \(g=Q_u(p)\), \(T^u p=B_p+3^g j_p\) as before. Then
\[
     T^u(Qv+2^u b+p) = 3^g d_0 v+3^g(b+j_p)+B_p.
\]
All original states through that date are at least \(V\), and \(0\le j_p\le1\). Up to an endpoint error \(O(1/V)\), the row mean is therefore the row mean at **odd** spacing \(q'=3^g d_0\) on row \(3^g((b+j_p)\bmod d_0)+B_p\).

If \(u\) stays bounded, every row-selection density relative to the uniform law at its \(q'\) is bounded and \(q'\le V^D\) for large \(V\). If \(u\to\infty\), restrict to each central window in (4), where \(3^g\le2^u\) eventually. For each such \(g\) average the squared discrepancy at spacing \(q'\) over the \(d_0\) possible high parts \(b\), keeping the low part fixed. The fraction of low parts where this average exceeds any fixed threshold is \(o(1)\), uniformly by the odd-spacing hypothesis and Markov's inequality. Equation (4) bounds the probability of selecting one of these low parts by \(o(1)\). Since the discrepancies are bounded, letting the threshold tend to zero and increasing the central window gives the claim. The argument applies along every sequence by passing to bounded or divergent \(u\) subsequences.

## A failed spacing test forces proximity to an integer progression after splitting

For fixed \(0<\rho<1/16\) now use \(\tau=\rho\) in (2)–(3). A failure of (2) gives integers \(1\le d_1<a\) and \(1\le m\le2^t\) such that
\[
 |d_1-ma/2^t|< V^{-1+\rho},
 \qquad a'=Q/m,\quad Q=2^t d_1,\qquad V|a-a'|\le V^{2\rho}.
\]
The nearest integer \(m=0\) is impossible since \(d_1\ge1\). We have
\[
            \|U_{a,V}-U_{a',V}\|_2\le C_1\rho^{1/4}+o(1)                 \tag{5}
\]
with \(C_1\) absolute. Indeed Jensen and integration reduce the square to the average over \(aV\le x<2aV\) of
\( |f(\lfloor x\rfloor)-f(\lfloor a'x/a\rfloor)|^2\).
Partition at changes of \(\lfloor(a'/a-1)x\rfloor\). There are \(O(1+V^{2\rho})\) intervals and on each the two integer arguments differ by one of two fixed shifts of absolute value at most \(2V^{2\rho}+2\). Apply the counted-merger tail at \(\lfloor\tfrac13\log_2 V\rfloor\) to both shifts on each interval, using the smaller input for negative shifts. Through this date all states exceed \(M\). The total failure fraction is at most
\[
     O\left(\sqrt{\frac{1+2\rho\log V}{\log V}}
       +\frac{(1+V^{2\rho})V^{1/3}}{aV}\right).
\]
The second term includes the incomplete binary periods and integer rounding. This gives (5).

Put \(W=\lfloor V/m\rfloor\). Splitting \(v=mn+b\), \(0\le b<m\), gives
\[
      U_{a',V}(z)=\frac1m\sum_{b<m}U_{Q,W}((b+z)/m)+O(m/V).
\]
Each cofactor range differs from \([W,2W)\) at only a bounded number of endpoints. Integrating Jensen's inequality, we get
\[
                      E_V(a)\le C_1\rho^{1/4}+E_W(Q)+o(1).              \tag{6}
\]

## Induction on the size range

Say \(\mathcal R(B)\) holds if (1) holds for all real spacings through \(V^B\). We have \(\mathcal R(0)\) by the ordinary mean. Fix once and for all \(\tau_0=1/16\), and \(b=c_*\tau_0/8\). Suppose \(\mathcal R(B)\). We prove \(\mathcal R(B+b/4)\).

* Apply (3) with \(\tau_0\) at odd integer spacings through \(V^{B+b}\). On the second line of (3) the reduced spacing is at most \(V^B\). Hence odd integer convergence holds through \(V^{B+b}\).
* The binary-prefix argument gives integer convergence through \(V^{B+b/2}\).
* Choose any sufficiently small fixed \(\rho>0\) with
\[
        B+b/4+2\rho < (1-2\rho)(B+b/2).
\]
For any failed spacing test through \(a\le V^{B+b/4}\), we have \(W\ge V^{1-2\rho}\) and \(Q\le V^{B+b/4+2\rho}\) for large \(V\). Thus (6) is at most \(C_1\rho^{1/4}+o(1)\).
* At separated spacings apply (3) with \(\tau=\rho\), iterating while the spacing still exceeds \(V^B\) and the second case applies. Each such application decreases the exponent by at least \(c_*\rho/8\). There are only boundedly many at fixed \(\rho\). A failed spacing test ends the iteration immediately, so its error occurs at most once.

The upper limit of the supremum in \(\mathcal R(B+b/4)\) is at most \(C_1\rho^{1/4}\) for arbitrarily small \(\rho\). This proves the induction step. Finitely many steps give (1) for each fixed \(C\).

## Scope

Allowing arbitrary spacings does include \(2^H+1\) and \(2^H-1\) with \(H=O(\log V)\). The residue zero at either spacing can still be atypical. Control of that one residue cannot be inferred from (1). Moreover the removal of a large power of two used the common limiting mean and the unchanged mark on every resulting subproblem. An unrestricted version for a moving grade test would have to account for the observed binary prefix.
