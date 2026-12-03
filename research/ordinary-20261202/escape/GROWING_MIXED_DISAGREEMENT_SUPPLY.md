# Both directions of disagreement simultaneously at growing binary and ternary precision

Let \(b\) be any nonconstant binary coloring invariant under the positive shortcut Collatz map. Fix \(0<\alpha<1\). There is an absolute \(c_\alpha>0\) such that, for infinitely many integers \(N\), the following holds **simultaneously**. Take any \(K\ge1,\ D\ge0\) with \(K+D\le c_\alpha\log N\). Prescribe an odd residue for \(q\bmod2^K\) and any residue for \(q\bmod3^D\). Require that \(T^Kq,T^K(3q)\) be distinct affine functions of the unread binary quotient. Then at least \(2^{N-O_\alpha(N^\alpha)}\) positive integers in
\[
                    2^{N-O_\alpha(N^\alpha)}
                 \ \le q\le\
                    2^{N+O_\alpha(N^\alpha)}
\]
have these residues and \(b(q)=1,\ b(3q)=0\). The same bound on the **same** \(N\)'s holds for \(b(q)=0,\ b(3q)=1\). The lower bound is per prescribed class and per order. The available moduli include fixed positive powers of the logarithm of the physical rank. The theorem allows \(b\) to mark membership in one specified ordinary component. Its subsequence may depend on the coloring.

The statement also holds if \(b\) fails invariance at only finitely many edges and both colors have positive lower natural density. In particular, if an odd ternary-unit anchor escapes, one may mark the actual positive sources which **reach that fixed anchor**. The possible defect is the edge out of the anchor. Its predecessors have positive lower density by the cited fixed-target theorem, and the other color contains the standard basin. This version marks a first arrival or eventual hit, even if another source later merges with the anchor's downstream orbit.

