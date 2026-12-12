# Three bits at a fixed distance from the top, with no ceiling

**PROPOSED.** This is a second use of the [geometric recovery](RECOVERY.md)
argument. It applies to successive odd states satisfying
\(2^{a_i}x_{i+1}=3x_i+1,\ x_i\ge4S,\ S=2^L\) with L integral.
Take \(P\ge S^\eta\) states for fixed \(\eta>0\). There is no upper
bound, no distinctness hypothesis and no requirement that the states
return near S. Use
\[
     v_i=\{\log_2 x_i\},\qquad Y_i=S2^{v_i},\qquad Z_i=\lfloor Y_i\rfloor .
\]
Thus \(Z_i\) consists of the leading \(L+1\) binary digits. We use
two observations, separately.

* \(U_i=Z_i\bmod8\), the three low bits of this prefix.
* \(V_i\), the cell of \(\{Y_i\}\) in **any fixed finite** partition
  of the circle into half-open arcs of lengths at most \(1/16\).
  One may take the next four bits, extending by zeros at the units.

Let \(C>0\) satisfy \(\|q\gamma\|\gg q^{-C}\) for every positive
integer q, where \(\gamma=\log_2 3\) and the norm denotes distance
to an integer. Choose any lags satisfying (2) of RECOVERY with
\(W=0\). For a uniform launch I and all fixed \(u,v\ge1\),
both observations \(D=U,V\) satisfy
\[
 \boxed{\displaystyle
    \liminf \frac{H((D_{I+t+jl})_{0\le t<u,\,0\le j<v})}{uv}
       \ \ge\ \frac{\gamma}{1+\rho}
                    \min\!\left(\eta,\frac1{1+C}\right).}           \tag{1}
\]
For a single column the denominator \(1+\rho\) can be dropped,
as explained below. Entropy is in bits. A finite C exists by the same
two-logarithm input as in RECOVERY. If using the stronger external
input \(\mu(\log_2 3)\le3\) specified there via PR 235,
one may let \(C\downarrow2\). That gives the bound \(\gamma/6\)
for suitable lags when \(\eta\ge 1/3\). We have not checked that
external manuscript.

