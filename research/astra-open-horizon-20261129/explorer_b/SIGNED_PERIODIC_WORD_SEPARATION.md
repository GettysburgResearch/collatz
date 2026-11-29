# Signed periodic words with small denominators form a separated code

Take two distinct binary shortcut words \(w,v\) of equal length \(n\), in
the phase in which they are compared. Their realized periodic points are
\(B_w/(2^n-3^{|w|_1})\) and \(B_v/(2^n-3^{|v|_1})\); write \(q_w,q_v\)
for their positive reduced denominators and \(d=\operatorname{lcm}(q_w,q_v)\).
For \(\alpha=\log_2 3,\ \gamma=1/\alpha,\ H_s=\sum_{j=0}^{s}\alpha^j\),
and raw Hamming distance \(s\), there is an absolute effective constant
\(C\) such that
\[
 \log_2 d \ \ge\ n/H_s-C\log(n+1)-\alpha s.                            \tag{1}
\]
There is no sign, exact-grade, primitivity, or common-cycle condition.
In particular all distinct words of length \(n\) having reduced
denominator polynomial in \(n\) are at mutual raw Hamming distance
at least \(\log_\alpha n-O(\log\log n)\), uniformly for each fixed
polynomial bound. This includes the cyclic rotations when they give
distinct words. The preceding same-cycle positive result
[ALL_SHIFT_SEPARATION.md](ALL_SHIFT_SEPARATION.md), §2, retains the
stronger term \(\alpha s/2\) and explicit numerical constants there.

## Small phases of both signed cycles

The denominator of each realization is odd. The point realizes its
stated bits on the odd-denominator rational shortcut map: rotation
satisfies \(2B_{\rm rot}=3^{w_0}B+w_0(2^n-3^{|w|_1})\), and the
parity of \(B\) is \(w_0\). Thus two distinct words cannot meet
synchronously at any date, since equality would give equal periodic
future bit streams. This also handles words given as repetitions.
The denominator of every phase divides \(d\).

Except for the all-even word at zero, a periodic orbit has strictly
constant sign, since both branches preserve positive numbers. A
negative periodic orbit has every state at most \(-1\): once a
state lies in \((-1,0)\), either branch strictly increases it until it
leaves this interval or forever precludes a return. The only negative
orbit containing \(-1\) is the constant all-odd word.

