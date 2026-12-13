# How much of one unbounded component can stay synchronized?

**PROPOSED written theorem.** This gives upper bounds on individual
ordinary families within a hypothetical escaping component. A family
synchronized in both the number of steps and the number of odd
departures has small reciprocal mass compared with the entire
component when the latter is large relative to its minimum.
The same saving applies to the largest ternary increment due to
that component and to its contribution to [SQUARE](SQUARE.md).
[TARGET](TARGET.md) gives the corresponding bounds at every ordinary
nonperiodic target, including in the standard component. These
estimates leave open the existence of an escaping component.

Use \(T(2u)=u,\ T(2u+1)=3u+2\). Let C be the component of a
positive escaping trajectory, consisting of all positive integers
whose trajectories meet it, possibly at different dates. Put
\[
 m=\min C,\qquad d=d(C),\qquad L=\nu\bar U_C,\qquad
 g(x)=U(x)/x,\quad H(x)=1/g(x).
\]
Here d is logarithmic density, \(\nu=\log2-\tfrac12\log3\),
and \(U(x)\) is the product of \(3v/(3v+1)\) over odd departures
from v on the whole forward trajectory. We have
\[
           1/m\ll L\asymp d,\qquad
           L=\sum_{x\in C} D(x)U(x),\qquad
           D(x)=\frac{3\mathbf1_{x\equiv2\bmod3}-1}{2x}
\]
with increasing x, by [TRIT](TRIT.md) and [TAO](TAO.md).
For the lower bound one may use the unit \(Tm\) if m is
divisible by three, since the minimum is odd.

Take an exponent \(\eta\) from [FLOOR §1](../slopes/FLOOR.md).
The elementary choice permits **any** \(0<\eta<1-H_2(\log_3 2)\)
and requires only [TAO](TAO.md) as analytic input here.
The stronger inputs specified in FLOOR permit \(\eta=0.06500\).
The implicit constants can depend on the choice.

## 1. Results

Let \(q_j(x)\) count odd departures before date j. For each \(z\in C\)
we have
\[
 \boxed{\displaystyle
 \sum_{\substack{x\in C:\ \exists j\ge0,\ T^jx=T^jz\\
                                 q_j(x)=q_j(z)}}\frac1x
                   \ll d\,(md)^{-\eta}.}                         \tag{1}
\]
In this sum both equalities must hold at the **same** j,
which can vary with x. The bound includes every individual
\(A_n(k,y)\) of [ENERGY](ENERGY.md) with \(y\in C\), since
its summands are at most \(1/x\) and all starts in the cell
are synchronized. The two largest limiting absolute increments
in [INCREMENTS](INCREMENTS.md) restricted to this component,
at a common shortcut date or a common odd depth, are each
\(\ll d(md)^{-\eta}\). In each case the sum of their signed
coefficients is L. Thus at least \(\gg(md)^\eta\) distinct
classes are needed to carry even half this signed mass.

Let \(M_h(C)\) denote the contribution from this component in
[SQUARE (6)](SQUARE.md) after removing the source cutoff.
For all positive integers h,
\[
 \boxed{\displaystyle
 (1-3^{-h})\sum_{x\in C}g(x)^2
        \le M_h(C)\ll h d^2\min\{1,h(md)^{-\eta}\}.}              \tag{2}
\]
By [SQUARE](SQUARE.md), \(M_h(C)/h\to4L^2\) for fixed C as h
increases. Formula (2) quantifies an obstruction to reaching this
size at short separations. For example, on any sequence of
components with \(md\to\infty\), all \(h=o((md)^\eta)\) have
\(M_h(C)=o(hL^2)\). We do not assume or establish that such
a sequence exists.

The mechanism is a width restriction on the possible ordinary
representatives of each synchronization class, followed by an
estimate on the heat kernel in a height strip. Applying an
ordinary count separately in a full octave of each representative
would miss the factor depending on \(md\).

[PR215, signed reciprocal heat](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase6/SIGNED_RECIPROCAL_HEAT.md)
previously expressed the complete \(1/x\) rows on these clocks
as a binomial convolution with an absolutely summable signed
source. Its physical clock has the opposite sign from t below.
Here the survival product gives a different weighting. The
width argument gives the quantitative saving in (1) and (2).

## 2. The width restriction

