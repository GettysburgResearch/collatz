# Stationary joint parity with a biased driver

**Proposed written theorem.** The chart map is the one in [KAKEYA](KAKEYA.md), now with bias \(p\in(0,1)\) in the free input. Write \(h=H_2(p)\), \(b=|1-2p|\) and \(r\ge1\) for the number of other arms. Every chart consists of odd binary units \(A_i\) and binary integers \(B_i\). Given the chart, sample a binary integer u with independent T parities of probability p for one. Set \(Y_i=A_i u+B_i\), \(e=u\bmod2,\ f_i=Y_i\bmod2\). Thus
\[
         A'_i=3^{f_i-e}A_i,\qquad
         2B'_i=3^{f_i}B_i+f_i-A'_i e .                           \tag{1}
\]
Only e drives the update, and the next driver \(Tu\) is fresh. We study stationary probability laws for the chart.

**Theorem.** Remove exact duplicates of affine arms, including duplicates of the driver. On each fixed equality pattern and each fixed vector of slope cosets, the remaining slopes are independent Haar within their cosets, and all offsets are independent Haar, independent of those slopes, provided
\[
           h>b\,\left|\log_2\frac{p}{1-p}\right| .              \tag{2}
\]
For a single other arm the conclusion holds at **every** \(0<p<1\). In particular the joint words consist of the original biased driver and mutually independent **fair** words independent of it. Condition (2) includes \([1/4,3/4]\). At the worst endpoint it reduces to \(2>(5/4)\log_2 3\), or \(256>243\).

The biased driver destroys the simple martingale property of the slope changes. The proof uses conditional entropy of the compact slope extension, Fourier projection in the finite binary groups, and an exponentially decaying conditional drift. The final comparison of two rates in §5 prevents two individually fair arms from tracking one another's counts too closely.

## 1. Ergodic reduction and the slope as side information

Work under an ergodic stationary law. One can take the ergodic decomposition of the stationary path of charts and driving bits. The driver remains fresh conditional on the current chart and past in almost every component. Indeed for each bounded cylinder test of those coordinates its product with the next centered driver bit averages to zero by the martingale strong law, and applying the ergodic theorem to a countable generating family gives the assertion. Equalities of charts are absorbing and stationarity excludes new ones. Restrict to a fixed equality pattern and keep one representative of each distinct arm. Fix the slope cosets, writing each \(A_i=\pm3^{S_i}\), \(S_i\in\mathbb Z_2\). The parametrization follows from the order of 3 modulo \(2^k\) as in KAKEYA. Each level changes by \(f_i-e\).

Let \(W_t=(e_t,f_{1,t},\ldots,f_{r,t})\) in a two-sided stationary version, and write its entropy rate as \(h+d\), \(0\le d\le r\). **Revealing the entire initial slope vector costs zero entropy rate.** In fact, for each m the vector of levels \(S_t\bmod2^m\) can be transported in either direction along a given word. By the chain rule
\[
 H(W_{[0,n)}\mid S_0\bmod2^m)
  =\sum_{t=0}^{n-1} H(W_0\mid W_{[-t,0)}, S_0\bmod2^m).
\]
The left side differs from the unconditional entropy by at most rm. The limiting summand equals \(h+d\) for every m. Increasing m to infinity and using monotone convergence of conditional entropies gives
\[
 H(W_0\mid W_{(-\infty,0)},S_0)=h+d.
\]
The same chain rule with the full levels now gives
\(I(W_{[0,n)};S_0)=o(n)\).

## 2. A projection gain

