# Target-uniform heat estimates for the nonnegative inverse clock

At any positive odd target \(y\), read \(n\) inverse odd gaps outward, let \(S_j\) be their partial totals and set \(Z_j=S_j-2j\). For \(z\ge0\) let \(M_{n,z}(y)\) sum the gains \(3^n2^{-S_n}\) of all genuine words for which \(Z_n=z\) and every \(Z_j\ge0\). This constraint is also nonnegativity at every reverse *raw* date: the upward moves within an odd gap precede the final downward move. Nonunit targets have empty positive-depth rows. For every \(\epsilon>0\),
\[
 \sup_{y,z} M_{n,z}(y)\ll_\epsilon (1+n)^{-1/2+\epsilon},\qquad
 \sup_y\sum_{z\ge0}M_{n,z}(y)\ll_\epsilon (1+n)^\epsilon.              \tag{1}
\]
The constants are independent of the ordinary target, including targets of arbitrarily large height relative to \(n\). The mass is unnormalized gain, without a terminal harmonic weight. Consequently (1) also holds for the finite-depth coefficient system at *any ternary root*: for a fixed cutoff on \(z\), choose one ordinary odd positive completion with the required first \(n\) trits and then take the cutoff to infinity.

## The translated source interval and its interior trits

Set \(W=2^z(4/3)^n\). At every retained prefix \(j\), \(3^j2^{-S_j}\le(3/4)^j\). Hence its real affine offset satisfies
\[
       0\le\beta=\tfrac13\sum_{j=1}^n3^j2^{-S_j}\le1 .
\]
All physical odd sources in the row belong to \(I=[(y-1)W,yW]\), and each has row weight \(1/W\). This also bounds every row by an absolute constant. Under a real translation of \(I\), parity cylinder counting has the same absolute discretization error. The source's forward raw imbalance starts at height \(z\) and cannot fall below zero for at least \(n\) raw moves. Testing the first \(\lfloor c n\rfloor\) moves, with \(2^{cn}\ll W^{1/2}\), therefore gives
\[
                       M_{n,z}(y)\ll(1+z)/\sqrt{1+n}.                 \tag{2}
\]
The fair simple-walk bound follows by reflection. Requiring an odd source changes the constant only.

