# The first possible smaller merger anywhere on the initial odd ascent

Fix \(h=v_3(x-1)\ge1\) and consider odd positive \(x>1\). At native date \(0\le i\le v_2(x+1)\), define the odd surplus of a positive source reaching \(T^i x\) as its number of odd departures up to the meeting minus \(i\). The construction below gives the exact least surplus that can occur with a source below \(x\), over the entire ring and all these dates. It produces one actual smaller source on a full progression of Mersenne exponents for every \(h\). The same source continues to meet at every remaining date of the ascent.

Write \(E(y)=2y\) and \(O(y)=(2y-1)/3\) for the two reverse shortcut instructions; \(O\) requires \(y\equiv2\bmod3\). Let \(D_e\) consist of the positive \(d\) for which a signed reverse path from \(-1\) reaches \(-d\) using exactly \(e\) instructions \(E\). In particular \(D_0=\{1\}\). Each \(d\le2^e\), because \(O\) never increases the magnitude of a negative integer. Discard initial \(O\)-loops at \(-1\). The remaining signed word has length at most \(5e\). Each of its \(O\) steps, applied at magnitude at least two, multiplies that magnitude by at most \(5/6\). Since the final magnitude is at least one, there are at most \(e\log 2/\log(6/5)<4e\) of them.

