# A power bound at the full cycle determinant

**PROPOSED written theorem.** The Fourier coefficients of the fixed-weight numerator law are simultaneously small, even at the full determinant in the range of a possible primitive integer cycle. Their sufficiently high powers have small **sum**. This gives relative equidistribution of a fixed number of independent copies there. It does not yield relative equidistribution of a single copy.

Let \(C=\sum_{i:w_i=1}2^i3^{\sum_{j>i}w_j}\) on uniform words of length N and weight h. Fix \(\eta>0,\ \eta N\le h\le(1-\eta)N\). Allow every integer d coprime to six with
\[
             1<d\le \min(2^N,3^h\exp(N^{1/8})).                 \tag{1}
\]
For \(\phi(a)=\mathbb E\exp(2\pi i a C/d)\), there exists \(\tau=\tau(\eta)>0\) with
\[
                      \max_{a\ne0\bmod d}|\phi(a)|\ll N^{-\tau}.    \tag{2}
\]
For each \(A>0\) there is an integer \(k=k(\eta,A)\) with
\[
                        \sum_{a\ne0\bmod d}|\phi(a)|^k\ll N^{-A}.    \tag{3}
\]
One may restrict to primitive words. Independent copies \(C_1,\ldots,C_k\) with any unit coefficients \(b_i\bmod d\) therefore satisfy, uniformly in \(r\bmod d\),
\[
               d\Pr\left(\sum b_iC_i\equiv r\bmod d\right)
                           =1+O(N^{-A}).                           \tag{4}
\]
In particular the equations are solvable for **every** target r at large N. For \(d=D=2^N-3^h>0\), use the identity
\[
         C(w_1\cdots w_k)=\sum_{i=1}^k 2^{(i-1)N}3^{(k-i)h} C(w_i).
\]
All these coefficients agree modulo D. Concatenating independent rows gives a genuine parity word whose numerator is relatively equidistributed modulo the **one-row** D, even though each constituent block must have weight exactly h. The longer word has a different determinant.

The full D satisfies (1) for all sufficiently long primitive integer cycles. Indeed the shortcut states in one period are distinct positive integers. The product formula over odd departures gives
\[
   N\log 2-h\log 3=\sum_{x\ \mathrm{odd\ in\ cycle}}\log(1+1/(3x))
                         \le (1+\log h)/3 .
\]
And \(h/N\) lies between \(1/2\) and \(\log_3 2\) for a nontrivial positive cycle.

The proof uses two different estimates. The [longer walk](EXPONENTIAL.md) gives a high moment of polynomial size by concatenation with a loss for each fixed total. To overcome that loss we prove (2) without paying the whole conditioning factor, using a return argument from the [dyadic law](DYADIC.md) in both directions.

## 1. A stop at a late hot site

Use centered fractions with odd denominator d. Each x is a nonzero point of \((1/d)\mathbb Z/\mathbb Z\). Let the labels \(l_i\sim\mathrm{Bin}(2,\theta)\) be independent, with \(\theta\) in a fixed compact interior interval. Put \(\delta=1/32\), count \(|x_i|\ge\delta\) as hot, and consider either walk
\[
 \mathrm{I}:\quad 3^{l_i}x_{i+1}=4x_i+w_i,\qquad
 \mathrm{II}:\quad 4x_{i+1}=3^{l_i}x_i+w_i .                       \tag{5}
\]
In each identity \(w_i\) is the integer making the indicated congruence hold for the centered representatives. In either case let \(0\le f_i=f(l_i,x_i)\le1\) satisfy the row estimate \(\mathbb E(f_i\mid x_i)\le1-\rho\) at hot sites for some \(\rho>0\). Then for any large m and \(1\le L\le m/2\),
\[
 \sup_{x_0}\mathbb E\left[\prod_{i<\lfloor 3m/4\rfloor} f_i\,
          {\bf1}_{\exists j\in[L,m/2]\ \mathrm{hot}}\right]\ll L^{-c}.       \tag{6}
\]
The constants may depend on \(\rho\) and the bias interval, not the modulus.

**Proof for I.** Use the segments from Sections 2–5 of [the dyadic argument](DYADIC.md) on an infinite label string, dropping the near-end convention. A segment at a cold start is almost surely finite, since the total label count eventually exceeds \(v_3(d x_0)\). Before that happens the lift is valid because d is a unit at three. Every arithmetic step of that proof still holds. In the division buffer all positions have denominators prime to three, and the congruence there uses only this property. The real clock has exactly the same increments.

Write \(H_e\) for the hot count through the terminal site of any e-edge prefix. For every \(\kappa>0\), the segment estimate (5) there gives some \(s>0\) for which
\[
    \mathbb E\exp\left(s\sum_{\rm segments}\log(1+\text{length})
                       -\kappa H_e\right)\le 1                     \tag{7}
\]
when stopping after any bounded number of complete segments by a stopping rule on completed segments. Indeed each cold-start segment with at least one hot destination has conditional expected factor at most one using half the discount, by the dyadic-scale summation there. A single hot-start edge uses the other half at the source. Multiply the charged factors and pad with ones after stopping. Any unused discount only reduces the left side.

