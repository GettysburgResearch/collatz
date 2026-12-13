# No bounded-degree equations at almost all tuples of shifts

**Proposed written theorem.** This removes the affine-plane
exception of [MULTICOLUMN](MULTICOLUMN.md) at the price of an
exceptional set of shifts of density zero. It applies to any
fixed number of columns, including sums with arbitrary coefficients.
For a specified tuple of shifts the plane test in MULTICOLUMN
is a different assertion. Here we need no Subspace Theorem,
numerical irrationality bound or December 11 preprint. We use
compactness of probability measures on a compact metric space,
Poincaré recurrence and the pointwise ergodic theorem.

## 1. Statement

Take a primitive positive odd cycle with least odd period p and
minimum \(s\to\infty\), written \(2^{a_i}x_{i+1}=3x_i+1\).
Fix \(C>1\), integers \(m\ge2\) and \(D\ge1\).
For \(h=(0,h_2,\ldots,h_m)\) modulo p let \(A(h)\) be the
largest number of dates i at which
\[
       x_{i+h_j}\le Cs\quad(1\le j\le m),\qquad
       F(x_i,x_{i+h_2},\ldots,x_{i+h_m})=0
\]
for a single nonzero complex polynomial F of degree at most D.
The coefficients can be chosen afresh for each cycle and h.
Then
\[
         \boxed{\displaystyle
                    \sum_{h_2,\ldots,h_m\bmod p} A(h)=o(p^m).}     \tag{1}
\]
Equivalently, for every fixed positive \(\epsilon\), only
\(o(p^{m-1})\) tuples permit even one such equation on
\(\epsilon p\) dates. For cycles with \(o(p)\) states above
\(Cs\), the size tests may be dropped at a cost of \(o(p)\)
dates per tuple. In particular under the usual sparse fourfold
hypothesis, for almost all pairs of shifts h,k the three
columns \(x_i,x_{i+h},x_{i+k}\) satisfy no affine plane equation
on a positive fraction of the lap. This includes equations
chosen after seeing the cycle.

In fact take m arbitrary positive odd paths of length N with
states \(x_{j,i}\), \(0\le i<N\), and \(x_{j,i}\ge s_j\)
throughout each path. The only assumptions as \(N\to\infty\)
are that all \(s_j\to\infty\) and the ordinary odd recurrence
holds on each path. Use cyclic indices modulo N just to form
the tuples, test \(x_{j,i+h_j}\le C s_j\), and replace p by N
in (1). The assertion still holds. The paths may coincide or
differ, with arbitrary relative sizes of their lower bounds.
For the cycle application \(p\to\infty\) follows already from
\(s\to\infty\), since a bounded period gives bounded total
clock by multiplying the steps, hence only finitely many
words, each with at most one fixed point.

## 2. Recurrent short words force a deficit in the span of centers

Work in the path version. Suppose (1) fails along a sequence.
For each h mark a set of dates satisfying its tests so the
total number of marks over all h is at least \(\epsilon N^m\)
for fixed \(\epsilon>0\). Write \(X(i,h)\) for the tuple
of **unscaled integer** states. For each h keep a largest
class of marked dates on which, for each j, the quantity
\[
               \log_2 \frac{x_{j,i+h_j}/s_j}{x_{1,i}/s_1}
\]
lies in a fixed interval of length \(1/3\) from a partition
of the bounded range. This retains a positive fraction of
all marks. For any fixed t, a transition of length t between
two retained marks on one h, with no path wrapping, has
the **same total binary clock a in all m columns** for
large N. Indeed the log ratio change is the integer difference
of the clocks up to \(O(t/\min_j s_j)\) by the step formula,
and has magnitude at most \(1/3\). The clocks are bounded
for fixed t by comparing endpoints in the test ranges.
Thus there are finitely many possible patterns of the m words
for that t. Each pattern acts on the tuple by a homothety
\[
       T(X)=2^{-a}(3^t X+B),\qquad
        U=\frac{B}{2^a-3^t},\qquad
        B_j=\sum_{l=0}^{t-1}3^{t-1-l}2^{a_{j,[0,l)}} ,             \tag{2}
\]
where \(a_{j,[0,l)}\) is the clock of the first l steps of
word j. The center U is rational. The multiplier \(3^t2^{-a}\)
for \(t\ge1\) is positive and different from one.

We adapt the evaluation-span argument of MULTICOLUMN §2
to the average over h. Take the vector of all monomials in
m variables of degree at most D, including 1. On each h take
the rational span of these vectors evaluated at its marked
tuples. It is proper, since a nonzero complex polynomial
vanishes on them and the vectors are rational.
Pass to a subsequence and subsets of the marks, retaining
positive density among the \(N^m\) possible positions, such
that the maximum rank over h is as small as possible, say r.
The minimum exists since the ranks are bounded integers.
Any further family of subsets with rank less than r on
every h has only \(o(N^m)\) marks, by minimality even along
subsequences.

