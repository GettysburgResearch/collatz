# Transmission of trit entropy through a maximal inverse word

This proposed theorem uses the finite-scale real smoothing argument
of [DEPENDENT §2](../iris/DEPENDENT.md) and the stationary Syracuse
entropy formula of [ERGODIC](../surplus/ERGODIC.md). It concerns
actual integer states, with arbitrary initial distributions, including
a fixed supplied root. Logarithms and entropies are binary.

Use the [ROOTS](ROOTS.md) inverse convention
\[
 X_j=(2^{e_j}X_{j-1}-1)/3,\quad
 T_j=\sum_{i\le j}e_i,\quad l_j=T_j-\gamma j,\quad\gamma=\log_2 3 .
\]
All gaps are positive integers and the states are positive odd
units. Write \(\pi\) for iid geometric gaps of mean \(u>1\),
\(h=H(u)=u\log u-(u-1)\log(u-1)\), and assume
\[
                 \beta=h-\gamma>0,\qquad d=u-\gamma>0 .
\]
For length n let the initial state and the legal word W be random.
Assume the empirical local gap law converges in probability to
\(\pi\), \(\mathbb E T_n/n\to u\), and
\[
                     H(W\mid X_0)\ge\beta n-o(n).                 \tag{1}
\]
Thus the number of choices after the starting state is given has
the largest possible entropy rate for this local law. For each
date and trit length put
\[
             D_i(m)=\gamma m-H(X_i\bmod 3^m).
\]

**Main estimate.** If \(m/n\to r>0\), then
\[
              D_0(n+m)-D_0(n)\ge D_n(m)-o(n).                     \tag{2}
\]
For \(0<r\le d/\gamma\), **unless** \(D_n(m)=o(n)\), the
inequality cannot be an equality up to \(o(n)\). More explicitly
if \(D_n(m)\ge\delta m\), \(\delta>0\), the right side can be
increased by \(\kappa m\) for some \(\kappa>0\) depending only
on \(u,\delta\) and a compact range of such r, eventually.
Section 4 gives an averaged consequence on all finer partitions
of the interior of W.

## 1. Conditional maximality

Put
\[
 C=\sum_{j\le n}3^{j-1}2^{T_n-T_j},\qquad
 L=C\bmod3^n\in[0,3^n),\qquad Y=(C-L)/3^n,\qquad G=(T_n,L).
\]
The trit projection of W is \(2^{-T_n}C\bmod3^n=X_0\bmod3^n\).
We have
\[
 H(W\mid X_0\bmod3^n)\le\beta n+o(n),\qquad
                  I(W;X_0\mid G)=o(n).                           \tag{3}
\]
For the first statement, given the trit projection and the
preceding gaps of W, each length-k block has known trit
projection to k trits, by the inverse relations. Partition into
fixed length k, averaging over offsets and mixing positions by
concavity of conditional entropy. The mixed gap law tends to
\(\pi_k\). Entropies converge by first moment bounds as in
ROOTS §3. The two end fragments cost \(o(n)\) for fixed k by
their bounded length and the bound on the expected total.
The per-letter upper bound is thus
\(h-H_\pi(\text{trit projection at }k)/k\), which tends to
\(\beta\) by ERGODIC. The second statement follows from (1),
the first, and \(H(T_n)=O(\log n)\) by comparison with a
geometric of the same mean.

All of (1) and (3) apply on each segment of relative length
bounded away from zero. Indeed the empirical law there also
tends in probability to \(\pi\) by ergodicity, and the mean
converges by uniform integrability of the gap at a uniform
position. These assertions follow by subsequential compactness
of the empirical distributions, or by convex decomposition
of the empirical law on the full word. For (1) on a segment,
split into the segment and the two surrounding portions, apply
the upper bound of (3) and use the entropy chain rule given
\(X_0\). A portion of length \(o(n)\) costs \(o(n)\) by the
composition bound with expected total \(O(n)\).