Fix \(\beta\) as in [FLOOR §1](../slopes/FLOOR.md), close enough
to \(\alpha=\log_3 2\) from below that \(\beta>11/20\).
Write \(\gamma=\log2-\beta\log3>0\). Define
\[
 {\cal R}=\{z\in C:q_j(z)\ge\beta j\text{ for every }j\ge1\}.
\]
Every start in C has a first global maximum of
\(B_j=\beta j-q_j\), because on escape
\(q_j-\alpha j\to+\infty\) by [CURRENT (7)](CURRENT.md).
The state z at that maximum lies in \({\cal R}\).
The corresponding initial path belongs to the strict record
cell of [FLOOR §2](../slopes/FLOOR.md), meaning that every
nonempty suffix has odd fraction below \(\beta\). Conversely
each such path to a z in \({\cal R}\) gives that first maximum.
We need the bound
\[
                    \sum_{z\in{\cal R}}1/z\ll d.                  \tag{3}
\]
This is the bounded-multiplicity argument of
[PR231, RECORD_CONES §6](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md)
with the lower bound of [TAO §4](TAO.md). Indeed each z is odd,
so \(u=Tz\) is a unit modulo three and \(u\le2z\). For the
integer score \(11j-20q_j\) the future from z has maximum zero,
and the future from u has maximum at most 9. The strict record
cone at u for this integer score has lower logarithmic density
\(\gg1/u\) by the proof in TAO. These cones overlap at most ten
times, since after the first selected record, later such records
strictly increase the integer score by at most nine in total.
The map from z to u is injective on odds. Compare the sum of the
densities for any finite list to \(10d\) and exhaust the list.

For a fixed \(x\in C\), assign each site v on its trajectory to
the first global maximum starting there. If this occurs i steps
later at z, then
\[
   v=\frac{2^i}{3^{q_i(v)}}U_i(v)z\gg e^{\gamma i} z .
\]
Here \(U_i\) is the survival product up to that date, uniformly
bounded below by [TRIT §2](TRIT.md). Since the path is simple,
for fixed z each i occurs at most once. Summing over i and
using (3) gives
\[
       \sum_{j\ge0}\frac1{T^j x}\ll d,\qquad 1-U(x)\ll d .         \tag{4}
\]
In particular all starts of a given H lie in the real interval
\([H-C_0dH,H]\), with an absolute constant \(C_0\). This also
holds when those starts have very large times to a first meeting.

## 3. Two clocks and their signed array

Choose an anchor \(v\in C\), and define labels \(\ell(x)=(t,a)\)
by the eventual equalities
\[
             T^j x=T^{j+t}v,\qquad q_j(x)=q_{j+t}(v)+a.
\]
They exist by coalescence and are unique by simplicity. We have
\[
       H(x)=H(t,a):=H(v)\,2^{-t}3^{-a}.                           \tag{5}
\]
This follows from \(g(x)=3^{q_j(x)}2^{-j}g(T^j x)\).
Thus equal H and equal labels are equivalent by unique
factorization. They give exactly the classes in (1).

For each integer pair write
\[
 G(t,a)=\sum_{\ell(x)=(t,a)}g(x),\qquad
 P(t,a)=\sum_{\ell(x)=(t,a)}D(x)U(x).
\]
These are finite sums because \(x\le H(t,a)\). First consider
the positive mass of the roots
\[
                 W(t,a)=\sum_{\substack{z\in{\cal R}\\
                                   \ell(z)=(t,a)}}1/z .
\]
For a nonempty class \(H=H(t,a)\ge m,\ z\gg H\).
The translated-interval estimate [FLOOR (3)](../slopes/FLOOR.md)
applied to the interval in (4) bounds the number of its roots by
\(O((1+dH)^{1-\eta})=O((dH)^{1-\eta})\), since \(md\gg1\).
Therefore
\[
        W(t,a)\ll d(md)^{-\eta}(H/m)^{-\eta}
                            \mathbf1_{H\ge m},\qquad
                  \sum_{t,a} W(t,a)\ll d .                       \tag{6}
\]
In particular on any strip \(s\le\log H<s+1\), at a fixed t or
at a fixed a, only a bounded number of labels are possible.

For every \(B>0\),
\[
 |P(t,a)|\ \le C_B\sum_{j\ge0,\ 0\le q\le j}
                     (1+j)^{-B} W(t+j,a-q).                      \tag{7}
\]
Indeed a strict cell of duration j and grade q ending at a root z
has all labels equal to \((t_z-j,a_z+q)\). There
\(U(x)/x=U(z)/(zR)\), \(R=2^j3^{-q}\), so its signed contribution
is bounded by \(C_B(1+j)^{-B}/z\) by
[FLOOR (5)](../slopes/FLOOR.md). That estimate also holds on any
subinterval of a cell, by its proof using complete binary periods
or TAO on subintervals of the enclosing interval. Consequently
(7) holds as well for arbitrary common cutoffs on the sources.
With \(B>3\), dominated convergence by individual cells gives
sum-norm convergence to P on removing the cutoff.
Equations (6)–(7) imply
\[
 \begin{aligned}
        \|P\|_1&\ll d,\qquad\sum_{t,a}P(t,a)=L,\\
        \sup_t\sum_a|P(t,a)|+\sup_a\sum_t|P(t,a)|
                          &\ll d(md)^{-\eta}.                     \tag{8}
 \end{aligned}
\]
Indeed each coordinate line has boundedly many labels per
unit-height strip in (6), and those strip bounds sum geometrically.

