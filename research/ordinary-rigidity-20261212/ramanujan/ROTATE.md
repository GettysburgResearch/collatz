# Rotation of a ternary window and the cost of rare histories

**Proposed written lemmas.** Use ternary digits numbered starting at one and \(\omega=e^{2\pi i/3}\). For a ternary law \(\lambda\) write
\[
 J_n(\lambda)=\mathbb E
    |\mathbb E(\omega^{d_n}\mid d_1,\ldots,d_{n-1})|^2.
\]
Entropy and divergence in this note are in nats. A digit with squared character mean j has divergence from uniform between \(j/2\) and \(2j\), by Pinsker and the chi-square bound. We use the [one-digit convolution comparison](../surplus/DENSITY.md#1-prefix-test), which also follows directly by revealing each summand's lower digits.

## 1. A rate for fixed equal-total blocks

Take a fixed number d of geometric gaps in each block, with **fixed total t**. Use any fixed alphabet of \(A>3^d\) distinct such blocks, iid uniform on the alphabet. Let W be the rational translation of one block, the sum of the d terms \(3^{j-1}2^{-D_j}\) using the cumulative gaps \(D_j\). Write \(\lambda\) for the law of
\[
                     \sum_{k\ge0} (3^d2^{-t})^k W_k
                        \quad\text{in }\mathbb Z_3
\]
and \(Y_l\) for the first l blocks. There is \(0<\kappa<1\), depending on the fixed alphabet, such that
\[
                          J_n(\lambda)\ll n^{-\kappa}.               \tag{1}
\]
This elementary rate suffices even if it is very small. The argument below treats the issue that the ordinary prefix comparison only moves by multiples of d.

For every sufficiently large l there is a digit \(m_l\) in
\[
                  (1+c)ld\le m_l\le Cld
\]
with \(J_{m_l}(Y_l)\le 1-c\), for some fixed \(c>0,C>1\). Indeed \(2^{tl}Y_l\) is an integer of size at most \(3^{ld}2^{tl}\). It determines the word by reading binary valuations from the last summand, subtracting each successive term. Thus \(Cld\) trits suffice to read \(l\ln A\) nats. As \(\ln A>d\ln3\), some digit beyond \((1+c)ld\) has conditional entropy bounded below. The corresponding mean squared character is bounded away from one, by compactness of single-digit laws and the fact that squared character one forces a point mass. Decrease c if needed.

Fix an arbitrarily large integer K. Before digit n, place Kd disjoint chunks of complete blocks, with lengths \(l_j\) each comparable to n (constants may depend on K). Arrange that each indicated digit, in global coordinates, lies in \([n-d+1,n]\). To do this choose \(l_1=\lfloor n/(2Cd)\rfloor\), then \(l_{j+1}=\lfloor c l_j/(4C)\rfloor\). Start chunk j after \(d\lfloor(n-m_{l_j})/d\rfloor\) digits. It ends at least \(cd l_j\) digits before n, so the chunks are disjoint for large n, and the entire suffix after the last chunk still includes at least \(c_K n\) digits up to n. By pigeonhole at least K indicate the same digit \(n-v+1\), for some \(1\le v\le d\).

Reveal all other blocks up to the end of the last chunk. For the K selected chunks reveal their contributions only modulo \(3^{n-v}\). The selected conditional laws on the next v digits are independent given their respective lower histories. They have Fourier coefficients at every nontrivial character of \(\mathbb Z/3^v\) with squared moduli of expectation at most \(1-c_d\), meaning the expectation of each squared modulus is at most this bound. Indeed each indicated first digit comes from the chosen active digit up to a unit transformation and carry. Two independent draws of a conditional law differ in that digit with unconditional probability at least \(2c/3\), and at every nontrivial character the cosine of their phase difference is then at most \(\cos(2\pi/3^d)\). Consequently the expected sum of squares of the nonconstant Fourier coefficients of the K-fold convolution is at most \(3^d(1-c_d)^K\).

Also reveal lower digits of the independent remaining infinite suffix up to the window. Its final digit of interest is at index a in its own coordinates, with \(c_K n\le a\le n/2\) after enlarging K. For any fixed \(\epsilon>0\), except on lower histories of the chunks of probability below \(\epsilon\), their combined distribution is at least half uniform pointwise on the window and has every nonconstant Fourier coefficient bounded by \(\epsilon\), on taking K large. This follows by Markov and Fourier inversion. Conditional on such a history, the final digit score of the sum is at most a constant depending on d times \(\epsilon^2\) times the divergence of the suffix window law from uniform. Indeed the entire window divergence is bounded by the chi-square distance, whose nonconstant Fourier sum has this factor \(\epsilon^2\) by multiplication of coefficients. On a fixed finite group the input chi-square is bounded above by a constant times its divergence by Pinsker. On all other histories the final score is at most the suffix score, by revealing the entire chunk contributions. The score of the full law is no larger than the scores averaged with these extra revelations. Thus
\[
          J_n(\lambda)\le \epsilon J_a(\lambda)
                     +O_d(\epsilon^2)\sum_{j=0}^{v-1} J_{a-j}(\lambda).
\]
Choose \(\epsilon\) sufficiently small, then K, so the coefficients sum to less than half. Induction with a sufficiently small \(\kappa>0\) proves (1).

## 2. Uniform divergence on every conditional subwindow

By (1), the law of the first l trits has divergence \(O(l^{1-\kappa})\) from uniform. This also bounds the divergence of the law of **any** l consecutive trits given **any** preceding history of positive probability. Reveal the blocks through the first boundary at or after the start of the window. This costs at most d digits of divergence. Subsequent fresh blocks form an affine image by a unit and a translation, preserving the bound. Forget the extra revelation by convexity.

The same conditional bound up to length L holds for a concatenation of long groups of the microblocks, each group having at least L digits, with the contribution of each group multiplied by an arbitrary fixed ternary unit. It suffices that the units be independent of all microblock choices, since they may be revealed. Indeed split the window at a possible group boundary and use the argument separately on each piece with the divergence chain rule. Completed microblocks may be revealed at the start of each piece. Any needed digits of the fresh microblock series are present before the next boundary. This bound is uniform in the group lengths and the choices of units.

## 3. A thin exceptional set relative to the window divergence

Let p be a law on the L-trit window \(G=\mathbb Z/3^L\). Suppose every remaining subwindow, conditional on any preceding digits of positive probability, has divergence at most \(C L^{1-\kappa}\) as in §2. Write D for the divergence of p itself. Put
\[
                R=L^{1-\kappa/3},\qquad q=3^{L-1},
\]
and write \(p_0\) for the reduction of p modulo q. Then for large L,
\[
           \sum_{x:p_0(x)>3^R/q}p_0(x)
                       \ll \frac{L^{1-\kappa}}{R^2}D .             \tag{2}
\]
Stop at the first prefix length at most \(L-1\) at which the density relative to uniform exceeds \(3^{R/2}\). The total probability of ever stopping is \(O(D/R)\), since the union of stopping cylinders has uniform probability at most \(3^{-R/2}\) times its p-probability. For example integrate \(u\ln u-u+1\) over these cylinders and use convexity. At the stopping prefix the density is at most \(3^{1+R/2}\). To reach \(3^R\), the conditional density on the remaining digits through \(L-1\) must exceed \(3^{R/2-1}\). Apply the same divergence inequality conditionally with the uniform bound from the hypothesis. This proves (2), retaining the factor D also when p is nearly uniform.

## 4. Random rotation and a conditional score bound

Let b be an independent probability on G, and let U be a random unit independent of b and p. Denote the dilation by \(U b\). Assume
\[
                 \sup_{3\nmid a}\mathbb E_U|\widehat b(Ua)|^2
                                            \le 3^{-4R},          \tag{3}
\]
where \(\widehat b(a)=\sum_x b(x)e^{2\pi iax/3^L}\). Then
\[
           \mathbb E_U J_L(p*U b)
                     \ll L^{-1-\kappa/3} D .                       \tag{4}
\]
Either factor may be translated and the p factor multiplied by any fixed unit. All operations are in G. In particular any carry determined by lower histories is harmless, even when the carry depends on U.

To prove this let \(f=p*Ub\) and \(f_0\) be its reduction modulo q. For \(x\bmod q\) put \(M(f;x)=\sum_{j=0}^2 f(x+jq)\omega^j\). Then
\[
 J_L(f)=\sum_{x:f_0(x)>0}\frac{|M(f;x)|^2}{f_0(x)},\qquad
        q\sum_x|M(f;x)|^2=\sum_{a\equiv1\bmod3}|\widehat f(a)|^2 .
\]
The second identity is Parseval on q points. Denominators \(f_0(x)<3^{-R}/q\) cost \(O(3^{-R}D)\), since their total probability is at most \(3^{-R}\) times their uniform mass, itself \(O(D)\) by integrating \(u\ln u-u+1\) and using divergence contraction.

Split p into good and bad lower fibers at the cutoff in (2). For the remaining denominators, the bad part contributes at most twice its entire mass by \(|M|\le f_0\) applied to the bad submeasure and the squared triangle bound. For the good part \(p_g\), replacing the reciprocal denominator by \(q3^R\), applying Parseval and using (3), the mean contribution is at most
\[
               2\cdot 3^{-3R} q \sum_x |M(p_g;x)|^2
                   \le 2\cdot 3^{-2R} J_L(p)
                   \ll 3^{-2R} D .
\]
Together with (2) this gives (4).

It suffices for (3) that \(\|b\|_\infty\le3^{-c L}\), for fixed \(c>0\), and
\[
        \max_{cL/2\le l\le L}\ \max_{3\nmid a}
        \left|\mathbb E_U e^{2\pi i aU/3^l}\right|\le3^{-5R}.      \tag{5}
\]
Indeed expand the square. Pairs agreeing modulo \(3^{L-\lfloor cL/2\rfloor}\) cost at most \(3^{-cL/2}\) and all remaining pairs use (5). A uniform unit is one option. Any application using a shorter sequence of units needs a separate estimate for (5).

## 5. Use at a split

Suppose the independent tail law A has the uniform conditional property of §2, its top digit in the split being a. Suppose a preceding independent summand B and the unit U can be exposed so that, after revealing B's lower history through the digit immediately before the L-window, a realized L-digit value has conditional probability \(\le3^{-cL}\) except with probability \(\epsilon\). Require independence of U in this exposure, before applying the rotation. Reveal the indicator of this event, and treat histories with good conditional mass below one half as failures too. They cost at most \(2\epsilon\) in probability, and on the remaining good event the conditional law b has maximum atom at most \(2\cdot3^{-cL}\). On failed events reveal all of B, using the ordinary one-digit bound. On success apply (4), slightly decreasing c, after also revealing the lower history of A. If (5) holds at that smaller c, the resulting bound for the score of the combined law at the target digit is
\[
        2\epsilon J_a(A)
         + O\!\left(L^{-1-\kappa/3}\right)
                   \sum_{j=0}^{L-1} J_{a-j}(A).
\]
Here the divergence in (4) was averaged by the chain rule. The exposures for B must be independent of A. This estimate itself does not assert that the required small-atom event for B holds with high probability.
