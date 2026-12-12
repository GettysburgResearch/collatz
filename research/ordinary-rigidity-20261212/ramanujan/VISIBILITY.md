# A short contraction test on one ordinary binary progression

**Proposed written theorem with the indicated arithmetic input.** Write
\[
 T(2x)=x,\qquad T(2x+1)=3x+2,\qquad
 \gamma=\log_2 3,\qquad \mu=1-\gamma/2 .
\]
Let \(Q_j(y)\) count the odd departures in the first j steps. For a given positive integer n, let v be uniform on the integers in \([2^k,2^{k+1})\) and consider the lift
\[
        x=2^k v+n,\qquad
        E_k(n,v)=\left\{\min_{0\le j\le10k}T^j x\le2^{k/512}\right\}.
\]
There is an absolute \(c>0\) such that
\[
 \boxed{\qquad
 \begin{array}{ll}
 \Pr(E_k(n,v))\ge1-2^{-ck}
     &\text{if n visits 1, for all sufficiently large k depending on n},\\[2pt]
 \Pr(E_k(n,v))\le 2^{-ck}
     &\text{if } n\le 2^{k/32}\text{ and n has not visited 1 by k}.
 \end{array}\qquad}                                                \tag{1}
\]
In the second assertion k must be sufficiently large **absolutely**. The arithmetic onset is ineffective. The event can be computed by integer arithmetic, raising the state to the 512th power. In particular, for any coupling of the uniform variables \(v_k\) at the several k, almost surely, **simultaneously for every fixed n**, the single test \(E_k(n,v_k)\) agrees eventually with the truth of convergence for n. This follows by summability for each n and a countable intersection. No independence between samples is required.

This transfers the fate of each individual integer to an exponentially sharp dichotomy on a progression through a single octave. The full conjecture would follow from even a subexponential fraction of positive tests for each fixed n along an unbounded sequence of k. The theorem does not supply that fraction unconditionally. On the full octave the exceptional progression itself has proportion only \(2^{-k}\).

The argument also supplies an exponential estimate for both tails of the first passage time on a smooth progression, apart from any question of convergence.

## 1. Passage to a positive power of the source length

