# A Fourier reduction to an infinite-measure entropy problem

**Proposed reduction.** This note gives a dichotomy. The obstruction in the second branch is a stationary measure, generally of infinite mass, on bounded solutions of an elementary recurrence. The argument here does not by itself exclude that branch.

Write \(P=2^t,\ Q=3^b,\ R=P/Q>8\), and use natural logarithms. Let \(\mathbb T=\mathbb R/\mathbb Z\), \(M\) a positive integer coprime to Q. Assume a continuous \(w:\mathbb T\to[0,1]\), with \(w(0)=1\), satisfies
\[
      \sup_{y_0\in\mathbb T}
       \sum_{Qy_{j+1}=Py_j,\ 0\le j<n}\prod_{j=1}^n w(y_j)
                                    \le \exp(o(n)).                 \tag{1}
\]
Every step has Q possible successors. If
\[
       \sup_n
       \sum_{\substack{Qy_{j+1}=Py_j,\ 0\le j<n\\y_0=0}}
            \prod_{j=1}^n w(y_j)\cos^2(\pi M y_j)
                                         =\infty,                  \tag{2}
\]
then the following obstruction exists.

Take bi-infinite paths \(x_j\in[-1/2,1/2)\) satisfying
\[
              Qx_{j+1}=Px_j+e_j,\qquad e_j\in\mathbb Z.             \tag{3}
\]
There is a nonzero invariant, sigma-finite path measure \(\nu\) with
\[
 \begin{split}
   0&<\nu(e_0\ne0)<\infty,\\
   \int H_\nu(e_0\mid x_i,\ i\le0)\,d\nu&>0.                      \tag{4}
 \end{split}
\]
The integrand is the entropy of the conditional distribution at the realized history, using the normalized conditional probabilities. Almost every path has infinitely many nonzero carries in both directions. At a typical nonzero carry, in the induced probability obtained by restricting and normalizing, the mean return time to a nonzero carry is infinite **in almost every ergodic component**. In particular the density of nonzero carries is zero on almost every path. Also \(\nu(\|x_0\|\ge s)<\infty\) for every \(s>0\), where the norm is distance to the nearest integer. The entropy integral in (4) may for the moment be read as an extended integral.

## 1. Why the dichotomy is relevant

For a large fixed b and \(t=\lfloor b/\theta\rfloor\), assume
\[
                 0<\theta<1,\qquad h_2(\theta)>\theta\log_2 3.
\]
Here the binary entropy is in bits. Then \(R>8\) for b sufficiently large, since \(h_2(\theta)\le1\). Use independent blocks of b positive gaps with total t. Take their first two gaps to be a fair choice of \((1,2),(2,1)\), and the remaining gaps an independent uniform composition of \(t-3\) into \(b-2\) parts. There are
\(\binom{t-4}{b-3}>Q\) choices after fixing the pair for large b by Stirling. The cleared single-block translation
\[
                       C=\sum_{j=1}^b3^{j-1}2^{t-D_j},
        \quad D_j=G_1+\cdots+G_j
\]
is of the form \(C_0+M B\), where \(B\) is the independent fair bit and \(M=2^{t-2}\). Take \(w(y)=|\mathbb E\exp(2\pi i C_0 y)|^2\). The law in question, up to a fixed ternary unit multiplier, is the law of
\[
                          \sum_{i\ge0}(Q/P)^i C_i
\]
with independent copies of C. Its normalized squared density norm modulo \(Q^n\) is the sum in (2), by Parseval. Indeed a character of index \(k\bmod Q^n\) corresponds to \(y_{n-i}=k P^{-i}/Q^{n-i}\) using modular inverses. These paths from zero are in bijection with the characters. Boundedness of the norms gives a square-integrable density by the martingale theorem.

For the law with \(C_0\) alone, [PADIC §§1–4 and 6](../noether/PADIC.md) gives (1) at \(y_0=0\) by taking order two. The number of letters exceeds Q, the slope is fixed, and distinct words have distinct translations at a fixed multiple of the depth by clearing denominators and reading the successive dyadic valuations of the positive numerator. This last calculation can equally be done before multiplying all translations by P. To see (1) at every other point, expand the products as finite sums of characters with nonnegative coefficients. Summing over the Q preimages at a step retains only frequencies divisible by Q, multiplies them by Q in amplitude and multiplies their frequency by \(P/Q\). All coefficients stay nonnegative so the maximum is at zero.

This application is to a fixed-block law. Even absolute continuity here would be distinct from absolute continuity of the iid geometric tilted law.

