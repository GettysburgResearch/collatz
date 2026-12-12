# Prescribed ordinary descent inside an arbitrarily late slice

**PROPOSED elementary construction.** Use the shortcut map and
\(x_k,z_s,g_s,C_s,q_s\) of [EXPONENTS](EXPONENTS.md).
Given \(h\ge4,\ s\ge1,\ u\equiv1,3\bmod 8\) positive, we can
compute a residue of k modulo \(2^{h+L-2}\) with
\[
                     L\le (7/2)(h+s)+40 .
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

At \(d>0\) put \(v=\nu_2(3^d-1)\). If \(w=\nu_2(c)\le v\), take
w matched evens. Otherwise (including \(c=0\)) take one matched
odd, then \(v-1\) matched evens. This works since \(3c+1-3^d\)
has valuation v in the latter case. Now c is odd, so take the
lower odd and upper even, decreasing d by one.

For this stage write \(l_d\) for duration and \(A_d\) for the
product of the lower multipliers \(3^e/2\). At most two odd steps
contribute to the additive cost, so \(U'\le A_dU+2\).
Put \(C=3/\log_2(8/3)\), \(B=1+C\log_2(3/2)\).
In the first case \(l_d+C\log_2 A_d\le B\). In the second it is
\(2B\) for odd d and at most B for even d, since
\(v=1\) for odd d and \(v=2+\nu_2(d)\ge3\) otherwise.

Let \(P=\sum_{d=1}^g l_d\). Since
\(\sum_{d=1}^j(v_d+1)=3j+\lfloor j/2\rfloor-\operatorname{popcount}(j)\)
where \(v_d=\nu_2(3^d-1)\), \(P\le3.5g\). For \(0\le j\le g\),
use the duration bound on \(d>j\) and the weighted bound on \(d\le j\).
This gives
\[
 P+C\log_2\prod_{d=1}^j A_d
 \le3.5g-(3.5-1.5B)j+\operatorname{popcount}(j)+(1+B)/2 .
\]
Since \((3.5-1.5B)/C>0.06\), the products sum to at most
\(2500\cdot 2^{(3.5g-P)/C}\), using
\(\sum_{j\ge0}4(j+1)2^{-0.06j}<2500\). Thus at the tie the
separation is at most \(5000(1+U_0)2^{(3.5g-P)/C}\).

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
                 3.5g+C\log_2(1+U_0)+33 .                      \tag{1}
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
Then \(\log_2 k\le(3.5+(4.5+\log_2 3)\epsilon)s+O(1)\) and
\(\log k\gg s\). For any fixed \(\alpha<2/7\), small enough
\(\epsilon>0\) therefore gives infinitely many k with both the
ascent surplus and the mandatory post-crest delay for every counted
sibling of order at least \(\log k\), yet a counted merger by
\(k+O(\log k)\) to a source with odd part \(<x_k/k^\alpha\).
This is a family of selected successes.
