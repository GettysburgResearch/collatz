# A pair of high parity counts at a negative affine slope

**Proposed written theorem.** Use the shortcut \(T\) and the affine update
of [DYNAMICS_SLOPE](DYNAMICS_SLOPE.md). For any \(L,B\in\mathbb Z_2\)
with \(L\bmod8\in\{5,7\}\), including \(L=-3^j\) for arbitrary
integer j, one has
\[
  \boxed{\displaystyle
      \sum_{x\bmod2^n} 2^{(Q_n(x)+Q_n(Lx+B))/2}
                             \ll (192/65)^n .}                     \tag{1}
\]
The constant is uniform. With \(\theta=\log_3 2\), the number
of residues for which both counts are at least \(\theta n\)
is therefore at most
\[
               O(2^{\alpha n}),\qquad
               \alpha=\log_2(192/65)-\theta
                          =0.9316649\ldots .                       \tag{2}
\]
For comparison, the threshold on just one coordinate gives
exponent \(H_2(\theta)=0.9499\ldots\), using binary entropy.
The same power saving applies to the convolution of two copies
of the high-count indicator at **every** sum B by taking \(L=-1\).
More generally, if the counts are required to be at least
\(u n,v n\), replace \(\theta\) in (2) by \((u+v)/2\).

This is a weighted estimate with a different sampling law from
DYNAMICS_SLOPE. The proof below uses only the first three slope
bits and the waiting time between unequal parities.
It does not settle an individual ordinary trajectory.

## 1. Tilting the sum

Start with \(X\in\mathbb Z_2\) and \(Y=LX+B\). At each date i,
write \(Y_i=L_i X_i+B_i\) where \(X_i=T^i X,\ Y_i=T^i Y\).
Before choosing the next parity u of \(X_i\) the relation to
the next parity v of \(Y_i\) is determined. When \(B_i\) is even
they agree. When \(B_i\) is odd they differ, and we call the date
mixed. In either case
\[
 L_{i+1}=3^{v-u} L_i,\qquad
 B_{i+1}=(3^v B_i+v-L_{i+1}u)/2 .
\]
In particular the slope classes 5 and 7 modulo eight alternate
at mixed dates and stay unchanged between them.

The two possible weights \(2^{(u+v)/2}\) are 1 and 2 at agreement,
and both \(\sqrt 2\) at disagreement. Sample successive u's with
probability \(2/3\) of one at agreement and \(1/2\) at disagreement,
using the current information at each step. This defines an infinite
parity path with the corresponding 2-adic input. Since the first n
parities index the input residues bijectively, the sum in (1) is
exactly
\[
         3^n\mathbb E\,r^{M_n},\qquad r=2\sqrt2/3,\qquad
         M_n=\#\{0\le i<n:\ i\text{ mixed}\}.                       \tag{3}
\]

## 2. The two waiting times

At any date when the current slope is \(l\) and the intercept is b,
the next k parities agree in the two arms exactly when
\((l-1)X_i+b\equiv0\bmod2^k\), by the parity permutation.
Set \(a=v_2(l-1)\in\{1,2\}\). For \(k\ge a\), this requires a
particular residue for \(X_i\bmod2^{k-a}\), if it is possible at all.
The corresponding parity prefix has conditional probability at most
\((2/3)^{k-a}\). Thus the number of consecutive agreements until
the next mixed date is stochastically bounded by \(a-1+G\),
where G takes values \(1,2,\ldots\) with success parameter \(1/3\).
This bound holds conditionally on every history, including at
stopping dates determined before the current parity is sampled.
In particular the first mixed date \(S_1\), counting from zero,
has a finite exponential moment uniformly for bases below \(3/2\),
and all subsequent mixed dates \(S_2,S_3,\ldots\) exist almost surely.

Set
\[
     z=65/64,\qquad g=\mathbb E z^G=\frac{z}{3-2z}=\frac{65}{62}.
\]
At a mixed date \(S_j\), consider \(W=S_{j+1}-S_j\).

* If the slope is 7 modulo eight, the next slope is 5, so \(a=2\)
  at the next date. Then \(W\) is bounded in distribution by \(2+G\),
  and its conditional z-moment is at most \(H_7=z^2g\).
* If the slope is 5 modulo eight, the next slope is 7 with \(a=1\).
  Exactly one of the two choices of u gives disagreement again at
  the next date. In fact when \(u=0,v=1\), the new intercept is
  \((3b+1)/2\) for the current odd b, even precisely when
  \(b\equiv1\bmod4\). When \(u=1,v=0\) it is
  \((b-l/3)/2\), even precisely when \(b\equiv3\bmod4\).
  Thus \(W=1\) with probability \(1/2\), and on the other branch
  it is bounded in distribution by \(1+G\). The conditional
  z-moment is at most \(H_5=z(1+g)/2\).

## 3. Summation

The exact rational inequality is
\[
 r^2 H_5 H_7
    =\frac89\left(\frac{65}{64}\right)^3
                   \frac{1+65/62}{2}\,\frac{65}{62}
    =\frac{2267029375}{2267283456}<1 .
\]
By alternation and conditional expectation this gives
\(\sum_{j\ge1}r^{j-1}\mathbb E z^{S_j}\ll1\), without independence
of waiting times. On \(M_n=m\) the next mixed date \(S_{m+1}\)
is at least n, so
\[
       z^n\mathbb E r^{M_n}
             \le\sum_{m\ge0}r^m\mathbb E z^{S_{m+1}}\ll1 .
\]
Equations (3) and \(3/z=192/65\) prove (1), then (2) follows
by dropping the other terms.
