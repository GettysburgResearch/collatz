# Concentration of information in a moving digit window

**Proposed written theorem.** Take independent variables \(X_1,\ldots,X_r\) on finite sets with each positive atom at least \(\tau>0\). Write
\[
         Y=\sum_{i=1}^r g_i(X_i)\in\mathbb Z_3,\qquad
         Y_j=Y\bmod 3^j.
\]
The maps are completely arbitrary. In particular each coordinate may itself be an entire independent block with prescribed total gap, so its slope in the Syracuse composition is known. Use natural logs, and for \(n\ge L\ge1\) define
\[
       F_n=\min\left(2,\frac{-\log P(Y_n\mid Y_{n-L})}{L}\right)
\]
at the actual realized output. Then
\[
        \boxed{\quad
         \frac1r\sum_{n\ge L}\operatorname{Var}(F_n)
                       \ \le\ o_\tau(1)\qquad(L\to\infty).
                     \quad}                                      \tag{1}
\]
The bound is uniform in r, the distributions, the maps and their trit positions. Also
\[
  \left|\mathbb EF_n-\frac1L H(Y_n\mid Y_{n-L})\right|
                      \le L^{-1}\exp[-(2-\log3)L].                 \tag{2}
\]
Thus on a range of dates of length comparable to r, apart from a small fraction, the actual cost of the last L trits is concentrated near its mean per trit, even if this mean varies appreciably across dates. In particular, a strictly positive bound on that mean forces the conditional distributions of those trits to have small maximum atom with high probability on those dates.

The result does not impose any relation between L and r. First r may tend to infinity and only afterwards L. One can also replace 3 by any prime, with a clipping level strictly larger than its log. For (2) integrate the conditional probability bound \(3^Le^{-t}\) on costs exceeding t. If normalized mean cost is at least \(2c\) with \(0<c<1\), the expected maximum conditional atom is at most \(e^{-cL}+P(F_n<c)\), by splitting at that atom size. This is the sense in which we use the concentration.

## 1. The cost of conditioning on one coordinate

Fix n, write \(U=Y_{n-L}, V=Y_n\), and let \(F_{n,i}\) be the same clipped information with the extra conditioning on \(X_i\). As a function on the input product, \(F_{n,i}\) does **not depend on** \(X_i\). Indeed the given summand translates both the lower residue and the full residue, leaving exactly the information of the sum of the other coordinates at its realized value.

Put
\[
    Z_{n,i}=\log\frac{P(X_i\mid V)}{P(X_i\mid U)},\qquad
    d_{n,i}=\mathbb E Z_{n,i}=I(X_i;V\mid U).
\]
By Bayes' rule
\[
  |F_n-F_{n,i}|\le \min(2,|Z_{n,i}|/L),\qquad
    \mathbb E\big[Z_{n,i}+e^{-Z_{n,i}}-1\big]\le d_{n,i}.           \tag{3}
\]
Indeed the expectation of \(e^{-Z_{n,i}}\) is at most one, summing over the posterior support. Also
\[
    P(|Z_{n,i}|>\sqrt L)\le (1+\tau^{-1}) e^{-\sqrt L}.           \tag{4}
\]
Use Markov for the negative side. On the positive side the prior conditional probability of the realized symbol is at most \(e^{-\sqrt L}\), and there are at most \(\tau^{-1}\) symbols.

Put \(G_{n,i}=F_n-F_{n,i}=A_{n,i}+B_{n,i}\), separated according to \(|Z_{n,i}|\le\sqrt L\) and its complement. For \(z\le 0\) the expression \(z+e^{-z}-1\) dominates \(z^2/2\). For \(z\ge0\) it dominates a fixed positive multiple of \(\min(z^2,z)\). Thus (3) gives
\[
    \mathbb E A_{n,i}^2\ll d_{n,i} L^{-3/2},\qquad
    \mathbb E G_{n,i}^2\ll d_{n,i}/L .                            \tag{5}
\]
For each coordinate we have the telescoping budget
\[
               \sum_{n\ge L}d_{n,i}\le L H(X_i).                 \tag{6}
\]
Each term is \(I(X_i;Y_n)-I(X_i;Y_{n-L})\), so this follows by taking each of the L residue classes separately.

## 2. Why the rare large terms have small effect

