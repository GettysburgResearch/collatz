# An entropy obstruction from alternating the two ends of a digit block

**PROPOSED written theorem.** Here one multiplication acts as an
expansion on ordinary real digits and as an isometry on the dyadic
carry. We work with a single invariant law of that transformation.
Invariance under multiplication by two is not assumed. The proof
uses finite conditional entropies, the ergodic theorem and
elementary finite Fourier inversion. It does not use the
inverse-tree pressure or entropy theorems.

## 1. A restriction on corrected heights

Use the shortcut T and corrected height \(\xi\) of
[MINIMA](MINIMA.md) on all positive inputs with nonrepeating
trajectory. A real number \(H>0\), a positive integer N and a
constant \(B>1\) give the set
\[
 \mathcal G_B(H,N)=
 \left\{0\le k<N:\ \exists y\in\mathbb N_{>0}
      \text{ nonrepeating},\quad \xi(y)=3^kH,\quad
                                  3^kH-y\le B\right\}.
\]
The membership test requires exact equality. Dropping the
requirement of synchronization with any particular orbit
strengthens the upper bounds here.

Take real \(H=H_N>0\), even varying with N. Form the empirical
law of the N ternary tails of \(H_N\), using fractional digits
in \(\{0,1,2\}\), with the expansion ending in zeros at ties.
Namely this is the probability on the one-sided digit shift
averaging the point masses at the tails starting just after the
first k digits, \(0\le k<N\). Suppose it converges, along any
subsequence with \(N\to\infty\), to \(\eta\). Then \(\eta\)
is shift invariant. Let \(z(\eta)\) be the mass of its ergodic
components of entropy rate zero. Along the same subsequence
\[
        \boxed{\displaystyle
          \limsup \frac{|\mathcal G_B(H_N,N)|}{N}
                               \le z(\eta)
                               \le 1-\frac{h(\eta)}{\log3} .}    \tag{1}
\]
Entropy uses natural logs. In particular at a fixed H normal in
base three these grades have density zero. This rules out a
positive proportion of **bounded displacement** arrivals at
such a ray, not the exponentially growing displacements in
[WIDTH](WIDTH.md). No normality of an actual corrected height
is asserted.

The second inequality in (1) follows by the entropy decomposition
of a finite-alphabet stationary process into its ergodic components,
each having entropy rate at most \(\log3\). The main result
used for the first one is the following.

## 2. An isometric carry with an expanding digit tape

On the product of the ternary digit shift with \(\mathbb Z_2\)
consider the transformation
\[
       ((d_0,d_1,\ldots),Z)\longmapsto
                ((d_1,d_2,\ldots),3Z+d_0).
\]
Write \([Z]_m=Z\bmod2^m\). If a stationary ergodic probability
for this transformation has base digit entropy rate \(h>0\),
then
\[
                 \lim_{m\to\infty}\frac{H([Z]_m)}{m}=\log2 .     \tag{2}
\]
Here \(H(\cdot)\) with a random variable as its argument is
Shannon entropy. The conclusion is an entropy dimension
statement. For example odd digits can be absent from the tape
while every carry is even.

We prove (2) in §§3–5. First derive the application. In the
orbit of \(H_N\), use the carry \(Z=\lfloor H_N\rfloor\)
initially, so the kth carry is exactly
\(\lfloor3^k H_N\rfloor\). Take a weak limit of the empirical
laws on the compact product along a subsequence attaining the
limsup in (1). It is stationary by continuity and telescoping
and has the given base law. The same argument allows a fixed
H and arbitrary moving windows by absorbing the starting
power of three into \(H_N\).

