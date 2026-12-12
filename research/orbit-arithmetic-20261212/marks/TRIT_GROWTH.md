# A power bound for small radicals in the fourfold band

**PROPOSED conditional theorem.** Use the rational-point statement
of Theorem A as in RATIONAL.md, SLIDING.md and GRID.md. The trit
expansion estimate below and CUBIC_BAND.md are unconditional.
The conditional application concerns finite words, with no assumption
on initial or terminal integers.

Let \(N\) be the length of a word of positive integer exponents.
Set \(A_i=\sum_{k<i}a_k,\ M_i=3^i/2^{A_i}\), and suppose
\(\max M_i\le4\min M_i\) for \(0\le i\le N\). For fixed
\(\sigma,\epsilon>0\), the **total number** of intervals of
length at least \(\sigma N\) satisfying
\[
                       R(C_{i,j})\le C_{i,j}^{3/4-\epsilon}
\]
is
\[
               O_{\sigma,\epsilon}(N^\beta),\qquad
       \beta=\frac{\gamma}{2\gamma-1}=0.73042271\ldots,
            \qquad \gamma=\log_2 3 .                              \tag{1}
\]
The clock imposes \(1\le a_i\le3\). The spread hypothesis in (1)
is on the linear multipliers. The same bound on the real states of
an arbitrary finite positive segment is a different hypothesis.

## 1. Sharp product growth at two-child trit splits

For a finite set P of nonzero integers prime to 3 assume all members
agree modulo 3. Assume also that at each depth \(s\ge1\), among the
three lifts modulo \(3^{s+1}\) of each occupied class modulo \(3^s\),
at most two occur. For another such set Q, possibly in a different
class modulo 3, we claim
\[
                    |P Q|\ \ge\ (|P|\,|Q|)^{\gamma/2}.            \tag{2}
\]
Here \(P Q\) denotes the set of ordinary products.

Induct from the leaves of the two trees, tracking products between
a pair of occupied classes at equal depth s. Let the respective
child counts be \(a\ge b,\ c\ge d\), padding a missing child by
zero and interchanging sides to have \(bc\le ad\).
For classes \(u,v\bmod 3^s\), write the lift indices as i,j.
Their product is
\[
                  uv+3^s(vi+uj)\pmod{3^{s+1}} .
\]
Thus both rows and columns have distinct residues on distinct
children. With four products the only possible collision is either
between opposite corners or between the other two opposite corners,
since two nonzero increments in \(\mathbb F_3\) agree up to sign.
Keep the large-large and large-small products and one product on
the other row with a third residue. That third product uses a
column of size at least d. If b is zero just omit the third term.
Writing \(p=\gamma/2\), the induction needs
\[
        ((a+b)(c+d))^p\le(ac)^p+(ad)^p+(bd)^p.                   \tag{3}
\]

For the proof put \(x=b/(a+b),\ y=d/(c+d)\), so
\(0\le x\le y\le1/2\). The normalized right side
\[
           (1-x)^p\big((1-y)^p+y^p\big)+x^p y^p
\]
is concave in x. At zero it is at least one. At \(x=y\), divide
through by \((1-y)^{2p}\) and put \(t=y/(1-y)\). The required
inequality becomes
\[
                    (1+t)^{2p}\le1+t^p+t^{2p}.
\]
For \(0<t\le1\), the derivative of
\(((1+t)^{2p}-1-t^{2p})/t^p\) has the sign of
\(1-t^{2p}-(1-t)(1+t)^{2p-1}\), which is nonnegative by the
secant inequality for the concave power \(2p-1\) at \(t,1,1+t\).
The ratio is one at 1. This proves (3), hence (2).
The equal split gives equality in the local inequality.

## 2. Reduction to distinct rational pairs

Suppose (1) fails with unbounded ratio to the proposed bound.
As in SHADOWS.md §1 there is a strictly nested list with unbounded
ratio. Partition the coordinate \(i-j\) into a number of equal
pieces tending sufficiently slowly to infinity. Retain a list of
size \(m\) with \(m/N^\beta\to\infty\) and both endpoint diameters
\(o(N)\).

