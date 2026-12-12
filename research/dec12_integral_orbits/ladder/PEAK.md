# The leading mode lives on the negative side

**PROPOSED.** This is a direct argument for the operators with uphill
moves. It is independent of the entropy theorem imported in
[PRESSURE](PRESSURE.md). It gives a bounded prefactor, exponential
localization, the limiting rows and the boundary eigenmeasures.

Use the physical shortcut \(T(2z)=z,\ T(2z+1)=3z+2\). Fix either
of the following units for counting a path.

* An edge is a word from [GRAPH](GRAPH.md), with no floor test in
  the trit version.
* A passage is one uphill edge followed by zero or more drops, in
  physical order, as in [PASSAGE](PASSAGE.md).

Read inverses at trit targets \(y\in\mathbb Z_3\), with no sign,
floor or section test. A zero sends y to \(2y\) and a one sends it
to \((2y-1)/3\) if integral in the trits. Let B be the inverse
operator on functions, with the target as the row and the slope
\(a=3^q/2^n\) as the weight of a path of q ones in n ticks. Thus B
is either K or L of PRESSURE in the trit version.

Put \(R=(2/3)B\). There exist a bounded nonnegative Borel function H
and a finite positive measure \(\lambda\) such that
\[
 \sup_k\|R^k\|_\infty<\infty,\qquad
 \left\|(R^*)^k\delta_y-H(y)\lambda\right\|_{\rm TV}
                       \longrightarrow0\qquad(y\in\mathbb Z_3).       \tag{1}
\]
Here total variation is the full norm of a signed measure.
The limit has the following properties.

* \(H(-1)=1\), \(\lambda\{-1\}=1\), \(RH=H\),
  \(R^*\lambda=\lambda\). The measure is concentrated on negative
  integers. H is positive precisely when there is a finite legal
  reverse path from y to \(-1\), including the empty path.
  These y are dyadic rationals, and **the only integer among them
  is \(-1\)**.
* For every rational trit target the convergence in (1) is
  exponentially fast, with a constant allowed to depend on y. At
  positive integral targets the row norm is at most
  \(C\exp(-c(k-C\log(2+y))_+)\) for absolute \(c,C>0\).
* For every finite complex Borel measure \(\nu\), the limit for
  \((R^*)^k\nu\) is \(\nu(H)\lambda\) in total variation. In
  particular the only eigenvalue of \(R^*\) on the unit circle
  is 1 and its eigenspace is one-dimensional. On continuous functions
  R has **no** unit-circle eigenvalue.
* For the ordinary positive section the normalized powers are bounded
  in norm, and their transposes converge strongly to zero on
  \(\ell^1\), for **both** slope and physical weights. Convergence
  fails in operator norm. There is no conclusion about the
  subleading point \(2/3\), where the ordinary normalized
  fixed-point question from PASSAGE occurs.

## 1. Excess time is uniformly expensive

Take k units, either all edges or all passages. Put
\[
       \Delta=\log_2((3/2)^k/a)
              =(n-k)-(q-k)\log_2 3 .
\]
Then
\[
        k\le q\le n,\qquad 0\le n-k\le112\Delta .                \tag{2}
\]
Indeed a 1 costs zero, 110 costs \(\log_2(4/3)\) for two extra
ticks, and each drop of duration j has slope at most
\((243/256)^{j/8}\). Even when appended for free to an uphill edge
it costs at least \(j/112\), by \(2(243/256)^{14}<1\).
[Top.lean](Top.lean) proves the cleared estimates, including the
two possible scores of every drop, and their compatibility under
addition of durations, grades and numbers of counted units.

For every integer \(m\ge0\) the sum of normalized weights of all
k-unit lists with \(m\le\Delta<m+1\) in any row is
\[
                  O((m+1)^3 2^{-(1-h)m}),
       \qquad h=H_2(3/5)=0.97095059\ldots.                       \tag{3}
\]
In particular the tail \(\Delta\ge M\) is \(O(e^{-cM})\),
uniformly in k and y. This controls raw excess \(n-k\), even
inside a single passage of unbounded length.