For a member y in the definition of \(\mathcal G_B\), put
\(D(y)=\xi(y)-y\). We have \(D(y)>1\) by [TRANSFER §1](TRANSFER.md).
For every \(r\ge1\) the correction formula gives
\[
       B\ge D(y)\ge 2^r3^{-Q_r(y)}D(T^r y)>2^r3^{-Q_r(y)} .
\]
Thus the kth carry belongs to the closed set
\[
 \mathcal C_B=
      \bigcup_{0\le b\le\lfloor B\rfloor}
        \bigcap_{r\ge1}\{Z:\ Q_r(Z-b)\ge r\log_3 2-\log_3 B\}.
\]
The odd count here is read from the first r dyadic bits, with
the usual extension of T to \(\mathbb Z_2\). Indeed take
\(b=\lfloor D(y)\rfloor\). At level r the set is covered by at most
\[
        (1+\lfloor B\rfloor)
            \sum_{i\ge r\log_3 2-\log_3 B}\binom ri
                   \le \exp\big((\log2-c)r\big)
\]
cylinders for some fixed \(c>0\) and large r. This uses
\(\log_3 2>1/2\) and the bijection of length r parity words
with the residues modulo \(2^r\). The latter follows by
choosing the next bit of the input after each prefix, since
its effect at that date is an odd multiple of one.

A probability satisfying (2) gives this closed set measure
zero. Otherwise split the entropy by its indicator, at a cost
at most \(\log2\), and use the strict loss on that part.
Consequently every positive-entropy ergodic component of the
joint limit gives it measure zero. Base projections of ergodic
components are ergodic and give the ergodic decomposition of
the base law. The closed-set inequality for weak convergence
now gives (1).

## 3. Every block still has entropy at either end

For a stationary ergodic law as in §2 use the integers
\[
       D_n=\sum_{i=0}^{n-1}3^{n-1-i}d_i,\qquad
                      Z_n=3^n Z_0+D_n .
\]
For **every** pair of positive integers m,n we have
\[
 H(D_n\mid[Z_0]_m)=H(D_n\mid[Z_n]_m)\ \ge nh,\qquad
                         H(D_n)=nh+o(n).                         \tag{3}
\]
Indeed fix m. The quantities
\[
            a_i=H(d_i\mid d_0,\ldots,d_{i-1},[Z_i]_m)
\]
decrease with i by stationarity and conditioning. Given
the digit prefix, \([Z_i]_m\) and \([Z_0]_m\) determine
one another because three is a unit. By the chain rule
the sum of the first n quantities is \(H(D_n\mid[Z_0]_m)\).
It lies between \(H(D_n)-m\log2\) and \(H(D_n)\).
The latter divided by n tends to h, so all the \(a_i\)
are at least h. This proves a uniform bound, since m
was arbitrary. Finally the word and either end residue
determine the word and the other end residue, and the
two end marginals coincide. This proves (3).

For a fixed n, choose \(m=\lceil n\log_2 3\rceil\). Use
the finite joint law of \(([Z_0]_m,D_n,[Z_n]_m)\) as a
transition with the word recorded. Use also its reversed
transition, conditioning on the other endpoint. Start at
a random residue \(A_0\) of the stationary marginal.
Follow r transitions, with r even, alternating forward
and reversed starting with forward. At each transition
make a **new conditional draw** given just the current
residue. Write \(A_j\) for the successive residues and
\(W_j\) for the integer words, \(1\le j\le r\). This is
an auxiliary probability construction. It does not read
successive pieces of a single digit sequence backwards.

All residues have the same marginal and each word has
the law of \(D_n\). By the chain rule and (3),
\[
               H(W_1,\ldots,W_r\mid A_0)\ge rnh,
\]
since the starting residue and previous words determine
the current residue. On the other hand
\[
           S=W_1-W_2+\cdots+W_{r-1}-W_r
                     \equiv 3^n(A_r-A_0)\pmod{2^m}.              \tag{4}
\]
In particular the entropy of the right side given \(A_0\)
is at most \(H([Z]_m)\). The integer S has absolute value at
most \(r3^n\), so determining it from its dyadic residue costs
at most \(\log(2r+1)\). Consequently
\[
         H(S\bmod3^n\mid A_0)\le H([Z]_m)+\log(2r+1).             \tag{5}
\]

## 4. A finite block of low digits in the signed sum

We show that for every \(\epsilon>0\) one can choose r even
and fixed so that
\[
          \liminf_{n\to\infty}\frac{H(S\bmod3^n\mid A_0)}n
                                      \ge\log3-\epsilon.         \tag{6}
\]
We spell out why this holds despite dependence between the
words.