For any m put
\[
       Z=(2^{T_n}X_0-L)/3^n\bmod3^m,\qquad
       S=Z-Y\bmod3^m=X_n\bmod3^m,
\]
with least nonnegative representatives. Equation (3) gives
\(I(Y;Z\mid G)=o(n)\). Given \(T_n\), L is equivalent to
\(X_0\bmod3^n\), and given G, Z describes its next m trits
up to a bijection. Hence
\[
 \begin{split}
 H(Z\mid G)&=\gamma m-D_0(n+m)+D_0(n)+O(\log n),\\
 I(Y;S\mid G)
  &=H(S\mid G)-H(Z\mid G)+I(Y;Z\mid G)\\
  &\le D_0(n+m)-D_0(n)-D_n(m)+o(n).                              \tag{4}
 \end{split}
\]
This proves the weak inequality.

## 2. A real spread at almost every scale

At a physical scale j and width parameter b define
\[
 p_{j,b}=\mathbb E\left[\sup_v
       \Pr\big(Y\in[v,v+2^{j-b}]\mid G,\lfloor Y/2^j\rfloor\big)\right].
\]
We claim
\[
         \lim_{b\to\infty}\limsup_{n\to\infty}
                \frac1n\sum_{0\le j\le dn} p_{j,b}=0 .            \tag{5}
\]
Unlike a bound on total entropy, this precludes a positive
proportion of intermediate real scales with concentrated
conditional laws.

Fix a large integer k. Partition the gap word into complete
k-blocks with a uniform independent offset and two end fragments.
Give as data \(\mathcal R\) the initial state, the offset and
all the block and fragment totals. This includes G, since
\(L=2^{T_n}X_0\bmod3^n\). Given \(X_0\) the cost of these data
is \(O((n/k)\log(k+2))+o(n)\) by the total mean and concavity.
For a block starting at state i use the history \(\mathcal H_i\)
of these data and all preceding gaps. The block's trit
projection z is known. Write \(q_i\) for the conditional law
of the block given \(\mathcal H_i\). With a uniformly sampled
complete block and random offset,
\[
      \Pr\left(-\log q_i(e_{i+1:i+k})<\tfrac12\beta k\right)
                               =o_k(1),                           \tag{6}
\]
where here and below the notation means after an upper limit
in n.

Indeed the mean block entropy is at least
\(\beta k-O(\log(k+2))-o_n(1)\) for fixed k by (1), the cost
of \(\mathcal R\) and the chain rule. Its cross entropy with
\(\pi_k(\cdot\mid z)\) tends to \(hk-H_\pi(z)=\beta k+o_k(k)\).
Here the unconditioned word log probability is affine in its
total and the trit output has finite range for fixed k.
Thus the average divergence is \(o_k(k)\). With respect to
the mixed block law, the probability of a conditional
reference mass above \(2^{-3\beta k/4}\) tends to zero. This
holds under \(\pi_k\) by the law of large numbers and the
elementary bound
\(\Pr_\pi(\Pr_\pi(z)<3^{-k}2^{-\epsilon k})\le 2^{-\epsilon k}\)
for any \(\epsilon>0\), and the mixed law tends to \(\pi_k\)
for fixed k. Finally the negative part of the log likelihood
ratio has uniformly bounded expectation under its numerator
law by the exponential tail estimate. Markov's inequality on
the positive part proves (6).

Define the correction and the remaining scale at each position:
\[
        F_i=\tfrac13\sum_{i<s\le n}2^{l_i-l_s},
        \qquad r_i=l_n-l_i,\qquad
        X_n=2^{r_i}(X_i-F_i).
\]
At a uniformly sampled site \(F_i\) is tight. To see this,
choose \(\eta\in(0,d)\). A length-b gap block with net rise
below \(\eta b\) has vanishing frequency as first n then b
increase by empirical convergence and the law of large numbers.
Except for a vanishing fraction of starts, every sufficiently
long rightward interval of length at least \(C b\) then
has rise at least \(\eta/2\) times its length. Indeed any
violating interval contains a fixed positive proportion of bad
b-block starts. Sum the rises of all b-blocks contained in it,
using the uniform lower bound \(1-\gamma\) on single rises to
bound the two edge errors by \(O(b^2)\) and take C large.
The union of violating intervals has length at most three
times the sum of a disjoint subcollection, by greedy selection
in descending length, and hence has vanishing proportion.
The short terms in \(F_i\) are bounded in terms of b and the
remaining terms sum geometrically, proving tightness.

