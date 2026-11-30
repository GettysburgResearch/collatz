# Diffusive grade control and a terminal comparison for square inputs

**PROPOSED, source-qualified written theorem.** Write \(L=\log N\), \(\nu=\log2-\frac12\log3\), and fix \(0<\beta<1\). For a uniform odd integer or a uniform prime \(n\in(N,2N]\), set
\[
                   s=\lfloor(2-\beta)L/\nu\rfloor .
\]
Then the actual shortcut grades satisfy
\[
          \max_{j\le s}|Q_j(n^2)-j/2|=O_{\Pr}(\sqrt L).               \tag{1}
\]
Here tightness means that for every tolerance the probability outside a sufficiently large constant times \(\sqrt L\) is below that tolerance for all sufficiently large \(N\). The proof needs neither independence of successive blocks nor a Gaussian limit for their joint grades. The earlier [square descent theorem](PRIME_SQUARE_DESCENT.md) gives physical first passage to polylogarithmic height, with explicit logarithmic probability savings and a larger uniform clock error. Its elementary intercept bound is used here.

## 1. Maximal effective-grade range in a collective family

Let \(z\) have binary Haar law. Take the finite family \(3^e z+c\), \(0\le e\le R\), \(0\le c\le 3^R+K\), with integral parameters, and give each arm initial grade \(e\). Let \(G_i(j)\) be its initial grade plus its actual odd count through date \(j\). Uniformly in all \(R,K\ge1,h\ge1\), for \(M\ge1\),
\[
 \Pr\left(\max_{i,\,j\le h}|G_i(j)-j/2|>
                 C M\{1+R+\log(2K)+\sqrt h\}\right)\le C/M.          \tag{2}
\]

