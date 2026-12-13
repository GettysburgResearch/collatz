# A short arithmetic progression of block corrections forces a recurrence

**Proposed elementary theorem with explicit constants.** Let
\(T(2v)=v,\ T(2v+1)=3v+2\). Partition an actual prefix into m
consecutive blocks of length \(L\ge64\) starting at \(1\le x_0\le2^L\).
In this note \(x_i=T^{iL}x_0\) are the **boundary states**.
Suppose each block has the same odd count q. Set \(A=3^q,\ B=2^L\)
and define the corrections
\[
                         C_i=B x_{i+1}-A x_i,\quad 0\le i<m .
\]
The allowed dictionary may be chosen after seeing the trajectory.
Assume the \(C_i\) lie in **one ordinary arithmetic progression**
of at most \(H+1\) integers with \(1\le H\le2^{L/64}\).
There is no bound on its translation or step.

1. If the boundary states are pairwise distinct, then
   \[
                              m\le 6+(H+1)^5 .                     \tag{1}
   \]
   In particular **22 blocks from any two parity words of the same
   length and weight force a repeated boundary state**.
2. Even allowing repetitions, if \(g=(q\log_2 3-L)/L>0\), then
   \[
                              m<6+10/g.                            \tag{2}
   \]
   For instance for \(g\ge1/4\) the corrections of **46 blocks**
   cannot all lie in a progression of this size. The conclusion
   does not depend on how many different terms of the progression
   actually occur.
3. For the two-word test (1) improves to \(m\le21\) for distinct
   boundary states throughout \(L\ge64\).

