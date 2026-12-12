# Products of the shadow numerators

**Proposed conditional theorem.** Keep all assumptions and definitions of
[Shadows](SHADOWS.md). In particular the arithmetic geometry input
is the rational-point case of the Vojta preprint's Theorem A. For
positive integer words of length N with bounded discrepancy, and for
any fixed \(\eta,\sigma,B>0\), the total number of intervals satisfying
\[
       j-i\ge \sigma N,\qquad \operatorname{rad}(C_{ij})
                       \le C_{ij}^{1-\eta}
\]
is
\[
                 O_{D,\eta,\sigma,B}
                  \big(N\exp(-B\sqrt{\log N})\big).                \tag{1}
\]
Here \(D\) bounds the ratio between the largest and smallest
\(M_i=3^i/2^{A_i}\). This improves the divisor count in Shadows.
The proof needs the **same denominator across separated dates**.
Even when this denominator is very large, it pays for its own
contribution to the height through repeated prime contacts.

All logs in this note are natural. The argument has no explicit
threshold for N.

## 1. A grid with a common modulus

For any fixed \(a,b,c>0\), suppose \(H\to\infty\), \(J,Q\) are
positive integers with \(\log(JQ)\le aH\), and S is a set of
distinct positive reduced fractions \(r=u/v\) satisfying
\[
 \begin{split}
 \log \max(u,v)&\le bH,\qquad
                      \operatorname{rad}(uv)\mid J,\\
 Q&\mid u-v,\qquad
       \frac{|u-v|}{Q\max(u,v)}\le e^{-cH}.
 \end{split}                                                       \tag{2}
\]
Then \(|S|=O_{a,b,c}(1)\).

Remove 1, choose a fixed integer \(l>2a/c\) and apply the marked
product argument of [Grid §2](GRID.md) with error less than
\(c/(2b)\). Away from a fixed proper hypersurface of the l-fold
product, the contact term is bounded by
\[
             \log(JQ)+\sum_{\nu=1}^l
                             \log\frac{|u_\nu-v_\nu|}{Q}.
\]
Indeed its primes all divide \(JQ\prod_\nu(|u_\nu-v_\nu|/Q)\).
The resulting inequality would give \(lcH\le aH+lcH/2+O(1)\),
impossible. Cartesian avoidance now gives the claimed bound. In
particular Q may be squarefree. No single-coordinate saving from
its radical is necessary.

## 2. From a dense family to two rational trajectories

Suppose (1) fails along a sequence, and put
\(F=\exp(B\sqrt{\log N})\). As in [Shadows §§1–3](SHADOWS.md),
split into boundedly many nested chains. Fix
\(0<\theta<\min(1/4,1/(K+1))\) for the finite irrationality type
K used there, and \(P=\lfloor N^\theta\rfloor\). Select a box of
diameter P in \(i-j\), containing m nested pairs with
\[
                    m\gg P/F = N^{\theta-o(1)}.
\]
Here and below \(m\le P+1\). We spell out the interface with the
earlier argument to record uniformity in this new range.

* The local parameters have height \(O(P)=o(N)\). Thus the same
  squarefree-witness selection applies to the whole growing list.
  The alternative with two internal exponents is excluded by
  [Two Clocks](TWO_CLOCKS.md). The single exponent satisfies
  \(0<u<d\) with fixed d along the ultrafilter. Put \(v=d-u\).
* A shortest tuple in the first half has span \(W=O_d(P/m+1)\).
  Coefficient recovery gives rational extreme coefficients of log
  height \(O_{D,d}(W)\). The losses in the second half are
  \(O_{D,d}(W+1)=o(m)\), so there remain \(\gg m\) pairs. These
  steps use \(P=o(N)\) and \(W=o(m)\). They do not need
  \(W=o(\log N\log\log N)\).
* On the retained list we have the nonzero rational values
  \(x_i,y_j\) of Shadows §4. Each follows the word in order of
  **increasing** date with the affine rule
  \(x_l=(M_l/M_k)x_k+w_{kl}\), where
  \(w_{kl}=C_{kl}/2^{A_l-A_k}\asymp_D l-k\) for \(l>k\), and
  likewise for y. All retained values are units at 2 and 3.
  We have \(x_i^u y_j^v=\mathrm{constant}\). The denominators
  of the reduced values have log size \(O_{D,d}(W)\). Their
  absolute real values are at most \(\exp(O_{D,d}(W+\log N))\).
* At every pair \(\max(|x_i|,|y_j|)\gg_D N\), and ordered pairs
  of values cannot repeat by [Shadows §5](SHADOWS.md). This uses
  \(P^{K+1}=o(N)\).

The reduced denominator on either side is actually constant on the
retained list. At each prime outside 2 and 3, multiplication by
\(M_l/M_k\) is a unit and the added term is integral. Thus negative
valuations persist exactly in both directions. Denote the two
denominators by \(Q_x,Q_y\), with signed numerators \(X_i,Y_j\).
They are all prime to 6. We have
\[
                    |X_i|^u |Y_j|^v=J\in\mathbb Z_{>0}.
\]
On either side each absolute numerator occurs at most four times,
since it fixes both absolute values, and a signed pair cannot repeat.

