# Witnesses shorter than the initial parity agreement

**Exploratory analytic extension.** This note proposes to remove the delay condition in [UniformBranchWitnesses.md](UniformBranchWitnesses.md). Its argument is longer and uses the internal prospective-map proof of [FLOW](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md), not merely its theorem statement. All analytic inputs there and in the companion note are retained. The key additional claim to check is the conditional transfer at a fixed exceptional interval of digits, §§2–4 below. The other note is independent of this extension.

Use the same coloring \(f\), density \(p\), and directed cutoff as in the companion note, and write \(\gamma=\log_2 3\), \(\mu=1-\gamma/2\). We work with the ordinary positive shortcut only.

**Claim.** For any fixed \(0<\delta<C\), every ordered pair of distinct depth-\(n\) branches and every positive completion octave \(2^m\le z<2^{m+1}\) with \(\delta n\le m\le Cn\), the fraction giving the ordered colors \((1,0)\) is \(\gg_{f,\delta,C} n^{-1/2}\) once \(n\) is sufficiently large. In particular
\[
                    \log Z_{\rm dir}(n)=o(n).
\]
The common list bound of \(O_{f,\delta,C}(n^{3/2})\) remains valid in every such octave. This does not give a polynomial bound on the largest completion.

## 1. The delayed pair

Only equal slopes need a new argument. Write
\[
 X=3^a z+u,\qquad Y=3^a z+v,\qquad
 v-u=2^t d,\quad d\text{ odd}.
\]
We can take \(t\ge\delta n/2\) by the companion note. Work along any sequence, passing to a subsequence with
\[
 m/n\to M,\qquad \gamma a/n\to A,\qquad t/n\to T .
\]
Here \(M\ge\delta\), \(\delta/2\le T\le A\) by the intercept bound. Take
\[
 \rho=\delta/10^5,\quad r=\lfloor\rho n\rfloor,\quad
 b=t-r,\quad c=t+r,\quad R=\delta/3,\quad
 J=(M+A-R)/\mu,\quad j=\lfloor Jn\rfloor .
\]
In particular \(M+A-\mu(T+\rho)>M\). The first \(t\) parities on the two arms agree **exactly**. We use the interval of steps \([b,c)\) to separate their odd counts by order \(\sqrt n\). The resulting event may have probability only a negative power of \(n\), so applying a qualitative unconditional limit on that event would be invalid.

Choose a baseline \(g_0=\lfloor b/2\rfloor\) and write
\[
        W=\lfloor 3^{g_0}2^{-b}X\rfloor.
\]
We first give a conditional version of the progression machinery for **any** event \(E\) depending only on \(W\bmod 2^{2r}\) with probability \(P_E\ge n^{-2}\) under uniform digits. We use original cofactor subintervals of consecutive \(z\)'s of length \(2^{Sn+o(n)}\), where \(M-R\le S\le M\).

## 2. Grids outside a conditioned interval

Use prospective coordinates from FLOW §2. At ordinary steps \([s_i,t_i)\), with initial grade \(g_i=s_i/2+O(\sqrt n)\), read
\[
 \lfloor 3^{g_i}2^{-s_i}X_i\rfloor \bmod 2^{t_i-s_i},
 \qquad
 \lfloor3^{D_i}\{3^{g_i}2^{-s_i}X_i\}\rfloor,
 \qquad 0\le D_i=O(\sqrt n).
\]
Each \(X_i\) is either \(X\) or \(Y\). Only their common coefficient of \(z\) matters. Fix \(\sigma>0\) small. Require ordinary steps to end by \(j-\sigma n\), to have total length at most \(\lambda n\), and to start at least \(n^{2/3}\) after zero. The number of intervals is fixed. The gaps among them and from \([b,c)\) must be at least \(n^{2/3}\). For sufficiently small \(\lambda>0\) depending on \(\sigma,\delta\), the joint law of the ordinary grids and the exceptional grid \(W\bmod 2^{2r}\) is within \(O_L(n^{-L})\) of the product uniform law in total variation for every fixed \(L\). This estimate is uniform over the subintervals. In particular the conditional law given \(E\) has the same approximation on the ordinary grids.

