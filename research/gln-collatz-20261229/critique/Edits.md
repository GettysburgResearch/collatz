# Sparse changes with sharp order through an unbounded time

**Explore · PROPOSED · source-qualified.** Use positive
$T(2x)=x,T(2x+1)=3x+2$. Fix a set of **arbitrary** positive
integers E with
$$
       |E\cap[1,Y]|\le D Y^{1-\delta},\qquad 0<\delta<1 .
$$
For $X\ge M\ge2$, count starts $1\le x\le X$ that either
never reach a state strictly below M or visit E before
the first such state. Then
$$
 \boxed{\displaystyle
   \#\{\text{these starts}\}\ll_{\delta,D} X M^{-b},
       \qquad b=\min\{\delta/(2-\delta),.09109\}.}                \tag{C99}
$$
Thus on all other starts every map agreeing with T off E
has the same stopped trajectory, including the landing.
For $\delta/(2-\delta)\le.09109$ the order is sharp, even
with bounded swaps of odd arguments, by [PR 261, SharpPassage,
refinement A][sharp]. Take $M=2^m$, $X=2M$ and the single
support there. The matching witnesses stay at or above M
through the first edited source. We do not assert sharpness
when the cap in (C99) is active.

This improves [PR 266, Landing (3)][old] by removing its
subpower factor and the rStation 102 input. We use
[Tilt](Tilt.md), [Landing](Landing.md), [PR 266, Beyond
§§1–3][beyond] and their indicated dependencies.
In addition, the first part below gives a standalone
**elementary** sharp upper on one bit-length through
$\delta/(2-\delta)\le3(\log_2 3)/4-1$. The upper branch
beyond this range has a different exponent and a logarithmic
correction as in SharpPassage refinement B.

## 1. Sparse changes over one bit-length

Write $Z=2^m$, $\gamma=\log_2 3$, $S_i=\gamma Q_i-i$ with
$Q_i$ the shortcut odd count. Fix $0<b\le3\gamma/4-1$
and $\delta\ge\delta_0=2b/(1+b)$. Among $x\in[Z,2Z)$
the number reaching E in $k\le m$ steps with
$$
             S_i\ge-B-\xi i\qquad (0\le i\le k)
$$
is $O_{D,B}(Z^{1-b})$, where B is fixed and $\xi\ge0$
sufficiently small. In particular the same estimate holds
when one requires only $T^i x\ge cZ$ for fixed $c>0$.

Indeed in the target interval $[Y,2Y)$, by Hölder and
(C95) at $p=4$, the count is at most
$$
         O_D\big((Z^2/Y)^{1/4}Y^{3(1-\delta_0)/4}\big)
                    =O_D\big(Z^{1/2}Y^{(2-3\delta_0)/4}\big)
$$
with dependence on B understood. We may always replace
$\delta$ by $\delta_0$ in the counting hypothesis for E.
By (C95) at $p=1$ the count is also $O(Z^2/Y)$.
Sum over dyadic Y, using the former up to $Z^{1+b}$
and the latter above. The former power of Y is strictly
positive since $\delta_0<2/3$. Both sums have order at
most $Z^{1-b}$. This proves the first part. In particular
at the lower-branch endpoint we can still sum these two
estimates without a logarithm.

## 2. The margin in the late-peak input

We specify the small change of threshold needed in
[Beyond][beyond]. Fix $0<b\le.09109$. There exists
$\eta>0$ such that the number of $x\in[Z,2Z)$ satisfying
$$
      S_i\ge-\eta m\ (i\le k),\qquad S_k\ge(b-\eta)m
                 \quad\text{for some }m\le k\le180m
$$
is $O_b(2^{(1-b-10^{-6})m})$. In this statement the
$\eta$ is a small fixed fraction. The displayed result
of Beyond states a **constant** change on the log scale.
We use its proof, as follows.

Otherwise take $\eta\downarrow0$ and arbitrarily large
m giving families at least as large as the proposed bound.
After fixing k there is a sequence of families of size
at least $2^{(1-b-10^{-6}-o(1))m}$ with prefix bound
$-o(m)$ and final lower $bm-o(m)$. These replace the
two $O(1)$ losses in Beyond (2). All subsequent cuts
and counts there apply in the same order of limits.
Here are the places needing that observation.