## 2. Weighted paths and the loss at small phases

Suppose (2). Take lengths n tending to infinity with the sum excluding the zero path at least one, and sample a nonzero path proportionally to its weight. For each date put \(x_i=M y_i\bmod1\), using the centered representative. Given \(y_i\), the Q choices of \(y_{i+1}\) correspond bijectively to the choices of \(x_{i+1}\) by coprimality. In particular the projected path cannot be identically zero. Write
\[
        h=\#\{0\le i\le n:\ |x_i|\ge 1/(P+Q)\},\quad
        B_n=\mathbb E h,\qquad c(y)=-\log w(y)\ge0 .
\]
By the entropy identity for a normalized weight, with \(\mathcal F_i\) the history through date i,
\[
       \sum_{i<n}\mathbb E H(y_{i+1}\mid\mathcal F_i)
                 \ge \sum_{i=1}^n\mathbb E c(y_i)+\eta B_n          \tag{5}
\]
for \(\eta=-\log\cos^2(\pi/(P+Q))>0\). Here and below conditional entropy inside an expectation means the entropy of the conditional law. Every nonzero carry has one endpoint in the counted set. Conversely, between consecutive nonzero carries the absolute value grows geometrically under the zero carries, so for fixed \(s>0\) at most \(C_s(1+h)\) dates have \(|x_i|\ge s\).

We have \(B_n\to\infty\) along a subsequence with (2). Indeed for each fixed integer K, paths with their first nonzero carry less than K edges from the end have total weight at most \(\sum_{j\le K}Q^j\). The other paths have \(h\gg\log K\log\log K\) by [CARRIES (3)](../iris/CARRIES.md) applied at the first departure from zero. Choose sums in (2) tending to infinity and then let K tend to infinity.

Here is the tightness estimate on the left of (5):
\[
 \lim_{s\downarrow0}\limsup_n\frac1{B_n}
        \sum_{i<n}\mathbb E[{\bf1}_{|x_i|\le s}
                      H(y_{i+1}\mid\mathcal F_i)]=0 .              \tag{6}
\]
For \(e_i\) in (3) and \(p_i=\Pr(e_i\ne0\mid\mathcal F_i)\), set
\[
             L_i=\min\left(n-i,\left\lfloor
                    \log_R(1/(4|x_i|))\right\rfloor\right)
\]
using infinity for the second entry when \(x_i=0\). For \(L_i\ge K\ge2\), compare with a reference of mass \(1-L_i^{-2}\) on the zero carry and the remaining mass equally split between the other Q−1 options. Its cross entropy bounds the conditional entropy by
\(C_Q(p_i\log L_i+L_i^{-2})\).
The sum of the expectations of the first terms is \(O(B_n/\log\log K)\) by [CARRIES (6)](../iris/CARRIES.md), since the event \(L_i\ge K\) is known at i. On each run of zero carries \(L_i\) decreases by one per step, so the sum of the second terms is \(O((B_n+1)/K)\) in expectation. For \(s\le R^{-K}/4\) the remaining dates with \(|x_i|\le s\) are among the final K, costing at most \(K\log Q\). This proves (6).

## 3. Passing to an invariant measure

Extend paths by zeros on the left and by any legal continuation on the right. On the locally compact space
\[
      \mathcal X=\{(y_i)_{i\in\mathbb Z}: Qy_{i+1}=Py_i\}
                      \setminus\{M y_i=0\text{ for all }i\}
\]
use the measures \(\lambda_n=B_n^{-1}\sum_{i=0}^{n-1}\operatorname{Law}(T^i y)\), where T is shift. Their masses on compact sets are uniformly bounded. Indeed each compact set is covered by finitely many conditions \(\|M y_j\|\ge s>0\) at fixed dates j, and the date counts above apply up to a bounded endpoint error. Take a vaguely convergent subsequence. The limit \(\lambda\) is invariant by telescoping. It has the same local finiteness and has mass at least one on the compact set \(\|M y_0\|\ge 1/(P+Q)\) by the upper bound on closed compact sets in vague convergence. The c-cost restricted to \(\|M y_0\|>0\) has integral bounded above by the liminf of the normalized finite costs. To avoid endpoint issues take the empirical measures at dates 1 through n for this assertion, which have the same vague limit, and use nonnegativity and lower semicontinuity.