Here are the details of the extra margin needed in the Subspace Theorem step. Include the exceptional grid as an additional interval with grade \(g_0\), no fractional coordinate and times \((b,c)\). For each torus slope \(\alpha_i=3^{a+g_i}2^{-t_i}\) use Fourier orders \(2^{t_i-s_i+\lceil n^{3/5}\rceil}\). For a nonzero vector \(l\) in this box split into two cases.

* When the exceptional frequency is zero take a fixed \(\beta>0\) much smaller than \(\min(\delta,\mu\sigma)\), and take \(\lambda<\beta/10\). Then \(\log_2|\alpha_i|/n\ge -S+5\beta+o(1)\) for every active ordinary coordinate, since it is at least \(A-\mu J+\mu\sigma-\lambda\).
* When the exceptional frequency is nonzero use \(\beta=\delta/100\) for this case. The logarithmic slope of that coordinate divided by \(n\) tends to \(A-\mu T-(1+\gamma/2)\rho>0\). Require also \(\lambda+2\rho<\beta/5\) with this second choice. This case has a margin **independent** of the back-off \(\sigma\).

In either case
\[
        \big\|\sum_i l_i\alpha_i\big\|_{\mathbb R/\mathbb Z}
                   \ge 2^{(-S+\beta)n}
\]
for all sufficiently large \(n\). To check this, put \(N=\max t_i\) over active indices, \(Y_i=2^N l_i\alpha_i\), and include \(Y_0=2^N l_0\) only if the nearest integer \(l_0\) to the sum is nonzero. Use coordinate forms at 2 and 3 and the sum minus \(Y_0\) at infinity in place of \(Y_0\). Under a violation the product of absolute values is at most \(2^{(-S+\beta)n}\prod_i |l_i|\). If \(l_0=0\), replace one active coordinate by the sum instead, dividing that bound by \(|l_i\alpha_i|\). Choose the exceptional coordinate for this division when active. The resulting bound is exponentially small in both cases, including as \(\sigma\) is taken small **after** the large-\(n\) limit. Heights are at most exponential. As in FLOW §2, primitive scaling and the rational Subspace Theorem give finitely many proper rational subspaces, or an immediate contradiction in dimension one. The ranges
\[
 N-t_i\le v_2(Y_i)\le N-s_i+\lceil n^{3/5}\rceil
\]
are separated by diverging gaps, also from \(v_2(Y_0)\ge N\) when present. No fixed rational relation can persist.

Convolve with the product of Fejér kernels of those orders. Each nonconstant Fourier coefficient before convolution is at most \(2^{-\beta n+o(n)}\) by the geometric sum bound. Sum within the two cases separately. The mode count is at most \(2^{(\lambda+o(1))n}\) or \(2^{(\lambda+2\rho+o(1))n}\), respectively, so the smoothed density tends uniformly to one with exponential error. A displacement exceeding \(2^{-(t_i-s_i)-n^{3/5}/2}\) has probability \(O(2^{-n^{3/5}/2})\). The corresponding boundary strips of the smoothed law have probability \(O(3^{D_i}2^{-n^{3/5}/2})\). This gives the asserted error before smoothing. The same calculation for a single unconditioned grid applies to short seams of length \(O(n^{2/3})\) even when touching the exceptional interval, provided the start is separated from zero.

## 3. The conditional count limits

For the full octave or the bins of logarithmic depth \(\lfloor\delta n/16\rfloor\), the preceding calculation also permits end time \(j\), since \(S>M-R\) with a fixed positive margin. For the smaller cofactor cells with \(S=M-R\) keep the strict back-off. In either case the margin to the terminal entropy threshold is fixed and positive.

Work under the conditioning \(E\). Before \(b\), follow the actual trajectory from \(X\), which has the same counts as the one from \(Y\). After \(c\), for **one arm at a time**, take a prospective start at an exact grade \(q=c/2+O(\sqrt n)\),
\[
          \lfloor 3^q2^{-c} X_i\rfloor+e,\qquad |e|\le n^D .
\]
The integer error may be chosen adaptively, for any fixed \(D\). Through every permitted end time, the pre-interval and post-interval centered odd counts divided by \(\sqrt n\) have independent Brownian limits, each with variance rate \(1/4\) per unit of scaled duration. Post-interval counts here are **increments** from the prescribed grade. The affine residuals at all fixed cuts remain bounded by fixed powers of \(n\) with probability tending to one. No joint independence of the two different post-interval arms is claimed.

