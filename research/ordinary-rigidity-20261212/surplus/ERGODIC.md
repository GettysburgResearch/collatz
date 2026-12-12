# Entropy at a fixed ternary target with dependent gaps

**Proposed theorem.** Assume the [p-adic dimension formula](../noether/PADIC.md), including its fixed-block version. The resulting theorem concerns the actual stationary law of the gaps, allowing long dependencies. Throughout this file log denotes the natural logarithm.

Let \(G=(G_i)_{i\ge1}\) be any stationary process of positive integers with \(\mathbb E G_1<\infty\). Use its own, possibly nonergodic law P to measure all probabilities. Set
\[
 D_i=G_1+\cdots+G_i,\qquad
 Y_n=\sum_{i=1}^n3^{i-1}2^{-D_i}\pmod{3^n}.
\]
Write \(h(\omega)\) for the entropy rate on the ergodic component of a realization \(\omega\), in nats per gap. With information functions evaluated at the realized symbols,
\[
 \begin{split}
   -\frac1n\log P(Y_n)&\longrightarrow\min(h(\omega),\log 3),\\
   -\frac1n\log P(G_1^n\mid Y_n)&\longrightarrow(h(\omega)-\log 3)_+.
 \end{split}                                                     \tag{1}
\]
Both limits hold almost surely and in \(L^1\). In particular
\[
       \lim_n n^{-1}H(G_1^n\mid Y_n)
                =\int(h(\omega)-\log 3)_+\,dP(\omega).             \tag{2}
\]
The conditioning in (1) and (2) is on the n-digit residue. A statement about a prescribed target, including a very rare one, is given in §3.

## 1. Making an independent reference with small atoms

