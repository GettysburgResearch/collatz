# Real convolution entropy at a sparse set of scales

This proposed written lemma has an error controlled by the number of
nonzero source digits. It can be used when that number is sublinear in
the available precision. All logarithms and entropies here are binary.
Use \(h\) for differential entropy and \(H\) for discrete entropy.

Let \(X,Y\) be independent bounded real variables, \(Y\) in an interval
of length at most two. Let \(N\ge1\) be a resolution, and write
\(H_N(V)=H(\lfloor2^N V\rfloor)\). Assume
\[
 X=c+\sum_{i\ge0}a_i R^{-i}+\zeta,\qquad R>1,\qquad
   |\zeta|\le C_0 2^{-N},\qquad
   K=\mathbb E\#\{i:a_i\ne0\}<\infty,                              \tag{1}
\]
with a fixed finite real alphabet for the \(a_i\), arbitrary
dependencies in this representation, and fixed translation c.
For \(m\ge1,\ \tau>0\) count the nearly uniform windows
\[
 U=\#\{0\le j\le N-m:H_{j+m}(X)-H_j(X)\ge m-\tau\}.
\]
Then for every \(\epsilon>0\) there is a constant C depending on the
fixed parameters but **independent of N** such that
\[
                 H_N(Y)\le C(1+I(Y;X+Y))+\epsilon K+2U.            \tag{2}
\]
If the differential entropies are finite, the mutual information is
exactly \(h(X+Y)-h(X)\). In particular (1) allows a uniform smoothing
at a scale much smaller than \(2^{-N}\). The estimate may be integrated
over any side information making the variables independent in each
conditional law, including an observed integer part of Y.

For the walk \(Qx_{i+1}-Px_i=e_i\), \(R=P/Q>1\),
\(|x_i|\le1/2\), one can use \(a_i=-e_i/P\) up to time t and zero
afterwards, since the residual is \(R^{-t}x_t\). Any
\(N\le t\log_2 R\) is allowed. No separation of the digits is assumed.

## 1. A budget for seeing a spread

For \(u\) uniform on \([0,1)\), let \(V_j^u=\lfloor2^j(V-u)\rfloor\)
and \(B_j^u(V)=V_{j+1}^u-2V_j^u\) for \(j\ge0\). The grids of a
given shift are nested. We first show
\[
 \sum_{j=0}^{N-1}\int_0^1
  \mathbb E\min_{b=0,1}\Pr(B_j^u(X)=b\mid X_j^u)\,du
                                               \le C(K+1).         \tag{3}
\]
These summands measure the optimal probability of a prediction
mistake given the coarser cell. An entropy upper bound alone would
generally lose a logarithm here.

Normalize each nonzero summand in (1) as \(\alpha R^{-s}\),
\(s\in\mathbb Z,\ 1\le|\alpha|<R\). Choose a sufficiently large
integer B depending only on R. Whenever two current terms have
scales s differing by at most B, replace them by their sum,
renormalizing, or discard both on exact cancellation. Fix a
deterministic order for the procedure. The list of final mantissas
in order of increasing s, **without** their scales, admits a
prefix code of length \(O(1+k)\) when initially k terms were
nonzero. Indeed record the ordered forest of binary merge trees
in preorder with leaf, internal and end tags, the original
mantissa from a finite list at each leaf, and the signed relative
scale from \([-B,B]\) at each internal node. These data determine
the new mantissa exactly. Discarded trees need not be recorded.
Consequently this list W has \(H(W)\ll1+K\).

Write the final terms in order as \(w_1,\ldots,w_l\). The sum of
absolute values after each term is at most \(\rho |w_i|\) for
a constant \(\rho\) as small as desired by taking B large, by
the geometric series. Given W and a coarse cell of width
\(r=2^{-j}\) containing X, start with \(S=c\), use the midpoint
z of the cell, and recover successive leading terms while
\(|z-S|>M r\) and terms remain, for a large fixed M. At each
such step the next scale is recovered by rounding
\(-\log_R(|z-S|/|\alpha_i|)\) to the nearest integer and adding
\(w_i\) to S. Indeed \(z-S\) differs from \(w_i\) by at most
\(\rho |w_i|+(1+C_0)r\), and the test implies
\(|w_i|>(M-1-C_0)r/(1+\rho)\). Choose \(\rho\) small and then M
large to give relative error small enough for correct rounding.
When the test stops with a term remaining, \(|w_i|\le C r\)
for that next term, and \(|X-S|\le C|w_i|+C_0 2^{-N}\).

Predict the next cell by the location of S. For fixed source data,
a mistake requires a grid boundary of width \(r/2\) between S and X.
Sum over the possible stopping prefixes. For each remaining term
the probability over u is \(O(|w_i|/r+2^{-N}/r)\), and that term
is eligible only when \(|w_i|\le C r\). The fully recovered prefix
costs \(O(2^{-N}/r)\). The sum over j for each prefix is \(O(1)\).
This gives \(O(1+K)\) expected mistakes using W.

