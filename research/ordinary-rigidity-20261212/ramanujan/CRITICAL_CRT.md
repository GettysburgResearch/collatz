# When a critical three-block count must lose local entropy

**Proposed theorem.** All logarithms and entropies here are in bits. Use \(T(x)=x/2\) on even x, \(T(x)=(3x+1)/2\) on odd x. Let \(m\to\infty\), and let \(\mathcal A_m\) be any nonempty set of positive integers in an arbitrary translated interval of length \(2^{2m+o(m)}\). Choose x uniformly from this set. Read the first \(3m\) physical parity bits in three consecutive m-blocks \(P,U,V\). Write \(\gamma=\log_2 3,\ \alpha=1/\gamma\).

Suppose the local law of these bits at a uniformly sampled date converges to a stationary **ergodic** law \(\pi\) with mean \(\alpha\) and entropy rate \(h>0\). The local law means the distributions of all fixed finite windows, ignoring boundary dates. Then
\[
         \boxed{\displaystyle
           \limsup_m\frac{\log|\mathcal A_m|}{2m}<h .}             \tag{1}
\]
In particular this is a strict improvement over counting by the empirical process of the first two blocks even when that process has arbitrarily small fixed positive entropy. The argument uses arithmetic separation as in [Weaver 28 v3](https://rstation.ai/problems/collatz/papers/28/v3) and [92](https://rstation.ai/problems/collatz/papers/92), and a finite cyclic group observation as in [PADIC §3](../noether/PADIC.md).

This is an obstruction to saturating a local entropy bound. It does not show zero growth, treat a singleton, or exclude a critical orbit.

## 1. Typical words and a mixed congruence

The empirical distribution on each sampled \(3m\)-word converges in probability to \(\pi\), also on every fixed macroscopic subinterval of dates. Indeed any subsequential distributional limit of the random empirical laws is supported on stationary laws by the vanishing boundary effect. Its barycenter is \(\pi\), so ergodicity makes it a point mass. The same reasoning on a finite partition applies to each interval, since their barycenters mix to \(\pi\). A rational mesh followed by a diagonal choice therefore lets us retain a proportion tending to one of starts on which the empirical laws of all three blocks converge to \(\pi\) and
\[
            \max_{j\le 3m}|Q_j-\alpha j|=o(m)                      \tag{2}
\]
uniformly, with \(Q_j\) the number of ones through j bits. Keep one triple of block counts \(p,q,v\) retaining at least a \((m+1)^{-3}\) fraction of those starts. Use the new uniform law below. The log cardinality loss is \(o(m)\).

For an m-bit chronological word W put
\[
 C_W=\sum_{i:W_i=1}2^i3^{\#\{j>i:W_j=1\}}, \quad 0\le i<m .
\]
A word with w ones gives \(2^m T^m s=3^w s+C_W\) at a start s. Thus W specifies \(s\bmod 2^m\), and conversely this residue determines W by induction using the odd slope numerator at each step. In particular at fixed w the carry is injective. By (2) each of our three carries is at most \(2^{m+o(m)}\), since each summand has this bound.

Write \(M=2^m,\ N=3^p,\ Q=3^q\), so \(N,Q=2^{m+o(m)}\). The intermediate state \(x_1=T^m x\) lies in a translated interval of length \(2^{2m+o(m)}\) by the formula with P. Define
\[
 \begin{array}{ll}
 0\le L(P)<N, & M^2 L(P)\equiv C_P\pmod N ,\\
 0\le R(U)<M, & QN R(U)+C_U\equiv0\pmod M .
 \end{array}
\]
By the two adjacent congruences for \(x_1\),
\[
            x_1=M L(P)+N R(U)+MN k
\]
for some integer k taking at most \(2^{o(m)}\) possible values. Therefore in \(\mathbb Z/M\),
\[
  Z := T^{2m}x\bmod M
    = A+B+QN k,\quad A= Q L(P),\qquad
      B=(QN R(U)+C_U)/M .                                        \tag{3}
\]
The last expression is formed in integers before reducing.

Each of A and B determines its own word to within \(o(m)\) bits. For A this follows from \(L(P)<N=2^{m+o(m)}\), coprimality of Q and M, and the size and injectivity of \(C_P\). For B fix any small \(\epsilon>0\). Give also its next \(\lceil\epsilon m\rceil\) bits before reduction. For two realizations of these data put
\[
       D=\Delta C_U=J-K,\quad
       J=M\Delta B_{\rm integer},\quad K=QN\Delta R .
\]
Then \(2^{2m+\lceil\epsilon m\rceil}\mid J,\ QN\mid K\), while
\(|J|,|K|\le2^{3m+o(m)}\), \(|D|\le2^{m+o(m)}\). If \(D\ne0\), both J and K must be nonzero eventually. At infinity take the forms \(J,J-K\), at 2 and 3 the coordinate forms. Their product of absolute values is at most \(2^{-\epsilon m+o(m)}\), and passing to the primitive pair cannot increase it by the product formula. The [p-adic Subspace Theorem, Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf) therefore puts these pairs in finitely many rational lines. This contradicts \(0<|D/J|\to0\). Hence \(D=0\) eventually, proving injectivity with the extra bits. Letting \(\epsilon\) decrease proves the claim.

## 2. A finite entropy lemma

Use length-m binary residues A,B,Z with \(Z=A+B+K\bmod 2^m\) where \(H(K)=o(m)\), with no independence assumed. Suppose
\[
            I(A;B)=o(m),\qquad H(Z)\le H(A)+o(m),\qquad
            H(B)/m\to b .
\]
For each prefix length i one may transform the i-th bit of Z by a permutation depending on the earlier bits of Z. Write W for the transformed word. Then for every fixed l and fixed length-l word w,
\[
 \liminf_m \frac1{m-l+1}\sum_{i=0}^{m-l}
             \Pr(W_{[i,i+l)}=w)\ \ge\ b\,2^{-l}.                   \tag{4}
\]
Thus any limiting local law dominates b times fair Bernoulli measure. Permutations may depend on the date and m.

To prove this, condition on K. Then \(I(A;B\mid K)=o(m)\) and
\(I(Z;B\mid K)=H(Z\mid K)-H(A\mid B,K)=o(m)\).
At position i let the history be \(D_i=(K,A_{<i},B_{<i})\), equivalently \((K,Z_{<i},B_{<i})\). By the chain rule, averaged over all i with room for l bits, both
\[
   I(A_{[i,i+l)}; B_{[i,i+l)}\mid D_i),
       \qquad I(Z_{[i,i+l)}; B_{[i,i+l)}\mid D_i)
\]
are \(o(1)\). Indeed for nonoverlapping windows in one alignment, the first conditional informations sum to at most \(I(A;B\mid K)\) by the entropy chain rule, and likewise for the second. On the other hand
\[
         \sum_{i=0}^{m-1} H(B_i\mid D_i)\ge H(B\mid A,K)=bm-o(m).
\]
For any fixed \(\delta>0\), at least a \(b-\delta-o(1)\) fraction of the random positions and realized histories therefore have entropy of this first B-bit at least \(\delta\).

At each history the next l bits of Z are the two corresponding blocks added in the cyclic group modulo \(2^l\), plus a constant. If both local mutual informations vanish, the distribution of the A-block is invariant under every support difference of the B-block. A nonconstant first B-bit gives an odd difference, so the A-block and the Z-block are uniform. By compactness on the fixed finite alphabet, if the first B-bit entropy is at least \(\delta\) and the two informations tend to zero, the Z-block tends to uniform. This applies to all but \(o(1)\) of the selected positions and histories by Markov's inequality, taking a vanishing threshold slowly. Its image W-block is equally close to uniform because the history fixes the earlier Z-bits and the transformation is bijective on continuations. Sending \(\delta\downarrow0\) proves (4).

## 3. Applying the lemma

For each of the m-words \(P,U,V\) its entropy is at most \(hm+o(m)\). For example, partition P into blocks of a fixed length l, losing at most \(2l\) bits at the ends. Average the entropy bound by the sum of the individual block entropies over all l offsets, then use concavity to bound by the entropy at a uniform position. Divide by m and send first m and then l to infinity.

Together P and U fix x modulo \(M^2\), leaving \(2^{o(m)}\) choices. Hence if (1) failed we could pass to a subsequence with
\[
 H(P,U)=2hm+o(m),\qquad H(P),H(U)=hm+o(m),\qquad I(P;U)=o(m).
\]
By §1 this gives \(H(A),H(B)=hm+o(m)\), \(I(A;B)=o(m)\). Also \(H(Z)=H(V)\le hm+o(m)\). The map from the bits of Z in increasing order of significance to the parity word V is a permutation at each new bit given the previous bits. Indeed increasing the start by \(2^i\) preserves the first i bits and changes the i-step state by an odd integer. Apply §2 to (3), taking \(K=QN k\bmod M\). It follows that \(\pi\) dominates h times fair Bernoulli measure. This is impossible, since the ergodic theorem gives distinct almost-sure limiting means \(\alpha\) and \(1/2\). This proves (1).

The last argument also describes an obstruction for mixtures. If the three empirical block laws separately converge in probability to the same stationary law of positive entropy rate h and (2) holds in probability, equality in the upper count exponent forces that law to dominate h times fair Bernoulli measure. In this version the entropy-rate decomposition gives exactly mass h on the fair component and entropy rate zero on the remaining part. In particular if (2) holds for all macroscopic subintervals, a local mixture giving weight h to fair Bernoulli is still not ruled out by that clock bound alone.