Suppose temporarily that
\[
                         H(S_0\bmod 2^n)=rn-o(n).               \tag{3}
\]
We show \(d=r\). All logarithms in this part are binary. Denote by \(\nu\) the chart law. In view of the order formula for 3, (3) also holds for the slopes A. For every \(\epsilon>0\), at every sufficiently large scale n except on a set of probability tending to zero, we have
\[
 \begin{split}
   \nu_A(A\bmod2^n)&\le 2^{-(r-\epsilon)n},\\
   \Pr(B\bmod2^n\mid A)&\le 2^{-(d-\epsilon)n}.
 \end{split}                                                    \tag{4}
\]
Here the probabilities are evaluated at the random observations, and the second condition uses the exact slopes. The first follows from the entropy deficit, or the expected log likelihood relative to uniform measure. For the second, Shannon–McMillan–Breiman gives typical word mass \(2^{-(h+d+o(1))n}\). Conditioning on A increases its logarithm by \(o(n)\) in probability by §1. In these likelihood comparisons, the expected negative part of the log likelihood ratio under the numerator law is bounded by an absolute constant, by integrating the tail \(2^{-t}\). Given A, the word bijectively encodes \((u\bmod2^n,B\bmod2^n)\), since parity coding is triangular in every coordinate. The conditional mass factors into the driver probability and the conditional offset probability. The driver contribution is \(2^{-(h+o(1))n}\) in probability. This proves (4).

Fix \(0<\lambda<1\). For each large N keep only chart samples satisfying (4) at a grid of scales from \(\lambda N\) to N with mesh at most \(\lambda N+1\). There are \(O_\lambda(1)\) scales and the retained mass tends to one. Normalize the restriction to get \(\tilde\nu\). Similarly restrict the driver law, independently, to ensure its residues have mass at most \(2^{-(h-\epsilon)n}\) before renormalization at those scales. Call the new law \(\tilde\mu\). At every \(1\le j\le N\), using the preceding grid scale or zero, we have
\[
 \max_{a,z}\tilde\nu(A=a,B=z\bmod 2^j)\le
       2^{-(r+d)j+O_r((\epsilon+\lambda)N+1)},\qquad
 \max_x\tilde\mu(x\bmod2^j)\le2^{-hj+O((\epsilon+\lambda)N+1)} . \tag{5}
\]
For the chart bound, integrate the second inequality of (4) on each slope residue using the first one.

Conditionally on a driver value x, project the chart to \(Ax+B\bmod2^N\). Average its collision probability over \(\tilde\mu\). By Parseval it equals
\[
 2^{-rN}\left(1+\sum_{j=1}^N\sum_{\xi\ {\rm primitive}\bmod 2^j}
            \int |\widehat{\tilde\nu}_j(x\xi,\xi)|^2\,d\tilde\mu(x)\right),
\]
where a primitive vector has some odd coordinate, and the Fourier transform of a probability is its expected character. For each fixed primitive \(\xi\), the first frequency runs injectively as x varies modulo \(2^j\). Apply the driver bound of (5), then sum over **all** pairs of frequencies. At scale j the resulting sum inside parentheses is at most
\[
             2^{-hj+O_r((\epsilon+\lambda)N+1)}
              2^{2rj}\max_{a,z}\tilde\nu(A=a,B=z\bmod2^j)
        \le 2^{(r-d-h)j+O_r((\epsilon+\lambda)N+1)} .
\]
Shannon entropy dominates negative log collision probability. By Jensen, the conditional entropy of the projected vector given the driver is at least
\[
      \min(r,d+h)N-O_r((\epsilon+\lambda)N+\log(N+1)).
\]
Undo the restrictions via the original mixture, which keeps a proportion tending to one. Conditioning on the full driver or its first N binary digits gives the same projected entropy. By parity coding its rate is d. Letting the two tolerances go to zero proves \(d\ge\min(r,d+h)\), hence \(d=r\).

This is maximal entropy for the output, so the entire letter process is iid with the claimed law. Moreover §1 shows the entropy at each date even given the full slope and the word past is maximal. The driver bit is independent of those data and has entropy h. Consequently all finite future words have the same product law conditional on the full initial slope, by the chain rule. Inverting the chart at every depth shows that B is product Haar independent of A. Finally (3) itself implies Haar levels once the product future law conditional on S is known. Stationarity makes their law invariant under convolution by the increment law. On every finite level the increments generate the group (each standard basis vector has positive probability), so the level law is uniform.

## 3. The single other arm

