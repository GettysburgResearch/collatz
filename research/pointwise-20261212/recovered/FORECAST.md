# Coding a positive fraction of the forecast dates

[DOUBLING](DOUBLING.md) shows why a one-sided interval bound does
not force finite mean spacing. It does impose a restriction useful
in an independent random environment. All logarithms in this note
are natural. The crucial distinction is between coding every date
and coding a positive fraction of the dates.

## 1. Deterministic lemma

On integer sites \(1,\ldots,T\) mark
\(x_1<\cdots<x_M\) and put nonnegative weights of total at most
\(B M\) on the sites. Fix \(\alpha,C>0\). Suppose for any interval
\(I=[u,u+L)\) of integer sites in range, length \(L\ge1\), that
\[
 \#\{i:u-\alpha L\le x_i<u\}
       \le C h(I)\log(e+L/h(I)),                                  \tag{1}
\]
with \(h(I)\) the weight there and the right side zero at zero.
Then for any fixed \(0<\eta<1\) one can retain at least
\((1-\eta)M\) marks, in order \(z_1<\cdots<z_s\), so that
\[
             \sum_{i<s}\log(1+z_{i+1}-z_i)
                      \le C_{\alpha,B,C,\eta} M.                 \tag{2}
\]

A nonzero left side m in (1) implies
\(h(I)\ge c_C m/\log(e+L)\). Indeed the function on the right
is increasing in h, and substitution at this claimed lower bound
with \(c_C\) sufficiently small gives a value strictly below m,
using \(m\ge1\). Put \(g_j=x_{j+1}-x_j,\ j<M\). For an integer
\(A\ge2\) with \(\alpha(A-1)\ge2\), use disjoint test intervals
\[
                [x_j+A^l,x_j+A^{l+1}),\qquad
                     l\ge0,\quad A^{l+1}\le g_j .
\]
Each i with \(i\le j\) and \(x_j-x_i\le A^l\) contributes at least
\(c/(1+l)\) to the lower bound on the weight of that interval.
Consequently the charges
\[
 c_{ij}=\sum_{\substack{l\ge0:\ x_j-x_i\le A^l\\ A^{l+1}\le g_j}}
               \frac1{1+l},\qquad c_i=\sum_{j=i}^{M-1}c_{ij}
\]
satisfy \(\sum_i c_i\ll_{\alpha,C} BM\). Retain those with
\(c_i\le C'/\eta\) for a sufficient constant \(C'\).

Here is why the charge controls coding length. For fixed i let
\(v_j=\log_A(1+x_j-x_i)\). Summing \(1/(1+l)\) from
\(\lceil v_j\rceil\) through \(\lfloor\log_A g_j\rfloor-1\)
gives
\[
       \log_A g_j\le (v_j+2)\exp(c_{ij}).
\]
If the summation range is empty this inequality still holds.
Since \(1+x_{j+1}-x_i\le2\max(1+x_j-x_i,g_j)\),
\(v_{j+1}\le(v_j+3)\exp(c_{ij})\). Iteration starting from
\(v_i=0\) gives \(v_j\le3(j-i)\exp(c_i)\). Apply this with i
retained and j the next retained index. The index increments
telescope, proving (2).

## 2. An application to rare environments

Suppose for each large integer d and each site among T sites an
event is called bad, independently across sites, with probability
at most \(\exp(-c d)\) for some fixed c. Fix the constants in (1)
and \(B>0\). With probability tending to one as T tends to infinity,
for each fixed sufficiently large d, **any** marked set consisting
only of bad sites and admitting (1) with total weight at most BM
has \(M=O((1+\log T)/d)\). The weight assignment and marked set
may be chosen after observing the whole environment.

Indeed take \(\eta=1/2\). There are at most \(T\exp(C''M)\) candidate
lists in (2), by recording the initial site and then the successive
positive gaps in a prefix code costing \(O(\log(1+\text{gap}))\)
bits each. The probability for all sites on one such list is at
most \(\exp(-cdM/2)\). Summing over M larger than a sufficiently
large multiple of \((1+\log T)/d\) proves the claim. Independence
can be replaced by the same exponential bound on the cost of any
one prescribed list. No such conclusion follows from an additive
constant per test interval in (1) without further work.

## 3. Why an entropy forecast can have zero additive error

For the recurrence \(Q_i x_{i+1}=P_i x_i+e_i\) with integer carries,
half-open centered representatives, and coprime total products of
P's and Q's, fix a deterministic environment. Consider a prefix
interval J immediately preceding a test interval I. Given the state
at the start of J, its endpoint varies on a set with separation
at least \(1/\prod_{j\in J}Q_j\), and determines the whole prefix
by coprimality. Given the carries on I its initial state lies in an
interval of length \(\prod_{i\in I}Q_i/P_i\). Thus if
\[
      \prod_{i\in I}P_i/Q_i>\prod_{j\in J}Q_j ,
\]
the carries on J are determined by the earlier state and the
carries on I. In particular the sum over J of conditional branch
entropies given the history is at most the unconditioned entropy
of the carries on I. With a bounded alphabet, if h is the expected
number of nonzero carries on I, that entropy is at most
\(C h\log(e+L/h)\) by the chain rule and concavity. This has the
form of (1) without a boundary constant. The product hypothesis
is an actual condition. This calculation alone does not establish
that the required forecast holds in a varying environment.