Let H be the log of the largest absolute numerator on either side,
and use the side attaining it, denoting it throughout by X with
denominator Q and increasing dates i. Then
\[
   \log N-O_D(1)\le H\ll_{D,d} P/m+1+\log N,\qquad
   \log J\le dH,\qquad \log Q\le H+O_D(1).                          \tag{3}
\]
For the last inequality use any two retained dates. The increment
\(w_{kl}\gg_D1\) is bounded by \((1+D)e^H/Q\). This also covers
small real shadows. Keep distinct absolute numerators of one sign,
obtaining a set \(\mathcal X\) of \(\gg m\) positive integers.
We still use the original list to define H.

## 3. A linear bound on every fixed product set

We claim, for each fixed positive integer k, that
\[
                   |\mathcal X^{(k)}|\ll_{k,D,d} P,                \tag{4}
\]
where the superscript denotes all products of k members, with
repetition allowed.

Group tuples of dates by \((\sum i,\sum A_i)\). The first sum has
\(O_k(P)\) possibilities. Given it, the second has \(O_{D,k}(1)\)
possibilities by bounded discrepancy. Compare two tuples in one
group by taking the ratio r of their products. It is positive and
of log height at most kH, with all numerator and denominator primes
in J. Modulo Q, powers of 2 and 3 are invertible, and
\[
       X_i\equiv (M_i/M_{i_0}) X_{i_0}\pmod Q
\]
for any fixed date \(i_0\) from the original retained list. This
follows from the affine recursion, in either direction, by multiplying
by Q. Both products are units modulo Q. Hence \(r=u'/v'\) in lowest
terms satisfies \(Q\mid u'-v'\).

Choose \(i_0\) attaining H. Uniformly on our list,
\[
               X_i=(M_i/M_{i_0}) X_{i_0}+O_D(PQ).
\]
The leading product is identical for both tuples. By subtracting
the products one factor at a time, or using a trivial bound if
\(PQ\gg_D e^H\), we have
\[
        \frac{|u'-v'|}{\max(u',v')}\ll_{D,k} PQ e^{-H}.
\]
In detail, if the error bound in each factor is at most
\(e^H/(2D)\), all absolute factors are at least \(e^H/(2D)\)
and the difference of the products is \(O_{D,k}(PQ e^{(k-1)H})\).
In the other case the left side is at most one. Divide by Q and
use \(P\le N^{1/4}\) and (3). We have (2) with \(c=1/2\) for
large N. Thus all these ratios together have bounded cardinality.
Comparison to one reference product per group proves (4).

## 4. Divisors must expand under products

Represent \(\mathcal X\) by the set A of prime exponent vectors in
the primes dividing J. With \(L=\lceil dH/\log 2\rceil+2\), there
are at most L coordinates and each is in \([0,L]\). Add zero
coordinates to reach L if needed. Now
\(|\mathcal X^{(k)}|=|kA|\), for the k-fold sumset in the integers.

Compress one coordinate by replacing every nonempty fibre of size n
by \(0,\ldots,n-1\). Cardinality is preserved, and the k-fold sumset
cannot increase. Indeed for any k fibres their sums in that coordinate
originally have at least \(1+\sum(n_i-1)\) members, by following an
increasing path in the product. After compression they form an initial
interval of exactly this size. For a given sum of the other coordinates
all these initial intervals are nested. Compression preserves downward
closure in earlier coordinates, by containment of the corresponding
fibres. One pass gives a downward closed set A' of size \(|A|\).

At each \(a\in A'\), all the vectors
\[
        k a-e,\qquad 0\le e_i< k,\qquad e_i=0\text{ if }a_i=0
\]
belong to \(kA'\). Subtract one in coordinate i in exactly the
first \(e_i\) of the k copies. The boxes are disjoint by rounding
each coordinate up after division by k. Thus
\[
                     |kA|\ge \sum_{a\in A'} k^{|\operatorname{supp}a|}.
                                                                    \tag{5}
\]
For \(r=\lfloor \log |A|/(4\log(L+1))\rfloor\), the points with
fewer than r nonzero coordinates number at most
\((L+1)^{2r}\le\sqrt{|A|}\), by listing coordinate and value pairs
with padding. Consequently (4) and (5) give
\[
                 \tfrac12 |A| k^r \ll_{k,D,d} P .
\]
But \(\log |A|=(\theta+o(1))\log N\) and
\(\log(L+1)\le (B+o(1))\sqrt{\log N}\) by (3).
Taking logs and dividing by \(\sqrt{\log N}\) gives
\[
                       \frac{\theta\log k}{4B}\le B .
\]
We may take k arbitrarily large and fixed. This contradiction proves
(1). There is no use of a Vojta estimate in growing dimension.

## Scope

[Boxes.lean](Boxes.lean) checks the downset expansion used in (5).
Given any set of points each with r chosen positive coordinates, the
theorem `expansion` gives the product of their number and \(k^r\)
as a lower bound for the sumset size. The coordinates can vary by point.
Compression of the original set, the prime contact estimate and the
passage to growing words are written arguments.

The result concerns the affine numerators within a bounded-discrepancy
word. [Sharp](SHARP.md) provides a family with unboundedly many
exceptions. Neither the existence of many such exceptions in a
counterexample nor a bound forcing the orbit below its start has
been proved.