Use SHADOWS.md §2, which needs only \(o(N)\) diameter. In the
dependent case only one internal exponent u is possible. If its
degree d and u have a common divisor g, replace the parameter T
by \(T^g\) and divide d and u by g. As in POWERS.md, generically
there are \(d-1\) distinct roots after this reduction and
RATIONAL.md gives
\[
                  \log R(C_{i,j})\ge(1-1/d)h(z)-o(N).
\]
For clarity, taking \(T^g\) leaves precisely the same z,w and the
new parameter generates the same geometric function field as z,w
since the two new exponents are coprime. The upper height bound
for \(C_{i,j}\) in SLIDING.md now requires \(d<4\). Degree two
is impossible by the increasing hyperbola argument of POWERS.md.
Thus \(d=3,\ u=1\) or 2. Discard the finitely many exceptional
indices. Put \(v=3-u\).

By the short tuple argument in SHADOWS.md §3 we may recenter at
a tuple of span \(W=O(N/m)\) in the first half. The extreme
coefficients are rational of height \(O(W)\). Keep the far entries
of the second half as there. This retains \(\gg m\) entries as
\(W=o(m)\). The rational trajectories \(x_i,y_j\) of its §4 satisfy
\[
     u i+v j=\mathrm{const},\qquad
     u A_i+v A_j=\mathrm{const},\qquad
     x_i^u y_j^v=\mathrm{const}\ne0.                              \tag{4}
\]
Each value is a unit at 2 and 3. For each pair they satisfy
\[
        (F_{ij}(x_i)-y_j)^3=(-1)^v(27/4)(z_{ij}x_i)^u y_j^v
\]
by the multiple-root equations. The affine trajectories are
understood in increasing date.

There can be no repeated ordered pair for large N. Otherwise the
two positive gaps satisfy precisely the ratio and clock tests in
CUBIC_BAND.md by (4), and are \(o(N)\). The repeated rational values
would be fixed by those two short segments, contradicting that
obstruction. Pass to a common sign on each side. Both lists are
now separately injective by (4), still of size \(\gg m\).

Choose positive denominators \(Q_x,Q_y\) for the reduced fractions
on the respective sides. These are constant along each list.
Indeed for primes outside 2 and 3, denominator valuations are
unchanged by every affine step, and the selected values are units
at 2 and 3. The denominators have log size \(O(W)\) by the rational
coefficient bound. Define the integer numerators
\[
                       P_i=Q_x x_i,\qquad S_j=Q_y y_j.
\]
Then \(J=P_i^u S_j^v\) is one fixed nonzero integer. In binary units
put
\[
     H=\log_2\max_{i,j}(|P_i|,|S_j|).
\]
As in SHADOWS.md §4, \(H=O(W+\log N)\) and \(\log_2|J|\le3H\).
We must have \(H/\log N\to\infty\). Otherwise along a subsequence
the divisor bound there gives only \(N^{o(1)}\) possible pairs.
Thus \(H=O(N/m)=o(m)\).

## 3. A uniform upper bound with the two clocks retained