Removing W costs \(O(H(W))\) further expected mistakes. Indeed for
two binary laws q and p, with error probabilities \(e(q),e(p)\)
for their best constant predictions,
\[
                     e(p)\le 2 e(q)+C D(q\Vert p).
\]
Use the minority symbol under q. If its probability under p exceeds
twice that under q, divergence controls that p-probability by the
binary lower-tail bound (or the squared Hellinger distance).
Apply this to the bit laws with and without W and sum the
conditional mutual informations by the chain rule. This proves (3).

Fix any large dyadic A and \(0<\eta<1/16\). At each scale j with
\(r=2^{-j}\), \(Ar\le1\), take an independently randomly shifted
grid of width \(Ar\) for X and let I denote its observed cell.
Write
\[
 p(I)=1-\sup_{z}\Pr(|X-z|\le\eta r\mid I),\qquad
                  p_j=\mathbb E_{u,I}p(I).
\]
Then
\[
                       \sum_j p_j\ll_{A,\eta}1+K.                  \tag{4}
\]
Indeed predict finer cells successively to width at most \(\eta r\).
A mistake at any first erroneous step costs at most that step's
optimal error averaged using the actual past. Apply (3) with
bounded overlap of the scales, charging the bounded number of
end scales trivially.

## 2. Random cuts of Y

Independently shift the nested grids for Y by uniform v. Given
\(Y_j^v\) the variable is in a cell of width r. Write B for its next
bit and t for the midpoint. In this conditional law put
\[
 h_B=H(B),\qquad
 D_B=\Pr(|Y-t|\le 2\eta r)\,H(B\mid |Y-t|\le 2\eta r),
\]
taking the weighted term to be zero for a null event. Then
\[
 \sum_{j<N}\mathbb E_{v,Y_j^v}D_B
       \le C_1\eta\big(H_N(Y)+1+\log(1/\eta)\big),                 \tag{5}
\]
with \(C_1\) absolute. In fact the left side at j is \(1/r\)
times the integral over all t of the **unconditional** weighted
entropy on the strip, since the strip lies inside the indicated
cell. Enclose the strip in a cell J of an auxiliary randomly
shifted dyadic grid of width \(s=2^{-l}r\) with
\(8\eta r\le s<16\eta r\). This succeeds with probability at least
one half at each t, and enlarging the conditioning event increases
its probability times the binary entropy by concavity.

For t integrated through J, the weighted entropy of
\({\bf1}_{Y<t}\) on J is bounded in integral by s times
\[
 \sum_{k\ge0} 2^{-k}
   \sum_{\substack{J'\subseteq J\\ |J'|=2^{-k}s}}
          \Pr(Y\in J') H(\text{next bit}\mid Y\in J'),
\]
using the auxiliary subdivisions. Indeed in the chain rule for
the threshold test, a subdivision can contribute only when its
parent cell contains t. Its contribution is then at most the
next-bit entropy. The test is determined by all subdivisions
apart from immaterial endpoint conventions. Sum over J and j.
For each k the contributing scales \(j+l+k\) cost at most
\(H_N(Y)+1+l+k\) by the chain rule, since a shifted cell partition
at resolution N costs at most one more bit than the original.
The geometric weights and \(s/r<16\eta\) give (5).

## 3. Narrow cells and rare input digits

Work conditionally in one Y cell as above. Write \(Z=X+Y\).
Revealing the shifted coarse X cell I gives the comparison
\[
              I(B;Z)\ge\mathbb E_{u,I}I(B;Z\mid I,u)-h_B/A.        \tag{6}
\]
In this display the expectation on the right means the average
of the individual conditional-law informations. For fixed u, B
is independent of I. Given Z, the possible interval for X has
width r and determines I unless it crosses a coarse boundary.
On that exceptional event the additional information is at most
the conditional entropy of B given Z, bounded by the conditional
mean of \(-\log\Pr(B)\) at the realized bit. Averaging over u,
the crossing probability is at most \(1/A\) pointwise in Z.
This yields the relative loss in (6), with no constant error
per scale.

There are absolute \(c_1,c_2>0\) with the following property.
Suppose \(D_B\le c_1 h_B\). For every \(\lambda>0\) there is
\(p_0>0\) such that on a cell I with \(p=p(I)\le p_0\),
\[
                   I(B;Z\mid I,u)\ge c_2 h_B-\lambda p.            \tag{7}
\]
Let C be the event that X is within \(\eta r\) of a maximizing
center in I. On C the conditional entropy of B after seeing Z
is at most \(D_B\), since the only ambiguous observations come
from the indicated strip, and C is independent of Y. More
explicitly, if the possible Y interval from Z and C straddles t,
all its values lie in the strip. The entropy on that subevent,
weighted by its probability, is at most the weighted strip
entropy by concavity.

