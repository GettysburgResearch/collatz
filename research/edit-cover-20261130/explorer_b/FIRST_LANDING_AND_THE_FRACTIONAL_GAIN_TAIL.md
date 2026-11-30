# Actual first landings and the upper tail of the scalar comparison factor

For an odd positive source \(n\), use genuine comparisons
\[
 T^t(v)=T^t(n),\qquad q_t(n)-q_t(v)=r\ge0,\qquad v>0,\quad 3\nmid v .
\]
Let \(J_u(n)\) be the infimum of \(v/(3^r n)\) and the fallback value one. The competitor must be a ternary unit even at zero grade difference. The score takes values in \([0,1]\). Its limiting relative natural law on odd inputs, denoted by \(\nu\), exists by the proof of the [macroscopic comparison theorem](MACROSCOPIC_SCALAR_COMPARISONS_AND_ESCAPE.md). Indeed the comparisons giving the upper bound there already have unit source, and its lower bound holds for these comparisons. On eventually periodic minimum cells the limiting score is zero. On a positive-density escaping minimum cell its limit is the same atomless distribution obtained there. These are source-qualified results using the named passage and terminal-correction inputs in that note.

**Theorem.** There are absolute \(c,C>0\) such that for all sufficiently small \(\tau>0\),
\[
                   \nu([1-\tau,1])\le C\tau^c.                         \tag{1}
\]
The successful comparisons have a uniform finite-octave form, with a unit odd part in a bounded physical interval depending just on the chosen gain. Conversely, if any positive component escapes, then for all sufficiently small \(\tau>0\),
\[
                   \nu([1-\tau,1])\ge c_{\mathcal C}\tau               \tag{2}
\]
for some \(c_{\mathcal C}>0\). In particular, eventual periodicity of every ordinary trajectory is equivalent to finiteness of the first inverse moment of the gain under the limiting law. Under escape this truncated moment grows at least logarithmically. Positive additional cycles are allowed in the eventual-periodicity assertion.

## Physical upper bounds for sparse sets of landing values

Put \(L=\log M\), \(\alpha=1001/1000\). All sampling in this argument is uniform on *odd integers* in a physical octave \([X,2X)\). Write \(P_M(n)\) for the first odd-map iterate at or below \(M\), or a failure mark. For any \(a>0\), any \(E\subset[1,M]\) of cardinality at most \(M L^{-(6a+12)}\), and every \(X\ge M^\alpha\), one has
\[
        \Pr_X(P_M(n)\in E\text{ or passage fails})\ll_a L^{-a}.         \tag{3}
\]
Here and below \(M\) is sufficiently large, with bounded ranges absorbed in constants.

