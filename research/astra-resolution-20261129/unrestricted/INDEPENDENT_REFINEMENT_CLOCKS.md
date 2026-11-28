# Two refinement clocks at one ordinary color boundary

Use the shortcut Collatz map \(T\), including its binary-parity extension to
rationals of odd denominator. Let \(f\) be a Boolean function invariant
under every positive ordinary edge. From a positive integer edge with
opposite endpoint colors, each dyadic bisection has exactly one child
with opposite endpoint colors, in the original orientation. Colors of
dyadic rationals are evaluated at their positive integer numerators by
\(f(2n)=f(n)\). Thus lower numerators at *all* chosen depths have one
color, and all upper numerators have the other. This is the persistent
address of [PR221](../../astra-nine-hour-resolution-20261128/wild/DYADIC_BOUNDARY_ADDRESSES.md).

**Theorem (written).** Suppose the address eventually repeats a binary
block \(w\) of length \(L\) and integer value \(0<w<2^L-1\). Put
\(r=w/(2^L-1)\). If the two literal rational orbits of \(-r\) and
\(1-r\) both enter nonzero periodic orbits, this address is impossible.
The periods and odd densities of the two cycles can differ.

## Affine column merger

The affine merger and power-column sampling themselves are prior inputs.
[PR222's rational-root tangent argument](https://github.com/GettysburgResearch/collatz/blob/27f3b98e3f00e910b1e469947fb8087468f7503a/research/astra-global-pursuit-20261128/arithmetic/RATIONAL_ROOT_TANGENTS.md)
explicitly uses a general fixed pair \(x,3^d x+D\), including quantitative
sampling on progressions, and distinguishes zero and nonzero rational
channels. Its direct rational lifting there concerns ternary-power
denominators. We use the qualitative input below at independently chosen
refinements of one oriented boundary for arbitrary odd denominators.

For \(d\ge0\) and \(D\in\mathbb Z\), Haar-almost every \(x\in\mathbb Z_2\)
has a finite date \(t\) at which the arms from \(x,3^dx+D\) meet with
\(q_t(x)=d+q_t(3^dx+D)\), where \(q_t\) counts odd departures. The
witnessing set is open. At \(d=0\) we use the fixed additive-offset
counted-fusion result cited by [Weaver, Paper 13](https://rstation.ai/problems/collatz/papers/13).
For \(d>0\) use the [PR221 tower argument](../../astra-nine-hour-resolution-20261128/wild/TRIPLING_TOWER_MERGERS.md)
with this initial integer offset. While the slope exponent \(j>0\), the
second arm equals \(3^ju+c\) for the first arm \(u\) and an integer \(c\).
Given the observed source parity cylinder, \(u\) remains Haar. When \(c\)
is odd the parities differ, and \(j\) takes a fair unit step. Otherwise
the parities agree and \(j\) stays put. At \(j>0\) an indefinitely
matched future would identify both inputs by binary parity coding, so
\((3^j-1)u=-c\). This has at most one solution. The embedded symmetric
walk therefore reaches zero almost surely. On that stopping cylinder
apply the fixed-offset result to the remaining Haar input. At a meeting
with adjusted counts, both endpoint affine slopes in the original input
agree, so the equality holds on the entire witnessing cylinder.

For a family of positive ordinary inputs \(X_j=a3^{Qj}+b\), where
\(a\ne0,b\) are fixed rationals of odd denominator and \(Q\) is a
positive integer, this merger holds outside an index set of upper
Banach density zero. The powers of \(3^Q\) traverse each of their
finite 2-adic residue orbits periodically and uniformly. Their closed
subgroup in \(\mathbb Z_2^\times\) is open, since
\(v_2(3^{2^\ell}-1)=\ell+2\) for \(\ell\ge1\). Consequently the column
samples Haar proportion on a compact open set after multiplication by
\(a\) and translation by \(b\). The closed Haar-null exceptional set
is covered there by finitely many cylinders of arbitrarily small total
measure. In particular \(X_j,3^dX_j+D\), when positive ordinary, cannot
have opposite fixed invariant colors at every index.

## Aligning unequal rational cycles

At the start of the repetition write \(p\) for the positive lower
numerator and \(A=p+r\). After \(kL\) choices the two numerators are
\(2^{kL}A-r\) and \(2^{kL}A+(1-r)\). For either shadow
\(u\in\{-r,1-r\}\) its corresponding numerator agrees with \(u\)
modulo \(2^{kL}\) in \(\mathbb Z_2\). At exactly this shortcut date the
positive ordinary image therefore is
\[
                         A3^{q_{kL}(u)}+T^{kL}(u).             \tag{1}
\]
For each shadow separately choose depths on a progression starting
after its preperiod, with increment divisible by \(L\) and its
period. The last term of (1) is constant there, and the odd count
increases by a fixed positive integer. Indeed, repeated halving cannot
cycle at a nonzero point. Subsample the two progressions to make their
odd counts increase by the same \(Q\), the least common multiple of
their original increases. Order the arms by their initial counts.
Their positive outputs are now \(X_j=a3^{Qj}+b\) and
\(Y_j=3^dX_j+D\) for integer \(d\ge0\). The constant \(D\) is an
integer by evaluation at \(j=0\). Although the two refinement depths
can be different, their original endpoint colors are opposite at
every index. This contradicts affine column merger.

**Ternary-power comparison and priority.** In fact every reduced
periodic-tail denominator \(3^e\) for \(e\ge2\) is already ruled out
*unconditionally* by PR221's earlier forbidden binary factor 100.
Two generates the units modulo \(3^e\), since it has order two modulo
three and \(v_3(4^{3^k}-1)=k+1\). For \(e=2\), the doubling orbit
contains \(5/9\). For \(e\ge3\) the interval
\([3^e/2,5\cdot3^e/8)\) has length \(3^e/8>3\) and contains a ternary
unit. Thus a rotation of the binary expansion starts 100. The
independent-clock argument is needed at other denominators, as the
denominator 15 test below shows.

## Runs inside general addresses

For each fixed \(w\) satisfying the two nonzero-cycle conditions,
there is a uniform finite bound on the length of every run of copies
starting immediately after a different full \(L\)-bit block. Indeed,
the lower numerator \(p\) at that start satisfies \(p\bmod2^L\ne w\),
hence \(v_2((2^L-1)p+w)<L\). The coefficient \(a\) has this same
valuation. Only finitely many compact cosets can now occur in the
column argument, because the powers of \(3^Q\) generate an open
subgroup and the valuation of \(a\) is bounded. Choose a finite
merger cylinder in each of these cosets. Every starting point of a
given coset reaches the cylinder in a uniformly bounded number of
indices by the finite residue cycle. Take a maximum over cosets and
over the two refinement depths required for (1). An initial run with
an arbitrary preceding numerator still has a finite bound for that
individual numerator.

For \(w=1011\), one has \(r=11/15\). With fixed denominator 15 the
numerator \(-11\) has preperiod 4, period 3 and one odd departure per
lap. Numerator 4 has preperiod 8, period 5 and three odds per lap.
Use depths \(4+36j,8+20j\) for the two arms. The outputs are
\(X_j=(p+11/15)3^{3+12j}+1/5\) and \(9X_j+2\). There is a direct
finite proof that a run of \(1+9(2^{18}-1)\) copies after a different
4-bit block is impossible. Set \(h=v_2(15p+11)<4\). The column has
one class modulo \(2^{4+h}\) with \(v_2(5X_j-1)=h\), and traverses
every lift in it modulo \(2^R\), with period \(2^{R-4-h}\), since
\(v_2(3^{12}-1)=4\). At each \(h=0,1,2,3\) respectively use
\(R=16,13,18,25\). The [finite checker](check_boundary_columns.js)
finds, for every required class, a residue giving adjusted merger by
date \(R\). Thus an index at most \(2^{18}-1\) suffices. Both
refinement depths, measured in copies of the four bits, are within
the stated bound. This particular run exclusion uses only exact
finite integer arithmetic.

In all 510 paired-alphabet blocks of one through eight pairs, the
checker finds 8 all-ones cases outside the nondyadic argument, 8
pure-alternating cases with a zero shadow, and 494 cases where both
rational shadows demonstrably enter nonzero cycles. In 92 of the 494 nonzero cases *no* finite
factor anywhere in the periodic bi-infinite word gives the old
synchronous counted-fusion certificate. At each cyclic phase the
signed 2-adic limit of the lower numerators is precisely the negative
of the rotated fraction. Its last \(t\) digits certify a same-date
counted merger exactly when this rational and its translate by one
merge with equal odd counts by date \(t\). For eventually cyclic arms,
test their respective states and counts at the larger preperiod.
Earlier merger persists, and once both arms are on cycles they cannot
first coincide strictly after this date, by injectivity on the cycle.
For 1011, at all four phases the limiting arms even have distinct eventual
periods 3 and 5. Thus its exclusion genuinely escapes every finite
same-date counted-factor test. The counts include nonprimitive repetitions. The program uses integer equality, parity,
and explicit first repeats. It was run in the V8 JavaScript tool
runtime, with no local Lean compilation.

Dyadic addresses and denominator three can have a zero shadow, whose
odd count does not increase. Irrational addresses need not give either
arithmetic progression. The exclusions above do not yet settle all
escaping positive orbits or all additional positive cycles.
