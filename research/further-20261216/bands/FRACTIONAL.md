# Predicting the component from a coarse residue of a real inverse path

**Proposed written reduction.** We work with the real stationary density of [PR 229, DENSITY][density] and the elementary synchronized-pair bound of [PR 231, PAIR][pair]. A translated rational pair estimate in §3 is useful on its own.

The test in this note uses an inverse path from an ordinary odd integer. All positive rational predecessors of trit-power denominator are eligible. Only a residue of the numerator after many steps is observed. Its formula uses the gap word and the initial integer modulo the observation modulus. Under failure, a residue of strictly subcritical information size retains information about the starting integer. Erasing any sublinear number of high trits still allows recovery of its entire ordinary component with probability tending to one. We do not prove the mixing estimate that would force universal convergence.

## 1. Random experiment and criterion

Use the shortcut \(T(x)=(3^e x+e)/2\), where \(e\) is the binary parity of x. It is defined on positive rationals of odd denominator and preserves positivity. Let \(S\) be the next-odd map on odd arguments. Write \(p\) for the left-continuous real stationary density of [DENSITY][density], extended by zero on nonpositive arguments. We use
\[
 p(t)\asymp(1+t)^{-2}\quad(t>0),\qquad
 p(t)=p(2t)+\tfrac13 p((2t-1)/3).
\]
The equation follows everywhere for \(t>0\) by left continuity from the almost everywhere density identity for the two fair affine branches. It gives
\[
               p(t)=\frac13\sum_{a\ge1}p((2^a t-1)/3).              \tag{1}
\]

Draw an odd positive Y with probability \(p(Y)/P\), where \(P=\sum_{y>0\text{ odd}}p(y)\). Starting at \(Y_0=Y\), choose the next gap \(A_j\ge1\) conditionally on \(Y_{j-1}=v\) with probabilities
\[
         \Pr(A_j=a\mid v)=\frac{p((2^a v-1)/3)}{3p(v)},
         \qquad Y_j=(2^{A_j}v-1)/3 .
\]
These are probabilities by (1). The positive integer \(N_j=3^jY_j\) is odd. Put \(D_i=\sum_{j=1}^i A_j\), and write \(h\) for the number of high trits erased. The observation is
\[
 \begin{split}
   R_{m,h}&=N_m\bmod 3^{m-h}\\
       &=2^{D_m}Y-\sum_{j=1}^m3^{j-1}2^{D_m-D_j}\pmod {3^{m-h}},
                    \qquad 0\le h\le m .                          \tag{2}
 \end{split}
\]
This follows by expanding the recursion. Given Y it can be computed from \(A_1,\ldots,A_{m-h}\) and the total of the remaining gaps \(A_{m-h+1},\ldots,A_m\).

Let \(C(y)\) denote the class of y for eventual meeting, allowing different dates. This is an equivalence relation by determinism. Write \(L^y_{m,h}\) for the probability law of (2) from the fixed odd initial state y. We claim, for \(m\ge1\),
\[
 \boxed{\;
   \inf_{g}\Pr\{g(R_{m,h})\ne C(Y)\}
                  \ll\sqrt{\frac{1+h}{m}} .
       \;}                                                         \tag{3}
\]
Here g ranges over functions into the set of classes. No computability is asserted for this estimator. If \(C(y)\ne C(z)\) then in particular
\[
  \boxed{\;
  \sum_{r\bmod3^{m-h}}\min(L^y_{m,h}(r),L^z_{m,h}(r))
        \ll \frac{P}{\min(p(y),p(z))}\sqrt{\frac{1+h}{m}} .
       \;}                                                         \tag{4}
\]
Indeed on each r the estimator misses at least one of these classes.