First consider a **single** word, scanning its ordinary ternary
digits from least to most significant. For q successive digits,
the expectation of the largest conditional atom given the lower
digits tends to zero as \(q\to\infty\), uniformly in the length
of the known lower suffix. To check this use a two-sided stationary
realization of the digit process. Given the entire future, the
negative log conditional probability of the actual q preceding
digits is the sum of the q one-digit information functions for
the reversed process, conditioning each digit on all later digits.
The functions are shifts of one integrable nonnegative function
of expectation h. The expectation follows from the entropy
chain rule in reversed order and martingale convergence of the
finite-alphabet conditional laws. By the ergodic theorem the sum
divided by q tends to \(h>0\). Hence the expected conditional
probability of the actual q-word tends to zero, by bounded
convergence. This expectation is the mean sum of squared
conditional atom masses, bounding the mean square of the
largest atom. Conditioning on a shorter suffix can only decrease
the expectation of the largest atom by convexity. This proves
the uniform assertion.

Fix \(\delta>0\) small. Choose q so that for any such block
the conditional distribution of those q digits has largest
atom at most \(1/2\) outside probability \(\delta\). Take a
fixed \(k>q/\delta\) and divide the n trits into blocks of
k starting from the least significant end, with a partial
block at the end if necessary.

For a full block and for each j let \(P_j\) be the conditional
law of the block of \(W_j\) given its own lower digits. At
least half the r laws have largest atom modulo \(3^q\) at
most \(1/2\), except with probability at most \(2\delta\).
This uses only the single-word estimate and Markov's inequality.

Consider first the product of these r conditional laws and
form the alternating sum of its k-digit values modulo \(3^k\).
At any character of order \(>3^q\), the Fourier modulus of
each of the indicated good laws is at most \(1-c_{q,k}\)
with \(c_{q,k}>0\). Indeed equality at one would force
support in a single residue modulo the order, contrary
to the atom bound. Use compactness of the probability
simplex and the finite list of characters. The sign of
the word is immaterial. Thus except on the stated bad
event the convolution has all those moduli at most
\((1-c_{q,k})^{r/2}\). Replacing the higher \(k-q\)
trits by independent fair trits kills exactly these
Fourier coefficients. By finite inversion and continuity
of entropy choose r even so large that the entropy of the
original convolution is at least
\[
                       (k-q)\log3-\delta k                     \tag{7}
\]
on the good event.

## 5. Returning to the actual dependence

For each block let J be the actual joint conditional law of
its r entries given \(A_0\) and **all** lower blocks of all r
words. For full and partial blocks the chain rule for relative
entropy gives
\[
    \sum_{\rm blocks}\mathbb E\,D_{\rm KL}
               (J\Vert P_1\otimes\cdots\otimes P_r)
       = \sum_{j=1}^r H(W_j)-H(W_1,\ldots,W_r\mid A_0)
       = o(n).                                                   \tag{8}
\]
The equality on the right uses (3) and the conditional joint
lower bound, with r fixed. Here the product laws use the
individual lower digits, not an independence assertion
under the full conditioning.

Take the alternating sum on each block. Its carry from the
preceding blocks is known under the joint conditioning, hence
only translates this law. By Pinsker's inequality and (8) the
sum over the full blocks of the expected total variation
distances to the corresponding translated product sums is
\(o(n)\). The resulting total entropy error is \(o(n)\)
as well, by uniform continuity on a **fixed** finite group
or by splitting at any fixed total variation threshold
before letting that threshold go to zero.

The conditional entropy of each sum block given the preceding
sum blocks and \(A_0\) is at least the entropy with the
additional knowledge of all lower individual blocks. By (7)
its contribution after summation therefore gives
\[
     H(S\bmod3^n\mid A_0)\ge
         \lfloor n/k\rfloor (1-2\delta)
                  \big((k-q)\log3-\delta k\big)-o(n).
\]
The partial block can be discarded. Since \(q/k<\delta\),
this proves (6). Combine (5) and (6) and use
\(m\log2=n\log3+O(1)\). The successive values of m differ
by at most two, so (2) follows at all levels.

## 6. Scope

The use of an isometric carry is essential in (3), including
its uniformity in the dyadic depth. This obstruction applies
to literal sequences of the form \(3^kH\). No step here
replaces the varying minimum row heights \(H_t\) by a
geometric progression when the date changes. We have not
proved that bounded-D grades have positive proportion in a
synchronized row, or that the associated empirical ternary
laws have positive entropy. Both issues remain open.
