# Relative source laws at proportional delay

**Proposed written theorem.** For any fixed power saving in the
word length, the number of letters read beyond the source bit
length can be a sufficiently small **positive fraction** of that
length. The comparison is relative and holds with the exchange
record retained. It also allows simultaneous progressions at the
two ends. Onset is ineffective.

The fixed-ratio question and the particular exchange come from
[Weaver and Wren, paper 91 v1, Corollary 2 and its following paragraph](https://rstation.ai/problems/collatz/papers/91).
Their result has a different quantitative advantage, giving
effective superpolynomial error for a shorter delay. We use
[RUN_COST](RUN_COST.md) and [FREQUENCIES](FREQUENCIES.md)
in place of their complete-clock and valuation estimates.
We also refer to [Weaver, paper 28](https://rstation.ai/problems/collatz/papers/28)
for prior use of relations between carries, the Subspace Theorem,
and joint precision bands in Collatz. The extra step here is to
count short descriptions over **all** paths while paying for
**all** the runs in a linear part of one path.

## 1. The ordinary counting statement

Use the shortcut
\[
  T(x)=(3^e x+e)/2,\quad e=x\bmod 2,\quad
  \sigma(x)=\inf\{j\ge1:T^j x<x\}.
\]
For a word w of length n, let \(Q_j\) count the ones among its first j letters,
\(S_j=Q_j-\alpha j,\ \alpha=\log_3 2,\ h=H_2(\alpha)\).
Define
\[
    E_n^*=\{S_j>0\ (1\le j<n)\},\qquad E_n=E_n^*\cap\{S_n>0\}.
\]
In particular \(E_n^*\) has a free last bit. For a deterministic
block interval \(0\le J\le V\le n/8,\ V-J\ge c_0 n\) with fixed
\(c_0>0\), retain **every letter**, except that at each block
starting at letter \(4t\) (zero based), \(J\le t\le V\), identify
\(1101\) and \(1110\). Write \(\mathcal R\) for that record.

For any \(D>0\) there is \(c>0\), depending only on \(D,c_0\),
with the following property. Take integers
\[
 k\le n\le (1+c)k,\quad
 p\text{ odd},\quad 1\le p\le 2^{ck},\qquad 0\le b\le ck .
\]
In **any** interval of \(2^k\) consecutive positive integers
and for **any** input class \(r\bmod p\) and output class
\(y\bmod 2^b\), the number of x satisfying
\[
   x\equiv r\bmod p,\qquad \sigma(x)\ge n,\qquad
   T^n x\equiv y\bmod 2^b
\]
is
\[
 \boxed{\displaystyle
    \frac{2^k}{p\,2^b}\frac{\#E_n^*}{2^n}
                  \left(1+O(n^{-D})\right).}                     \tag{1}
\]
The record distribution on those x is within \(O(n^{-D})\) in
total variation of its law on uniform \(E_n^*\).
One can instead use \(\sigma(x)>n\) with \(E_n\).
One may even prescribe y as a function of the record. With one
fewer source bit this includes dyadic shells \([2^{k-1},2^k)\)
for a slightly smaller c. The entire four-bit count skeleton,
keeping leftover bits exactly, is a function of the record.

A useful size comparison from [BALLOT](../path/BALLOT.md) is
\[
                \#E_n^* \asymp \#E_n \asymp 2^{hn}n^{-3/2}.
\]
Thus the error in (1) is relative even to the exponentially
small surviving fraction, after the prescribed input and output
conditions. Equation (1) says nothing about survival of one
specified integer for arbitrarily long times.

## 2. Conditional Fourier mass

Use the **unconditioned** product law P of independent
Bernoulli-\(\alpha\) letters. The exact affine equation is
\[
    2^n T^n x=3^{Q_n}x+C_w,\qquad
    C_w=\sum_{i:w_i=1}2^i3^{Q_n-Q_i-1}.
\]
The source residue X modulo \(2^n\) is uniquely
\(-3^{-Q_n}C_w\). For \(x=pu+r\) with the required output,
the residue of u modulo \(2^{n+b}\) is uniquely
\[
          U=p^{-1}\big(3^{-Q_n}(2^n y-C_w)-r\big).              \tag{2}
\]
Reduction modulo \(2^n\) fixes the parity word, so this condition
is also sufficient. Write \(Y=U/2^{n+b}\) on the circle.

Here and below \(0\le b\le n/2\) unless further restricted.
For a given record, the unresolved swaps are independent fair
choices under P, by equality of the two block probabilities.
A switch changes U by
\[
           \pm p^{-1}2^{4t+2}3^{-Q_{4t}-3}
                             \pmod {2^{n+b}},                   \tag{3}
\]
independently of every other switch. In fact \(1101\) has local
constant \(9+6+8=23\), and \(1110\) has \(9+6+4=19\).
The total and all block boundary counts are retained.

Write \(e(s)=\exp(2\pi i s)\). For every A there is a small
\(\delta>0\) such that, uniformly for odd \(1\le p\le 2^{\delta n}\),
\[
       \sum_{l=1}^{\lfloor2^{\delta n}\rfloor}
                   {\mathbb E}_P\left|
                 {\mathbb E}_P[e(lY)\mid\mathcal R]\right|
                                                \ll_A n^{-A}.   \tag{4}
\]
Indeed, write \(l=2^v u\) for odd u, \(m=n+b-v\). Take
\(\delta<1/10\), so \(d_t=m-2-4t\ge n/10\) on the chosen blocks
for large n. A good exchange in the sense of FREQUENCIES §5 at
numerator \(u p^{-1}\) contributes a factor of absolute value
at most \(\cos(\pi/4096)<1\), by (3) and averaging its two
phases. The other factors cost at most one. Now apply §§4–5
there with power \(A+2\), summing over u separately at each v,
and then sum over the at most \(n+1\) values of v.

The very same conclusion applies if \(3^{-Q_{4t}-3}\) in (3)
is replaced by \(3^{-a-Q_{4t}-3}\) for a fixed \(0\le a\le n\).
It permits a deterministic prefix of arbitrary length L with
a ones, taking the normalized source of the padded word at
modulus \(2^{L+n+b}\). The extra \(2^L\) in (3) cancels against
the normalization. One can also prescribe a suffix of length b
instead of y, by taking its source residue as y. Constants of
translation may be record dependent. In each case the independent
product law concerns just the n free letters.

## 3. Relative interval comparison

Let \(\Delta(\mathcal R)\) be the sum inside the outer expectation
in (4). Set \(H=\lfloor2^{\delta n}\rfloor,\ w=H^{-1/3}\).
For all circle intervals I, simultaneously,
\[
 \left|\Pr_P(Y\in I\mid\mathcal R)-|I|\right|
       \le 2(|I|+2w)\Delta(\mathcal R)+O(w).                    \tag{5}
\]
Indeed use the probability kernel
\[
             K(s)=H^{-1}\left|\sum_{j=0}^{H-1}e(js)\right|^2 .
\]
Its mass outside distance w is \(O(1/(Hw))\) by the geometric
sum and integration of \(O(1/(H s^2))\). Convolve the indicators
of the w-enlargement and w-interior of I with K, adding the
outside mass to the former and subtracting it from the latter.
These bound the indicator of I pointwise, with any choice of
endpoints. Their nonconstant Fourier coefficients have magnitude
at most \(|I|+2w\) and vanish at frequencies of magnitude at
least H. This proves (5), also for the empty interior or a
full enlargement.

For example, it follows that
\[
 {\mathbb E}_P\sup_{|I|\ge 2^{-\delta n/6}}
         \left|\frac{\Pr_P(Y\in I\mid\mathcal R)}{|I|}-1\right|
                                                   \ll_A n^{-A}. \tag{6}
\]
For all I, even shorter ones, the expected absolute error is
\(O_A(|I|n^{-A}+2^{-\delta n/3})\). The same estimates apply
with a record-measurable event intersected on both sides of
the comparison. In particular they are additive in the
probability of that event, with **no** loss proportional to
the number of possible records. They extend to a real interval
of length greater than one by counting whole periods exactly.

## 4. Conditioning and actual first passage

A nonnegative record-measurable weight of positive mean with
ratio of maximum to mean \(O(n^B)\) costs at most this factor
in (6). It leaves the inner conditional law unchanged on records
of positive weight. Choose \(A>D+B+1\) at the outset.
Let \(z_*=\alpha/(1-\alpha)>1\). Both exchange words have their
partial sums \(S_j\) above the entrance at each internal date and
at their end. They preserve the running minimum taken over all
dates including zero, the survival events used here and the
endpoint. Consequently each of the following weights is admissible.

* \(1_{E_n^*} z_*^{-S_n}\) and \(1_{E_n} z_*^{-S_n}\), inducing
  the two uniform laws in §1. Their suprema are at most \(z_*\),
  and their means are \(\asymp n^{-3/2}\) by the fair likelihood
  ratio and BALLOT (4).
* The bridge indicator \(1_{E_n,\ Q_n=\lceil\alpha n\rceil}\).
  Its P-probability is \(\gg n^{-3/2}\) by the binomial atom and
  rotation from the minimum.

For a fixed r in (2), the available u form a consecutive interval
of length \(2^k/p+O(1)\). At modulus \(2^{n+b}\) this gives a
circle interval of length \((2^k/p+O(1))2^{-n-b}\) by using
half-open endpoints on the residue grid. Take \(3c<\delta/6\).
The length is in the range of (6) for large k. Each selected word
gives precisely one u. Thus (6) proves (1) for the multiplier
test, and testing every record event gives total variation after
normalizing by (1).

Finally, the multiplier condition is sufficient for actual survival
by the nonnegative affine offset. If \(T^i x\ge x\) up to j then
\[
       0\le \log(T^j x/x)
        \le S_j\log3+j/(3x)
\]
by multiplying the exact corrections \(1+1/(3T^i x)\) at odd
steps. For \(S_j<0,\ j\le n\), the positive linear form
\(j\log2-Q_j\log3\) is bounded below by \(2^{-n/10}\) for all large n. We recall
a qualitative proof covering both signs. In fact for any fixed
\(\eta>0\), uniformly for \(0\le u,v\le n\) not both zero,
\[
                 |u\log2-v\log3|>2^{-\eta n}                    \tag{7}
\]
eventually. Otherwise use \(X=2^u,\ Y=3^v\) and the Subspace
Theorem with the forms in FREQUENCIES §1. The product is
\(|X-Y|/Y\ll2^{-\eta n}\) at height at most \(3^n\). This
forces finitely many lines, impossible with \(X/Y\to1\) off
the diagonal. This use of the same theorem suffices here.
A stronger polynomial lower bound follows from classical
linear forms in logarithms.

Thus only \(O(n2^{n/10})\) small x could give any discrepancy
in either test. The main term in (1) exceeds \(2^{n/2}\) for
large n and the indicated small c, so these exceptions are
harmless both in count and in total variation. This proves §1.

## Scope of the gain

A bound of size \(n^{-A}\) separately for every frequency would
not suffice for this conclusion. The sum in (4) is essential.
A linear lower bound on the count of good vertices for **every**
frequency is not required here. No explicit value of the
admissible delay fraction c is claimed.
