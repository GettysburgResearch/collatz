# Exponential tails for the terminal exceptions in VISIT

The rare-environment argument of [VISIT](VISIT.md) has a
quantitative form. This note uses natural logarithms. We keep
the traversal convention with a fixed terminal boundary at 1.

## 1. A random cost

Use finitely many local seed families \(\mathcal B_0(M)\)
as in VISIT. Within each family let M tend to infinity through
a sequence growing at least geometrically. The constants in the
locality and probability estimates are fixed. For each family
and parameter use the hierarchy \(A_j,\mathcal B_j(M)\) of
VISIT §3, so that membership at stage j has determination
radius at most
\[
              \rho_j=\lceil2^{A_j^{0.238}}\rceil,
              \qquad \Pr(i\in\mathcal B_j)\le e^{-A_j},
              \qquad A_{j+1}=A_j^{17/16}.
\]
Call a site i a terminal exception for this parameter if
\[
         i\in\mathcal B_j(M),\qquad
          1\le i\le 20\cdot2^{A_j^{1/4}}
                         \quad\text{for some }j\ge0.               \tag{1}
\]
For each family fix a bad-interval test depending only on
the independent D variables inside the interval. Require
that the probability a specified interval of length m is bad is
\(\le e^{-c m}\). Finite unions of such tests are allowed
with a decrease of c for large m. An interval I is a witness
if, for **some** family and parameter, it is bad for that test,
has length at least M and is within distance \(M^C\) of a
terminal exception for that parameter. Here C is any fixed
constant. One can take the entire interval to be within that
distance in our applications.

Take the lower cutoff \(M_0\) sufficiently large and define
\(R=R(D)\) as the supremum of the total lengths in finite
pairwise disjoint collections of witnesses over all these
families and \(M\ge M_0\), with zero allowed. Then
\[
                         \Pr(R>y)\ll e^{-c' y}.                    \tag{2}
\]
It matters here that the cost is the total length of disjoint
witnesses, not the number of sites in polynomial-sized
neighborhoods or the distance to the last exception.

## 2. Encoding the witnesses

Fix any such finite nonempty collection. For each interval
choose a certificate consisting of the family, M, the site i
and a stage h satisfying (1). For fixed family and M, let
\(X_j\) be the sites in those certificates with \(h\ge j\).
Then \(X_j\subset\mathcal B_j(M)\) by nesting.
Take a maximal subset of \(X_j\) with pairwise distances
strictly greater than \(2\rho_j\). Call these its centers
and write \(n_{M,j}\) for their number, suppressing the
family index.

A center at level j either satisfies the distance bound of
(1) at j or lies within \(2\rho_{j+1}\) of a center at
level \(j+1\), since in the second case it lies in
\(X_{j+1}\). Make centers of the former kind roots and
attach each other center to such a parent. Attach each
interval as a leaf to a level-zero center within
\(2\rho_0\) of its certified site. This gives a finite forest.
Choose any order to serialize the roots and the children.

The forest, including all the center positions and leaf
intervals, has an unambiguous binary description with at most
\[
       O(1)+C_1\sum_{\rm families,M,j} A_j^{1/3} n_{M,j}
                          + C_1\sum_{\rm leaves} m^{1/3}          \tag{3}
\]
bits. Indeed use traversal tags and end markers. At a root
write the family, M and j using ordinary integer codes, and
the position by (1). At a child give its signed displacement
from its parent. The cost is as indicated since
\(0.238\cdot17/16<1/3\). For a leaf give the signed
displacement of its near endpoint, its orientation and length.
This costs \(O(1+\log(1+m)+\log(1+M^C+2\rho_0))\), as
required since \(m\ge M\). We need not give the original
certified sites. The encoded centers and intervals already
specify all the tests used below.

For fixed encoded data, the probability that all tests hold
is at most
\[
  e^{-V},\qquad
 V=\max\left(c\sum_{\rm leaves}m,            \max_{\rm families,M,j} A_j n_{M,j}\right).            \tag{4}
\]
Indeed the leaves are disjoint and use independent D variables.
Separately, within any one family and level at a fixed M, the
determination intervals of the centers are disjoint. No
independence **between levels** is required.

The sum of \(A_j^{-2/3}\) over all the families, parameters
and levels tends to zero as \(M_0\to\infty\), by the growth
of M and \(A_j\). Also \(m^{1/3}\le M_0^{-2/3}m\). Thus
(3) is at most \(O(1)+V/4\) bits for a large enough lower
cutoff. Sum (4) over the descriptions in consecutive integer
bins of V above \(cy\). This proves (2).

## 3. Residual forecast estimates

For every M above this fixed cutoff the estimate of VISIT (2)
holds at all **nonexceptional** sites of its seed set, with the
full expected pulse count b on the right and with uniform
constants. This is immediate by using only cells containing
a nonexceptional site in VISIT §4. The terminal interval fits
for each such witness to a nonbad scale. Almost surely every
fixed site eventually leaves the nested sets, simultaneously
for the countably many parameters. The conclusion also holds
with the causal surprises of [CAUSAL](CAUSAL.md). In particular
we have not had to discard a whole segment up to the last
exception.

For a fixed M, if each terminal exception has a witnessing
interval of length \(\ge M\) within distance \(M^C\), then
the number of these sites is \(O_M(R)\). To see this for any
finite subset, select intervals greedily in decreasing length
keeping disjoint ones. Each rejected interval lies in the
triple enlargement of a selected interval. The sites are
within the additional distance \(M^C\) of these enlargements.
This also explains why a different argument is needed for
sums over **all** M with a constant independent of M.
