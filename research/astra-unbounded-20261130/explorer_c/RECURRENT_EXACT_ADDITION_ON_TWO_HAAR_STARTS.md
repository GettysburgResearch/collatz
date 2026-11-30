# Exact native addition recurs on almost every binary Schur triple

Let \(U,V\) be independent Haar binary integers and \(W=U+V\). Almost surely there are infinitely many positive raw dates \(j\) at which all three native grades agree and
\[
                      T^j(U)+T^j(V)=T^j(W).
\]
Both equalities concern their actual simultaneous states on this one sampled plane. In particular, for uniform independent ordinary \(u,v\in[1,X]\) and any \(h(X)\to\infty\) with \(2^{h(X)}=o(X)\), the number of such exact returns through \(h(X)\) tends to infinity in probability. On any one *fixed positive ordinary total* \(w\) whose trajectory misses 1, the conditional Haar split \(U,w-U\) instead has only finitely many such returns almost surely. No existence of that latter kind of total is asserted.

## A planar martingale coupled to the three real intercepts

Reveal one low input bit per tick on each free arm. By the affine parity formula, conditional on the two depth-\(j\) prefixes, the next three parities are two independent fair bits and their exclusive-or plus a predictable bit. Indeed the current slopes on the unread high parameters are \(3^{g_1},3^{g_2},3^{g_3}\), all odd, and the third arm depends on their sum. The three bits \(B_i\) are therefore pairwise independent conditionally. The two grade differences \(G=(g_1-g_3,g_2-g_3)\) have centered, bounded increments with constant conditional covariance
\[
             \Sigma=\begin{pmatrix}1/2&1/4\\1/4&1/2\end{pmatrix}.
\]
Write \(Z=\Sigma^{-1/2}G\), \(r=|Z|\); the conditional covariance of the increment of \(Z\) is the identity in dimension two. Its norm is bounded by an absolute \(B\).

