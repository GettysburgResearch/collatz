# The information retained by an arbitrary ergodic inverse gap law

**Proposed written theorem.** Let \((G_i)_{i\in\mathbb Z}\)
be a stationary ergodic process on the positive integers, of
finite mean. Define the ternary units
\[
       Y_i=\sum_{j\ge1}3^{j-1}2^{-(G_i+\cdots+G_{i+j-1})}.
\]
Write \(\mathcal P_i=\sigma(G_j:j<i)\) for the gap past.
Use natural logarithms, and put
\[
      h=H(G_0\mid\mathcal P_0),\qquad
      c=H(G_0\mid\mathcal P_0,Y_0).
\]
The entropy of one gap is finite by comparison with a geometric
law. With \([x]_n=x\bmod3^n\) in least residues,
\[
 \boxed{\displaystyle
    \lim_{n\to\infty}n^{-1}H([Y_0]_n)
       =\min(h,\log3),\qquad c=(h-\log3)_+.}                    \tag{1}
\]
In particular a law with positive conditional choice entropy c
has full ternary entropy dimension. This assertion alone does
not imply absolute continuity.

For comparison see Leen's
[Tilted 3-adic Syracuse laws](https://doi.org/10.5281/zenodo.23268832)
for geometric gaps, [Weaver 127](https://rstation.ai/problems/collatz/papers/127)
for the use of conditional information and entropy growth on
finite-memory inverse chains, and [Weaver 150](https://rstation.ai/problems/collatz/papers/150)
for stationary source bounds. We allow arbitrary dependence and
unbounded gaps of finite mean. We use the idea of long intervals
of digits after an ambiguity as in [STATIONARY](STATIONARY.md),
now with a reversed entropy comparison. Independence is not
available. The total error from dependence is sublinear in
the number of digits.

## 1. Two information rates

The first n gaps \(W=(G_0,\ldots,G_{n-1})\) determine
\(Z=[Y_0]_n\). By stationarity and the chain rule,
\[
  H(W\mid \mathcal P_0)=nh,\qquad
  H(W\mid \mathcal P_0,Y_0)=nc .
\]
For the second identity use \(3Y_{i+1}=2^{G_i}Y_i-1\):
given the first i gaps, \(Y_i\) and \(Y_0\) determine each other.
Hence \(I(W;Y_0\mid\mathcal P_0)=n(h-c)\).
The information lost by replacing \(Y_0\) with Z is \(o(n)\).
Indeed, term i of the chain rule for \(H(W\mid\mathcal P_0,Z)\)
is
\[
              H(G_i\mid\mathcal P_i,[Y_i]_{n-i})
                  =H(G_0\mid\mathcal P_0,[Y_0]_{n-i}),
\]
by the same affine identity at finite precision. These entropies
converge to c as \(n-i\to\infty\), by the martingale convergence
theorem and finite one-letter entropy (truncate the alphabet
and then bound the entropy of the discarded tail). Therefore
\[
 H(Z\mid\mathcal P_0)=n(h-c)+o(n),\qquad H(Z)=n(h-c)+o(n).       \tag{2}
\]
For the second equality, \(I(W;\mathcal P_0)=H(W)-nh=o(n)\)
by the entropy-rate theorem, or by the same Cesàro argument
on increasing finite pasts.

## 2. Locating the entropy defect

Suppose for a contradiction that \(c>0\) and \(h-c<\log3\).
For integers \(s\le t\), put
\[
          \mathcal F_{s,t}=\mathcal P_s\vee\sigma([Y_s]_{t-s}).
\]
Let \(H_{s,t}\) be the random entropy of the conditional
distribution of digit \(t-s\) of \(Y_s\), given
\(\mathcal F_{s,t}\), numbering from zero. For
\(s\le s'\le t\), \(\mathcal F_{s,t}\subset\mathcal F_{s',t}\).
With the extra gaps through \(s'-1\) given, digit \(t-s\)
of \(Y_s\) is a **known permutation** of digit \(t-s'\)
of \(Y_{s'}\), since the remaining multiplier is a ternary
unit. Thus the refined conditional law of the former digit
has entropy \(H_{s',t}\).
By concavity the numbers \(\mathbb E H_{0,j}\) are
nondecreasing in j. By (2) their limit is \(h-c\).

For fixed t, \(H_{s,t}\) has an \(L^1\) limit \(H^*_t\)
as \(s\to-\infty\). Indeed, for \(s<s'\le t\) the expected
relative entropy between the refined and coarse laws of
the **same** digit just considered is
\(\mathbb E H_{s,t}-\mathbb E H_{s',t}\). This tends to
zero if both lengths tend to infinity. Pinsker and uniform
continuity of entropy on three symbols make the entropies
\(L^1\)-Cauchy. This argument does not identify the digits
themselves across different s.

The sequence \(H^*_t\) is stationary and ergodic as a factor
of the gap process, of mean \(h-c\). Thus for any small
\(\tau>0\) and any fixed \(\varepsilon>0\) sufficiently
smaller than \(\log3-h+c\), we can take a fixed block
length l so large that, for all sufficiently large j,
\[
 \Pr\left\{\sum_{i=0}^{l-1}
          (\log3-H_{0,j+i})<2\varepsilon l\right\}<\tau .        \tag{3}
\]
Use the ergodic theorem for the limit sequence, stationarity
and the \(L^1\) approximation. The entropy of the conditional
law of these l digits given \(\mathcal P_0,[Y_0]_j\) has
defect from \(l\log3\) equal to the conditional expectation of
the sum in (3). Thus, except on a set of probability at most
\(2\tau\), the conditional block defect is at least
\(\varepsilon l\). To see this, if the conditional expectation
is below \(\varepsilon l\), the conditional probability of
the event in (3) exceeds \(1/2\).

## 3. Reversing the affine representation

Put \(A_i=\sum_{s<i,\,s\ge0}G_s,\ A=A_n\), and
\[
 B=\sum_{i=0}^{n-1}3^i 2^{A-A_{i+1}},\qquad
 \mathcal C=(Z,A),\qquad V=(B-2^A Z)/3^n.
\]
Then
\[
           (Y_0-Z)/3^n=2^{-A}(Y_n+V),\qquad V\in\mathbb Z.       \tag{4}
\]
At fixed \(\mathcal C\), V determines W by the distinct
binary exponents of B with odd coefficients. More explicitly
the valuation recovers the first exponent in increasing order,
its coefficient is known, and one subtracts and continues.
Also \(H(A)=O(\log(n+1))\) by the mean bound. Hence
\(H(V\mid\mathcal C)\ge nc-o(n)\) by (2).

Choose a sufficiently large fixed C and \(m=Cn\).
Then
\[
                   H([V]_m\mid\mathcal C)\ge nc-o(n).           \tag{5}
\]
Indeed \(|V|\le 2^{A+1}\) by the geometric sum in B.
Choose \(K>\mathbb E G_0\) and C large enough for injectivity
on \(A\le Kn\). The complementary event is \(\mathcal C\)-
measurable and its conditional entropy cost is at most
\((\log2)\mathbb E[A; A>Kn]=o(n)\) by counting compositions
of A. Here \(A/n\to\mathbb E G_0\) in \(L^1\) by ergodicity
and truncation.

Denote \(Y=[Y_n]_m,\ V'=[V]_m\), with addition modulo
\(3^m\). Then
\[
 \begin{split}
 H(Y+V'\mid\mathcal C)&\le H([Y_0]_{n+m})-H(Z)=m(h-c)+o(n),\\
 H(Y\mid\mathcal P_n)&=m(h-c)+o(n),\\
 I(Y;\mathcal P_n)&=o(n).
 \end{split}                                                     \tag{6}
\]
The first line uses (4), since the unit there is known
given \(\mathcal C\). Both \(\mathcal C\) and \(V'\)
are \(\mathcal P_n\)-measurable. The last line is the
precise, sublinear dependence estimate used below.

## 4. Convolution with sublinear dependence

Split the m positions consecutively into blocks of fixed
length l, and a possible shorter final block. At a block
starting at j let \(\mathcal B_j\) give \(\mathcal C\)
and the lower j digits of **both** summands, separately.
Let \(U_j,W_j\) denote the next blocks of Y and \(V'\)
respectively. The following bounds hold for fixed l:
\[
 \begin{split}
  \sum_j I(U_j;W_j\mid\mathcal B_j)&=o(n),\\
  \sum_j\big[H(U_j\mid\mathcal B_j)
        -H(U_j\mid\mathcal P_n,[Y]_j)\big]&=o(n),\\
  \sum_j H(W_j\mid\mathcal B_j)&\ge nc-o(n).
 \end{split}                                                     \tag{7}
\]
For the first two lines, even their sum is at most
\(2 I(Y;\mathcal P_n)\), by conditioning further on the
entire past at n and using the chain rule on Y. For the last
line condition further on all of Y and use (5), (6) and
\(I(Y;V'\mid\mathcal C)\le I(Y;\mathcal P_n)\).
In particular (7) needs no independence of the future gaps.

For each realized \(\mathcal B_j\) let P and R be the two
conditional block marginals. By the first line of (7),
Pinsker and continuity on a fixed finite alphabet, the
sum of errors in replacing the true conditional entropies
of the block sums by the entropies of \(P*R\) is \(o(n)\).
Indeed for any fixed tolerance all but \(o(n)\) terms
in expectation are within the tolerance in total variation,
and then the tolerance may decrease to zero.
Conditioning on \(\mathcal B_j\) fixes the carry, and gives
at least the information of the lower sum digits. Thus (6)
and the chain rule imply
\[
                  \sum_j\mathbb E[H(P*R)-H(P)]=o(n).             \tag{8}
\]
For the lower baseline use
\(\sum H(U_j\mid\mathcal B_j)\ge H(Y\mid\mathcal P_n)\).
All the displayed summands are nonnegative.
By the second line of (7), the same Pinsker argument permits
testing the entropy of P against that of the conditional law
given \(\mathcal P_n,[Y]_j\), with a total \(o(n)\)
error. This conditional law is the one in §2 shifted in time.

To obtain a contradiction we need ambiguity at the **first**
digit of a block. For each position \(0\le j<m\) let
\[
    b_j=H\big(\text{digit }j\text{ of }V'\mid
                    \mathcal C,[V']_j,[Y]_j\big)
\]
where here \(b_j\) denotes the entropy of the **realized**
conditional vector. By (7) at \(l=1\),
\(\sum_{j<m}\mathbb E b_j\ge nc-o(n)\).
Consequently for some fixed \(\xi,\beta>0\),
\(\sum_j\Pr(b_j>\xi)\ge\beta m\) for all large n.

Take \(\tau<\beta/8\) in (3) and fix the resulting l.
Apply (7)–(8) for each choice of initial partial block
of length \(0,\ldots,l-1\), also allowing a partial last
block. The same proofs apply. After summing, (8) still
has right side \(o(n)\) over **all** full-block starts j,
since l is fixed. But except for a total probability sum
at most \(2\tau m+o(n)\), P has defect at least
\(\varepsilon l/2\), by (3) and the second line of (7).
There are therefore linearly many starts in expectation
where this holds and \(H(R\bmod3)=b_j>\xi\).
At such a start \(H(P*R)-H(P)\) is bounded below by a
strictly positive constant depending only on l and the
two tolerances. Indeed equality would require P invariant
under a difference which is a unit modulo 3, hence uniform
on \(\mathbb Z/3^l\mathbb Z\). Use compactness and strict
concavity. This contradicts (8).

Thus \(c>0\) implies \(h-c=\log3\). Together with (2)
this proves (1).
