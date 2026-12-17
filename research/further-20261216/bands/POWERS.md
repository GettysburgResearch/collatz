# Exact displacement asymptotics from powers of three

**Proposed written theorems with research inputs.** Assume [Triangles](TRIANGLES.md) and its stated arithmetic input. We use the conditional estimate in [Release §2](RELEASE.md), the joint count estimate in [Offsets](OFFSETS.md), and the elementary [Clearing (1)][clearing] estimate from PR 244. The progression problem for positive exponents was studied in [PR 244, Diagonal frequencies][diag]. The upper example at the rational quarter exponent is from [PR 244, Quarter][quarter]. We obtain a sharp constant on almost all powers of three of either sign, and a sharp constant on **every** member asymptotically of the critical rational family.

## 1. Two different times and the limit at the quarter exponent

Let \(\gamma=\log_2 3,\ s=\gamma/2,\ w=1-s\), and put
\[
               \lambda_+=\gamma/w,\qquad \lambda_-=2 .
\]
For the binary shortcut and X Haar, take \(K(d)=\lim_t\mathbb E|Q_t(X+d)-Q_t(X)|\) as in [Release](RELEASE.md). For either \(\sigma\in\{+1,-1\}\) and any sequence of nonzero integers D with \(\log_2(2+|D|)=o(N)\), where D is fixed throughout \(N\le j<2N\), we have
\[
 \boxed{\quad \frac1N\sum_{N\le j<2N}
      \left|\frac{K(D3^{\sigma j})}{\sqrt j}
                        -\sqrt{\frac{\lambda_\sigma}{\pi}}\right|
                       \longrightarrow0. \quad}                  \tag{1}
\]
For a positive exponent the time \(\lambda_+ j\) is obtained by contracting the initial real size by the typical binary multiplier \(2^{-w}\) at each step. For a negative exponent the time \(2j\) gives j trits of denominator clearance at half an odd step per date.

Consequently
\[
 \boxed{\qquad
    \lim_{j\to\infty} \frac{K((4/3)^j)}{j^{1/4}}
         = \frac{\Gamma(3/4)}{2\pi}\,
                  (\sqrt{\gamma/w}+\sqrt 2) .\qquad}              \tag{2}
\]
More generally, let h tend to infinity, \(k=h/2+\beta\sqrt h+o(\sqrt h)\) be integral, \(D\ne0\) integral with \(\log_2(2+|D|)=o(\sqrt h)\). With Z standard normal and \(V=Z/2-\beta\),
\[
     \lim_{h\to\infty}\frac{K(D2^h3^{-k})}{h^{1/4}}
            =\pi^{-1/2}\mathbb E\!
                    \sqrt{\lambda_+ V_++\lambda_-(-V)_+}.         \tag{3}
\]

We show also a joint count statement. Fix an integer \(d\ge2\). For each N choose distinct integers \(D_1,\dots,D_d\) with \(\max_i\log_2(2+|D_i|)=o(N)\), and set
\[
   X_i=X+D_i3^{\sigma j},\qquad n=n_j=\lfloor\lambda_\sigma j\rfloor .
\]
Take \(b=\lfloor\kappa\log_2 N\rfloor\) for a sufficiently small constant \(\kappa>0\) depending only on d. In mean total variation over \(N\le j<2N\), the joint law
\[
              (Q_n(X_i),\ T^nX_i\bmod2^b)_{1\le i\le d}           \tag{4}
\]
has distance tending to zero from the independent product of d fair binomial counts of length n and d uniform binary words of length b. In particular no restriction to distinct initial grades or to pairs surviving a killing condition is needed. The laws of the counts at any fixed positive fraction of these dates before n admit the same conclusion.

## 2. Large sections are absent before the relevant time