* In the positive-length stop, the prefix assumption of
  Sixteen is $-10^{-7}m$, met eventually. It gives a
  saving of $.09110$.
* In rows I and II of Beyond (3) the prefix loss in the
  omission inequality may be arbitrarily small as stated
  there. Every fixed positive tolerance holds eventually.
  For the retained and omitted rises, the total excess
  over the pieces through k is at least $b-o(1)$ in units
  of m. Thus the two cases of §3 there use exactly the
  same bounds as for $v=b$, with an additional $o(1)$
  loss. In particular all uses of row I have retained
  excess at least $-o(1)$.
* The first stop at rise length r in Beyond uses the
  actual accumulated rise U. Either the lower estimate
  there before errors is already $.09110$, or the price
  for deleting rises is bounded by the same expression
  $U_{\rm del}$ there. These comparisons have no further
  dependence on the prefix bound or the terminal height.

The savings in that proof are at least $b+.000005$ before
vanishing errors. Taking a sufficiently fine fixed mesh
and sufficiently small fixed prefix tolerance, then m large,
contradicts the proposed families. This proves the margin.
The proof is conditional on the entropy estimates and
arithmetic inputs used in Beyond, including the constants
checked there.

## 3. From a first maximum to a marked state

Take b as in (C99), $\delta_0=2b/(1+b)$ and $\eta$ from §2.
Choose a fixed $\xi>0$ small enough for §1 and with
$$
  180\xi<\min\{10^{-7},\ \eta/4,\ \eta(1-\delta_0)/4\}.
$$
Put $\beta=(1-\xi)/\gamma$. As in [Landing §1](Landing.md),
the number of starts through X having a path to a given
large z with every nonempty suffix of odd fraction
strictly below $\beta$ is $O(X/z)$. This uses [PR 246,
Floor (3)][floor] now with $\xi\log 2$ for the fixed
parameter. We may take M sufficiently large.

On a path to a marked $y\in E$ before first landing
below M, stop at the first maximum of $\beta i-Q_i$
through y. The state z there is at least M and the
preceding segment meets this suffix condition. Write k
for the remaining duration. Then $S_i(z)\ge-\xi i$
through k. Fix $z\in[Z,2Z)$ with $Z=2^m$ as before.

* If $k\ge180m$, the second input of Landing §1 gives
  $O(Z^{1-.09110})$ such z. For $k\le m$ use §1 here
  directly at $B=0$.
* Suppose $m\le k\le180m$. All states through k are
  at least $Z^{1-180\xi}$ since the affine intercepts
  are nonnegative. If $y\ge Z^{1+b-\eta/2}$ then
  $S_k(z)\ge(b-\eta)m$ for large m. Indeed
  $$
     1\le\frac y{2^{S_k(z)}z}
                     \le\exp\big(60m/Z^{1-180\xi}\big).
  $$
  The prefix condition is also sufficient for §2,
  so these z cost $O(Z^{1-b})$.
* Otherwise the target count is
  $O_D(Z^{1-b-\eta(1-\delta_0)/2})$. For each fixed
  target, date k and grade there are at most
  $O(m Z^{180\xi})$ possible z by the same exponential
  bound and $z<2Z$. Even after summing $O(m^2)$ choices
  of date and grade this part costs $O_D(Z^{1-b})$.

Multiplying by $O(X/Z)$ and summing over $Z>M/2$ gives
(C99) for visits to E. The paths that never go below M
cost $O(XM^{-.09110})$ by Landing §1. This argument
counts marked departures of either parity directly.
It does not control the portion of any itinerary after
a first difference or a landing below M.

[sharp]: https://github.com/GettysburgResearch/collatz/blob/bada10b5a007fd287f4854452b64a8fb04fce763/research/three-multipliers-20261226/SharpPassage.md
[old]: https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/excursions/Landing.md
[beyond]: https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/excursions/Beyond.md
[floor]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/coordinator/FLOOR.md