On the product space use the orthogonal decomposition by subsets of coordinates. Write \(P_{\le k}\) for projection onto the summands indexed by sets of size at most k. For fixed k there is a constant \(C_{k,\tau}\) uniform in r such that
\[
             \|P_{\le k} f\|_2\le C_{k,\tau}\|f\|_{4/3}.          \tag{7}
\]
Here is a short proof. On one coordinate the map \(a+g\mapsto a+\epsilon g\), for constant a and mean-zero real g, is a contraction from \(L^2\) to \(L^4\) for \(\epsilon=\epsilon(\tau)>0\) sufficiently small. Indeed \(\|g\|_\infty\le\tau^{-1/2}\|g\|_2\), so expansion of the fourth moment and \(2|a|\|g\|_2\le a^2+\|g\|_2^2\) give the bound \((a^2+\|g\|_2^2)^2\). This contraction tensorizes by applying the one-variable bounds and the mixed norm inequality \(\|f\|_{L^4_x L^2_y}\le\|f\|_{L^2_y L^4_x}\) at each step. On the summand indexed by S the tensor product multiplies by \(\epsilon^{|S|}\). Inverting it on degrees at most k proves \(\|h\|_4\le\epsilon^{-k}\|h\|_2\) there. Duality gives (7).

Let \(\partial_i\) be identity minus averaging over coordinate i. It commutes with these projections and \(\partial_i F_n=\partial_i G_{n,i}\). For the low degrees use (4), (5) and (7) to obtain
\[
 \begin{split}
   \|P_{\le k}\partial_i F_n\|_2^2
        &\le 2\|A_{n,i}\|_2^2+2 C_{k,\tau}^2\|B_{n,i}\|_{4/3}^2\\
        &\ll d_{n,i}L^{-3/2}
                 +C'_{k,\tau} e^{-\sqrt L/2} d_{n,i}/L .
 \end{split}
\]
Here \(\|B\|_{4/3}^2\le P(B\ne0)^{1/2}\|B\|_2^2\). Every nonconstant summand up to degree k is counted at least once in this sum over i. Every higher degree is counted at least \(k+1\) times in the sum of \(\|\partial_i F_n\|_2^2\), itself bounded using (5). By (6), after summing over n and dividing by r we obtain
\[
        \ll_\tau L^{-1/2}+C''_{k,\tau}e^{-\sqrt L/2}+(k+1)^{-1}.
\]
Send L to infinity first and k to infinity second. This proves (1). The large-information events cannot simply be dropped in a sum over an unbounded number of coordinates. The low-degree bound is what permits this order of limits.

## 3. Prescribed blocks at a tilt

Fix \(0<\theta<1\) with \(h_2(\theta)>\theta\log_2 3\). Take a fixed large b and integer \(t=\lfloor b/\theta\rfloor\). Each independent block is a uniform composition of t into b positive gaps. For r blocks put \(N=br\). The full prefix sum
\[
                   Y=\sum_{j\le N}3^{j-1}2^{-D_j}
\]
is additive in the r variables because each total is t. There is a positive surplus
\[
               \Delta=b^{-1}\log\binom{t-1}{b-1}-\log3>0
\]
by Stirling for sufficiently large b. At precision \(M=\lceil N+rt\log_3 2\rceil+1\), the output distinguishes all words, by the dyadic valuation argument in [PADIC](../noether/PADIC.md). Consequently
\[
             \sum_{j=N+1}^M H(Y_j\mid Y_{j-1})\ge N\Delta .
\]
For fixed L and large r, summing L-window entropies divided by L over \(N+L\le n\le M\) gives at least \(N\Delta-O(L)\). Thus on a fixed positive fraction of those dates the normalized window entropy exceeds a fixed positive constant. By (1) and (2), for any target error \(\eta>0\), by choosing L sufficiently large and then r sufficiently large, on a fixed positive fraction of dates we have
\[
 \mathbb E\max_v P(Y_n=v\mid Y_{n-L})\le\eta .
\]
The same reasoning applies to a known sequence of possibly different block totals from a bounded set with a positive total entropy surplus, uniformly in the ordering. **The successful dates can depend on the sequence of totals.** This qualification matters when the totals are random and a later use requires a single deterministic date. No assertion of absolute continuity or a sharp supplied-target count follows from (1) alone.

