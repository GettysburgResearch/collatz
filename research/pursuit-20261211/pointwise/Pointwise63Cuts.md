# Exactly two phases can carry a recurrent odd grade at a real cut

**PROPOSED, source-qualified written theorem.** Fix any real \(a>0\).
Look at **both** integers
\[
              n_j=\lfloor 2^j a\rfloor,\qquad m_j=n_j+1
\]
at every sufficiently large depth \(j\). Use the shortcut map
\(T(2x)=x,\ T(2x+1)=3x+2\), and count odd departures by \(Q_t\).
An escaping component consists of all positive starts whose paths meet a
fixed nonrepeating path, with independent clocks. Within each component
choose any signed grade \(g\) which increases by one at an odd step and
does not change at an even step. Call a grade recurrent on a side if
infinitely many depths on that side have that grade in that **same**
component.

* No grade recurs on the right.
* Across **all** escaping components at most one component and one grade
  recur on the left. This requires \(a=2^r z/3^d\) with \(r\) integral,
  \(d\ge0\), \(z\) a positive odd integer, and \(3\nmid z\) when \(d>0\).
  The component must contain \(z\), which must itself escape. The grade is
  \(g(z)-d\).
* Conversely, for such an \(a\) and escaping \(z\) that grade recurs.
  For \(d=0\) it occurs at every sufficiently late depth. For \(d>0\)
  its late occurrences are **exactly two adjacent residue classes**
  modulo \(2\cdot3^{d-1}\). Put \(N=j+r\). The tests are
  \[
      3^d\mid 2^{N-d}z+1
         \quad\text{or}\quad
      3^d\mid 2^{N-d+1}z+1.                                      \tag{1}
  \]
  Every successful test with \(N\ge d+1\) gives the physical equality
  \(T^N n_j=z\) with \(Q_N(n_j)=d\), even if \(z\) does not escape.

In particular the recurring grade occurs at every late depth when
\(d=1\), and at just two of six phases when \(d=2\). These statements
classify recurrence of individual grades. They do not say that
unsuccessful phases must be outside the whole component.

## Height inputs and the fixed positive root

