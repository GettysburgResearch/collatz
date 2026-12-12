# Arithmetic obstruction to a bounded number of long agreements

Take a fixed real \(C\ne0\). Think of raw dates \(a\in[0,N]\) and
remaining grades \(b=a/2+o(N)\), as in [STRIPS](STRIPS.md).
For any fixed number of disjoint intervals \((a-L,a]\) in
\([0,N]\), assume that at each upper endpoint a there exists
an integer b of the above kind with
\[
           \operatorname{dist}(C2^a3^{-b},2^L\mathbb Z)
                                        \le \exp(o(N)).               \tag{1}
\]
Here \(a,L\) are integers. We claim
\[
                \sum L\le(1-\log_4 3+o(1))N .                       \tag{2}
\]
The coefficient is about \(0.2075\). If C is algebraic, the
stronger \(\sum L=o(N)\) holds. There is no assumed growth law
for the endpoints except the displayed conditions.

In the [TRACK](TRACK.md) application the intervals have the form
\((s-t-L,s-t]\) and \(b=j-q_t\), with \(s,j,q_t\) as there.
Their tolerance is only polynomial. The preceding obstruction
applies also to disjoint intervals picked across *different*
tests with log heights \(O(N)\). A single test covers just a
small fixed fraction of the dates. Consequently (2) does not by
itself force a failure of tracking in any one test.

We use the [p-adic Subspace Theorem, Schlickewei as in Evertse,
Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf#page=1),
with the places infinity, 2 and 3 and one basis of algebraic
forms per place. For integer vectors of fixed dimension at least
two and height \(\le\exp(O(M))\), a product of all these local
absolute values \(\le\exp(-cM)\) for fixed \(c>0\) forces membership
in finitely many proper rational subspaces. Passing to primitive
vectors does not increase the product.

## 1. A lower bound on the total length needed to cover the changes

Write
\[
      A_i=\operatorname{nearest}(C(4/3)^i),\qquad
                    e_i=3A_{i+1}-4A_i .
\]
Take either convention at ties. The \(e_i\) are integers in
\([-3,3]\). If a **bounded** number of intervals of integers
of total length W cover
\(\{0\le i<M:e_i\ne0\}\), then
\[
                        W\ge(\log_4 3-o(1))M.                        \tag{3}
\]
Equivalently any subsequential Hausdorff limit of these change
locations divided by M has Lebesgue measure at least \(\log_4 3\).
Indeed finite open interval covers of a compact limit eventually
cover the approximating sets, and one may take arbitrarily short
such covers down to its outer measure. Conversely, boundedly many
integer intervals give a convergent subsequence of their endpoint
lists after normalization and adjoining empty intervals as needed.

To prove (3) take a violating sequence with W smaller by a fixed
positive fraction of M. Make the intervals disjoint, discard
the empty ones, and trim each to start and end on a change.
Choose a sufficiently large fixed h with \(A_h\ne0\), initially
dropping all indices below h. Pass to subsequences with a fixed
number k of intervals, denoted by \([l_i,r_i)\) in increasing
order, and with every consecutive difference of right endpoints
either bounded or tending to infinity. We may merge intervals if
that difference stays bounded at a cost \(O(1)\) in W. If any
right endpoint stays bounded, discard all such initial intervals,
increasing the fixed h past them and choosing \(A_h\ne0\).
For precision, pass first to constant bounded endpoints and take
h equal to the last of those right endpoints. The original h
can be chosen large enough for every later \(A_j\ne0\). We now
have \(r_1-h\to\infty\) and \(r_{i+1}-r_i\to\infty\). If k is
zero then \(3^{M-h}\) divides the fixed \(A_h\), impossible.

Unroll the recurrence to obtain
\[
 \begin{split}
  3^{M-h} A_M &= X+\sum_{i=1}^k B_i,\qquad X=4^{M-h} A_h,\\
  B_i&=3^{l_i-h}4^{M-r_i}T_i,\qquad
  T_i=\sum_{j=l_i}^{r_i-1}e_j3^{j-l_i}4^{r_i-1-j}.
 \end{split}                                                       \tag{4}
\]
We have \(|T_i|\le3\cdot4^{r_i-l_i}\). Importantly the last term
of \(T_i\) is nonzero modulo four and the others vanish modulo four.
Thus \(v_2(T_i)\in\{0,1\}\).

Use the integer vector \((X,B_1,\ldots,B_k)\), the coordinate
forms at infinity and 2, and at 3 replace the first coordinate
form by the sum of all coordinates. By (4) the local product is
at most
\[
    |A_h|\,3^{-(M-h)}\prod_{i=1}^k |T_i|
                     \ll_{C,h,k} 3^{-M}4^W .
\]
This is exponentially small on the violating sequence. All heights
are at most exponential, so a nontrivial fixed rational relation
holds along a subsequence. However the valuations of the coordinates
at 2 are \(2(M-h)+O(1)\) and \(2(M-r_i)+O(1)\), pairwise separated
by amounts tending to infinity. The term of least valuation in a
fixed relation cannot cancel. This proves (3).

## 2. From the clock intervals to unchanged stretches

Consider (1). Take \(H\in2^L\mathbb Z\) within the indicated
distance of \(C2^a3^{-b}\). For all integers
\[
                (a-L)/2+D_N\le i\le a/2-D_N
\]
we have
\[
                A_i=H2^{2i-a}3^{b-i} .                            \tag{5}
\]
Here \(D_N=o(N)\) is chosen sufficiently large compared to the
maximal grade error, the positive log tolerance and 1. Indeed the
right hand side is integral, and multiplying the tolerance in (1)
by \(2^{2i-a}3^{b-i}\) makes it less than \(1/2\), since
\[
       \log(2^{2i-a}3^{b-i})
             =-(a/2-i)\log(4/3)+(b-a/2)\log3 .
\]
Thus the interior in (5) contains no changes except possibly at
its last index. On taking \(M=\lfloor N/2\rfloor\), all the changes
can be covered by a bounded number of intervals of total length
\(\le M-\tfrac12\sum L+o(N)\). This proves (2).

## 3. Algebraic displacements

For algebraic \(C\ne0\), every fixed \(\epsilon>0\) admits only
finitely many i with
\[
                  |C(4/3)^i-A_i|\le e^{-\epsilon i}.
\]
Indeed use \((X,Y)=(4^i,3^i A_i)\), with forms \(X,CX-Y\) at
infinity and the coordinate forms at 2 and 3. The local product
is at most \(e^{-\epsilon i}\). No fixed rational line can
contain infinitely many such pairs, since \(Y/X\to C\) while
\(v_3(Y/X)\ge i\) on the nonzero pairs. This gives the claim by
the same theorem. A positive fractional length L along a
subsequence in (1) would give exactly this exponential error at
an i near \(a/2-L/4\) in (5), with \(i\asymp N\). Hence such
a length is impossible.

The obstruction leaves many short intervals as a genuine issue.
For example a set of only \(O(\sqrt M)\) change locations could
have full interval as its normalized Hausdorff limit. Nothing in
(3) excludes that rate. The argument is written, with no claimed
effective onset.
