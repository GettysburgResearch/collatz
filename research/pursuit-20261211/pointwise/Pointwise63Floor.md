# A sharp obstruction to improving the neighbor test using only high states

**PROPOSED written theorem.** Let \(T(2u)=u,\ T(2u+1)=3u+2\).
There is an absolute \(\epsilon>0\) with the following property.
For every sufficiently large \(H=2^h\) there is a binary label f
on all positive integers such that
\[
\begin{split}
        f(2x)&=f(x)\quad\text{for every positive x},\\
        f(x)&=0\quad (x\le\sqrt H),\\
        f(Tx)&=f(x)\quad (x\ge H).
\end{split}                                                         \tag{1}
\]
Yet simultaneously on **every** octave with \(h+1\le m\le H^\epsilon\),
writing \(D=m-h\), we have
\[
\begin{split}
     2^{-m}\sum_{2^m\le x<2^{m+1}} f(x)&=\tfrac12+o(1),\\
     V_m(f):=2^{-m}\#\{2^m\le x<2^{m+1}: f(x)\ne f(x+1)\}
                               &\asymp D^{-1/2}.                    \tag{2}
\end{split}
\]
The error tends uniformly to zero as h grows. The lower bound
already holds counting only even left endpoints. The same construction
works with \(\sqrt H\) replaced by \(H^{1-\delta}\) for any fixed
\(0<\delta<1\), reducing \(\epsilon\) if necessary.

Thus on an octave m an unresolved region of size only polynomial in m
can permit the full \(m^{-1/2}\) order of neighboring disagreements.
Indeed one may take \(H\asymp m^{1/\epsilon}\). This concerns the
scope of the [neighbor criterion](Pointwise63Boundary.md).
The constructed f is allowed to violate invariance between the two
thresholds in (1). We infer no disjoint positive components.

There is also a conclusion about the **unmodified** shortcut paths.
A proportion \(\gg D^{-1/2}\) of the neighboring pairs have *distinct*
first states below H and both make those visits in at most \(200m\)
steps. The pair comparison uses a clipped clock as in
[JUMPS](../arithmetic/JUMPS.md), here at a moving high floor.
We use the [source progression estimate](../symbolic/Symbolic63Transfer.md),
a finite irrationality measure of \(\log_2 3\), and for the upper
bound only the [counted neighbor estimate](../arithmetic/TUBES.md).

## 1. A floor bound and the largest exit atom

Use logarithms to base two, \(\gamma=\log_2 3\) and
\(\mu=1-\gamma/2>0\). Write
\[
  \tau(x)=\inf\{i\ge0:T^i x<H\},\qquad
  Y(x)=T^{\tau(x)}x,\qquad Q(x)=\#\{0\le i<\tau(x):T^i x\text{ odd}\}
\]
on paths making the visit. For \(x\ge H\) one has
\(H/2\le Y(x)<H\). For \(s\ge h\) let \(I_s=[2^s,2^{s+1})\),
allowing real s. Uniformly for \(s\le 2H^\epsilon\), the uniform
distribution on integers in this interval satisfies
\[
\begin{split}
 \Pr_{I_s}(\tau>200s)&\ll s^2 H^{-1/100},\\
 \sup_y\Pr_{I_s}(\tau\le200s,\ Y=y)&\ll s^2/H.                       \tag{3}
\end{split}
\]
We give details following the proof pattern in
[BARRIER](../arithmetic/BARRIER.md). Only a coarse exponent is needed.

For starts in an integer octave j, at most
\(2^{(1-1/100)j}\) fail to go below \(2^{0.99j}\) in j steps,
for j large. On failure the total logarithmic error from the added
one is \(O(j2^{-0.99j})\), so there must be at least \(0.61j\)
odd departures. This count has the fair binomial law on the full
octave by the parity bijection. The fair-sign tail bound gives
the stated estimate. On success go to the first value below that
threshold and repeat the test at its new rank, until passing below
H or encountering failure. The ranks decrease by a factor at most
0.99, so the time used is at most 100 times the original rank.
At the first failing rank j all earlier states were at least \(2^j\).

For a fixed time t, endpoint y, and lower bound B on every state
strictly before that endpoint, the logarithmic equation gives
\[
                \log_2 y=\log_2 x-t+\gamma q+O(t/B)
\]
with q the odd count. For \(t\le200s,\ B\ge H\), the error tends
uniformly to zero since we take \(\epsilon<1/2\).
Thus q is unique for \(x\in I_s\), since \(\gamma>1\). The number
of possible starts is \(O(1+t\,2^s/B)\) by the length of the
resulting interval. This proves the second bound in (3) with B
equal to H after summing over t. For the first, at rank j use
\(B=2^j\), sum over the failing points and the \(O(s)\) possible
times, then sum the geometric bound over ranks \(j\ge h\).
Here \(j\le s+1\) and \(100(s+1)\le200s\).
This proves (3). Conditioning on even or odd starts, or on any
one residue modulo three, only changes the implicit constants.

