# Exactly two bits survive a local repair at the fourfold cut

**Proposed written theorem with finite Lean checks.** A strategy for
extending the pair argument in [SEAM](SEAM.md) would be to change the
lifts by small integer errors near the angular cut. One would like an
equality of two pair sums at the terminal date to imply equality of the
corrected sums earlier. We classify every real function with that
property on all ordinary paths in a common finite window. It may depend
on the entire path and the scale. The classification forces a linear
size error for integer repairs at any fixed date at least two steps
before the cut.

For a single failure of the uncorrected implication, see
[the four-date example](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/descent/SEAM.md).
Here the exceptional date is numbered with the opposite choice of
octave endpoint for the winding calendar.

## 1. Paths and statement

Fix an integer \(L\ge3\). Put
\[
  \gamma=\log_2 3,\qquad m_t=\lceil t\gamma\rceil-1,\qquad
  b_t=m_{t+1}-m_t.
\]
Thus \(b_t\in\{1,2\}\), no two ones are consecutive, and
\((b_{-2},b_{-1},b_0)=(2,1,2)\). Use all the following paths at
a large positive odd scale s. The dates run from \(1-L\) through 1.

* Each \(x_t\) is an odd integer in \([s,4s)\) and \(Y_t=C_tx_t\).
* Away from date zero, \(C_t\in\{1,2\}\) and \(2s\le Y_t<4s\).
  Require \(C_1=2\). At the cut allow \(C_0\in\{1,2,4\}\).
* For each departure \(2^{b_t}Y_{t+1}=3Y_t+C_t\) and
  \(2^{b_t}C_{t+1}/C_t\ge2\).

These are literal odd Collatz paths because
\(3x_t+1=(2^{b_t}C_{t+1}/C_t)x_{t+1}\).
The winding at zero permits \(C_0=4\) only on the high side of the
lift cut \(4s\), and \(C_0=1\) only below it. For any path write
\[
 x=x_1,\qquad P=\mathbf 1_{C_0=2},\qquad
 Q=\mathbf 1_{C_{-1}=1,\ C_0\ne1}.
\]

**Theorem.** For sufficiently large s, suppose a real function F of
a path preserves terminal pair equalities. This means for every four
paths, allowing repetitions,
\[
        x^{(1)}+x^{(4)}=x^{(2)}+x^{(3)}
        \quad\Longrightarrow\quad
        F^{(1)}+F^{(4)}=F^{(2)}+F^{(3)}.                           \tag{1}
\]
Then there are real constants \(\lambda,a,b,c\) such that
\[
                      F=\lambda x+a+bP+cQ.                        \tag{2}
\]
Conversely all these functions satisfy (1). If F is integer valued,
\(18\lambda\) is an integer. Consequently for any fixed
\(1-L\le t\le-2\), every integer valued F satisfying (1) obeys
\[
               \max_{\text{paths}}|F-Y_t|\gg_L s.                \tag{3}
\]
One may choose L arbitrarily large before fixing s. Thus the date t
can have any fixed amount of earlier padding, which also makes
\(3\nmid x_t\) when there is at least one preceding edge.

## 2. Available terminal values

Call a tag history legal if it meets the alphabet conditions and
\(2^{b_t}C_{t+1}/C_t\ge2\) at each step. At a winding one this
means \(C_t\le C_{t+1}\). For a winding two it is automatic in the
specified alphabets. Every legal history H has one odd terminal class
modulo \(M=2\cdot3^L\) before the real inequalities are imposed.
Indeed with \(a_t=b_t+\log_2(C_{t+1}/C_t)\ge1\) use
\[
                x_t=(2^{a_t}x_{t+1}-1)/3.
\]
Integrality at the earliest date gives a single class modulo \(3^L\)
with a unit leading coefficient. Reduction to lower powers gives
integrality at every intermediate date, and odd x gives odd
predecessors. Equivalently, with \(B_j=\sum_{i=1-L}^{j-1}b_i\),
\[
  2^{B_1+1}x
     =3^L Y_{1-L}+\sum_{j=1-L}^{0}3^{-j}2^{B_j}C_j.              \tag{4}
\]

All height conditions cut this class by a single interval, since each
earlier label is increasing affine in x. There is \(\epsilon>0\)
depending only on L for which these intervals contain the following
ranges of \(z=(x-3s/2)/(\epsilon s)\).
\[
  \begin{array}{c|ccc}
       C_0 & 1 & 2 & 4\\\hline
       \text{range of } z& [-3,-1]&[-5,5]&[1,3]
  \end{array}                                                     \tag{5}
\]
At \(x=3s/2\) the labels have values
\(2s\,2^{t\gamma-m_t}+O(L)\) by backward iteration. All intermediate
homogeneous multipliers \(2^{m_j-m_i}3^{i-j}\) are between \(1/2\)
and 2. At each nonzero date the leading label is strictly within
the octave. At zero the leading label is \(4s\) and
\(Y_0=(8x-C_0)/3\). Small enough \(\epsilon\) therefore works,
uniformly in the history. In particular every history has many
consecutive terms of its progression.

## 3. Removing the common slope

For each history, three consecutive progression values satisfy a
pair equality with the middle one repeated. Hence F is affine on
this progression. Comparing increments of length M on any two
histories via (1) makes the slope \(\lambda\) common to all histories.
Write \(f(H)=F-\lambda x\), constant on the history H.

