# Testing a sparse interval from its last odd departures

**PROPOSED written theorem with a Lean calculation for the word 11.**
This note replaces the growing width of the adjacent-ones result in
[Pointwise63Absolute.md](Pointwise63Absolute.md) by **56 bit positions**.
For every integer \(A\ge0\), every escape sees two consecutive binary
ones in positions \([A,A+55]\) on a positive lower proportion of odd
states, with the explicit finite bound in Section 3. The count uses
all shortcut clocks as its denominator. This still leaves open a
visit to the specific pair at positions 1 and 2, which on odd inputs
is the class 7 modulo 8.

The general result in Section 2 deals with **any fixed word**. At a
change of the high multiple, it bounds the loss of relative precision
by testing the word on an actual odd input from the intervening gap.
In particular the estimate is independent of the number of intervening
odd steps. It does not require an upper bound on the length of that
gap. The remaining obstruction for other words is repeated traversal
of signed negative cycles, discussed in Section 4.

## 1. Notation and sparse affine sums

Use \(T(x)=x/2\) on even inputs, \((3x+1)/2\) on odd inputs,
and put \(\gamma=\log_2 3\). An interval of \(s\) departures has
\(q\) odd departures and affine equation
\[
 2^s y=3^q x+C,\qquad
 C=\sum_{k\text{ odd date}}2^k3^{\#\{\text{odd dates after }k\}},
                                                               \tag{1}
\]
where the dates start at offset zero. Its homogeneous log increment
is \(S=\gamma q-s\).
Suppose that on each contiguous subinterval with length \(v\) and
odd count \(n\),
\[
                         3^n\le P\,2^{v/2}                     \tag{2}
\]
for a fixed \(P\ge1\). Every such subinterval then has affine carry
at most \(J2^v\), where \(J=3P\) suffices. Indeed divide (1) by
\(2^s\), bound the number of later odd dates by (2) on each suffix,
and sum \(P\sum_{h\ge1}2^{-h/2}<3P\).

For the word \(W\) let \(I\) be its open binary interval in the
unit circle, excluding both endpoints. If \(\{z/2^k\}\in I\)
for an integer \(z>0\), the bits from \(k-1\) down to \(k-|W|\)
give the word. We require these bit positions to lie wholly in a
fixed band \([A,B]\). A hit always means this event at an **odd**
departure.

## 2. Loss at a change for an arbitrary word

Fix \(W\), a positive odd multiplier \(D\), and a constant \(P\)
in (2). There is a constant \(E=E(W,D,P)\) with the following
property. Let integers \(A\le a<b\le B+1\) satisfy
\(d=b-a\ge E\). Suppose an interval as in Section 1 has no hits,
and write
\[
 D x=2^b U+r,\qquad D y=2^b V+r',\qquad
 U,V>0,\qquad 0<|r|,|r'|\le2^a .
\]
A **change** means \(2^s V\ne3^q U\). At every change,
\[
        \log_2|r'| > b+S-E,\qquad
        \log_2|r'|-\log_2|r| > S+d-E.                         \tag{3}
\]
The remainders may have either sign. At a gap without a change,
\(2^s\mid U\) since 3 is odd, so the signed map \(S_D\)
of [Pointwise63Window.md](Pointwise63Window.md) transports \(r\)
exactly to \(r'\) in \(s\) steps, with the physical parities.
This follows also from the binary lift in
[Pointwise63Window.lean](Pointwise63Window.lean).

### A fixed denominator test

Write \(D=3^h D_0\) with \(3\nmid D_0\). Choose a positive even
\(L\) with \(2^L\equiv1\pmod{D_0}\), and put
\(g=v_3(2^L-1)\ge1\). Choose a fixed integer \(m\ge1\) with
\(m+h>g\) and \(3^{g-m-h}<|I|/4\). For **every** integer \(v\)
prime to three, some
\[
   0\le i\le F=L3^{m+h-g}
\]
sends \(v/(D3^m)\) by doubling \(i\) times into \(I\), at
distance greater than \(|I|/4\) from its complement.

Indeed, powers of \(2^L\) modulo \(3^{m+h}\) cover the subgroup
equal to one modulo \(3^g\). The order is exactly \(3^{m+h-g}\)
because cubing \(1+3^j u\) with \(j\ge1,\ 3\nmid u\) raises
the valuation of the difference from one by exactly one, by expansion.
The order divides the subgroup size and the preceding power of three
does not suffice. Multiplication by these powers keeps the residue of
\(v\) modulo \(D_0\) fixed, and realizes every residue equal to
\(v\) modulo \(3^g\) on the ternary side. By the Chinese remainder
theorem the resulting fractions include a translated grid of mesh
\(3^{g-m-h}\), proving the assertion. No coprimality with \(D_0\)
is needed.

### Proof of (3)

Choose \(E\ge F+|W|\) so large that
\[
 (2+DJ)2^{-E}<3^{-m},\qquad
       2^F P (1+DJ)2^{-E}< |I|/4.
\]
Suppose \(\log_2 |r'|\le b+S-E\). Then
\(2^s |r'|\le 3^q 2^{b-E}\) and the same bound holds for \(2^s\).
From (1),
\[
   K=2^sV-3^q U=\frac{3^q r+D C-2^s r'}{2^b},
   \qquad |K|\le (2+DJ)3^q2^{-E}<3^{q-m}.
\]
If \(K\ne0\), this forces \(q>m\) and
\(v_3(V)=v_3(K)<q-m\). The equality follows on reducing
\(2^sV=3^qU+K\) at the first nonvanishing ternary digit.

Set \(\ell=v_3(V)+m\). Select the \(\ell\)-th odd departure
**counted back from the end of this gap**, so that the suffix
beginning there has exactly \(\ell\) odd departures. Denote the
physical input there by \(z\), the suffix length by \(t\), and
the suffix carry by \(C'\). These are existing data from (1).
There is no choice of inverse branch. The identity
\(2^t y=3^\ell z+C'\) gives
\[
 \left|\frac{z}{2^b}-\frac{2^t V}{D3^\ell}\right|
 \le\frac{(1+DJ)2^t |r'|}{D2^b3^\ell}
 \le P(1+DJ)2^{-E}.
\]
The last inequality uses the assumption on \(r'\) and (2) on
the prefix, in the form \(3^{q-\ell}2^{t-s}\le P\).
The rational term is \(v/(D3^m)\) for
\(v=2^t V/3^{v_3(V)}\) prime to three. Apply the preceding fixed
test. The error after \(i\le F\) doublings is still less than
\(|I|/4\) on the circle. Thus \(\{z/2^{b-i}\}\in I\).
The tested positions run from \(b-i-1\) down to \(b-i-|W|\),
which are inside \([A,B]\) since \(d\ge F+|W|\).
This is a forbidden hit on an odd departure. We have proved that
\(K=0\), giving (3) by contraposition.

## 3. Adjacent ones in 56 positions

Take \(W=11\), and set
\[
 R=16,\quad a=A+19,\quad b=a+20,\quad B=b+16=A+55,
 \qquad \delta=\log_2(1+2^{-a-2}).
\]
Suppose \(x_t=T^t x_0\ge 2^b\) for \(0\le t\le p\).
Let \(K\) now count hits on the first \(p\) departures.
Then
\[
                 \frac{\delta p}{4}\le
                 2\log_2 x_0+5+(a+18)K.                         \tag{4}
\]
In particular, for every fixed \(A\), the lower proportion on
any escaping trajectory or on a cycle entirely above the cutoff is
at least \(\delta/(4(a+18))\).

Use the regular odd dates of Section 3 of
[Pointwise63Absolute.md](Pointwise63Absolute.md), with this new
choice of parameters. That is, the immediate preceding and following
odd departures exist and are each within 16 clocks, and all three
avoid the pair. The same five-bit calculation still gives
\(1\le x\bmod 2^b<2^a\) at every such date, by
`Pointwise63Adjacent.low_part` in
[the arithmetic file](Pointwise63Adjacent.lean). It needs only
\(a\ge A+R+3\) and \(b+R\le B\).

Consider a gap with no hits between consecutive regular dates.
On any subinterval with \(v\) clocks, all but at most the first
and last odd departures are incident to a coast longer than 16,
since an odd departure flanked by short coasts would be regular.
Hence \(n\le2+2v/16\) and \(3^n\le9\cdot 2^{v/4}\).
Here we may take \(P=9,J=18\) because
\(\sum_{h\ge1}2^{-3h/4}<2\).

Put \(r=x\bmod2^b,\ r'=y\bmod2^b\). In this case (3) with
\(D=1,E=19\) gives the alternative
\[
 2^s r'=3^q r+C \qquad\text{or}\qquad
                       2^s r'>2^{a+1}3^q.                       \tag{5}
\]
Indeed use \(m=2\), since multiplication by 2 modulo 9 cycles through
all six units. In at most five doublings the numerator becomes 8
modulo 9, and \(8/9\) has distance \(1/9\) from the complement of
\((3/4,1)\). Both required error inequalities hold even with the
smaller tolerance \(1/16\). The exact integer version of (5) is
`Pointwise63Sparse.gate` in [Pointwise63Sparse.lean](Pointwise63Sparse.lean).
Its suffix hypothesis supplies (1), the carry and prefix bounds
and the tested nonoccurrences, separately for each permissible suffix
odd count. The theorem itself locates the obstructing suffix count
and the pair of bit positions.

Since the first departure is odd, \(C\ge3^{q-1}\).
Either side of (5) gives
\[
 \frac{2^s r'}{3^q r}\ge 1+\frac{2^{-a}}3.
\]
Moreover \(3^qx/(2^s y)=1-C/(2^s y)\ge1-18\cdot2^{-b}\).
Their product is at least \(1+2^{-a-2}\), since \(b=a+20\).
Thus \(F(x)=\log_2((x\bmod2^b)/x)\) gains at least \(\delta\)
across every hit-free gap. The counting after (8) in Section 3
of the absolute-position note applies verbatim. It only uses the
bound on the number of odd departures per gap, \(R\ge16\),
\(0<\delta<1\), and the established gain. This proves (4).

## 4. Implication for arbitrary words

The signed correction from a simple orbit segment is uniformly
bounded for fixed \(D\), by [the signed occupation estimate](../arithmetic/OCCUPATION.md).
Consequently (3) rules out arbitrarily many changes without sufficient
repetition of a negative signed cycle. There is no such sign issue
for Section 3 because the ordinary low part is strictly positive.
The following [companion note](Pointwise63Limits.md) explains the
remaining restriction for arbitrary words.

## Verification boundary

[Pointwise63Sparse.lean](Pointwise63Sparse.lean) verifies the
integer gate (5), including the finite denominator-nine calculation
and the recovery of the physical pair from the inequalities. It
uses only Std and was checked with Lean 4.36.0 and warnings as
errors. Its three printed declarations use only standard Lean
axioms. The prefix and carry estimates, the general denominator
test, (3), the ratio and counting arguments and the asymptotic
implications are written proofs.