Thus for every odd positive y a positive upper limit for the overlap in (4) with \(z=1\), along **any** \(h=o(m)\), would suffice to prove the conjecture. More generally it would suffice, for each y, to prove a lower bound which exceeds every fixed multiple of \(\sqrt\epsilon\) as \(\epsilon\downarrow0\) on the upper limit in m with \(h=\lfloor\epsilon m\rfloor\). These are sufficient conditions only.

For a nonconstant invariant binary mark F write \(w=\Pr(F(Y)=1)\), which belongs to \((0,1)\) by strict positivity on every odd integer and by halving. If \(h=\lfloor\epsilon m\rfloor\) for sufficiently small fixed \(\epsilon>0\), the optimal prediction error for \(F(Y)\) from (2) is strictly below \(\min(w,1-w)/2\) for all large m. The observation has entropy at most \((m-h)\log_2 3\). Its dependence on the whole initial gap segment is important. The independent-tail theorem [PR 243, FIBRES][fibres] concerns observations of separate blocks, far from the beginning, and does not show that this residue is independent of Y.

## 2. Exact law on a rational grid

For any odd positive numerator n, the positive rational \(x=n/3^m\) gives a valid backward history with \(Y_m=x\). Indeed forwards on odd rationals each application of S removes a factor three from the displayed denominator, possibly unreduced. There is always a next odd state as \(3x+1>0\) has finite binary valuation. Hence \(Y_0=S^m x\) is an odd positive integer and the intermediate states and gaps are unique. Conversely the sampled history has those gaps, since \(3Y_j+1=2^{A_j}Y_{j-1}\) with \(Y_{j-1}\) odd.

Multiplying the transition probabilities telescopes. We obtain
\[
        \Pr(N_m=n)=\frac{p(n/3^m)}{P3^m}\quad(n>0\text{ odd}).
                                                                    \tag{5}
\]
In particular the component of \(S^m(n/3^m)\) is the sampled class. Equivalently for every bounded invariant mark F on the integers with its extension by first integer arrival,
\[
   3^{-m}\!\sum_{n>0\text{ odd}}p(n/3^m)F(n/3^m)
                    =\sum_{y>0\text{ odd}}p(y)F(y).
\]
This is an identity at every level, with no limit.

## 3. Common binary input with a rational difference