To justify this use of FLOW, first truncate each ordinary time segment by gaps of \(\lceil n^{2/3}\rceil\) at zero and at the conditioned interval. On the remaining segments use its §§1, 3 and 4, with these details.

* All single short-interval grids and all separated families with sufficiently small total duration have the required conditional law by §2 above. The coefficient and intercept may switch from \(X\) to \(Y\) between the two segments. The estimates in FLOW §3 for polynomial residuals and order of the limiting maps are events on single prospective grids. They therefore hold in the conditional law, with the original error tending to zero. We do not divide those qualitative errors by \(P_E\).
* For touching ordinary intervals in either segment, the inward-squeeze argument of FLOW (9) applies. Each full short interval has the required marginal law, and the comparison on its inward subinterval applies simultaneously to all polynomial offsets and all grades in the chosen compact normalized range. This gives independence for touching intervals of sufficiently small total duration. The same order comparison gives the subdivision identity within each segment. Deterministic endpoint sequences differing by \(O(n^{2/3})\) from their limiting scaled positions are centered at their **actual** dates, so no displacement of the mean remains.
* Apply the low-degree product argument of FLOW §1 to the collection of short pieces from both segments. That argument uses only independence of disjoint subpieces of small total duration and subdivision within each piece. It does not require a map across the omitted interval. It yields independence across all the pieces in both segments. The bracket argument of FLOW §4 now propagates the actual count on each segment, also from any polynomial initial error. At the first cut of the post-interval segment the normalized starting grade has a deterministic limit after taking a subsequence. At subsequent cuts continuity at the independent limiting input gives the same conclusion for adaptive errors.

Finally the discarded seams do not affect those limits. For each seam take a single unconditioned prospective grid at its beginning with all grades within \(K\sqrt n\) of half the date and all offsets of polynomial magnitude. At time zero just use the actual initial binary word, which is uniform up to exponentially small error. The marginal parity word of each candidate is fair up to superpolynomially small total variation by §2 without the exceptional grid. Over \(O(n^{2/3})\) steps the centered displacement exceeds \(n^{5/12}\) with superpolynomially small probability by Hoeffding. The moment estimate for the residual in FLOW §3 gives a polynomial bound with failure \(O(n^{-L})\) for any desired fixed \(L\), by choosing its exponent large enough. Take a polynomial union over the candidates and dates, then divide by \(P_E\ge n^{-2}\). These bounds apply at the random grades by first restricting to a large compact normalized range and then sending that range to infinity. Thus each seam changes the centered count by \(o_{\Pr}(\sqrt n)\) and costs only a new polynomial error bound. This completes the conditional use of the count limits.

In particular, for any fixed \(\omega>0\), the extra event
\[
      I=\{g_0\le Q_b(X)\le g_0+\lfloor\omega\sqrt n\rfloor\}
\]
has conditional probability tending to some \(p_I>0\) uniformly on the cofactor subintervals under consideration. It leaves the future count limit unchanged. For a large enough fixed \(D_0\), with conditional probability tending to one given \(E,I\) the true state at \(b\) differs from \(\lfloor3^{Q_b}2^{-b}X\rfloor\) by at most \(n^{D_0}\). The choice of \(D_0\) only needs the pre-interval estimates, with their fixed margin independent of the later back-off.

## 4. Returning from conditional counts to labels

Suppose that on \(E,I\), except for conditional probability \(o(1)\), the chosen arm reaches at time \(c\) **one fixed grade** \(q=c/2+O(\sqrt n)\), with polynomial residual in the formula of §3. Assume this for the full bins and each of the smaller subintervals above. The event constructed in §5 will have this property for both arms. Put
\[
 H=m+\gamma(a+q)-c,\qquad l=\lfloor\delta n/16\rfloor.
\]
On each of the \(2^l\) bins of \(y=z/2^m\in[1,2)\), the conditional mean of \(f(X_i)\) given \(E,I\) equals the ordinary bin mean of \(f(\lfloor2^H y\rfloor)\) up to a uniform \(o(1)\).

