# Fourier powers of the ternary offset at every bias

**Proposed written theorem.** Let \(G_i\) be iid geometric gaps with masses \(\theta(1-\theta)^{k-1}\) for \(k\ge1\), let \(D_j=\sum_{i\le j}G_i\) and
\[
      Z_n=\sum_{j=1}^n 3^{j-1}2^{-D_j}\quad\bmod 3^n.
\]
Write \(e(x)=\exp(2\pi i x)\). For \(a\bmod 3^n\) put
\[
      B_n(a)=\sum_{d\ge n}
               \left|\mathbb E\left[{\bf1}_{D_n=d}\,e(aZ_n/3^n)\right]\right|.
\]
Thus **any** bounded twist in the total gap is allowed. For each \(0<\eta<1/2\) and \(A>0\), some finite p and C give
\[
      \sup_{\eta\le\theta\le1-\eta}
             \sum_{\substack{a\bmod 3^n\\3\nmid a}} B_n(a)^p
                         \le C(1+n)^{-A}.                         \tag{1}
\]
The geometric law of the ordinary Syracuse offset is \(\theta=1/2\). The statement also allows the critical real bias \(\log_3 2\) and all interior biases beyond it. In particular, for such biased laws some fixed number of independent additive copies has continuous density on the ternary integers, uniformly in arbitrary unit multipliers. This does not imply boundedness of even one such copy. The proof uses the frequency argument in [DYADIC](DYADIC.md) and its reversed walk in [FULL, Section 1](FULL.md), including the logarithm estimate named there.

## Pairing at an unbounded stopping time

Use independent Bernoulli bits of bias \(\theta\), with the 1's at positions \(D_j\) starting at one. Group them in pairs with counts \(l_i\) starting at index zero, \(S_i=\sum_{j<i}l_j\). For \(n\ge3\) stop at the first M with \(S_M\ge n-2\); then \(n-S_M\in\{1,2\}\). This is finite almost surely and \(M\ge(n-2)/2\). Given these counts and the remaining bit string, \(D_n\) is determined and the orders of all mixed pairs before M are independent and fair. Interchanging a mixed pair at i changes the offset by \(3^{S_i}4^{-i-1}\) up to sign. Therefore
\[
 B_n(a)\le\mathbb E P,\quad
 P=\prod_{i<M} f_i,\quad
 f_i=\begin{cases}
         \max(1/2,|\cos(\pi r_i)|)& l_i=1,\\
         1&\text{otherwise},
       \end{cases}
\]
where \(r_i\) is the centered representative of \(a3^{S_i}4^{-i-1}/3^n\bmod 1\), inversion being modulo the indicated odd conductor. Thus \(r_i=y_i/3^{n-S_i}\) with \(3\nmid y_i\) and
\[
                     4r_{i+1}=3^{l_i}r_i+w_i .
\]
Use \(|r_i|\ge1/32\) for a hot site. The terminal site is hot. If H counts all hot sites including M, the one-row average at a hot site gives \(\mathbb E[P\exp(\kappa H)]\le e^\kappa\) for a fixed positive \(\kappa\). Apply the product estimate at the bounded stop \(M\wedge N\) and then Fatou.

## The terminal rule

For clarity, we give the differences from the finite-horizon coding proof. At a cold start reset local positions and label sums to zero time. Write \(r_0=4^h v/d\) with \(d=3^{n_{\rm rem}},\ 4\nmid v\), and \(n_{\rm rem}\) the remaining ternary exponent. The real lift
\[
                X_i=3^{S_i}4^{-i}r_0
\]
represents the walk modulo one through date h or the terminal site if earlier. Division takes place on edge h if reached. It cannot lead from a cold position to another cold position without an earlier real return: otherwise the wrap is zero while the numerator at h is not divisible by four. The first real return to size at least \(\delta=1/32\) has size at most \(4\delta\), making that site hot.