Let X be binary Haar **conditioned to be odd**, and take
\(X'=X+\Delta\) where \(\Delta\in3^{-h}\mathbb Z\) is even in the binary integers. By counted fusion we mean equality of the two states at the same date, with equal odd counts by that date. If \(\tau\) denotes the first such date, then
\[
 \Pr(\tau>b)\ll (1+|\Delta|^{1/4})
                      \sqrt{(1+h)/b}\quad(b\ge1),                  \tag{6}
\]
where the absolute value is the ordinary real one.

We use the integer-offset result [PAIR (1)][pair] with exponent \(1/4\). For clarity, if the states in a fresh Haar chart are U and \(3^k U+c\), with adjusted count difference \(k\ge0\) and \(c\in\mathbb Z\), that estimate bounds the probability of no counted fusion by date b by
\(C(1+k+(|c|/3^k)^{1/4})/\sqrt{b+1}\).
The positive gap and successive-tie arguments are reviewed qualitatively in [OFFSETS §2](OFFSETS.md).

To prove (6) let \(\sigma\) be the first date at which **either** arm has made at least h odd departures, using at least one step even when \(h=0\). Each has a fixed first odd departure and independent fair bits subsequently, by the finite parity bijection. Hence \(\mathbb E\sigma\ll h+1\), and the probability of \(\sigma>t\) decays exponentially for \(t\ge4(h+1)\). The signed count gap is a martingale after the common first bit and has increments of absolute value at most one. Bounded stopping and Fatou give an expected absolute gap at \(\sigma\) of \(O(\sqrt{h+1})\).

At every date j orient the pair by increasing count. Write the higher state as \(3^{k_j}\) times the lower state plus \(c_j\), with ties broken deterministically. All these offsets are in \(3^{-h}\mathbb Z\). At date \(\sigma\) the offset is integral. In fact after equalizing the two powers of three, the numerator of the difference in the affine formulas is
\[
       \pm3^{\max(Q_j,Q'_j)}\Delta+D_{\rm high}-3^{k_j}D_{\rm low},
\]
where \(D_{\rm high},D_{\rm low}\) are integer intercepts in the formulas with denominator \(2^j\). At \(\sigma\) this numerator is an ordinary integer and the difference is binary-integral, proving the assertion.

Put \(J_j=(|c_j|/3^{k_j})^{1/2}\). For \(j\ge1\) the calculation of [OFFSETS §2](OFFSETS.md) works unchanged for rational offsets and gives
\(\mathbb E(J_{j+1}\mid\text{past})\le\chi J_j+1\), \(\chi=(1+\sqrt3)/(2\sqrt2)<1\).
The first fixed bit costs at most an absolute constant times \(1+|\Delta|^{1/2}\). Thus
\[
  \sup_{j\ge1}\mathbb E J_j\ll 1+|\Delta|^{1/2},\qquad
       \mathbb E J_\sigma\ll (1+h)(1+|\Delta|^{1/2}).
\]
For the second inequality, sum the conditional drift estimate multiplied by \(1_{\sigma>j}\) up to a bounded stop, drop the negative drift, then use Fatou. In particular \(\mathbb E\sqrt{J_\sigma}\ll\sqrt{1+h}(1+|\Delta|^{1/4})\). On \(\sigma\le b/2\) the lower state is a fresh odd-affine function of unread bits with unit slope and hence Haar. Apply the integer-offset estimate there. The complementary event costs \(O((1+h)/b)\) by Markov, which together with the trivial bound proves (6).

## 4. Comparing two lifts of the observation

Put \(M=3^m, B=3^{m-h}\). The probability \(p_r=\Pr(R_{m,h}=r)\) satisfies
\[
                     p_r\asymp B^{-1} .
\]
Indeed odd lifts have spacing \(2B/M\) in real coordinates. Use (5) and the inverse-square bound, counting the \(M/B\) odd lifts in \((0,2]\) for the lower bound.

Make two independent draws of the full history conditional on the same r, mixing these product laws with weights \(p_r\). We bound the probability that their sampled classes differ. Write the two numerators in increasing order as \(n,n+2Bj\), \(j\ge0\). Put \(\Delta=2Bj/M=2j/3^h\), and restrict the smaller rational \(n/M\) to a real interval \([2i,2i+2)\), \(i\ge0\). The joint weight for each such n and j is at most
\[
        \frac{C B}{M^2}(1+i)^{-2}(1+i+\Delta)^{-2}               \tag{7}
\]
including either order.

A different sampled class requires no counted fusion through m shortcut steps from \(n/M\) and \(n/M+\Delta\), since fusion would imply an eventual integer meeting, irrespective of the date of denominator removal. This nonfusion event depends just on \(n/M\bmod 2^m\) for fixed \(\Delta\), by the affine difference formula at equal counts. As n runs over the M odd integers of this interval, the fraction for the event is at most twice its odd Haar probability because \(M\ge2^m\) and M is odd. By (6), summing (7) over n and then i,j costs at most a constant times
\[
 \sqrt{\frac{1+h}{m}}\,
 \frac B M\sum_{i,j\ge0}
       \frac{1+\Delta^{1/4}}{(1+i)^2(1+i+\Delta)^2}
                 \ll\sqrt{\frac{1+h}{m}} .
\]
The last bound uses \(B/M=3^{-h}\) and an integrable majorant \(C(1+i)^{-2}(1+\Delta)^{-7/4}\). For each r the most likely class has error no larger than the disagreement probability for two independent conditional draws, since the sum of squared probabilities is at most their maximum. This proves (3).

[density]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md
[pair]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/PAIR.md
[fibres]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/coordinator/FIBRES.md
