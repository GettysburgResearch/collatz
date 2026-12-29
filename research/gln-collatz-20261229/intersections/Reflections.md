# Cross two products on one reflected clock

**Proposed finite rank lemma and entropy consequences.** Unlike the high-order argument in [Products](Products.md), this one uses only two factors per measurement. It gives simultaneous recovery at two and three with no asymptotic Diophantine theorem. The context for taking a reflection is that the two corrected heights have fixed total date on a reflected clock.

Let $y_0,\ldots,y_{K-1}$ be consecutive distinct positive odd states,
$$
                 2^{g_i} y_{i+1}=3y_i+1.
$$
Given a residue $s$ modulo $K$, define
$$
              j=[s-i]_K,\qquad P_i=y_i y_j.
$$
Thus the two indices move in opposite directions. Products themselves are ordinary integers. Let $m=2^a3^b$ with $a,b\ge0$ and let logs be binary.

## 1. Exact recovery at every complementary pair of precisions

Take $h\ge1$, $i+h<K$, $j-h\ge0$. Send both gap words from $i$ to $i+h$ and from $j-h$ to $j$. Then
$$
         P_i\bmod m,\qquad P_{i+h}\bmod m
$$
determine **both** $y_i,y_j$ modulo $m$.

To see this put $x=y_i,z=y_j$ and expand the two words as
$$
       A y_{i+h}=B x+C,\qquad D z=B y_{j-h}+F,
       \qquad B=3^h.
$$
Here $A,D$ are positive powers of two and the two offsets $C,F$ are coprime to six. Indeed the first odd departure contributes an odd summand while all the other summands are even, and the last odd departure contributes a power of two modulo three. Hence with $P=P_i$ and $Q=P_{i+h}$ the known linear reading is
$$
                   R=BD P-AB Q-CF=BF x-CD z.                     \tag{1}
$$
At two, $BF$ is a unit and $CD$ is even. The odd value $x$ solves
$$
                      BF x^2-Rx-CD P=0\pmod{2^a}.
