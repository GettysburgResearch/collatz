# Where the short trit spectrum must concentrate in logarithmic rank

**Scope update.** The [square-root period argument in PR 242](https://github.com/GettysburgResearch/collatz/blob/5e88fc0be43237fa4ee48393c0bdaef0f699f1ea/research/critical-20261213/cycle/CLOCK.md)
uses [CurvePeriods.irrationality_exponent at openai/math 0a7d702](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/Transcendence/CurvePeriods/ApproximationAndSubspace.lean#L15-L64).
The displayed Lean statement and field definition have been inspected
without rebuilding the external development. The integrals of
\(t^{-1}dt\) on the punctured affine line from 1 to 2 and 3 put both
logarithms in that field. Their irrational ratio has exponent two
under the cited theorem. Together with
\(0<(\sum_i a_i)/p-\log_2 3\ll 1/s\), this implies
\(s\le p^{2+o(1)}\) for all growing positive odd cycles.
**Under that input the cycle range below is empty.** We retain the
analytic reduction under its explicit hypotheses as a separate test
that does not require this exponent-two theorem.

**PROPOSED written theorems.** Let p be the least odd period of a
primitive positive odd cycle, with minimum s. Suppose
\[
     2^{a_i}x_{i+1}=3x_i+1,\quad a_i\ge1,\quad x_i<4s,\qquad
             p\to\infty,\qquad p^{2.53}\le s\le p^{3+o(1)}.
\]
The two necessary conditions below take **only p** as input. Neither
uses a zeta estimate. For the indicated height range see the
source-qualified discussion of [LAG_MOMENTS](LAG_MOMENTS.md).
Write \(e(x)=\exp(2\pi i x)\), \(\gamma=\log_2 3\).

## 1. Two tests

Use first \(\beta=2.14\), and set
\[
    n=\lceil\beta\log_3 p\rceil,\quad Q=3^n,\quad
    K=\lfloor Q/(100p)\rfloor,\quad
    b(k)=\lfloor p\{p\log_2 k\}\rfloor,\qquad 1\le k<K .
\]
Partition \([0,1)\) at the fractional parts of \(-i\gamma\),
\(0\le i\le n\). Choose the midpoint u of a longest interval, taking
the leftmost in a tie. Put \(B_i=\lfloor u+i\gamma\rfloor\) and
\(b_i=B_{i+1}-B_i\). In chronological order pair each winding one
with the following two when present. The other dates are singletons.
At a letter with first date i and length l use
\[
 d_i=3^{n-i-l}2^{B_i-B_n}\pmod Q,\qquad
 D_1=\{0,1\},\qquad D_2=\{0,2,5\}.
\]
Negative powers here denote modular inverses. Define
\[
 W(k)=\prod_{i\ \mathrm{first\ date}}
             \left|\sum_{z\in D_l}e(k d_i z/Q)\right|,
       \qquad B_j^*=\sum_{\substack{1\le k<K\\b(k)=j}}W(k).
\]
The first test is
\[
      \boxed{\quad \mathcal B(p)=K^{-2}\sum_{j=0}^{p-1}(B_j^*)^2
                                     \ \ge\ p^{-o(1)}.\quad}          \tag{1}
\]
In particular, an upper bound saving **any** fixed power would exclude
this sequence of cycles. Under Lindelöf, independently permuting the
full-period array into the tested locations, as specified in §5, gives
an expected value \(O(p^{-0.022})\). This comparison uses the complete
moment calculations in
[WIENER](https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/cycles/WIENER.md).
A large absolute value at a single frequency is insufficient for (1)
unless enough mass accumulates in its bin.

The second test uses **complex** coefficients and removes diagonal
terms. Here one may use any fixed \(2.14\le\beta\le2.90\), including
\(\beta=2.90\). In the residue circle modulo Q form
\[
   A=\left\{\sum_{i=0}^{n-1} 3^{n-1-i}2^{B_i-B_n}
                   +\sum_{i\ \mathrm{first\ date}}d_i z_i:
                          z_i\in D_l\right\}.
\]
Take **any** subset \(A'\subseteq A\) maximal by inclusion subject to
circular distances at least \(8p\) between distinct members. One rule
is to scan A by increasing least residue and keep each eligible member.
Use
\[
         c_k=(1-k/K)\sum_{a\in A'}e(-ka/Q),\qquad 1\le k<K.          \tag{2}
\]
The lists in §3 depend on p and K alone. On each list take the
initial segment maximizing the squared absolute value of the sum
of the \(c_k\). Then
\[
 \boxed{\quad
 \mathcal C(p)=\frac1{K^2}\sum_{\text{lists}}
       \max_{\text{initial segment }J}
              \left|\sum_{k\in J}c_k\right|^2
             \ \ge\ p^{-o(1)} .
 \quad}                                                             \tag{3}
\]
At \(\beta=2.90\) the contribution of **all diagonal terms** of the
maximizing segments is \(O(p^{-0.385})\). The same upper bound holds
in expectation if we independently change each coefficient's sign,
using the *same* random sign at repeated occurrences of k, and then
maximize. Thus (3) needs off-diagonal phase agreement even after
pruning any clusters of nearby allowed residues. Its sign comparison
is unconditional.

The [earlier RANK_MASK](https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/cycles/RANK_MASK.md)
uses absolute near-ratio incidences of width depending on s.
Here we use fixed logarithmic bins, and in (3) retain the complex
signs. The reduction to a dilation sum is related to
[CHIRP](../chirp/CHIRP.md).
Here the central estimate is a mean square over **one fractional
rank**, including its derivative, for arbitrary integral rank
translations. It avoids a pointwise estimate for an exponential sum.

## 2. The cycle implies a positive average

Lift each odd state x to \(Y=cx\) in \([2s,4s)\) using \(c=1,2\).
In increasing rank order \(Y_0<\cdots<Y_{p-1}\), one temporal step is
\[
      r\mapsto r+\sum_i a_i\bmod p,\qquad
      2^bY'=3Y+c,\qquad b=\lfloor r/p+\alpha\rfloor,\quad
                     \alpha=p^{-1}\sum_i a_i.
\]
Indeed the lifted numerators strictly increase, their folded images
with winding two precede all those with winding one, and the b's
sum to \(\sum a_i\) by cancellation of the tag exponents. The product
identity gives \(3<2^\alpha\le3+1/s\). The normalized label
\(2^{-r/p}Y_r\) changes by at most two on a temporal step by the
displayed equations, and \(Y_0=2s\). In particular, writing
\(\rho=2^{1/p}\),
\[
                    |Y_r-2s\rho^r|\le4p.                           \tag{4}
\]
These are the facts in the rank argument of
[ORDER](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/ORDER.md).

There are \(\gg p/n\) starts with the prescribed n-step winding word.
In fact the middle half of the selected interval has length at least
\(1/(2n+2)\), and \(n|\alpha-\gamma|=O(n/s)\) preserves every floor
there. The starts run over a full grid of p initial rank phases. A
winding one forces \(c\le c'\), since the native valuation is
\(b+\log_2 c'-\log_2 c\ge1\). Thus a paired start has
\(3(c_i-1)+2(c_{i+1}-1)\in D_2\). Iterating the lifted equation now
puts every terminal Y in A modulo Q. The number of choices of the
letters is
\[
       N=2^{(2\gamma-3)n+O(1)}3^{(2-\gamma)n+O(1)}
         =Q^{a+o(1)},\qquad a=4-\gamma-3/\gamma<0.52225.           \tag{5}
\]
They give distinct residues by reducing from the newest letter,
since the choices are distinct modulo \(3^l\). For the first test
take \(A'=A\) in (2), so \(|c_k|\le W(k)\).

In both tests every indicated terminal label is within \(8p\) of
some element of \(A'\) on the circle. Use the kernel
\[
      G(x)=K^{-1}\sum_{|k|<K}(1-|k|/K)e(kx/Q)
                    =K^{-2}\left|\sum_{h=0}^{K-1}e(hx/Q)\right|^2 .
\]
It is nonnegative and at least \(1/2\) within \(12p\) of zero, since
all the cosines in its first expression then exceed \(1/2\).
Summing \(G(2s\rho^r-a')\) over \(a'\in A'\), then averaging over r,
gives \(\gg1/\log p\) by (4). Its constant term is at most
\(N/K=p^{1-\beta(1-a)+o(1)}\), a power saving. For
\[
             S(k)=p^{-1}\sum_{0\le r<p}e(2sk\rho^r/Q)
\]
we conclude that
\[
                 \left|\sum_{1\le k<K} c_k S(k)\right|
                          \gg K/\log p .                           \tag{6}
\]

## 3. Decomposition and the one-rank mean square

Divide \(1\le k<K\) into bands \(M\le k<2M\) for powers of two M,
with the usual final truncation. Write \(T=2sM/Q\). Discard bands
with \(T<p/32\). There the first derivative of
\(2sk\rho^r/Q\) in r increases between positive constant multiples
of \(T/p\) below \(1/2\). Thus \(|S(k)|\ll1/T\) by the elementary
first derivative estimate. To see this directly, write the summand
as the difference of two successive summands divided by one minus
the phase ratio, and sum by parts. The reciprocal factor has
constant real part and monotone imaginary part of size \(O(p/T)\).
The discarded contribution to (6), divided by K, is
\[
         \ll (\log p)N Q/(sK)\le p^{1+\beta a-2.53+o(1)}=o(1/\log p).
\]
For \(\beta=2.90\) the exponent before the vanishing error is
below \(-0.0154\).

Here are the lists in (3), including **all** bands in their
definition so that s plays no role in the test. In a band write
\[
       p\log_2(k/M)=m_k+v_k,\qquad m_k\in\{0,\ldots,p-1\},
                        \quad 0\le v_k<1 .
\]
Since M is a power of two we have \(b(k)=\lfloor p v_k\rfloor\).
Decompose the half-open interval of integers \([m_k,m_k+p)\)
into its maximal dyadic intervals I, using endpoints that are
multiples of their length. Enter k once in each list indexed by
\((M,I,b(k))\) so obtained. Sort each list by increasing \(v_k\),
breaking ties by k. Each k occurs \(O(\log p)\) times, since a
maximal dyadic decomposition uses at most two intervals per length.
For \(I\subseteq[0,2p)\) put
\[
     F_I(v)=p^{-1}\sum_{r\in I} e(T\rho^{r+v}),\qquad
     R_{I,j}=\sup_{v\in J_j}|F_I(v)|+\int_{J_j}|F'_I(v)|\,dv,
                 \quad J_j=[j/p,(j+1)/p].
\]
The exact identity is
\[
                 S(k)=\sum_{I\text{ selected for } k}F_I(v_k).    \tag{7}
\]
For every retained band we claim
\[
              \sum_{I\ \mathrm{dyadic}}\sum_{j=0}^{p-1}R_{I,j}^2
                                    \le p^{o(1)}.                  \tag{8}
\]

For the proof first allow dyadic intervals in \([-p,2p)\). For
\(d=0,1\),
\[
     \int_0^p |F_I^{(d)}(v)|^2\,dv
             \ll (T/p)^{2d} \frac{|I|\log(2p)}p.                   \tag{9}
\]
To check this expand and set \(x=2^{v/p}\in[1,2]\). Apart from
\(O((T/p)^{2d})\) and the normalization \(1/p\) from the two sums
and change of variable, a pair r,t costs
\(O(\min(1,1/(T|\rho^r-\rho^t|)))\), interpreted as one on the
diagonal. This follows by one integration by parts against the
smooth amplitude \(x^{2d-1}\). Since \(T\ge p/32\) and
\(|\rho^r-\rho^t|\gg |r-t|/p\), summing gives (9).

For every \(h=0,\ldots,p-1\) we have
\(F_I^{(d)}(v)=F_{I-h}^{(d)}(v+h)\). A translated I decomposes into
\(O(\log p)\) dyadic intervals in \([-p,2p)\). At fixed h each
piece belongs to at most \(O(\log p)\) decompositions because the
original intervals of each length are disjoint. Apply Cauchy to
these pieces, sum over I in \([0,2p)\), integrate over
\(0\le v\le1\), and average over h. The right side of (9) summed
over the enlarged collection now has the additional factor
\(O((\log p)^2/p)\). As the sum of interval lengths is
\(O(p\log p)\), this yields
\[
        \sum_I\int_0^1|F_I^{(d)}(v)|^2\,dv
                            \ll (T/p)^{2d}p^{-1}(\log p)^4 .
\]
On each \(J_j\), the supremum is at most the mean absolute
value plus the integral of the absolute derivative. Apply Cauchy
on \(J_j\) and sum. The resulting bound in (8) is
\(O((1+T^2/p^4)(\log p)^4)\), sufficient since \(T\le p^{2+o(1)}\).

## 4. The two lower bounds and the diagonal

On each list (7), summation by parts gives
\[
     \left|\sum_{k\ \mathrm{on\ list}} c_k F_I(v_k)\right|
            \le R_{I,j}\max_{J\text{ initial}}\left|\sum_{k\in J}c_k\right|.
\]
Apply Cauchy over all lists on the retained bands. Equation (8)
sums to \(p^{o(1)}\) over these bands. Thus (6) gives (3), even for
the unpruned set. In that case each maximum is bounded by the
sum of the W's on its list. At each bin the sum over lists of
these upper bounds is at most \(O(\log p)B_j^*\), by the occurrence
count. This proves (1).

For the pruned set we have
\[
       \sum_{1\le k<K}|c_k|^2\ll K N\log(2N).                     \tag{10}
\]
Drop the taper, expand the squares, and sum over k first. For
a fixed \(a'\) the contributions of the other points in order of
distance are bounded by \(O(Q/(ip))\) at position \(i\ge1\) by the
geometric sum and separation. This proves (10). Each occurrence
costs \(|c_k|^2\) on the diagonal, so even counting each occurrence
we get at most
\[
         p^{1-\beta(1-a)+o(1)}                                    \tag{11}
\]
after dividing by \(K^2\). This proves the stated diagonal saving.

With random signs a partial sum on a list is a sum of \(O(\log K)\)
dyadic subsums. The maximum squared is bounded by \(O(\log K)\)
times the sum of squares of all dyadic subsums. In expectation
each subsum costs exactly its diagonal, so each list costs at
most \(O((\log K)^2)\) times its full diagonal. Summing proves
(11) also for this expectation. This reasoning uses independence
only within each list.

## 5. A comparison for the positive weights

For this section alone assume the Lindelöf bound
\(|\zeta(1/2+it)|\ll_\epsilon(1+|t|)^\epsilon\) as discussed in
[LAG_MOMENTS](LAG_MOMENTS.md). Let \(D_j\) count the k's in bin j.
Then
\[
                     \sum_j D_j^2\le (K+K^2/p)p^{o(1)}.            \tag{12}
\]
Indeed the variance proof of [LAG_MOMENTS §3](LAG_MOMENTS.md)
at radius \(1/p\) bounds the integrated square of the count
of ordinary logarithms from a dyadic M band by
\((M/p+M^2/p^2)p^{o(1)}\), using a smooth nonnegative majorant
for the band. Each same-bin pair is counted on an arc of length
at least \(1/p\). Cauchy over the bands gives (12).

Uniformly permute the Q numbers \(W(0),\ldots,W(Q-1)\), then use
the entries at \(1\le k<K\) in (1). By (5) the mean square over
the full period is N, and the mean is at most \(Q^{0.2284}\) for
large p by [WIENER §1](https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/cycles/WIENER.md).
This latter bound uses the uniform conditional one-letter means
\(4/3,13/8\) at the two sizes. At distinct positions the expected
product under permutation is at most the square of the mean.
Consequently the expected value of the statistic is at most
\[
     N/K+Q^{0.4568} K^{-2}\sum_j D_j^2
             \le p^{-0.022385+o(1)}+p^{-0.022448+o(1)}
                         =O(p^{-0.022}).
\]
Both comparisons in this note are benchmarks. The actual
coefficients have definite phases and their order is fixed.

## 6. Replay and remaining gap

[RankBins.lean](RankBins.lean) checks the finite arithmetic
steps specified in its comments with Lean 4.36.0 and Std.
[check_rank_bins.py](check_rank_bins.py) checks the decomposition,
coefficients, kernel coverage and numerical margins, and evaluates
the statistics on finite examples. Run

~~~sh
lean -DwarningAsError=true RankBins.lean
python -OB check_rank_bins.py
~~~

**OPEN.** We have no power-saving upper bound for either actual
statistic. The nonnegative test calls for control of a product of
short trit factors against logarithmic bins. The complex test also
allows cancellation within each bin. These are obstructions for
strict fourfold spread. They do not settle larger spreads,
individual bounded periods, or nonperiodic trajectories.
