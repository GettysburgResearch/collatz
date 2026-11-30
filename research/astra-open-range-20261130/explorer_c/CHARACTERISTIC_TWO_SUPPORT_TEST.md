# Characteristic-two cycle supports and their dyadic trace

**Verified as a written elementary equivalence.** Let \(T(n)=n/2\) for even positive \(n\), and \(T(n)=(3n+1)/2\) for odd \(n\). In \(\mathbb F_2[w]\), write \(S(w)=\sum_{j\ge0}s_jw^j\) and \(R(w)=\sum_{u\ge1}r_uw^u\). Read each coefficient as zero or one. The corresponding finite set selects odd states \(2j+1\) and even states \(2u\). It is a union of complete ordinary positive cycles if and only if
\[
 R^2+R=wS^2+w^2S(w^3).                                             \tag{1}
\]
Indeed the input sum of \(w^n\) is \(R(w^2)+wS(w^2)\), and the output sum is \(R(w)+w^2S(w^3)\). At every selected state the number of selected predecessors is odd, hence at least one. The total number of selected outgoing edges equals the number of selected vertices. Every selected vertex consequently has exactly one selected predecessor and all selected edges end in the set. This also proves the converse. The support may be a union of cycles. The trivial positive cycle has \(R=w,S=1\).

For each odd \(v\ge1\) define \(L_v(P)=\sum_{k\ge0}[w^{2^kv}]P\). A polynomial \(P\) with zero constant is \(R^2+R\) for some finite \(R\) of zero constant if and only if \(L_v(P)=0\) for every such \(v\). Necessity follows by telescoping. Conversely the coefficient of \(R\) at \(2^kv\) is the partial sum of the first \(k+1\) coefficients of \(P\) on that ray. These coefficients vanish past the last nonzero index when the full ray sum is zero. Applied to the right side of (1), this checks exactly whether the odd part of \(3j+2\) over selected \(j\)'s has the same coefficient counts modulo two as the selected odd sources \(2j+1\). Since every source has a unique odd successor, the counting argument above recovers a permutation. Thus eliminating \(R\) by the Artin–Schreier operator recovers ordinary odd-map balance in full.

There is an exact degree restriction. Every cycle state is prime to three, because iterating backwards around a cycle would otherwise require a multiple of \(3\) at every earlier raw step with no odd departures. Hence
\[
 S(w)=A(w^3)+w^2B(w^3),\qquad R(w)=wC(w^3)+w^2D(w^3).
\]
Separating the two nonzero ternary classes in (1) gives
\[
 C=A^2+wD^2,\qquad D+C^2=wB^2+S.
\]
If \(d=\deg S>0\), the maximum odd state \(2d+1\) is congruent to 1 modulo 4. Indeed \(\deg(w^2S(w^3))=3d+2>2d+1\) must be even. Also every odd cycle state \(x\equiv1\pmod3\) satisfies \(x\le(3(2d+1)+1)/4\). Its preceding odd state \(y\) has \(3y+1=2^a x\) with even \(a\ge2\). These archimedean restrictions permit arbitrarily large candidate peaks.

**Limit of this approach.** Equation (1) retains full support and positivity. Replacing it by finitely many Frobenius traces or differentiating to finitely many degrees loses its integer pointwise balance. The earlier cyclotomic-moments branch constructs exact ordinary positive nonpermutation countermodels to every fixed schedule of roots of unity and derivatives for the integer flow polynomial. Divisibility by fixed finite-field cyclotomic factors likewise cannot certify equality for unbounded degrees. I found no rigidity statement for polynomial solutions of (1) that rules out a positive component disjoint from the known two-cycle. [Earlier finite-moment countermodels](https://github.com/GettysburgResearch/collatz/blob/research/cycle-cyclotomic-moments/research/unrestricted-cycle-denominator/CYCLOTOMIC_MOMENTS.md)