For \(r=1\), mark the dates where \(B_t\) is odd. At such a date the level jumps one step right with probability \(1-p\) and left with probability p. Otherwise it holds. Stationarity on residues modulo \(2^j\) makes the marked subprobability invariant for this nearest-neighbor walk, hence uniform up to its mass. The same is true of the level just after a mark. There is almost surely a future mark, because an infinite run of identical parities would mean \(u=Au+B\), which off the diagonal specifies at most one driver value of an atomless law. A Haar-null set of levels cannot be charged after any last mark. Looking back successively farther by stationarity, the mass with no preceding mark tends to zero. Thus S has an absolutely continuous law. This implies (3), by truncating its density before estimating the entropy. Section 2 proves the one-arm result.

## 4. A martingale with the same asymptotic fluctuations

For any number of arms, §3 gives the product chart marginal for each single arm. Let P denote transition by an independent driver bit on one chart in a fixed sign coset. Let \(m(C)=1_{B\ {\rm odd}}\). Then
\[
             \|P^t(m-1/2)\|_2\ll (p^2+(1-p)^2)^{(t-2)/2}           \tag{6}
\]
for \(t\ge2\) under its stationary law. To see this, use two independent drivers u and v through the same random chart. If \(v_2(u-v)<t-2\), then conditional on u,v, the two images \(Au+B,Av+B\) have independent fair T parities at date t. Indeed the first image is Haar independent of A. Given it, the second differs by \(A(v-u)\), uniform after conditioning on A modulo eight on a coset modulo \(2^{v_2(u-v)+3}\) since A has a fixed sign coset. After t steps its parity is fair by the triangular bijection. Each mismatch also uses its own fixed driver bit. The exceptional event has probability \((p^2+(1-p)^2)^{t-2}\), proving (6).

We need a slightly better tail rate. For each small \(\epsilon>0\) and each \(\delta>0\), for all sufficiently large t,
\[
        \Pr(|P^t(m-1/2)|>\delta)
                         \ll_{\epsilon,\delta} 2^{-(h-\epsilon)t}.       \tag{7}
\]
Restrict the drivers to prefixes of length \(t-2\) of individual probability at most \(2^{-(h-\epsilon)t}\). The discarded driver mass tends to zero uniformly in the chart, because the choice uses only driver bits. For two restricted drivers the exceptional coincidence probability is at most \(2^{-(h-\epsilon)t}\), giving (7) by the second-moment argument. Each slope coset modulo eight can contain two residues. In the preceding calculation one may condition on that residue as well, taking the mixture afterwards.

Put
\[
   G(C)=(1-2p)\sum_{t\ge0}P^t(m-1/2)(C),
       \qquad D_{i,t}=f_{i,t}-e_t-(1/2-p).
\]
The series converges absolutely almost surely and in \(L^2\) by (6). The vector with coordinates
\[
          M_{i,t}=D_{i,t}+G(C_{i,t+1})-G(C_{i,t})                 \tag{8}
\]
is a stationary square-integrable martingale difference for the natural past including the chart at time t. Indeed \((1-P)G=(1-2p)(m-1/2)\). The difference of partial sums between M and D is bounded in \(L^2\) independently of the number of dates.

For later use, if \(b>0\), every \(\gamma<h/b\) satisfies
\[
                 \Pr(|G(C_1)-G(C_2)|>x)\ll_\gamma 2^{-\gamma x}.       \tag{9}
\]
Here the two charts need only have their correct marginals. To verify it, for a large integer N the sum through \(N-1\) in the difference is bounded by \(bN\). For \(N\le t<KN\) apply (7) to both charts with a small fixed tolerance \(\delta\), and sum the exceptional probabilities. For \(t\ge KN\) use (6) and Markov to make the probability that the remaining absolute sum exceeds 1 smaller than \(2^{-hN}\), by a sufficiently large fixed K. Thus the threshold \(bN+2bK\delta N+1\) has tail \(O(2^{-(h-\epsilon)N})\). This gives (9) by choosing \(\epsilon,\delta\) small.

## 5. Why the covariance cannot vanish in a difference direction

