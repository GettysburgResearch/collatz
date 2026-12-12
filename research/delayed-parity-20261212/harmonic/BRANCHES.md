# Absolute convergence of the branching energy balance

**PROPOSED written theorem.** For the square test at separation one
the running changes split into a loss at odd inputs and a signed
term from the two distinct predecessors of a common output.
Both parts are absolutely summable, even before their cancellation
and with the absolute values inside the spatial and grade sums.
This gives a finite total variation bound and a precise remaining
inequality. We do not know its sign.

Use \(T(2u)=u,\ T(2u+1)=3u+2\), the trit rows \(A_n(k,y)\)
of [SQUARE](SQUARE.md) on all integer grades and positive outputs,
and put
\[
 f_n(k,y)=A_n(k,y)-A_n(k-1,y),\qquad
 \omega_x=\begin{cases}3x/(3x+1)&x\ {\rm odd},\\1&x\ {\rm even}.
                       \end{cases}
\]
Thus \(\omega_x=U_1(x)\) in the survival product of
[ENERGY](ENERGY.md). Write
\[
 \begin{split}
   e_n&=\sum_{k,y}|f_n(k,y)|^2,\\
   l_n&=\sum_{k,x}(1-\omega_x^2)|f_n(k,x)|^2,\\
   c_n&=2\sum_{k,\ x\ {\rm odd}}
              \omega_x f_n(k,3x+1) f_n(k-1,x).
 \end{split}
\]
Here \(c_n\) denotes a cross term, distinct from the mass at 4
in [CURRENT](CURRENT.md). Appending the last step gives
\[
 f_{n+1}(k,y)=f_n(k,2y)
             +\mathbf1_{y\equiv2\bmod3}\omega_x f_n(k-1,x)
                         \quad(x=(2y-1)/3\text{ when allowed}).
\]
Consequently \(e_{n+1}-e_n=c_n-l_n\).

## Theorem

Unconditionally, with the analytic input in [TAO](TAO.md),
\[
 \sum_n l_n+\sum_{n,k,\ x\ {\rm odd}}
             \big|f_n(k,3x+1) f_n(k-1,x)\big|<\infty .            \tag{1}
\]
Thus \(\sum_n|e_{n+1}-e_n|<\infty\), and
\[
 \boxed{\displaystyle
             M_1=\frac{\pi^2}{3}+\sum_n c_n-\sum_n l_n.}            \tag{2}
\]
Here \(M_1\) is the limit in [SQUARE](SQUARE.md), since a shift
of the full grade grid leaves its energy unchanged.
In particular the unconditional inequality
\(\sum_n(l_n-c_n)\le\pi^2/3\) is strict exactly in case of escape.
The needed reverse inequality remains open. The absolute convergence
does not by itself give a computable uniform time by which a
prescribed fraction of the totals is attained.

## 1. Overlap of binomial derivatives

