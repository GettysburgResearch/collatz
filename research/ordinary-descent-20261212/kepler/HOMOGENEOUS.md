# A fixed expanding rational clock, with no reserved switch

**Proposed written theorem.** Let \(M=2^l>Q=3^r>1\).
Take iid integer digits \(D_i\) from a finite law, and write
\[
 T_n=\sum_{i=1}^n D_i Q^{i-1}M^{n-i},\qquad
                 Y=\sum_{i\ge1} D_i Q^{i-1}M^{-i}\in\mathbb Z_3 .
\]
Let \(T_n'\) be an independent copy. If
\[
              \limsup_n\Pr(T_n=T_n')^{1/n}<1/Q,               \tag{1}
\]
then the law of Y has density g in \(L^2\) for Haar
probability. Its cylinder densities \(g_m\) at m trits satisfy
\[
                 \|g-g_m\|_2\ll_A(1+m)^{-A}
                                  \qquad\text{for every }A>0 .  \tag{2}
\]
In particular one may take any uniform set of more than Q
digits distinct modulo M. More generally (1) holds when
\(\sum_{b\bmod M}\Pr(D_1=b\bmod M)^2<1/Q\).
A reverse strict inequality in (1), with limsup above
\(1/Q\), excludes \(L^2\) by the same-cylinder lower bound.
We do not decide equality.

This is the fixed-clock counterpart of
[PRESSURE](../rational/PRESSURE.md). There is no random
clock to control the log return tail of sparse real
trajectories here. We use [DITHER](DITHER.md) and its
two technical parts. The slack in (1) allows a positive
perturbation of the squared Fourier mask.

## 1. A perturbed mask

Subtract a fixed digit and divide all digits by the positive
gcd of their differences. This translates and rescales the
infinite series by a fixed affine map, preserving (1).
Transferring (2) back through the map only costs a fixed
density factor and a fixed shift of trit levels, by writing
the multiplier as a power of three times a unit. Thus we
can assume that the digit differences generate \(\mathbb Z\).

Now group a fixed number m of digits into one digit
\(T_m\), replacing \((M,Q)\) by \((M^m,Q^m)\).
The grouped digit differences still generate \(\mathbb Z\)
since the extreme coefficients \(M^{m-1},Q^{m-1}\) are coprime.
Since \(|T_m|\le C M^m\), the collision probability modulo
\(M^m\) is at most \((4C+1)\Pr(T_m=T_m')\), by Cauchy–Schwarz
on each translated coincidence. By (1) take m so large that
this bound is below \(Q^{-m}\). Return to ungrouped
notation with these new parameters.

Let \(f(x)=|\mathbb E e^{2\pi iD_1x}|^2\) and
\[
                 w(x)=(1-t)f(x)+t
\]
for a sufficiently small fixed \(t>0\). This is the
characteristic function of an integer law Z, the difference
of independent digits with probability \(1-t\), and zero
otherwise. Every residue class of Z modulo M has probability
at most a fixed \(\kappa<1/Q\), by the collision bound and
Cauchy–Schwarz. The same bound without the perturbation
iterates to prove the sufficient criterion preceding §1.
In detail, an exact numerator value for n steps fixes the
last digit residue modulo M, since Q is a unit there.
For each such last digit it then fixes the preceding
numerator. Induction bounds the probability by
\(\kappa^n\) for Z and analogously for the unperturbed
difference.

We claim
\[
    1\le \sup_{x_0}\sum_{\rm lifts}\prod_{i=0}^{n-1}w(x_{i+1})
                                                  =e^{o(n)},    \tag{3}
\]
where lifts satisfy
\[
    Qx_{i+1}=Mx_i+a_i,\qquad a_i\in\mathbb Z,
                                    \quad -1/2<x_{i+1}\le1/2 .
\]
The supremum is attained at zero since w has nonnegative
Fourier coefficients and the operation of summing over
Q lifts preserves this property. At zero the sum equals
\(Q^n\) times the probability that the n-term Z numerator
is divisible by \(Q^n\), by character orthogonality as in
[FINITE §3](../rational/FINITE.md). The all-zero path
has weight one.

For the probability upper bound we record the short
extension of [FLATTENING §§1–2](FLATTENING.md) allowing
coincidences of numerators. Write \(a_n\) in this paragraph
for the counting-measure q-norm of the cylinder law of the
Z series modulo \(Q^n\), \(1<q<\infty\). Its conditional
upper digits after any prefix are mixtures of translates
and unit images of the same law. Hence \(a_n\) is
submultiplicative and the flattening lemma there applies
in base Q. At depth Cn, for fixed large C, all distinct
integer numerators of the first n terms are separated,
since their sizes are \(O(M^n)\). The mass at each is at
most \(\kappa^n\). Group the first n terms by cylinder
modulo \(Q^n\), writing \(m_z\) for the mass of group z
and \(\theta_z\) for the conditional upper-digit law of
the n-term prefix through depth Cn. If
\(\|\theta_z\|_\infty>e^{-\eta n}\), then
\(m_z<e^{\eta n}\kappa^n\). Thus
\[
 \sum_{\text{these }z}m_z^q
    \le(e^{\eta n}\kappa^n)^{q-1}\le e^{-c n}a_n^q
\]
for small fixed \(\eta,c>0\). If the limiting q-norm
base exceeds \(Q^{1/q-1}\), on all other groups the
flattening lemma saves an exponential factor in convolving
\(\theta_z\) with the independent upper law of length
\((C-1)n\). Its unit multiplier is fixed. Summing norm
powers on the disjoint cylinders gives
\(a_{Cn}\le e^{-c'n}a_n a_{(C-1)n}\), contradicting the
limiting base. Thus that base is \(Q^{1/q-1}\) for each
q. Letting q increase gives maximal mass
\(Q^{-n}e^{o(n)}\), proving (3).

## 2. Pressure per jump

Start at \(x_0=0\) and take any probability law on paths
of length n with \(a_0\ne0\). Let J count jumps
\(a_i\ne0\), and \(B=\mathbb E J\). We claim along any
sequence with \(\log(n+1)=o(B)\),
\[
     \limsup\frac1B\left[H(a_{[0,n)})
          +\mathbb E\sum_{i<n}\log w(x_{i+1})\right]\le0.      \tag{4}
\]
At fixed n the steps are ordered from zero to \(n-1\).
An item consists of a jump followed by all zero steps
before the next jump or the horizon, with h the number
of zero steps.

Under normalized counting of items (sum over the jumps,
then take expectation and divide by B), take a subsequential
limit of the h distribution on \(\mathbb N_0\cup\{\infty\}\).
There may be positive mass at infinity. Choose integer
thresholds \(A=A_n\to\infty\) so slowly that
\[
       \lim_{R\to\infty}\limsup_n\frac1B
        \mathbb E\#\{\text{items with }R<h<A\}=0 .              \tag{5}
\]
This follows by diagonal convergence of the masses
at each finite h, requiring for instance that the sum
of absolute errors below A tend to zero.

Use the marked pieces in [CUTS §§1–3](../rational/CUTS.md)
for these thresholds. We spell out why this needs no
log moment or clock hypothesis here. For every item with
\(h\ge A\) mark the interval of
\(\lceil C_n\log(1+h)\rceil\) items ending there, truncated
at the beginning. Choose \(C_n\to\infty\) sufficiently slowly.
The deterministic partition of their union in CUTS §2
gives pieces with at most \(2C_n\log h\) jumps and
physical length at most \(h^4\), ending with h zero steps,
and with
\[
       \sum_{\rm pieces}\log(1+h)
                                \ll J/C_n+\log(n+1).             \tag{6}
\]
These conclusions use only the interval construction,
and \(C_n\le\log A\). Given the initial state of a piece,
its physical length and h, its labels are unique.
Indeed if two paths first split in a label, the phase
difference modulo one thereafter is a primitive lift for
at least h steps. By [FOURIER_GAP](FOURIER_GAP.md) the
number of its phases bounded away from zero divided by
\(\log h\) tends uniformly to infinity. Each constituent
path has only \(O(1+C_n\log h)\) such phases (with half
the threshold), since on zero strings the absolute phase
grows by the fixed factor \(M/Q>1\). Take \(C_n\)
sufficiently slow for all \(h\ge A\).

Call the unmarked items retained. As in CUTS §3,
giving a list W of the physical positions and lengths
of the marked pieces and their final zero counts costs
\(H(W)=o(B)\). For clarity (6) controls the encoding cost
of the pieces and the expected number of pieces times
\(\log A\). Between pieces m retained items have length
at most \(mA\), so encoding those lengths uses in addition
only \(O(1+\log(1+m))\) per portion. These extra costs
sum to \(o(B)\) in expectation by
\(\log(1+m)\le\epsilon m+C_\epsilon\) and the piece
count, with the two ends costing \(O(\log(n+1))\).
Let \(H_i\) be the realized conditional entropy of
\(a_i\) given W and all preceding labels. The current
phase and whether the step is retained are then known.
The chain rule and uniqueness give
\[
 H(a_{[0,n)})\le o(B)+\sum_{i<n}\mathbb E[1_{\rm retained}H_i].
                                                                  \tag{7}
\]

## 3. No retained entropy escapes to large ages

Put \(D_i=1+\log(1/|x_i|)\) for \(i\ge1\), and use
\(d_i\) for the distance to the previous jump strictly
before i. We need
\[
 \lim_{R\to\infty}\limsup_n B^{-1}
       \mathbb E\sum_{\substack{i\ge1\ \rm retained\ jump\\D_i>R}}
                             \log(1+D_i)=0 .                    \tag{8}
\]
Use the weight argument of [DITHER §1](DITHER.md) with
the actual finite paths. Each sufficiently deep retained
jump i charges the later dates at distances
\(1\le u\le c_0D_i\) with weights \(1/u\).
At distances above T the weights at any date sum
to \(O(1/T)\), by geometric spacing. The total from
that range received within a retained item of h zero
steps is \(O(\min(1,(1+h)/T))\), by the same zero-run
bound as there and allowing one extra jump date.
The integral beyond the horizon costs \(O(\log(n+1))\)
since \(D_i\le 1+n\log Q\) by the denominator, and past
the horizon the distances are at least the distance
from the horizon.

For a marked piece of physical length m the contributing
centers are all strictly earlier than the piece. Thus it
receives at most \(O(\log(1+m))\) by geometric spacing
and summing the reciprocal of the distance from the
beginning. These costs sum to \(o(B)\) in expectation by
(6), even if marked items have positive limiting frequency.
On the retained items (5) makes the normalized expected
bound tend to zero with T. For \(D_i>T^3\) the restricted
integral pays at least a fixed fraction of
\(\log(1+D_i)\) for large T. This proves (8).

At depths greater than R use the code of DITHER §1.
The jump costs are covered by (8); the zero costs sum
to \(O(J/R)\) on any path by constant drift on zero
strings. At bounded depth \(D_i\le R\), the total number
of dates is \(O_R(J)\). Among retained dates with
\(d_i>l\), the normalized expected count of jumps tends
to zero as l grows by (5), since each follows a retained
item except at a boundary, and the expected number of
boundaries is \(o(B)\). Both depth and age tests are
measurable from the past at i. By concavity of binary
entropy for the jump indicator, followed by the finite
nonzero alphabet bound, these facts give
\[
 \lim_{l\to\infty}\limsup_n\frac1B
     \sum_{i\ge1}\mathbb E[1_{\rm retained}1_{d_i>l}H_i]=0 .      \tag{9}
\]

## 4. Passing to stationary laws

On the left side in (4), discard all marked terms of
the nonpositive potential and use (7). Under normalized
item counting keep only retained origins. If their mass
tends to zero, (9) and the bounded entropy per date
give (4) at once by considering each bounded age. Otherwise
take a subsequence on which their mass tends to a positive
number. The retained item sequence has a stationary
subprobability limit. Indeed cut at boundaries and pad
missing items arbitrarily. For any bounded neighborhood
in items the window meeting an end or a boundary has
vanishing normalized mass. The individual item lengths
are tight by (5), including at any fixed shift, and the
remaining data lie in compact spaces at bounded lengths
(allow both endpoint representatives). Extract a weak
limit. Invariance under item shift follows by telescoping,
and consistency of phases and of the lift equations
passes to the limit.

As in [PRESSURE §§2–4](../rational/PRESSURE.md), count
dates in each item to obtain the invariant measure m.
It is sigma-finite and conservative, with finite jump
set and infinite visits in both directions. The half-integer
ties have zero measure. On \(d_0\le l\) the integrals of
continuous finite-window tests are the limits of the
normalized expected sums on retained dates. Indeed a
date at fixed age k is tested from the preceding jump
by requiring its item length to be at least k, using
only finitely many neighboring items. Boundary losses vanish.
Conditioning on the age, finite label and phase pasts
and the current phase in finite partitions (choose null
boundaries), and refining these partitions, now bounds
the limsup in (4) by
\[
          H_m(a_0\mid a_{i<0},x_0)+\int\log w(x_1)\,dm .        \tag{10}
\]
Here the past phases are redundant by the affine equation.
For detail, the finite conditionings at a retained date
are functions of its past and W, so they increase the
conditional entropy. On bounded ages these entropies pass
to the limit by continuity in the finite cell masses and
then martingale convergence. Use (9) to increase the age
cutoff, dropping nonpositive terms outside it. The letter
entropy in (10) is finite by the depth code and (2) of
DITHER, whose proof uses only the finite jump measure
and two-sided visits.

Take the ergodic decomposition of the finite item law,
counting dates on each component. The component is
determined by the past by backward averages of item
tests, so the conditional entropy in (10) disintegrates
accordingly on finite age slices. On infinite components
it vanishes by DITHER, giving a nonpositive bound.
On a finite component normalize to probability. For
any k the entropy of its next k labels given the past
and current phase is k times the corresponding one-step
entropy by the chain rule and affine invertibility given
the labels. The finite entropy variational bound given
that conditioning, followed by (3), gives
\[
 k\left(H(a_0\mid a_{i<0},x_0)+\int\log w(x_1)\right)\le o(k)
\]
in this normalization. Thus (10) is nonpositive. We
have proved (4), since the subsequence construction can
start on any subsequence violating it.

## 5. Strict cost and Fourier summation

By the gcd reduction, \(f(x)<1\) off zero modulo one.
Every nonzero label has an adjacent phase bounded away
from zero, since \(1\le Q|x_{i+1}|+M|x_i|\).
The ratio \(f/w\) has maximum strictly less than one
on that compact region. Each phase adjoins at most two
labels, and the initial phase is zero. Consequently for
some constant \(c_1>0\),
\[
                  \sum_{i<n}\log(f/w)(x_{i+1})\le-c_1 J .
\]
The minimum J of any primitive length n lift
(\(a_0\ne0\)) divided by \(\log n\) tends to infinity by
FOURIER_GAP and boundedly many phases away from zero
per zero run. Apply (4) to the Gibbs law of such lifts
with weights \(\prod f(x_{i+1})\), ignoring n with
zero total weight. The variational formula gives
\[
   \sum_{\rm primitive}\prod_{i<n} f(x_{i+1})
                  \le e^{-c_1 B/2}\ll_A n^{-A}
                              \quad\text{for every }A>0.
\]
Finally, the left side is the squared Haar \(L^2\)
difference of cylinder densities modulo \(Q^n\)
and \(Q^{n-1}\), by character orthogonality. The
nonprimitive lifts have first phase zero and contribute
exactly the preceding squared norm. Summing the bounds
gives the density and (2) at all grouped levels. Intermediate
trit levels follow by conditional expectation.
