# Sharp order for neighborhoods of first-arrival corrections

**Proposed written theorem, with external inputs.** Use the shortcut
map \(T(2u)=u,\ T(2u+1)=3u+2\) on positive integers. For a subset S
stop at the first visit to S, including time zero. If there is no
visit, take the whole path when it is simple and omit the start
otherwise. Put
\[
 K(S)=\overline{\left\{1-\prod_{v\ {\rm odd\ departure}}
                       \frac{3v}{3v+1}\right\}},
 \qquad J=\log_2(1/r).
\]
Use length of the open r-neighborhood. As \(r\downarrow0\),
\[
 \boxed{\qquad
  |K(\{a\})_r|\asymp_a J^{-1/2}\qquad (3\nmid a),\qquad
  \sup_S |K(S)_r|\ll J^{-1/2} .
 \qquad}                                                        \tag{1}
\]
The supremum measures each set separately. In the singleton case
the lower bound already holds using only finite arrivals from above.
When \(3\mid a\) the only sources of finite arrivals are dyadic
multiples of a. Their corrections are all zero. This last observation
makes no assertion about infinite paths avoiding a.

The upper bound removes the factor \(1+\log J\) in
[STOPS](STOPS.md). It applies in particular to all the corrections to
the first global minima of **all** positive orbits taken together.
For every S the closed set has finite Hausdorff measure for the gauge
\(r\sqrt{\log(1/r)}\), by covering with occupied mesh cells.
The matching lower neighborhood bound for fixed targets does not
give a Hausdorff lower bound.

## 1. Anchor values and a telescope

Use the stronger setup from [STOPS](STOPS.md). Take
\(H=\lfloor r^{-1/2}\rfloor\), prescribe arbitrary \(R_a\in[0,1)\)
for \(1\le a\le H\), and use all starts x reaching this interval.
At their first landing a after h steps with n odd departures set
\[
             b_x=(1-R_a)3^n/(a2^h),\qquad R_x=1-b_x x .
\]
Then \(0<b_x\le 1/x\). At odd departures \(R_x-R_{Tx}=b_x/3\)
and at even ones this difference is zero. Write
\[
 p_x(y)=\log_2\left(1+\frac{b_x}{3(y-R_x)}\right)\quad(y>R_x),
 \qquad p_x(y)=0\quad(y\le R_x).
\]
To bound the neighborhood of the closure of the assigned values,
translate its points z to \(y=z+2r\in(0,2)\). For each such y there
is an actual start x with \(r<y-R_x<3r\). Discard y within
\(\sqrt{r/H}\) of any anchor value at cost \(2\sqrt{Hr}\) in length.
The path from x to a now gives
\[
 \sum_{v\ {\rm odd\ departure}}p_v(y)
       =\log_2\frac{y-R_a}{y-R_x}\ \ge J/4-\log_2 3 .             \tag{2}
\]
Along the path \(y-R_v>r\). Put \(Q=\lceil r^{-1/\sigma}\rceil\)
for a sufficiently small fixed \(\sigma>0\) as in
[TUBES, (4)–(5)](TUBES.md). Terms from \(v>Q\) cost \(O(1)\)
in total, by the simple-path tail \(\sum_{v>Q}1/v\ll Q^{-\sigma}\).
No assumption about the duration of the path enters this estimate.

We prove a bound for (2) in two parts. Small logarithmic drops
correspond to **wide** intervals. These permit more than one possible
replacement of a source. Large logarithmic drops are expensive if
counted independently across all depths. On one physical path, they
can be grouped into only a bounded number of long blocks outside
a set of y of exponentially small length.

## 2. An even partner in a whole block

Take an aligned block of \(2^k\) consecutive integers starting at a
multiple of \(2^k\). At \(t=\lfloor k/4\rfloor\) partition the block
according to the pair \((Q_t(x),T^t x)\) of odd count and state.
For every fixed A, the fraction of x in classes containing no even
member is
\[
                         O_A((1+k)^{-A}).                         \tag{3}
\]
The partition depends only on the position within the block. Indeed
translation by \(2^k\) leaves all t parities unchanged and shifts the
terminal state by \(3^{Q_t(x)}2^{k-t}\). Thus we may work on the
octave starting at \(2^k\).

