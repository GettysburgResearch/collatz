# An unrestricted interval bound with exponent 0.939

**Proposed written theorem.** Use the shortcut map T on positive integers. Let I be any interval of m consecutive positive integers, and put \(k=\lceil\log_2 m\rceil\). Write \(Q_t(x)\) for the number of odd inputs in the first t steps from x. The following three counts are \(O(m^{0.939})\), uniformly in I.

1. Starts \(x\in I\) which never go strictly below \(x/2\) by time \(4\lceil k/3\rceil\).
2. Distinct pairs \((T^{k^2}x,Q_{k^2}(x))\) for \(x\in I\).
3. Dates with state in I on any one finite trajectory with pairwise distinct states.

No parity pattern is excluded. The constants are ineffective. In particular any p distinct consecutive states require a range \(\gg p^{1000/939}\). A counting estimate allows individual exceptions even on a path starting in a small interval.

[Weaver and Wren, Paper 110, Theorem 1](https://rstation.ai/problems/collatz/papers/110) gives the exponent \(H_2(\log_3 2)-1/251\), about 0.94597, for 1 and 2 with a **shorter** halving deadline \(k+\lfloor k/10\rfloor\). See also [Paper 28/v3](https://rstation.ai/problems/collatz/papers/28/v3), [Paper 73/v2](https://rstation.ai/problems/collatz/papers/73/v2) and [Paper 92](https://rstation.ai/problems/collatz/papers/92) for arithmetic separation, moment methods and compression. Here the final continuation supplies a fourth factor. Instead of stopping a chunk early when its carry is large, we count the possible signed carries by spacing and change the weight on a suffix. The finite block calculation is [checked in Lean](Free.lean). The following argument is external to that check.

## Two tests on the original source

Put \(\gamma=\log_2 3,\ \theta=1/\gamma\). Let L be a positive integer. In every interval of \(2^{3L}\) consecutive positive integers the number of starts satisfying
\[
           Q_L\ge\theta L-10,\qquad Q_{4L}\ge4\theta L-10               \tag{1}
\]
is \(O(2^{3L\cdot0.939})\). We first prove this statement.

For a binary word w write \(q(w)\) for its ones count and
\[
 C(w)=\sum_{i:w_i=1}2^i3^{\#\{j>i:w_j=1\}},\qquad
 R(w)=[-3^{-q(w)}C(w)]_{2^{|w|}} .
\]
The first index is zero. Brackets denote a least nonnegative residue. A word of length d from x satisfies \(2^dT^dx=3^{q(w)}x+C(w)\), so it specifies x modulo \(2^d\) by R. Conversely, each residue specifies one word, since matching modulo \(2^d\) implies the same first bit and matching successors modulo \(2^{d-1}\).

Split the first \(K=3L\) bits into three length-L chunks and follow them by the length-L word z. Fix the ones totals of the first three chunks. Write \(Q=Q_K\). For the chunk w at position j (one of \(0,L,2L\)) put
\[
       m'=K-j,\quad n=Q_{j+L},\quad
       W=[2^{-m'}C(w)]_{3^n},\quad
       Z=(2^{m'}W-C(w))/3^n.
\]
All the n are at least \(\theta L-10\). The affine equation for \(y=T^Kx\) implies
\[
               y\equiv \sum_w 3^{Q-n} W\pmod {3^Q}.                 \tag{2}
\]
The sum is over the three positions. Indeed the carry for the whole word is the sum of \(2^j3^{Q-n} C(w)\).

For \(B<x\le B+2^K\), subtract \(\lfloor B/2^K\rfloor3^Q\) from y. The result lies in \([0,3\cdot3^Q)\) by the affine equation and \(C<2^K3^Q\). The sum in (2) also lies in that interval. Thus (2) becomes an integer equality up to a fixed translation and one of a bounded number of multiples of \(3^Q\). Reducing modulo \(2^L\), we need
\[
                   \sum_w 3^{Q-n}W-R(z)=a\pmod {2^L}               \tag{3}
\]
for one of a bounded number of targets a. Counting tuples suffices because their first K bits specify at most one x in the interval.

## Spacing in a fourth moment

Give each word weight \(t^{q(w)}\), where \(t=1.46608\). For a chunk let
\[
         E=\max_{v\text{ suffix of }w}(\gamma q(v)-|v|)\ge0
\]
including the empty suffix. In each of the first three chunks fix also a maximizing suffix length d (break ties by the least d) and its ones count h. This costs only polynomially many choices. Now \(E=\gamma h-d\) is fixed and \(C(w)\le L 2^{L+E}\) by the individual summands.

On \(\mathbb Z/2^L\) place the weights at their outputs in (3), adding multiplicities. Use an unnormalized Fourier transform and normalized counting measure on the dual. The fourth power of its \(L^4\) norm is exactly the weighted number of quadruples of words with the sum of their first two outputs equal to that of the last two, by character orthogonality.

Consider this moment for one chunk. Denote signed sums with signs \(+,+,-,-\) by \(\Delta\). Since \(3^{Q-n}\) is odd, \(2^L\mid\Delta W\). The integer \(D=\Delta C\) therefore has a representation
\[
              D=2^{m'+L}a'-3^n b',\qquad
              |2^{m'+L}a'|,|3^n b'|\ll 2^{m'}3^n .                 \tag{4}
\]
Indeed \(a'=2^{-L}\Delta W\) and \(b'=\Delta Z\). The bounds use \(0\le W<3^n\) and \(C<2^L3^{q(w)}\) with \(q(w)\le n\).

For every fixed \(\epsilon>0\), all distinct possible D for this chunk and choice of totals are spaced at least \(2^{(1-\epsilon)L}\) apart for sufficiently large L. Otherwise subtract their representations to get \(U-V\ne0\) smaller in magnitude than this spacing, with U divisible by \(2^{m'+L}\), V by \(3^n\), and both of size \(O(2^{m'}3^n)\). Both are nonzero as \(\gamma n\ge L-10\gamma\). At infinity use the forms \(U,U-V\), and at two and three the coordinate forms. The product of their absolute values is
\[
          \ll 2^{m'}3^n 2^{(1-\epsilon)L}2^{-m'-L}3^{-n}
          = 2^{-\epsilon L}.
\]
Dividing the pair by its gcd cannot increase the product. Its height is bounded by \(2^{O(L)}\). The [classical p-adic Subspace Theorem, Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf#page=1) thus leaves only finitely many rational lines. On each eligible line \(|U-V|/|U|\) is a fixed positive number, impossible as \(|U|\ge 2^{m'+L}\). All constants here are uniform.

Since \(|D|\le4L2^{L+E}\), at most \(O_\epsilon(L 2^{E+\epsilon L})\) signed sums occur. We next bound the mass for each fixed signed sum.

## A five-bit bound and the change of weight

Define a measure on residues modulo 32 by \(f_s(r)=s^{Q_5(r)}\), allowing the input zero, and write
\[
            A(s)=\sum_{a\bmod32}\left(\sum_{r\bmod32}
                       f_s(r) f_s(a-r)\right)^2.
\]
For any four odd coefficients, the weight of four independent length-five words with a prescribed linear combination of their R values modulo 32 is at most \(A(s)\) with common weight \(s^q\). Indeed by Fourier inversion and Hölder it is bounded by the product of the four Fourier fourth norms. Each norm is \(A(s)^{1/4}\) since multiplication by an odd number permutes the characters.

This bound can be applied **conditionally at successive five-bit positions**. In a chunk of fixed total g write
\[
             C(w)=3^g\sum_{i:w_i=1}2^i3^{-Q_{i+1}(w)} .
\]
If the first a bits are known, the new five bits contribute, modulo \(2^{a+5}\), exactly \(-2^a3^{g-Q_a(w)}R(\text{new block})\). Earlier summands are fixed and later ones vanish. Here and throughout, odd denominators are inverted modulo the indicated power of two. Thus \(D=\Delta C\) forces a prescribed linear combination of the four block residues with odd coefficients. A previously impossible prefix contributes zero. The same argument works for the tail collision \(\Delta R(z)=0\bmod 2^L\), by omitting the outer factor \(3^g\) and changing sign, so the tail totals can vary. Restricting the paths by totals or by the choice of suffix can only reduce the available children at a node.

Set \(s=1.92947\), \(P=18.50312\). The integer certificate gives
\[
        s^4\ge3t^4,\qquad A(t)\le P^5,\qquad A(s)\le(2P)^5 .
\]
All four words in the chunk moment have h ones on the fixed final d positions. For a fixed D, change the weight on these positions alone from t to s. This increases the mass of every admissible quadruple by \((s/t)^{4h}\ge 3^h\). Split the two portions separately into five-bit blocks, using trivial constant bounds on their remainders. The conditional bound just proved shows that the original mass at D is at most
\[
                O(3^{-h}P^{L-d}(2P)^d)=O(2^{-E}P^L).
\]
This cancels the spacing cost \(2^E\). Each chunk moment is therefore \(O_\epsilon(L 2^{\epsilon L} P^L)\). The tail moment is \(O(P^L)\).

Apply Fourier inversion and Hölder once more, now to the four factors in (3), then sum over the polynomial number of choices of totals and suffix data. By (1) each actual tuple has weight at least \(t^{4\theta L-10}\). The resulting count, for some fixed c, is
\[
                 O_\epsilon(L^c 2^{3\epsilon L/4}P^L t^{-4\theta L}).
\]
The certificate checks \(\log_2 P<4.2097,\ \log_2 t>0.55195,\ \theta>0.6309\) and
\[
       (4.2097-4(0.6309)(0.55195))/3<0.93894.
\]
Taking \(\epsilon=10^{-4}\) leaves a strict margin to 0.939 after division by \(3L\). This proves the two-test estimate.

## The halving deadline

Take \(L=\lceil k/3\rceil\), enlarging the interval to length \(2^{3L}\). The case \(m=1\) is trivial. Discard the at most \(4L\) starts with \(x\le4L\). If \(T^i x\ge x/2\) up to time \(4L\), then at either test time d,
\[
 -1\le \log_2(T^d x/x)=\gamma Q_d-d+
        \sum_{i<d:\,T^i x\text{ odd}}\log_2(1+1/(3T^ix))
       \le \gamma Q_d-d+\frac{8L}{3x\ln2}.
\]
This implies (1). Since \(2^{3L}<8m\) for \(m>1\), assertion 1 follows.

## Labelled compression and occupation

For an interval of length \(2^{3L}\) let \(G_L\) be the supremum of the number of distinct labelled endpoints over all such intervals, using the common time \(s_L=2L(L+1)\). The count for a fixed interval cannot increase at later times, because a labelled endpoint determines its labelled successor.

We prove \(G_L\le B 2^{3\rho L}\), where \(\rho=0.939\). Starts passing (1) contribute at most \(B_0 2^{3\rho L}\). For the rest choose a failed test \(d\in\{L,4L\}\) and group by its exact odd count q. Write \(r=\lfloor\theta d-10\rfloor-q\ge0\), and put
\[
              j_r=\min(\lfloor L/6\rfloor,\ 3+\lfloor r/2\rfloor).
\]
For each group, the diameter of the possible states at time d is at most
\[
     2^{3L}3^{-10-r}+(3/2)^{4L}
          < 2^{3(L-j_r)}
\]
for sufficiently large L. The first term is at most \(2^{3L-15-1.5r}\) since \(\gamma>1.5\), and the second has exponent below \(2.34 L\), while \(3(L-j_r)\ge 2.5L\). The additive term uses \(C(w)\le3^d\), obtained by replacing all bits by ones. Thus the endpoints are in one interval of size \(2^{3(L-j_r)}\), regardless of the original translation. Their old label q is fixed. Since \(s_L-d\ge s_{L-1}\ge s_{L-j_r}\) for large L, they contribute at most \(G_{L-j_r}\) new labels.

The sum of the induction coefficients is bounded by
\[
 2\sum_{r=0}^{4L}2^{-3\rho j_r}
 \le \frac{4\cdot 2^{-9\rho}}{1-2^{-3\rho}}+
             2(4L+1)2^{-3\rho\lfloor L/6\rfloor}<1/2
\]
for large L. Take \(B\ge2B_0\) and cover the finitely many smaller scales by increasing B. This closes the induction. For the original m, \(k^2\ge s_{\lceil k/3\rceil}\) for all sufficiently large k. This proves assertion 2, with bounded cases absorbed by the constant.

Finally, exclude at most the last \(k^2\) dates of any finite simple trajectory. The remaining dates with state in I have distinct endpoints after \(k^2\) steps by simplicity. This proves assertion 3. A single primitive period also qualifies.

## Verification boundary

The weight calculations and log inequalities are kernel computations with no axioms. Neither the spacing theorem, the Fourier estimates, nor the passage to the three conclusions has been formalized here. These written arguments require independent scrutiny. The estimate does not prove a pointwise descent statement.