It suffices at first to treat one pair \(X, X+D3^{\sigma j}\). In [Release §2](RELEASE.md) use a common large integer representative \(D'\in[2^{50N},2^{50N+1})\), with the following choices.
\[
\begin{array}{c|c|c}
 \sigma & J & \text{congruence modulo }2^{50N}\\ \hline
 +1 & j & D'\equiv D\\
 -1 & M-j,\ M=3N & 3^M D'\equiv D
\end{array}
\]
Then \(3^J D'\equiv D3^{\sigma j}\pmod{2^{50N}}\), and \(v_2(D')=o(N)\). For each sign take one common family of records of [Release §2](RELEASE.md) for \(D'\) and all \(1\le a\le30N,\ 0\le b\le40N\). Write \(E_y\) for its uncovered section, and \(y_j=\gamma J+4\).

For any fixed \(\rho,\Delta>0\), at height \(y_j\) every interval of length \(\Delta N\) in
\[
                 \rho N\le x\le\lambda_\sigma j-\rho N          \tag{5}
\]
contains an uncovered point for sufficiently large N. Indeed otherwise a single triangle covers x and \(x+\Delta N\) there. Its record \(\xi\) satisfies
\[
 v_2(\xi)\ge x+\Delta N,\quad -\gamma v_3(\xi)\le sx+y_j,\qquad
              \log_2|D'-\xi|\le wx-y_j .                        \tag{6}
\]

For the positive sign put \(z=\xi-(D'-D)\). Then
\[
  v_2(z)\ge x+\Delta N,\quad -\gamma v_3(z)\le sx+y_j,\qquad
             \log_2|D-z|\le wx-y_j\le -w\rho N .
\]
In particular \(z\ne0,D\). Use the vector \((D,z)\) with coordinate forms at two and three and forms \(X,X-Y\) at infinity. Its product of absolute values is at most \(2^{-\Delta N+o(N)}\). The primitive binary log-height is \(O(N)\), by clearing powers of three and using the real bound. A bounded-height relation is impossible by the difference in two-orders.

For the negative sign put \(z=3^M(D'-\xi)\). This is a nonzero integer since \(sx+y_j\le\gamma M-\gamma\rho N/2+4\). Now
\[
         v_2(D-z)\ge x+\Delta N,\qquad
       \gamma v_3(z)\ge\gamma j-sx-4,\qquad
             \log_2|z|\le \gamma j+wx .
\]
Use coordinate forms at infinity and three and \(X,X-Y\) at two. The product is again at most \(2^{-\Delta N+o(N)}\) and the primitive log-height is \(O(N)\). A bounded-height relation is impossible by the difference in three-orders, which also shows \(z\ne D\). In either sign the rational Subspace Theorem in the form of [Triangles §2](TRIANGLES.md) gives a contradiction. Clearing the trit denominators by an S-unit preserves the product, and removing a remaining common divisor cannot increase it. This proves the assertion.

## 3. A vanishing proportion of ties

We claim
\[
     \frac1N\sum_{N\le j<2N}\frac1{n_j}
       \sum_{t<n_j}\Pr\{|Q_t(X+D3^{\sigma j})-Q_t(X)|\le N^{2/5}\}
                          \longrightarrow0 .                     \tag{7}
\]
For positive absolute gaps up to \(N^{2/5}\), even without the average over j the expected time spent there is \(O(N^{9/10}\log N)\). At mismatches the signed gap follows a symmetric walk, so the expected visits through \(O(N)\) jumps are \(O(N^{9/10})\) by the binomial atom bound. This holds also with a random number of mismatches by extending the fair signs. At each such positive absolute gap the conditional mean wait to the next mismatch is \(O(\log N)\), as in [Shifts §4](SHIFTS.md).

For the ties divide into successive blocks of length \(T=\lfloor\delta N\rfloor\) for small fixed \(\delta>0\). Use only block indices \(r\ge1\) with \((r+5)T\le n_j\). For each such r and each fixed \(\eta>0\), except at \(O(\eta N)+o(N)\) indices j, there is a probability measure on
\[
          E_{y_j}\cap[(r+3/2)T-T/8,(r+3/2)T+T/8]
\]
satisfying \(\nu(I)\ll_\eta ((1+|I|)/T)^\alpha\) with \(2/3<\alpha<1\) fixed. The constants here, including in the exceptional count, are independent of \(\delta\).

To check this, partition the eligible j-interval for r into groups of length \(\asymp c_0 T\), allowing one shorter end group, with \(c_0\) a sufficiently small absolute constant. At a representative j in each group choose an uncovered point within \(c_0T\) of \((r+3/2)T\), by (5). This is inside the allowed range with \(\rho\) a sufficiently small fixed multiple of \(\delta\). Apply [Triangles (3)](TRIANGLES.md) on a y-interval centered at the representative of length \(4\gamma c_0 T\), enlarged by a bounded amount for rounding. All the group's heights lie there. Any lattice height within \(\gamma/2\) of a good height inherits its measure by bounded transport. The exceptional count is bounded by the exceptional length divided by \(\gamma\) plus a bounded end cost per group. The total covering length is \(O(N)\) and the support bound follows for small enough \(c_0\). This gives the assertion.

Fix a large constant A. On each block with such a measure stop at the first tie u of the block with
\[
              |q_1(u)-u/2|\le A\sqrt N,\qquad R_u^i\le N^5 .
\]
At this stopping time the measure lies in \([u+T/4,u+2T]\). Apply [Release (7)](RELEASE.md) with a larger parameter for the count and correction bounds, depending on \(A,\delta\). The conditional expected departures by \((r+4)T\) are \(\gg_\eta\sqrt T\) with no dependence on these two parameters. The representative and the family cover the needed dates since \(n_j<16N\), \(J\le 3N\) and \(v_2(D')=o(N)\). The experiment through these dates has exactly the counts and intrinsic corrections of the desired pair.

Each departure is charged to at most four blocks, and the expected total through \(n_j\) is at most \(\sqrt{n_j}\). Thus the expected number of blocks with such a stopping time and measure is \(O_\eta(\sqrt{N/T})\). The probability of an exceptional count or correction anywhere through \(n_j\) is \(O(A^{-2})+o(1)\) by the martingale maximal bound for each marginal count and [Release (3)](RELEASE.md). Averaging over j, the fraction of tie dates is therefore bounded in expectation by
\[
               O(\eta)+O(\delta)+O_\eta(\sqrt\delta)
                              +O(A^{-2})+o(1).
\]
Taking N large, then taking the parameters to make this arbitrarily small proves (7).

## 4. The joint count law

Discard a proportion \(o(1)\) of the j by Markov's inequality so (7) gives a vanishing expected occupation fraction for every pair in (4), uniformly on the retained indices. This is legitimate with the common input and the pair differences \(D_i-D_l\), since translation preserves binary Haar measure. We prove (4) along any sequence of retained indices.

At any deterministic terminal date \(t\asymp N,\ t\le n_j\), the centered counts divided by \(\sqrt t\) converge jointly to independent normals of variance \(1/4\). Here is a justification directly using [Offsets (2)](OFFSETS.md). Each centered increment is a sign of size \(1/2\) determined by the next fair bit. For a pair the conditional cross variation in one step is \(1/4\) or \(-1/4\), according to whether the signs agree. Divide into blocks of length \(a=\lfloor N^{2/3}\rfloor\) with a uniformly random initial shift among a dates, independent of the bits. Discard the two partial end blocks at a cost \(O(a)\). By (7) a vanishing expected fraction of the full blocks start with some gap \(\le N^{2/5}\). On the others the conditional counts in the block are within \(o(1)\) in total variation of independent fair counts by [Offsets (2)](OFFSETS.md). Indeed the unread states are affine copies of a fresh Haar variable with slopes \(3^{q_i}\) and arbitrary binary offsets. Divide by a common minimum power of three in the slopes by changing that variable. The resulting initial grades are polynomially bounded in a and spaced by more than \(\sqrt a\log a\).

The block's conditional expected cross variation is then \(o(a)\), by martingale orthogonality and uniform integrability of the product of centered normalized block counts. The latter follows from the binomial fourth moments of each arm. The sum of the deviations of the block cross variations from these conditional expectations has second moment \(O(Na)\) by the martingale difference property and the deterministic bound of order a per block. This proves that total cross variation divided by t tends to zero in probability. The diagonal variations are exactly \(t/4\). The martingale central limit theorem applies, since all increments are bounded. Equivalently, for any fixed linear combination one may multiply the conditional characteristic functions of the normalized increments, with the exponential of the negative half conditional variance as approximation. The sum of the Taylor errors is \(O(t^{-1/2})\). The exponential of the cumulative increments divided by the product of their conditional characteristic functions is a bounded complex martingale for large t, and the product tends to the deterministic Gaussian characteristic function.

We explain why this gives the full total variation assertion. Take a final block of length \(a'=\lfloor\epsilon t\rfloor\), for small fixed \(\epsilon>0\). At its start the probability of some gap \(\le\epsilon^{1/4}\sqrt t\) is \(O_d(\epsilon^{1/4})+o(1)\) by the just-proved normal limit. Else [Offsets (1)](OFFSETS.md) applies to the last block killed at a first tie. The killing probability for independent increments is \(O_d(\exp(-c/\sqrt\epsilon))\) by binomial maximum bounds, and the actual killing probability differs by \(o(1)\) by that same result. Thus we may use independent final increments and independent terminal b-bit words at a cost \(O_d(\epsilon^{1/4})+o(1)\), taking \(\kappa\) strictly smaller than the fixed constant permitted there.

For fixed \(\epsilon\), smoothing by the independent increments brings the total variation distance to the fully independent binomial law to \(o(1)\). To see this, couple the centered count vector at \(t-a'\) with its independent binomial counterpart so their difference is \(o_{\Pr}(\sqrt t)\). Such couplings exist by their common weak limit after division by \(\sqrt t\), for instance by partitioning a large fixed box into small cubes with null limiting boundaries, matching inside each cube, then refining slowly. A translation by h of a fair binomial of length \(a'\) costs at most \(C|h|/\sqrt{a'}\) in total variation, by unimodality and the largest atom bound. Sum this over coordinates, capping the cost at one. The coupled difference therefore costs \(o(1)\) for fixed \(\epsilon\). Let \(\epsilon\downarrow0\). Boundedness of total variation and the vanishing discarded proportion prove (4).

## 5. Beyond the relevant time

Return to one pair and write \(n=n_j,\ g(t)=Q_t(X+D3^{\sigma j})-Q_t(X)\). Uniformly in \(N\le j<2N\),
\[
  0\le K(D3^{\sigma j})-\mathbb E|g(n)|
           \ll N^{1/4}+\sqrt{\log_2(2+|D|)} .                    \tag{9}
\]
Stop at the first tie \(\tau\ge n\). The positive-gap tail in [Release §1](RELEASE.md) and \(\mathbb E|g(n)|\le\sqrt n\) give
\[
  \Pr(\tau>n+t)\ll\min(1,\sqrt{n/(1+t)}),\qquad
          \mathbb E\log_2(2+\tau)\ll\log_2(2+n) .
\]
There are no further departures before this tie. At it the displacement
\[
         d_\tau=3^{q_1(\tau)}2^{-\tau}D3^{\sigma j}
                                   +R_\tau^2-R_\tau^1
\]
is in \(\mathbb Z[1/3]\) with denominator dividing \(3^P\), where \(P=0\) for the positive sign and \(P=(j-q_1(\tau))_+\) for the negative sign. This follows by clearing the residual power of three and using binary integrality. In either case \(\mathbb E P\ll\sqrt N\), by monotonicity of the count and its binomial law at n for the negative sign.

For the real absolute value put
\[
      W=\sup_{r\ge0}\{\gamma(q_1(n+r)-q_1(n))-r\}.
\]
It has bounded expectation since \(\mathbb E 2^{W/2}\) is at most the geometric sum with ratio \((1+\sqrt3)/(2\sqrt2)<1\). Thus
\[
 \log_2^+ |3^{q_1(\tau)}2^{-\tau}D3^{\sigma j}|
       \le \log_2(2+|D|)+O(1)+\gamma |q_1(n)-n/2|+W
\]
by \(\gamma\sigma j-wn\le O(1)\). Also \(\sup_{t\ge0}R_t^i/(1+t)^3\) has bounded expectation by [Release (3)](RELEASE.md) and summation. Using the bound on \(\mathbb E\log_2(2+\tau)\), we get
\[
           \mathbb E\log_2(2+|d_\tau|)
                          \ll \sqrt N+\log_2(2+|D|).
\]
The expected further departures equal \(\mathbb E K(d_\tau)\), including zero when \(d_\tau=0\). Apply [Clearing (1)][clearing] with the preceding two estimates and Jensen's inequality to prove (9).

By (4) and uniform integrability, \(\mathbb E|g(n)|/\sqrt n\) tends in mean over j to the mean absolute value of a centered normal of variance \(1/2\), namely \(1/\sqrt\pi\). The second moments are bounded after normalization by the martingale variance bound. Since \(n/j\to\lambda_\sigma\) uniformly, (9) proves (1).

## 6. A binomial number of powers

With \(A\sim\operatorname{Bin}(h,1/2)\), the first h shared steps give
\[
                      K(D2^h3^{-k})=\mathbb E K(D3^{A-k}).
\]
Indeed the odd count through these steps has that binomial law and the first state thereafter is fresh Haar. The two counts are still equal, so the expected number of departures is the indicated expectation. Additional deterministic shared steps, if D is even, are allowed.

For fixed \(0<c<C<\infty\), first restrict to \(c\sqrt h\le|A-k|\le C\sqrt h\). The atom bound \(O(1/\sqrt h)\) and (1), applied on finitely many doubling ranges, allow replacing \(K(D3^r)\) by \(\sqrt{\lambda_{\operatorname{sgn}(r)}|r|/\pi}\), with expectation error \(o(h^{1/4})\) there. On the remaining exponents use
\[
            K(D3^r)\ll \sqrt{1+|r|+\log_2(2+|D|)}
\]
from [Clearing (1)][clearing]. After division by \(h^{1/4}\) the contribution from small exponents is \(O(\sqrt c)+o(1)\), and that from large exponents tends uniformly to zero as \(C\to\infty\) by the bounded second moments of \((A-k)/\sqrt h\). The binomial limit now proves (3). Taking \(h=2j,\ k=j,\ D=1\), and using \(\mathbb E\sqrt{Z_+}=2^{-3/4}\Gamma(3/4)/\sqrt\pi\) yields (2).

The binomial averaging in this last step removes the exceptional set of exponents permitted in (1). No pointwise asymptotic for \(K(3^j)\) is claimed. All of these experiments use a shared random binary source, so even their sharp constants leave open the behavior of an individual positive launch.

[diag]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/dual/DIAGONAL_FREQUENCIES.md
[quarter]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/dual/QUARTER.md
[clearing]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/orbit/CLEARING.md