For an odd-inverse depth \(a\ge1\) and a positive target \(b\), let \(C(a,b)\) be the least \(L+\epsilon(p)\) among legal reverse words from \(b\) of raw length \(L\) stopping just after the \(a\)-th \(O\), at \(p\). Here \(\epsilon(p)={\bf1}_{p\equiv2\bmod3}\); a missing word has infinite cost. Put
\[
 \widehat B_h=\min_{\substack{0\le e\le h\\d\in D_e}}
              C(h+e,\,2\cdot3^e-d),\qquad
 \widehat j_h=\min\{j\ge1:2^{\widehat B_h+j}<3^{h+j}\}.
\]
The \(e=0\) entry is the [direct positive-target minimum](OPTIMAL_ANCESTORS_ON_TERNARY_RINGS.md) and gives \(\widehat B_h\le 2h\). These formulas are finite calculations. Moreover **the exact first attainable surplus is \(h+\widehat j_h\)**. This improves the [earlier all-ascent lower bound](https://github.com/GettysburgResearch/collatz/blob/486b0421f34f332645c46a723033eda480718d69/research/lean-global-resolvent-20261121/overview/INVERSE_ODD_BUDGET.md) at rings with \(\widehat j_h>1\), and supplies a positive source attaining the new bound on each ring.

## Universal lower bound, with unrestricted raw clocks

Let \(x=1+3^h u\) and start the reverse comparison at \(T^i x=(3/2)^i(x+1)-1\). If a reverse path stops before \(i\) raw ticks it cannot end below \(x\). At positive physical points the smaller real inverse is \(O\); using only \(O\) for those ticks undoes at most the initial ascent.

At the first \(i\) reverse ticks, follow the same word from signed \(-1\). The initial difference is divisible by \(3^i\), since \(2^i\mid x+1\). Hence both tracks are integral throughout those ticks. If \(e\) are reverse doublings and the signed track ends at \(-d\), then \(d\in D_e\) and the physical point is
\[
 3^e(x+1)-d=b+3^{h+e}u,\qquad b=2\cdot3^e-d>0 .
\]
The positive center \(b\) can now follow every physical inverse through the next \(h+e\) odd departures. Before or at that budget the full comparison from the original source is affine \(F(v)\), with \(F(1)\) a positive integer and \(F(-1)\le-1\). The latter inequality follows from both real inverses preserving \((-\infty,-1]\). Its slope is therefore at least one, and \(F(x)\ge x\).

For \(j\ge1\) further odd departures, stop after the first \(h+e\) at \(w=p+2^L u\), where \(p\) is the positive virtual endpoint. As in the direct proof at least \(\epsilon(p)\) doublings must precede the next \(O\), since \(w-p\) is a ternary unit. Strip any final doublings from the proposed smaller source, making it odd. Its final value \(z\) satisfies
\[
 z+1\ \ge\ (2/3)^j(2^{\epsilon(p)} w+1)
 \ >\ \frac{2^{L+\epsilon(p)+j}}{3^{h+j}}(x-1).
\]
The cost is at least \(\widehat B_h\) for \(e\le h\). For \(e>h\) it is at least \(h+e>2h\ge\widehat B_h\). If \(j<\widehat j_h\), the right-hand side is at least \(x-1\), and the odd integer \(z\) is at least \(x\). The total odd count being tested is \((i-e)+(h+e)+j=i+h+j\).

## A positive Mersenne class attains the lower bound

Choose a minimizing pair and the two realizing words. Write \(i_0\le5e\) for the length of the signed word with initial loops removed, and \(L,p\) for the length and endpoint of the positive word. For every \(j\ge\widehat j_h\), prescribe
\[
   u\equiv -(2^{\epsilon(p)}p+1)\,2^{-\widehat B_h}\pmod{3^j}.
\]
This \(u\) is a ternary unit. At any \(x=1+3^h u\) in the resulting class with \(2^{i_0}\mid x+1\) and \(x\) positive odd, perform the signed word from the physical site \(T^{i_0}x\). Follow it by the positive word, \(\epsilon(p)\) doublings and \(j\) consecutive \(O\)'s. The congruence makes the last block legal. Its positive endpoint \(z\) reaches \(T^{i_0}x\) with exactly \(i_0+h+j\) odd departures. The full affine transformation \(F\) from \(x\) to \(z\) has slope \(\alpha=2^{\widehat B_h+j}/3^{h+j}<1\), and \(F(-1)\le-1\). Consequently
\[
                  z\le\alpha(x+1)-1<\alpha x<x .
\]
Following the original orbit forward then gives the same surplus at every \(i_0\le i\le v_2(x+1)\).

For the actual Mersenne sources \(x=2^k-1\), enforce the prescribed \(u\) by selecting \(2^k\equiv2+3^h u\bmod3^{h+j}\). This is one full odd exponent class modulo \(2\cdot3^{h+j-1}\). Every member with \(k\ge i_0\) has the claimed physical witness. At \(h\ge2\) these are \(k\equiv1\bmod6\). The selected \(M=2^{k+1}-1\) would share the bad component of \(x\) and the global floor would put every bad integer at least \(x\), contrary to the exhibited \(z\). The [direct calculation](OPTIMAL_ANCESTORS_ON_TERNARY_RINGS.md) gives the source link and the floor's provenance.

A nonzero native date can change the sharp threshold. At \(h=17\) the direct minimum costs 34 raw ticks and needs 13 odd departures beyond the contact depth. The all-date minimum costs 33 and needs only 11. The minimizing signed path is three doublings from \(-1\) to \(-8\), so \(e=3\), \(b=46\). The positive source \(111\) reaches 46 in 33 ticks with 20 odd departures. Its one-even charge is zero. This gives an entire exponent progression whose one smaller positive member meets from date three with surplus 28. Every direct ancestor on that ring needs surplus at least 30.

## Independent finite calculation and a uniform deep-ring bound

A minimum of cost at most \(2h\) needs only odd \(p\le 2(4/3)^h\), since \(p\le2^L b/3^{h+e}<2^{L+1}/3^h\). Enumerate actual forward paths from these \(p\) through \(2h\) raw ticks. At a candidate target with \(q\) odd departures set \(e=q-h\); check \(d=2\cdot3^e-b\) by iterating the signed start \(-d\) through at most \(5e\) ticks. This inward calculation and the independent outward branching calculation agree through \(h=26\).

For **every \(h\ge207\)**, a smaller source at any date of any such ascent needs at least \(i+h+31\) odd departures. Indeed a budget \(j\le30\) would require \(2^L/3^h<(3/2)^{30}\) by the lower-bound argument. Hence \(p<2(3/2)^{30}\). All 191,751 positive odd integers below that cutoff reach 1 in at most 164 odd departures, as certified by the included exact recursion. If \(e>0\) then \(b\ge4\), so its visit from \(p\) must occur before hitting 1 and would already use \(h+e>164\) odd departures. For \(e=0\) the path ends at 1, with at least \(h-164\) extra standard laps. Its multiplier satisfies \(2^L/3^h\ge(4/3)^{h-164}\ge(3/2)^{30}\), again impossible. This uniform bound does not assert divergence of \(\widehat j_h\); the unrestricted growth of the all-ascent threshold could also depend on the behavior of larger positive starts.

Every conclusion concerns ordinary source order, with explicit separate raw and odd clocks. The inverse paths do not establish a counted sibling at every input, or a smaller source for the exponents outside the specified congruences. [Exact integer replay](check_full_ascent_ancestors.py)