The method also gives an exact low-order rational linear recurrence
on the boundary states before the final state. Compare
[PR 237, TILES](https://github.com/GettysburgResearch/collatz/blob/9649e4d5/research/delayed-parity-20261212/escape/TILES.md)
for bounded dictionaries with different lengths and counts, with
ineffective constants. In the other direction, the size allowed for
our progression may be exponential in L, and the bound in (2)
is independent of that size. The comparison concerns prefixes at
the stated starting height, not patterns that first occur arbitrarily
late on a trajectory.

[Blocks.lean](Blocks.lean) checks the affine sum equation,
the divisibility argument producing the first zero, propagation
including the common power of two, and the final rational-root
test. The minor bounds and the counting conclusions are written.

## 1. A relation and its propagation

Write \(C_i=C_*+D b_i\), \(b_i\in\{0,\ldots,H\}\), using a nonzero
integer D even if only one correction occurs. For two words take
\(H=1\). Indeed a word specifies its correction by affine
composition. The elementary bounds used below are
\[
    (A/B)^i x_0\le x_i,\qquad x_i+1\le (3/2)^{iL}(x_0+1).
\]
The second follows at every step, including the even ones.

Take \(d=5,\ k=d+1=6\), or \(d=4,\ k=5\) for part 3.
Assume \(m\ge k+d\), since the shorter cases already satisfy all the
bounds. Take the \(k+1\) integer columns
\[
            (1,b_i,b_{i+1},\ldots,b_{i+d-1})^T,\quad 0\le i\le k.
\]
They have a nonzero integer relation \(c=(c_0,\ldots,c_k)\)
with
\[
            \sum_i |c_i|\le W=(d+2)!\,H^d .
\]
Use a square full-rank minor and one extra column, extend
the cofactor relation by zeros and bound determinants by expansion.
There are at most d rows of entries possibly larger than one.

Define \(v_j=\sum_i c_i x_{i+j}\), \(w_j=\sum_i c_i b_{i+j}\)
where the terms exist. Since \(\sum c_i=0\),
\[
                 B v_{j+1}=A v_j+D w_j \quad(0\le j<m-k).
                                                                    \tag{3}
\]
For \(0\le j<d\) we have \(w_j=0\). Hence \(B^d\mid v_0\)
by coprimality. We have
\[
            |v_0|\le W(2^L+1)(3/2)^{kL}< B^d,\qquad W H<B.        \tag{4}
\]
For \(d=5\) use \(W\le2^{13+5L/64}\), \(2^L+1\le2^{L+1}\)
and \(\log_2(3/2)<0.6\). The first exponent is bounded by
\(14+(1+3.6+5/64)L<5L\) for \(L\ge64\).
For \(d=4,H=1\) we can take \(W=21\) in place of 720.
For a full-rank \(5\times5\) minor double the four binary rows
and subtract the top row from each. The new determinant is at most
\(5^{5/2}\) in magnitude by Hadamard, so the original one is at
most \(5^{5/2}/16\). For smaller rank s a minor of a binary matrix
has absolute determinant at most \((s+1)^{(s+1)/2}/2^s\), by
bordering with a top row of ones and a first column of zeros below
its top entry and doing the same operation. The sum of at most
\(s+1\) minors is at most 21 in every case.
Use \(\log_2(3/2)<0.585\) (equivalently \(3^{200}<2^{317}\)).
Here \(\log_2(21(1+2^{-L}))<4.5\) and
\(4.5+(1+5\cdot0.585)L<4L\) for \(L\ge64\).
The second inequality of (4) follows from the same estimates.
Thus \(v_0=0\), and by (3) we have \(v_1=\cdots=v_d=0\).

If there are two different corrections then \(v_2(D)<L\),
where \(v_2\) here denotes **2-adic valuation**. Indeed if two
corrections agree modulo B, the initial states of those blocks
agree modulo B, since A is odd. The same initial residue gives
the same L-bit parity word, hence exactly the same correction.
In the constant case use \(D=1\) and all \(b_i=0\).

Let \(R=2^{v_2(D)}\). The initial states \(x_0,\ldots,x_{m-1}\)
are all congruent modulo R by their equations. Thus
\(R\mid v_j\) for \(0\le j<m-k\). Whenever \(v_j=0\) and
\(j+1<m-k\), (3) gives \(B\mid(D/R)w_j\), so \(B\mid w_j\).
By (4), \(w_j=0\), giving \(v_{j+1}=0\).
At the last step one must take care since the terminal state
need not have that same residue. What we have proved is
\[
                         v_j=0,\qquad 0\le j<m-k.                  \tag{5}
\]
Also \(w_j=0\) for \(0\le j<m-k-1\) by (3).
The statements below use only those dates.

## 2. Reading the initial state of any group of blocks

Put \(P(Z)=\sum_{i=0}^k c_i Z^i\). Then \(P(A/B)\ne0\).
Clear denominators through the true degree and reduce modulo B.
The leading coefficient is nonzero and has magnitude below B
by (4). Also \(|P(A/B)|\ge B^{-k}\). For any \(j<m-k\),
\[
       x_{j+i}=(A/B)^i x_j+E_i,\quad 0\le i\le k,\qquad
                0\le E_i\le (3/2)^{iL}-1 .
\]
The affine correction \(E_i\) is determined by the first i
block letters starting at j. The upper bound follows by iterating
the odd affine branch from zero. Equation (5) now gives
\[
                 x_j=-\frac{\sum_i c_i E_i}{P(A/B)},\qquad
                     x_j\le B^k W(3/2)^{kL}< B^{10}.               \tag{6}
\]
Here the last bound for \(k=6\) follows from
\(6+3.6+5/64+13/64<10\).

In fact the relevant k-letter windows satisfy a common affine
constraint. Write \(P(Z)=(Z-1)U(Z)\) where
\(U=\sum_{i=0}^{k-1} u_i Z^i\ne0\). Then
\[
            \sum_{i=0}^{k-1}u_i b_{j+i}
\]
is independent of j for \(0\le j<m-k\), since its first
differences are precisely the \(w_j\) just proved zero. One of
the k letters is thus determined by the rest. By (6) the
windows in this range must be different for distinct boundary
states. Consequently \(m-k\le(H+1)^{k-1}\), proving (1) and part 3.

For (2) take \(k=6\). If \(0<g<1/L\) then (6) gives an upper bound
\(B^{9.8}\) by using \(\log_2(3/2)<0.585\) in place of \(0.6\).
Thus \(g(m-7)<9.8\), sufficient since \(g<0.2\).
If \(g\ge1/L\), use \(|A-B|\ge B\). As \(P(1)=0\) and the
coefficients are integers, \(B^k P(A/B)\) is divisible by
\(A-B\). This saves one full power of B in (6), giving
\(g(m-7)<9\) and again the claim since \(g<1\).

The proof controls a particular kind of dictionary. It leaves open
the possibility of a changing grade or corrections whose progression
has too many terms.