Here is a proof using the transfer mechanism of [PAIR](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/PAIR.md). The comparison sample is a uniform integer in the corresponding height-\(H\) bin, run for \(j-c\) steps. Its normalized count has the same limiting normal law as the conditional post-interval increment, by FLOW at unit spacing, since the remaining width at clock \(j\) has exponent \(R-\delta/16>0\). All labels persist to the cut with probability tending to one. For the original sample up to \(c\) one can even use the worst-case halving bound, since \(M+A>T+\rho\). Thereafter use the partition and halving argument in the companion note with the conditional count limits. Use the same argument on the comparison sample.

Partition the centered increments at \(j\) in a fixed compact normalized range into bins of width \(\eta\), and take one such bin with lower integer count \(d_*\). Define the base integer on each sample by
\[
 w=\lfloor 3^{q+d_*}2^{-j}X_i\rfloor,\qquad
 w'=\lfloor 3^{d_*}2^{-(j-c)}\lfloor2^H y\rfloor\rfloor
\]
respectively. Both are uniform up to \(o(1)\) total variation on the same interval of length \(2^{(R-\delta/16)n+o(n)}\). Indeed the original full preimage cells have cofactor length \(2^{(M-R)n+o(n)}\), and conditioning on \(E,I\) multiplies each cell's mass by \(P_E(p_I+o(1))\) before renormalization, uniformly by §§2–3. Endpoint fragments can be covered by complete adjacent cells. The original intercept's contribution in the base integer is \(O(2^{(R-M)n+o(n)})\). The comparison preimage cells have exponentially many integers since \(j-c\) has positive linear size.

On either sample the expectation of any test of the base integer bounded by one, times the indicator of the count bin, is the uniform test mean times the limiting bin probability, up to \(o(1)\). For this statement first back off the **observed time**, retaining the same base integer, by \(\sigma n\) steps. On every original full cell §§2–3 give the common earlier normal limit conditionally on \(E,I\), since \(S=M-R\) still leaves a margin \(\mu\sigma\). On the comparison cells use the corresponding ordinary unit-spacing result. On the entire bin of \(y\) the change in centered count over the deleted steps divided by \(\sqrt n\) tends to a normal with variance \(\sigma/4\) on both samples. Trim small margins at the boundaries of the count bin and let \(\sigma\) tend to zero. This proves the test statement by continuity. The separate Fourier budget in §2 is essential at this step.

