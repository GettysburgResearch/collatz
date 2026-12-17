# Removing the final inverse clock on every trit grid

**Proposed written theorem with named inputs.** [FRACTIONAL](FRACTIONAL.md) compares conditional observations of a real inverse path. Here the comparison at a common depth goes both ways. A weighted overlap that stays positive along any subsequence for a given odd y is equivalent to y reaching one. The two directions have different quantitative bounds. The proof uses a total-variation estimate for the exact waiting time, averaged over a rational grid of arbitrary trit depth, and gives a Fourier formula involving only multiplication by two on the trit residues.

The clock estimate uses the real count-marked translation theorem [PR 238, REAL_COUNTS (4)][counts], including its inputs, and the real density of [PR 229, DENSITY][density]. We take these estimates as hypotheses. [FRACTIONAL](FRACTIONAL.md) uses the elementary counted-pair estimate of [PR 231, PAIR][pair]. The estimates below do not establish the positive overlap for all y.

## 1. The initial state and the observation

Use the notation and conventions of [FRACTIONAL](FRACTIONAL.md). In particular, from a positive odd y take the successive random inverse steps
\[
 v\longmapsto (2^a v-1)/3\qquad\text{with probability }
                  \frac{p((2^a v-1)/3)}{3p(v)}.
\]
Use \(Y_i\) for the inverse state, \(A_i\) for the chosen gaps, \(D_i=A_1+\cdots+A_i\), \(N_i=3^i Y_i\). Let \(L^y_{m,h}\) be the probability law of \(N_m\bmod 3^{m-h}\). The same transition rule can start at any positive rational with denominator a power of three.

Write \(Q=3^\ell\), \(m=\ell+h\), and let \(\pi_h\) denote the law of the sum of h independent positive gaps of probabilities \(2^{-a}\). For a measure on \(\mathbb Z/Q\mathbb Z\) define the operation
\[
       K_h\lambda(r)=\sum_{a\ge0}\pi_h(a)\lambda(2^{-a}r),
\]
using the inverse of two modulo Q. This is an average of permutations.

**Clock estimate.** For every \(\epsilon>0\), uniformly in \(\ell\ge0,h\ge1\),
\[
 \boxed{
  \frac1{PQ}\sum_{n>0\text{ odd}} p(n/Q)
       \left\|\mathcal L_{n/Q}(D_h)-\pi_h\right\|_1
          \ll_\epsilon h^{-1/2+\epsilon}.
       }                                                         \tag{1}
\]
Here \(P=\sum_{y>0\text{ odd}}p(y)\), \(\mathcal L_x\) starts at x, and all measure norms are sums of absolute values. In particular for each odd positive y,
\[
      \|L^y_{\ell+h,h}-K_h L^y_{\ell,0}\|_1
          \ll_\epsilon \frac P{p(y)} h^{-1/2+\epsilon}.             \tag{2}
\]
Indeed, \(N_{\ell+h}\equiv 2^{D_{\ell+h}-D_\ell}N_\ell\bmod Q\). Under the mixture of y with weights \(p(y)/P\), \(Y_\ell\) has exactly the grid law of (1), by [FRACTIONAL (5)](FRACTIONAL.md). Condition on \(Y_\ell\) and apply (1). Keeping any fixed y only costs the reciprocal of its weight. The same argument bounds the weighted average, over y, of the norms in (2) by \(O_\epsilon(h^{-1/2+\epsilon})\).

## 2. Removing the common trit factor