For each integer j in (5) use a crossing \(r_{i-k}>j\ge r_i\)
between successive full block boundaries, with the next k-block
also available. These crossings cover all but expected \(o(n)\)
digits at either end for fixed k: \(l_n/n\to d\) in mean, and
the end fragments and the first and last blocks have expected
total \(o(n)\) by uniform integrability at a random date. If
several crossings occur, any one suffices. Fix \(B>2(u+1)\).
Apart from \(o_k(1)n\) digits in expectation we can require
\[
               j-r_i\le Bk,\qquad r_i-r_{i+k}\le Bk .
\]
Indeed intervals with increments larger than \(Bk\) have
vanishing total length after normalization, by the mixed
k-block law, convergence of its mean, and the law of large
numbers. Each remaining crossing covers at most \(Bk+1\)
digits, so one can discard the preceding crossing of any
bad increment as well.

Take \(b=\lceil 2Bk\rceil+1\). The important point is
\(j-b\le r_{i+k}\). For the prediction problem in (5), any
rule based on G and \(\lfloor Y/2^j\rfloor\) can be used also
with \(\mathcal H_i\) revealed. In that history the crossing
locations and the quantities \(r_i,r_{i+k}\) are known.
Since
\[
               Y=(2^{T_n}X_0-L)/3^n-X_n ,
\]
on \(F_i\le K\) the observed coarse cell has at most \(K+2\)
possible values, up to integer rounding. For each of them,
success of the rule with \(F_{i+k}\le K\) confines the integer
\(X_{i+k}\) to at most \(K+3\) possibilities by the formula
for \(X_n\). Each determines its k gaps uniquely by forward
determinism. Outside (6)'s exceptional event, the conditional
chance of success with both corrections small is consequently
at most \(O((K+3)^2 2^{-\beta k/2})\), where we bound the
probability of the intersection without renormalizing.
Summing first over the at most \(Bk+1\) digits for each such
crossing and then over the blocks proves (5). The two large
correction errors are arbitrarily small by tightness at uniform
dates and randomization of the offset. Take K large and then
k large. Monotonicity extends the bound from these b to the
full limit.

## 3. The gain in the trit transfer