We use the previously proved [PR222 residual compression and scalar tail](https://github.com/GettysburgResearch/collatz/blob/2299d6c35a35a912ea850cee8144ea1b39c43b1d/research/astra-global-pursuit-20261128/dynamics/GROWING_BLOCKS.md) and its [mixed affine family extension](https://github.com/GettysburgResearch/collatz/blob/2299d6c35a35a912ea850cee8144ea1b39c43b1d/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md). The scalar input is Leen’s remaining-time theorem in the form of [Weaver 124/v1, equation (3)](https://rstation.ai/problems/collatz/papers/124/v1). At any common prefix the remaining time to simultaneous state and effective-grade equality for a Haar pair \(y,3^g y+d\), \(g\ge0\), obeys
\[
                  \Pr(\tau>v)\le C(1+g+|d/3^g|^{a})/\sqrt{v+1}
                                                                  \tag{3}
\]
for any fixed \(0<a<1\).

For precision, (3) also bounds the expected absolute effective-grade gap at **every** later date \(j\) by \(C'(1+g+|d/3^g|^a)\). Conditional on the common prefix at date \(j\), with current signed gap \(D_j\ne0\), the two next parities either agree or are opposite. That alternative is determined before the fresh bit. At a mismatch the grade-gap increment is an unbiased unit sign. In \(v\) ticks there are at most \(v\) such moves. Using independent signs at the successive mismatches, and appending independent signs if they cease, the chance of no equal grade during those \(v\) ticks is at least the chance that a simple symmetric walk from \(|D_j|\) stays positive for \(v\) steps. This last chance times \(\sqrt v\) tends to an absolute positive constant times \(|D_j|\), by the reflection principle and the central binomial estimate for each fixed integer starting point. If grades have fused earlier, \(D_j=0\); if \(D_j=0\) the lower bound needed is zero. Fatou’s lemma and (3) at \(j+v\) give the asserted absolute moment.

Here are the exact quantities imported from the packing proof. At burn length \(m=\lceil C_0(1+R+\log(2K))\rceil\), on the revealed lower \(m\)-bit prefix \(r\) write the retained arm endpoints as \(3^{b_i}w+c_i\), where \(w\) is fresh Haar and \((b_i,c_i)\) vary over distinct labels. Write \(U_i=c_i-3^{b_i}r/2^m\). The proof in [the mixed family estimate](https://github.com/GettysburgResearch/collatz/blob/2299d6c35a35a912ea850cee8144ea1b39c43b1d/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md) gives
\[
               \mathbb E\sum_i(1+|U_i|^a)\ll 1+R+\log(2K).
\]
Indeed its initial weight \(V=\sum_{e,c}(1+c^a)\) has \(\log(2+V)=O(1+R+\log(2K))\); its grade-width term is at most \(R+m\). The additive estimate follows from contraction in expectation of the \(a\)-power of each residual and unit spacing of distinct surviving residuals at each grade. Sort labels by \(b_i\). The sum of consecutive grade gaps is at most \(R+m\), and the normalized offset for each consecutive pair has \(a\)-power at most \(|U_i|^a+|U_{i+1}|^a\) by cancellation of the common real leading term.

On this fixed prefix let \(Z_v\) be the sum of the absolute effective-grade differences over those consecutive, permanently named pairs, \(v\) ticks after the burn. Each signed difference is a martingale for the shared fresh binary digits. Hence \(Z_v\) is a nonnegative submartingale. The absolute-moment consequence of (3) and the summed capacities give \(\mathbb E Z_v\ll 1+R+\log(2K)\) at every \(v\), after averaging over the burn prefix. Conditional weak \(L^1\) Doob, followed by averaging, bounds the chance that \(\sup_{v\le h}Z_v\) exceeds \(M(1+R+\log(2K))\) by \(C/M\). Select one label using only the burn prefix. Its further grade is a fair binomial partial-sum process conditional on that prefix and has centered maximum \(O_{\Pr}(\sqrt h)\), with probability bound \(O(M^{-2})\) at \(M\sqrt h\). Every retained path differs from this one by at most \(Z_v\). The initial \(m\) steps and all initial grades cost at most \(R+m\) deterministically, also covering \(h<m\). This proves (2). We only need weak maximal control; no uniform bound on the expectation of a single pair's all-time maximum has been asserted.

## 2. Upper sieve for the quadratic phase grid on prime parameters

At a fixed macroscopic stage, suppose
\[
              N^{-2+\delta}\le\alpha\le N^{-\delta},
      \qquad R_0=2^h\le N^{\delta/64}, \quad 0<\delta<1.
\]
For every subset \(\mathcal E\subseteq\mathbb Z/R_0\), uniformly even when it varies with \(N\),
\[
 \Pr_{p\in(N,2N]}\{\lfloor\alpha p^2\rfloor\bmod R_0\in\mathcal E\}
                   \le C_\delta |\mathcal E|/R_0+o(1).                \tag{4}
\]
Indeed, for \(n=qv\) use the second-derivative argument in §1 of the [square descent proof](PRIME_SQUARE_DESCENT.md). The normalized exponential sum at harmonic \(j\) is now
\[
       O\big(q\sqrt{j\alpha/R_0}+1/(N\sqrt{j\alpha/R_0})\big).
\]
Use \(j\le N^{\delta/4}\) and \(q\le N^{\delta/32}\). Erdős–Turán and summation over the cells give error \(O_\delta(N^{-\delta/8})\) for the proportion in **any** such \(\mathcal E\), apart from \(O(q/N)\) for the interval endpoints. Thus the unsmoothed number of divisible inputs in the event is \(bN/q+O_\delta(N^{1-\delta/8}/q+1)\), \(b=|\mathcal E|/R_0\).

For a direct upper sieve let \(D=\lfloor N^{\delta/1000}\rfloor\), \(H=\sum_{j\le D}\mu(j)^2/\varphi(j)\gg\log D\), and \(y_j=\mu(j)/(\varphi(j)H)\) for \(j\le D\). The lower bound for \(H\) follows by partial summation from positive lower density of the squarefree integers. Define real weights by
\[
             \lambda_d/d=\sum_{d\mid j,\,j\le D}\mu(j/d)y_j.
\]
Then \(\lambda_1=1,\ |\lambda_d|\le D^2\), and upper Möbius inversion gives \(\sum_{d\le D,\,j\mid d}\lambda_d/d=y_j\). Since \(\gcd(d,e)=\sum_{j\mid d,e}\varphi(j)\),
\[
            \sum_{d,e\le D}\lambda_d\lambda_e/[d,e]
                    =\sum_{j\le D}\varphi(j)y_j^2=1/H.
\]
Every prime in the octave has \((\sum_{d\mid p,\,d\le D}\lambda_d)^2=1\). Sum this nonnegative majorant over the event on all integers. The main term is \(bN/H\). All moduli \([d,e]\le D^2\) are admissible, and the total error is \(O_\delta(D^6(N^{1-\delta/8}+1))=o(N/\log N)\). Divide by the octave prime count \(\gg N/\log N\) to obtain (4).

## 3. Successive fixed cuts

Begin at \(h_0=\lfloor L/4\rfloor\). For uniform odd integers the square residues modulo \(2^{h_0}\) have bounded density relative to Haar. For primes the same domination holds by the short-interval Brun–Titchmarsh upper bound on each primitive source residue modulo \(2^{h_0}\) and the at-most-four square roots. Thus the centered grade maximum through \(h_0\) is \(O_{\Pr}(\sqrt L)\). The physical intercept at all dates to the fixed terminal cut \(s\) is at most \(L^{D_0}\), outside a set of probability \(o(1)\), by [§§2–3 of the square descent theorem](PRIME_SQUARE_DESCENT.md). Indeed \(s\) precedes its polylogarithmic passage with probability tending to one.

Partition \([h_0,s]\) into a fixed number of blocks, each of length \(h\le c_\beta L\), with \(c_\beta>0\) sufficiently small. Suppose the grade at the start \(u\) is within \(C_0\sqrt L\) of \(u/2\), outside any prescribed small exception. Fix an integer lower endpoint \(k_-\) for that grade band and an integer width \(R\le 2C_0\sqrt L+3\), enlarging to include both rounded endpoints. Put \(\alpha=3^{k_-}/2^u\), \(z=\lfloor\alpha n^2\rfloor\). At any actual selected grade \(k=k_-+e\) in the band, the state is **one actual member** of
\[
                  3^e z+c,\qquad
         0\le e\le R,\quad 0\le c\le 3^R+\lceil L^{D_0}\rceil+1 .     \tag{5}
\]
This is just the affine formula, with \(3^e\{\alpha n^2\}\) and the physical intercept absorbed in the integer \(c\).

For a fixed \(\delta=\delta(\beta)>0\), all \(\alpha\) at these macroscopic cuts satisfy the hypotheses of (4), because \(\log\alpha=-\nu u+O_{C_0}(\sqrt L)\), \(\nu h_0\gg L\), and \(2L-\nu s\ge \beta L\). Choose \(c_\beta\log2<\delta/64\). The event controlling the maximum in (2) for the whole family (5) is a single subset of the residue \(z\bmod2^h\). Use ordinary quadratic discrepancy for odd parameters and (4) for primes. No conditioning on the actual grade or the physical intercept occurs here. Outside a prescribed new small exception, every candidate accumulates further grade within \(O_{\Pr}(\sqrt L)\) of half its own elapsed time, by (2) and \(R=O(\sqrt L)\). The original tolerance and the block tolerances can be made arbitrarily small since only finitely many blocks are used. Induction proves (1). Together with the intercept bound and \(2L-\nu s\ge\beta L\), it also yields \(O_{\Pr}(\sqrt L)\) uniform error for the physical log heights at all these dates.

## 4. The real terminal anchor

For any fixed tolerance use (1) to select an \(O(\sqrt L)\) grade band at the terminal cut \(s\), and form (5) there. Its common anchor \(z=\lfloor\alpha n^2\rfloor\) now has natural height \(Y=\alpha N^2=N^{\beta+o(1)}\). For every ordinary integer \(v\in[Y-1,4Y+1]\), the real interval of parameters giving \(z=v\) has length \(O(N/Y)\) by monotonicity. The total probability of that value is \(O_\beta(1/Y)\) on either parameter sample: for primes, count in an enclosing interval of length \(C N/Y\) by Brun–Titchmarsh at modulus one, using \(\log(N/Y)\gg_\beta\log N\). Thus a uniform ordinary anchor estimate on the whole candidate rectangle transfers by bounded domination. The names of its arms may depend on the original square trajectory, which is why a one-arm estimate would be inadequate.

## 5. Tight all-time minima on the prime-square diagonal

For ordinary odd parameters and for prime parameters separately, write \(m(x)=\min_{j\ge0}T^j(x)\). Then
\[
            \lim_{B\to\infty}\limsup_{N\to\infty}
                \Pr_{N<n\le2N}\{m(n^2)>B\}=0.                         \tag{6}
\]
This is a **source-qualified written deduction**. Fix a tolerance \(\epsilon>0\). Choose the terminal grade band in (1) with failure at most \(\epsilon\) in the limsup. The polynomial physical intercept exceeds its stated bound on a set of probability tending to zero. Every remaining true cut state belongs to the single ordinary rectangle in (5), with parameters bounded by \(A\sqrt{\log Y}\) and \(\exp(A\sqrt{\log Y})\) for a fixed \(A=A(\beta,\epsilon)\). The mark \(1_{m(x)>B}\) is step-invariant above \(B\), and its ordinary upper octave density tends to zero with \(B\) by the [external minimum theorem with its verification scope](../coordinator/EXTERNAL_MINIMUM_VALUE_MOMENT.md). The [three-arm progression argument](../explorer_c/THREE_ARM_PROGRESSION_TRANSFER.md) and [its whole-rectangle consequence](../explorer_c/DIFFUSIVE_TOWERS_AND_ALL_INTERCEPTS.md) therefore send the probability that any candidate in (5) has minimum above \(B\) to zero in the order \(N\to\infty\), then \(B\to\infty\). Apply §4 on the two covering ordinary anchor octaves, with \(O(1)\) endpoint rounding costing \(O(1/Y)\). The minimum of the whole starting path is at most the cut state's minimum. Finally let \(\epsilon\) decrease to zero.

For even parameters use \(n=2^v u\) as in [the descent proof](PRIME_SQUARE_DESCENT.md): for each fixed \(v\) the \(2v\) initial halvings lead to \(u^2\); truncate \(v\) at a fixed large integer and then release the geometric tail. This extends (6) to all integer parameters. Formula (6) makes no assertion about the frequency of a particular fixed target.
