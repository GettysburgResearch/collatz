# Entropy of projected winding tags with two independent lags

**Proposed written proof.** Let \(2^{a_i}x_{i+1}=3x_i+1\) be a primitive
positive odd cycle, with period \(p\), minimum \(s\) and \(x_i<4s\)
throughout. As in [PolynomialPackets](PolynomialPackets.md), write
\(c_i=2\) for \(x_i<2s\) and \(c_i=1\) otherwise. Use \(r_i\) for the
rank of \(c_i x_i\) among these labels, starting at zero. Denote the
label and tag indexed by rank by \(Y_{r_i}=c_i x_i\) and \(C_{r_i}=c_i\).
Use the unwrapped extensions
\[
                 Y_{r+p}=2Y_r,\qquad C_{r+p}=2C_r ,
\]
and let \(E\) be unit shift in rank, \(\Delta_h=E^h-1\).
All entropies are in bits, and \(\gamma=\log_2 3\).

Fix any nonzero integer polynomials \(P,Q\). Take **any** two rank
lags \(0\le H,K<p\), which may vary with the cycle. An individual
factor \(P(E^H)\) is called zero if
\[
            X^q-2^a \mid P(X),\qquad H/p=a/q
                         \quad\text{in lowest terms}.               \tag{1}
\]
This includes \(H=0\) with \(a=0,q=1\). Such a factor vanishes on
every unwrapped sequence. Use the same convention for \(Q(E^K)\).

**Theorem.** On every sequence with \(s\to\infty\) on which neither
factor is zero, let \(I\) be uniform modulo \(p\) and
\[
             V_i=\big(P(E^H)Q(E^K)C\big)_{r_i}.
\]
There is \(\eta(P,Q)>0\), independent of the two lags, such that
for every fixed \(u\ge1\)
\[
             \liminf \frac1u H(V_I,\ldots,V_{I+u-1})
                         \ \ge\ \eta(P,Q).                          \tag{2}
\]
In particular every stationary subsequential limit has positive
entropy rate. The assertion also holds for just one polynomial by
taking \(Q=1\). For the special case \(P=Q=X-1\), the proof gives
\(\eta=1/24800\) directly.

For \(H,K=o(p)\) the restriction (1) only matters at zero lags for
large \(p\). Unwrapping may then be omitted in (2), and the theorem
holds also for the native valuations. More precisely, let \(l,m\)
be the time lags giving displacements \(H,K\) modulo \(p\). With
\(S\) denoting unit shift in time, both
\[
          \big(P(S^l)Q(S^m)c\big)_i,\qquad
          \big(P(S^l)Q(S^m)a\big)_i
\]
obey (2). Thus any fixed nonzero spatial recurrence applied to
the native valuations at a nonzero rank displacement \(o(p)\)
leaves positive temporal entropy. Two such recurrences may be
applied in succession, with unrelated displacements.

