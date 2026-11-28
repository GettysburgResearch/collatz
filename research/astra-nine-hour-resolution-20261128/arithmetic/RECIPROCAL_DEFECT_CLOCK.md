# The reciprocal-defect clock on a single escaping ray

**Proposed conditional theorem.** Suppose the ordinary shortcut orbit \(x_t=T^t x_0\) escapes. Write
\[
 H_t=H(x_t),\quad d_t=H_t-x_t,\quad w_t=d_t^{-1},\quad
 s_t=\log(H_t/d_t).
\]
The product defining \(H\) converges by distinct-orbit packing. Every \(d_t>1\), including even states by homogeneous lifting, and \(d_t/H_t\to0\). The [additive defect note](ADDITIVE_DEFECT_AND_ENDPOINT.md) proves these facts and proves divergence of the sum of \(1/d_t\) over odd departures. Here the physical orbit supplies both the signs and the real defects. The argument gives its odd occupation on a second clock, uniformly across individual late windows when the defects tend to infinity.

## Odd occupation

On even and odd departures respectively one has
\[
 w_{t+1}=2w_t,\qquad w_{t+1}=\frac{2w_t}{3-w_t}.
\]
Thus for \(W_N=\sum_{t<N}w_t\to\infty\) and \(O_N=\sum_{t<N,\ x_t\ {\rm odd}}w_t\),
\[
 O_N=\frac34 W_N+\frac12\sum_{t<N,\ x_t\ {\rm odd}}
              \frac{w_t}{3d_t-1}-\frac34(w_N-w_0).                  \tag{1}
\]
This follows by writing the odd increment as \(-w_t/3+2w_t/[3(3d_t-1)]\) and the even increment as \(w_t\). In particular \(\liminf O_N/W_N\ge3/4\). Equality holds as a limit if \(d_t\to\infty\). More generally the equality of this limit to \(3/4\) is equivalent to vanishing relative weight at odd sites in each bounded defect interval. The same finite identity holds between any two dates after replacing the boundary term by their difference.

An odd date increases \(s_t\) by \(-\log(1-w_t/3)\). Every even date leaves it fixed. The increments belong to \([0,\log(3/2))\), and \(s_t\to\infty\). If \(d_t\to\infty\), then for every fixed real \(a<b\), as \(S\to\infty\),
\[
 \sum_{S+a\le s_t<S+b,\ x_t\ {\rm odd}} w_t\longrightarrow3(b-a),
 \qquad
 \sum_{S+a\le s_t<S+b}w_t\longrightarrow4(b-a).                    \tag{2}
\]
Indeed the increments crossing either endpoint tend to zero. The odd increments in this window sum to \(b-a+o(1)\) and their ratio to \(w_t/3\) tends uniformly to one. The correction sum in (1) over the window is \(o(1)\), bounded by its odd weight times \(\sup (3d_t-1)^{-1}\) there. The boundary difference is also \(o(1)\). This proves (2) for every translate, including arbitrary sequences \(S\to\infty\).

## Ordinary power window in every late band

Suppose the packing bound on distinct states is \(\#\{x_t\le Y\}\le C Y^\eta\) with fixed \(\eta<1\). The elementary uniform version in the prior pass gives \(\eta=H_2(3/5)\). [Prior packet and source attribution](../../astra-full-proof-20261128/descent/SURVIVAL_WINDOWS.md)

Put \(R_t=e^{s_t}=H_t/d_t\). There exist absolute \(A,c>0\) for this uniform packing exponent such that for every sufficiently large \(K\),
\[
 \sum_{\substack{K\le R_t<4K,\ x_t\ {\rm odd}\\
        d_t\le A K^{\eta/(1-\eta)}}}w_t\ \ge c.                    \tag{3}
\]
This also holds in the bounded-subsequence alternative for \(d_t\). The first \(R_t\ge K\) occurs below \(3K/2\). The increments through the window sum to at least \(\log(8/3)\). Since \(-\log(1-w/3)\le w/2\) on \(0\le w\le1\), its odd weight is bounded below absolutely. Among its sites with \(D\le d_t<2D\), the ordinary values satisfy \(x_t=(R_t-1)d_t<8KD\). Packing bounds their number by \(C(8KD)^\eta\). Summing over dyadic \(D=2^j B\) bounds the discarded weight with \(d_t\ge B\) by \(C'K^\eta B^{\eta-1}\). Choose \(B=A K^{\eta/(1-\eta)}\). In particular (3) puts a fixed amount of physical weight at \(d_t\ll x_t^\eta\) in every multiplicative band of \(R_t\).

## Local laws and their scope

For \(d_t\to\infty\), center the two-sided binary history at each date with mass \(w_t\) in one fixed-width window as in (2), then divide by its total. Assign arbitrary bits before the initial date. Every subsequential weak limit \(\mu\) on two-sided binary histories satisfies
\[
 \int f(\omega)\,d\mu
 =\int A(\omega_0)f(\sigma\omega)\,d\mu,\qquad
 A(0)=2,\quad A(1)=2/3.                                           \tag{4}
\]
Here \(\omega_0\) denotes the departing parity, \(\sigma\) advances one date, and \(f\) is continuous. On an odd step the difference between \(w_{t+1}/w_t\) and \(2/3\) is uniformly \(o(1)\) in the window. The two shifted endpoints contribute \(o(1)\). The total in (2) has a positive limit. This proves (4) by telescoping, and the proof also works with any passive compact marks transported with the shift.

An explicit probability in (4) has independent Bernoulli bits, fair for indices \(j<0\) and with odd probability \(3/4\) for \(j\ge0\). Weighting its current bit by \(A\) changes it to a fair bit before it moves into the past. All other bits retain their required marginals. This probability has coherent binary and ternary marks. Its \(\mathbb Z_2\) state is the unique state with the specified future parity itinerary, by the finite binary parity bijections. Its \(\mathbb Z_3\) value is recovered by iterating the affine shortcut maps from the infinite past: arbitrarily many past odds insert arbitrarily many factors of three in the slope, while two is a unit. The lifts commute with the shift. The probability supplies a consistency check on (4), with no assertion of an ordinary escaping realization.

Equation (3) retains a moving ordinary polynomial bound that the abstract history law omits. A contradiction between that bound and the long histories of any single ordinary integer would exclude escape. Neither (2) nor (4) supplies control of parity blocks at lengths comparable with \(\log K\) for that comparison. The argument also leaves additional positive cycles open.