## 2. Comparing a clipped odd count with an independent walk

The ideal process starts with a uniform real number in \(I_s\).
Each bit e multiplies the state by \(3^e/2\), with independent fair
bits except when the first is prescribed. Stop at the first state
below H, which occurs almost surely by the negative drift. Write
\(\widehat Q\) for its odd count. Fix m in (2) and let \(\phi\)
be any function on nonnegative integers of Lipschitz constant
at most one, with values in \([0,W]\), \(W\ll\sqrt m\). Assign the
value zero to the true statistic when there is no visit. At \(s=m\)
we claim for \(e=0,1\) that
\[
    \mathbb E_{I_m}[\phi(Q)\mid x\bmod2=e]
      =\mathbb E[\phi(\widehat Q)\mid \text{first bit }e]+o(1) .     \tag{4}
\]
The absolute error in (4) tends uniformly to zero, even though the
range can grow much faster than any power of h. This is why a
bounded-test transfer without a further estimate would be insufficient.

For an accumulated odd count q write
\(b(s,q)=\mathbb E_{I_s}\phi(q+Q)\), still with zero on failure
to visit. When \(s>(1+1/100)h\) and \(s\le2m\), one step gives
\[
 b(s,q)=\tfrac12 b(s-1,q)+\tfrac12 b(s+\gamma-1,q+1)
                +O_A(s^{-A}+W s^2 H^{-1/100}).                      \tag{5}
\]
The conditional versions keep just the corresponding term with
coefficient one. The even branch only involves rounding. The
odd images are one progression modulo three in \(I_{s+\gamma-1}\)
up to endpoints of bounded size in the count. To compare this
progression with the full interval, subtract \(\phi(q+1)\) and clip
the difference to \([-300s,300s]\). This replacement costs
\(O(Ws^2H^{-1/100})\) by (3), since an exit in at most
\(200(s+\gamma-1)\) steps is within the clipping range.
The clipped observable is a test of the exact pair of odd count
and state after \(\lfloor s/500\rfloor\) further steps. No exit
is possible by then, since each step retains at least half and
\(s-h>s/101\). Apply the [specified-residue estimate](../symbolic/Symbolic63Transfer.md)
on blocks of length \(2^{\lfloor s/2\rfloor}\), at this time and
depth one. The polynomial loss in the bound \(300s\) is absorbed
by increasing the error exponent. Partial blocks for the clipped
difference cost \(O(s2^{-s/2})\). Endpoint and parity count rounding
costs \(O(W2^{-s})\), which fits in (5). The same proof of (3)
applies if the argument s is enlarged by one at the upper end of
its range.

Near the floor, for \(h\le s\le(1+1/100)h\), the ideal and true
expectations differ by \(O(W2^{-\rho h})\) for an absolute
\(\rho>0\), still uniformly in q and with either prescribed first bit.
To see this put \(L=\lfloor h/4\rfloor\). Use full integer blocks
of length \(2^L\) contained in \(I_s\), discarding a fraction
\(O(2^{L-s})\) of the integer or real measure at the ends. Choose
the same block for both starts, the integer uniformly with the
required parity and the real independently uniformly there.
The true first L bits are fair conditional on the required first
bit, independently of the real start, by the parity bijection.
Use them in the ideal path. At each time \(i\le L\), divide both
states by their common multiplier \(3^{q_i}2^{-i}\).
The initial difference was at most \(2^L\), and the additive terms
in the true path contribute at most
\(\sum_{j<i}2^j\le2^L\). Thus different crossing decisions require
the real start to lie within \(2^{L+1}\) of a specified threshold
depending only on the bits. Conditional on those bits this costs
\(O(2^{L-s})\) per date, since the real start is uniform on the
union of all full blocks. The ideal process fails to exit by L
with probability exponentially small in h by the binomial tail,
as \(\mu L>0.04h\) for large h while the starting log-height above
the floor is at most \(0.01h+1\). This proves the near-floor claim.

Iterate (5) with the ideal log-scale walk of steps \(-1,\gamma-1\)
until its scale enters the near-floor range or exceeds \(2m\).
The latter event has probability \(O(\exp(-c_1 m))\) for some
\(c_1>0\). Indeed for small positive t the exponential moment of
one log step is less than one, and one may sum its powers when
bounding the upper crossing probability. This also works with the
first bit fixed. Each unit interval of scales has expected occupation
\(O(1)\), by the exponential bound on a return after j steps
requiring displacement at least \(-1\). Consequently the accumulated
error is
\[
       O_A\bigl(h^{1-A}+Wm^3H^{-1/100}
                    +W2^{-\rho h}+W\exp(-c_1m)\bigr)=o(1)
\]
for A large and \(\epsilon>0\) small enough. At each ideal step
the rescaled real start remains uniform in the indicated multiplicative
interval conditional on the bits. Before entering the near-floor
range no starting value in that interval can have crossed.
The walk stops almost surely, so bounded truncation at a finite
number of steps followed by passage to the limit justifies the
iteration. This proves (4).