Let \(e_i\) be the nonnegative affine intercept in the forward formula \(T^j(X_i)=3^{g_i}2^{-j}X_i+e_i\), viewed as an ordinary dyadic rational (the same formula holds in \(\mathbb Q_2\)). It evolves as \(e_i'=(3^{B_i}e_i+B_i)/2\). Fix \(0<p<1\) sufficiently small that \(q=(1+3^p)/2^{1+p}<1\); the derivative of its logarithm at zero is \((\log3)/2-\log2<0\). With \(Y=\sum_i e_i^p\), concavity and the fair single-bit marginals give
\[
                         \mathbb E[Y'\mid\mathcal F]\le qY+C
\]
with a fixed \(C\). No independent intercept samples are used.

## Recurrence to bounded grade and intercept regions

Take \(R>2B\) so large that \(q(1-B/R)^{-3}<1\), and let \(w(r)=(R+r)^{-3}\). Since \(|r'-r|\le B\), the preceding drift gives
\[
 \mathbb E[w(r')Y'\mid\mathcal F]-w(r)Y
               \le w(r)(C_1-c_1Y),\qquad c_1>0.                     \tag{1}
\]
Let \(f_A(Z)\) equal \(\log r-A/r\) for \(r\) sufficiently large, with any smooth bounded extension on a fixed ball around zero. Taylor expansion at large \(r\), bounded increments, centered first moments and identity covariance give
\[
 \mathbb E[f_A(Z')-f_A(Z)\mid\mathcal F]
       \le -A/(2r^3)+C_2/r^3+C_3 A/r^4 .                           \tag{2}
\]
Here \(\Delta\log r=0\) and \(\Delta r^{-1}=r^{-3}\) in dimension two; the respective third derivative norms on the increment ball are \(O(r^{-3})\) and \(O(r^{-4})\). First choose \(A\) sufficiently large compared to \(C_1+C_2\), then a fixed radius large compared with \(B,C_3\). Equations (1) and (2) make the drift of \(F=f_A+wY+\text{constant}\) nonpositive beyond this radius. Inside it, the drift of \(f_A\) is bounded and \(w\) is bounded below; (1) again gives nonpositive drift whenever \(Y\) exceeds a fixed threshold. Thus \(F\ge0\) is superharmonic off one bounded region \(C_0\). Its sublevel sets have bounded \(r,Y\): first bound \(r\) by the growth of \(f_A\), then use \(w>0\) on that ball.

Almost surely some bounded region is visited infinitely often. Otherwise \(r+Y\to\infty\), hence \(F\to\infty\), and \(C_0\) is avoided after some deterministic integer date. This last possibility has probability zero. Starting at any such date outside \(C_0\), stop \(F\) on its first visit to \(C_0\). The stopped process is a nonnegative supermartingale. By stopping again at its first crossing of height \(H\) before a finite horizon, the conditional crossing probability is at most \(F_{\rm start}/H\). Send the horizon and \(H\) to infinity. A countable union over the possible deterministic start dates proves the claim. This argument does not assert that *bounded* survival outside \(C_0\) is impossible; it yields infinite visits to one of the countably many bounded regions, which suffices for the following uniform control.

## Bounded regions have a uniform chance of exact return

Fix any bound \(D_0\) on \(r,Y\). The [three-arm grade balancer](BINARY_CYLINDERS_ON_ORDINARY_SCHUR_TRIPLES.md) now equalizes all three total grades in \(O_{D_0}(1)\) steps. This remains possible after arbitrary depth; it depends on the grade gaps, and all needed next 11-bit residues are selected on the same two free inputs. During this bounded number of steps each intercept stays \(O_{D_0}(1)\). At the tie the state difference \(T^j(W)-T^j(U)-T^j(V)\) equals the ordinary integer \(e_3-e_1-e_2\): the original equal-slope terms cancel, and substituting integer representatives gives integrality. The earlier 11/4 contraction and nineteen exact displacement resets therefore force zero in another \(O_{D_0}(1)\) ticks, without losing equal grades at the endpoint. If desired the contraction may first run until each intercept is bounded by a universal constant, since \(e_i'\le 81 e_i/2048+8320/2048\) per such block. Use at least the final nonempty reset so the return is strictly later than the trial date.

Every selected pair of binary extensions of length at most \(H(D_0)\) costs probability at least \(4^{-H(D_0)}\) in fresh bits. On an event of infinitely many visits to the bounded region, start the next trial only after the preceding trial's \(H(D_0)\)-tick window. The conditional chance of success at every new trial is bounded below by this positive constant. The probability of \(k\) completed unsuccessful trials without a success is at most \((1-4^{-H(D_0)})^k\), by successive conditioning; a missing trial does not count toward this event. Thus almost surely infinite trials give a success, and restarting after each finite date gives infinitely many successes. Take the countable union over integer bounds \(D_0\). This handles bounded trapping as well as excursions tending to larger grade or intercept.

## Ordinary transfer and the exceptional fixed-sum test

At equal grades, exact addition is just equality of the three dyadic intercepts in the indicated signed sum, so the entire count through \(h\) is decided by \(u,v\bmod2^h\). The product distribution of two uniform ordinary inputs up to \(X\) differs from their Haar residue distribution by \(O(2^h/X)\) in total variation. Almost-sure divergence of the Haar count now proves the claimed divergence in probability on actual ordinary pairs.

In contrast, if a fixed positive ordinary \(w\) misses 1 it never visits 2, and each of its odd states is at least 3. Its shortcut evolution satisfies \(1\le T^j(w)\le w 2^{-j}(10/3)^{Q_j(w)}\), because at an odd input \(a\ge3\) one has \(3a+1\le(10/3)a\). Thus \(Q_j(w)\ge(\log2/\log(10/3))j-O_w(1)\), with slope strictly greater than \(1/2\). Conditional on total \(w\), the first binary summand \(U\) is Haar and its individual grade is exactly binomial \((j,1/2)\), by the parity-word bijection. The probability even of \(Q_j(U)=Q_j(w)\) is exponentially small at late \(j\). Summation excludes infinitely many synchronized returns on almost every such split. This yields a sufficient ordinary route: positive conditional probability of infinitely many exact returns at every fixed positive total would force Collatz. The two-input theorem gives that recurrence at Haar-almost-every binary total by Fubini; it provides no such pointwise conclusion over the countable positive ordinary totals.