[Paper 225](https://rstation.ai/problems/collatz/papers/225/v1) gives the controlled comparison and a stronger inverse-logarithmic lower estimate when the class is fixed. The [fixed mixed-class reduction](DIRECTED_MISMATCH_ON_EVERY_MIXED_CLASS.md) uses that result directly. Here the rule and the time to coupling are uniform over the changing residues and both depths. The proof uses the [linear cost of reaching a slope tie](https://github.com/GettysburgResearch/collatz/blob/51119aaf5548374f63b8a8f8e87c42da9edb4977/research/astra-open-range-20261130/explorer_a/FORCED_SUPERDIFFUSIVE_FUSION.md), including its cited equal-slope offset reduction, and the sibling variation lemma used in paper 225.

## Preparing a swap in linearly many decisions

Use \(x=T(q)=(3q+1)/2\), so \(T(3q)=F(x)=3x-1\). The desired \(x\)-class has binary depth \(K-1\) and ternary depth \(d=D+1\), with a **unit** ternary residue \(r\). We can send any current marked arm of odd slope in its unread binary parameter to this ternary residue by one specified parity word of length at most \(4d-2\).

To construct the word, work backwards from \(r\bmod3^d\). An odd predecessor gap with \(e\) shortcuts takes \(x\) to \((2^e x-1)/3\). At each nonfinal gap choose \(e\le4\) so that this quotient is integral and prime to three. Two candidate exponents of the correct parity through 4 differ by two, and their numerators differ modulo 9 after multiplication by 4, so at most one quotient is a multiple of three. The final gap only needs integrality and uses \(e\le2\). Successive divisions use only the supplied ternary digits. Writing \(w\) for the initial input and \(t\) for the total length, increasing \(x\) by \(3^d\) increases \(w\) by \(2^t\). Each inverse is odd since \(e\ge1\), and its forward word is one odd step followed by \(e-1\) halvings. Thus a complete binary cylinder of \(w\)'s realizes this word, with endpoint in the desired ternary class. Its parity prescription works from any current odd-slope arm.

Next impose the \(K-1\) binary digits on \(x\) and compare the two choices \(x,F(x)\) on those same digits. After that prefix the functions are distinct by eligibility. There are two continuations of common total length \(O(K+1)\) that give opposite signs for the difference between the final effective odd counts under the two choices; the factor 3 in \(F\) contributes one to its initial count. Here are uniform details. After the prescribed bits, the exponent gap is \(O(K+1)\), and the integer offset has logarithmic magnitude \(O(K+1)\); this follows by using representatives below \(2^K\) and the one-step bound \(Tz\le 2z\) on positive inputs. For ordered forms \(z,3^h z+a\), the first mixed parity occurs in at most \(v_2(3^h-1)+1\) decisions on a chosen continuation. Until parities differ, the valuation of their difference falls by one each step; the first unused bit at the mixed date allows the lower arm to be odd. This reduces \(h\) by one. The sum of these costs through initial gap \(h\) is \(O(h+1)\) by \(v_2(3^j-1)=1\) for odd \(j\) and \(2+v_2(j)\) for even \(j\). At the final mixed date the only state that would produce a zero tie is \((h,a)=(1,1)\); the even, even, odd, odd lower-arm word gives the nonzero tie \((0,-1)\) instead. Thus we get a tie with nonzero offset still of logarithmic magnitude \(O(K+1)\). Halve the offset by both-even steps until odd, then choose which arm is odd to obtain either sign. At mixed steps a given sign can be preserved by choosing the fresh bit to increase its magnitude. This pads both choices to a common length.

Concatenation gives a controlled block of length \(L\le C(1+K+D)\), enlarged by an absolute minimum or padded if necessary. It has one specified length-\(L\) word for either choice of gain sign. On that word replace the marked arm by \(F(x)\) at the time \(x\) lies in the required mixed class. At all other words take ordinary steps throughout. Only one gain sign is selected at a given preceding history. Conditional on the history the actual triggering word has probability \(\delta=2^{-L}\) on fair unread bits. No actual fixed integer is assumed to have random future digits; the conversion to physical ranks below counts complete binary cylinders.

## An exponentially bounded relaxation time

Order the current affine arms by slope and write them as \(z,3^h z+a\). Set \(V=\sqrt{|a|/3^h}\). Effective slopes are powers of three in the common unread parameter. At a controlled block choose the gain sign that reduces the gap in the slope of the marked arm relative to the other arm. With \(h>2L+2\) the order cannot reverse even under the swap, and
\[
           \mathbb E(h'-h)\le-\delta,\qquad |h'-h|\le L+1 .
\]
Indeed each unswapped arm has expected ordinary odd count \(L/2\); the one-word swap changes its final effective count by at least one in the required direction. The increment bound holds at all gaps.

Also, uniformly in \(L,K,D\),
\[
                     \mathbb E V'\le\tfrac12 V+C_0
\tag{1}
\]
after choosing the absolute minimum \(L\) sufficiently large. Under an ordinary step the normalized offset is at most \(3^\epsilon |a|/(2\cdot3^h)+1/2\), with \(\epsilon\) the lower arm's odd bit. Consequently a length-\(L\) ordinary block gives coefficient \(\chi^L\) on \(V\), up to a uniform additive constant, where \(\chi=(\sqrt{1/2}+\sqrt{3/2})/2<1\). On the selected word the swap multiplies the normalized offset by at most 3 and adds at most 1, as in paper 225. Every ordinary step has worst coefficient \(\sqrt{3/2}\) on \(V\), up to an additive constant. Summing the worst geometric progression for that one word and paying its probability \(2^{-L}\) gives the additional coefficient \(C(\sqrt{3/2}/2)^L\) and a bounded additive term. This works with the swap anywhere inside the block.

Here it matters that the set from which an ordinary fusion is attempted has **logarithmic offset and gap \(O(L)\)**. Use
\[
       W=e^{\lambda h}+\beta V,\quad
       \lambda=c_0\delta/(L+1)^2,\quad
       \mu=\lambda\delta,\quad
       \beta=c_1\mu
\]
with small positive absolute \(c_0,c_1\). For \(h>2L+2\), the Taylor bound on the bounded increment gives
\(\mathbb E e^{\lambda h'}\le(1-\mu/2)e^{\lambda h}\).
Equation (1), small \(c_1\), and \(e^{\lambda h}\ge1\) then give \(\mathbb E W'\le(1-c_2\mu)W\). For \(h\le2L+2\), the possible increase in \(\mathbb E e^{\lambda h'}\) is at most \(C\lambda(L+1)\), since \(\lambda(L+1)\) is bounded. If \(V>C_1(L+1)/\delta\) the negative term from \(\beta V/2\) absorbs this increase, the additive constant \(\beta C_0\), and \(c_2\mu W\). Choosing \(C_1\) large gives the same multiplicative drift outside the box
\[
                      h\le2L+2,\qquad V\le C_1(L+1)2^L .
\]

Inside the box, \(\log(2+|a|)=O(L)\). The linear tie construction followed by ordinary equal-slope reduction gives an ordinary fusion in \(s\le C_2 L\) steps on a specified word. In the equal-slope reduction an even offset halves, each odd magnitude at least three can be reduced by a factor at most \(5/6\) in two steps, and unit magnitude has a three-step fusion. Pad to a common \(s=O(L)\). Use this ordinary block in the box and stop on fusion. Its success probability is at least \(p=2^{-s}\), and every surviving endpoint has \(W'\le M=e^{O(L)}\), by the worst one-step estimates.

For \(A\ge\max(1,2M/p)\) of size \(e^{O(L)}\), the expected surviving weight \(W'+A\) in the box is at most \(M+(1-p)A\le(1-p/2)(W+A)\). Outside the box the factor on \(W+A\) is at most \(1-c_2\mu/(1+A)\), since \(W\ge1\). Both give a killing probability bound of the form
\[
          \Pr(\text{unfused after }m\text{ blocks})
                    \le C\exp[-m\,e^{-C_3L}]
\tag{2}
\]
from the fixed sibling start. The number of raw bits read is at most \(C_4Lm\). All constants here are independent of the chosen mixed residues, the coloring and the depths.

## Charging to actual positive integers in the stated band

Let \(\Delta_N\) be the fraction of \(2^N\le n<2^{N+1}\) where \(b(2n)\ne b(2n+1)\). The sibling-density lemma used in paper 225 gives \(\sum_N\Delta_N=\infty\) under the hypotheses. In the exactly invariant nonconstant case both colors have positive lower density by the fixed-target predecessor result used there. Hence \(\Delta_N\ge N^{-2}\) for infinitely many \(N\). Fix those \(N\). Start the two arms at \(2n,2n+1\), take their first ordinary steps to get odd slopes, and perform the preceding comparison twice, marking each side in turn. To count one directed order, the run with the initial color-one arm marked must either survive or include a swap from color one to zero, since ordinary steps on the unmarked arm preserve color zero. Complementing the coloring gives the other order with the same \(\Delta_N\).

Take \(m=\lceil C_5 e^{C_3L}\log(N+2)\rceil\) to make the failure in (2) less than \(N^{-3}/4\). For sufficiently small \(c_\alpha>0\), \(K+D\le c_\alpha\log N\) guarantees that the total bit budget \(J=C_4Lm+O(1)\) is at most \(N^\alpha\) at all large \(N\). The \(N\) free low bits of \(n\) in the physical octave are uniform, so (2) applies exactly to every partial decision tree padded to \(J\) bits. There are at most \(2^{O(J)}\) prefixes and checkpoints. At any fixed one the marked swap input is a strictly increasing affine function of the remaining integer, so each fixed swap input is charged by at most \(2^{O(J)}\) original ranks. Every actual physical state during the comparison lies between \(2^{N-O(J)}\) and \(2^{N+O(J)}\), since there are \(O(J)\) ordinary steps and swaps and \(F(x)=3x-1\). In particular any fixed defective edges disappear. Each swap input gives \(q=(2x-1)/3\) physically in the desired mixed class and in the claimed band. Removing the surviving comparisons leaves at least \(2^N N^{-2}/2\) charged original ranks, proving the stated count. The same witnesses are not asserted for different residues; the same high-variation indices \(N\) work for all of them.

This proves supply at growing congruence precision for an actual chosen coloring or fixed anchor. It gives no positive lower proportion in the large band and no relation between a supplied cofactor and the least representative of its component. [Finite steering and lift identities](check_growing_mixed_steering.py).
