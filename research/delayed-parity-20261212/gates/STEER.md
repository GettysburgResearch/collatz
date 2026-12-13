# Prescribed ordinary descent inside an arbitrarily late slice

**PROPOSED elementary construction.** Use the shortcut map and
\(x_k,z_s,g_s,C_s,q_s\) of [EXPONENTS](EXPONENTS.md).
Given \(h\ge4,\ s\ge1,\ u\equiv1,3\bmod 8\) positive, we can
compute a residue of k modulo \(2^{h+L-2}\) with
\[
                     L\le 3(h+s)+30 .
\]
Every \(k>s\) therein satisfies \(\nu_2(3^k u+5)=h\) and meets
\(z_s=2^s x_{k-s}\) in both clocks by \(k+h+L\). This lowers the
ordinary odd source by a factor greater than \(2^s\). The algorithm
is polynomial in \(h+s+\log u\) and never builds \(2^k\).

The result extends [PR 228's gap-one construction](https://github.com/GettysburgResearch/collatz/blob/40982e3712b42f081b0a94d6fc763b48c5deb10c/research/ordinary-20261202/sibling/FORCING_AFTER_DELAY.md).
The grade steering step is from [PR 225](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/FORCED_SUPERDIFFUSIVE_FUSION.md).
We budget the grade and the final separation together.

## Pair bound

Take \(X,3^g X+c\) with integer c, grade gap \(g\ge0\), and
X an odd-affine function of an unread binary tail. Each parity e of
X costs one bit, leaving the same freedom. At current gap d, with
upper parity f, write \(U=|c|/3^d\). While \(d'=d+f-e\ge0\),
\[
 2c'=3^fc+f-3^{d'}e,\qquad U'\le(3^e/2)U+1/2.
\]
When both are even the additive cost is zero.

At \(d>0\) put \(v=\nu_2(3^d-1)\), equal to 1 at odd d and
\(2+\nu_2(d)\) at even d. A standard decrease uses
\(w=\nu_2(c)\) matched evens if \(w\le v\). Otherwise, including
\(c=0\), use one matched odd then \(v-1\) matched evens, since
\(3c+1-3^d\) has valuation v. Now c is odd, so take the lower
odd and upper even, decreasing d by one.

For l dates containing q lower odd moves write \(A=3^q/2^l\)
and \(R=3q-l\). With \(C=3/\log_2(8/3)\) we have
\[
                 l+C\log_2 A=(C-1)R .
\]
A standard decrease costs at most \(v+1\) ticks, \(R\le2\)
for even d, \(R\le4\) for odd d.

### Four decreases at once

Start at \(d=4r\). We will spend at most \(v+7=11+\nu_2(r)\)
ticks with \(R\le10\), using at most eight lower odd moves.
For this, first give a two-decrease rule for any positive even d.
Its budget is \(v+2\).

* If \(w<v\), take w matched evens and decrease immediately.
  This leaves \(L=v+1-w\ge2\) ticks for the odd gap. Before its
  standard decrease, take up to \(L-2\) matched evens while possible.
  Its score is at most \(\max(2,6-L)\), since either the offset
  becomes odd or we paid all \(L-2\) evens. The pair thus has
  \(R\le\max(4-w,7-v)\). For \(v\ge4\), equality at 4 requires
  two immediate decreases, since when \(w=0\) we have \(L\ge5\).
* Otherwise write \(a=-c/2^v,\ b=(3^d-1)/2^v\). The first v
  lower bits can be prescribed freely and both arms have matching
  parities through these bits because their initial difference is
  divisible by \(2^v\). If I lists the odd dates starting at 0,
  the new negative of the offset is
  \[
             M=3^{|I|}a+b\sum_{i\in I}2^i3^{\#\{j\in I:j>i\}}.
  \]
  Choose \(M\equiv3\bmod4\). This gives two immediate decreases,
  since after one the negative offset is \((M+3^{d-1})/2\).
  For odd a choose the empty set or \(\{2\}\). For even a try
  \(\{0\}\). If that fails, \(3a+b\equiv1\bmod4\), so use
  \(\{0,2\}\) or \(\{0,3\}\). At \(v=3\) use the former.
  At \(v\ge4\) choose between them to obtain \(M\equiv7\bmod8\)
  as their values differ by \(4b\). The next offset is then
  odd too, since its negative is \((M+5\cdot3^{d-2})/4\).
  Here \(R=3(|I|+2)-(v+2)\).

At \(d=4r\), the first pair thus has \(R\le3\) except in two
cases. Usually take the next pair at \(d-2\) by the same rule,
which at \(v=3\) costs at most five ticks with \(R\le7\).
If the first pair was two immediate decreases, take two standard
decreases instead, costing at most six ticks with \(R\le6\).
If the first pair used \(|I|=2\), it has \(R\le6\) and left
an odd offset, so the next pair uses \(w=0\) and has \(R\le4\).
This proves the four-decrease bounds.

### Cost through the tie

First use standard decreases down to \(4m\), \(m=\lfloor g/4\rfloor\).
These cost at most \(3(g-4m)\) ticks and at most six lower odd moves.
Then use the four-decrease blocks from \(r=m\) down to 1. The
duration bound through blocks \(1,\ldots,j\) sums to
\(12j-\operatorname{popcount}(j)\). Let P be total duration and
\(A_r\) each block's lower multiplier. For the suffix of j blocks
use the score bound, and for all earlier stages the duration bound.
This gives \(P\le3g\) and
\[
 P+C\log_2\prod_{r=1}^j A_r
 \le3g-\big(12-10(C-1)\big)j+\operatorname{popcount}(j).
\]
Since \((12-10(C-1))/C>1/3\), the products sum to at most
\(24\cdot2^{(3g-P)/C}\) by \(\sum_{j\ge0}(j+1)2^{-j/3}<24\).
In a block \(U'\le A_rU+25\), since at most eight lower odd steps
contribute additive errors and \((3/2)^8-1<25\).
After the initial standard steps \(U\le12(1+U_0)\).
Hence at the tie the separation is at most
\(1000(1+U_0)2^{(3g-P)/C}\).

At a tie halve any nonzero even separation by matched evens.
For odd separation choose the two residues modulo 8 in
\(\{2,4,5\}\), whose differences cover all odd classes.
Each makes exactly one odd departure in three steps, giving a map
\((3X+b)/8,\ b\in\{1,2,4\}\). Thus separation D drops to at most
\((3D+3)/8\). For \(D=1\) this gives zero by integrality.
For \(D>1\), \(D-1\) contracts by at least the factor \(3/8\)
in three steps or \(1/2\) in one. Tie cost is at most
\(C\log_2(1+D)+6\). Including P we obtain
\[
                 3g+C\log_2(1+U_0)+28 .                        \tag{1}
\]

## Applying the bound and imposing a second obstruction

At \(k+h\) write \(m=(3^ku+5)/2^h\). The pair has
\(X=C_s+3^{q_s-s}m,\ g=g_s,\ c=-1-3^g C_s\in\mathbb Z\).
Impose the first bit of m as odd. This fixes the first parities
and leaves full freedom since \(3^{q_s-s}\) is a binary unit.
The new gap is nonnegative and at most \(g+1\), and \(1+U\)
increases by at most \(3/2\). Since \(-8/3\le C_s\le(3/2)^{q_s}-1\),
initially \(1+U\le5(3/2)^{q_s}\). Substitution in (1) gives the
claimed L. Lift \(3^k\equiv(2^h m-5)/u\bmod 2^{h+L}\) one bit at
a time using its order \(2^{h+L-2}\).

For \(u=1\) impose also \(k\equiv1\bmod3^J,\ J\ge1\), by CRT.
Then \(x_k\equiv1\bmod 3^{J+1}\) by lifting the exponent.
By the [ascent budget](PRECISIONS.md), at any \(0\le i\le k\)
a smaller positive visitor to \(T^i x_k\) needs more than
\(i+J+1\) odd departures. Take \(h=J=\lceil\epsilon s\rceil\)
and k in one full combined period beginning at that period.
Then \(\log_2 k\le(3+(4+\log_2 3)\epsilon)s+O(1)\) and
\(\log k\gg s\). For any fixed \(\alpha<1/3\), small enough
\(\epsilon>0\) therefore gives infinitely many k with both the
ascent surplus and the mandatory post-crest delay for every counted
sibling of order at least \(\log k\), yet a counted merger by
\(k+O(\log k)\) to a source with odd part \(<x_k/k^\alpha\).
This is a family of selected successes.