For the entropy, multiply first by a continuous cutoff \(\chi(y_0)\) vanishing near \(\|M y_0\|=0\) and taking values in \([0,1]\). The resulting measures are finite and converge weakly. Entropy of the next branch given the previous k steps and present position is upper semicontinuous under this convergence. In detail, partition the present circle into arcs admitting continuous labels of the Q roots, with endpoints of zero marginal mass. On each arc use a sequence of refining finite continuity partitions of the observed history generating its Borel sets. The weighted conditional entropy for each such partition converges by continuity of finite entropy, and the infimum over refinements gives the stated entropy by martingale convergence. Giving less of the past increases the entropy. The first k dates have negligible cost. Now let k tend to infinity for the cutoff measure, and then take cutoffs increasing to one on the indicated complement, using (6). We obtain
\[
       \int_{\|M y_0\|>0} H_\lambda(y_1\mid y_i,\ i\le0)\,d\lambda
                \ge \int_{\|M y_0\|>0} c(y_0)\,d\lambda+\eta.       \tag{7}
\]
The entropy integral is finite. To check this even for histories near the removed set, use the same reference as in (6) with the untruncated \(L_i\). The integral of \({\bf1}_{e_0\ne0,L_0\ge K}\log L_0\) is finite by first restricting to finite lengths and \(|x_0|\) small. One can pass the bound from CARRIES using continuous minorants on the near-zero branch region, since for small \(|x_0|\) nonzero branches have \(\|M y_1\|\) bounded away from zero. Equivalently use the continuous cost \((\log(\log_R(1/(4|x_0|))/K))_+\) there, cut off above, and subtract a constant from K before applying the discrete bound. For \(L_0^{-2}\), each annulus \(k\le\log_R(1/(4|x_0|))<k+1\) has bounded mass uniformly in large k, using slightly enlarged open annuli and the run count from (6). On the remaining compact region the entropy is at most \(\log Q\).

There is no transition from \(x_0=0\) to \(x_1\ne0\) in the limit, up to a null set. The expected number divided by \(B_n\) of nonzero carries at \(L_i\ge K\) is \(O(1/(\log K\log\log K))\) by the same bound. Apply this to a small open neighborhood of such transitions, allowing the last K dates as before, and send K to infinity. This also handles the possibility of multiple lifts of zero under M.

## 4. Separating the return types

Let E be the event of a nonzero carry using the stated half-open representatives. Its measure is finite by the endpoint bound. Its shifts cover \(\mathcal X\), since an everywhere zero-carry path has bounded \(R^j x_0\) for all j and is excluded. The subsets of E consisting of first and last visits have disjoint translates within each visit list. More explicitly, if an orbit has infinitely many visits and a first visit, the images of its first-visit set by the successive returns are pairwise disjoint in E and each has the same measure, by invertibility and partitioning according to return time. Thus that first-visit set is null. The argument in reverse treats a last visit. Almost every orbit either has finitely many visits altogether or has infinitely many in both directions. These alternatives are distinguished by the past.

On the finite-visit part, eventually \(x_i=0\), by growth under zero carries. Given \(x_0\) there is only one forward projected path eventually zero. Indeed two such paths agree at some common final time, and at intermediate time j their difference is killed by \(Q^j\) and by a power of P. Coprimality forces equality on the circle. The known \(y_0\) then fixes its entire lift. The entropy in (7) on this part vanishes.

On the recurrent part induce on E with its normalized finite measure. The induced map preserves this probability (partition by return time). Disintegrate it into ergodic components. The full measure is obtained by counting levels to the next return in each component and integrating, with the original normalizing factor. This tower description follows by partitioning by the last visit at or before the origin. The component is measurable from the infinite past by backward frequencies of generating cylinders at return times. Thus the entropy integrand conditioned on the full past disintegrates as the component integrand. Almost surely \(x_0\ne0\) on this part by the no-departure assertion of §3.

Components with finite mean return time give finite invariant measures. After normalization on any such component, the n-step conditional entropy given the past is n times the left integrand's mean by stationarity and the chain rule. Comparing each conditional n-path law with weights \(\prod_{j=1}^n w(y_j)\), the Gibbs inequality and (1) bound this entropy by n times the mean cost plus \(o(n)\). Thus these components cannot supply the strict excess in (7).

The infinite-mean components must consequently have positive aggregate entropy. Project their combined measure to the x coordinates. This preserves local finiteness, the returns and the infinite-mean property, the latter also following from the zero frequency of returns by the ergodic theorem applied to truncated return times. Knowing \(y_0\), the projected next position determines the lift. Forgetting the lift history can only increase the conditional entropy. The projected law satisfies (3)–(4), as claimed.