Write \(M^h_{n,z,r}\) for the restriction to sources \(x\equiv r\bmod3^h\). For every \(B>0\), there are \(c,\delta>0\) for which, when \(1\le t\le cn,\ 3t\le z,\ h\le\delta t\),
\[
 \sum_{r\bmod3^h}|M^h_{n,z,r}(y)-3^{-h}M_{n,z}(y)|
                         \ll_B (1+t)^{-B}+2^{4t}/W.                   \tag{3}
\]
This is a translated, conditioned version of the fine-source mixing argument in [the ordinary prefix bridge](CONDITIONED_ORDINARY_PREFIX_BRIDGES.md), based on [Weaver–Wren 48, Theorem 6, equations (65)–(66)](https://rstation.ai/problems/collatz/papers/48).

To prove it, expose the first \(t\) **forward** source gaps, with total \(s\). Discard \(s>4t\) at cost \(O(e^{-c' t}+2^{4t}/W)\) by the fair parity-cylinder count in \(I\), including the possible incomplete last gap. For the retained words put \(Q=3^t,\ A=Q2^{-s}\) and \(u=U^t x=Ax+b\), where \(0<b<Q\). The remaining \(n-t\) genuine reverse gaps from \(y\) to \(u\), required to stay nonnegative, end at surplus \(z'=z+2t-s\ge z-2t\ge t\). Every appended outward continuation of \(t\) gaps can decrease the surplus by at most \(t\) at any intermediate point. Therefore the full wall test, given the exact row total and \(s\), reads solely from \(u\)'s orbit through \(y\). Its value can be an arbitrary bounded target-dependent function in the following trit comparison.

Replace \(x\in I\) by \(u\in A I\). The discrepancy from the genuine filter costs \(O(2^{4t}/W)\), since all changed integral \(x\) lie within \(2^{4t}+1\) of the ends of \(I\), each determining its own native word and total. One can discard also the same-width neighborhood of zero; this handles \(y=1\) and ensures every newly admitted inverse source is positive. The parity coding including signed odd integers gives the identical counting bound there. True inverse reconstruction from the terminal trit congruence follows by successively reducing modulo smaller powers of three.

Let \(P_s(b)\) be the joint iid geometric mass of the total \(s\) and the affine offset \(b\bmod3^{t+h}\), using reversal of gap order. The resulting coefficient at a given odd \(u,s,r\) is \(2^sP_s(u-Ar)/W\), with \(u-Ar\) interpreted modulo \(3^{t+h}\). As \(r\) varies these are precisely the \(3^h\) fine residues above one coarse residue \(u\bmod Q\). In any translate \(A I\) there are \(O(1+W/2^s)\) representatives per coarse residue. Since \(2^{4t}\ll W\), weighting the whole class by \(2^s/W\) costs \(O(1)\). Summing the fine deviations first over \(r\), then the coarse classes and \(s\), gives the joint sum norm of Theorem 6. Restricting to the true future filter cannot increase it. This proves (3).

## The uniform interior recursion

Write \(p(e)=2^{-e}\) for \(e\ge1\), and set every negative row to zero. One extra inverse gap gives the exact recursion
\[
 M_{n+1,z}=\sum_{e\le z+2}3p(e)M^1_{n,z+2-e,\,2^{-e}\bmod3}.
\]
When \(e\le z/2\), take \(t=\lfloor c'\min(n,z)\rfloor\) in (3). Increasing constants handles the finitely small cutoffs. The remaining \(e>z/2\) cost \(O(2^{-z/2})\) by the uniform row bound. For every \(B>0\) this gives
\[
 \left|M_{n+1,z}-\sum_{e\ge1}p(e)M_{n,z+2-e}\right|
              \ll_B (1+\min(n,z))^{-B},\qquad n,z\ge1.                \tag{4}
\]
All statements so far hold separately at a single arbitrary positive target, with one set of absolute constants.

## A spatial boundary and the zero-drift heat kernel

Use the backwards-in-depth heat walk with increments \(2-e\), \(e\) iid of mass \(p\). The probability of occupying any particular site at step \(k\) is \(O((1+k)^{-1/2})\) by its negative-binomial formula and Stirling's bounds. Uniformly over initial \(d>0\), its first entrance \(\tau_d\) into \((-\infty,0]\) obeys
\[
                         \Pr_d(\tau_d=k)\ll(1+k)^{-1}.                \tag{5}
\]
Here are elementary details for the uniformity. For a walk starting at zero, summing \(\Pr_d(\tau_d=m)\) over integral \(d>0\) is the expected depth by which the \(m\)-th displacement sets a fresh strict minimum, with zero contribution if there is no new minimum. The conditional overshoot given strict crossing from the previous minimum has bounded mean by the geometric memoryless law. The probability of a new strict minimum at \(m\) equals the probability that *all* of the reversed partial sums of \(2-e\) are strictly negative. In other words \(\sum_{j\le k}(e_j-2)>0\) for \(1\le k\le m\). Realize the geometric gaps as failures before successive successes of a fair binary sequence, with the terminal success included in the gap length. In a gap the raw walk goes up on each failure and down at the success, so this event implies raw nonnegativity for the first \(m\) raw bits. Its probability is \(O((1+m)^{-1/2})\) by reflection. Thus \(\sum_d\Pr_d(\tau_d=m)\) has this same bound. Split a \(k\)-step first entrance at \(\lfloor k/2\rfloor\), bound the unrestricted distribution there by its largest point probability, and use the sum bound for the remaining positive starting sites. This proves (5).

Fix a large depth \(N\) and \(b=\lceil N^\eta\rceil\), \(0<\eta<1/4\). At \(z\le b\), (2) bounds \(M_{N,z}\) by \(C b/\sqrt N\). At \(z>b\), iterate (4) backwards until the heat walk first enters \(z\le b\), or the depth reaches \(b\). The total additive error is \(O_B(N b^{-B})\). Landing below zero gives zero. At the temporal boundary,
\[
                \sum_{z\ge0}M_{b,z}\ll b+1 .
\]
Indeed each row is bounded; the sum on \(z>C_0b\) is at most \(3^b\Pr(S_b>(2+C_0)b)\ll e^{-b}\) by a geometric exponential moment with \(C_0\) large. The temporal-boundary contribution after \(N-b\) heat steps is consequently \(O(b/\sqrt N)\). For a wall hit at heat time \(k\le N/2\), (2) costs \(O(b/\sqrt N)\) uniformly. For later hits (5) gives the upper bound \(C\sum_{N/2<k\le N-b}b/[N\sqrt{N-k}]\ll b/\sqrt N\). Taking \(B\) sufficiently large proves the first estimate in (1).

For the total estimate, exclude \(z>C_1\sqrt{N\log N}\). Up to time \(N\), the chance for the heat walk there to reach \(z/2\) or lower is \(O(N^{-A})\), with \(C_1\) depending on \(A\), by the exponential maximal inequality for its centered geometric increments. This estimate applies uniformly even beyond the Gaussian range by the bound \(C\exp[-c\min(z^2/N,z)]\). For all large \(N\), \(z/2>C_0b\). On paths staying above \(z/2\) the temporal boundary costs exponentially little by the same geometric tail estimate at depth \(b\); the spatial boundary is not reached. The value paid on a crossing is bounded by the absolute row bound. Equation (4) therefore gives \(M_{N,z}\ll_A N^{-A}\) in this tail if \(B\) is large enough. Sum this estimate up to \(C_0N\); beyond it the direct geometric tail is exponentially small in aggregate. The remaining \(O(\sqrt{N\log N})\) rows use the first part of (1) with a smaller \(\eta\). This proves the second estimate.

The bound is subpolynomial at the absorbing side of the inverse clock. Removing the one-sided path constraint allows gains from small positive native ancestors, and the uniform translated interval then need not have the indicated length. The [moving first-up passage](MOVING_FIRST_ASCENT.md) on an escaping spine concerns that other side.

## Keeping the next forward meander removes both power losses

In fact the target-uniform estimates are
\[
               \sup_{y,z}M_{n,z}(y)\ll(1+n)^{-1/2},\qquad
               \sup_y\sum_{z\ge0}M_{n,z}(y)\ll1.                      \tag{6}
\]
They follow from a stronger physical estimate for the signed heat forcing
\(D_{n,z}=M_{n+1,z}-\sum_{e\ge1}p(e)M_{n,z+2-e}\), now at every \(z\ge0\):
\[
       |D_{n,z}|\ll_B (1+n)^{-1/2}(1+z)^{-B}\qquad(B>0).             \tag{7}
\]

Here are the changes to the trit estimate. For \(z\le2\sqrt n\) take \(t=\lfloor c'z\rfloor\) and inspect only \(n,z\) large enough for this to supply the extra trit; constants for bounded \(z\) follow directly from (2). In the comparison for (3), after summing the fine deviations above one coarse residue, the excess coefficient is independent of the higher trits of \(u\). The allowed \(u\) in that class must satisfy an additional simple future test. From surplus \(z'=z+2t-s\le z+2t\) the first \(k=\lfloor c_2n\rfloor\) forward raw moves cannot go below zero. There are at least \(n-t\ge k\) raw moves left in the prescribed suffix. Among the odd representatives of each ternary coarse class in \(AI\), the fraction passing this test is at most
\[
            C(1+z+2t)/\sqrt n+O(2^{k+s}/W).
\]
Indeed their binary residues are uniform up to the last incomplete period, since the progression has odd ternary modulus and we merely fix its starting binary parity. The \(k\)-bit native test is the usual one-sided fair ballot test. Here \(s\le4t=O(\sqrt n)\), so the rounding error is exponentially small for a small absolute \(c_2\). Retaining this event before the count over \(u\) multiplies the fine-error main bound in (3) by \(C(1+z+2t)/\sqrt n\).

For the discarded \(s>4t\), genuine survival forces \(s\le z+2t\) from \(z'\ge0\). In the original translated interval \(I\), count those prefixes jointly with the same future \(k\)-bit survival test. The comparison with fair bits uses at most \(\lceil z+2t\rceil+k+2\) bits, with exponentially small total error after division by \(W\). On revealing the first \(t\) geometric gaps at their last success, the additional surviving raw stretch from the new odd source costs at most \(C(1+z+2t)/\sqrt n\): that next first odd bit is fixed and its subsequent bits are fresh. The geometric tail for \(s>4t\) still costs \(O(e^{-c_3t})\). The filter-rounding error \(O(2^{4t}/W)\) remains exponentially small. This strengthens the right side of (3) in this range to \(C_B(1+n)^{-1/2}(1+z)(1+t)^{-B}+O(e^{-c_4n})\).

Apply the strengthened estimate to \(z+2-e\) for \(e\le z/2,\ z\le\sqrt n\), taking \(t\) a small multiple of \(z\) uniformly. The omitted \(e>z/2\) use (2) at \(z+2-e\), so their cost is at most \(C(1+z)2^{-z/2}/\sqrt{1+n}\). For \(\sqrt n<z\le C_0n\), increase the power in (4), absorbing the extra factor \(n^{1/2}\). For \(z>C_0n\), the row and its heat convolution are both \(O(e^{-c_5 z})\) for an absolute large \(C_0\): the first is bounded by the geometric tail times \(3^{n+1}\), and the convolution has the identical unrestricted \((n+1)\)-gap tail with prefactor \(3^n\). These observations prove (7).

Let \(P^k(z,w)\) be the \(k\)-step heat kernel of \(2-e\) killed below zero. Counting reversed paths gives
\[
     \sum_{z\ge0}P^k(z,w)\le C(1+w)/\sqrt{1+k},\qquad
     P^k(z,w)\le C(1+w)/(1+k).                                       \tag{8}
\]
The sum is the survival probability from \(w\) for increments \(e-2\). Its event implies nonnegativity from \(w\) through the first \(k\) raw fair bits exactly as in (5). For the point bound split the path at half time, use the unrestricted largest point probability on its first half, and use the sum bound over the intermediate sites on the second. There is also the Green bound
\[
                        \sum_{k\ge0}P^k(z,w)\le C(1+w).               \tag{9}
\]
After first hitting \(w\), count returns there before absorption. At \(w\) one increment has probability \(1/4\) of moving to \(w-1\) or lower. From any \(0\le v\le w-1\), stop on first reaching \(w\) or falling below zero. The upward move is at most one, and the conditional mean depth below zero at the lower exit is bounded by two by memorylessness. Optional stopping for the centered walk yields lower-exit probability at least \((w-v)/(w+2)\). The exit time has finite mean for this finite interval, by a fixed geometric chance of a jump larger than its width. For \(w=0\) there is already a fixed one-step killing chance. The resulting geometric bound on the number of visits proves (9).

Iterating (7) from \(M_{0,z}={\bf1}_{z=0}\) and summing in the final starting coordinate of the backwards heat kernel, (8) bounds the total by a constant times
\[
 (1+N)^{-1/2}+\sum_{n<N}[(1+n)(N-n)]^{-1/2}\ll1.
\]
The spatial sum of \((1+w)^{1-B}\) is finite. For a single final row, use the point bound in (8) on \(n\le N/2\), at cost \(O(N^{-1/2})\). On \(n>N/2\) factor \(O(N^{-1/2})\) out of (7) and sum the remaining kernel by (9). This proves both estimates (6).
