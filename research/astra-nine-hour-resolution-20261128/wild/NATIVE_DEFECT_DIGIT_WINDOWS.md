# The additive defect selects a bounded clock inside every actual odd spike

Let \(y_i=U^i y_0\) be a hypothetical positive escaping odd ray and let
\(e_i=v_2(3y_i+1)\). Write \(H_i\) for its homogeneous height and
\(d_i=H_i-y_i\). The known reflected recurrence gives
\[
 2^{e_i}H_{i+1}=3H_i,\qquad 2^{e_i}d_{i+1}=3d_i-1,\qquad d_i>1 .
\]
The physical tail correction decreases to zero, so \(y_i/d_i\to\infty\).
Indeed \(H_{i+1}/d_{i+1}=(H_i/d_i)/(1-1/(3d_i))\), so this ratio
and \(y_i/d_i=H_i/d_i-1\) increase strictly. The odd trace satisfies
\(h(y_i)/y_i\to J>0\).
[Reflected recurrence](../arithmetic/ADDITIVE_DEFECT_AND_ENDPOINT.md)
· [Odd trace concentration](TWO_ENDED_RANK_FLOW.md)

## An exact normalization

Put
\[
 p_i=\lfloor\log_2 d_i\rfloor,\qquad t_i=d_i/2^{p_i}\in[1,2),
 \qquad a_i=e_i+p_{i+1}-p_i .
\]
Then
\[
 \boxed{\quad a_i=\left\lfloor\log_2(3t_i-2^{-p_i})\right\rfloor
        \in\{1,2\}.\quad}
\]
The argument of the logarithm is at least two: when \(p_i=0\) use
\(t_i=d_i>1\), and when \(p_i\ge1\) it is at least \(5/2\).
It is strictly less than six. Thus arbitrarily large actual odd gaps
are absorbed by the *physical additive defect* without discarding the
source whose trace is macroscopic.

For every integer offset \(m\ge0\), define
\[
 x_i^{(m)}=y_i/2^{p_i+m}.
\]
These are windows in the binary expansions of the actual odd
integers. Their recurrence and angular lift are
\[
 2^{a_i}x_{i+1}^{(m)}=3x_i^{(m)}+2^{-p_i-m},\qquad
 \theta_i=\log_2H_i\bmod1,\qquad
 \theta_{i+1}=\theta_i+\log_2 3\bmod1 .
\]
At offset zero \(x_i^{(0)}=t_i(y_i/d_i)\to\infty\).

## A word and a leading arc at an actual high-trace root

For each nonempty open rectangle \(Q\subset\mathbb T^2\) there are
integers \(M,R,B,d\ge1\) depending only on \(Q\), with the following
property. At every sufficiently late \(i\), take **any** integer
\[
                  M\le m\le \lfloor\log_2(y_i/d_i)\rfloor.
\]
There are \(0\le r\le R\) and an index
\[
 i\le j\le i+B+\left\lceil\log_2(1+d x_i^{(m)})\right\rceil
\]
such that
\[
 \left(\left\{\,y_j/2^{p_j+m-r}\right\},\
                   \{\log_2 y_j\}\right)\in Q .
\]
Here braces denote fractional part. The number of odd steps in the
window is at most
\(O_Q(1+\log_2(y_i/d_i)-m)\). Neither a bounded native gap nor
\(d_i\to\infty\) is needed. The selected *odd integer itself* has
\(h(y_j)/y_j\to J\).

For any prescribed binary word of length \(l\), take the first arc
inside its dyadic cylinder and increase \(M\) to exceed \(R+l\).
The word is read in the \(l\) bits directly below the place
\(p_j+m-r\). Since \(y_j/d_j\ge y_i/d_i\) and \(t_j\ge1\), this place
is at or below the top bit of \(y_j\). Thus the theorem works throughout
the band from a fixed number of positions above the additive defect up
to the leading digits, with a bounded shift in the requested position.
The same odd root may also be required to lie in any fixed leading
mantissa arc. The theorem asserts occurrence, without claiming a
positive limiting time frequency or a fixed least-significant word.