Fix t and one possible nonwrapping pattern in (2). On each h
take the first marks of transitions of this pattern between
marks, at distance t. The total number of such first marks
on those h where their span has rank less than r is \(o(N^m)\)
by the preceding paragraph. On every other h their span equals
the full marked span on h. Thus, apart from \(o(N^m)\) positions,
a transition between marks of this pattern preserves the
following proper algebraic set \(V_h\), in the sense
\(T(V_h)\subset V_h\). Take \(V_h\) to be the common zero
set over \(\mathbb C\) of all polynomials of degree at most
D vanishing at the marked tuples on h. Indeed pullback by T
preserves the degree bound and gives a polynomial vanishing
on the first points of this pattern, hence on every marked
point by equality of spans.

For any fixed integer K this works simultaneously for all
\(1\le t\le K\), except for \(o(N^m)\) first positions in
total. There are finitely many patterns and the positions with
any wrap cost only \(O_m(KN^{m-1})\). At a remaining marked
position consider all the transitions to marks in these K
future dates. Their centers in (2) lie in a **proper rational
affine hyperplane**. To prove this, for any such center U
and every \(X\in V_h\), iteration of T forces the whole line
\(U+z(X-U)\) into \(V_h\) by polynomial vanishing at infinitely
many parameters. In particular reflection about U preserves
\(V_h\). Two reflections give translation by twice the
difference of the centers, hence by any complex multiple of
this difference by iteration and polynomial vanishing again.
If the centers spanned the whole affine space, the nonempty
\(V_h\) would be the whole space, a contradiction. Rationality
of the centers then gives the asserted rational hyperplane.

## 3. Passing to an invariant law of independent columns

Choose \(I_1,\ldots,I_m\) independently and uniformly modulo N.
This samples exactly the uniform position \((i,h)\) by
\(i=I_1,\ h_j=I_j-I_1\). Observe simultaneously at dates
\(l\ge0\) the following data, using cyclic indices.

* In column j, observe \(z_{j,l}=s_j/x_{j,I_j+l}\in[0,1]\)
  and the exponent \(a_{j,l}\) of the step at that position.
  At the artificial wrap step choose any exponent, say 1.
* Observe whether the position \((i+l,h)\) is marked.

This law is stationary under the common forward shift. The
marks may depend on all columns. Before conditioning on any
marks the column processes are independent. Regard the
exponents as taking values in the positive integers with the
point at infinity adjoined. The product space of the data
is compact metrizable, so pass to a weak limit. Stationarity
persists by continuity, as does independence of the column
processes by testing products of continuous functions of the
individual columns. The event of a mark at zero still has
positive probability and requires every \(z_{j,0}\ge 1/C\).

Almost surely on \(\{z_{j,l}>0\}\) the limiting relation is
\[
            a_{j,l}<\infty,\qquad
            z_{j,l+1}=2^{a_{j,l}}z_{j,l}/3>0 .                    \tag{3}
\]
Indeed outside a wrap, of probability \(1/N\), the exact
relation is \(z_{j,l+1}=2^{a_{j,l}}z_{j,l}/(3+z_{j,l}/s_j)\).
Where \(z_{j,l}\) is bounded below by a positive constant,
\(z_{j,l+1}\le1\) bounds the exponent, and the relation
converges uniformly to (3). Exhaust by such lower bounds
and take all countably many l,j. In particular on a mark
at zero the exponents at every finite forward time in all
columns are finite.

By §2, almost surely on this mark, **every** return to a
mark has a common total clock, and the centers for all such
returns lie in one proper rational affine hyperplane.
Indeed for a fixed K any violation for returns through K
is witnessed by finite values of the exponents and marks,
hence by a cylinder set both open and closed. Each violating
cylinder has limiting probability zero by §2. There are only
countably many and we can take all K. Full affine span of
even infinitely many centers would be witnessed by a finite
subset, proving the claim for all returns. We do not need
a uniform coefficient bound on this hyperplane.

## 4. The normalized carries have no rational dependence

For each j let
\[
                     b_j=\lim_{t\to\infty}
                                  \frac1t\sum_{l<t} z_{j,l}.
\]
This exists almost surely by the pointwise ergodic theorem,
is shift invariant, and is positive almost surely on
\(\{z_{j,0}>0\}\). For the last assertion its integral on
the invariant event \(b_j=0\) equals the integral there of
\(z_{j,0}\), which is nonnegative.

By Poincaré recurrence, almost every mark at zero has returns
at unbounded times t. Use (3) on a return to rewrite (2) as
\[
      \frac{B_j}{t3^t}=\frac1{3z_{j,0}}\frac1t\sum_{l<t}z_{j,l},
       \qquad \frac{2^a}{3^t}=\frac{z_{j,t}}{z_{j,0}}\le C .
\]
For a rational hyperplane of centers write
\(\sum c_j U_j=d\), with rational \(c_j,d\) and some
\(c_j\ne0\). Multiply by \((2^a-3^t)/(t3^t)\) and let t
tend to infinity along returns. This gives
\[
                        \sum_j c_j b_j/z_{j,0}=0 .                 \tag{4}
\]

