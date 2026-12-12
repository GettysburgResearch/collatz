# A necessary abundance of disjoint digit pairs at fourfold spread

**PROPOSED written reduction with finite Lean checks.** Consider primitive cycles of distinct positive odd integers
\(2^{a_i}x_{i+1}=3x_i+1\), \(a_i\ge1\), with minimum s, least odd period p, and \(x_i<4s\) for every i. We derive a counting problem for **two integers**, using a calendar specified independently of the cycle. No congruence involving the cycle denominator occurs in this counting problem.

The inputs are the folded rotation and strict convexity from [Order](../orbit/ORDER.md), and the bound \(\mu(\log_2 3)\le3\) cited in [Parity Rank](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/descent/PARITY_RANK.md). We adapt the prefix argument of [Prefix Spread](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/descent/PREFIX_SPREAD.md), §1, allowing repeated differences. The new factor in the exponent of the available time comes from bounding the diameter of a rank packet by its angular width times s.

## 1. A deterministic test

Put \(\gamma=\log_2 3\). For an integer \(L\ge1\) and \(0\le\phi<1\), set
\[
 b_t=\lfloor\phi+(t+1)\gamma\rfloor-\lfloor\phi+t\gamma\rfloor
               \quad (-L\le t<L).
\]
For a positive integer D start at \(D_0=D\) and work backwards for L dates by
\[
 D_t=\left\lfloor\frac{2^{b_t}D_{t+1}+1}{3}\right\rfloor,
 \qquad d_t=2^{b_t}D_{t+1}-3D_t\in\{-1,0,1\},
                       \quad t=-1,-2,\ldots,-L.                   \tag{1}
\]
Define \(E_t,f_t\) from E by the same rule.
Call D and E **compatible** if all the following hold.

* They are distinct, and \(d_t f_t=0\) at every date.
* Whenever \(b_t=1\) and both t and \(t+1\) are among the L dates, the pair \((d_t,d_{t+1})\) belongs to
  \[
          \{(0,0),\ \pm(0,1),\ \pm(1,0),\ \pm(1,1)\}.
  \]
  The same restriction holds on \((f_t,f_{t+1})\), and at least one of these two pairs is \((0,0)\).

Only these elementary conditions enter the test. In particular (1) is a nearest-integer map, free of any choices of signs.

**Theorem.** Along any sequence of the stated cycles with \(s\to\infty\), each row of this table is necessary for all sufficiently large s. The counts are of ordered pairs.

| \(L\) | Range of D and E | Lower bound on compatible pairs | Extra conditions |
|---|---|---|---|
| \(\lceil s^{0.02}\rceil\) | \([1,4s^{0.98}]\) | \(s^{0.31}\) | each counted D has at least \(s^{0.00004}\) partners |
| \(\lceil s^{0.001}\rceil\) | \([1,4s^{0.999}]\) | \(s^{0.35}\) | each counted D is divisible by a common power of two at least \(s^{0.599}\), and has at least \(s^{0.010}\) partners |

Both assertions hold for **every** phase satisfying
\[
          \min_{-L\le j\le L}\|\phi+j\gamma\|
                         \ge\frac1{L\log s},                     \tag{2}
\]
where the norm is distance to the nearest integer. The admitted phases have measure \(1-o(1)\). For a single explicit choice, take the midpoint of a longest complementary arc of the \(2L+1\) points \(-j\gamma\bmod1\), breaking ties by least midpoint in \([0,1)\). This always satisfies (2) for large s.

For each counted D the partners in the proof can be chosen with an extra property. Adjoin 0 to their set. Every positive difference of two elements of this enlarged set is again compatible with D.

## 2. A packet with one calendar

Write \(A=\sum_{i<p}a_i\). The cycle product gives
\[
                 0<A/p-\gamma\ll1/s.
\]
The irrationality-exponent input gives \(p\ge s^{1/3-o(1)}\). In detail, p must grow by irrationality and the displayed upper bound. For every fixed \(\varepsilon>0\), the lower bound \(p^{-3-\varepsilon}\) holds eventually for \(|A/p-\gamma|\), also if one first reduces the fraction.