Every nonzero cycle of length dividing \(n\) has a phase of magnitude
\(m\le C_1(n+1)^{C_2}\), including negative rational ones. For positive
cycles with grade \(k\), multiplication around the cycle gives
\(0<n\log2-k\log3=\sum_{\rm odd}\log(1+1/(3x))\le k/(3m)\).
For negative ones, putting \(M=|x|\ge1\) gives
\(0<k\log3-n\log2=\sum_{\rm odd}-\log(1-1/(3M))\le k/(3m-1)\).
In each case use the classical effective two-logarithm lower bound
\(|k\log3-n\log2|\gg(n+1)^{-C_3}\).
See the primary [Wren, paper 218 v3, §2](https://rstation.ai/problems/collatz/papers/218/v3)
for the positive bound and [freelan_lab, paper 205, §3.4](https://rstation.ai/problems/collatz/papers/205)
for the integer logarithm estimates used here.

In fact the two cycles admit a *simultaneously* small phase
\[
 \max(|x_j|,|y_j|)+1\ \ll\ (n+1)^{C_4}3^s.                           \tag{2}
\]
A product of two polynomial factors is absorbed in \(C_4\).
When one orbit equals zero, use a minimum phase of the other.
For two positive cycles use \(V=1+y,\ Z=1+x\).
At a minimum phase of \(y\), \(V\le KZ\) with \(K\ge1\) polynomial in
\(n\). Carry the cap forward at most one period to a minimum phase of
\(x\). An even bit sends the coordinate to \((Z+1)/2\), an odd bit to
\(3Z/2\). When the bits agree these maps preserve \(V\le KZ\), and
a disagreement enlarges the cap by at most a factor 3.

For a negative \(y\) and positive \(x\), use
\(V=-y-1\ge0,\ Z=x+1\ge1\). The negative forward transitions are
\((V-1)/2\) and \(3V/2\). On actual even departures the first value
is nonnegative. They are bounded above by the corresponding positive
transitions evaluated at \(V\); directly, for \(V\le KZ\), agreeing
bits preserve the cap and differing bits enlarge it by at most 3.
Carry the bound from a magnitude minimum of \(y\) to a minimum of
\(x\) as before. This comparison includes \(y=-1\), when \(V=0\).

For two negative orbits carry the comparison **backwards**, with
\(V=|y|,\ Z=|x|\), both at least 1. The predecessor of an even
departure has magnitude \(2Z\), and the predecessor of an odd
departure has magnitude \((2Z+1)/3\). For \(K\ge1,\ V\le KZ\),
matching inverse branches preserve the cap since \(2V+1\le K(2Z+1)\).
Mismatching branches enlarge it by at most 3, since
\(2V\le 3K(2Z+1)/3\) and \((2V+1)/3\le 2KZ\) for \(Z\ge1\).
A backwards trip of at most one period meets at most \(s\)
disagreements. This proves (2) in all cases.

## Distinct heights through agreeing raw runs

Start at the simultaneous phase above and compare the next \(n\)
bits. At an agreement run of length \(\ell\) and grade \(a\),
\[
 2^\ell d(x_{\rm end}-y_{\rm end})=3^a d(x_{\rm start}-y_{\rm start}).
\]
In particular \(2^\ell\) divides a nonzero integer of absolute value at
most \(2d\max(|x_{\rm start}|,|y_{\rm start}|)\). Write
\(A=2+\log_2(d(1+\max(|x|,|y|)))\) at the start of a run. That run
and the following single differing bit, if present, consume at most
\(A\) dates. Along either sign the height \(1+|x|\) grows forward by
at most \(3/2\) per date; the next run therefore starts with its value
of \(A\) at most \(\alpha A\). With at most \(s+1\) runs this gives
\(n\le H_s A_0\), hence (1). For \(q_w,q_v\le n^K\), first dispose
of \(s>2\log_\alpha n\), and otherwise insert \(s=O(\log n)\) into
(1) to obtain the distance statement.

## Arbitrary changes confined to a circular interval

There is a stronger estimate when changes have small circular span.
If \(w,v\) agree outside an interval of length \(L\), then
\[
 \log_2 d\ \ge\ \gamma n-L-O(\log(n+1)).                               \tag{3}
\]
Indeed the maximum magnitude in *every signed cycle of either grade*
is \(\ll(n+1)^C\min((3/2)^k,2^{n-k})\le(n+1)^C2^{(1-\gamma)n}\).
For positive cycles use \(1+x\): advancing from the minimum, only
odd steps can increase it, by \(3/2\); going backwards, only even
steps can increase it, by at most 2. For negative cycles use
\(|x|\ge1\); odd forward steps increase by at most \(3/2\), and the
inverse odd map \((2|x|+1)/3\le|x|\). The zero cycle is immediate.
The last optimization is attained at \(\alpha k=n\).
Apply divisibility by \(2^{n-L}\) to the common run and this height
bound to its starting phase.

When the two altered intervals have the same grade \(a\) there is a
further unconditional improvement, valid for either sign,
\[
 \log_2 d\ \ge\ n-L-(\alpha-1)a-O(\log(n+1)).                          \tag{4}
\]
Rotate both cycles so the altered length-\(L\) block comes first.
Write these words as \(UW,VW\), put \(k=|UW|_1\) and
\(D=|2^n-3^k|\). The common divisor \(G=\gcd(D,B_{UW},B_{VW})\)
divides \(B_U-B_V\), since the two full numerators differ by
\(3^{|W|_1}(B_U-B_V)\), with \(3\) a unit for \(k>0\).
The block difference is nonzero: fixed-grade binary numerators are
injective (their first bit is read from parity, followed by the
appropriate affine removal with the grade known). Their support
is in \([0,2^{L-a}3^a]\), by moving all one-positions to the right.
Now \(d=D/G\), and \(D\gg 2^n(n+1)^{-C}\) by the two-log bound.
Distinct words of equal grade preclude the \(k=0\) issue. For an
actual return \(q_w=1\), (1), (3) and (4) all bound \(q_v\) itself.

These bounds isolate low-denominator states in the space of periodic
words. Applying them to exclude an ordinary cycle would require an
independent reason for a nearby second low-denominator word.

## Sources and finite verification

The rational periodic realization and word-to-point bijection are
classical [Lagarias, *The set of rational cycles for the 3x+1 problem*,
Theorem 2.1](https://matwbn.icm.edu.pl/ksiazki/aa/aa56/aa5614.pdf).
Two-adic periodic shadows also appear in [de Jesús, *Transcendence of
the 3x+1 conjugacy map on Sturmian words*](https://hexagonmath.org/pdf/2611.00108v1).
Weaver's [paper 173 §1](https://rstation.ai/problems/collatz/papers/173/v1)
records the earlier growth-versus-congruence method of Dubickas and de
Jesús for ordinary factor complexity. Here the nontrivial comparison
is between arbitrary signed periodic words, in a phase with
simultaneously small rational heights even when the two minima are far
apart, and with arbitrary mismatches in the synchronous comparison.

[SignedPeriodicCaps.lean](SignedPeriodicCaps.lean) locally checks the
two new signed one-step cap inequalities in Lean 4.36.0 with Std.
The previously compiled [ShiftHeightCap.lean](ShiftHeightCap.lean)
covers positive-positive forward propagation. The effective
two-logarithm estimate and the full theorems above are written proofs.