Let \(\pi_s(a)=2^{-s}\binom sa\), set it to zero for negative
duration, and put \(D_s=\nabla\pi_s\).
For any integer delays u,v and grade shifts a,b we use
\[
 \sum_{n,k\in\mathbb Z}
       |D_{n-u}(k-a)D_{n-v}(k-b)|
       \ll \frac1{1+\sqrt{|u-v|}+|a-b-(u-v)/2|}.                 \tag{3}
\]
Indeed put \(d=|u-v|\), \(m=a-b-(u-v)/2\).
For the smaller duration \(s\ge0\), multiplying the two Gaussian
bounds of [ENERGY (4)](ENERGY.md) and summing in k costs
\[
    C(s+1)^{-1/2}(s+d+1)^{-1}
                           \exp(-c m^2/(s+d+1)).
\]
Use the narrower Gaussian for summation and the distance of
the centers for the exponential factor. The part \(s\le d\)
sums to \(O((d+1)^{-1/2}\exp(-c' m^2/(d+1)))\).
For \(s>d\) dyadic summation gives
\(O((1+\sqrt d+|m|)^{-1})\), proving (3).

For a cycle of period L and p odd departures put
\(v_*=3^p2^{-L}\) and \(\delta=p-L/2\). The survival product
over a lap is exactly \(v_*\), by telescoping with equal end states.
For the standard cycle \(v_*=3/4\). For every other positive
cycle \(\delta\ge c_0 L\) by [CURRENT §4](CURRENT.md).
We have
\[
       \sum_{r\ge0}\frac{v_*^r}{1+|m+r\delta|}\ll1                \tag{4}
\]
uniformly in real m. For nonstandard cycles keep a nearest r
as one term. The remaining terms are at most
\[
            \frac{C}{L}\left(1+\log\frac1{1-v_*}\right).           \tag{5}
\]
Indeed order the distances to zero increasingly, so the i-th
remaining distance is \(\gg i L\), and use the maximal pairing
with the decreasing weights \(v_*^{i-1}\), \(i\ge1\).
Finally \(1-v_*\ge2^{-L}\) by integrality. For the standard
cycle use its geometric decay directly.

## 2. A pair of trajectories

For an ordinary source z, nonnegative integer delay u and
integer shift a define the array
\[
 H_n(k,y)=\sum_{j\ge0} U_j(z)\mathbf1_{T^j z=y}
                         D_{n-u-j}(k-a-q_j(z)).
\]
Here \(q_j\) counts odd departures before date j. For two arrays F,G
write
\[
  {\cal C}(F,G)=\sum_{n\ge0,k,\ x\ {\rm odd}}
               |F_n(k,3x+1)G_n(k-1,x)|,\quad
  {\cal L}(F)=\sum_{n\ge0,k,y}(1-\omega_y^2)|F_n(k,y)|^2 .
\]
For any two such trajectory arrays H and J, with arbitrary
parameters,
\[
                 {\cal C}(H,J)\ll1,\qquad {\cal L}(H)\ll1.        \tag{6}
\]

For the cross sum, only pairs of **distinct states with the same
successor** need consideration. Split each trajectory into its
initial segment before any cycle, possibly infinite, and its cycle
if present. Between initial segments at most one pair of dates
can have distinct states with the same successor. Indeed a common
noncyclic successor fixes the relative dates by uniqueness of its
visits and the paths agree thereafter. If the common successor
is the first cyclic state for both, only the last dates of the
initial segments qualify. Two cyclic states never qualify because
T is injective on the union of cycles. Between one initial segment
and one cyclic segment the former must be at its last date.
The latter visits the required state once each lap. Apply (3)
for each pair, observing that the mismatch of centers in (3)
changes by \(\pm\delta\) each lap and the weight is multiplied
by \(v_*\). This gives (6) for the cross sum by (4).

For the loss, only pairs of visits of the same trajectory to
the same state occur. Fix the earlier date j. The diagonal term
and the subsequent revisits together cost at most
\[
                   C U_j(z)^2(1-\omega_{T^jz}^2)
\]
by (3)–(4), now with the two delays and shifts initially equal.
Summing telescopes since \(U_{j+1}(z)=U_j(z)\omega_{T^jz}\).
This proves (6).

## 3. Arrays supported on an octave of sources

For an auxiliary array of the form
\[
                 G_n(k,y)=\sum_a b(y,a)D_{n-u}(k-a)
\]
suppose
\[
       \sum_{y,a}|b(y,a)|\le C,\quad
       \sup_y\sum_a|b(y,a)|\le\epsilon\le1,\quad
       b(y,a)=0\quad(y>Y').
\]
By (3), \(\|G\|_2^2\ll\epsilon\) over **all three variables**
\(n,k,y\). For a trajectory array H as in §2 we claim
\[
 {\cal C}(H,G)+{\cal C}(G,H)
               \ll\sqrt\epsilon+\epsilon\log(2+Y').               \tag{7}
\]
Indeed each y in G has at most one distinct sibling in the other
array, because both must have the same successor. Different y
give different siblings. For each y and a, visits of H to that
sibling are either a singleton or a progression on a cycle.

For a singleton use the bound \(C/\sqrt{1+|u-u_H-j|}\) from (3),
where \(u_H\) is the delay of H and j is its visit date. On a
nonstandard cycle take the nearest term used in (4) and bound it
the same way, allowing j instead to be the visit date closest to
\(u-u_H\). This last choice is independent of a. The selected dates
for different y are distinct. Their total cost is
\(O(\sqrt\epsilon)\) after weighting by \(\sum_a|b(y,a)|\).
For distances at most \(1/\epsilon\) use the per-y bound
\(\epsilon\) and sum the inverse square roots, and farther out use
the total weight bound.

The remaining visits on a nonstandard cycle cost at most (5)
per coefficient. The sibling is at most \(3Y'+1\), so in that
lap some odd departure is at most \(3Y'+1\) by simply continuing
through any initial halvings. Hence \(1-v_*\gg1/(Y'+1)\).
There are at most L distinct siblings on that cycle. Their total
remainder is \(O(\epsilon\log(2+Y'))\). On the standard cycle
all visits together cost \(O(\epsilon)\). This proves (7).

## 4. Applying the estimates

Use the expansion [ENERGY (2)](ENERGY.md) after differencing.
On a dyadic octave \(Y\le x<2Y,\ Y=2^i\), set
\(r=\lfloor i/4\rfloor\). The terms \(j\ge r\), grouped once
at time r by \((q_r(x),T^r x)\), give arrays of type H in §2
with common delay \(r+1\), appropriate grade shifts, and
coefficients summable in absolute value over **all** groups and
octaves by [ENERGY §3](ENERGY.md). Thus their sum has finite
loss and absolute cross sum by (6), using the triangle inequality
for the square root of the loss.

For each \(j<r\) the contribution of the octave is an array G of
§3 with delay \(j+1\), \(\epsilon\le2^j/Y\) and
\(Y'\le(3/2)^j(2Y+1)\). Indeed one output has at most \(2^j\)
preimages, each coefficient at most \(1/Y\) in absolute value.
The initial term \(D_n(k)/y\) decomposes into the same arrays
on dyadic output octaves, this time with delay zero,
\(\epsilon=1/Y\) and \(Y'=2Y\).
Their full 2-norms are summable, so their combined loss and
absolute cross sum are finite by Cauchy–Schwarz. The right side
of (7) is also summable over these arrays, proving finiteness
of both mixed cross sums. This proves (1). All these estimates
bound sums of nonnegative majorants after the exact grouping
at time r.

Finally \(e_0=2\sum_{y\ge1}y^{-2}=\pi^2/3\). Summing the
branching update now proves (2).

[Finite controls](check_square.py) include the branching
update and its squared expansion. They do not check convergence.