We count the triples
\[
                  (i+i',\,A_i+A_{i'},\,P_iP_{i'}).               \tag{5}
\]
There are \(O(N)\) choices for the first two entries, since the
second differs from \(\gamma(i+i')\) by a bounded amount. We
claim there are \(O(1)\) products for each choice. By (4) the
first two entries also fix \(j+j'\) and \(A_j+A_{j'}\), and
products on either side determine those on the other. Use the
side attaining H, denoting its selected dates by t, its trajectory
by X, its integer numerators by U and its denominator by Q.

Fix one reference product in the class and take all distinct ratios
r of products to it, omitting 1. Write \(r=a/b>0\) in lowest terms.
All prime divisors of \(ab\) divide J. Put \(D_r=|a-b|\),
\(H_r=\max(a,b)\le2^{2H}\). For every such ratio
\[
             Q\mid a-b,\qquad
             \log_2(H_r Q/D_r)\ge H/3                             \tag{6}
\]
for large N. Indeed the affine step on numerators reads
\(2^{a_t}U_{t+1}=3U_t+Q\), also at intermediate dates by
affine propagation. Alternatively, use the composed affine identity
directly between selected dates. Since \(Q\) is prime to six,
matching both clocks gives equal products modulo Q. Reduction
preserves the congruence because each numerator is coprime to Q.

If \(Q\ge2^{H/2}\) this proves (6). Otherwise at least one
\(|X_t|\ge2^{H/2}\), and \(X_t/M_t\) differs between dates by
\(O(N)\), taking the original \(M_0=1\). Matching both clocks
cancels the M factors exactly. Hence
\(D_r/H_r\ll N\,2^{-H/2}\), proving (6). Also \(\log_2 Q\le H\)
for large N, since the values \(X_t/M_t\) have successive
differences bounded below by a positive constant in increasing
date and there are unboundedly many dates.

Apply the product of marked lines in GRID.md §2 to 32 such ratios
with tolerance \(1/100\). Off the fixed exceptional set, the
truncated count is bounded by
\[
             \log_2 |J|+\log_2 Q+\sum_r\log_2(D_r/Q)+O(1).
\]
This uses (6) to count primes of Q once in the differences.
The log canonical height is \(\sum_r\log_2 H_r+O(1)\).
Consequently \(32H/3\le 4H+(64/100)H+O(1)\), impossible for
large H. As in GRID.md, the exceptional set cannot contain the
whole Cartesian power of a set of unbounded size. This proves
the claim, and therefore the number of (5) is \(O(N)\).

## 4. Calendars and the lower bound

Remove dates i fewer than \(h=\lceil2H\rceil+4\) steps after the
least selected date. This costs \(O(H)=o(m)\) entries and leaves
a past of h steps throughout which \(Q_x x_k\) is a unit at 3.
Indeed propagation forwards from the least selected date preserves
that property.

Let \(m_*=\min_k M_k\), \(\xi_k=\log_2(M_k/m_*)\).
We have \(0\le\xi_k<2\) since a ratio exactly four is impossible
by unique factorization. Take \(c_k=2\) for \(\xi_k<1\), otherwise
\(c_k=1\), and put \(Y_k=c_kQ_x x_k\). In normalized coordinates
\[
       2^{b_k}Y_{k+1}=3Y_k+c_kQ_x,\qquad
           b_k=\lfloor \{\xi_k\}+\gamma\rfloor\in\{1,2\}.
\]
Each past calendar of h windings is fixed on a phase interval.
Indeed \(\sum_{k=i-l}^{i-1} b_k=\lceil l\gamma-\{\xi_i\}\rceil\)
for \(1\le l\le h\). Partition \([0,2)\) at 1 and at the lifted
fractional cuts for these h sums. There are at most \(2(h+1)\)
disjoint intervals with constant calendar and constant present
\(c_i\), using the indicated half-open convention.

Inside one interval the last trit of \(Y_i\) determines \(c_{i-1}\)
because \(Q_x\) is prime to 3. Continuing backwards, a fixed residue
modulo \(3^s\) determines the last s tags. Lifting to \(3^{s+1}\)
leaves at most two possibilities, since the three possible next
residues at the earlier date must exclude zero. This uses the
invertibility of the powers of two. The same assertion holds for
\(P_i=Y_i/c_i\), as \(c_i\) is fixed. Depth h already separates
the integers \(P_i\) by their size. All deeper lifts are thus
singletons. Keep a common nonzero trit modulo 3 inside each interval,
losing at most half of its members. This first restriction is needed
because multiplication modulo 3 has only two unit classes.

If the retained cell sizes are \(m_c\), (2) supplies at least
\(m_c^\gamma\) products per cell. Products taken within different
cells give **disjoint triples** (5). The first two entries fix the
sum of the two real phases \(\xi_i+\xi_{i'}\), whose mean belongs
to the cell in question. Jensen's inequality now gives
\[
        N\gg\sum_c m_c^\gamma
               \gg m^\gamma/H^{\gamma-1}
               \gg m^{2\gamma-1}/N^{\gamma-1}.
\]
This contradicts \(m/N^\beta\to\infty\), proving (1).

## Checks and scope

Run in this directory with Lean 4.36.0
~~~sh
lean -DwarningAsError=true TritGrowth.lean
python -B check_trit_growth.py
~~~
The Lean file proves (3) at the sharp exponent, including the
calculus inequality, and proves the cardinality bound for the
inductive split-count certificate. The identification of the
certificate with a trit tree, arithmetic and asymptotics are
written proofs. The script checks 252 finite product-tree counts
and seven calendar partitions.

This concerns intervals with large radical loss. No lower bound
forcing such intervals on a hypothetical cycle or escape is known
from this argument.