Suppose equality up to \(o(n)\) in (2). Then both informations
in (4) are \(o(n)\). Take \(J=\lceil\gamma m\rceil\), and enlarge
G to \(G'=(G,\lfloor Y/2^J\rfloor)\). Both conditional
informations can only decrease, by the chain rule. Replace Y
by \(Y'=Y\bmod2^J\), and use the ordinary real sum \(Z-Y'\)
in place of S. Given \(G'\), S determines the latter up to at
most four possibilities, so \(I(Y';Z-Y'\mid G')=o(n)\).
The spread estimate (5) holds for \(Y'\) given \(G'\) over
\(0\le j\le J\), since the extra quotient is known in the
coarse cell and \(J\le dn+o(n)\).

For clarity we describe the real smoothing step. Divide Z and
\(Y'\) by \(2^J\), using the ordinary dyadic grids. For each
j use the history \(W_j=(G',\lfloor Y'/2^j\rfloor)\).
By (5), for any prescribed small error fraction one can choose
a fixed b so that except on that fraction of indices and
histories every interval of length \(2^{j-b}\) has conditional
mass at most \(1/8\) for \(Y'\). In such a history split the
cell at a dyadic subdivision point of level b near the median.
The resulting bit B has both probabilities at least \(1/4\),
and the two conditional means differ by at least a fixed
positive multiple of \(2^{j-b}\) before rescaling. Indeed
take the first subdivision reaching mass \(1/2\), and the
mass in the neighboring b-cells is bounded by \(1/8\) each.

For any fixed \(l\ge b\), the two conditional informations
\[
 I(B;Z-Y'\mid W_j),\qquad
 I(\lfloor Y'/2^{j-l}\rfloor; Z\mid W_j)
\]
sum over \(l\le j\le J\) to \(o(n)\), by the chain rule with
overlaps at most l, defining B arbitrarily as a function of
the finer cell on the exceptional histories. Apply the
smoothing proof of [DEPENDENT (6)–(7)](../iris/DEPENDENT.md)
to the cell of width \(2^{j-J}\) for \(-Y'/2^J\), with the
two sides of this threshold as its bit. That proof uses just
the positive separation of means relative to the cell width,
the lower bounds on bit probabilities, and the threshold
being determined by the finer cell. One can use reflected
dyadic cells for the negative variable. Thus for any \(\tau>0\)
choose fixed a sufficiently large and then l sufficiently large.
Outside a further \(o(n)\) total of indices and histories, Z
has first-bit conditional entropy at least \(1-\tau\) in the
dyadic subdivision of width \(2^{j+a}\), conditional on the
coarse Z cell of that width and \(W_j\), averaged in that
history. This uses only indices with \(j+a\le J\).

Remove the Y part of \(W_j\) by concavity and sum over j. The
chain rule, followed by sending the error fraction and \(\tau\)
to zero, gives \(H(Z\mid G')\ge\gamma m-o(n)\). Hence by (4),
\(H(S)\ge\gamma m-o(n)\), as claimed. The strict quantitative
form follows by contradiction and diagonal selection of any
sequence with vanishing gain and fixed positive relative
deficit, passing to a limiting ratio r in the compact range.

## 4. Interior windows

Here is a consequence for the same inverse word. Partition
\([0,n]\) into J equal pieces and then each piece into J equal
pieces and so on, rounding endpoints. Let \(F_l\) be the sum
of \(D_i(v)\) over the \(J^l\) level-l intervals \((i,i+v]\),
divided by n. For each fixed integer \(J\ge2\),
\[
                    \lim_{l\to\infty}\limsup_n F_l=0 .            \tag{7}
\]
In particular the averaged gap entropy on the same pieces is
\(h-o(1)\) per site in those limits. This last assertion follows
from (1), (3) and the chain rule for a word and its own trit
projection.

To prove (7), fix any \(\delta>0\) and first group levels into
steps of size b, so that \(K=J^b\) is sufficiently large.
For each parent at such a step accumulate its K children in
order. On adjoining a child of length v starting at i, use (2)
on the already accumulated interval with \(m=v\). After the
first \(2+\lceil\gamma/d\rceil\) children, whenever
\(D_i(v)\ge\delta v\), the gain is at least \(\kappa v\) in
addition to that child deficit, for a fixed \(\kappa>0\) since
K is fixed. Thus up to errors tending to zero with n at every
fixed level, \(F_l\) is nonincreasing, and at a grouped step the
decrease is at least
\[
  \frac{\kappa}{\gamma}
     \left(F_{l+b}-\delta-\gamma(2+\lceil\gamma/d\rceil)/K\right)_+ .
\]
This follows by bounding each child deficit by \(\gamma v\).
All estimates are along the given sequence and apply on fixed
macroscopic subintervals by §1. Passing to subsequences or to
upper limits and iterating gives a limiting upper bound
\(\delta+\gamma(2+\lceil\gamma/d\rceil)/K\). Take K arbitrarily
large and \(\delta\) arbitrarily small. This proves (7).

The argument controls the interior average. The last endpoint
of the full word, or a single fixed descendant, is not covered
by that averaging alone.
