# Uniform short orbits at every fixed power of the trit modulus

**Explore · PROPOSED · source-qualified.** This extends
[Lifts §4](Lifts.md) and [Uniform](Uniform.md). The proof
for almost full sampling in Lifts stands separately. This
extension uses the finite-place Subspace Theorem and the
limiting-map argument of [PR 230, Flow][flow]. It does not
resolve ordinary convergence.

Use the notation of Lifts. Fix any $0<\delta<1$. At depth
$d\to\infty$, put $Q=3^d$. Take a trit unit a, a segment of
$H\ge Q^\delta$ consecutive exponents s and $p_s=[2^s a]_d$.
The randomness is uniform choice of s from this segment.
Then **uniformly in the segment and a**,
$$
 \boxed{\quad \mathcal L(A_d(p_s/Q+j))\to\pi_*
                          \quad\text{in total variation}.\quad}   \tag{P1}
$$
Here j can be any integer between zero and a fixed power of d,
even chosen after seeing s. In fact all these choices give the
same answer with probability approaching one. We also obtain
a normal limit, independent of a long initial string of trits,
for the time to clear a specified fraction of the denominator.

As a result, in [Uniform (U1)](Uniform.md) we can allow
$$
                 b=o(J),\qquad d=O(\log J).                       \tag{P2}
$$
This allows **every fixed polynomial** growth of the ternary
part of the denominator. No general threshold on the implied
constant is required. In particular the full obstruction would
have to be visible at every such rational observation. We give
the details of that inference below. It would suffice to show
$\limsup B_{a_J}(J)/J\ge1$ on one sequence of this kind. This
remains the missing direction.

## 1. The clock result

Choose $\alpha=\delta/10$, $m=\lfloor\alpha d\rfloor$,
$h=d-m$, $D=3^m$. Let t be the time to take h odd returns
from $p_s/Q$, including stripping initial twos. Write
$$
     Z=(t-2h)/\sqrt d,\qquad U=p_s\bmod D .
$$
The [clock proof](PowerClock.md) gives for any fixed interval I,
$$
 \left\|\Pr(U\in\cdot,\ Z\in I)-
       \mathcal N(0,2(1-\alpha))(I)\,u_m\right\|_{\rm TV}=o(1),
                                                                    \tag{P3}
$$
where $u_m$ is uniform on $U_m$. We also have
$T^t(p_s/Q)\le d^C$ with probability approaching one for
some fixed C. The latter quantity is the actual rational state.
The normal law uses variance as the second parameter.

## 2. Coarse times are enough

Write $T^t(p_s/Q)=v/D$. Exactly as in Lifts (L4),
$v\equiv2^{-t}U\bmod D$. Fix R large and $\epsilon>0$ small.
Divide $[-R,R]$ into a fixed finite number of disjoint intervals
of length at most $\epsilon$, using half-open endpoints as
necessary. For interval I let $t_I$ be the floor of the **largest**
possible real time from its closure. Put
$$
            X_I(U)=[2^{-t_I}U]_m/D,\qquad Y_I(U)=A_m(X_I(U)).
$$
If $Z\in I$ and $v/D\le d^C$,
$$
          v/D=2^i X_I(U)+c,\qquad
          0\le i\le\epsilon\sqrt d+1,\quad
          c\in\mathbb Z,\quad |c|\le 2^i+d^C .
$$
For **all** such i and c giving a positive input, the m-th
odd landing is $Y_I(U)$ outside a subset $E_I$ of lower units of
$u_m$-probability at most
$$
                       O_\delta(\epsilon)+o(1).
$$
Indeed advance i steps as in Lifts §3, then merge the entire
family from (L2) over $\lfloor m/2\rfloor$ bits, with
$b=O_C(1+\epsilon\sqrt d+\log d)$. As there, the available
binary bits under the uniform lower-unit law have exponentially
small total variation error. The grade after the comparison
is still less than m.

It would cost order one to sum that exceptional probability
over the bins using only a union bound. Instead use (P3) on
each event $Z\in I,\ U\in E_I$. Summing now costs at most
$O_\delta(\epsilon)+o_{R,\epsilon}(1)$ since the normal
probabilities sum to at most one. Also by (P3), the surrogate
$Y_I(U)$ in its own bin has the full uniform-input law up to
its normal weight and vanishing sum error. This uniform-input
law is independent of $t_I$ and tends to $\pi_*$ by
[Rotation §2](Rotation.md). Let d tend to infinity, then
$\epsilon$ to zero and R to infinity. This proves (P1) at
offset zero.

The [grid lemma](PowerGrid.md) at the starting date gives
near-uniform binary bits through $w=\lceil(\log d)^4\rceil$.
Thus (L2) gives equality in state and grade at w simultaneously
for every offset up to any fixed power of d, except with
vanishing probability. Since $w<d$, this proves the full
assertion.

## 3. Rational sampling with weights

For (P2) use [Uniform §§1–3](Uniform.md). Here are details of
the changes. With $d\to\infty$, any interval of length
$H\asymp J$ has $H\ge Q^\delta$ for some fixed $\delta>0$
under (P2). In (U3) replace all labels for $j\le d$ by
$Y_s=A_d(p_s/Q)$, using the joint form of (P1). The bounded
weight tail is $O(1/d)$. Adjacent new labels agree except on
$o(H)$ dates. Indeed $2p_s/Q=p_{s+1}/Q+j$ with $j=0,1$.
Initial stripping ignores the factor two and the joint offset
assertion applies to $p_{s+1}$. This proves (U3) by the same
bounded telescoping weight. Use d in place of the offset
cutoff m in Uniform §2. The cost of the first d odd steps
is still $O(d^2)=o(J)$ for retained offsets. All subsequent
arguments, including the lower comparison at a slightly
smaller J, apply unchanged.

[flow]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md

## 4. Checks and quantitative alternative

[check_power.py](check_power.py) verifies 7,639 exact grid
points and 68,751 affine updates, the clock off-by-one rule
and 75 small polynomial-phase expansions including their last
differences. It does not verify the asymptotic estimates.
For an elementary approach with a rate over a more restricted
range, see [Segments](../analytic/Segments.md) and
[Shift](../analytic/Shift.md). Neither proof gives a
uniform estimate here for $H=Q^{o(1)}$.