Let q be the minority bit probability, assuming \(q>0\).
When \(q<p^2\), \(h_B\le h_2(p^2)\le\lambda p\) for sufficiently
small \(p_0\), where \(h_2\) denotes binary entropy. When q is
bounded below by an absolute small constant, the bound
\(H(B\mid Z)\le D_B+h_2(p)+p\) in the conditional cell suffices.
For the other cases put \(a=\log(1/q)\), and let E be the set of
observations where the posterior probability of the minority bit
given C is at least \(\sqrt q\), taking probability zero where
undefined. Then
\[
   \Pr(Z\in E)\le p+\sqrt q\le2\sqrt q,\qquad
   q a\,\Pr(Z\notin E\mid\text{minority})\le p q a+2D_B.
\]
The second inequality follows by charging at least \(a/2\)
conditional surprisal on the minority event outside E on C.
Using just the minority contribution to the mutual information
and testing E in its relative entropy gives the lower bound
\[
 q\left[(a/2-1)\Pr(Z\in E\mid\text{minority})-1\right].
\]
For all sufficiently large a this is at least a fixed positive
multiple of \(h_B\) if \(c_1\) and \(p_0\) are small enough,
since \(qa\le h_B\le q(a+\log_2 e)\). This proves (7).

## 4. Broad scales and a real primitive

For any fixed \(q_0>0\), still assuming \(D_B\le c_1 h_B\), if
both bit probabilities are at least \(q_0\) and \(I(B;Z)\) is
sufficiently small then X has a nearly uniform m-window near j.
Here the information does **not** condition on a coarse X cell.
To see this let \(\nu_0,\nu_1\) be the two conditional Y laws.
Their means differ by \(\Delta\ge c\eta r\), with \(c>0\)
depending on \(q_0\). Otherwise both laws would have all but
arbitrarily small probability in the strip, by Markov applied to
the nonnegative distances from t on their respective sides.
This contradicts \(D_B\le c_1 h_B\) by compactness or continuity.

Put \(\mu={\cal L}(X)\) and let
\(\beta=F_{\nu_0}-F_{\nu_1}\) be the difference of the two
cumulative distribution functions. It is nonnegative, supported
on an interval of width r, and has integral \(\Delta\). By
Pinsker's inequality the density \(g=\mu*\beta/\Delta\) has
total variation as a function on the real line at most
\[
    \frac{\|\mu*\nu_0-\mu*\nu_1\|_{\rm TV,norm}}{\Delta}
                  \ll_{q_0,\eta} \frac{\sqrt{I(B;Z)}}r.            \tag{8}
\]
Here the numerator is the full variation norm of a signed measure,
and the distributional derivative of g is the indicated signed
measure divided by \(\Delta\).

Translate \(\beta/\Delta\) to support in \([0,r]\), so the
correspondingly translated g is the law of \(X+V\) with
\(0\le V\le r\) independent. Take the ordinary dyadic partition
of width \(2^a r\), where a is a sufficiently large fixed integer.
On replacing g by its average on each cell, the \(L^1\) change is
at most \(2^a r\) times its variation, by summing oscillations.
The averaged density gives exactly uniform conditional m-bit
blocks on these cells. The probability that \(X+V\) and X differ
at the subdivision of width \(2^{a-m}r\) is bounded by the
probability for \(X+V\) of lying within r of those boundaries.
By the \(L^1\) bound this is at most
\(2^{1+m-a}+O_{q_0,\eta}(2^a\sqrt{I(B;Z)})\).
Consequently the joint law of the coarse cell and m finer
digits of X is arbitrarily close in total variation to one with
uniform conditional digits, by first choosing a large and then
the information threshold small. This gives conditional entropy
at least \(m-\tau\) by continuity on the finite digit alphabet,
uniformly in the number of coarse cells. For instance couple the
two joint laws with error p, condition on success or failure,
and pay at most \(h_2(p)+pm\) in conditional entropy loss.
Thus \(j-a\) is counted by U when \(j\ge a\), taking \(a\ge m\).

## 5. Accounting for the information

The shifted bit entropies in Section 2 sum to at least
\(H_N(Y)-O(1)\). For each shift the corresponding bit informations
given their coarser Y cells sum to at most \(I(Y;Z)\) by the chain
rule. Discard cells with \(D_B>c_1 h_B\). By (5), choosing
\(\eta\) sufficiently small first, this costs at most
\(H_N(Y)/4+O(1)\) in the entropy sum.

Choose A so large that \(1/A<c_2/4\). If \(p_j\le p_0/2\), at
least half the shifted X cells in probability have \(p(I)\le p_0\).
On every retained Y cell, (6) and (7) give
\[
                   I(B;Z)\ge(c_2/4)h_B-\lambda p_j.
\]
By (4) choose \(\lambda>0\) so small that the resulting total
error in solving for the bit entropies is at most
\(\epsilon(K+1)/4\). This fixes \(p_0\). The remaining indices,
with \(p_j>p_0/2\), number at most \(C'(K+1)\) by (4).
On these indices discard Y cells with minority probability
below \(q_0\), choosing \(q_0\) so small that this further costs
at most \(\epsilon(K+1)/4\). For all other retained cells
Section 4 bounds the bit entropy by a fixed multiple of its
information unless \(j-a\) is counted by U. Those exceptions
cost at most U in all, since each index costs at most one bit.
The bounded initial range \(j<\max(a,\log_2 A)\) costs \(O(1)\).
Rearranging proves (2).