At a slot \(t\le-1\), compare any two legal changes of its tag
from 1 to 2, each keeping the other slots unchanged. By (4) the
two terminal increments have the same residue modulo M. Each
change leaves \(C_0\) unchanged. In each of the two pairs choose
the old x near the center of an available range (5) and add the
same increment, taken in \([0,M)\), to obtain the new x. These
choices are legal for large s. Equation (1) then shows that both
changes increment f by a common number \(w_t\). Reducing all
the earlier tags to ones, oldest first, preserves legality.
Consequently
\[
         f(H)=g(C_0)+\sum_{t=1-L}^{-1} w_t(C_t-1).                \tag{6}
\]

We next force every \(w_t\) for \(t\le-2\) to be zero.

## 4. Quartet continuations of arbitrary length

Use signs \(+,-,-,+\) and denote the signed sum of a tag row by V.
At zero use the row \((1,2,4,2)\). At date \(-1\) use
\(N=(1,1,2,1)\). Prescribe auxiliary signed label values
\(h_1=0, h_0=h_{-1}=1\). These satisfy
\[
                 3h_t+V_t=2^{b_t}h_{t+1}.                       \tag{7}
\]
Any continuation by legal binary rows and integer h obeying (7)
is usable. In fact, (4) summed with the four signs shows that the
terminal residues sum to zero with these signs modulo \(3^L\),
hence modulo M by oddness. Choose the first three terminals in their
classes within M of \(z=-2,-1,2\) respectively in (5), measuring
the error of M in the original x coordinates. Set the fourth to the
second plus the third minus the first. Its class is right and its
z is near 3, admissible for \(C_0=2\). Thus each continuation gives an
**exact** terminal equality on actual paths. In particular (1) and
(6) give
\[
        \sum_{t=1-L}^{-2} w_t V_t
                     =-g(1)+g(4)+w_{-1}                         \tag{8}
\]
for every continuation.

A default backward continuation keeps h equal to one, using N on
a winding one and \(D=(2,1,2,2)\) on a winding two. Their signed
sums are \(-1,1\). There are no successive winding ones, and
\(N\le D\) coordinatewise. At **any** chosen date \(t\le-2\),
retain the default rows on the later dates and use the following
alternative at t.

| \(b_t\) | alternative row | V | \(h_t\) |
|---:|:---:|---:|---:|
| 1 | \(U=(2,1,1,2)\) | 2 | 0 |
| 2 | \(W=(1,2,2,1)\) | −2 | 2 |

For the first alternative the later row is D, which dominates U.
Continue with all ones and zero h. For the second, continue backward
from h equal to two as follows.

* At a winding two choose U, retaining h equal to two.
* At a winding one followed in forward time by W choose W, also
  retaining h equal to two.
* At a winding one followed by U choose \((2,1,1,1)\), giving
  h equal to one. Resume the default continuation on earlier dates.
  The immediately earlier winding, if present, is two.

These rules satisfy (7) and the adjacency conditions. Thus for each t
there are two continuations differing at t by 3 in V up to sign
and coinciding at every later slot. Comparing (8), oldest slot first,
shows inductively that \(w_t=0\) for every \(t\le-2\).
The default continuation then gives \(g(4)=g(1)-w_{-1}\).

## 5. Reading the two bits and the integer slope

The remaining possibilities in (6) have
\[
   f=g(1)+(g(2)-g(1))P+w_{-1}(C_{-1}-1-\mathbf1_{C_0=4}).
\]
The last parenthesis equals \(P-Q\), proving (2). For the converse,
the last two steps give
\[
   16x=9Y_{-1}+3C_{-1}+2C_0\equiv5+5P-3Q\pmod9 .
\]
In a terminal equality the signed sums of P and Q have magnitudes
at most two. Reducing first modulo three and then modulo nine shows
both sums vanish. This proves (1) for every function (2).

Suppose now F is integer valued. Then \(M\lambda\) is an integer
by progression increments. Compare two histories differing only by
a change \(1\to2\) at \(-2\), with all earlier tags one and later
tags two. They are both legal. By (4) the difference d of any two
corresponding terminal values is even with \(v_3(d)=2\). Since
the two bits agree, \(\lambda d\) is an integer. Bézout's identity
and \(\gcd(M,d)=18\) give the asserted restriction on the slope.

On each history, the affine dependence of \(Y_t\) on x has slope
\(2^{1+B_1-B_t}/3^{1-t}\). For \(t\le-2\) its reduced denominator
is divisible by 27. The distance to the nearest multiple of
\(1/18\) is positive. Taking the two ends of any long progression
in (5) proves (3).

**Window length.** The same proof of (2) and the slope restriction
works for variable L whenever
\[
       s\min_{1\le j\le L}\|j\gamma\|\,/3^L\ \longrightarrow\ \infty,
\]
where the norm is distance to the nearest integer. Indeed one
can take \(\epsilon\) in (5) equal to a sufficiently small absolute
constant times this minimum. The distance of each nonzero ideal
label from both octave endpoints is at least a constant times s
times this minimum. This absorbs both the \(O(L)\) displacement
and all the progression adjustments of size \(O(M)\).

## Checks and limits

[SeamMaps.lean](SeamMaps.lean) proves the weighted vanishing implication
(8) for arbitrary calendar length, including the existence of every
needed continuation. It also checks the two-bit formulas and the
modulo-nine decoding. Lean 4.36.0 with Mathlib and warnings as errors
reports only propext, Classical.choice and Quot.sound among the printed
axioms. The real placement, passage to actual pair equalities,
affine reduction and displacement bound are written proofs.

The argument ranges over all admissible ordinary paths. A hypothetical
cycle need only contain a subset of them. In particular, the available
terminal intervals in §2 do not consist of ranks of that cycle. A
repair depending on which paths occur together in a cycle remains
open. This result does not exclude a fourfold cycle.
