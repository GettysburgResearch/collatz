# Weak convergence on the ternary diagonal would settle the full conjecture

**PROPOSED written theorem.** Let \((R,Z)\) be the real and
ternary stationary pair for the fair affine maps \(x/2,(3x+1)/2\).
Use the pointwise density f from
[the real density theorem](../arithmetic/DENSITY.md).
For each positive odd integer y, use the conditional distribution
\(\tau_y\) of \(W=y-Z\) at \(R=y\), with the precise choice
of all cylinder values specified in §1. Define probabilities
\[
       \tau=\sum_{y>0\ \mathrm{odd}}2f(y)\tau_y,\qquad
       V_j=\mathcal L_\tau\left(4^j W/3^j\mid W\in3^j\mathbb Z_3\right)
             \quad(j\ge0).                                       \tag{1}
\]
The conditioning event has probability exactly \(3^{-j}\).
No orbit labels enter the definition (1).

We propose the equivalence of the following assertions.

* Every positive integer reaches 1.
* \(V_j\) converges in total variation.
* \(V_j\) converges weakly, equivalently it converges on every
  **fixed finite ternary grid**.

A weaker condition also suffices. Write \(V_j^{[l]}\) for reduction
modulo \(3^l\), and let TV be the supremum over events, equal to
half the sum norm on this grid. It suffices that for each fixed
positive integer l,
\[
      \liminf_{N\to\infty}\frac1N
        \sum_{j=0}^{N-1}\operatorname{TV}
                 (V_{j+1}^{[l]},V_j^{[l]})=0.                     \tag{A}
\]
Different grids may use different subsequences of cutoffs.
A single positive counterexample would give a positive lower
bound on one fixed grid by §3.

In fact, assuming any positive counterexample, the set of weak
limit points of \(V_j\) is uncountable. Even a weakly convergent
subsequence cannot use a set of indices of upper density greater
than \(\log_2 3-1\). If a nonstandard positive cycle exists, that
upper density must be zero.

The key external input beyond the real density and its
[diagonal use](../arithmetic/DIAGONAL.md) is
[the conditional singularity result, §6](../symbolic/Symbolic63Singular.md).
For each fixed y we use the mutual singularity of its
distinct dyadic translates \((2^t)_*\tau_y\). Throughout,
\((a)_*\) denotes pushforward by **multiplication** by a.
We need no disjointness assumption for arbitrary pairs of
3-adic units. We do not prove weak convergence.

## 1. The cylinder values

Take a word \(e_1,\ldots,e_l\) of positive gaps from the outside
in, write \(s_i=\sum_{h\le i}e_h,\ s=s_l\) and
\[
 B=\sum_{i=1}^l3^{i-1}2^{s-s_i},\qquad p=2^s y-B.
\]
For \(a\bmod 3^l\), use
\[
 \tau_y(a+3^l\mathbb Z_3)
     =\frac{1}{3^l f(y)}
        \sum_{e_1,\ldots,e_l:\ p\equiv 2^s a\ (3^l)}
                                   f(p/3^l).                       \tag{2}
\]
Here f vanishes at nonpositive arguments. For \(l=0\) use s and B
zero. This convention agrees with sampling the real density after
the first l gaps. Indeed given the gaps the stationary pair has
the law of \(((B+3^l R')/2^s,(B+3^l Z')/2^s)\), with an
independent stationary seed. The density Jacobian cancels the
word probability \(2^{-s}\). The congruence is then exactly
the required condition on \(y-Z\).

All sums are nonnegative. Their consistency and total mass follow
from the density equation
\[
              f(x)=\tfrac13\sum_{e\ge1}f((2^e x-1)/3)
\]
at every positive x. At a nonpositive argument both sides vanish
as well. Appending an exponent e replaces p by
\(2^e p-3^l\), which has the requisite reduced congruence.
Thus (2) specifies a probability with no choice of a version at
a null singleton left open. This is exactly the measure denoted by
\(\nu_y\) in the conditional singularity result. The odd-mesh identity
\(2\sum_{y>0\ \mathrm{odd}}f(y)=1\) gives the mass of \(\tau\).