$$
Two odd solutions differ by a factor annihilated by $BF(x+x')-R$, which is odd because $R$ is odd. This proves uniqueness. Recover $z$ from $P$ using the odd inverse of $x$.

At three, $CD$ is a unit, $BF$ a multiple of three and $z$ a unit since $j\ge h\ge1$. Use
$$
                      CD z^2+Rz-BF P=0\pmod{3^b}.
$$
Every unit solution has $z\equiv -R/(CD)\pmod3$. Two such solutions differ by a factor annihilated by $CD(z+z')+R\equiv -R\not\equiv0\pmod 3$. Thus $z$ is unique among units and $x$ follows from $P$. Omit an absent factor and apply the Chinese remainder theorem. The proof also works when the two words overlap in the original trajectory.

In particular for $h=1$ there is only the cost of the two gaps. This is a useful directional asymmetry. Moving both indices forward instead would give a symmetric expression in $x,z$ in (1) and could have a nearly double root at two. Moving them in opposite directions gives simple roots at both primes.

## 2. Every fixed reflected date has large product entropy

Suppose $y_i\le 2^{N+o(N)}$ and $\log K=(\delta+o(1))N$ for some $\delta>0$. For a uniform cyclic date $I$ and $J=[s-I]_K$,
$$
     2H(P_I\bmod m)\ge
             H(y_I\bmod m,y_J\bmod m)-O(1)
            \ge H(y_I\bmod m)-O(1),                              \tag{2}
$$
uniformly over $s,m$. Use $h=1$, $P_I$ and $P_{I+1}$ which have identical marginal laws, with the two gap costs bounded in entropy by the bounded mean gap. The latter follows by telescoping $g_i=\log 3+\log y_i-\log y_{i+1}+\log(1+1/(3y_i))$ and using distinctness. A positive integer gap has a prefix code of length the gap itself. The at most two dates crossing an endpoint cost $O((\log K)/K)$ by sending $I$ directly when needed.

In particular, every $m$ with $\log m\ge N-o(N)$ yields
$$
                     H(P_I\bmod m)\ge \tfrac12\log K-o(N)        \tag{3}
$$
because one residue permits at most $2^{o(N)}$ values of the state. These estimates are pointwise in the total date $s$, including choices depending on the segment. They also hold after first fixing any auxiliary statistic of $I$ on average at a loss of at most its entropy on the right of the **undivided** recovery inequality, provided one retains both conditioned output entropies. To recover a factor of two with the very same conditioning label $Z_I$, it suffices that $Z_{I+1}$ and $Z_I$ determine each other with $o(N)$ bits, since $H(P_{I+1}\bmod m\mid Z_{I+1})=H(P_I\bmod m\mid Z_I)$.

As an example let $G_i=\sum_{l<i}g_l$. The corrected height product $y_0^2\,3^{I+J}2^{-G_I-G_J}$ costs $O(\log N)$ bits given $s$. Indeed $I+J$ has at most two choices and $G_i-\gamma i=O(N)$ uniformly by the same telescoping formula and distinctness. Thus (3) survives even after fixing this information on average over its values. Under $y_i\in[2^{N-o(N)},2^{N+o(N)}]$, the log of the actual product differs from the corrected one by $O(K\,2^{-N+o(N)})$. Its real log bin at resolution $K2^{-N}$ therefore costs $o(N)$ more bits. These real measurements are fully compatible with (3), because an actual product can have $2N+o(N)$ bits.

## 3. A separate high-order consequence with a date constraint on *each* pair

Use the hypotheses and precision range of [OddProducts](OddProducts.md). Independently sample $s$ pairs of uniform dates $(I_j,J_j)$. Fix either $+$ or $-$ throughout, and set $S_j=I_j\pm J_j\pmod K$. For either choice of $\tau=1$ or $-1$ put
$$
              B_j=y_{I_j} y_{J_j}^{\tau}\pmod{2^n}.
$$
Then for all sufficiently large fixed $s$,
$$
  H\left(\prod_{j=1}^{s} B_j\ \middle|\ S_1,\ldots,S_s\right)
                         \ge (1-\epsilon)n-o_s(N).              \tag{4}
$$
This statement averages over the independent constraints, while (2) holds for every single $s$ there. All the pairwise corrected product or quotient labels can also be included for matching signs ($\tau=1$ for $+$ and $\tau=-1$ for $-$), by the $O_s(\log N)$ cost above.

Here is the conditional transport argument for (4), with group sums replacing multiplication in the proof. Write $(S,B)$ for a single pair. Denote by $h_m$ the entropy of a sum of $m$ independent $B$'s **given their separate $S$'s**. Then $0\le h_m\le n$. Let $g_m^+,g_m^-$ be the corresponding gains on adjoining one fresh $B$ with the indicated sign, adding its own label to the conditioning. For any fixed labels the variables across the samples are independent. Applying the entropy triangle inequality of [Products §3](Products.md) for each choice of these labels and averaging gives
$$
         g_m^+\le h_{2m}-h_m,\qquad g_m^-\le g_m^++h_{2m}-h_m.
$$
Use the coupled pair $B'=y_{I+1} y_J^\tau$ and $B=y_I y_J^\tau$ with cyclic indexing. Their difference in group notation is the one-step ratio $D=y_{I+1}/y_I$, **independent of $S$** since $I$ and $S$ are independent. The conditional law of $B'$ given $S$ is the original law of $B$ given the shifted label $S+1$, and the shifted label is still uniform.

Take $r$ independent such coupled pairs, with a fresh independent $m$-sample noise block for each of their $2r$ entries. Condition on all labels, one per coupled pair and one per noise sample. Splitting and recombining the noises as in [Products (7)](Products.md) bounds the entropy gain from adding $r$ ratios to the sum of $2rm$ noises by $r(g_m^++g_m^-)$ after averaging. The resulting conditional entropy is at least that of $r$ independent ratios because their sum is independent of all labels and of the noises. Hence
$$
                 h_{2rm}\ge H(D_1+\cdots+D_r)-3r(h_{2m}-h_m).
$$
[OddProducts §4](OddProducts.md) gives the lower bound $(1-\epsilon/2)n-o(N)$ for the first term at some fixed $r$. Choose $m$ among finitely many consecutive powers of two by telescoping, making $3r(h_{2m}-h_m)\le\epsilon n/2$. The bound for all sufficiently large fixed $s$ follows by monotonicity.

## 4. Gap

The two crossed products give an exact joint decoder with the desired small multiplicity. A third step is missing. One would need an *upper* bound on the product entropies on the reflected family or a strict excess from several independent decoders. Sparse individual parity alphabets do not directly give such an upper bound. Two independent alphabets of exponent $0.95$ can already fill a product reading of exponent one.