The depth is measured **from the most significant bit**. The point
of (1) is that the number of bits remaining after that depth can
be as small as two for U and zero for V. It does not assert
uniformity. The related argument in [BOUNDARY §3](../tensor/BOUNDARY.md)
decodes a fixed column of fractional parts in a bounded height
ratio regime. In [CASCADE of PR 230](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/altitude/CASCADE.md)
and [COEFFICIENT of PR 234](https://github.com/GettysburgResearch/collatz/blob/a49b571b481b96d8d6a916c0f7ea9d2685dc9b96/research/integer-fibres-20261212/waves/COEFFICIENT.md),
one has substantially stronger cancellation when the distance above
the last digit is sufficiently large.

## 1. A common integer recurrence

Write \(b_i\) for the winding of the angle. Then
\[
 v_{i+1}=v_i+\gamma+\epsilon_i-b_i,\qquad
 0<\epsilon_i=\log_2(1+1/(3x_i))\le1/S,\quad b_i\in\{1,2\}.
\]
Consequently
\[
       2^{b_i}Z_{i+1}=3Z_i+e_i,\qquad
       e_i=3\{Y_i\}-2^{b_i}\{Y_{i+1}\}+Y_i/x_i\in\mathbb Z.        \tag{2}
\]
Since \(0<Y_i/x_i<1/2\), we have \(-4<e_i<7/2\).
From consecutive U and the winding, \(e_i\) is known modulo eight,
so it is determined.

For V, select a lift to a real interval of each partition arc,
using the same choice whenever that arc occurs. Write
\(Y_i=Z'_i+r_i\), with \(Z'_i\) integral, \(r_i\) in that interval
and \(|r_i|\le2\). The corresponding
\(e'_i=3r_i-2^{b_i}r_{i+1}+Y_i/x_i\) is an integer in a known
interval of length at most \(7/16+1/2<1\). So it too is determined
by the consecutive observations and winding. In either case write
B for the integer label being decoded, Z or \(Z'\). It differs
from Y by at most two. If length-\((n+1)\) observations and n
windings agree, the two initial B's agree modulo the power of two
whose exponent is the sum of the n windings. This is just (2)
iterated, with the agreed error terms cancelling.

## 2. Recovery with both types of observation

Use k and n of RECOVERY §2 with W zero. The winding sum through
r steps differs from \(r\gamma\) by at most \(1+r/S\).
Supply the n windings in each column and
\(f_j=\sum_{i<jl}b_i-jm\), as well as the observations. This costs
\(o(L)\) extra bits, since the winding words have \(O(n+1)\)
possibilities as in RECOVERY and the f's are bounded.
Along these columns
\[
           2^{f_j}B_{jl}=\lambda^j B_0+O(1+kl)
\]
by the exact Y recurrence and the bound on the rounding errors.
Two equal records give (4) of RECOVERY with \(d=B_0-B'_0\)
(where the prime now distinguishes the two launches),
\(Q=2^{\lfloor \gamma n-5\rfloor}\) and \(E=O(1+kl)\).
The first observation is exact. Thus the scalar decoder recovers
the integer B at launch. In one column we may instead take
\(n=\lceil(L+5)/\gamma\rceil\), using the divisibility at the
end of §1 directly. This recovers B using only one winding word
of cost \(o(L)\) beyond the observations. At this longer length the
winding cuts are still separated by \(\gg n^{-C}\), so at most one
can be ambiguous within the \(O(n/S)\) perturbation.

## 3. Information even with repeated states

Fix \(0<\beta<\min(\eta,1/(1+C))\) and let \(M=\lfloor S^\beta\rfloor\).
In any M successive dates the angles are pairwise at circular
distance at least
\[
            c M^{-C}-M/S\gg M^{-C}\gg 1/S,
\]
with the last ratio tending to infinity. This separates the integer
B's as the exponential map on \([0,1)\) has derivative bounded
below by \((\log_e 2)S\) after scaling by S. Partition the usable
launches into blocks of M. Each value occurs at most once per block.
Hence a uniform launch has \(H(B_I)\ge\beta L-O(1)\). Now tile
and let \(\beta\) tend to the stated endpoint as in RECOVERY §3.
This proves (1) and the stronger bound for one column.

## 4. A consequence for distinct paths

For any P consecutive **distinct** odd states, with no lower or
upper height assumption, let \(L\to\infty\) with
\(L\le(1-\epsilon)\log_2 P\) for fixed \(0<\epsilon<1\).
Use the same observations, with missing bits padded by zeros.
Here (1) holds with \(\eta=1\). More precisely one can replace
the minimum in (1) by
\[
         \min\left(\frac1C,\frac{1}{1+C}
                            \liminf\frac{\log_2 P}{L}\right).
\]
Fix \(\beta\) strictly below this minimum and use M as above.
The sum of the angular corrections on the whole segment is
\(O(1+\log P)\) by distinctness. On disjoint blocks of M dates
mark those whose correction sum is at least \(cM^{-C}/2\).
There are \(O(M^C(1+\log P))\) marked blocks, comprising
\(o(P)\) dates since \(M^{1+C}\log P=o(P)\).
Within each unmarked block all B's are separated as in §3.
There are at most \(4S\) dates below \(4S\). Discard launches whose \(kl+n\) window meets a
date below \(4S\). This loses \(O((kl+n+1) S/P)=o(1)\) of
launches. The retained dates have B entropy at least
\(\beta L-O(1)\), so the record entropy on all dates is
at least \(\beta L-o(L)\) by conditioning on retention.
Tiling proves (1). The same reasoning works for a single column.