Besides the finite argument below we use the winding and convexity
facts in [ORDER](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/ORDER.md),
the curvature identification in [PolynomialPackets §3](PolynomialPackets.md)
and the external exponent bound of
[G. Chudnovsky, Theorem 11.1](https://arxiv.org/pdf/2610.28079).
This last input has not been replayed locally. We use it ineffectively.

## 1. Reducing a polynomial to a single difference

Here no Collatz dynamics is needed. Let \(D_{r+p}=2D_r\) with
integer fundamental values of absolute value at most \(B_0\ge1\).
Let \(P\) be fixed with \(P(0)\ne0\), and suppose (1) fails.
From a bounded number of observations
\[
        \big(P(E^H)D\big)_{r+jH},\qquad 0\le j<L,                  \tag{3}
\]
at any fundamental \(r\), one can recover **one of the following
two quantities**, with the choice common to all \(r\).

* The value \(D_r\).
* A value \(D_{r+k}-D_r\) for some fixed \(0<|k|<p\).

Here \(L\) depends only on \(P,B_0\), and the recovery rule may use
\(p,H\). A constant P just recovers \(D_r\), so assume its degree
\(d\) is positive.

To see this, compare two starting ranks giving the same list (3).
Write \(F_j=D_{r+jH}-D_{r'+jH}\), \(\beta=H/p\). On the indices
\(0\le j<L+d\) these are integers and
\[
  F_j/2^{\lfloor j\beta\rfloor}\in[-B,B]\cap\mathbb Z,\qquad
           B=2^{\lceil\log_2(4B_0)\rceil},\qquad
           (P(E_j)F)_j=0\quad(0\le j<L),
\]
where \(E_j\) shifts the list index. Each denominator works for both
ranks because \(0\le r,r'<p\). A block of \(d\) consecutive zeros
forces the whole list to be zero, by the two nonzero end coefficients
of P.

Set \(R=(2^{d+1}B+1)^d\), \(M=R!\), and \(L=\ell M\) where \(\ell\)
is an integer exceeding \(4(1+\log_2 B)\).
Look at the \(R+1\) consecutive blocks of length \(d\) starting at
\(0\le j\le R\), each divided throughout by \(2^{\lfloor j\beta\rfloor}\).
There are at most R possible blocks, since their entries are integers
in \([-2^dB,2^dB]\). A repeat at \(i,i+m\), \(1\le m\le R\),
gives \(F_{j+m}=2^b F_j\) for \(i\le j<i+d\), with
\(b=\lfloor(i+m)\beta\rfloor-\lfloor i\beta\rfloor\). Apply the
same reversible recurrence to \(F_{j+m}-2^b F_j\). This proves
\[
             F_{j+m}=2^b F_j \qquad(0\le j<L+d-m).               \tag{4}
\]
In particular \(F_{j+M}=2^A F_j\) on its range, for \(A=Mb/m\).

If the list is nonzero choose \(0\le j<d\) with \(F_j\ne0\).
The two nonzero entries at \(j,j+L\) have ratio \(2^{\ell A}\).
The integer and size bounds above give
\[
                |\ell A-L\beta|\le 1+\log_2 B.
\]
Thus \(A\) is the unique integer nearest \(M\beta\), independent of
the colliding pair. If no integer is within \(1/4\) of \(M\beta\)
then every collision gives a zero list. Otherwise fix that integer A.
For \(k=MH-Ap\ne0\), all colliding pairs satisfy
\[
         2^A(D_{r+k}-D_{r'+k})=F_M=2^A F_0
                                  =2^A(D_r-D_{r'}).
\]
This proves recovery of the second quantity, with \(|k|<p/4\).

For \(k=0\), write \(H/p=a/q\) in lowest terms, so \(q\mid M\).
Then \(F_{j+q}=2^a F_j\) everywhere, and the P recurrence holds
everywhere since it holds for at least q consecutive indices.
The binomial \(X^q-2^a\) is irreducible over the rationals. Indeed
every monic rational factor of positive degree \(d'\) has constant
term of modulus \(2^{ad'/q}\), rational only for \(q\mid d'\). Here
we include \(q=1\). Since (1) fails, Bézout's identity gives
\(F=0\). This recovers the first quantity and completes the proof.

## 2. The cost of moving an observation in rank

For any unwrapped F, use the notation
\[
        h_n(F)=H\big((F_{r_{I+t}})_{0\le t<n}\big).
\]
By ORDER, for \(e=\sum a_i-p\) we have
\(r_{i+1}=(r_i+e)\bmod p\) and \(\gcd(e,p)=1\).
Thus a shift by any integer k in rank is a time translation modulo
p, with an extra multiplier \(2^{\lfloor (r_{I+t}+k)/p\rfloor}\)
for the unwrapping. The multiplier word has at most \(2n+1\)
possibilities, by cutting the starting phase at the thresholds
for the wrapped ranks and the extra wraps. Consequently
\[
          |h_n(E^k F)-h_n(F)|\le \log_2(2n+1).                   \tag{5}
\]
The reverse inequality uses shift \(-k\) on \(E^k F\).

First remove monomial factors from P and Q using (5). A shift
does not affect (1). Apply §1 with \(D=Q(E^K)C\). It has bounded
integer fundamental values since \(K<p\). Subadditivity, (3)
and (5) bound the entropy of the recovered word by
\[
             L h_n(P(E^H)Q(E^K)C)+O_{P,Q}(\log(n+1)).
\]
If k is negative we may replace \(\Delta_k\) by
\(-E^k\Delta_{-k}\) and use (5) again. Hence the recovered F can
be taken to be \(Q(E^K)C\) or \(Q(E^K)\Delta_h C\) for \(0<h<p\).
Apply §1 again, now to Q with input C or \(\Delta_h C\). The input
has uniformly bounded integer fundamental values. For some
\(L_*=L_*(P,Q)\) we have obtained
\[
        h_n(F_*) \le L_* h_n(P(E^H)Q(E^K)C)
                             +O_{P,Q}(\log(n+1)),                 \tag{6}
\]
where \(F_*\) is C, \(\Delta_h C\), or
\(\Delta_h\Delta_k C\) with \(1\le h,k<p\).
For constant factors one observation suffices.

## 3. The mixed difference forces large states

Use \(s\le p^{3+o(1)}\) and
\(\|t\gamma\|\gg_\epsilon t^{-2-\epsilon}\) for integers \(t>0\),
both as in PolynomialPackets §4. In each case of (6) let Z be
the same projection of Y as \(F_*\) is of C. Write
\(b_i=1+\lfloor(r_i+e)/p\rfloor\). The identity
\(2Y_{r+e}=3Y_r+C_r\) holds on the full unwrapped sequence.
In particular
\[
       2^{b_i} Z_{r_{i+1}}=3Z_{r_i}+(F_*)_{r_i}                 \tag{7}
\]
in all cases, with \(|Z_r|\le 64s\), \(|(F_*)_r|\le32\)
on fundamental ranks. For \(n=\lceil2\log_2 p\rceil\),
a word of \(F_*\) and its winding word determine \(Z_{r_I}\).
Indeed (7) gives divisibility of the difference between candidates
by \(2^{\sum b_{I+t}}\ge 3^n/2>128s\) for all large p.
There are at most \(n+1\) winding words, so
\[
                 H(Z_{r_I})\le h_n(F_*)+\log_2(n+1).              \tag{8}
\]
For C and \(\Delta_h C\), the corresponding Z is strictly increasing
on the fundamental ranks, using strict convexity in the latter
case. Hence the left side is \(\log_2 p\).

Now suppose \(Z=\Delta_h\Delta_k Y\). With
\(L_r=\Delta_1^2Y_r\), positivity of the unwrapped curvatures gives
\[
               Z_r=\sum_{0\le a<h,\ 0\le b<k} L_{r+a+b}
                        \ \ge\ L_r.                              \tag{9}
\]
By PolynomialPackets §3 each vector \((L_r,\ldots,L_{r+61})\)
occurs at most \(O(\log s)\) times on fundamental ranks. Since
the curvatures there are positive integers, at most
\(O(p^{62/63}\log s)=o(p)\) starts have all those entries
below \(p^{1/63}\).

Whenever \(Z_{r_i}\ge p^{1/63}\), its value cannot repeat within
the next \(\lfloor p^{1/200}\rfloor\) dates. To prove this, for
\(1\le t\le p^{1/200}\) put \(B_t=\sum_{0\le j<t}b_{i+j}\).
Every subinterval of the winding word of length \(t'\le t\)
has sum \(\gamma t'+O(1+t'/s)\), by the rank rotation and the
cycle product formula. Therefore (7) gives
\[
                   Z_{r_{i+t}}=3^t2^{-B_t}Z_{r_i}+O(t).
\]
The distance of the multiplier to one is
\(\gg\|t\gamma\|\gg t^{-2-1/10}\). A repeat would force
\[
               p^{1/63}\ll t^{3+1/10}
                           \le p^{31/2000},
\]
impossible as \(31\cdot63<2000\).

Consider the vector \(W_I=(Z_{(r_I+j)\bmod p})_{0\le j<62}\).
By (9), except at \(o(p)\) starts including the last 61 ranks, it
has at least one large coordinate as above. Every vector with
such a coordinate occurs at most \(O(p^{1-1/200})\) times,
since that coordinate alone has this multiplicity by the
no-repeat bound and uniformity of the shifted rank. Thus
\[
   62H(Z_{r_I})\ \ge\ H(W_I)\
                         \ge (1/200-o(1))\log_2 p .                \tag{10}
\]
Together (8) and (10) prove
\(h_n(F_*)/n\ge 1/24800-o(1)\) for all three choices, uniformly in
the lags.

## 4. Passing to fixed windows

Use (6) and tile the n-word by u-words. Uniformity of I gives the
same law on each tile, and the discarded sites have bounded alphabet.
This proves (2) with \(\eta=1/(24800L_*)\). When the projection
already is \(\Delta_H\Delta_K\), one may use §3 directly with
\(L_*=1\).

When \(H,K=o(p)\), every fixed window sees exactly the corresponding
unwrapped projection with probability tending to one. Indeed all
of its finitely many displacements in rank are \(o(p)\). The
alphabet stays bounded, so the limiting entropy bound holds for
the projection using time shifts and ordinary cyclic tags.
To pass to native valuations use \(a_i=b_i+c_{i+1}-c_i\).
The projected b-word costs \(O_{P,Q}(\log(n+1))\) bits by the
winding count for its finitely many translates. Together with the
projected a-word and one projected initial tag it recovers the
projected c-word. Apply (2) first to a fixed long c-word, then
tile the associated a-word by fixed u-words and send the long
length to infinity. This gives the same \(\eta\).

## Scope

The two lags are arbitrary but are fixed before drawing I. The
argument does not exclude collisions at exceptional starting
ranks chosen as a function of several unrelated lags. It does
not give an upper bound for the full period beyond the earlier
results or exclude all fourfold cycles.

## Finite replay

[ProjectedTags.lean](ProjectedTags.lean) proves
`ProjectedTags.slope_period` and `ProjectedTags.unique_slope`.
Given the scaled integer list with \(B=2^w\), a reversible linear
recurrence and a common multiple M as in §1, they prove that the
list vanishes or has exact dyadic period M with the unique exponent
satisfying \(|MH-Ap|<p/4\). The proofs include the box pigeonhole,
propagation in both directions and the slope comparison.
Lean reports only `propext`, `Classical.choice` and `Quot.sound`
among axioms. The Bézout step and the cycle and entropy applications
are written arguments.

[test_projected_tags.py](test_projected_tags.py) checks 191,916
small exact-slope inputs, including 20,756 with zero projection,
and 480 constructed recurrences at perturbed slopes. In the latter
tests the common multiple is taken over the actual short periods
used to generate the examples. The general box bound in §1 is much
larger. Run the tests with Python 3.9 or later.