Equal t labels give precisely synchronization at a common raw date.
For odd starts, equal a labels give synchronization at a common
odd depth. In fact on the anchor tail, a point with index i
has been reached after exactly \(q_i(v)+a\) odd departures from
the given start, and the next common odd state can always be used.
Removing leading halvings preserves a. Thus summing P over t
for a fixed a gives the coefficient of that odd class in
[INCREMENTS (7)](INCREMENTS.md), by grouping \(x=2^r u\) with
u odd as in its §1. The grouping is legitimate also on this class,
since membership can be tested from \((q_j,T^j x)\) at any date j,
and the same one-trit comparison applies. This proves the
increment assertions from (8).

## 4. Heat propagation and the largest fibre

Predecessors give the exact recurrence
\[
 G(t,a)=\tfrac12[G(t+1,a)+G(t+1,a-1)]+P(t+1,a-1).
\]
The even predecessor doubles its input and contributes half
of g. The odd predecessor, when present, contributes three halves
and increments the second label by one. For fixed \(t,a\) iteration
gives
\[
 G(t,a)=\sum_{j\ge0}\sum_{q=0}^j
              \pi_j(q)P(t+j+1,a-q-1),\qquad
            \pi_j(q)=2^{-j}\binom jq.                             \tag{9}
\]
To see the vanishing of the boundary term, \(0\le G\le1\)
since there are at most H integers through H. For
\(Q_j\sim{\rm Bin}(j,1/2)\) the height at
\((t+j,a-Q_j)\) equals \(H(t,a)\,3^{Q_j}2^{-j}\), tending
to zero in probability. Below m the array vanishes.

For arbitrary integer translates \(u,b\) the convolution
\[
                \sum_{j,q}\pi_j(q)W(u+j,b-q)
                                \ll d(md)^{-\eta}                \tag{10}
\]
is uniform in the translation. Indeed the logarithmic height is
\(\log H(u,b)-j\log2+q\log3\). The total binomial mass in *any*
strip of width one in this variable, summed over j, is bounded
absolutely by [FLOOR §2](../slopes/FLOOR.md). Use (6) on
successive strips starting at \(\log m\), and sum geometrically.
Now apply (7) inside (9) and use (10) at each translate.
It gives \(\|G\|_\infty\ll d(md)^{-\eta}\), proving (1)
since \(U(x)\gg1\).

## 5. Quadratic energy and the integer restriction

There is an intrinsic expression for the fixed-separation
coefficient of this component,
\[
             M_h(C)=\sum_{t,a}|G(t,a+h)-G(t,a)|^2.                \tag{11}
\]
Indeed in (9) substitute \(s=-t-1,\ k=a-1\). After differencing,
the resulting vector on s and k is precisely the one in
[SQUARE (6)](SQUARE.md), with all sources included. Passage from
finite sources holds in 2-norm by (8), its cutoff convergence
and the single-source squared bound \(4h\) of SQUARE (3).
In particular \(M_h(C)\le4h\|P\|_1^2\ll h d^2\).

For an additional bound let \(G_t=G(t,\cdot)\). These rows are in
sum norm by (8)–(9), with
\(\|G_t\|_1\le\sum_{u>t}\|P(u,\cdot)\|_1\), hence vanish in
2-norm as \(t\to+\infty\). For \(\tau f(a)=f(a-1)\) put
\(K=(I+\tau)/2\). The recurrence gives
\[
 \begin{aligned}
 \tfrac14\|(I-\tau)G_{t+1}\|_2^2
   &=\|G_{t+1}\|_2^2-\|KG_{t+1}\|_2^2\\
   &\le\|G_{t+1}\|_2^2-\|G_t\|_2^2
                              +2\|G\|_\infty\|P(t+1,\cdot)\|_1.
 \end{aligned}
\]
Sum over t, dropping the nonpositive term at the lower endpoint
and taking the upper endpoint to infinity. This yields
\(M_1(C)\le8\|G\|_\infty\|P\|_1\).
By telescoping h shifts, \(M_h(C)\le h^2 M_1(C)\).
Together these prove the upper bounds of (2).

Finally at fixed t put \(N(a)=H(t,a)G(t,a)\), the nonnegative
integer number of starts at that label. Since every integer r
satisfies \(r^2\ge r\), one has
\[
 |G(t,a+h)-G(t,a)|^2
     \ge H(t,a)^{-2}\big(N(a)-3^hN(a+h)\big).
\]
Summing gives the lower bound in (2), since
\(H(t,a+h)=3^{-h}H(t,a)\) and
\(\sum_{t,a} N(a)H(t,a)^{-2}=\sum_{x\in C} g(x)^2<\infty\).
The same integer argument applied before taking any limit gives
\[
 \sum_{k\in\mathbb Z,\ y\ge1}|A_n(k+h,y)-A_n(k,y)|^2
              \ge (1-3^{-h})\sum_{x\ge1}U_n(x)^2/x^2 .
\]
Here all outputs are retained, including representatives outside
the least positive trit grid.

[Finite controls](check_fibres.py) check the corrected-height
labels on stopped inverse trees, the predecessor recurrence
and integer inequality. They do not verify the asymptotic claims.