First take two other arms. If the covariance of M were singular, some nonzero linear combination of the partial sums of D would be bounded in \(L^2\). Its covariance with the centered driver count, divided by elapsed time, would tend to zero. By §3 both output counts are individually independent of the driver, so the coefficients must sum to zero. We would have \(M_{1,t}=M_{2,t}\) almost surely. Thus
\[
            U_t=G(C_{1,t})-G(C_{2,t}),\qquad
            U_{t+1}-U_t=f_{2,t}-f_{1,t}.                        \tag{10}
\]
Mark mismatches of the two output bits. The event of a mark is predictable, determined by the two offset parities. It has positive probability, since two different affine functions cannot agree on an atomless driver. At a mark the increment in (10) is either sign with conditional probabilities at least \(a=\min(p,1-p)\). At all other times U holds. For \(b=0\) this already contradicts \(G=0\).

The fractional part of U is invariant and hence constant by ergodicity. On the resulting translate of the integers let \(J_l\) denote the probability of being at the l-th site and marked. Stationarity on the half-line through that site equates the upward flux from l and the downward flux from \(l+1\). Therefore
\[
                   J_{l+1}\ge \frac{a}{1-a} J_l .
\]
Starting at a site of positive marked mass we get a lower tail bound incompatible with (9) whenever \(h/b>\log_2((1-a)/a)\). This is exactly (2). Thus the two-arm covariance is positive definite.

For \(r\ge3\) proceed by induction after completing §6 at \(r=2\). All pairs of outputs then have product fair laws. Together with §3 this gives the asymptotic covariance matrix of D, and hence the covariance of M, as
\[
             \tfrac14 I_r + p(1-p)\mathbf 1\mathbf 1^{\mathsf T}.
\]
In particular it is positive definite.

## 6. Full direction entropy

With positive definite covariance \(\Sigma=\mathbb E M_0 M_0^{\mathsf T}\) we show (3). Conditionally on the initial chart, the normalized sum of the D's over n dates tends in law **in probability** to the nondegenerate normal of covariance \(\Sigma\). Here are details for the conditional statement. For a scalar projection first truncate the corresponding martingale increment at a fixed absolute size R and subtract its conditional mean given the current chart. This bounded stationary difference has conditional variances whose average converges in \(L^1\) to their mean by ergodicity. At any fixed frequency, multiply the exponentials of the scaled increments by the exponentials of half the corresponding scaled conditional variances, with the frequency squared included. Taylor expansion gives conditional means \(1+O_R(n^{-3/2})\) at each step. The products have bounded absolute value for fixed R. Telescoping given the initial chart gives \(L^1\) convergence of the conditional characteristic functions to the normal ones, after replacing the average variance by its limit. The discarded centered increments have normalized sum bounded in \(L^2\) by an amount tending to zero with R, by orthogonality. The coboundary in (8) also disappears. This proves the characteristic function assertion for the original vector.

For clarity, the conditional distributions are tight in probability by the unconditional second-moment bound. Convergence in probability in the weak topology follows, for instance, by integrating the characteristic function errors against smooth compactly supported Fourier tests, then using tightness and finitely many tests on a large compact set. The uniform-in-rectangle formulation follows by a finite grid since the Gaussian marginals have continuous distribution functions.

Now use the high-to-low block argument of [KAKEYA, §1](KAKEYA.md#entropy-from-high-bits-down). At depth j take \(n=4^j\). The grade displacement is the sum of D plus the deterministic translation \(n(1/2-p)\mathbf1\). Given the initial chart, absorb the latter into the initial representative before taking residues. A block of l bits ending at position \(j-1\) in each coordinate then has conditional entropy at least
\[
                        rl-O_\Sigma(1)-o_{j\to\infty;l}(1)
\]
from the bounded density of the periodized limit. The carry to all higher bits has bounded conditional entropy on average, since after removing the known initial translate its second moment is bounded. Subtracting that constant gives the same lower bound conditioned on all higher bits through any fixed final depth. Stationarity, the chain rule in descending blocks and the limits in depth followed by l give (3). Using §2 completes the induction.

## Boundaries

The result classifies stationary laws. It allows diagonal components. Away from exact coincidence, a varying sequence of initial charts can still approach the diagonal at increasing depths. For arbitrary fixed charts it takes an extra argument to control such residence. The [late-merging theorem](LATE.md) concerns a separate, finite event with an exact terminal condition. Neither result implies universal descent for ordinary integers.
