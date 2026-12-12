# Guessing the elapsed clocks from the exact first landing

**Proposed written theorem using joint fine-scale mixing.** Use the shortcut map T. Choose x uniformly in \([2^m,2^{m+1})\), set \(k=\lfloor m/100\rfloor\), \(Y=2^{m-k}\), and write
\[
  \tau=\min\{j:T^j x\le Y\},\quad y=T^\tau x,\quad q=Q_\tau(x)
\]
when this time exists. Here Q counts odd departures. Allow a rule that sees the exact landing integer y and then lists at most B guesses for the pair \((\tau,q)\). The rule can vary arbitrarily with m. For every fixed A and \(B\ge1\),
\[
 \Pr(\text{landing exists and the list contains the pair})
       \ll B/\sqrt m+ O_A(m^{-A}).                                \tag{1}
\]
For a single guess the order \(1/\sqrt m\) is attained. The same upper bound holds for a list of times alone, or of odd counts alone. In particular a long deterministic suffix starting at y cannot erase these fluctuations even if its length depends on the entire future of y.

The input is [Weaver, Paper 5/v2, Theorem 1](https://rstation.ai/problems/collatz/papers/5/v2), also [Wren, Paper 7/v3, Proposition 5](https://rstation.ai/problems/collatz/papers/7/v3). We use joint total variation only after summing over words and landings. We do not assume a uniform pointwise statement at rare ternary residues or sums. Relative first-passage estimates and terminal clocks have been studied in the works cited there and in [Paper 175](https://rstation.ai/problems/collatz/papers/175). The proof here keeps the exact shortcut endpoint with its possible final even steps and lets the prediction be an arbitrary list on that endpoint.

## Uniform consequences

* For **any set of targets** and any choice of at most B permitted pairs of clocks at each target, the fraction of the octave whose first visit to that set lands at an allowed pair is \(O(B/\sqrt m)\), provided arrivals before the lower-level passage are excluded. Once at y, the first target and the remaining two clocks are fixed, so subtract them from the list. If the target is already reached at the landing, use the empty suffix.
* For any **single** target a, without any exclusion on early arrivals, the fraction at any prescribed first-visit time, or any prescribed first-visit odd count, is \(O(1/\sqrt m)\) uniformly in a and the prescribed integer. Indeed there are at most \(2^{j}\) starts reaching a by a given exact shortcut time j, and we will discard an exponentially small set to ensure \(\tau\le m/4\). A prescribed time alone or odd count alone can be handled the same way as a pair by the bounded multiplicity below.
* In each escaping component use a grade g increasing by one at odd steps and unchanged at even steps, or a label p decreasing by one at every step. Such labels can be defined by comparison with one representative orbit, as in [the crossing argument](../symbolic/Symbolic63Crossings.md). Select at most B grades per component or at most B values of p per component. Even over **all** components at once the fraction selected is \(O(B/\sqrt m)\), since y determines the component and the selected values prescribe q or \(\tau\).
* For the exact first-hit rows of [PR212](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-infinite-descent-20261127/escape/FAIR_CLOCK_DIFFUSION.md), (1) removes the iterated logarithm in [the neighborhood bound](TUBES.md), with a different external input. In fact, uniformly in positive odd a, odd count n and time h,
\[
       \frac{3^n}{a2^h}\#\{x>X:\text{ first reaches }a
                     \text{ at }(n,h)\}\ll (\log X)^{-1/2}
                     \quad(X\ge2).
\]
Every such x is at most \(a2^h/3^n\). Sum the octave counts geometrically up to this bound and use \(m\ge\lfloor\log_2 X\rfloor\). In particular each synchronized class of an escape has relative size at most this rate at large source heights. Neither result controls a synchronized class consisting of one small source.

## Typical paths to a short first passage

Write \(t=\tau\), \(X=2^m\), \(\gamma=\log_2 3\). Except on a set of exponentially small probability,
\[
 k\le t\le M=\lfloor m/4\rfloor,\qquad
              \lfloor k/4\rfloor\le q\le M,\qquad Y/2<y\le Y .
\]
Indeed the first M parity bits are uniform by the parity bijection on a full residue period. At least \(k/4\) of the first k are odd, and at most \(0.55 M\) of the first M are odd, outside exponentially small tails. The bound \(T^j x\ge 2^{-j}x\) precludes earlier passage than k. At M the affine estimate
\[
 T^M x\le 2^{(0.55\gamma-1)M} 2X+(3/2)^M<Y
\]
gives passage for large m. The last step loses at most a factor two.