Use the reverse-gap experiment of [PARITY, first section](PARITY.md),
through the uniform lifting step only. In detail, the parity word
is fair. Write q for its number of ones and \(d=\lfloor k^{1/4}\rfloor\).
Except for \(q<d\), which has exponentially small probability, replace
the endpoint by a uniform integer in
\[
        [3^q2^{k-t},\,2\cdot3^q2^{k-t})
\]
in the residue modulo \(3^d\) specified by the last d ones. The
total variation error for the joint law of **first bit, q and exact
endpoint** is \(O_A(k^{-A})\). Indeed the progression alignment costs
\(2^{t-k}\). The reverse gap sum s determines the first bit via
\({\bf1}_{s=t}\). The weight \(2^{s-t}\) is at most one, so the
joint lifting estimate of [Weaver, Paper 5/v2, Theorem 1](https://rstation.ai/problems/collatz/papers/5/v2)
costs \(O_B(t d^{-B})\) summed over q, with B arbitrarily large.

In this last experiment, condition on q and the suffix through the
last d ones of length l. The remaining bits are uniform with \(q-d\)
ones, independently of the sampled endpoint. Except for an
exponentially small event, \(l\le t/8\) and \(q\le 3t/5\), by
fair binomial tails. The conditional probability of an odd first
bit is then at most \(24/35<3/4\). Consequently for **any** subset G
of pairs (count, endpoint), in the original octave
\[
           \Pr({\rm odd},G)\le 3\Pr({\rm even},G)+O_A(k^{-A}).
\]
Apply this with G the set of pairs realized in the octave only by odd
starts. This proves (3). No comparison at a single rare endpoint was
used.

## 3. Integrating bounded drops

For \(u\ge1\), put \(k=\lfloor\log_2 u\rfloor\). At each n take
the union \(V_n(u)\) of the **symmetric** intervals
\([R_x-u b_x,R_x+u b_x]\) over starts \(x\le Q\) with n odd
departures to their first landing. We claim, for every fixed A,
\[
     \sum_{n\ge1}|V_n(u)|
        \ll_A u\left(1+k+\frac{\sqrt J}{(1+k)^A}\right).           \tag{4}
\]
At each covered point and depth choose a representative of least h.
Count in shells \([2^j H,2^{j+1}H)\). There are \(O(J)\) shells.
Those with \(j\le4(k+1)\) cost \(O(u(1+k))\) by summing \(2u/x\),
since each start has only one depth.

For larger j put \(m=\lfloor j/2\rfloor\). Neither x, its right
neighbor nor any integer in its aligned block of length \(2^k\)
can land by m since each step retains at least half the state.
If an even v from this block agrees with x at t from Section 2 in
state and count, \(z=v/2\le x\) lands at the same a with the same n
one step earlier. Then
\[
                     b_z=2b_x,\qquad R_z=R_x-(v-x)b_x .
\]
Since \(|v-x|\le u\), its interval contains the entire old interval,
contradicting minimality. The same argument excludes x even, and
excludes agreement of odd x with \(x+1\) at m. The shorter
representative need not be in the same shell, but it is still
within the cap. See [Sharp.compress](Sharp.lean).

Thus both the rare event (3) on the low k bits and the adjacent
failure at m are required. Given **any** initial k bits, the latter
has probability \(O((1+k)/\sqrt m)\) by
[Weaver, Paper 124, Lemma 2, (6)](https://rstation.ai/problems/collatz/papers/124),
since \(m\ge2k\). The first k parity bits and low k starting bits
determine one another. Each full shell has a whole number of periods
modulo \(2^m\), and the final truncated shell costs at most the full
one. Use (3) with exponent \(A+1\), multiply the bounds, and sum
\(O(u(1+k)^{-A}/\sqrt j)\) over j. This proves (4).

Fix a large integer L. For \(0<y<2\) set
\[
      P_L(y)=\sum_{n\ge1}\max_{x\le Q,\ {\rm depth}\ n}
                                      \min(L,p_x(y)),
\]
with empty maximum zero. We have
\[
                       \int_0^2 P_L(y)\,dy\ll_L\sqrt J .          \tag{5}
\]
To see this, split into ordinary and exceptional starts as in
[TUBES](TUBES.md). The exceptional terms have summable individual
integrals \(O((1+\log x)/x)\). Ordinary starts give only \(O(J^B)\)
distinct depths for some fixed B by [STOPS](STOPS.md), uniformly
in H. Indeed they reach a state of polynomial size in J within
\(O(J)\) steps, so any remaining depth is determined by one such
state.

In the integral over superlevel heights w for the ordinary terms,
\(0<w<J^{-B-2}\) costs \(O(1)\) by the depth count. From there to
\(\log_2(4/3)\) the multiplier is \(u=1/(3(2^w-1))\ge1\).
In each range \(2^k\le u<2^{k+1}\), \(\int u\,dw\ll1\).
Only \(k=O(\log J)\) occur, so (4) with \(A=2\) gives total
\(O((1+\log J)^2+\sqrt J)\). From \(\log_2(4/3)\) to L use
(4) with \(u=1\). This proves (5).

## 4. Controlling large drops on a single path

Take \(\epsilon=10^{-4}\), \(m_0=\lfloor J/8\rfloor\). We may
discard all y with \(p_v(y)>\epsilon J\) for some \(H<v\le Q\)
at cost \(O(J2^{-\epsilon J})\), by \(b_v\le1/v\).
Call a state irregular if its first \(m_0\) parity bits fail any of
the following tests.

* At most \(0.55m_0\) bits are one.
* There is a one at an index at least \(0.99m_0\), numbering from zero.
* For consecutive ones within the block, sum their distances e
  over just those pairs with \(e\ge L\). This sum is at most \(\epsilon J\).

Fix L sufficiently large, independently of J. Under fair bits the
failure probability is \(O(e^{-cJ})\) for some \(c>0\). The first
two assertions use binomial tails. For the third, continue the bits
independently beyond the block. The internal distances form a
prefix of at most \(m_0\) iid positive geometric gaps after the first
one. For a gap g the mean of \(g{\bf1}_{g\ge L}\) tends to zero
and it has a finite positive exponential moment, so a fixed Chernoff
bound applies to the sum for \(m_0\) gaps.

Discard all y admitting an irregular v in \((H,Q]\) with
\(p_v(y)\ge L\). This costs \(O(J e^{-cJ})\) in length. Indeed
the parity test is exact on each period of \(2^{m_0}\) starts,
and \(H\gg 2^{m_0}\), so summing \(O(1/v)\) over the irregular
starts in complete binary octaves meeting the range suffices.

On the path in (2) select the earliest odd departure in \((H,Q]\)
with \(p_v(y)\ge L\). Group it with all such departures among the
next \(m_0-1\) steps. Repeat at the earliest uncovered one. Each
group costs at most \(2\epsilon J\) in the sum of the large drops.
In fact the initial site costs at most \(\epsilon J\). For any
other large site w in the same group take its preceding odd departure
v on the path, at distance e. Then
\[
       b_w=2^e b_v/3,\quad y-R_w\ge b_v/3,\qquad
       p_w(y)\le\log_2(1+2^e/3)\le e .
\]
Hence \(e\ge L\), and the third test pays for all such sites
together. The intermediate states need not be under the cap.

There are at most **100 groups** for large J. If another group
follows a group beginning at u, take the last odd departure v
in the full \(m_0\)-step block beginning at u. It has offset
\(l\ge0.99m_0\). With \(q_l\le0.55m_0\) odd steps before it
in this block,
\[
           b_v/b_u=2^l/3^{q_l}\ge 2^{0.1m_0}.
\]
At the next selected start w, \(y-R_w\ge b_v/3\), so
\(p_w(y)\ge1\) implies \(b_w\ge b_v\). The first selected slope
is at least r because \(y-R_u>r\), and all slopes are at most one.
This proves the group bound by multiplication.
[Sharp.jump and Sharp.blocks](Sharp.lean) check the cleared
one-gap comparison and the finite growth bound, respectively.
One may use integer logarithm levels \(\lfloor\log_2(b_u/r)\rfloor\)
and \(s=\lfloor0.1m_0\rfloor\) for the latter, taking powers of
two of those levels and upper exponent \(\lceil J\rceil\).

Thus large drops in \((H,Q]\) cost at most \(J/50\) in total.
The remaining odd departures up to Q have distinct positive
remaining depths and their contribution is bounded by \(P_L(y)\).
Equation (2) now implies \(P_L(y)\ge J/5\) for large J outside the
discarded sets. Integrating (5), adding the discarded lengths and
undoing the translation gives the desired \(O(J^{-1/2})\) bound
for arbitrary anchor values.

## 5. Removing the floor and matching the bound

For general S assign to each anchor the correction of its own
stopped path, with zero on unused anchors. The tail bound in
Section 1 ensures a positive product even on infinite simple paths.
The multiplication rule for the path product now includes every
source whose stopped path touches the floor. All others have
corrections in \([0,O(H^{-\sigma})]\) by the reciprocal tail.
The extra neighborhood length is negligible, proving the upper
bound in (1).

For the lower bound use [LOCAL, (3)–(4)](LOCAL.md) with endpoint
a prime to three and \(s=2n\). Fix \(\eta=1/8\). Choose n maximal
with \(Y=(4/3)^n\le1/(2ar)\). As \(ar\to0\) the estimate supplies
\(\gg Y/\sqrt n\) odd starts reaching a for the first time
at these exact clocks. Their corrections \(1-x/(aY)\) have spacing
at least \(2r\). Disjoint open neighborhoods therefore give
\[
               |K(\{a\})_r|\gg \frac{1}{a\sqrt{\log_2(1/(ar))}}.
\]
This proves (1) for fixed a. The upper bound also removes the
logarithmic loss in the synchronized tail estimate of
[TUBES, (2)](TUBES.md), by the same spacing argument there.

Only the stated finite inequalities are kernel checked. The
synchronization input, reverse-gap mixing, lower count and analytic
proof are written mathematics. The sharpness of this bound even
for the target 1 illustrates why a vanishing neighborhood estimate
alone cannot rule out individual escaping sources.