First sample the fresh octave at \(X=M^\alpha\). Use \(R=\lfloor0.1L\rfloor\), \(B=\lfloor \tfrac12\log_2 M\rfloor\). Outside a set of relative size \(O(M^{-c_0})\), passage occurs by \(R\) odd steps and the first \(R\) valuations have total at most \(B\). This is the computation in Weaver P12/v1, proof of Theorem 11. Uniform residues modulo \(2^{B+1}\) read the censored valuations with the independent geometric law up to \(O(2^B/X)\). In particular, the event that one of these valuations exceeds \((a+2)\log_2 L+O(1)\) has probability \(O_a(L^{-a-1})+O(M^{-c_0})\). A first landing below \(M/L^{a+2}\) needs such a valuation at its last step, whose positive odd input exceeds \(M\). Thus it suffices to count \(y\in E\) with \(y\ge M/L^{a+2}\). [Fresh octave and censored words, P12/v1 §12](https://rstation.ai/problems/collatz/papers/12/v1).

Let \(W_k(y)=3^k\Pr(B_k\equiv y\bmod 3^k)\) be the finite ternary Syracuse density for independent positive-geometric valuations. An inverse word of total \(s\) and odd depth \(k\) has true source \(n=2^s(y-B_w)/3^k\), with \(0\le B_w<3^k\), and is legal exactly at its specified terminal residue. At \(k\le R\), \(3^k\le M^{0.1\log 3}\), so \(y-B_w\ge y/2\) on the retained band for all large \(M\). Each reconstructed source in the fresh octave has probability \(O(1/n)\). Overcounting by *all* legal words into \(y\), their total at this depth costs at most \(C W_k(y)/y\). [Inverse-word weight identity, P176/v1 §2](https://rstation.ai/problems/collatz/papers/176/v1).

The finite densities have bounded normalized \(L^{3/2}\) norms, by the \(L^p\), \(p<2\), regularity of the ternary law and conditional expectation. Since \(3^k\le M\), summing complete periods, including one extra period for the remainder, gives \(\sum_{y\le M}W_k(y)^{3/2}\le C M\) uniformly for \(k\le R\). Hölder's inequality now bounds the fresh-octave contribution by
\[
  \sum_{k\le R}\sum_{y\in E,\ y\ge M/L^{a+2}} \frac{CW_k(y)}y
      \ll L^{a+3}(|E|/M)^{1/3}\ll L^{-a}.
\]
This uses a moment over physical landing values. It does not impose a flat pointwise bound on their probabilities. [Weaver P9/v2, \(L^p\) regularity and physical period counting](https://rstation.ai/problems/collatz/papers/9/v2).

Finally use Leen's relative landing estimate, recorded in P12/v1 (15). For every \(0\le g\le1\) on the successful landing values, uniformly for every \(X\ge M^\alpha\), its landing expectation is \(H_M(g)(1+O(L^{-c_1}))+O_A(L^{-A})\) with \(H_M\) independent of \(X\). Apply this at the fresh octave to \(1_E\), absorb the relative error, and apply it again at the specified octave. Uniform failure is \(O_A(L^{-A})\) by the same paper's Theorem 11. This proves (3). [P12/v1 §6, (15), and §12](https://rstation.ai/problems/collatz/papers/12/v1).

## A fixed-fraction witness in each larger octave

Take \(a=2\) in (3). In the interval \([1,M]\), the [polylogarithmic normalized-saving theorem](QUANTITATIVE_SCALAR_DESCENTS_ON_PHYSICAL_SOURCES.md) with exponent 25 supplies, outside \(O(M L^{-25})\) states, a true unit comparison \(w\) of debt \(j\ge0\), clock \(b\le C\log M\), and saving
\[
                           y-w/3^j\ge M/L^B
\]
for a fixed finite \(B>0\). For large \(M\) the exceptional set meets the cardinality bound in (3), so all but \(O(L^{-2})\) of every odd octave \(X\ge M^\alpha\) actually land at such a \(y\).

Write \(p\) for the odd first-passage clock, \(t\) for its shortcut clock, and \(s=3^p2^{-t}\). The native affine formula gives \(y=sn+E_0\), \(E_0\ge0\). The prelanding path is simple and all its odd departures exceed \(M\). Its logarithmic correction is \(O(M^{-\sigma})\) for an absolute \(\sigma>0\), by summing the uniformly sparse octave counts on a simple path. Thus \(0\le E_0=y[1-\exp(-O(M^{-\sigma}))]=O(yM^{-\sigma})\le M/(2L^B)\) for all sufficiently large \(M\). The actual pair \(v=2^t w\), \(r=p+j\), now meets \(n\) at the same shortcut clock \(t+b\), with normalized fractional saving
\[
         1-\frac{v}{3^r n}
          =\frac{y-w/3^j-E_0}{y-E_0}\ge\frac1{2L^B}.                 \tag{4}
\]
Its odd part is at most \(w\le3^jM\le M^{C'}\). With another exceptional fraction \(O(L^{-2})\) the actual meeting is by \(C''\log X\). Wren's two-sided first-passage clock estimate, Theorem 7 of P7/v3, bounds \(p=O(\log X)\) on these octaves by taking the upper initial-segment cutoff \(2X\). The elementary product inequality \(2^t y\le 4^p n\) then bounds \(t\). [Simple-path reciprocal tail](../explorer_a/CHEAP_DATES_FORCE_STANDARD_BASIN_PEAKS.md) · [Wren P7/v3, Theorem 7](https://rstation.ai/problems/collatz/papers/7/v3) · [Exact scope of this clock estimate, P191/v2 §7](https://rstation.ai/problems/collatz/papers/191/v2).

Selecting \(M\) with \(\log M\asymp \tau^{-1/B}\) and \(1/(2L^B)>\tau\) proves (1), for example with \(c=2/B\) after constants. The finite-octave conclusion holds for all \(X\ge M^\alpha\). Passing to the limiting law is legitimate at every \(1-\tau>0\) because there are no positive atoms. The constants do not imply \(c>1\).

## Why an escape forces at least a linear upper tail

Take Explorer C's [two-sided ordinary maximizing ray](../explorer_c/LINEAR_OPTIMIZER_CLOCKS_AND_A_FIXED_ORDINARY_CORE.md) in a hypothetical escaping component. In outward order its unit states \(s_0,s_1,\ldots\) satisfy \(U(s_{i+1})=s_i\) and \(F(s_i)\downarrow m_*>0\). Here \(F(x)=x/H(x)\) and \(m_*\) is the infimum of \(F\) over all odd units in this component. At successive points,
\[
                 F(s_i)-F(s_{i+1})=1/(3H(s_{i+1})).
\]
Put \(\tau_j=1-m_*/F(s_j)>0\). At each \(k\ge j\), take a unit parent \(b_k\ne s_{k+1}\) of \(s_k\) with exponent at most six. Among the three exponents \(1,3,5\) or \(2,4,6\) of the required parity, exactly two produce units, as two has order six modulo nine. Thus \(b_k\le 64s_k/3\). Their actual predecessor sets are pairwise disjoint, since they first depart from the selected nonperiodic inverse ray at different outward positions. Each has odd-relative natural density at least \(c/b_k\), using both density existence and the unit reciprocal floor as in the macroscopic note. Every odd \(x\) in any of these sets has \(F(x)\le F(s_j)\). A qualifying unit companion \(v\) at grade difference \(r\) satisfies \(H(v)=3^rH(x)\), and its odd part has \(F(v)\ge m_*\). Hence \(J_u(x)\ge m_*/F(s_j)\), also if the cap at one is used. Summing over any finite collection of these disjoint sets and taking a supremum gives
\[
 \nu([1-\tau_j,1])\ \ge\ c'\sum_{k\ge j}\frac1{s_k}
   \ \ge\ c''[F(s_j)-m_*]\ \ge\ c''m_*\tau_j.                         \tag{5}
\]
The middle inequality follows by telescoping and \(H(s_k)\ge s_k\). This side-branch sum retains the actual size of the correction remaining on the chosen ray.

Consecutive levels are comparable. For each \(s_{j+1}\) some unit parent \(y\) of exponent at most four has \(y\le16s_{j+1}/3\). Since \(H(y)\le y/m_*\),
\[
 F(s_{j+1})-m_*\ge F(s_{j+1})-F(y)\ge m_*/(16s_{j+1}).
\]
Consequently \(F(s_j)-F(s_{j+1})\le 1/(3s_{j+1})\le (16/(3m_*))[F(s_{j+1})-m_*]\). The ratios \(\tau_j/\tau_{j+1}\) are bounded. Since these levels tend to zero, monotonicity of the tail in (5) proves (2) for every sufficiently small level. The coordinator suggested using the calibrated ray and its physical tail to test a moment threshold.

For the limiting law, (1) implies \(\int(1-z)^{-p}d\nu(z)<\infty\) for all \(0<p<c\). Under escape, (2) makes \(\int\min(K,(1-z)^{-1})d\nu(z)\gg_{\mathcal C}\log K\). In the absence of escape the limiting law is the unit point mass at zero. Thus a finite first inverse moment, or even \(\liminf_{\tau\downarrow0}\nu([1-\tau,1])/\tau=0\), would exclude every escape. The moment here is taken *after* passing to the limiting score law. At a single protected ordinary integer the pointwise reciprocal can be infinite. The power upper bound proved here leaves the required linear threshold open.
