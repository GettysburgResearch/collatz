# A square sum over the primitive parity profiles

**PROPOSED written theorem.** Let \(G_c\) be the constants of
[Wren and Weaver, Paper 95 v2](https://rstation.ai/problems/collatz/papers/95)
with the normalization in [Balance (3)](BALANCE.md). Then for
\(n\ge2\)
\[
 \boxed{\displaystyle
   \sum_{1\le c\le2^n,\ (c,6)=1}|G_c|^2
                          \ll \sqrt{n\log(2n)} .}                   \tag{1}
\]
This estimates the constants themselves. No uniform error for
the convergence of a finite parity Fourier coefficient to its
profile is presumed.

The proof uses the expansion of [Balance](BALANCE.md), including
its source estimates, and the translation estimate for the real
density in
[PR229, Octave (6)](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/arithmetic/OCTAVE.md).
The count difference clock studied in
[PR231, Clock](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/CLOCK.md)
motivates the pair comparison here. We give its required
quantitative form directly, using the real intercept of the
arm with smaller count. A block of length proportional to
the count difference is available.

## 1. A sum of signed correlations

Continue to write \(T(x)=(3^e x+e)/2\), \(e=x\bmod2\),
\(Q_s(x)\) for the number of odd inputs through s steps,
and f for the stationary real density, extended by zero on
the nonpositive line. Put
\[
 \sigma_j(x)=2(T^jx\bmod 2)-1,\qquad
 H_s(u)=\sum_{x\ {\rm odd}} \sigma_{s-1}(x) f(x-2^s u)
                      \qquad (s\ge2).
\]
The x sum runs over signed integers. The functions \(H_s\)
are 1-periodic and uniformly bounded by the inverse-square
envelope for f. For the odd frequencies of B,
\[
   B_{\rm odd}(u)=\tfrac12(B(u)-B(u+1/2))
            =V(u)+\tfrac12\sum_{s\ge2}H_s(u),                     \tag{2}
\]
where V is bounded, and the series is read on intervals.
Indeed use Balance (6)–(8), putting the nonpositive grades
and date 1 into V. At a positive date \(s\ge2\) the half-period
shift replaces \(Q_s(x)\) by \(Q_s(x+2^{s-1})\), changing
just the last parity. This gives (2).

We claim for \(N\ge2\) that
\[
                 \left\|\sum_{s=2}^N H_s\right\|_2^2
                       \ll N^{3/2}\sqrt{\log(2N)} .                \tag{3}
\]
For \(k\ge1\), substitution \(t=x-2^s u\) gives
\[
 \begin{split}
  \langle H_s,H_{s+k}\rangle
      &=\tfrac12\sum_{b\ {\rm odd}} w_k(b)\,
          \mathbb E[\sigma_{s-1}(X)\sigma_{s+k-1}(2^k X+b)],\\
   w_k(b)&=\int_\mathbb R f(t) f(2^k t+b)\,dt.                     \tag{4}
 \end{split}
\]
Here X has binary Haar law conditioned on being odd.
For each t the interval \([t,t+2^s)\) gives one representative
of each odd residue modulo \(2^s\). In the second sum use
the odd label \(2^k x+b\). This proves (4), with absolute
integrability by bounded periodization of f. Also
\[
        \sum_{b\equiv a\bmod2^k} w_k(b)\ll2^{-k}                  \tag{5}
\]
for every a. Change variables to \(z=2^k t+b\) and use the
same periodization bound. The total weight is bounded.

## 2. Large separations relative to the first date

If \(s<3k\), we have
\[
                      |\langle H_s,H_{s+k}\rangle|
                                  \ll_A (1+k)^{-A}.               \tag{6}
\]
For any even j with \(0\le j\le2^{0.95k}\),
\[
   \sum_{b\ {\rm odd}}|w_k(b+j)-w_k(b)|
           \ll \|f(\cdot-j2^{-k})-f\|_1\ll_A (1+k)^{-A}
\]
by Octave (6), using the periodization again.
In (4) we can therefore average the second sign after adding
such j to its input, with the same error. For every fixed
choice of X modulo \(2^s\) and b, these inputs are the odds
in a translated interval of log length \(0.95 k+O(1)\),
in base two. The number of steps before reading the sign is
at most \(4k\) and at least k. Remove the first odd step's
trit restriction and use [Windows §1](WINDOWS.md), now with
mean log loss at most \(4\mu k<0.84 k\) before reading the sign.
Except with exponentially small probability the width remains
above \(2^{0.05 k}\). Thus the sign average is \(O_A(k^{-A})\)
by the same argument as Balance (8). This proves (6).

## 3. A fresh block for an affine pair

Now suppose \(3k\le s\le N\), \(k\ge\sqrt N\), with N
sufficiently large. We can discard the b for which \(h=Q_k(b)\)
is less than \(k/3\) at cost \(O(e^{-c k})\) by (5) and
the parity bijection. At any remaining b,
\[
         T^k(2^k X+b)=3^h X+c,\qquad c=T^k(b).
\]
We prove that uniformly in \(k/3\le h\le k\), integer c and
every interval J of indices \(3k-1\le i\le N\),
\[
 \left|\sum_{i\in J}
       \mathbb E[\sigma_i(X)\sigma_i(3^h X+c)]\right|
         \ll N\sqrt{\frac{\log(2N)}k}
                    +N e^{-c_0 k^2/N}                            \tag{7}
\]
with an absolute \(c_0>0\).

Write \(Y=3^h X+c\), \(q_i=Q_i(X)\), \(r_i=Q_i(Y)\)
and \(G_i=h+r_i-q_i\). For \(i\ge1\), conditional on the
first i digits of X, each new parity is marginally fair, since
each current state is an odd affine function of fresh binary
digits. Thus \(G_i\) from index 1 is a martingale with increments
bounded by one and \(|G_1-h|\le1\). For \(i\le N\) we obtain
\[
             \Pr(G_i\notin[k/6,7k/6])\ll e^{-c_0 k^2/N}.           \tag{8}
\]

For either arm W write
\[
 T^i(W)=3^{Q_i(W)}2^{-i} W+D_i(W),\qquad
 D_{i+1}(W)=\frac{3^e D_i(W)+e}{2},\quad D_0(W)=0,
\]
where e is the parity at date i. The identities for W use
binary numbers. The intercepts D are nonnegative dyadic
rationals and can also be bounded in the real place.
Uniformly in i, \(\mathbb E\sqrt{D_i(W)}\ll1\). Under
unconditioned Haar each next bit e is fresh and fair, so
use subadditivity of square roots and
\((1+\sqrt3)/(2\sqrt2)<1\). Conditioning X to be odd costs
at most a factor two. Hence at the start i of any block we
may require both intercepts at most \(N^{12}\), with failure
probability \(O(N^{-6})\).

For fixed \(q_i=q\) the possible \(D_i(X)\) are distinct
multiples of \(2^{-i}\) as the parity word varies.
Indeed at the first bit where two words differ the integer
offsets differ at that binary place. Contributions from
earlier bits agree since the total is the same. Each word
has probability at most \(2^{1-i}\), and therefore
\[
 \Pr(q_i=q,\ D_i(X)\in I)\le 2(|I|+2^{-i})                       \tag{9}
\]
for every real interval I.

Let \(l=\lfloor k/10\rfloor\) and fix i in J. Impose the
gap bounds in (8) and the intercept bounds, calling their
intersection E. With \(G=G_i\), at E
\[
      T^i(Y)=3^G T^i(X)+a,\qquad
      \frac a{3^G}=3^{r_i-G}2^{-i}c
                          +3^{-G}D_i(Y)-D_i(X).                  \tag{10}
\]
The offset a is an integer. Indeed before division by
\(3^G\) it is a dyadic rational integral at two, as also
seen by substituting any compatible integer representative
for X. It depends only on the first i digits.

We claim for fixed \(q_i,r_i\) and any prescribed residue
of a modulo \(2^l\) that the intersection of these events
with E has probability \(O(N^{24}2^{-l})\). On these events
(10) puts \(D_i(X)\) within \(N^{12}3^{-G}\) of a translated
lattice of spacing \(2^l3^{-G}\). In its allowed range this
requires \(O(1+N^{12}3^G2^{-l})\) intervals of that radius,
uniformly in the translation, however large c may be.
Now \(2^l\le 3^G\le2^i\) by the restrictions on i and G.
Apply (9) to prove the claim.

Sum this estimate over \(O(N^2)\) pairs of counts, noting
that the required residue of a can depend on those counts.
Given the first i digits of X, \(T^i(X)\bmod2^l\) is uniform.
Thus on E the subprobability of any prescribed ordered pair
of residues for the two current states is
\[
                              O(N^{26}4^{-l}).                   \tag{11}
\]
Indeed the prescribed residues together with G specify the
residue of a in (10), and after testing it there remains
the independent probability \(2^{-l}\). The parity bijection
gives (11) for every pair of words of length l beginning
at i.

For two independent uniform words the products of corresponding
signs are iid fair signs. For any fixed initial segment of
length at most l their sum exceeds \(C\sqrt{l\log(2N)}\)
in absolute value with probability at most \(N^{-32}\)
if C is large enough. By (11) the probability on E for
our pair is \(O(N^{-6})\). Thus the expected absolute sum
on this segment is bounded by
\[
                 O\big(\sqrt{l\log(2N)}
                       +l(e^{-c_0 k^2/N}+N^{-6})\big).
\]
Partition J into segments of length l and one possible
shorter piece, applying this argument at each starting
index. There are \(O(N/k)\) segments. This proves (7).
There is no claim that the block law given a particular
prefix is close to a product.

## 4. From correlations to the profile constants

In the squared norm (3) the diagonal and all
\(k<\sqrt N\) cost \(O(N^{3/2})\) by boundedness. Apply
(6) on \(s<3k\) and (7) to the sum over the remaining s at
each k, since (4) has weights independent of s. The discarded
b have exponentially small mass. The two sums in (7) cost
\[
   \sum_{k\le N} N\sqrt{\frac{\log(2N)}k}
      +\sum_{k\le N} N e^{-c_0 k^2/N}
                           \ll N^{3/2}\sqrt{\log(2N)}.
\]
This proves (3).

Convolve (2) with the probability box on an interval of
length \(2^{-n}\). For \(N=4(n+1)\), the convolved tail
\(s>N\) is \(O_A(n^{-A})\) uniformly. Indeed the convolution
of each \(H_s\) averages the last sign over odd inputs from
intervals of length \(2^{s-n}\), with translates averaged
against f as in Balance (8). Since \(s-n\ge3s/4\),
the same synthetic sign argument as in (6) applies.
The first N terms after convolution have squared norm
\(O(n^{3/2}\sqrt{\log(2n)})\) by (3) and contraction on
\(L^2\). The Fourier multiplier has absolute value bounded
below for \(|l|\le2^{n-1}\). Thus Parseval and Balance (3)
give
\[
             \sum_{1\le l\le2^{n-1},\ l\ {\rm odd}} |G_l|^2
                            \ll n^{3/2}\sqrt{\log(2n)}.
\]
Here the definition extends to all odd l by \(G_{3c}=G_c\).
For \(1\le c\le2^{n/2}\) prime to six at least a constant
times n distinct powers \(3^b c\) occur in this sum for large
n, with disjoint lists. Dividing out their multiplicity and
rescaling n proves (1).

**Scope.** This is a written upper bound in mean square.
It allows a one-sided singularity of the size in Balance
(4) and gives no required upper bound for its value at zero.