Sort the folded labels \(Y_r=c_r x_i\in[2s,4s)\), \(c_r\in\{1,2\}\), by increasing rank \(0\le r<p\). By Order the successor is rotation by \(e=A-p\) modulo p, with update
\[
     2^{1+\lfloor(r+e)/p\rfloor}Y_{(r+e)\bmod p}=3Y_r+c_r.
\]
By the same note the adjacent gaps are strictly increasing up through the gap after \(Y_p=2Y_0\), namely twice the first gap. Since the first p gaps sum to \(2s\), all of them are at most \(4s/p\).

Take \(L=\lceil s^\delta\rceil\) for \(0<\delta\le0.02\), put \(R=s/L\) and set
\[
                 a=\frac{1/3-\delta}{1-\delta}.
\]
Use all ranks with \(r/p\) in \([\phi,\phi+1/(4L\log s)]\). By (2), these ranks lie in \([0,p)\). They form a packet of size
\[
                  M\ge R^{a-o(1)}.                               \tag{3}
\]
Follow each through the times \(-L,\ldots,L\). The floor of \(r/p+tA/p\) equals that of \(\phi+t\gamma\) throughout, by (2) and \(L/s=o(1/(L\log s))\). Thus no packet wraps at any of these dates. At time t its ranks are consecutive, and each member has a label \(X_t\) and a tag \(c_t\) satisfying
\[
                 2^{b_t} X_{t+1}=3X_t+c_t.                       \tag{4}
\]
All labels are distinct at each date and the packet diameter is at most \(4R\) by the gap bound. The calendar and the estimates are uniform over (2).

At every date with \(b_t=1\) the tag pair \((c_t-1,c_{t+1}-1)\) belongs to \(\{00,01,11\}\). Indeed \(c_t=2,c_{t+1}=1\) would give native exponent zero. These two-date letters are disjoint since \(2\gamma>3\).

## 3. Many differences of large multiplicity

Put
\[
    T=2-\gamma,\quad S=(2\gamma-3)/\gamma,\quad
    U=T+S,\quad V=\tfrac53T+\tfrac32 S .
\]
All entropies in this section are in base three. Take
\(N=\lceil\log_3(64R)\rceil\). Group the dates \(0,\ldots,N-1\) into the two-date letters just described and the remaining singleton bits, splitting at the boundary if necessary. There are \(TN+O(1)\) ternary letters and \((2\gamma-3)N+O(1)\) binary letters by telescoping the floor increments. This also holds with N replaced by the length of any subinterval.

Fix \(0\le\beta\le1\), \(0\le k\le(1-\beta)T\). Select a prefix consisting of all letters covering the first \(\lfloor\beta N\rfloor\) dates, plus \(kN+O(1)\) other ternary letters. The latter can be chosen arbitrarily. Write
\[
        P=\beta U+k,\qquad B=(1-\beta)V-\tfrac53 k.
\]
Suppose
\[
                       a>P,\qquad 2a>P+B.                        \tag{5}
\]
There are \(O(R^P)\) prefix classes. Discard those of size less than
\(M/(R^P\log R)\), losing only \(o(M)\) members. Choose a uniform member X of the retained packet, then choose Y uniformly and independently in its prefix class, given the class. Each ordered pair has probability at most \(R^{-2a+P+o(1)}\), and equality of the members has probability \(o(1)\).

Let W record the ordered differences of the constituent tag bits on the unselected letters. For a letter of alphabet size q, a nonzero difference determines both symbols. There are \(q(q-1)\) such differences. A zero has probability at least \(1/q\) by conditional independence and Cauchy. Giving this zero reference probability \(1/q\), and the other differences \(1/q^2\) each, the entropy is at most the mean negative log of the reference probabilities, at most \((2-1/q)\log_3 q\). Summing over letters gives
\[
                            H(W)\le BN+O(1).                      \tag{6}
\]