All prior values exceed Y. The [diameter calculation](Fiber.lean) gives
\[
         3^q x\le 2^t y\le (3/2) 3^q x,\qquad
                   X/Y\le 2^t3^{-q}\le6X/Y.                      \tag{2}
\]
Consequently for each prescribed t there are at most four possible q, and conversely. This proves the bounded multiplicity used above.

## From physical starts to a joint distribution

Take q independent positive gaps with probabilities \(\Pr(G_i=d)=2^{-d}\). Put
\[
 S_j=G_1+\cdots+G_j,\quad Z_q=\sum_{j=1}^q3^{j-1}2^{-S_j}\pmod{3^q},
 \qquad P_q(s,z)=\Pr(S_q=s,Z_q=z).
\]
For a path reaching y at time t with q odd steps, read the gaps backwards. The first gap counts the last odd step and all following even steps, and so on back to the earliest odd input. Initial even steps are left unused. If the gaps sum to s, then \(s\le t\) and the affine formula gives \(y\equiv Z_q\pmod{3^q}\). At fixed t and y this gap list determines at most one x. [Lean verifies the encoding, cleared residue and injectivity](Decode.lean) from the shortcut step equations.

Dropping all path restrictions, the number of starts for a single pair and y is bounded by
\[
                   \sum_{s\le t}2^s P_q(s,y\bmod3^q).            \tag{3}
\]
The factor is \(2^s\) since this is the reciprocal probability of each individual list with sum s. The initial zeros are determined by \(t-s\).

## A common short prefix for all guesses

Take \(d=\lfloor k/8\rfloor\) and take m large. For every eligible q replace \(P_q(s,z)\) by
\[
        P_q^*(s,z)=3^{d-q}\Pr(S_q=s,Z_d=z\bmod3^d).
\]
The oscillation input gives \(\sum_{s,z}|P_q-P_q^*|\ll_D d^{-D}\) for every fixed power D. The first d gaps determine \(Z_d\). Independently the remaining \(q-d\gg m\) gaps have maximal sum atom \(O(1/\sqrt m)\), by the negative binomial formula \(\binom{v-1}{q-d-1}2^{-v}\) or Stirling at its mode. Hence with \(W_d(z)=3^d\Pr(Z_d=z)\),
\[
                 P_q^*(s,z)\ll 3^{-q}W_d(z\bmod3^d)/\sqrt m .
\]
Summing the powers \(2^s\) in (3) and using (2) bounds the main term per guess by \(C(X/Y) W_d(y)/\sqrt m\). The same nonnegative function works at every q. Its sum on the allowed y is at most \(Y+3^d\) since it has mean one on each complete period. Thus the main term is \(O(B X/\sqrt m)\).

For the error take **all** eligible pairs t,q satisfying (2), ignoring the lists. At one pair the sum over y is bounded by
\[
               2^t (Y/3^q+1)\sum_{s,z}|P_q-P_q^*|
                        \ll_D X d^{-D}
\]
for every fixed D, since \(3^q\le3^M<Y\). There are at most \((M+1)^2\) pairs. Taking D large and restoring the discarded tail gives (1).

## Scale of the optimum

Kolmogorov's maximal inequality for the first M independent fair binary decisions gives probability at least one half that \(|Q_j-j/2|\le 2\sqrt m\) simultaneously for all \(j\le M\). On the intersection with the typical passage event, (2) then yields
\[
             t-\gamma q=k+O(1),\qquad
             t=k/(1-\gamma/2)+O(\sqrt m).
\]
There are only \(O(\sqrt m)\) possible pairs here by (2). A single constant guess thus has probability \(\gg1/\sqrt m\). This lower bound concerns the landing experiment, without prescribing a subsequent target.

## Verification boundary

The gap encoding is a finite Lean proof. The joint mixing theorem is external, and the summation and asymptotic claims are written arguments. No convergence or density-one assertion follows from these row bounds.