For the two-way test one must change the observation slightly. Put
\[
            U_m=3^{-v_3(N_m)}N_m
\]
as an ordinary odd integer. Let \(B^y_{m,\ell}\) be the probability law of \(U_m\bmod Q\) from y. The second index now **counts retained trits**. The observations are on the units \(G_Q=(\mathbb Z/Q\mathbb Z)^\times\), for \(\ell\ge1\). Write
\[
  I_{\ell,h}(y)=\sum_{r\in G_Q}
       \min\{B^y_{\ell+h,\ell}(r),B^1_{\ell+h,\ell}(r)\}.
\]
For \(\ell,h\ge1\) we claim
\[
\begin{aligned}
 y\text{ fails to reach one}
    &\quad\Longrightarrow\quad
 I_{\ell,h}(y)\ll_y\sqrt{(h+1)/(\ell+h)}+O_y(3^{-h/2}),\\
 S^j y=1
    &\quad\Longrightarrow\quad
 I_{\ell,h}(y)\ge \frac{p(y)}{3^j p(1)}
                   -O_{j,\epsilon}(h^{-1/2+\epsilon}).
\end{aligned}                                                     \tag{3}
\]
Consequently for **every** sequence \(h\to\infty\), \(h=o(\ell)\), a positive upper limit of this single overlap is equivalent to y reaching 1. One can use \(h=\lfloor\sqrt\ell\rfloor\) to get \(O_y(\ell^{-1/4})\) in the failure case.