Use the Shannon–McMillan–Breiman theorem
\[
             I_L=-L^{-1}\log P(G_1^L)\longrightarrow h
                     \quad\text{a.s. and in }L^1 .
\]
For the countable finite-entropy version see Przytycki and Urbański,
[Conformal Fractals, §§2.5 and 2.8](https://www.math.unt.edu/~urbanski/pubook/PUbook_last.pdf).
Here \(H(G_1)\le(\log 2)\mathbb E G_1\) by comparison with the law of mass \(2^{-j}\) at j. For clarity on the nonergodic form, in the two-sided extension take the conditional information of the present given its last k symbols. These functions converge by martingale convergence and have integrable supremum. Indeed inside each symbol event of mass b the measure where any conditional information exceeds t is bounded by \(\min(b,e^{-t})\), by partitioning at the first crossing and conditioning there. Summing the integrals costs at most \(1+H(G_1)\). The chain rule and Birkhoff, bounding the tail errors by the supremum from k onward and then sending k to infinity, give the invariant conditional mean of the infinite-past information. This is the component entropy rate since the invariant field is measurable in the past (use backward frequencies of all cylinders), so the infinite-past conditionals also disintegrate as the component conditionals.

Fix a rational \(r>0\) with \(P(h>r)>0\). For large L give each length-L word w the preliminary mass
\[
       v_L(w)={\bf1}_{D_L(w)\le L^2}\min(P(w),e^{-rL}),\quad
       b_L=\sum_w v_L(w).
\]
Then \(\liminf b_L\ge P(h>r)\) by the information limit and Birkhoff. Use an independent-block reference whose single-block distribution is
\[
       R_L(w)=(1-e^{-rL})v_L(w)/b_L+e^{-rL}2^{-D_L(w)}.
\]
Its maximum is at most \(C_r e^{-rL}\) for one constant independent of L. For each fixed L it has an exponential tail in the block sum and positive mass on every word.

Let \(\mathcal I\) be the invariant field, and write
\[
   c_L=-L^{-1}\log R_L(G_1^L),\quad a_L=\mathbb E(c_L\mid\mathcal I).
\]
On the retained range, \(c_L\le\max(I_L,r)+o(1)\) with deterministic error. Everywhere \(c_L\le r+(\log2)D_L/L\). The latter majorants are uniformly integrable as averages of identically distributed integrable functions (truncate each summand). Since \(P(D_L>L^2)\to0\), this gives
\[
           \int_{\{h>r\}}(a_L-h)_+\,dP\longrightarrow0.             \tag{3}
\]
Thus along a deterministic sequence of L tending to infinity we have \(\limsup a_L\le h\) almost surely on that event.

Under the independent-block model the affine map of a block is
\[
                x\mapsto Y_L(w)+3^L2^{-D_L(w)}x ,
\]
using the full rational sum for the translation. The fixed-block theorem applies. Indeed for m blocks the exceptional probability for total exceeding \(C_Lm\) is \(O(3^{-2Lm})\) for large enough \(C_L\), by exponential Markov. At each good total the integer obtained by clearing its dyadic denominator determines all gaps by successive dyadic valuations. Its size is at most \(3^{Lm}2^{C_Lm}\). Thus a fixed multiple of Lm trits suffices and there are only linearly many good slopes. The maximum output atom for m blocks at precision Lm is bounded by
\[
        \exp\big(-Lm\,\min(\log 3,r-L^{-1}\log C_r)+o_L(m)\big),   \tag{4}
\]
where \(o_L(m)/m\to0\) for each fixed L.

## 2. Keeping the correct pointwise cost

For each n use the mixture \(Q_n\) of the L possible alignments, with equal weights. In alignment j the first \(0\le j<L\) gaps are independent with mass \(2^{-g}\), followed by as many whole independent \(R_L\) blocks as fit, then the same individual reference on the leftover gaps. Conditioning on the first j gaps, the next Lm trits after the first j trits are a unit affine image of the whole-block residue. Thus (4) bounds the largest \(Q_n\)-mass of any output with Lm replaced by n and error \(o_L(n)\).

For each realization the log cost under the mixture is at most the average log cost over the alignments. The complete blocks averaged this way cost \(\sum_{i=0}^{n-L}c_L(T^i\omega)\) where T is the shift. Boundary symbols cost \(o(n)\) a.s. since \(G_n/n\to0\) by summability of the tail probabilities. Hence
\[
                  \limsup_n -n^{-1}\log Q_n(G_1^n)\le a_L
                              \quad\text{a.s.}
\]
There is no ergodicity assumption on the L-fold shift.

For every fixed \(\epsilon>0\), the event on which
\[
     P(G_1^n)\le e^{\epsilon n}Q_n(G_1^n),
         \qquad P(Y_n)>e^{2\epsilon n}Q_n(Y_n)
\]
has P-probability at most \(e^{-\epsilon n}\), by summing the first bound over the offending outputs. Borel–Cantelli applies simultaneously at countably many L, r and positive rational \(\epsilon\). On \(h>r\), for almost every realization choose arbitrarily large L from (3) with \(a_L<h+\epsilon/2\). The first inequality then holds eventually by Shannon–McMillan–Breiman. Using (4), passing through those L, and sending \(\epsilon\downarrow0\) gives a lower limit at least \(\min(\log 3,r)\). Taking the supremum over the indicated rationals proves the lower estimate also when h varies with the realization.

The upper estimate follows from \(P(Y_n)\ge P(G_1^n)\) and the summable bound \(P\{P(Y_n)<3^{-n}e^{-\epsilon n}\}\le e^{-\epsilon n}\). The second assertion of (1) follows by subtraction. Both nonnegative information rates are dominated by \(I_n\), hence uniformly integrable. This proves (1) and (2).

## 3. Uniform fibre consequence

For each n take **any** nonempty family \(\mathcal F_n\) of n-gap words of total at most An with one common output \(y_n\bmod 3^n\). Use a uniform word W in that family. Suppose the law at a uniform random cyclic starting position has local limit P along a subsequence. Such subsequences exist by the first moment bound. Every limit is stationary, with mean at most A. Then along the chosen subsequence
\[
          \limsup_n \frac{\log|\mathcal F_n|}{n}
                    \le\int(h-\log3)_+\,dP.                         \tag{5}
\]

To see this, fix l. Use the chain rule in disjoint l-blocks, given all preceding symbols, and average over the l possible offsets. There are at most \(2l\) boundary symbols per offset of cost \(O_l(\log n)\) in total. At any complete block starting after i symbols, the past determines its local l-trit output. Indeed subtract the first i terms from the fixed target, divide by \(3^i\), and multiply by \(2^{D_i}\) modulo \(3^l\). Dropping all other information therefore bounds the conditional entropy by the local block entropy conditional on that output. Concavity of conditional entropy now gives
\[
        H(W)\le \frac{n-l+1}{l} H(B_l\mid Y_l(B_l))+O_l(\log n)
\]
for the block \(B_l\) at a uniform nonwrapping position. Its law has the same limit as the cyclic sample. At fixed l the entropies converge. Each coordinate has uniformly bounded mean, and the entropy in values \(j>K\) is uniformly small by comparison with weights proportional to \(j^{-2}\) on that tail. In detail, if the tail mass is b its entropy contribution is at most \(-b\log b+2\mathbb E[{\bf1}_{j>K}\log j]\) for large K. Truncating the coordinates therefore loses uniformly little joint entropy, and the output has a finite alphabet. Divide by n and send l to infinity using (2).

The same reasoning works with a random word of any law with fixed output and the same total bound, replacing log cardinality by its entropy. In particular, if the local limit is ergodic of mean a, (5) is at most
\[
                  [a\log a-(a-1)\log(a-1)-\log 3]_+,
\]
by the maximal entropy property of the geometric law, with \(0\log0=0\). A bound computed only from the overall mean can lose information because positive part is taken **inside** the component integral. At zero rate these estimates still permit exceptional individual words, including a single periodic word.