Run segments until their total length e first reaches L. Their number is at most L. On the event in (6), the last segment ends by time \(\lfloor3m/4\rfloor\) for large m. A hot-start edge causes no difficulty. For a cold start the first hot site occurs at the return or immediately after the initial division, so it is no later than the indicated hot site at or before \(m/2\). The extra length is \(O(m^{1/8}+\log m+1)\). This argument needs no restriction on the overshoot outside the event. Now \(e\ge L\) entails \(\sum\log(1+\text{length})\ge\log(1+L)\). On this event \(H_e\le H_{\lfloor3m/4\rfloor}\). Apply (7), the row estimate \(\mathbb E[\prod_{i<u} f_i \exp(\kappa H_u)]\le e^\kappa\) for small \(\kappa>0\), and Cauchy–Schwarz. This gives (6).

**Changes for II.** Write \(d x_0=4^h v,\ 4\nmid v\), let \(S_i=\sum_{j<i}l_j\), and use \(X_i=3^{S_i}4^{-i}x_0\) through date h, so division always occurs on edge \(i=h\) unless the segment has already ended. A cold start with no earlier return must be hot after that division edge, because otherwise the wrap vanishes and \(4\mid v\). The real return uses \(A_j=S_j\log3-j\log4\), with maximum upward increment \(\log(9/4)<\log4\). At the first return the lift has magnitude in \([\delta,4\delta]\). The stopping, first-passage and likelihood arguments are unchanged, with the sign of the centered walk reversed and the order of the bias coupling reversed. The real phase is now a translate of \(-j\log_3 4\) modulo one, giving the same discrepancy bound.

For a full division buffer starting at i, write \(a_i=X_i-x_i\) with \(|a_i|\ll K^b\) as before. The equation over its t edges is \(4^t x_{i+t}=3^{a}x_i+W\), a the relative label sum. Thus
\[
                 3^{S_i}v/d\equiv a_i-3^{-a}W\bmod 4^t.
\]
For fixed \(a_i\), buffer labels and wraps there is at most one class of \(S_i\) with period at least \(2^{2t-3}\) for large t, by the order of 3 modulo powers of two and \(4\nmid v\). On this event i is **deterministic**, \(i=h\asymp K\), even if the preceding return occurred at a random earlier date. Independence of the relative string and the binomial sum at i gives a bound
\[
                O\!\left(K^b e^{\zeta t}(2^{3-2t}+K^{-1/2})\right)
\]
on few hot buffer destinations, using the sparse-wrap count and the elementary residue bound of [Section 4](EXPONENTIAL.md). Decrease b and \(\zeta\) if necessary, with \(t=\lfloor(\log K)/10\rfloor\). The many-hot estimate uses the same discount. This proves (7) and (6) for II.

## 2. A bridge and its middle interval

Pair the first \(2m\) bits, \(m=\lfloor N/2\rfloor\). If there is a remaining bit, fix it at either allowed value. Write g for the weight of the pairs. The counts are independent \(\mathrm{Bin}(2,\theta)\) with \(\theta=g/(2m)\), conditioned on \(S_m=g\). The conditional expectation over mixed-pair orders has absolute value bounded by the product \(P=\prod_{i<m} f_i\) for walk I, where
\[
     x_i= a\,4^i 3^{h-S_i}/d\bmod1,\qquad
     f_i=1\ (l_i\ne1),\qquad
     f_i=\max(1/2,|\cos(\pi r_i)|)\ (l_i=1),
                     \quad 3r_i=x_i\bmod1 .
\]
Here \(r_i\) is taken on the d-grid. This follows from the phase difference \(a4^i3^{h-S_i-1}/d\) for a mixed pair. Both endpoints of x are **fixed** under the conditioning. Reading backwards uses walk II from that fixed endpoint with reversed labels. For \(l_i=1\), \(x_{i+1}=4r_i\bmod1\). Thus a hot source in either direction gives \(\|r_i\|\ge\delta/4\) on that label. The row estimate holds in both directions.

Every event or bounded nonnegative payoff using the first \(\lfloor3m/4\rfloor\) labels in either direction has expectation under the bridge at most a constant times its independent expectation. The Radon–Nikodym ratio is the remaining binomial probability divided by the central one, \(O(m^{-1/2})/\Omega(m^{-1/2})\). Put \(L=\lceil N^{1/8}\rceil\). If any site between L and \(m-L\) is hot, (6) in the two directions bounds its contribution to \(\mathbb E[P\mid S_m=g]\) by \(O(L^{-c})\). The unused factors are at most one.