Let \(V\to\infty,\ m=\log_2 V\), and take
\[
         y=a v+r,\quad V\le v<2V,\quad 0\le r\le 2a ,
\]
with positive integers V,a and integer r. Assume a odd, \(a\le V^C\), and its part outside a fixed finite set of primes equal to \(V^{o(1)}\). Fix \(0<\delta<1\), and take \(H\) real with
\[
       V^\delta\le H\le aV^{1-\delta},\qquad
       R=\log_2(aV/H),\qquad
       \sigma_H=\inf\{j\ge0:T^j y\le H\}.
\]
For each fixed \(\epsilon>0\) there is \(c_0>0\) such that
\[
       \Pr\{|\sigma_H-R/\mu|>\epsilon m\}\le V^{-c_0}.              \tag{2}
\]
Failure to cross counts on the late side. The exponent can be chosen in terms of the fixed parameters only. This is a linear-deviation estimate. The input from [FLOW §2](FLOW.md#2-joint-equidistribution-of-prospective-binary-grids) is the rational \(S\)-adic Subspace Theorem argument for a single grid. No convergence rate from a path limit or from the ordinary means of labels is used.

### A uniform short tape estimate

Fix \(C_1>0\). For some small fixed \(\lambda>0\), let \(0\le h\le\lambda m\). At each prospective date and grade \(0\le g\le j\le C_1 m\) with
\[
                       3^g2^{-j}a V\ge V^{\delta/2},                 \tag{3}
\]
the state \(z=\lfloor3^g2^{-j}y\rfloor+b\) has a binary residue modulo \(2^h\) within \(O(V^{-c_2})\) of uniform in total variation, uniformly over all integer b. When \(j\le m/3\), simply sample v through \(j+h\) binary bits. The integer \(3^g y\) has odd slope in v so the result is immediate.

For \(j>m/3\) take \(\xi=\delta/1000\) and \(\lambda\le\delta/1000\). In the torus coordinate with slope \(\alpha=a3^g2^{-j-h}\), we claim
\[
        \|l\alpha\|_{\mathbb R/\mathbb Z}
                        \ge V^{-1+\delta/4}
          \qquad(0<|l|\le 2^h V^\xi).                              \tag{4}
\]
If the nearest integer is zero this follows from (3). Otherwise take the integer pair \((l a 3^g, 2^{j+h}d)\), with d the nearest integer, and take the coordinate forms at all primes of the fixed set enlarged by 2 and 3. At infinity use the first coordinate and the difference. Under a violation the product of the absolute values of the forms is at most \(V^{-1+\delta/4}|l|a_{S'}\), a negative power, and the height is polynomial in V. The Subspace Theorem as in FLOW puts such pairs in finitely many rational lines. Their two 2-adic valuations differ by at least \(j-\xi m\to\infty\), impossible on one such line. All parameter choices are covered by this argument along sequences.

Convolving with the normalized Fejér kernel of order \(\lfloor2^h V^\xi\rfloor\) gives density \(1+O(2^h V^{\xi-\delta/4})\) by the geometric sum and (4). The chance of displacement greater than \(2^{-h}V^{-\xi/2}\) is \(O(V^{-\xi/2})\), as is the mass of the smoothed law within that distance of any cell boundary of the partition into \(2^h\) cells. This proves the stated estimate for some \(c_2>0\). A parity word of length h is a bijective function of these h bits, by exposing one bit at a time. Thus any such prospective tape obeys the fair Bernoulli bounds up to this exponentially small error in m.

### Record levels remove the large-offset problem

Put \(A_j=j-\gamma Q_j(y)\). At any first passage to a larger positive level of A, its overshoot is less than one and
\[
           0\le T^j y-2^{-A_j}y\le j/2 .                            \tag{5}
\]
Indeed a step ending at i contributes to the final correction at most \(2^{A_i-A_j}/2\), and \(A_i\le A_j\) throughout this prefix. Thus the true record state belongs to one of the prospective grids with an integer offset of size at most \(j/2+1\), even if earlier offsets were large.

We detail the concentration of \(\tau(B)=\inf\{j:A_j\ge B\}\) for \(B=R\) and \(B=R+3\). It suffices to take a small fixed \(0<\epsilon<\delta/10\). Take \(C_1\) larger than \((C+2)/\mu+2\), and divide the drop B into M equal increments of size \(b=B/M\), with M a fixed integer so large that \(C_1/M<\lambda/2\). Use dates of first crossing the successive levels \(ib\), beginning with date zero. At each finite starting date \(j\le C_1m\), condition (3) holds for its actual grade because \(A_j\le B+1\) and \(H/16\ge V^{\delta/2}\) eventually. Consequently for any fixed \(c_3>0\), outside a set of probability at most \(V^{-c_4}\), simultaneously on **every** prospective tape satisfying (3) with \(j\le C_1m\), grade \(0\le g\le j\), integer offset \(|b'|\le j+2\), and length \(h\le\lambda m\), the drop in h steps differs from \(\mu h\) by at most \(c_3 m\). This is Hoeffding followed by the polynomial union using the short tape estimate. In particular it applies to the selected record states by (5), without conditioning on a record.

If \(\tau(B)\le B/\mu-\epsilon m\), some consecutive levels are reached within \((B/\mu-\epsilon m)/M\) dates of one another. The drop on this piece is at least \(b-1\), exceeding its mean by at least \(\mu\epsilon m/M-1\). If \(\tau(B)>B/\mu+\epsilon m\), some interval between levels lasts more than \((B/\mu+\epsilon m)/M\) dates. Take the **first** such interval, whose start is at most \(C_1m\). In its first \(\lfloor(B/\mu+\epsilon m)/M\rfloor\) dates the drop is less than b and the deficit from the mean at least \(\mu\epsilon m/M-1\). Both cases contradict the simultaneous comparison for \(c_3=\mu\epsilon/(2M)\) at large m.

A true arrival at or below H requires \(A_j\ge R\) since \(y\ge aV\). Conversely at the first crossing of \(R+3\) by time \(C_1m\), (5) gives \(T^j y\le 3H/8+C_1m/2<H\) for large V, since \(y\le3aV\). These bounds sandwich \(\sigma_H\) with the desired exceptional probability, taking a slightly smaller tolerance in the level estimates. This proves (2).

## 2. Applying the estimate to a prescribed initial integer

For \(1\le n<2^k\), the initial k parities of \(2^k v+n\) equal those of n and
\[
               T^k(2^k v+n)=3^{g}v+T^k n,\qquad g=Q_k(n).
\]
The intercept is less than \(2\cdot3^g\), since dividing the affine formula by \(3^g\) bounds the contribution of the initial integer by \(2^{-k}n\) and all the remaining terms by \(\sum_{i=0}^{k-1}2^{i-k}<1\). No state through the initial k dates can be below \(2^k\) by the halving bound. Apply (2) with \(V=2^k,\ a=3^g,\ H=2^{k/512}\). The new log drop is
\[
                        R=k+\gamma g-k/512 .
\]
If n reaches 1, \(g=k/2+O_n(1)\) along the final two-cycle. Then \(R<9\mu k-c_5 k\) for some absolute \(c_5>0\) and all sufficiently large k, since \(\gamma<8/5\) by \(3^5<2^8\).

If n has not reached 1 by k, all the odd inputs are at least three. As in [PR229, ONEBIT §3](https://github.com/GettysburgResearch/collatz/blob/4f444880aa53850e13c88142e48fc6cda227aebd/research/pursuit-20261211/arithmetic/ONEBIT.md),
\[
      2^{4k}\le 2^{4k}(T^k n)^4\le2^{7g}n^4,
\]
using \((3+1/3)^4<2^7\) at each odd departure. Thus \(n\le2^{k/32}\) implies \(g\ge31k/56\). Since \(3^{53}>2^{84}\),
\[
  R/k-9\mu
    \ \ge\ \frac{283}{56}\gamma-8-1/512
    \ >\ \frac{283}{56}\frac{84}{53}-8-1/512\ >\ 1/256 .
\]
This leaves an absolute linear margin on the other side of the available 9k dates, proving (1).

## 3. Recovering the entire first-hit clock

For a fixed target u let \(D_u\) be the natural density of its predecessors and let \(\tau_u(x)\) be the first hitting date, with \(+\infty\) on a miss. With \(M=k+\gamma Q_k(n)\), uniformly in \(1\le n<2^k\) and real z, one also has
\[
 \Pr\!\left\{\tau_u(2^k v+n)\le k+M/\mu+
                        \frac{\gamma\sqrt M}{2\mu^{3/2}}z\right\}
             =D_u\Phi(z)+o(1),                                     \tag{6}
\]
where \(\Phi\) is the standard normal distribution function. In particular if n visits 1 the proportion of these lifts that have visited 1 by \(10k\) tends to \(D_1>0\). If n avoids 1 this probability is exponentially small by (1).

Indeed for the post-prefix population of §2 use [PAIR (1)](PAIR.md) at \(j=\lfloor(\gamma g+k/2)/\mu\rfloor\). It replaces the progression by the ordinary interval of length \(3^g 2^k\) starting at \(3^g 2^k+T^k n\), in total variation of the state and count. The probability of having already hit u is negligible in both populations by (2), for instance with \(H=2^{k/4}\) and a fixed linear margin. For the ordinary population one may translate v to start at \(3^g2^k\) at unit spacing, losing \(O(2^{-k})\) in total variation. The entire subsequent hitting date including misses is readable from the state. Apply the fixed-target clock theorem for ordinary intervals [as quoted in PR215](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/CRITICAL_CORRECTION.md). There the natural-log normalization becomes exactly the scale in (6). Passing to an octave uses subtraction of the two cumulative counts and a bounded log change. Uniformity in z follows by monotonicity, continuity of the Gaussian limit and convergence of the total hitting mass. The comparison is qualitative for (6). The large-deviation bound (1) does not use the fixed-target theorem.

## Machine-checked integer obstruction

[Visibility.lean](Visibility.lean) imports [Sharp.lean](Sharp.lean) and hence [Window.lean](Window.lean). In the avoiding case of (1), `lift_deficit` proves on actual positive shortcuts that any tested arrival has date \(k+j\), \(j\le9k\), and that the j steps after the forced prefix have at least \(k/520\) fewer odd departures than \(j/2\). The discrete record theorem also proves the bound (5) whenever the integer statistic \(41j-65Q_j\) is at its running maximum, using \(3^{41}\le2^{65}\). The code checks the fourth-power comparison, the lift and all rational threshold margins needed by those two finite assertions. Lean 4.36.0 with Mathlib and warnings as errors reports only `propext`, `Classical.choice` and `Quot.sound`. The arithmetic equidistribution, concentration and limit arguments are written proofs.