The idea of joint doubling and tripling for interior digits is
earlier. The retained ergodic packet proves a bounded-clock
Furstenberg theorem on corrected class minima, and the cycle packet
uses the interior window method on bounded folded grids. Here the
exact clock comes from the physical additive defect of the actual
positive odd ray. In particular its bit positions are sampled without
inflating to a different site. [Earlier bounded-clock theorem E1](https://github.com/GettysburgResearch/collatz/blob/100ba857239a180840930765047d65ede92abeec/research/astra-heavy-machinery-20261124/ergodic/proof.md)
· [Earlier folded periodic grid theorem](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/cycles/phase10/INTERIOR_RIGIDITY.md)
· [tame_orbits, Paper 170](https://rstation.ai/problems/collatz/papers/170)

### Finite robustness and rounding

Choose an open rectangle \(Q'\) with nonempty interior and closure
inside \(Q\). Use the maps \(S(u,v)=(2u,v)\) and
\(V(u,v)=(3u,v+\log_2 3)\). For bounded-clock paths
\(Vp_j=S^{a_j}p_{j+1}\), \(a_j\in\{1,2\}\), the earlier theorem's
survivor argument provides \(R,B,d\) such that missing \(Q'\) at every
\(S^r p_j\) for \(r\le R,\ j\le B\) implies
\(\|d(p_0)_1\|<1/16\). To recall the reason, the compact set of starts
of infinite paths avoiding at every doubling shift is forward invariant
under \(S\) and \(V\). Its first projection is finite, since an infinite
one would be the whole circle by Furstenberg, and the irrational
rotation plus doubling would then give the whole rectangle. Finite
survivor tests decrease to this set and its rational first projection.
[Projection argument](NATIVE_HEIGHT_PHASE_WINDOWS.md)

The same finite implication holds for approximate transitions of
some sufficiently small error \(\eta>0\), in the circle metric on
each coordinate. Otherwise take a convergent subsequence of failing
finite paths at errors decreasing to zero. Membership in the closed
complement of \(Q'\) and the weak inequality
\(\|d(p_0)_1\|\ge1/16\) both survive, contradicting the exact
implication. Take \(M\) so that \(2^{-M}<\eta\) and \(d2^{-M}<1/16\).
The path \(p_j=(x_j^{(m)}\bmod1,\theta_j)\) satisfies these error
bounds for every \(m\ge M\), even if the additive defect is bounded
along part or all of the original ray.

If the extended window misses \(Q'\), round each \(d x_j^{(m)}\)
to an integer \(b_j\) along the initial segment on which the length
\(B\) tests fit. The rounding errors are smaller than \(1/16\). The
bounded clock and positive toll give
\[
 |3b_j-2^{a_j}b_{j+1}| < (3+4)/16+d2^{-M}<1 .
\]
So all these integers are zero on the left. The starting \(b_i\)
is positive since \(x_i^{(m)}\ge1\). After \(k\) exact transitions,
\(2^{\sum a_j}\) divides \(b_i\). Taking
\(k=\lceil\log_2(1+d x_i^{(m)})\rceil\) contradicts
\(2^{\sum a_j}\ge2^k>b_i\). This proves a hit for the homogeneous
angle. The distance between \(\log_2 y_j\bmod1\) and \(\theta_j\)
is at most \(\log_2(1+d_j/y_j)\), tending uniformly to zero on
tails. The margin between \(\overline{Q'}\) and the complement of
\(Q\) gives the stated physical leading angle.

The obstruction to an ordinary descent remains quantitative.
A word in those middle bits only locates \(y_j\) within a fixed
relative subinterval of a dyadic block. Producing a specific bounded
residue in *all* the lower bits, or proving two different macroscopic
trace branches from the same target, would require another argument.
