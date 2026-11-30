# Signed cycle phases force a return out of a two-gap alphabet

Let \(f\) be any binary color on the ordinary positive integers satisfying \(f(Tn)=f(n)\), with the raw shortcut \(T\). An unlike edge \([n,n+1]\) has one unlike dyadic child of the same orientation, since the two doubled endpoints keep their colors. Name the colors at its lower and upper endpoints left and right. At corners immediately after a left-child choice write \(B\) for the odd upper endpoint. The next corner, when present, has the form
\[
 B'=2^H B-1,\qquad H\ \text{positive even},\qquad
 f(2^hB-1)=\text{left}\ (0\le h<H),\qquad f(B')=\text{right}.
 \tag{1}
\]
The corner recursion and evenness are the earlier forbidden-factor theorem. In (1) one can replace \(2^h B-1\) by \(3^h B-1\), since the former takes \(h\) consecutive true odd shortcuts to the latter. All the conclusions apply in either orientation, including the indicator of reaching 1. [Persistent unlike edges and their binary factors](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/wild/DYADIC_BOUNDARY_ADDRESSES.md) · [Ordinary first corner returns](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/wild/FIRST_CORNER_RETURN.md).

**Positive return theorem.** If \(H\ge1262\), then either fewer than 129 further corner returns occur, or **at least one of the next 129 returns has length at least six**. For \(H\ge158\), if the next 12 lengths all belong to \(\{2,4\}\), their ordered word must be
\[
                 (2,4,4,4,4,2,2,2,4,4,2,2).
\]
The longer assertion covers all \(2^{129}\) schedules with 252 first-rejection certificates. Each rejected word prescribes two opposite-colored *positive* inputs whose explicitly computed shortcut states agree at the stated clocks. The number 1262 is a sufficient bound from these certificates. No maximality or optimality is claimed.

## Single-cycle obstruction for any later length word

After the return in (1), append a nonempty finite list \(K_1,\ldots,K_j\) of even return lengths. Put \(S=\sum K_i\), \(m_0=1\), \(m_i=2^{K_i}m_{i-1}+1\), and \(m=m_j\). The final right endpoint is \(2^{H+S}B-m\) with \(m>2^S\). Let \(D\) consist of the magnitudes whose ordinary signed path from \(-m\) reaches \(-1\); let \(\tau(m)\) be its first arrival and \(k(m)\) its number of even departures. On signed magnitudes an even step divides by two, and an odd step before arrival does not decrease the magnitude. Therefore \(m\le2^{k(m)}\) and here \(k(m)>S\).

If \(m\in D\) and
\[
                               H+S\ge\tau(m),                           \tag{2}
\]
the positive lift and \(-m\) take the same first \(H+S\) parities, padding the signed path at the odd fixed point \(-1\) if needed. At that clock the genuine positive endpoint is \(3^{H+S-k(m)}B-1\). Since \(0\le H+S-k(m)<H\), (1) makes it left, contradicting the final right endpoint. This is a cross-date obstruction, with no asserted sign identification beyond its paid binary clock. In particular \(K_1=6\) gives \(m=65,\tau=25,k=13\), and excludes every preceding even \(H\ge20\). The replay includes explicit exclusions for repeated lengths \(2,4,6,8,10,12\). For example three following twos give \(m=85,\tau=19,k=11\), excluding \(H\ge14\); two following fours give \(m=273,\tau=35,k=18\), excluding \(H\ge28\).

## A simultaneous obstruction from several signed cycles

Set \(N=2^H B\). A color required by the proposed continuation is a mark at a genuine integer \(2^sN-m\), with recorded dyadic scale \(s\), signed anchor \(-m\), and left or right label. At the start the lower and upper marks have \((s,m)=(0,2),(0,1)\). If the upper magnitude at a given scale is \(m\), the midpoint in the next dyadic scale has magnitude \(2m+1\). For a gap \(K\), the first \(K-1\) midpoint labels are left (the chosen child is right), and the last midpoint label is right (the chosen child is left). The upper magnitude is respectively updated to \(2m\) or \(2m+1\). Additionally each mark with \(s=-d,m=1\), \(1\le d\le H\), has left color by (1).

For a signed trajectory meeting a distinguished phase \(-z\) of a cycle, let \(t\) be the time to that phase and \(u\) its number of odd departures. Let \(\ell,q\) be the raw period and odd count of the lap. Define
\[
                          \kappa=q(s-t)+\ell u.                         \tag{3}
\]
Changing the chosen visit by a complete lap keeps \(\kappa\). The three signed cycles at magnitudes \(1,5,17\) have \((\ell,q)=(1,1),(3,2),(11,7)\); the pairs are coprime. If two marks at the same distinguished phase have equal \(\kappa\), their adjusted arrival dates \(t_i-s_i\) are congruent modulo \(\ell\). At the common adjusted date
\[
                            L=\max_i(t_i-s_i)
\]
the actual signed paths, run for \(L+s_i\) steps respectively, therefore reach that very phase with identical odd count \(w\). If \(H\ge L\) and both marks exist, both positive sources follow those signed parities through these clocks and arrive at the identical positive integer \(2^{H-L}3^wB-z\). Opposite marks make this impossible. For the extra left marks \(s=-d\), the clock condition also assures \(H\ge d\) whenever such a mark is used.

This reasoning can be replayed without knowing or searching any other negative cycles. Even the signature calculation can be omitted in a final checker: it suffices to run the two specified signed trajectories for their stated finite clocks, check equal endpoints and counts, and check the opposite prescribed colors. When the cycle is \(-1\), the signature is \(s-k(m)\). A negative value meets the corresponding earlier left mark and recovers (2).

## Complete finite cover

Extend each live word by 2 and by 4. Record each required midpoint as above. Stop an extension at its first cited collision with an opposite prior mark. The complete retained tree of depth 12 has 26 rejection leaves covering 4095 strings and the single displayed word. The complete tree of depth 129 has 252 rejection leaves and no surviving word. The largest sufficient even \(H\) over its leaves is 1262. The checker constructs the words and phases from scratch, verifies the paid signed clocks directly, and checks the sum of the cardinalities of the excluded prefix cylinders.

The separate Lean replay uses only the lengths and binary codes of 252 initial segments, the two marked scales, and one common adjusted date per segment. It independently reconstructs every signed magnitude and midpoint label, checks the finite signed trajectories and odd counts, and verifies that the sorted binary intervals exactly tile \([0,2^{129})\). Lean 4.36.0 compiled this finite check with its native decision procedure; the printed dependency includes the native-evaluation axiom. The elementary lift from each such verified pair to its positive consequence is the written argument above. [Python constructor and checker](check_signed_corner_forcing.py) · [Every leaf and its positive clock threshold](../../../reports/astra-unbounded-20261130/explorer_c/signed-corner-forcing.json) · [Lean finite certificate](CornerCover.lean) · [Compiler axiom receipt](../../../reports/astra-unbounded-20261130/explorer_c/signed-corner-lean.txt).

## What survives arbitrarily long signed observation

There is an exact obstruction to excluding *all* continuations using signed comparisons alone. Give each formal signed positive-multiplier source \((a,-m)\), with \(a=2^v3^w\), \(m\ge1\), its actual signed forward edge \((a,-m)\mapsto(\lambda_e a,T(-m))\) where its binary branch chooses \(\lambda_e\in\{1/2,3/2\}\). Doubling both coordinates preserves the forward component. On \(m\in D\), the quantity \(k(m)-v-w\) is constant across an edge: an even departure reduces both \(k\) and \(v+w\) by one, and an odd departure preserves both. This includes the odd fixed-point departure at \(m=1\). Mark this region right at value zero, left at positive values, and choose either color at each other value. Outside \(D\), choose any color constant on each full formal signed component.

The old marks \((2^{-d},-1)\) are then left for every \(d\ge1\); \((1,-1)\) is right and \((1,-2)\) is left. Bisection of this unlike formal edge always continues because its endpoints keep their colors under doubling. No two opposite marks along the resulting infinite address can share a signed affine future. If everything outside \(D\) and every negative value is colored left, all midpoint magnitudes exceed \(2^s\) at their own scale \(s\), hence in \(D\) they have \(k(m)>s\) and otherwise they also are left. This produces a terminal corner followed by right children forever.

A different choice exhibits an actual signed basin interface after a finite start. Give all of the complement of \(D\) right color. The first midpoint magnitude 3 is in \(D\) and left; the second, 5, is outside \(D\) and right. The resulting corner has lower and upper magnitudes 6 and 5. On all its proper descendants the magnitudes exceed \(2^s\), so the restriction of the formal coloring there is exactly left on \(D\), right off \(D\). Thus arbitrary completion of positive-color proofs by a finite signed-fusion cover would have to overcome a genuine negative basin interface. This construction imposes no bounded-gap condition on that continuation and it supplies no positive counterexample.

The finite cover forces a structural alternative along an ordinary boundary. It does not assert that an initial return of size 1262 occurs, exclude a terminal corner, or confine subsequent lengths to a bounded alphabet. A closing argument would have to force a prohibited return pattern on a positive unlike edge or control one of the surviving physical alternatives.