If **all** these sites are cold, the wraps vanish on every interior edge, so
\[
       3^{S_{m-L}-S_L}d x_{m-L}=4^{m-2L}d x_L .
\]
The integer \(d x_L\) is nonzero and divisible by \(3^{S_{m-L}-S_L}\), and \(d x_{m-L}\) is nonzero and divisible by \(4^{m-2L}\). By (1), \(S_{m-L}-S_L\ge h-1-4L\) and \(2m\ge N-1\),
\[
                      |x_L|,\ |x_{m-L}|\ \ge e^{-C L}.             \tag{8}
\]
Choose the traversal with nonnegative expected log increment, I when \(\log4-2\theta\log3\ge0\), II otherwise. On the first \(\lfloor m/3\rfloor\) edges of the middle interval in that direction, absence of wraps and (8) imply that the running sums of those increments stay below \(C' L\). The whole test on increments lies in the first three quarters of that traversal. By the bridge comparison, then monotone coupling to the zero-drift bias, its probability is at most \(O((L+1)m^{-1/4})\) from the stopped first-moment bound in Section 4 of the dyadic argument. This bound uses only the increments, so no conditioning on the remote starting magnitude in (8) is necessary. Combining the cases and averaging the leftover bit proves (2).

## 3. From a maximum to a summable power

For a fixed leftover bit, the final frequency in (5) is a fixed permutation of the initial one on the bridge, say \(\pi\). We use a single-block code for a polynomial bound on one high moment, before using the maximum bound to improve it. This works even when the coefficients of successive rows are different modulo d.

For a path of m edges in walk I of weight g put \(Q=H+\sum\log(1+\text{length of cold run})\), with all sites counted. The [three run estimates](EXPONENTIAL.md) apply in the two directions of (5), using centered numerators \(d x_i\) and exactly the same parameters. The length bound for the refund in that proof uses \(\log d=O(m)\), which follows from (1). Its hypothesis \(M\ge\log d\) can equivalently be replaced in (5) there by \(\log d\le C M\) for a fixed C, since only the polynomial size of the refund uses it. The two boundary runs cost \(O(\log m)\). Combining those estimates with the hot row estimate gives
\[
                    \sup_x \mathbb E_x[P\, e^{s Q}{\bf1}_{S_m=g}]
                                \le (m+2)^{C_3}.                     \tag{9}
\]
For clarity, apply Hölder to \(e^{\kappa H}P\) and the three factors \(e^{uQ_i-\kappa H}\) on paths with total g. The factor using a reverse estimate is summed from the single fixed terminal state \(\pi x\), since reversing preserves label probabilities. Choose exponent weight \(1/2\) on the hot factor and \(1/6\) on each other factor, with \(\kappa\) in the latter three replaced by half the hot coefficient. The combined exponent dominates \(sQ-O(\log m)\) for small s and the weight is \(P^{1/2}\ge P\).

As in [Section 2](EXPONENTIAL.md), a code of cost \(O(1+Q)\) bits gives every label and wrap incident to a hot site and the length and total of every cold run. Here the internal edge labels in a cold run are represented by their total. Equality of codes forces \(4^m\) to divide the difference of the **terminal** centered numerators. Indeed subtracting the path equations gives \(3^g\Delta y_m=4^m\Delta y_0\), with \(y_i=d x_i\). As \(d\le 2^N\le 2\cdot4^m\), one extra bit suffices to identify the terminal numerator, and \(\pi^{-1}\) then recovers the initial frequency. This is the reason for the binary cap in (1).

Let \(q(x)\) be the shortest such prefix-free description length for the starting point x on paths with total g. Thus \(\sum_x2^{-q(x)}\le1\) and every path starting there satisfies \(Q\ge c_4 q(x)-C_4\). By (9), dividing by the central probability and taking a sufficiently large fixed integer J gives
\[
   \sum_x\left(\mathbb E_x[P\mid S_m=g]\right)^J\le(m+2)^{C_5}
\]
for some fixed \(C_5\). The same bound for \(\sum|\phi|^J\) follows by the pair majorant and convexity in the leftover bit. Increasing J by a sufficiently large constant using (2) gives (3).

Proper powers have probability \(\exp(-c_6 N)\) for some \(c_6(\eta)>0\), by the binomial mode bound and counting each proper period at most N/2 at the same density. Thus every single Fourier coefficient changes by \(O(\exp(-c_6 N))\) under restriction to primitive words. After increasing the fixed moment if needed, the total error from the k-th powers of these differences is exponentially small because \(d\le2^N\). The elementary inequality \((a+b)^k\le2^{k-1}(a^k+b^k)\) for nonnegative a,b suffices. Finally Fourier inversion and Hölder give (4), as each multiplier permutes the nonzero frequencies.

## What remains

For a single block, even \(\sum_{a\ne0}|\phi(a)|^2\) can be exponentially large. In fact Parseval and the diagonal pairs give a lower bound \(d/\binom Nh-1\). In the critical rows with \(D=2^{N-o(N)}\) and \(h/N\to\log_3 2\), this grows exponentially. A bound on a higher power sum cannot just be interpolated down to the first power. The question for integer cycles is the **signed** sum \(1+\sum_{a\ne0}\phi(a)\) for one primitive block at \(d=D\), or an arithmetic way of avoiding that sum altogether. The bridge estimate does not prove that it vanishes.