To prove (3), freeze n and q, with at most \(O((m+1)^2)\)
choices by (2). There are now only finitely many lists. Lift the
common target to a sufficiently large ordinary positive integer Y
in its class modulo \(3^q\). All lists become true ordinary paths
with positive states. In forward order let \(a_j\) be the slope
up to raw tick j, with \(a_0=1\). The ordinary input x satisfies
\[
              x=Y/a-\frac13\sum_{0\le j<n:\ {\rm odd}}a_j^{-1}.  \tag{4}
\]
For j in unit \(i+1\), \(0\le i<k\), the remaining suffix has
slope at most \((3/2)^{k-i}\), since any proper suffix of one
unit has slope at most one. This last fact holds for passages
as well as edges, by taking complete drops and at most one proper
suffix of an edge. Hence \(a_j^{-1}\le 2^\Delta(2/3)^i\).
The sum over the first tick of each unit costs at most \(3\cdot
2^\Delta\), and there are at most \(112(m+1)\) other ticks. Thus
x lies in an interval of length \(O((m+1)2^m)\), independent of
k and Y.

Now \(m\le\Delta\le n\), and the first m parities of every such x
have at least \(3m/5\) ones. Each block of \(2^m\) consecutive
integers gives at most \(2^{hm}\) such choices, by the parity
bijection and the binomial estimate. Equal x gives equal raw tape,
and cuts are uniquely recovered by reading backwards. For passages
one stops each time an uphill edge is read. Finally multiply by at
most \(2^{-m}\) per list and sum over the clock choices. This
proves (3) and boundedness of the normalized powers. In particular
all row sums are uniform limits of continuous finite-list sums
when applied to a continuous function.

The use of the excess above the all-ones tape has a precedent
at the odd-gap clock in [PR 231, SPECTRUM §1](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/SPECTRUM.md).
Here entire drops can be appended within one counted unit. The
prefix entropy bound in (3) and the affine estimate (4) treat
this different clock.

## 2. Killing at the exceptional target

At \(-1\) the one-tick unit 1 returns to \(-1\) with normalized
weight one. Every other unit from that target begins in reverse
order with a zero, moving to \(-2\). All subsequent legal branches
stay at negative integers strictly below \(-1\). Consequently
\((R^*)^k\delta_{-1}\) is increasing in k as a measure, has mass
one at \(-1\), and is concentrated on negative integers. The
uniform bound proves convergence in total variation to a measure
\(\lambda\) as in (1), fixed by \(R^*\).

Write \(M_k(y)=(R^*)^k\delta_y\). From any y consider only lists
that have avoided \(-1\) at all unit boundaries including the
starting and final states. Their mass tends to zero. In fact, at
fixed budget \(\Delta\le M\), (2) gives a finitely branching
tree of lists with that budget, since deficits are nonnegative
and additive. If avoidance were possible for unbounded lengths
in this tree, there would be an infinite branch. By (2) it would
eventually use only single ones. A trit state admitting r successive
inverse ones satisfies \(y+1=0\bmod 3^r\), so an infinite such
tail starts at \(-1\). This contradicts avoidance. Now send M to
infinity using (3).

Let \(h_j(y)\) be the total normalized weight of first hits of
\(-1\) at unit boundary j. Use \(h_0=1_{\{-1\}}\).
Any first hit can be continued at that point with weight one
for every remaining length. Thus \(\sum_{j\le k}h_j(y)\le
\|R^k\|_\infty\). Define \(H(y)=\sum_{j\ge0}h_j(y)\).
This bounded Borel function satisfies \(RH=H\), including at
\(-1\) since no departure can return. The hit part of \(M_k(y)\)
is precisely
\[
                 \sum_{j=0}^k h_j(y) M_{k-j}(-1).
\]
Take the limit by summable domination and combine with the
avoidance bound to obtain (1).