When the count lies in the selected bin, the terminal integer on either sample belongs, up to probability \(o(1)\), to the family
\[
      3^d w+e,\qquad 0\le d\le\eta\sqrt n+1,\qquad
                     |e|\le 3^d+n^{D'}
\]
or its version with \(w'\), by the polynomial residual control. By [the mixed-family estimate (1)](https://github.com/GettysburgResearch/collatz/blob/2299d6c35a35a912ea850cee8144ea1b39c43b1d/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md), every member has the same label as its base outside a set of uniform bases of probability \(O(\eta)+o(1)\). Take a fresh-bit length strictly below \((R-\delta/16)n\), so complete periods apply and heights stay above exceptions. The log weight and grade span in that estimate are \(O(\eta\sqrt n+\log n)\). Apply the test statement to this exceptional-base indicator and the base label. The comparison error on a count bin is \(O(\eta)\) **times its limiting probability**, plus \(o(1)\). Sum over the fixed bins, enlarge the compact range and let \(\eta\downarrow0\). This proves the conditional mean claim.

## 5. A short conditioned segment that opens a macroscopic count gap

Construct events under the uniform law on the low \(2r\) bits of \(W\). On \(I\) and the residual event of §3, the true first arm at \(b\) belongs to the family
\[
   3^h W+e,\quad 0\le h\le\lfloor\omega\sqrt n\rfloor,\qquad
                 |e|\le3^h+n^{D_0}+1,
\]
with initial effective grade \(g_0+h\). These include the reference arm \(W\) of grade \(g_0\). The mixed-family estimate gives failure probability \(O((\omega\sqrt n+\log n)/\sqrt r)\) for all the arms to have merged in both integer and effective grade by step \(t\). Choose a sufficiently small fixed \(\omega>0\), so success has probability at least three quarters for large \(n\). Also require the common grade \(g\) at time \(t\) to be within \(K\sqrt n\) of \(t/2\). By the binomial reference law this leaves probability at least one half for large fixed \(K\).

Thus at \(t\) the first arm is the reference endpoint \(U=T^rW\) of effective grade \(g\), and the second is exactly \(U+3^g d\) with the same grade. Indeed for every original pair the initial difference \(2^td\) has undergone identical parities for the first \(t\) steps. The new difference is odd. The second half of the controlled grid still consists of \(r\) fair bits of the reference endpoint because the unread slope is odd.

The next step opens a gap of one. During the remaining \(r-1\) steps, the positive-level jump walk and holding estimates in the companion note show the following. With probability \(\gg 1/\sqrt n\) the two terminal grades \(q_X,q_Y\) satisfy
\[
 |q_X-q_Y|\ge c_*\sqrt n,\qquad
 |q_i-c/2|\le K_*\sqrt n\quad(i=X,Y)
\]
for fixed \(c_*>0\) small and \(K_*\) large. Here are details to control the upper tails under the rare event. Starting at one, first require hitting \(Q=\lceil 2c_*\sqrt n\rceil\) before zero by physical time \(r/2\), with probability at least \(1/(2Q)\) by the stopped-clock calculation. After that, with a fixed positive probability, the next \(r\) jump signs keep the level between \(Q/2\) and \(K'\sqrt n\), by reflection or the ordinary walk invariance principle. Supply one independent fair sign stream for jumps and another for holds, choosing which to consume before each fresh parity bit. At a jump the sum of the two counts increases by one. On a hold the centered sum changes by a fair sign. A displacement in that sum beyond \(K''\sqrt n\) before time \(r\), **together with** hitting \(Q\) before zero, has probability at most
\[
 Q^{-1}\Pr\left(\max_{i\le r}|S_i|>K''\sqrt n\right)
\]
for the independent hold walk \(S\), since unrestricted success of the jump walk depends on its own stream alone. Take \(K''\) sufficiently large. This proves the displayed claim.

The reference residual relative to \(3^g2^{-t}X\) is bounded by a polynomial except at probability \(o(n^{-2})\) under the grid law. Use the two possible endpoints of the initial fractional error in \([0,1]\) and the square-root moment recurrence from FLOW §3, which applies to the marginal fair reference bits. At time \(t\) the second arm has the same residual relative to \(3^g2^{-t}Y\). For the last \(r\) steps both marginal tapes are fair given the prefix. Apply the same moment bound on both, choosing a larger polynomial if necessary. The bounds on residuals for both fractional endpoints are read by the prescribed bits, since they depend only on the parity word. Remove the exceptional outcomes from the grid event.

Partition the surviving event by the **exact** pair \((q_X,q_Y)\). There are \(O(n)\) choices in the displayed ranges. Drop any having probability below \(n^{-2}\). The total retained probability is still \(\gg n^{-1/2}\). Each retained part is an event \(E\) of the form used in §§2–4, since all tests use only the initial \(2r\) bits of \(W\). The estimates before the prescribed interval are uniform over these events, as required when choosing \(D_0\). Given \(E,I\) the hypotheses on the actual grades and residuals in §4 therefore hold on the full bins and the smaller cells, even though the construction specified only the prospective grid.

## 6. Separation

Each event \(E,I\) has probability \(P_E(p_I+o(1))\) uniformly in every \(y\)-bin used in §4. Thus the conditional distribution of bin indices is asymptotically uniform, including in relative error. The two conditional label means on these bins are the projections from §4 up to \(o(1)\). Their limiting total means are both \(p\). Their heights differ by \(\gamma(q_X-q_Y)\), with normalized count gap in a fixed compact set bounded away from zero. By the kernel formula WALSH (3) used in the companion note, the squared distance of the two projected functions has a strictly positive lower limit. This is uniform over retained grades by passing to further subsequences. By conditional Jensen, the probability of a label disagreement given \(E,I\) has the same positive lower bound up to \(o(1)\). Equal limiting means give a positive lower bound in each direction.

Sum over the disjoint retained events. Their total probability after intersecting with \(I\) is \(\gg n^{-1/2}\), which proves the claim. No rate of convergence for the spectral kernel or for unconditioned FLOW is being applied to events of vanishing probability. The rare conditioning occurs in §2 at the level of explicit short grids, before passing to the process limits.