Let \(U(x)=(3x+1)/2^{v_2(3x+1)}\) on positive odd integers, and
let \(S_j(x)\) be the sum of the first j halving counts, with
\(S_0(x)=0\). For each x put
\[
                   s_j(x)=2j-S_j(x),\qquad w_x=2f(x)>0.
\]
We claim
\[
                     V_j=\sum_{x>0\ \mathrm{odd}}
                            w_x\,(2^{s_j(x)})_*\tau_x .            \tag{3}
\]

Indeed restrict (2) to \(W\in3^j\mathbb Z_3\).
For a length-j word, this requires \(p=3^j x\).
Peeling the inverse branches as in
[the diagonal calculation, §2](../arithmetic/DIAGONAL.md)
gives exactly the actual positive odd x with \(U^j x=y\)
and \(S_j(x)=s\), once each. Given this prefix, the remaining
conditional law is the one at x. The change to the ternary
coordinate is exactly
\[
                    y-Z=3^j 2^{-s}(x-Z').
\]
This last assertion can also be checked at any finite refinement
by appending the remaining gaps in (2).
The weight of the prefix in the mixture is
\(2\cdot 3^{-j} f(x)\), since its factor \(f(y)\) cancels.
Summing over y and x gives probability \(3^{-j}\), proving
both the normalization and (3).

## 2. The drifting clock

If all positive integers reach 1, each \(s_j(x)\) is eventually
constant, because \(U(1)=1\) with halving count two.
In (3) first retain any finite set of x and then let the retained
weight tend to one. This gives total variation convergence.

Suppose now that a positive odd x avoids 1. Set \(x_i=U^i x\).
The exact height relation gives
\[
 s_j(x)=j(2-\log_2 3)+\log_2(x_j/x)
              -\sum_{i<j}\log_2(1+1/(3x_i)).
\]
For an escape, \(x_i\to\infty\) since the states are distinct,
so the final sum is \(o(j)\). Consequently
\[
              \liminf_{j\to\infty}s_j(x)/j\ge
                                 2-\log_2 3>0.                     \tag{4}
\]
On a nonstandard cycle take x on the cycle. Its period P has
integer increment \(s_{j+P}(x)-s_j(x)=b>0\), since all
\(x_i\ge3\) give \(3x_i+1\le(10/3)x_i<4x_i\).
These cases cover any positive counterexample by passing to
the odd part or to a point on its eventual cycle.

In both cases \(s_0(x)=0,\ s_j(x)\to+\infty\), and the
successive increments are **at most one**. Thus every nonnegative
integer occurs in this clock. If \(V_j\) had a weak limit V,
fix any \(t\ge0\). Take indices with
\(s_j(x)=t+2\cdot3^l\) for \(l\to\infty\).
The multipliers \(2^{s_j(x)}\) tend 3-adically to \(2^t\).
Indeed \(4^{3^l}\equiv1\pmod{3^{l+1}}\) by successive cubing.
Passing to the limit in (3) against nonnegative continuous tests
gives
\[
                         V\ge w_x(2^t)_*\tau_x .                  \tag{5}
\]
This holds for every t. Any finite number of these dyadic
translates have disjoint Borel carriers by the stated singularity
input. Taking more than \(1/w_x\) of them contradicts the unit
mass of V. This proves the equivalence.

## 3. Successive differences alone

Fix the counterexample x used above and any \(\delta>0\)
with \(\liminf s_j(x)/j\ge\delta\). For an escape we can take
\(\delta=2-\log_2 3\). For a nonstandard cycle we can take
\(\delta=b/P\). We claim
\[
 \sup_{l\ge1}\liminf_{N\to\infty}\frac1N
        \sum_{j=0}^{N-1}\operatorname{TV}
                 (V_{j+1}^{[l]},V_j^{[l]})\ \ge\ \delta w_x.       \tag{6}
\]

Fix K and \(\epsilon>0\). There is one finite depth l and
disjoint sets \(C_0,\ldots,C_{K-1}\) on that grid with
\[
       ((2^t)_*\tau_x)^{[l]}(C_t)\ge 1-\epsilon
                       \qquad(0\le t<K).
\]
Indeed choose disjoint Borel carriers by singularity and then
disjoint compact subsets of the requisite masses by regularity.
Projecting to sufficiently fine finite grids separates the
finitely many disjoint compact sets.

For \(n\ge0\) write \(i_n\) for the first index with
\(s_{i_n}(x)=n\). These exist and are strictly increasing.
For any block of K record values starting at n, the translated
sets \(B_t=2^n C_t\) are still disjoint on the same grid.
Equation (3) gives
\[
              V_{i_{n+t}}^{[l]}(B_t)\ge w_x(1-\epsilon).
\]
For any probabilities \(P_j\) and disjoint sets \(B_t\),
\[
 \sum_{t=0}^{K-1}P_{i_{n+t}}(B_t)
    \le 1+\sum_{j=i_n}^{i_{n+K-1}-1}
                           \operatorname{TV}(P_{j+1},P_j).        \tag{7}
\]
To see this, telescope from \(P_{i_n}\) separately for every
set. At date j the differences still being charged add up to
the difference on the union of the remaining sets. This costs
at most the single TV distance.

Apply (7) to the finite projections. Through date N the number of
complete disjoint record blocks is at least
\(\lfloor(1+\max_{j\le N}s_j(x))/K\rfloor\).
Every such block costs variation at least
\(K w_x(1-\epsilon)-1\). Divide by N, take the lower limit
with K large and then let \(\epsilon\downarrow0\) and K increase
in the supremum over depths. This proves (6). In particular the
weak condition (A) implies universal convergence. Conversely
total variation convergence implies (A).

## 4. How many distinct limits are forced?

Give \(\mathcal P=\mathcal P(\mathbb Z_3)\) its compact weak
topology. For a fixed probability \(V\in\mathcal P\) let
\[
      E_V=\{a\in\mathbb Z_3^\times:V\ge w_x(a)_*\tau_x\}.
\]
The relation between a and V is closed, by testing nonnegative
continuous functions. Each \(E_V\) has measure zero for Haar
probability on the unit group. Indeed for any unit c, at most
\(1/w_x\) nonnegative integers t can have \(2^t c\in E_V\),
by the same disjointness argument applied after multiplying by
c. Integrate the count for \(0\le t<T\) and let T grow.

By the complete traversal of the clock and the cyclicity of two on
the finite unit groups, **every** unit a lies in \(E_V\) for some
weak limit point V. Choose a subsequence of multipliers tending to
a, then a further convergent subsequence of the measures and apply
(3). A countable set of limit points would give a countable cover
of a probability space by null sets, which proves uncountability.

## 5. The fraction of the indices

Here the observations are the probabilities \(V_j\) themselves.
Consider any weak cluster \(\mathcal Q\) of the empirical laws
\[
                  \mathcal Q_N=\frac1N\sum_{0\le j<N}\delta_{V_j}
                            \quad\text{on }\mathcal P.
\]
If x escapes, \(\mathcal Q\) has nonatomic mass at least
\(2-\log_2 3\). If x is on a nonstandard cycle, \(\mathcal Q\)
is nonatomic.

For an escape, among \(0\le j<N\) retain the first occurrences
of \(s_j(x)=0,1,\ldots,M_N\) where
\(M_N=\max_{j<N}s_j(x)\). By (4) the retained fraction has lower
limit at least \(2-\log_2 3\). Join each retained \(V_j\) to
\(a_j=2^{s_j(x)}\), and take a subsequential weak limit of the
joined empirical measures, keeping the normalizing denominator
N. This is possible by compactness along the sequence realizing
\(\mathcal Q\). Its first marginal is dominated by \(\mathcal Q\).
Its second marginal is a constant times Haar probability on units.
Indeed the retained multipliers are consecutive powers of two and
are equidistributed on every finite unit group. The cyclicity
used here follows from successive cubing or
[the finite unit calculation](Pointwise63Slide.lean).

For a nonstandard cycle use every index. At each residue j modulo
P the multipliers run through a geometric progression with ratio
\(2^b\). Its limiting distribution is absolutely continuous with
respect to Haar on the units. On each finite quotient this is
uniform on a coset of index \(\gcd(b,2\cdot3^{l-1})\le b\).
Hence its limiting density is bounded by b, as is seen first
on cylinders and then on all Borel sets.

In either case the joined limit is supported on the closed
relation \(a\in E_V\) by (3). Its first marginal has no atom at
any particular V because the second marginal assigns zero mass
to \(E_V\). This proves the claims about \(\mathcal Q\).
Finally, if a subsequence of \(V_j\) tends to V, take a sequence
of cutoffs realizing the upper density of its indices and pass
to a weak limit of \(\mathcal Q_N\). That limit has an atom at
V of at least the upper density if this density is positive,
by retaining the subsequence terms. This proves the density bounds.

## 6. A moving finite grid

There is also a finite packing consequence, using only
[the compressed range, §2](../symbolic/Symbolic63Singular.md)
and (3). Fix a bad x and let \(\delta\) be as in §3.
For some \(\epsilon_x>0\), on the grid
\(l=\lfloor\tfrac12\log_3 N\rfloor\) the first N observations
\(V_j^{[l]}\) require at least \(c_x\sqrt{\ln N}\) balls in TV
of radius \(\epsilon_x\) to cover, for all large N. This remains
true after discarding any \(\delta N/2\) of the observations.

Indeed \(\tau_x\) charges the units with positive probability.
This follows at depth one from any gap e with
\(2^e x-1\not\equiv0\pmod3\), since the corresponding real
argument has positive density. By the compressed range estimate,
there are sets \(A_l\) of unit classes of size
\(O(3^l/\sqrt l)\) with \(\tau_x^{[l]}(A_l)\ge a_x>0\)
for all large l. Intersect the compressed range with the units,
using that its missed probability tends to zero. At record
\(i_n\), (3) gives
\[
                V_{i_n}^{[l]}(2^n A_l)\ge w_x a_x.
\]
If a ball of radius \(w_x a_x/2\) and center P contains that
observation, \(P(2^n A_l)\ge w_x a_x/2\).
Over a full period of \(2\cdot3^{l-1}\) consecutive n the
average of \(P(2^n A_l)\) is at most
\(|A_l|/(2\cdot3^{l-1})\), by cyclicity on the units.
There are at most N record values and they are consecutive.
Allowing an incomplete period, one ball thus covers at most
\(O_x(N/\sqrt l)+O(3^l)\) records.
At least \((\delta/2-o(1))N\) records remain after the permitted
deletion. This proves the packing assertion.

### What remains

Averaging the \(V_j\) as measures on the ternary integers discards
the distribution on \(\mathcal P\) used in §5. For the present test
it would suffice to prove that the empirical laws have **one**
subsequential limit supported on countably many measures. The
actual missing step remains a restriction on these ordinary-clock
observations. No such restriction is proved here.

[Lean 4.36.0](Pointwise63Tangent.lean) checks the discrete clock
traversal, increasing first-hit order, the variation bound (7)
for a finite set of disjoint coordinates after clearing denominators,
and its group cost. All four axiom reports use only standard axioms.
The infinite-measure arguments, analytic inputs and full criterion
are written mathematics.