Use the homogeneous height on one escaping component,
\[
 H(x)=\lim_{t\to\infty}2^t3^{-Q_t(x)}T^t x
       =h\,2^{p(x)}3^{g(x)},\qquad x+1<H(x)\le Kx.                  \tag{2}
\]
Here \(h>0\) is fixed, \(p\) is integral and drops by one at every
shortcut. The strict lower bound follows from applying the affine law
to \(x+1\) and using at least one even departure. The ratio \(H(x)/x\)
tends uniformly to one on simple forward paths staying above a threshold
tending to infinity. These height and tail facts, with precise sources,
are recalled in [the chain argument](Pointwise63Chains.md). The
fixed-grade compactness behind the next argument was established in
[PR227, fixed ordinary minima](https://github.com/GettysburgResearch/collatz/blob/9b5e82c9a2eaf61f33d11027ec8e0db428aed129/research/edit-cover-20261130/explorer_c/FIXED_ORDINARY_MINIMA_ON_ENTIRE_DYADIC_TOWERS.md).
Here the width one of the window gives a short physical test.

Suppose \(x_j\in\{n_j,m_j\}\) has fixed grade \(g\) in this component
along infinitely many depths. By (2), \(p(x_j)-j\) lies in a finite
set. Pass to a subsequence where it is constant. Then \(H(x_j)/2^j=A\)
is constant and **strictly greater** than \(a\), since
\(H(x_j)>x_j+1\ge 2^j a\). Thus \(H(x_j)/x_j\to A/a>1\).
Every sufficiently late path in this sequence has a bounded odd state.
Indeed the uniform tail bound excludes paths avoiding a sufficiently
large finite initial interval, and halving any even state in the interval
produces an odd one there.

Pass to a fixed odd state \(z\) on a subsequence. The number of odd
departures to it is \(d=g(z)-g\). Choose \(d\) as small as possible
among **all** fixed odd states attained infinitely often on this
sequence. If \(d>0\), then \(z\) is a ternary unit because an odd
departure followed by any number of halvings gives a unit. The date of
arrival is \(p(x_j)-p(z)=j+r\) for a fixed integer \(r\). Every earlier
odd source tends to infinity along the chosen subsequence, since a
bounded one would yield a smaller \(d\). The product of the \(d\)
correction factors tends to one. Hence
\[
        \frac{2^{j+r}z}{3^d x_j}\longrightarrow1,
        \qquad a=2^r z/3^d.                                      \tag{3}
\]
In fact \(2^{j+r}z/3^d\ge x_j\) by the positive affine offset.
It equals \(2^j a\) by (3), ruling out the right endpoint.
When \(d=0\) there are only halvings. The reduced form in (3) uniquely
fixes \(r,z,d\), so no other escaping component or grade can recur.

For \(d>0\), apply the finite test proved below. It applies even to a
subsequence selected in advance by failing (1). Any infinitely many
failures of (1) at the specified grade would, by this same extraction,
have to reach the very same \(z\) at the very same prescribed dates
along a subsequence, a contradiction. This gives the claimed eventual
necessity. Conversely (1) gives actual paths to \(z\) of grade \(d\).
The order of two modulo \(3^d\) is \(2\cdot3^{d-1}\), since an odd
exponent gives two modulo three and
\(v_3(4^s-1)=1+v_3(s)\) by factoring at each cubing.
Thus the powers of two run through all units, and the two tests give adjacent phases.

## The finite unit-width test

For \(N\ge d+1\), \(d>0\), take any nonnegative \(x,z\) with
\(3^d x\le 2^N z<3^d(x+1)\). Then
\[
    (T^N x=z,\ Q_N(x)=d)\qquad\Longleftrightarrow\qquad (1).
\]
To see the restriction, set \(E_t=3^{Q_t}(x+1)-2^tT^t x\).
It starts at one, stays unchanged on a halving, and becomes
\(3E_t-2^t\) on an odd step. Once negative, it stays negative.
If nonnegative at time \(t\), writing \(q=Q_t\), it equals
\(2^q\), or else \(q>0,\ q<t\) and it equals \(2^{q-1}\).
In the first case an additional odd step preserving nonnegativity
requires \(t=q\) or \(t=q+1\) and gives respectively the first and
second alternatives at the new time. In the second case a new odd
departure would make the residual negative. This proves the assertion
by induction.

At the specified arrival the two residuals imply (1) by cancellation.
Conversely either test yields
\[
        3^d(x+1)=2^N z+2^l,\qquad l=d\ \text{or}\ d-1,
\]
since the right side is divisible by \(3^d\), is larger than \(3^d x\),
and is smaller than \(3^d(x+2)\). Thus \(x+1=2^l u\) and
\(3^d u=2^{N-l}z+1\). The first \(l\) steps are odd, reaching
\(y=3^l u-1\). For \(l=d\) only halvings remain. For \(l=d-1\)
one has \(3y+2=2^{N-l}z\), with \(N-l\ge2\). The next steps are
even and then odd, yielding \(2^{N-l-2}z\). The remaining clock
is again filled by halvings.

## What a nonperiodic inherited boundary would require

For a binary component mark, refine an opposite-mark interval into two
halves by inserting the midpoint mark at the next binary scale. Its unique
opposite-mark child preserves orientation. This gives a real cut \(a\).
Consider a nondyadic cut. Its endpoints are exactly \(n_j,m_j\).
The word of child digits has no factor 100, since the endpoints of that
child would be \(8u+4,8u+5\), which meet after three steps with one
odd departure. Thus after a first one there are no consecutive zeros.
See [PR226 on inherited cuts](https://github.com/GettysburgResearch/collatz/blob/beed887c472e693b61921034cf47f1406b1f575c/research/astra-closure-20261130/explorer_a/HEREDITARY_COMPONENT_BOUNDARIES.md)
and its PR182 and PR221 priority notes.

If one side stays in a single escaping component and has a recurrent
grade, it is the left side and **the digits eventually alternate**.
Indeed \(d\ge2\) in (3) would give recurring fractional parts
\(1/3^d<1/8\), hence recurring 000, which is impossible. For \(d=1\)
the two fractional parts are \(1/3,2/3\). Consequently for any other
nondyadic address the escaping side leaves every bounded grade interval.

Here are quantitative restrictions on that departure. They also apply
to the set of all visits on the original real cut, without inheritance.

1. In one escaping component the **set of attained grades** on both
   sides together has upper Banach density zero. This is a statement
   about grades, not depths. By (2),
   \[
     g(x_j)\log_2 3\pmod1
       =\log_2(a/h)+\log_2(H(x_j)/x_j)+o(1)\pmod1.
   \]
   The middle correction term belongs to a fixed compact null set,
   taking the height limit at odd endpoints in
   [PR212, simple odd paths](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-infinite-descent-20261127/escape/FAIR_CLOCK_DIFFUSION.md).
   Cover its translate by finitely many open arcs of arbitrarily
   small total length. All except finitely many visits land there.
   An irrational rotation visits those arcs in that proportion
   uniformly over the initial integer, by uniform equidistribution.
   This proves the claim.
2. In particular, on the nonalternating nondyadic boundary above,
   consecutive depths must have arbitrarily large grade jumps. A set
   of integers of upper Banach density zero has gaps of any prescribed
   length in both directions. Bounded jumps would trap the grades
   between two such gaps. Since \((p(x_j)-j)\log 2+g(x_j)\log 3\)
   stays bounded, the changes of the adjusted raw clock \(p(x_j)-j\)
   are simultaneously arbitrarily large on the same pairs of depths.
3. Even without closed nullity, **all distinct sufficiently positive
   attained grades separate**. For a threshold \(G\), let
   \(\delta_G\) bound \(\log(H(x)/x)\) on component grades at least
   \(G\). It tends to zero because all future grades there are at least
   \(G\), hence all future states escape every finite set uniformly.
   On the left,
   \(0<\log(H(x_j)/(2^j a))\le\delta_G\).
   On the right, for \(x_j\ge2\), the same logarithm is at most
   \(3\delta_G\) since
   \(x_j/(x_j-1)\le(1+1/x_j)^2\) and \(H(x_j)>x_j+1\).
   For a positive difference \(D\) of two attained grades above \(G\)
   it follows that \(|D\log 3-L\log 2|\le3\delta_G\) for an integer
   \(L\). For large \(G\), \(2^L\) is a positive integer within a
   factor two of \(3^D\). The distinct integers give
   \(3\delta_G\ge 1/(2\cdot 3^D)\). Thus
   \(D\ge \log_3(1/(6\delta_G))\). No comparable minimum gap
   for large negative grades is proved here.

## Exact transfer of the changes under tripling

[PR226, one-sided tripling](https://github.com/GettysburgResearch/collatz/blob/beed887c472e693b61921034cf47f1406b1f575c/research/astra-closure-20261130/explorer_a/ONE_SIDED_TRIPLING_OF_HEREDITARY_CUTS.md)
proves the left mark transfer and tracks the missing right marks.
For an escaping left component the **whole sequence of grade changes**
transfers, including jumps where the other endpoint loses its mark.
Put \(N_j=\lfloor 2^j(3a)\rfloor\) and \(b=n_{j+1}-2n_j\).
After the first one, tails starting with zero lie in \([1/3,1/2)\),
and those starting with one lie in \([2/3,1)\). So
\(N_j=3n_j+1+b\). For \(b=1\) this equals \(T n_{j+1}\).
For \(b=0\), \(n_j\) is odd, \(N_j=2T n_j\) and
\(n_{j+1}=2n_j\). In both cases
\[
 g(N_j)=g(n_{j+1})+1,\qquad
 p(N_j)-j=p(n_{j+1})-(j+1).
\]
For a right escaping component the same two identities hold with
\(N_j+1,m_{j+1}\) **at input zeros**, by \(N_j+1=T m_{j+1}\).
There is no statement that the tripled cut inherits both marks
permanently, or that repeated tripling is available. Large jumps of
negative grades on one ordinary component are still possible under
these restrictions. The argument leaves escape and cycles open.

## Verification boundary

[Pointwise63Cuts.lean](Pointwise63Cuts.lean) is a standalone Std file.
It proves the residual dichotomy, the equivalence in the finite test
including both positive constructions, and the tripled physical
meeting and grade shift under the displayed local digit hypotheses.
It was checked with Lean 4.36.0 and warnings as errors. The four
printed axiom lists contain only standard Lean axioms. The extraction,
orders modulo powers of three, closed nullity and asymptotics are
written arguments.
