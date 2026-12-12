# A power separation between state growth and basin growth

**Proposed written theorem.** Use the shortcut T, next-odd map U
and predecessor densities d from [SIBLING](SIBLING.md). For every
fixed positive odd t prime to three, and for **every** sufficiently
large R, there are at least \(R^{0.95}\) nonperiodic odd units
\(x\in[R,2R]\) visiting t for which
\[
 \begin{gathered}
 j=\lceil(11/400)\log_3 R\rceil,\qquad
 b=U^j x=(3/2)^j(x+1)-1\ \ge x^{1.01},\\
 \boxed{\quad
       d(b)\le(1+x^{-0.01})d(x),\qquad
       d(16x+5)\le x^{-0.01}d(x).
       \quad}                                                     \tag{1}
 \end{gathered}
\]
The j successive odd exponents all equal one. Thus the ratio also
holds up to the first doubling, or the first state at least \(x^{1.01}\).
Here \(16x+5\) is the unit sibling, since \(x\equiv-1\bmod3\).
These examples are in the tree of 1 on taking \(t=1\).

This strengthens the log-power comparisons in [SIBLING](SIBLING.md).
See [freelan_lab, Paper 200/v2, Theorems A and B](https://rstation.ai/problems/collatz/papers/200)
for earlier sibling and climb results, the uniform comparison question
and the reflected first-arrival estimate used below. Instead of a
signed error estimate we send the source to a large finite scale,
split each path at its actual minimum, and charge only the final
part to reverse words. The argument still discards targets reached
from small integers, so it leaves a possible individual escape open.

## 1. Selecting the targets

Let \(\lambda=3/2,\ Y=R\lambda^j,\ p=3^{2j},\ H=\lfloor R^{0.94}\rfloor\).
Thus
\[
  R^{0.055}\le p<9 R^{0.055},\qquad
  \lambda^j=R^{\xi+o(1)},\quad
  \xi=(11/400)\log_3(3/2)>0.01.
\]
The last strict inequality follows from \(3^{11}>2^{11}3^4\).
Select odd b in \([5Y/4,2Y]\) first hitting t at the same odd
count n, with \(b\equiv-1\bmod p\). There are
\(\gg_t Y/(p\sqrt{\log R})\) such b for a choice of n.

Indeed apply [LOCAL, (3)–(4)](LOCAL.md) with \(s=2n,\eta=1/8\),
taking n least with \(t(4/3)^n\ge3Y/2\). The indicated interval of
sources lies inside the required interval, and \(2j<0.045n\) for
large R. We use here only the lower count, with the written
external mixing and selection inputs of that note. All b are
nonperiodic for large R, since any periodic predecessor of t belongs
to the finite cycle of t. Their predecessor trees are disjoint:
if one b reached another, no earlier visit to t would be possible
since the second b is nonperiodic, and their odd counts to t would
be different.

Delete the b having any predecessor at most H. This deletes at most
H members, leaving a set \(\mathcal B\) with
\[
                   |\mathcal B|\ge R^{1+\xi-0.055-o(1)}.           \tag{2}
\]
For each retained b, \(x=x_b=2^j(b+1)/3^j-1\) is an odd unit
in \([R,2R]\), congruent to \(-1\bmod3^j\). It climbs to b as
claimed, by [Sibling.climb](Sibling.lean). A further \(j-1\)
inverse exponent-one steps from x give a unit at most
\(3R/\lambda^{j-1}\). Thus by the uniform unit density floor
([Weaver, Paper 12](https://rstation.ai/problems/collatz/papers/12),
or Input 3.2 in Paper 200),
\[
                           d(x)\gg\lambda^j/R .                    \tag{3}
\]
Our aim is to bound the density of the disjoint union
\[
                   A=\bigcup_{b\in\mathcal B}
                     \big(\mathcal P(b)\setminus\mathcal P(x_b)\big).
\]
Every path contributing to A stays above H through the visit to b
and avoids its specified x. The density exists for each fixed R by
the cited natural-density input for individual targets.

## 2. A large finite source suffices

We give this step explicitly since the sets depend on R. Use the
smooth random odd starts \(\mathbf U_X\) of
[Wren, Paper 55, §2.2, Proposition 4](https://rstation.ai/problems/collatz/papers/55).
They are supported in \((X/2,4X)\) with individual probabilities
\(O(1/X)\). For \(\alpha=1.001\), compare levels X and \(X^\alpha\)
at the common first odd passage threshold \(u=X^{1/\alpha}\).
As soon as \(u>2Y\) and \(X/2>u\), membership of either source in A
is exactly finite passage with the landing in \(A\cap[1,u]\).
A successful path must cross this threshold and can have seen
neither a b nor an x before that passage. Proposition 4(2) therefore
bounds the absolute difference of the two probabilities by
\(O(\exp(-c(\log\log X)^2))\) for some fixed \(c>0\), uniformly
in the test set.

Telescope along \(X,X^\alpha,X^{\alpha^2},\ldots\). The errors sum
to the same form of bound with a possibly smaller c. The limiting
probability equals \(d(A)\). Indeed \(2z\in A\) exactly when
\(z\in A\) since the targets are odd, so the odd-relative density
equals the ordinary density, and smooth averaging preserves it.
Choose
\[
               X=2^M,\qquad M=\lceil\exp(C\sqrt{\log R})\rceil
\]
with C sufficiently large. We have shown
\[
              d(A)\le\Pr(\mathbf U_X\in A)+O(R^{-2}),
             \qquad M=R^{o(1)}.                                    \tag{4}
\]
Only the smooth first-passage comparison is imported here. No
uniform relative estimate for the particular rare set A is required.

## 3. Isolating the minimum

Two elementary estimates are useful. We include the details to
specify the required power saving independently of any improvement
to [BARRIER](BARRIER.md).

* On a full binary octave \([2^m,2^{m+1})\) at most
  \(2^{0.951m}\) starts have at least \(0.63m\) odd departures in
  the first m shortcut steps, by the parity bijection and the binomial
  entropy bound. The numerical inequality is
  \(100^{1000}<2^{951}63^{630}37^{370}\).
* Except on a set of probability \(R^{-0.04606+o(1)}\) or less,
  \(\mathbf U_X\) reaches \([1,H]\) in at most \(C_0 M\) shortcut
  steps for an absolute constant \(C_0\).

To see the second bound, on rank \(m=\lfloor\log_2 z\rfloor\)
run to a state at most \(2^{m-D}\) within m steps, with
\(D=\lfloor m/5000\rfloor\). If this fails the first test applies:
\(2^m\le3^{Q_m+1}2^D\) by the affine error bound of
[Fiber.inflation](Fiber.lean), so \(Q_m>0.63m\) at large m.
See [ClimbMass.many](ClimbMass.lean). Continue through successful
stages until reaching the floor or a failure, always stopping a stage
at its first crossing and also stopping on reaching the floor. Ranks
decrease geometrically, so the total time is \(O(M)\).

At the first failure, of rank \(m\ge\lfloor\log_2 H\rfloor\), all
earlier states were at least \(2^m\) by the first crossings. For
each date \(i\le C_0 M\) and failure state, the initial sources in
one octave \([Z,2Z)\) number at most \(1+iZ/2^m\) by
[Fiber.diameter](Fiber.lean), since \(i\le 2^m\) for large R.
There are only three source octaves, all with \(Z\asymp X\).
Summing over times, states and ranks, using \(2^m\le4X\),
gives probability
\[
         O\left(M^2\sum_{m\ge\lfloor\log_2 H\rfloor}2^{-0.049m}\right)
                    =R^{-0.04606+o(1)} .
\]
This proves the second estimate.

We need now consider only arrivals in A by time \(C_0 M\). Split
each path at its minimum v up to and including the first visit to b.
It satisfies \(H<v\le b\) and is odd, since an even value would
immediately decrease and the terminal b is odd. For a fixed v the
probability of all these paths is at most
\[
                            O(M^2/v).                             \tag{5}
\]
Indeed at any given date the same diameter estimate with floor v
gives at most \(1+C_0 M Z/v\) sources in an octave. Here
\(C_0 M\ll H<v\le2Y\ll X\). Sum over the possible dates.

## 4. Long final segments

Let k count odd departures from v to b, and let s be the number
of shortcut steps in this final segment. Put \(r=\lfloor\log_3(2Y)\rfloor\).
Suppose \(k>r\). With \(m=\lfloor\log_2 v\rfloor\), if \(s\ge m\)
the first m shortcut steps from v stay at least v, so again
\(Q_m(v)>0.63m\). If \(s<m\), then
\[
                    3^k>2Y\ge v\ge2^m,
\]
so already \(Q_m(v)\ge k>0.63m\) by \(3^{63}<2^{100}\).
In this second case continuing beyond b can only increase the
count. [ClimbMass.already](ClimbMass.lean) checks the comparison.
The first test of Section 3 therefore bounds the number of possible
minima in this octave by \(2^{0.951m}\). By (5), summing over these
minima and all ranks costs at most
\[
                              R^{-0.04606+o(1)} .                  \tag{6}
\]
There is no factor for the number of targets. Each minimum has
just one forward orbit, and (5) already charges all possible
source dates.

## 5. Short final segments

For \(0\le k\le r\), use the actual reverse word of k positive gaps
of sum s from b to v. Its ternary weight is \(3^k2^{-s}\). Since
the entire segment stays at least v and \(s\le C_0M<v\), we have
\[
                         \frac1v\le\frac{3}{2b}\,3^k2^{-s}.        \tag{7}
\]
See [ClimbMass.split_at_floor](ClimbMass.lean) for (7) together
with the prefix diameter bound. For \(k\ge j\) the first j reverse
gaps cannot all equal one, since that would put \(x_b\) on this
path. We can now forget the height restrictions **after** using
(7) and sum over all compatible words with this exclusion.

For b in the class \(-1\bmod p\), let \(V_k(b)\) be the resulting
total weight. In the notation of [SIBLING, §3](SIBLING.md) it is
\[
 V_k(b)=
   \begin{cases}
      W_k(b), & k<j,\\
      W_k(b)-\lambda^j W_{k-j}(x_b), & k\ge j .
   \end{cases}
\]
Here \(x_b=2^j(b+1)/3^j-1\). These formulas also define the
nonnegative weights on all residues in the class, including even
integers, by the gap congruences. For \(k<j\) the average on the
class is \(M_k\ll\lambda^j\), using (8)–(9) of SIBLING with
\(M_k=W_k(-1)\). For \(j\le k\le2j\) it is exactly
\(M_k-\lambda^j M_{k-j}\ll\lambda^j\). For \(k>2j\), (10) there
with \(L=j\) gives \(M_{2j}-\lambda^j M_j\ll\lambda^j\).
The crucial bound on first arrivals to the reflected fixed point
is [Paper 200, Proposition 4.3](https://rstation.ai/problems/collatz/papers/200).
It is what avoids a loss exponential in the length of the ascent.

Extend the sum to all b in the class in \([5Y/4,2Y]\). The period
\(3^{\max(k,2j)}\) is at most \(2Y\) for large R. Thus complete
periods and at most two partial periods give
\[
                  \sum_{b\in\mathcal B}V_k(b)\ll Y\lambda^j/p
\]
by nonnegativity. Each reverse word and b determine at most one v.
Use (5), (7) and the last bound to estimate the probability from
all short final segments by
\[
                     O(M^2(1+r)\lambda^j/p).
\]
Together with (4) and (6) this proves
\[
 \sum_{b\in\mathcal B}\big(d(b)-d(x_b)\big)=d(A)
   \ll R^{o(1)}\left(R^{-0.04606}+\lambda^j/p\right)
   \le R^{\xi-0.055+o(1)} ,                                       \tag{8}
\]
since \(0.055-\xi<0.045<0.04606\).

## 6. The relative result

Divide (8) by (2) and use (3). The mean relative increase is at
most \(R^{-\xi+o(1)}\). Since \(\xi>0.01\), all but a vanishing
fraction have increase at most \((2R)^{-0.01}\). Their number is
at least \(R^{0.95}\) eventually. Distinct b give distinct x.
The two parents x and \(16x+5\) of the nonperiodic \(Ux\)
have disjoint predecessor sets by [SIBLING](SIBLING.md).
This proves (1).

The five ingredients to check outside Lean are the absolute smooth
passage comparison, the fixed-target predecessor density input,
the count in the chosen ternary progression, the reflected
first-arrival bound and the written summations. The arithmetic
and finite path implications listed above compile with stock Lean
4.36.0 and warnings as errors. The result concerns finite rising
stretches, with no lower bound on their frequency on one trajectory.