Use the division, return, subsequent rise and buffer rules of DYADIC, Section 2, for walk II of FULL. The walk in log size is \(S_i\log3-i\log4\). In particular K is the largest dyadic integer at most \(h+1\) for a first division or at most j for a first return at date j. The rise test uses at most \(T=\lceil K^{1/8}\rceil\) additional steps, and the division buffer uses \(t=\lfloor(\log K)/10\rfloor\) starting with the offending edge for large K. Instead of looking ahead for a short remaining horizon, simply **truncate any rule at the terminal site**. The initial division or return must have been reached by then, since the terminal site is hot. If terminal and return coincide at h, use return. These are stopping rules for the actual sequence of counts. At a hot start record a single edge.

Each segment with a cold start has length \(O(K)\), costs \(O(\log(2K))\) bits and contains a hot destination. Indeed record the length u and total \(S_u\) of its lifted portion and the nearest integer \(a_u=X_u-r_u\), of size \(O(K^b)\) by the bounded rise rule of DYADIC. For any following buffer, record every label and wrap. The reverse rule is
\[
                   r_0=4^u3^{-S_u}(r_u+a_u).
\]
This is an equality of rational numbers, and the short recorded edges invert by the displayed recurrence. Each segment records its case and K, and the finite fields use self-delimiting integer codes. Record the bounded final position at conductor 3 or 9. For fixed n the cumulative count tells the decoder exactly when the terminal field must be read, even though M has no deterministic upper bound. The resulting family of codes is countable and prefix free.

The only new probability bound needed in the segment proof is for a possible truncation of the buffer or rise test. We state it with room to include all cases in which the terminal site lies within \(T+t+2\) edges of the first division or return. At a first division \(i=h\) is deterministic and \(S_i\) has to be within \(2(T+t+2)+2\) of \(n_{\rm rem}\). The binomial maximum atom gives \(O(K^{-3/8})\). At a first return j, still with j comparable to K, we need that same restriction on \(S_j\), and
\[
         \log(\delta/|r_0|)
           \le S_j\log3-j\log4\le \log(\delta/|r_0|)+\log4 .
\]
Thus there are \(O(T+t+1)\) possible j and at each of them only \(O(1)\) possible sums. The same binomial bound applies. All other cases are bounded by dropping the terminal restriction and applying the estimates of FULL, Section 1 for walk II. In particular the full division buffer starts at the deterministic h, and
\[
                3^{S_h}v/d\equiv a_h-3^{-a}W\bmod 4^t
\]
for buffer total a and wrap integer W. Here the denominator d is odd, exactly what the congruence needs. The real-return phase uses \(-j\log_3 4\) and the same two-logarithm bound as in FULL.

Consequently the expected factor of the segment code, with a small positive exponential charge on its length in bits and discount from its hot sites, is at most one as in DYADIC (5) and FULL (7). For the countable code use a deterministic bound on the number of segments first, padding by trivial factors after termination. Nonnegativity and Fatou at that bound tending to infinity give, for code length Q including the final field,
\[
       \mathbb E\exp(sQ-\kappa H)\ll1,\qquad Q\gg \log(1+M).
\]
As there, split the available discount between hot origins and hot destinations to avoid double charging. The length lower bound follows by using at least a constant times the logarithm of one plus each segment length and then summing.

The shortest code length \(q(a)\) is at least \(c\log(1+n)\) for large n and \(\sum_a2^{-q(a)}\le1\) over the unit frequencies. Reconstruction is unique since the initial factor \(4^{-1}\) is a unit. By Cauchy–Schwarz as in DYADIC, \(B_n(a)\ll e^{-s q(a)/2}\). This proves (1).

For the continuous density conclusion use (1) with \(A>1\), Hölder on the primitive frequencies at each conductor, and absolute convergence over all conductors. Taking still more copies makes the density uniformly close to one. For each fixed quotient the geometric law has positive probability in both nonzero residue classes modulo three, so every nontrivial character has absolute mean less than one. The bound is uniform on a fixed finite list of conductors by compactness of the bias interval. This conclusion concerns independent samples on the full ternary group. It gives no control of a prescribed integer trajectory.