But for each column, conditional just on \(z_{j,0}>0\),
\(b_j/z_{j,0}\) has **no atoms**. Indeed this conditioning
event is invariant up to null sets by (3) and stationarity.
The fractional part of \(\log_2(b_j/z_{j,0})\) under the
conditional stationary law shifts by the irrational
\(\log_2 3\) modulo one by (3). A probability invariant under
this rotation has no atoms, since each would have infinitely
many distinct translates of equal mass. Hence the ratio itself
has no atoms either.

Under conditioning only on positivity in all columns the
ratios are independent, since both the variables and the
individual conditioning events are columnwise. Each fixed
nontrivial relation (4) therefore has probability zero.
The rational coefficient vectors form a countable set, so
their union still has probability zero. This contradicts
the positive probability of a mark at zero, proving (1).

The argument does not condition on the mark when invoking
independence. It gives a qualitative average over arbitrary
tuples of shifts and leaves open the behavior at a prescribed
exceptional tuple.

## 5. A necessary condition at prescribed shifts

For the cycle version suppose we have **specified** shifts
\(0=h_1,h_2,\ldots,h_m\) with signed integer representatives
satisfying \(|h_j|=o(s)\). This size condition holds for all
shifts if \(p=o(s)\). Suppose the phases of \(h_j\log_2 3\)
modulo one tend to \(\theta_j\) and
\[
          2^{\theta_1},\ldots,2^{\theta_m}
                    \text{ are linearly independent over }\mathbb Q .
                                                                    \tag{5}
\]
Changing a lift of a phase by an integer does not affect (5).
For example it holds for distinct rational phases. On taking
representatives in \([0,1)\) and a common denominator q, these
are distinct powers of \(2^{1/q}\) with exponents below q.
Use Eisenstein at 2 on \(T^q-2\). In particular equally spaced
shifts \(h_j=(j-1)p/m\) satisfy this condition on subsequences
with \(p=o(s)\), \(m\mid p\) and \(\sum a_i\) in a fixed
invertible residue class modulo m, by the cycle product formula.

Suppose along a subsequence \(A(h)\ge\epsilon p\) with
\(\epsilon>0\). Look at the reciprocal process \(s/x_{i+l}\)
at a uniform date i. In some subsequential stationary limit
of the joint shifted columns, with **positive probability**
the individual time averages \(b_1,\ldots,b_m\) are all
positive and **no single value occurs more than \(m-2\)
times** among them.

In particular for two columns the proposed hits are impossible.
For three they require a limiting one-column law whose time
average takes at least three distinct values in its support.
For all m they are impossible if every limiting one-column
law is ergodic. More generally, it suffices that the local
reciprocal means concentrate around the lap mean, in the sense
\[
   \lim_{T\to\infty}\limsup_{s\to\infty}
    \frac1p\sum_i\left|
     \frac1T\sum_{l<T}\frac{s}{x_{i+l}}
                   -\frac1p\sum_j\frac{s}{x_j}\right|=0 .          \tag{6}
\]
Indeed at each fixed T both averages pass to the subsequential
limit, and then bounded convergence and the ergodic theorem
give constant time average under that law. All shifted columns
have that same marginal law. Condition (6) is an extra
hypothesis here.

To prove the necessary condition use §§2–3 on the single
shift tuple. Minimize the evaluation rank on positive-density
subsets of its dates along subsequences as there. All the
estimates on exceptional first positions now read \(o(p)\).
Take the stationary limit at uniform i, retaining the mark
indicator and exponents as before. Independence of columns
is unavailable, but it was only used in the last part of §4.
At a mark at zero, almost surely the m numbers \(1/z_{j,0}\)
are rationally linearly independent. Indeed the product formula
on the signed shifts gives
\[
                  \frac{z_{1,0}}{z_{j,0}}\in 2^{\theta_j}2^\mathbb Z
\]
in the limit because the log corrections are \(O(|h_j|/s)\)
and the marked endpoints have bounded ratios. Use (5).

The return centers almost surely have affine span of dimension
at most \(m-2\) on this mark. We already know from §3 that
their span is proper. If the dimension were \(m-1\), a fixed
finite record of marks and words could witness centers spanning
a fixed rational hyperplane with positive probability. For the
corresponding records on finite cycles, outside the negligible
exception of §2, the marked tuple belongs to that very hyperplane.
In fact the set \(V_h\) is invariant under all translations
parallel to it, and contains the line from a center through
each marked point. Any point outside the hyperplane would
therefore make \(V_h\) the entire space. Divide the resulting
fixed rational affine equation by s and pass to the limit
on this cylinder. The reciprocals \(1/z_{j,0}\) are bounded
and continuous on the marked range, so this gives a nontrivial
rational homogeneous relation there, a contradiction.

By the carry limit of §4 the vector \((b_j/z_{j,0})_j\)
lies in the real direction space of that affine span. Indeed
each rational affine equation on the centers gives its
homogeneous version on this vector by (4). The direction
space has a rational basis of size at most \(m-2\), so the
rational linear rank of the **entries** of the vector is at
most \(m-2\). On the mark each \(b_j\) is positive almost
surely. Any collection of coordinates sharing the same \(b_j\)
gives rationally independent entries by (5) and the ratio
formula above. Its size is therefore at most \(m-2\), as
claimed.
