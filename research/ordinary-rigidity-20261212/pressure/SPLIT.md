# A power of room in the fair distinct-branch interaction

**Proposed written theorem.** Work with independent positive gaps
\(P(e)=2^{-e}\) in outer-first order. Set
\[
 S_j=e_1+\cdots+e_j,\quad A_j=3^j 2^{-S_j},\quad
 B_n=\tfrac13\sum_{j=1}^n A_j,\quad Z_n=B_n\bmod 3^n,\quad
 H_n=\max_{0\le j\le n} A_j,\qquad A_0=1 .
\]
Use full additive Haar probability m on \(\mathbb Z_3\), spreading
a depth-n law uniformly on its cylinders. Write \(b_{n,e}\) for
the density recording first gap e, with mass \(2^{-e}\), and
\(f_n=\sum_e b_{n,e}\). For some absolute \(\epsilon>0\),
\[
 \sup_{n\ge1}\left\|\sum_{e\ne e'} b_{n,e} b_{n,e'}\right\|_{1+\epsilon}
                   <\infty .                                      \tag{1}
\]
Products count ordered pairs. The square of the whole density
has unbounded integral. The exclusion of the common branch is
essential. [Exact physical clocks](CLOCK.md) uses (1) to control
the error in a joint local limit.

Two inputs are [Weaver 146, (3)](https://rstation.ai/problems/collatz/papers/146/v1)
and the affine comparison method of
[PR 215, exponential split decay](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/machinery/phase11/EXPONENTIAL_SPLIT_DECAY.md).
We need the latter's **single comparison**, not its sum over all
translations. At the critical bias the proof of the comparison
works with a fractional real moment. We give the details below.
The new summation is restricted to two comparable record heights
and stops *before* the records. That restriction is what makes
the cost of listing possible translations affordable.

## 1. Late successful comparison at the endpoint

On the dyadic integers give the parity bits of
\(T(z)=(3^{z\bmod 2}z+(z\bmod 2))/2\) independent probabilities
\(\theta=3/4,\ u=1/4\) of one and zero. This specifies a measure
\(\rho\), since a length-j parity prefix specifies one binary
residue class modulo \(2^j\) bijectively. Compare x with
\(x'=2^\ell x+h\) for \(\ell\ge0,\ h\in\mathbb Z\), aligning
times \(i,i+\ell\). Fusion means both the values and the
cumulative counts of ones coincide, henceforth permanently.
With constants uniform in the displacement,
\[
 \rho(\text{fusion eventually but still separate at time }t)
            \le C\exp(C\ell-ct).                                   \tag{2}
\]
Here and below times are nonnegative integers.

At each alignment, order the states by counts, with values
\(z,z'=3^kz+C_0\) where k is the count difference. Indeed the
initial relation follows after reading the \(\ell\) fixed bits
of the second source. A paired update preserves it, swapping
when necessary. Explicitly before a swap the new slope is
\(3^{k+b'-b}\) and the offset is
\((3^{b'}C_0+b'-3^{k+b'-b}b)/2\) for current bits \(b,b'\).
For negative exponent solve the relation in reverse. In both
cases the new offset is integral, by parity. Write
\(U=|C_0|/3^k\). Fusion is \(k=C_0=0\).

On any first-fusion cylinder of length i the image is a whole
length-\((i+\ell)\) cylinder, with the same number of ones.
The future parity bits agree. Thus on every measurable subset
of the union of those cylinders the image has measure
\(u^\ell\) times the original measure. Images are disjoint by
injectivity. This estimate lets us bound bad events on either
trajectory, restricted to eventual fusion.

For a paired prefix use the geometric mean of its two parity
likelihoods after alignment, omitting the fixed initial bits of
the second source. At each paired time the two bits must either
agree or disagree, as the relation has odd slope. Both possible
orientations are determined by the two choices of the next
source bit. The total weight multiplier is one on agreement
and \(\lambda=2\sqrt{\theta u}<1\) on disagreement. If the
fixed bits have r ones, a stopped first-fusion prefix has
weight \((u/\theta)^{r/2}\) times its source probability.
Consequently the probability of eventual fusion with at least
m disagreements is at most \((\theta/u)^{\ell/2}\lambda^m\).
This follows first for a finite stopping horizon by summing the
subprobability after its mth disagreement, then by taking limits.

For an iid parity future write \(F_j=\sum_{i<j} b_i\),
\(W_j=2^j3^{-F_j}\), and
\[
 R_j=\sum_{i<j} b_i 2^i3^{-F_{i+1}},\qquad R=\lim_j R_j
\]
in the reals. Thus \(T^j z=(z+R_j)/W_j\) in the dyadic field.
The crucial endpoint change is that \(\mathbb E W_1=1\)
but \(\chi=\mathbb E W_1^p<1\) for \(0<p<1\), by strict
concavity. Subadditivity gives \(\mathbb E R^p<\infty\)
and \(W_j\to0\) almost surely. The law of R has no atoms.
Otherwise its finite nonempty set of largest atoms is stable
under both inverse maps \(y\mapsto y/2,(3y-1)/2\), by the
stationary equation, which is impossible. On eventual fusion
the full marks satisfy \(R(z')=3^k R(z)-C_0\), as is seen
by splitting the sums at fusion, where the tails have a common
future and the multipliers are in ratio \(3^k\). Their
existence on a conull subset of the event follows from image
scaling. In particular \(U\le R(z)+R(z')\).

Here is the occupation estimate used with this identity. For
any stride L and any starting date put \(X_i=R_i^{*p}\), where
\(R_i^*\) is the full mark from the ith sampled date. Conditional
on all bits from the next sampled date onward,
\[
       \mathbb E[1+\eta X_i\mid\text{future}]
           \le 1+\eta\mathbb E R^p+\eta\chi X_{i+1}.
\]
This uses independence of the intervening bits and
\(\chi^L\le\chi\). Fix \(\delta_0=1/32\), choose
\(r_0\in(\chi,1)\), then choose \(\eta>0\) with
\(a=1+\eta\mathbb E R^p\) so close to one that
\(a^{1-\delta_0}r_0^{\delta_0}<1\). The right side is at most
\(g(X_{i+1})(1+\eta X_{i+1})\), with g equal to a up to a large
constant \(K^p\) and \(r_0\) thereafter. Iterating backwards,
\(\mathbb E[(1+\eta X_0)/\prod_{i=1}^q g(X_i)]\le
1+\eta\mathbb E R^p\). Therefore the probability of at least
\(\delta_0 q\) high observations among dates 1 through q is
exponentially small in q uniformly in L. On eventual fusion,
the probability of more than \(2\delta_0 q\) observations with
\(U>2K\) is at most \(C(1+u^{-\ell})e^{-cq}\).

Fix L sufficiently large. A still separate pair with \(k=0\)
and \(U\le2K\) cannot agree in all L bits, since \(2^L\)
would divide a nonzero integer of magnitude at most \(2K\).
With \(k>0\), on an agreeing block
\[
 U_{\rm end}=
   |C_0/3^k-(1-3^{-k})R_L|/W_L .
\]
Thus conditional on any actual source prefix, the probability
of a separate, agreeing block with both endpoints low is at most
\[
 \Pr(W_L>\xi)+\sup_y\Pr(|R_L-y|\le 3K\xi).
\]
The agreeing bits are exactly the fresh source bits on this
event even when the lower state is on the other arm. Choose
\(\xi\) small and then L large to make this at most \(1/16\),
using convergence in probability and nonatomicity. Take
\(q=\lfloor t/L\rfloor\). Unless one of the high-occupation
events or at least \(q/8\) disagreements occurs, at least
\(q/2\) blocks have this property for large q. The union bound
over choices costs at most \(2^q16^{-q/2}\). Together these
estimates prove (2), also for small t by changing C.

## 2. Separating the record heights

Let \(h_M\) be the depth-n density restricted to
\(e^M\le H_n<e^{M+1}\) for an integer \(M\ge0\), and \(h_{M,e}\)
its first-letter pieces. Here e in a subscript denotes the gap
rather than the base of natural logarithms. Uniformly in n,
\[
 \|h_M\|_1\le e^{-M},\quad
 \|h_M\|_3\ll e^{M/3},\quad
 \|h_M\|_2\ll1,\quad \|h_M\|_{3/2}\ll e^{-M/3}.                    \tag{3}
\]
The first inequality is the nonnegative martingale maximal
inequality for \(A_j\). For the second, the infinite law with
\(H_\infty\le 2e^{M+1}\) dominates half of this shell on
depth-n cylinders. Indeed an independent continuation has
maximum at most 2 with probability at least half. Conditional
expectation and the cubic cap estimate of Weaver 146 now give
the bound. The others follow by interpolation. In particular the
density restricted by \(H_n\le e^R\) has \(L^2\) norm \(O(1+R)\)
for \(R\ge0\), also at depth zero.

For \(M\ge m\) write \(J_{M,m}=\sum_{e\ne e'}h_{M,e}h_{m,e'}\).
We claim uniformly in n that
\[
                      \|J_{M,m}\|_1\ll e^{-c M}.                   \tag{4}
\]
For \(m\le(1-\delta)M\) this follows from (3) with exponents
\(3/2,3\). We choose the small positive constant \(\delta<1/10\)
at the end of the comparable-height argument.

Let \(Q(e)=3\cdot4^{-e}\), so \(dQ/dP=A_j\) through time j.
Under Q the logarithm of the multiplier has positive mean
increment \(d=\log3-\tfrac43\log2\). For M large set
\[
                  k=\lfloor(1-2\delta)M/d\rfloor.
\]
For either shell \(b\in\{m,M\}\), discard paths hitting
\(\log A_i\ge b\) before k, or having
\(\log A_k<(1-4\delta)M\) when k is no later than the first
hit. If \(n<k\) all paths in the shell are discarded. The
discarded mass is \(O_\delta(e^{-b-c_\delta M})\). Indeed,
drop the upper shell cutoff to enlarge the bad events, then
change measure at the first hit by time n, where the likelihood
ratio is at most \(e^{-b}\). Each bad event is measurable at
that stopping time. Under Q the early crossing costs
\(O_\delta(e^{-c_\delta M})\) by a union bound over \(i<k\)
and the exponential moment of the centered increments. For
example the upper deviations are at least \(\delta M\), so
one small positive Chernoff parameter works for all those i.
The fixed-k lower deviation is also exponential. By (3) and
interpolation the discarded densities have \(L^2\) norm
\(O_\delta(e^{-c_\delta M/4})\), which suffices for (4).

Every remaining prefix w of length k satisfies
\[
 e^{(1-4\delta)M}\le A_k(w)<e^{M+1},\qquad
 0\le R(w)=B_k(w)/A_k(w)\le (k/3)e^{4\delta M+1}.
\]
The conditional suffix measure, without renormalizing for the
shell test, is bounded by the suffix law with maximum at most
\(e^{4\delta M+1}\). Thus its density has \(L^2\) norm
\(O(1+M)\). The whole affine image lives on the prefix cylinder,
and inside that cylinder is translated and multiplied by a unit
after removal of \(3^k\). Hence the contribution of two prefixes
w and v to the integral in (4) is bounded by
\[
 C(1+M)^2 3^k P(w)P(v)
                \mathbf1_{Z_k(w)=Z_k(v)}.                          \tag{5}
\]
We still require different first letters. No independence after
conditioning on a shell or after imposing a collision is used.

## 3. Paying for the translations

Orient each pair in (5) by \(S_k(v)=S_k(w)+\ell\), \(\ell\ge0\),
at a cost of at most two by summing over both orientations. Let
\(D_w=2^{S_k(w)} B_k(w)\). A collision gives
\[
 \begin{split}
 &0\le\ell\le (4\delta M+1)/\log2,\quad
 h=(2^\ell D_w-D_v)/3^k=2^\ell R(w)-R(v)\in\mathbb Z,\\
 & |h|\le C k e^{8\delta M+2},\qquad
 3^k P(w)P(v)=2^{-\ell} Q(w).
 \end{split}                                                       \tag{6}
\]
The total and numerator determine a gap word uniquely. Indeed
\(D_v-3^{k-1}\) has valuation equal to its last outer-order
gap for \(k>1\), and division by that power of two recovers the
shorter numerator. The final single letter follows from the total.
Thus for fixed \(\ell,h,w\) there is at most one v.

Under the source of §1 conditioned on an initial one, the first
k successive gaps between ones, read in reverse order, have
probabilities \(Q(w)\). The corresponding physical trajectory has
endpoint \((3^k x+D_w)/2^{S_k(w)}\) at its kth new one. For
\(x'=2^\ell x+h\) the word v specifies precisely the same endpoint
at time \(S_k(v)\), by (6). To justify the parities, undo the
specified chronological steps from this odd endpoint in
\(\mathbb Z_2\). Each even inverse is \(y\mapsto2y\), each odd
inverse is \(y\mapsto(2y-1)/3\). Both always have the prescribed
parity, and the resulting initial value is exactly \(x'\).
Thus this is eventual counted fusion. If it had occurred by
paired time \(k-2-\ell\), both penultimate one epochs would still
be ahead, and equal counts and identical futures would force the
same final chronological gap. The distinct first outer letters
preclude that. For small \(\delta\) and large M this time is
positive. By (2), the sum of \(Q(w)\) for each fixed \(\ell,h\)
is at most \(C\theta^{-1}\exp(C\ell-c(k-2-\ell))\). This is
a sum over disjoint genuine gap cylinders.

Summing over (6) and inserting the polynomial factor in (5)
costs at most a polynomial in M times
\(\exp(C'\delta M-ck)\), with \(C',c\) independent of \(\delta\).
Choose \(\delta\) sufficiently small and then fix it. This proves
(4) in the remaining case, with possibly much smaller exponent
from the discarded paths. All bounded M are absorbed by (3).

Finally \(\|J_{M,m}\|_{3/2}\ll e^{2M/3}\) by (3). Interpolation
with (4) gives exponential decay in \(L^{1+\epsilon}\) for some
\(\epsilon>0\). Summing over \(m\le M\) and then M and interchanging
the two arms proves (1). The argument gives no uniform bound for
the value of this density at a prescribed integer.

