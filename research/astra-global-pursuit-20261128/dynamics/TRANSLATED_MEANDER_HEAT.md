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
