# Occupation before crossing with a prescribed drift

This note supplies a location estimate for [ASSEMBLY](ASSEMBLY.md)
under [CAUSAL (1)](CAUSAL.md). All logarithms below are binary.
Let \(\gamma=\log_2 3\) and use the prior counts \(r_i\) from CAUSAL.
Here the environment D is **any fixed sequence** and under the
prior the counts are independent, each with the two consecutive
possible values \(D_i-1,D_i\). Write
\[
    S_i=S_0+\sum_{j=0}^{i-1}(t-\gamma r_j),\qquad
    \tau=\inf\{i\ge0:S_i\ge a\}
\]
for any fixed starting value and threshold. Let
\(M(h)=\#\{0\le i<\tau:a-h\le S_i<a\}\).

## 1. A bound uniform in the environment

For all \(h\ge1\) we have
\[
                       \mathbb E M(h)\ll_t (1+h)^4,                \tag{1}
\]
where constants can also depend on the fixed paired prior. There
is no condition on the signed mean increments.

First truncate the count at any finite horizon N, writing \(M_N\).
Use \(k=\lceil h^4\rceil\) for all sufficiently large h. At each
\(i\ge k\) condition on the path through time \(i-k\), requiring
survival to that time. In the next k increments choose a most
frequent value of D, occurring m times, so \(m\ge k/t\). Given
the counts at the other sites, the number Z of upper choices
in this class has law \(\mathrm{Bin}(m,p)\) with p in a fixed
finite subset of \((0,1)\).

For \(|z-mp|\le m/h\), reduce z by \(q=\lceil h/\gamma\rceil\).
Both values are admissible, and
\[
                     \Pr(Z=z)\le C_t\Pr(Z=z-q)
\]
by the exact binomial ratios. Indeed each successive ratio
in this range is \(1+O_t(1/h)\) and \(q=O(h)\).
This change increases \(S_i\) by at least h, and the map on
totals is injective. Thus the probability of an endpoint in
the band with such a typical total, dropping all intermediate
survival constraints, is at most \(C_t\) times the probability
of an endpoint at or above a. Such paths have crossed in
\((i-k,i]\). The other totals have conditional probability
at most \(C_t\exp(-c_t k/h^2)\) by the binomial tail bound.
For the target event the conditioning state must also belong to
\([a-C_t k,a)\) by bounded increments.

Sum over i. A given crossing is charged at most k times, so
\[
 \mathbb E M_N(h)\le C_t k+
              C_t\exp(-c_t k/h^2)\mathbb E M_N(C_t k).
\]
Take the supremum over sufficiently large h of the left side
divided by \(h^4\), finite for a fixed N. The term on the right
involving the same supremum has coefficient at most one half
after fixing the lower cutoff large enough. This proves (1)
for large h uniformly in N, hence for all h by monotonicity and
then in the limit by monotone convergence.

## 2. Transferring the rank cost

In the invariant law from CAUSAL normalize
\(\nu(e_0\ne0)=1\). At a nonzero carry at i let b be the first
site after the preceding nonzero carry. Then on the interval
\([b,i]\),
\[
       \log|x_l|=\log|x_b|+A_{b:l},\qquad
                        A_{u:v}=\sum_{u\le j<v}(t-\gamma r_j).
\]
For each integer \(h\ge1\) let \(N_i(h)\) be the number of these
sites with \(\log|x_l|\ge-h\). Put
\[
        Z_i=\log\left(1+\sum_{h\ge1}h^{-6}N_i(h)\right).
\]
Then
\[
                         \int_{e_0\ne0} Z_0\,d\nu<\infty.         \tag{2}
\]

Indeed sample a run by starting at a nonzero carry and shifting
to the next site b. Condition on the history there, consisting
of the entire D, earlier r and x through b. Use the true count
law until and including the next nonzero carry, and then extend
the counts by independent prior samples. Its relative entropy
against the product prior through any finite horizon is at most
the conditional expected sum of the costs in CAUSAL (1) on the
run. This follows by the chain rule and convexity, since at a
given step of the run the earlier carries and states are known
in the enlarged history and the decision whether the run has
already ended is known before this step. The criterion that the
previous site was a nonzero carry at the start is also known
in the history. After integration this bound is finite because
the successive runs partition the tower.

For the comparison prior take \(S_0=\log|x_b|, a=0\).
No crossing occurs through site i on the true run.
The variable \(2^{Z_i}\), truncated to count sites through any
finite horizon, is dominated by
\(1+\sum_{h\ge1}h^{-6}M(h)\) for the extended count process,
using the corresponding horizon. Its **prior** mean bound is
uniform by (1). More precisely, use this latter function of
counts alone in the relative entropy inequality
\(\mathbb E_P\log F\le D(P\Vert Q)+\log\mathbb E_Q F\).
It follows that the true mean of the truncated \(Z_i\) is
uniformly bounded. Let the horizon increase and use invariance
of the nonzero-carry return map to get (2).

## 3. Coding an ordinary location

Consider the X tail in ASSEMBLY starting at u. Suppose an
observer has been told all carries through a prefix and the
next unknown nonzero one is at i. If s denotes the contribution
of the known prefix, the residual is
\[
 X-s=2^{-W_u-A_{u:i}}x_i+
                     2^{-T_{u:N}}(\xi-\widetilde x_N).
\]
At an ordinary announcement at depth \(j\le T_{u:N}\) with
\(|\widehat X_j-s|>16\cdot2^{-j}\), using the cell midpoint,
the true term is within a factor two of the observed magnitude.
This same comparison applies with i replaced by **any** earlier
unknown site l, using the zero run. Therefore if
\[
       h_i=\lceil -\log|x_i|\rceil+3,
\]
the index i belongs to the list of still available sites l with
\[
    -h_i\le W_u+A_{u:l}+\log|\widehat X_j-s|\le 1 .
\]
In chronological order its rank is at most \(N_i(h_i+1)\).
One can code \(h_i\) and the rank in
\[
                        O(1+\log h_i+ Z_i)
\]
bits by a prefix code for positive integers. In particular the
rank overhead Z is integrable by (2), even for environments
whose drift stays unfavorable on arbitrarily long stretches.
The term \(\log h_i\) requires a separate argument.