Here is the success direction. For the mixture of starting y with probabilities \(p(y)/P\), and \(0\le i\le t\),
\[
                         \Pr(3^i\mid N_t)=3^{-i}.                 \tag{4}
\]
This follows from the exact grid law by dividing the numerator by \(3^i\). For fixed y each probability is at most \(P/p(y)\) times the mixture probability. Choose \(g=\lfloor h/2\rfloor,\ b=h-g\). Unless \(v_3(N_{\ell+g})>g\), the valuation stays constant on every subsequent inverse step and the primitive residue updates by multiplication by \(2^a\bmod Q\). Indeed the numerator update at depth t is \(N_{t+1}=2^a N_t-3^t\). Thus (1), just as for (2), gives for every \(b'\ge1\)
\[
 \left\| B^y_{\ell+g+b',\ell}
              -K_{b'}B^y_{\ell+g,\ell}\right\|_1
       \ll_\epsilon \frac P{p(y)}
                   \left((b')^{-1/2+\epsilon}+3^{-g}\right).
                                                                    \tag{5}
\]
The first j inverse steps from 1 can retrace the forward steps from y to 1 with probability \(p(y)/(3^jp(1))\). On this event the full numerator after \(j+\ell+h\) steps is \(3^j\) times the numerator after \(\ell+h\) steps from y. Hence, **after removing the full trit factor**, we have the pointwise inequality
\[
  B^1_{\ell+h+j,\ell}\ge
                \frac{p(y)}{3^j p(1)}B^y_{\ell+h,\ell}.
\]
By (5) for \(b'=b,b+j\) the first measure differs from \(B^1_{\ell+h,\ell}\) by \(O_{j,\epsilon}(h^{-1/2+\epsilon})\) in sum norm. Here \(\|\pi_{b+j}-\pi_b\|_1\ll j/\sqrt b\) follows by averaging shifts by an independent sum of j gaps, of mean \(2j\), and using unimodality and the \(O(1/\sqrt b)\) maximal atom of the negative binomial distribution. This proves the second implication of (3).

## 3. Failure gives small overlap

We detail the adjustment to [FRACTIONAL §§3–4](FRACTIONAL.md). For odd binary Haar X and
\[
         X'=3^k X+\Delta,\quad k\ge0,\qquad
         \Delta\in 3^{-a}\mathbb Z\quad\text{even in }\mathbb Z_2,
\]
start the two counts at 0 and k. The probability of no simultaneous equality of states and adjusted counts through t steps is at most
\[
    \frac C{\sqrt t}
       \left(k+\sqrt{1+a}\,
                   (1+(|\Delta|/3^k)^{1/4})\right).               \tag{6}
\]
Indeed use the proof of [FRACTIONAL (6)](FRACTIONAL.md), this time stopping when the second arm has made a odd departures, through at least one step. The expectation of that time is at most \(2a+1\). For the expected absolute adjusted gap add k to the bound for the centered martingale. In the affine offset numerator the factor multiplying \(\Delta\) is now, up to sign, \(3^{\max(Q'_t,Q_t-k)}\). This is enough to clear its denominator whichever arm has the higher adjusted count. The height drift proof uses starting value \((|\Delta|/3^k)^{1/2}\), with the first fixed odd bit costing at most a constant times one plus this value. These substitutions give (6).

Take the same mixture of starting integers as for (4). Conditional on a primitive residue r, make two independent draws. The marginal probability of every \(r\in G_Q\) is \(\gg1/Q\), since odd numerators congruent to r and below \(2\cdot3^m\) are already units, with uniformly positive density p on these real arguments. The argument of [FRACTIONAL §4](FRACTIONAL.md) bounds class prediction error by the probability of disagreement of the two draws.

We may suppose \(h\le m/2\), since otherwise the claimed overlap bound is trivial. The chance that either trit valuation exceeds \(h/2\) is \(O(3^{-h/2})\) by (4). Orient the remaining pair with valuations \(0\le d\le e\le h/2\), set \(M_d=3^{m-d},\ M_e=3^{m-e}\), and write the real states as
\[
      x=n/M_d,\qquad x'=(n+2Qj)/M_e=3^{e-d}x+2Qj/M_e,
       \qquad j\in\mathbb Z.
\]
Here the two numerators after removal of the trit factors are positive odd integers prime to three. Restrict x and \(x'\) to \([2i,2i+2)\) and \([2i',2i'+2)\) for integers \(i,i'\ge0\). By the grid law and the marginal lower bound the joint weight of a pair is at most
\[
     C Q 3^{-2m}(1+i)^{-2}(1+i')^{-2}.
\]
The possible j lie in an interval of length \(O(M_d/Q)\) and number \(O(M_d/Q)\) since \(M_d\ge Q\). For each j the allowed n lie in an interval of length at most \(2M_e\). Cover this interval by full periods of the first \(t=\lfloor m/2\rfloor\) bits, ignoring small m. This costs only an absolute factor since \(M_e\ge3^{3m/4}>2^t\). We may drop the ternary unit restriction in this upper bound.

Different classes require no counted fusion on these bits. The event is periodic in n modulo \(2^t\), by the affine formulas at equal adjusted count. Apply (6) with \(k=e-d, a=h-e\), and \(\Delta=2Qj/M_e\). For any nonempty interval of allowed n, \(|\Delta|/3^k\le C(1+i+i')\). The count of possible n with different classes is therefore at most
\[
  \frac{C M_e}{\sqrt m}
       (e-d+\sqrt{1+h}\,(1+i+i')^{1/4}).
\]
Multiplying the bounds uses \(Q3^{-2m}(M_d/Q)M_e=3^{-d-e}\). Summing over \(i,i',d,e\) gives a class disagreement probability \(O(\sqrt{(1+h)/m}+3^{-h/2})\). As in [FRACTIONAL (4)](FRACTIONAL.md), the optimal class prediction error bounds the overlap for two different classes after division by the smaller prior mass. This proves the first implication of (3).

## 4. Proof of the waiting-time estimate

We give the details since conditioning at a rational point and then summing over an arbitrarily fine grid is not in the statement of the count input.

Let R be the real random series for the fair affine maps, read from outside in. Its density is p. Write \(C_w\) and q for the intercept numerator and number of ones of an outer word w of i bits. Thus
\[
                   R=(C_w+3^q R')/2^i
\]
given the word, with \(R'\) a fresh copy. The conditional probabilities at x defined by
\[
             3^{-q}p((2^i x-C_w)/3^q)/p(x)
\]
sum consistently by the density equation. Grouping up to each next one gives exactly the inverse gap probabilities of §1. In the fair word, \(D_h\) is the bit position of the h-th one.

Let v be any mark of absolute value at most one of \(D_h\), set to zero for \(D_h>4h\). This mark is determined by \(4h\) bits. Denote its real marked density by \(p_v\), taking the left-continuous version from this finite word formula. For all \(s\ge1\),
\[
       \sup_{|u|\le2^{-s}}\|p_v(\cdot+u)-p_v\|_1
                      \ll_A h(1+s)^{-A}.                         \tag{7}
\]
Indeed \(1_{D_h=j}=1_{Q_j\ge h}-1_{Q_{j-1}\ge h}\) for the counts of ones. Apply [REAL_COUNTS (4)][counts] separately to at most \(8h\) count marks. The same estimate holds for a residual mark after a specified prefix with fewer than h ones, and for the unmarked density.

For an arbitrary positive x let
\[
          P_i(x,v)=2^i\int_{x-2^{-i}}^x p_v(u)\,du .
\]
Expanding the first i bits, the difference \(P_{i+1}-P_i\) from word w is the difference of two half-interval masses in
\[
            ((2^i x-C_w-1)/3^q,(2^i x-C_w)/3^q].
\]
For a fixed count q the integers \(C_w\) are distinct by the parity coding, so these intervals are disjoint up to endpoints. The residual mark is the same for all words of a fixed count if \(q<h\) and is just a bounded word-dependent scalar otherwise. By (7) at shift \(1/(2\cdot3^q)\), all \(q\ge i^{1/4}\) together cost \(O_A(h(1+i)^{-A})\), uniformly in x and v. Constants here and below can increase with A.

For \(q<i^{1/4}\) there are at most \(2^{O(i^{1/4}\log(2+i))}\) words. We bound their total absolute cost averaged over \(x=n/Q\), odd \(n>0\), with weight \(1/Q\), uniformly over marks which can differ from point to point.

* If \(\ell>\sqrt i\), then for each word the intervals above, as n varies, have overlap multiplicity at most \(1+Q/2^{i+1}\) by their spacing. Bound each contribution by the unmarked interval mass. Including the averaging factor gives \(O(3^{-\sqrt i}+2^{-i})\) per word.
* If \(\ell\le\sqrt i\), a contributing interval has \(u=2^i n-Q C_w>0\). The integer \(Q C_w\) has at most \(O(q(1+\ell+q))=O(i^{3/4})\) ones in binary. This follows from subadditivity and its q summands, each a power of two times a power of three of exponent at most \(\ell+q\). If \(0<u<2^{\lfloor i/2\rfloor}\), at least \(i-\lfloor i/2\rfloor\) of the low i bits of \(Q C_w=2^i n-u\) are ones, impossible for large i. Thus every contributing interval is beyond \(2^{i/3}\) for large i. The same multiplicity bound and the inverse-square tail give an exponentially small cost per word.

In particular the small-count cost is \(O_A((1+i)^{-A})\) after summing words. Truncate the grid to \(x\le h^2\). On this part the large-count cost after averaging is \(O_A(h^3(1+i)^{-A})\). By left continuity the telescoping limit of \(P_i(x,v)\) is \(p(x)\mathbb E_x v(D_h)\). Taking \(s=\lfloor h^\eta\rfloor\) for any fixed \(0<\eta<\min(1/2,\epsilon)\), we may therefore replace this density by \(P_s(x,v)\) at averaged cost \(O_{A,\eta}(h^{-A})\). The unmarked replacement also holds.

To compare the coarse intervals, expose \(t=\lceil C(s+\log(2h))\rceil\) outer bits and use the partial real series \(R_t\) from zero. Then
\[
         \mathbb E |R-R_t|^{1/2}
                \ll ((1+\sqrt3)/(2\sqrt2))^t
\]
by the finite half moment and the affine expansion. With C sufficiently large, moving the interval test from R to \(R_t\) costs \(O(h^{-6})\) per x even after scaling by \(2^s\). Indeed exclude displacements above \(2^{-2s}h^{-8}\) by Markov, then use boundedness of p at the two boundary neighborhoods. Given this prefix, for large h we have \(t<h/2\), and \(D_h\) is t plus the position of the \((h-Q_t)\)-th one in a fresh fair sequence. Its sum-norm distance to \(\pi_h\) is \(O(t/\sqrt h)\) by the same unit-translation estimate used in §2, comparing t to an independent sum of \(Q_t\) gaps. The averaged scaled interval mass over the truncated grid is bounded by the unmarked replacement and (5) of [FRACTIONAL](FRACTIONAL.md).

This proves the averaged sum-norm estimate on marks supported through \(4h\), since the test v can be chosen separately at each x. The tail probability beyond \(4h\) is included by total mass one and the exponentially small fair tail. The omitted grid points \(x>h^2\) cost \(O(h^{-2})\) by the density envelope. This proves (1).

[counts]: https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/occupation/REAL_COUNTS.md
[density]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md
[pair]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/PAIR.md

## 5. The overlap gives the exact first hitting time

For \(y\ne1\), let \(J_y\) be the first j with \(S^j y=1\), or infinity if there is none. The exact result strengthening (3) is
\[
 \boxed{\quad
 I_{\ell,h}(y)=\frac{3^{1-J_y}p(y)}{2p(1)}
          +O_{y,\epsilon}\left(
              \sqrt{(1+h)/(\ell+h)}+h^{-1/2+\epsilon}\right),
             \quad y\ne1 ,
       \quad}                                                       \tag{8}
\]
where \(3^{-\infty}=0\). In fact the error can be bounded by an absolute constant depending on \(\epsilon\) times
\[
  \left(1+\frac{P}{p(y)}+\frac{P}{p(1)}\right)
             \left(\sqrt{(1+h)/(\ell+h)}+h^{-1/2+\epsilon}\right).
\]
The case \(y=1\) has overlap one at every depth. In particular the output here records the first hitting time on the odd clock, with a uniform rate in the **overlap**. The limit can be exponentially small in that time.

To prove the upper bound, strengthen the prediction in §3. For a positive odd rational x of trit-power denominator let \(W(x)\) be its **first positive odd integer** under S, starting at x. In the inverse representation W is the last integer before leaving the integers, or the terminal state if there was no departure. Indeed once an inverse step introduces a denominator factor three in lowest terms, all later inverse steps increase that exponent by exactly one. A reduced denominator \(3^j\) in forward time takes exactly j odd departures to disappear.

The argument in §3 gives the same bound for prediction of \(W(Y_m)\) as for the component. For the two draws outside the discarded valuation event, the denominator exponents are at least \(3m/4\). A fusion at any shortcut date through \(\lfloor m/2\rfloor\) is before either has reached any integer, so it enforces equality of W. This proves the strengthened bound, including the comparison for any partition of W.

Fix y with \(J_y=j<\infty\), \(y\ne1\). In the path starting from y, W is always in the set \(A_y=\{x:S^a x=y\text{ for some }a\ge0\}\). In the path starting from 1, W is in \(A_y\) precisely when the inverse path has visited y. In fact for each integer x in \(A_y\), its first visit to 1 is exactly j odd departures after its unique visit to y. Any positive number of additional steps at 1 stay there. Thus every integer path from x ending at 1 passes through y. The inverse path from 1 has probability
\[
                  \frac{p(y)}{3^k p(1)}
\]
to visit y at depth k for each \(k\ge j\), by its unique prescribed path. These events are disjoint since y is not periodic. The probability of any such visit by m is consequently at most \(3^{1-j}p(y)/(2p(1))\). The overlap of the law from y with the part of the law from 1 avoiding y is bounded by the error for predicting \(W\in A_y\), divided by the smaller prior weight. This gives the upper bound of (8).

For the lower bound use the events of visits at depths \(j\le k\le h/4\). The law of the primitive observation on each is \(B^y_{\ell+h-k,\ell}\). By (5), applied with \(g=\lfloor h/2\rfloor, b=h-g\) and \(b'=b,b-k\), the sum-norm distance from \(B^y_{\ell+h,\ell}\) is
\[
                  \ll_\epsilon \frac P{p(y)} h^{-1/2+\epsilon}
                              + k/\sqrt h .
\]
The terms \(k>h/4\) have total probability \(O(3^{-h/4}P/p(1))\) and the probabilities of the retained terms have first moment at most \(C P/p(1)\). Summing gives the lower bound as asserted. When \(J_y=\infty\), §3 already gives (8) with the stated dependence.

The prediction of W explains why a general argument that coarsened observations forget all integer information would be too strong. For two roots with no forward visit from one to the other the possible W sets are disjoint, even if those roots eventually reach the same cycle.

## 6. A truncated multiplicative Fourier test

Here is a direct spectral consequence of (5) and (8). Take \(h=\lfloor\sqrt\ell\rfloor,\ g=\lfloor h/2\rfloor,\ b=h-g\). The group \(G_Q\) of order \(d=2\cdot3^{\ell-1}\) is cyclic with generator 2 by \(v_3(4^{3^j}-1)=j+1\). For \(k\bmod d\) let \(\chi_k(2)=e(k/d)\) with \(e(x)=\exp(2\pi\mathrm i x)\). For a given y put
\[
       a_y(k)=\sum_{r\in G_Q}B^y_{\ell+g,\ell}(r)
                                      \overline{\chi_k(r)},\qquad
       \rho(k)=\frac{e(-k/d)}{2-e(-k/d)} .
\]
For the following finite real function use the symmetric frequency set specified by distance to the nearest integer:
\[
 C_y(r)=\frac1d
  \sum_{\|k/d\|\le(\ln \ell)/\sqrt b}
                            \rho(k)^b a_y(k)\chi_k(r).
\]
The full sum gives \(K_b B^y_{\ell+g,\ell}\) since \(\rho(k)\) is the positive-geometric transform. Moreover
\[
                   \sum_{r\in G_Q}|C_y(r)-B^y_{\ell+h,\ell}(r)|
                   \ll_{y,\epsilon}\ell^{-1/4+\epsilon}.
\]
Indeed \(|\rho(k)|^2=(5-4\cos(2\pi k/d))^{-1}\), giving arbitrary inverse powers of \(\ell\) on the omitted modes after raising to b. Also \(\sum_k|a_y(k)|^2=O_y(1)\). To check this last assertion use the grid law at \(m'=\ell+g\). A specified primitive residue r comes from integers \(n=3^a u\) with odd \(u\equiv r\bmod Q\). For \(a\le g\) sum the envelope \(p(u/3^{m'-a})\) along this progression, giving mass \(O_y(3^{-a}/Q)\) after normalization. The remaining \(a>g\) have total mass \(O_y(3^{-g})\) by (4), which alone would be too large for a uniform atom bound. More precisely the progression for each such a contributes at most
\[
             C(y)\,3^{-m'}\left(1+3^{m'-a}/Q\right)
                \quad(g<a\le m')
\]
by the same envelope, and for \(a>m'\) the sharper estimate \(O_y(3^{-m'}3^{-2(a-m')})\) follows by summing \(u^{-2}\). Since \(m'3^{-g}\) is bounded, the total atom is \(O_y(1/Q)\). Parseval proves the stated energy bound, and Cauchy–Schwarz from the omitted Fourier energy to sum norm, followed by (5), proves the approximation.

Consequently in (8) one may replace the overlap by
\[
                       1-\tfrac12\sum_{r\in G_Q}|C_y(r)-C_1(r)|
\]
with error \(O_{y,\epsilon}(\ell^{-1/4+\epsilon})\). This uses only a vanishing fraction of the multiplicative Fourier modes. The number retained is still exponential in the grid depth.