## 3. Different actual exits at every octave

Couple the two ideal processes at \(s=m\) by the same real start
and the same bits after the first. Until comparison ends the
odd-first multiplicative state is three times the even-first one.
The odd-first exit is therefore no earlier and
\(\widehat Q_1\ge\widehat Q_0+1\), using subscripts for the forced bit.

With probability at least \(3/4\) the even-first count lies within
\(C\sqrt D\) of \(D/(2-\gamma)\) for an absolute C.
Indeed the displacement \(i-\gamma q_i\) has drift \(\mu\)
up to the bounded first-bit effect. It crosses the initial
log-height, in \([D,D+1)\), by time \(K D\) with probability
at least \(7/8\) for large absolute integer K by Chebyshev.
Through that time its deviation from the drift is at most
\(C'\sqrt D\) with probability at least \(7/8\), by the maximal
inequality for the centered independent increments and sufficiently
large \(C'\). At crossing the displacement is between D and \(D+2\).
Solving for the time and then the count gives the assertion.

Use \(\phi(v)=\min(W,(v-a)_+)\), with a nonnegative integer a
and \(W\ll\sqrt D\) chosen so that the indicated count interval
on nonnegative integers lies in \([a,a+W)\).
The clipped odd-first value exceeds the even-first value by at
least one on that event, and is never smaller. Hence (4) gives
a difference of at least \(1/2\) between the two true expectations
for large h. Pair consecutive integers with even member first.
Each pair with equal counts and finite exits contributes zero.
Every other pair contributes at most W, and the late or missing
exits in (3) cost \(o(1)\) in the expectation. Thus a fraction
\(\gg1/\sqrt D\) of all these pairs have different counts and
both exits by \(200m\).

If the exit states in any such pair agreed, the two logarithmic
identities in §1 would yield
\[
       |(\tau(x+1)-\tau(x))-\gamma(Q(x+1)-Q(x))|\ll m/H.            \tag{6}
\]
Here we used \(x\ge H\). For a nonzero integer coefficient of
\(\gamma\) of magnitude at most \(200m\), the left side is
\(\gg m^{-B}\) for some absolute B by the classical finite
irrationality measure for the ratio of the logarithms of 3 and 2.
For example see [Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11).
Only finiteness is used. Take \((B+1)\epsilon<1\).
Then (6) is impossible. This proves the asserted lower bound on
pairs with different **states**.

## 4. A single coloring for all the octaves

Choose a binary color for each \(y\in[H/2,H)\). For \(x\ge H\)
use the color of its exit Y, or zero when there is no visit.
For \(1\le x<H\) use the color of the unique \(2^j x\in[H/2,H)\)
with \(j\ge0\). These rules preserve all doubling edges and
all T edges above H, including the edges entering the exit band.

Force to zero the colors needed to make every label below or at
\(H^{1-\delta}\) zero, where \(\delta=1/2\) suffices for (1).
At most \(H^{1-\delta}\) colors are forced. On each octave the
fraction of starts with timely exit in this fixed set is
\(O(m^2 H^{-\delta})\) by (3). Decrease \(\epsilon\) if needed
so that this is \(o(1/\sqrt D)\). Thus a fraction
\(\gg 1/\sqrt D\) of the even-left pairs have two distinct
unforced exits by \(200m\).

Color all remaining points of the band by independent fair bits.
Among those selected pairs each has probability \(1/2\) of different
colors. For the proportion of disagreements from the selected
pairs, normalized by \(2^m\), the variance is \(O(m^2/H)\).
Indeed indicators with disjoint exit sets are independent, and
for each pair at most \(O(2^m m^2/H)\) other pairs share an exit,
by (3). The same variance bound holds for the proportion of
ones from individual starts with timely unforced exit. Its
expectation is \(1/2+o(1)\) since the discarded fraction tends
uniformly to zero. Chebyshev's inequality and a union bound give
a single coloring with both proportions within
\(h^{-1}/\sqrt D\) of their expectations simultaneously for
all the octaves. The failure probability is
\[
            \ll h^2\sum_{h<m\le H^\epsilon} D m^2/H=o(1).
\]
This proves the lower and density assertions.

For the upper bound, neither member of a neighboring pair from
octave m can pass below H through D steps. Equal states after
D steps guarantee equal labels by (1). Apply the counted neighbor
estimate of [Leen as stated in TUBES](../arithmetic/TUBES.md)
to the complete periods of size \(2^D\). This gives
\(V_m(f)\ll1/\sqrt D\). All requirements on \(\epsilon\) above
are simultaneous strict upper bounds by positive constants.

[Pointwise63Floor.lean](Pointwise63Floor.lean) checks the finite
ideal comparison after clearing denominators, the two clipped
inequalities and the low doubling rule. It uses Lean 4.36.0 and Std.
The probabilistic bounds, source transfer, logarithmic separation
and existence of the simultaneous coloring are written mathematics.