If there is a hit, read the finite tape forward from \(-1\).
Until the first zero the physical affine formulas keep the value
\(-1\). The first zero sends it to \(-1/2\), and every subsequent
tick doubles the reduced denominator of a nonintegral dyadic.
This proves the support assertion. In particular \(\lambda(H)=1\).
Integrating (1) gives convergence on all finite measures by bounded
convergence, since the rows have uniformly bounded mass. The
differences of rows are concentrated on the countable lists of
legal images and the negative integers, with Borel weights. Thus
the total variation norms here are measurable, for example by
summing over that enumeration with duplicates removed. The assertions
about eigenvalues follow, since a nonzero continuous function cannot
vanish at all positive integers, a dense subset of the trits.

## 3. Rates for rational targets

Suppose \(y=b/d\) with d positive and prime to three. Legal inverses
preserve the denominator bound, with every state representable over
this same d. Write \(z=d(y+1)\) at a current state. Along a reverse
one the new value is \(2z/3\), and along a reverse zero it is
\(2z-d\). If the path avoids \(-1\) even at the raw ticks, z is
a nonzero integer throughout. Thus on a zero its absolute value
increases by at most the factor \(2+d\). At the end it is at
least one, so
\[
       (3/2)^q\le |b+d|(2+d)^{n-q}.                              \tag{5}
\]
This is the estimate proved in [Top.lean](Top.lean) as
`away`. Using \(q\ge k,\ n-q\le112\Delta\) and (3) gives
the claimed exponential decay on these paths. For positive integers
all inverse states are positive, and \(d=1\) gives the uniform
shift \(C\log(2+y)\).

At \(-1\) the increment \(M_{k+1}(-1)-M_k(-1)\) consists of paths
whose first reverse unit differs from 1. The first raw zero takes
them to \(-2\). Apply (5) to the rest of the raw tape, with all q
ones still present. Consequently these increments have exponentially
decaying mass, giving the claimed rate at \(-1\).

There is a small distinction between raw ticks and unit boundaries
for nonintegral dyadic targets. If y is different from \(-1\)
and the first raw hit occurs at tick s, the forward denominator
calculation of §2 shows that the reduced denominator of y must be
exactly \(2^s\). In particular s is fixed by y. From a raw hit,
only consecutive ones can keep the path at \(-1\), and the first
zero thereafter gives permanent departure to negative integers
below \(-1\). Hence the first boundary hit, if present, occurs
by unit s. If the raw hit never gives a boundary hit it must
be followed by such a departure within its unit. The remaining
raw tape from \(-2\) contains at least \(k-s\) ones from subsequent
complete units, and at most \(112\Delta\) zeros. Again use (5)
on that tape and (3) on the original paths. This proves exponential
decay of the entire no-boundary-hit part. The hit part uses only
finitely many \(h_j(y)\), so convergence in (1) is exponential
for the fixed target.

## 4. Restriction to ordinary positive states

The slope rows of the ordinary normalized operators are bounded
above by the trit rows. For physical weights use the distinct
vertex comparison and loop erasure of [PRESSURE §3](PRESSURE.md),
which are elementary and independent of the stationary gap
theorem. In a given row y, if j units are erased, the remaining
path is simple. There are at most \(k-j+1\) choices of insertion
site. In fact one suffices for \(j>0\): the cycle starts at the
first vertex on the remaining path that belongs to a directed
cycle in the live set. Such a vertex still occurs even if the
whole walk was erased. Every live vertex has a unique live
successor. All visits to that cycle follow its unique live edges
until exit or the end of the walk. Erase complete laps from
its **first** entrance. The resulting path and j thus specify
the original path even if it later leaves the live set.

With \(P\) the unnormalized physical operator, we obtain
\[
      (2/3)^k (P^k1)(y)
              \le C'\sum_{j=0}^k(2/3)^j\|M_{k-j}(y)\|_{\rm TV}.
\]
The right side is uniformly bounded, and for fixed positive y it
tends to zero exponentially by §3. Bounded convergence gives
strong convergence of the transposes on summable sequences.
On the other hand, for each k a sufficiently large ordinary
source of the form \(2^{k+2}m-1\) realizes k successive single
ones inside the section. Its normalized slope path weight is
one, and the physical weight is at least as large. This precludes
norm convergence.

The proof of (1) and its applications is written. The independent
Lean estimates can be checked by running
`lean -DwarningAsError=true Top.lean` in the environment
specified in the packet README.
