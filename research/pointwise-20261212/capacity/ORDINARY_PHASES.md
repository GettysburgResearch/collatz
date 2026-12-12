# Additive phases against a complete ordinary future

**Proposed written corollary of [LIFTED_PEAKS](LIFTED_PEAKS.md)
and [PR 225, local progression law (1)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md).**
Use $T(2z)=z$, $T(2z+1)=3z+2$ and let $Q_j$ count odd departures.
There are absolute $c,\delta>0$ with the following property.
Take any interval I of N consecutive positive integers, any integer
$j\ge\log_2 N$, and any reduced rational $a/b$ with
$2\le b\le N^c$. Then, uniformly in the translation of I,
$$
 \boxed{\quad
  \frac1N\sum_{p,y}
      \left|\sum_{\substack{x\in I\\Q_j(x)=p,\ T^j x=y}}
               \exp(2\pi i ax/b)\right|
             \ll (\log N)^{-\delta}.
 \quad}                                                          \tag{1}
$$
The upper bound applies to every bounded test of the joint grade
and endpoint, hence to any bounded test of the whole further
trajectory with subsequent grades. In particular for any binary
label invariant on every edge, its additive sum on I at such a
frequency has the indicated cancellation. If the label is
invariant only above a fixed boundary, the same follows whenever
all states before the observation are above that boundary.
This compares phase averages within I, without any hypothesis
on its location or the density of a label.

For the proof take $t=\lfloor c_0\log_2 N\rfloor$ with $c_0>0$
sufficiently small and $c=c_0/2$. Split the input by its residue
u modulo $2^t$. At that residue let $q=Q_t(u)$. If
$x=u+2^t v$, then
$$
                  T^t x=3^q v+T^t u.
$$
Decompose the denominator as $b=2^d b_0$ with $b_0$ odd, so
$d\le t$ for large N. Split further by $v\bmod b_0$. Conditional
on u and this second class, the law of $(Q_j(x),T^j x)$ differs
in total variation by $O((\log N)^{-2})$ from a probability
$P_q$ depending on the two residues only through q.

Indeed the states after t steps are a single class of step
$3^q b_0$ inside the affine image of the original interval
at that prefix. Up to endpoints this image is the real interval
$3^q2^{-t}I$ translated by the nonnegative affine intercept
of the word, which is $O((3/2)^t)$. Use the half-open real
interval with the given integer endpoints for I. Its image
has length $3^q2^{-t}N$ with logarithm comparable to $\log N$.
The number of positive integers in it differs from that length
by at most two. Choose $c_0$ small enough that $3^q b_0$ satisfies
the small-power condition in PR 225 with exponent two and
$j-t$ exceeds its date threshold for every q. Thus the restriction
to that class can be removed when observing the grade and endpoint
after $j-t$ more steps. Moving the unrestricted interval back by
the intercept costs a negative power of N by endpoint counting.
Use as $P_q$ the resulting unrestricted law with q added to
the grade.

The joint input residues have total variation error
$O(2^t b_0/N)$ from uniform by ordinary integer counts, since
they form a complete partition modulo $2^t b_0$. We may therefore
replace the joint output laws by $P_q$ and average the phases
uniformly on these residues, with the total errors above in
sum norm. If $b_0>1$, summing the phase over the second class
at each u gives zero. For $b_0=1$ the remaining sum norm is
at most
$$
      \sum_{q=0}^t
       \left|2^{-t}\sum_{0\le u<2^t:Q_t(u)=q}
                           \exp(2\pi i au/b)\right|.
$$
This is $O(t^{-\delta})$ by (1) of LIFTED_PEAKS with entirely
constant terminal tests, since $b\mid 2^t$. This proves (1).
The sum estimate need not give an individual residue comparison
when b is a large power of two. For example a prescribed binary
prefix can force an atypical initial grade.
