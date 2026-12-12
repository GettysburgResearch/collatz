# The extreme counts and the inverse-path threshold

**Proposed written theorem.** Use \(k=\lceil\log_2 D\rceil\)
and \(J=C_0 k\) as in [RANGE](RANGE.md), increasing \(C_0\)
by any necessary absolute constant. Put
\[
   M^+=\max_i(q_i(J)-J/2),\qquad M^-=\min_i(q_i(J)-J/2),
   \quad R_D=M^+-M^-,\qquad \lambda=\log_2 3 .
\]
Let \(\theta_*\in(1/2,1/\lambda)\) be the root of
\(H_2(p)=\lambda p\), with entropy in bits.
Write \(\Theta_\infty\) for Leen's optimal inverse odd frequency
at Haar ternary units. Precisely, take the supremum of p such
that almost every unit has an infinite legal path of inverse
edges \(y\mapsto(2^g y-1)/3\), \(g\ge1\), staying in the units,
whose first j gaps have total at most \(j/p\) for all
sufficiently large j. Using a liminf frequency gives the same
supremum. For this parameter see
[Weaver 127 §11, Theorem 11](https://rstation.ai/problems/collatz/papers/127)
and [Weaver 150](https://rstation.ai/problems/collatz/papers/150).
Set
\[
             A(p)=\frac{(1-\lambda/2)p}{1-\lambda p}.
\]
Then
\[
   M^-/k\ \longrightarrow\ -1/2\quad\text{in probability},
   \qquad
   A(\Theta_\infty)-o_{\Pr}(1)\le R_D/k
                  \le A(\theta_*)+o_{\Pr}(1).                    \tag{1}
\]
The inequalities mean that violating either bound by any
fixed positive amount has probability tending to zero.
They also bound the lower and upper limits of the mean,
since \(R_D\le J\).

For orientation, [Wren 154, W=22 certificate](https://rstation.ai/problems/collatz/papers/154)
reports \(\Theta_\infty\ge0.569908\) using Leen's transfer.
Taking that external computation as input, the lower endpoint
in (1) is at least 1.2228, and the upper is about 3.6515.
We have not regenerated that computation. The lower bound
1 from the two extreme parity words in RANGE needs no
certificate. The result is a comparison. If the inverse
threshold equals its entropy ceiling, (1) and RANGE give
a single explicit Brownian law, including the exact leading
capacity. No equality of the two thresholds is assumed in this argument.
The later proposed [inverse ceiling theorem](../trit/INVERSE.md)
supplies that equality. See [the resulting constants](../trit/CONSEQUENCES.md).

## 1. The first contraction to a unit interval

For each arm i put
\[
  L_j=3^{q_i(j)}2^{-j},\qquad d_j=-\log_2 L_j
\]
and stop the first time \(d_j\ge k\). Write \(B_j\) for
the offset at j from the common anchor x as in BLOCKS.
If the stop occurs by J, then at this stop
\[
         k\le d_j<k+1,\qquad
 B_j=L_j i+\frac13\sum_{0\le r<j}e_r L_j/L_r\le 1+j/3,            \tag{2}
\]
where \(e_r\) is the arm's parity at date r. Indeed \(d_r<k\)
at every earlier date, and crossing uses an even step.

At any fixed j the number of counts satisfying (2) is at
most one. For equal counts the distinct offsets differ by
integers. Thus, although D may be exponential, there are
only \(O(k^2)\) distinct stopped arms over all the stopping
dates through J. For each date j, condition on the first
j bits of x. The stopped arms at this date are already
known as affine maps. Their future parity words are
individually fair independent-bit words. A union bound
over the maps at each date, followed by summation in j,
gives a uniform \(O_{\Pr}(\sqrt{k\log k})\) bound on the
absolute change in centered count from each stop through J.

For a stopped arm,
\[
        q_i(j)-j/2=(1-\lambda/2)q_i(j)-d_j/2\ge -(k+1)/2 .
\]
An unstopped arm satisfies the same lower bound at J.
There is an all-even word of length \(k-1\), known from
the first \(k-1\) bits. Its additional centered count
through J is \(O_{\Pr}(\sqrt k)\). These facts prove
the assertion for \(M^-\).

## 2. A simultaneous entropy ceiling

For each arm and any \(1\le j\le J\), the probability
of a specified count q is at most
\(2^{-j(1-H_2(q/j))}\). A union bound over arms, dates
and counts gives, with probability tending to one,
\[
                 j(1-H_2(q/j))\le k+4\log_2 k
\]
at every such observation. Up to and including the
first stop we also have \(j(1-\lambda q/j)\le k+1\).
For \(1/2\le p=q/j\le\theta_*\), use the latter inequality
and the fact that
\((p-1/2)/(1-\lambda p)\) is increasing. For
\(p\ge\theta_*\) use the first inequality and the fact
that \((p-1/2)/(1-H_2(p))\) is decreasing, by convexity
of the denominator and its zero at \(1/2\).
The two bounds coincide at \(\theta_*\).
Thus before or at stopping, or at J if there was no stop,
\[
                   q-j/2\le
         (k+4\log_2 k)\big(A(\theta_*)-1/2\big).
\]
Section 1 controls all later fluctuations through J.
This proves the upper range estimate.

## 3. Recovering a high-count start from a legal inverse word

Take \(1/2<p<\Theta_\infty\) and fix \(0<\epsilon<1\).
Choose integers q,t by
\[
      q=\left\lfloor\frac{(1-\epsilon)k}{1/p-\lambda}\right\rfloor,
      \qquad t=\lceil q/p\rceil,\qquad L=3^q2^{-t}.
\]
Thus \(t\le J\) for sufficiently large \(C_0\) depending
only on the entropy ceiling. We will find, with probability
tending to one, an arm with q odd steps by date t, in fact
exactly q at that date.

For Haar unit y, almost surely all inverse words of i gaps
from y have length greater than \(a i\) for all sufficiently
large i, for any fixed \(\lambda<a<1/\theta_*\).
Indeed a word with i gaps specifies one source class modulo
\(3^i\), of probability at most \((3/2)3^{-i}\).
There are at most
\(\binom{\lfloor ai\rfloor}{i}\le2^{i(aH_2(1/a)+o(1))}\)
possible words of total length at most \(ai\).
The exponent \(aH_2(1/a)\) is strictly below \(\lambda\).
Sum over i and use Borel–Cantelli. This also proves
\(\Theta_\infty\le\theta_*\) by letting a increase.

An inverse word of q gaps has partial lengths \(l_i\)
and terminal offset in forward time
\[
                  \beta=\sum_{i=1}^q 3^{i-1}2^{-l_i}.
\]
The preceding estimate shows that almost surely these
real offsets are uniformly bounded over **all** such words
and q, since \(a>\lambda\). By the definition of the inverse
threshold, with probability tending to one there is therefore
a length-\(\le t\) word with q gaps from y, with
\(\beta\le2^{\epsilon k/3}\). We only need its legality
through inversion of the last edge, without requiring that
the very last result be a unit. The resulting event is
measurable modulo \(3^q\). Indeed the congruence
\(y\equiv\beta\bmod3^q\) is necessary and sufficient for
all these inversions, by successively clearing the unit
denominators. Existence with that congruence and the two
finite bounds has probability tending to one.

Now lift the binary anchor to its representative
\(x_0\in[0,2^t)\). Choose y as the first integer prime to
three at or above \(Lx_0+2^{\epsilon k/2}\).
Its distribution modulo \(3^q\) has density bounded by
an absolute constant against uniform on the units.
Indeed \(Lx_0\) is a uniform grid of step L covering
\([0,3^q)\), and any selected residue comes from intervals
of bounded total length, with at most two pieces.
Consequently the required inverse word exists with
probability tending to one for this y.

Fill the inverse word to length t with even inversions
at its inner end, which do not affect \(\beta\).
It gives an integer
\[
                           x'=L^{-1}(y-\beta).
\]
Each inversion of an odd step is exact with odd output,
and the other inverse steps just double. Since
\(LD\ge2^{\epsilon k-O(1)}\), the choice of y and the
upper bound on \(\beta\) give \(x_0\le x'<x_0+D\).
The constructed arm has count q at time t. Its index can
be chosen using only the low t bits of the original anchor.
From then until J its additional centered count is
\(O_{\Pr}(\sqrt k)\). This gives
\[
        M^+/k\ge (1-\epsilon)(A(p)-1/2)-o_{\Pr}(1).
\]
Let p increase to the inverse threshold and \(\epsilon\)
decrease to zero. If the inverse threshold is at most
\(1/2\), the elementary lower bound 1 on the range
coefficient already suffices. This completes (1).

## 4. What remains

A near-maximizing ordinary arm gives a legal inverse path,
but its terminal integer is selected adaptively from many
possible grades and dates. A statement holding with
probability tending to one for just one Haar inverse root
does not automatically apply to this selection. Conversely,
large entropy of the distribution of inverse residues need
not ensure a typical Haar root admits one of the desired
words. Neither direction justifies replacing the inequalities
in (1) by an equality.