Write \(H=Y_0-X_0\) for the physical difference, using X and Y for the chosen members. The vector W determines H. Indeed the tag differences are specified on every date in \([0,N)\). Iterating (4), any two realizations of the same vector have initial differences congruent modulo \(2^{\sum_{0\le t<N}b_t}\). This modulus is at least \(3^N/2>8R\). Also each H is divisible by
\[
                    Q=2^{\sum_{0\le t<\lfloor\beta N\rfloor} b_t}
                         =R^{\beta+o(1)}                         \tag{7}
\]
by the initial agreement.

For H let \(m_H\) be the number of retained ordered pairs with common prefix and that physical difference. Given H, the pair entropy is at most \(\log_3 m_H\). Consequently
\[
        \mathbb E\log_3 m_H
              \ge (2a-P-B-o(1))\log_3 R .                        \tag{8}
\]
Each \(m_H\le M\le4R+1\). Thus for any fixed \(0<\eta<2a-P-B\), a positive fraction of the probability belongs to nonzero H with \(m_H\ge R^\eta\). By exchange symmetry we may restrict to positive H and still retain a positive fraction. The point probability bound yields
\[
          \sum_{D>0,\ m_D\ge R^\eta} m_D
                            \ge R^{2a-P-o(1)}.                   \tag{9}
\]
All counted D share the divisor (7). In particular we have at least \(R^{a-P-o(1)}\) such directions, by the same argument using the bound \(1/((1-o(1))M)\) on each first member's probability and the conditional prefix class sizes.

## 4. Backwards through a rectangle

For a D in (9) there are \(m_D\) distinct lower labels \(Z\) with both Z and \(Z+D\) in the packet at time zero. Take \(Z_*\) least, and let the partners E be all \(Z-Z_*>0\). Each such E gives a rectangle of labels
\[
                    Z_*,\quad Z_*+D,\quad Z_*+E,\quad Z_*+D+E .
\]
Any positive difference between two lower labels works in the same way.

The signed sum with coefficients \((1,-1,-1,1)\) vanishes at time zero. It vanishes backwards throughout the packet. In (4) the signed sum of four tags lies in \([-2,2]\), so if the output sum vanishes then the tag sum is divisible by three and hence zero, as is the input sum. Label differences parallel to D therefore agree at every date, and likewise for E. Subtracting (4) along the two sides proves (1) since each difference of tags lies in \([-1,1]\).

On each letter the four tag symbols again have the same zero signed sum, coordinate by coordinate. Each alphabet \(\{0,1\}\) and \(\{00,01,11\}\) has unique unordered pair sums, so one of the two directions has zero signed digit throughout that letter. This proves disjointness, including the stated two-date condition. If \(D=E\), determinism in (1) would force both digit sequences to be identically zero. That would give \(3^L\mid D\), impossible for \(0<D\le4R\). Thus the partners are distinct from D. The same argument applies to every positive difference between them.

The number of ordered pairs produced is at least half the sum (9) for large R. Each D has at least \(R^\eta-1\) partners. To obtain the table use respectively
\[
    (\delta,\beta,k)=(0.02,0,0.31971),\qquad
                      (0.001,0.6,0).
\]
For the first row, \((1-\delta)(a-P)>0.000017\), \((1-\delta)(2a-P-B)>0.000049\), and \((1-\delta)(2a-P)>0.3133\). For the second, these three quantities exceed \(0.0192,0.0109,0.3516\), respectively. Its common divisor is \(s^{0.5994+o(1)}\). All margins follow already from \(1.58496250<\gamma<1.58496251\).

## Scope

[Independent12Rectangles.lean](Independent12Rectangles.lean) checks the local signed-sum propagation, the deterministic nearest-integer update, letter disjointness and the finite nondegeneracy argument. The estimates for the number of partners and compatible pairs, the external irrationality-exponent input and the reduction to a packet are written mathematics.

The missing step is an **upper bound** on the count in §1, or a contradiction using its extra structure. Arbitrary compatible pairs need not arise from any rectangle of actual Collatz trajectories. The theorem supplies necessary conditions on hypothetical cycles, with no conclusion about divergent positive orbits.
