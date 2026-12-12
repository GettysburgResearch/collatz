# Every short comparison of adjacent intervals has the geometric sign

**PROPOSED written theorem, with a finite Lean check.** We consider a primitive cycle of distinct positive odd integers
\(2^{a_t}x_{t+1}=3x_t+1\), \(a_t\ge1\), with odd period p, minimum s and all its members below \(4s\). The rank rotation and the estimate on short rotation returns come from [Order](../orbit/ORDER.md), including the two-logarithm input there. We use its folded labels and extend the strict convexity argument to **unequal** rank lengths.

For a member x let \(Y=cx\in[2s,4s)\) with \(c\in\{1,2\}\), and sort
\(Y_0<\dots<Y_{p-1}\), carrying their tags \(c_r\).
Extend by \(Y_{r+p}=2Y_r,\ c_{r+p}=2c_r\).
For \(u,v\ge1,\ h=u+v\), define
\[
  H_r=Y_r-2Y_{r+u}+Y_{r+h},\qquad
  \lambda=2^{1/p},\qquad H_* = 1-2\lambda^u+\lambda^h .
\]

**Theorem.** There is an absolute C such that, for all sufficiently large s, the following statements hold simultaneously for
\(1\le u,v\) with \(h\le p/(\log s)^C\).

* If \(H_*>0\), then \(H_r\ge1\) for every \(0\le r<p\).
* If \(H_*<0\), then \(H_r\le0\) for every such r. At most \(hN\) of these values can be zero, where \(N=\lceil\log_3(8s)\rceil\).
* The case \(H_*=0\) is impossible. In fact,
  \[
                |1-2\lambda^u+\lambda^h|
                      \ge \frac{1-hN/p}{8s}.                    \tag{1}
  \]

For example fix an integer u in range and set
\(v_*(u)=p\log_2(2-2^{-u/p})\). Given the interval of u gaps ending at any rank, the **first** interval to its right strictly exceeding it in label length uses \(\lfloor v_*(u)\rfloor+1\) gaps, whenever both comparisons fit in the theorem. The threshold is the same at every position, including intervals crossing the fold of the labels. With \(u=v\) we recover the strict positive sign by \(H_*=(\lambda^u-1)^2\).

## 1. Rotation and an interval free of cuts

Write \(A=\sum_{t<p}a_t\), \(e=A-p\), and \(\sigma r=(r+e)\bmod p\). By Order, for \(s\) large we have \(0<e<p\), the rotation is transitive and
\[
              2Y_{r+e}=3Y_r+c_r\qquad(r\ge0).
\]
In particular for \(0\le r<p,\ i\ge0\),
\[
            d_r Y_{\sigma r+i}=3Y_{r+i}+c_{r+i},\qquad
           d_r=\begin{cases}2,&r+e<p,\\4,&r+e\ge p.\end{cases}   \tag{2}
\]
All labels before the fold have tag 1 and are odd, or have tag 2 and are \(2\bmod 4\).

Let \(S_h=\{p-h,\ldots,p-1\}\), the ranks where the packet passes the cut. We use only
\[
       h\le e,\qquad
       r\in S_h,\ 1\le j\le N\quad\Longrightarrow\quad
                                 \sigma^{-j}r\notin S_h.         \tag{3}
\]
Indeed \(e/p=\log_2 3-1+O(1/s)\) by the cycle product. Order uses a lower bound \(\|j\log_2 3\|\ge c_0 j^{-B}\), with fixed positive \(c_0,B\) and distance to the nearest integer. For \(j\le N\) a failure of the second condition would imply
\[
              c_0j^{-B}\le h/p+O(j/s).
\]
Thus any fixed \(C>B+2\) in the theorem suffices.

## 2. A zero must have a recent cut

Put \(G_r=c_r-2c_{r+u}+c_{r+h}\).
By (2),
\[
                         d_r H_{\sigma r}=3H_r+G_r.              \tag{4}
\]
Suppose \(H_{\sigma r}=0\) and \(r\notin S_h\).
Here \(|G_r|\le2\), so \(H_r=G_r=0\).
The three tags must all equal one another, giving
\[
            d_r(Y_{\sigma r+u}-Y_{\sigma r})
                              =3(Y_{r+u}-Y_r).                   \tag{5}
\]
If \(H_q=0\) and none of the N preceding ranks
\(\sigma^{-1}q,\ldots,\sigma^{-N}q\) belongs to \(S_h\), iterate (5).
Its denominators are powers of two, so \(3^N\mid Y_{q+u}-Y_q\).
But \(0<Y_{q+u}-Y_q<8s\le3^N\).
This proves
\[
                 \{q:H_q=0\}\ \subset\
                           \bigcup_{j=1}^N \sigma^j S_h .        \tag{6}
\]
In particular **a zero at the cut itself is impossible** by (3).
The repeated middle rank is essential here. For a comparison of two arbitrary intervals, equal pair sums of tags would allow two different common tag values and would no longer yield (5).

## 3. Passing the cut

We prove \(H_r\le0\Rightarrow H_{\sigma r}\le0\).
Outside the cut a negative input stays negative by (4).
For a zero input a positive output would require \(G_r=2\), because \(|G_r|\le2\) and \(d_r\ge2\). The tags would have to be \((2,1,2)\). Two outer labels congruent to two modulo four cannot sum to twice an odd middle label.

At a cut, (6) shows a nonpositive input is strictly negative.
Here \(d_r=4\) since \(h\le e\).
Also \(G_r\le 2-2+4=4\) as the left label has yet to cross the fold and neither of the two others goes beyond the second copy. Hence \(d_r H_{\sigma r}\le -3+4=1\), forcing a nonpositive integer output. This proves the implication.

Transitivity now gives the alternatives \(H_r>0\) everywhere or \(H_r\le0\) everywhere. The finite statement and (6) are checked in [Independent12Sign.lean](Independent12Sign.lean).

## 4. Reading off the sign

Set \(Z_r=\lambda^{-r}Y_r\), periodic with period p. Then
\[
   \sum_{r<p}\lambda^{-r} H_r
                    = H_* \sum_{r<p} Z_r .                      \tag{7}
\]
There are at most \(hN<p\) zeros by (6), all remaining terms on the left have the same sign and absolute value at least \(1/2\), and \(\sum Z_r<4sp\).
This proves all three claims, including (1).

A further consequence is the following simultaneous Fourier bound, using
\(\widehat Z(k)=p^{-1}\sum_{r<p}Z_r\exp(-2\pi i kr/p)\).
For every integer k and every allowed pair \(u,v\),
\[
    |\widehat Z(k)|\,
     |1-2\lambda^u\exp(2\pi i ku/p)+\lambda^h\exp(2\pi i kh/p)|
                         \le |H_*|\widehat Z(0).                \tag{8}
\]
Indeed this is the triangle inequality on the Fourier transform of \(\lambda^{-r}H_r\), whose zeroth coefficient has absolute value equal to its mean absolute value by the sign theorem.

## Boundary

The exponent in (1) comes from one unit of integer separation. This argument does not find an allowed comparison violating (1), or exclude cycles of the stipulated spread. The rank structure is assumed only for actual cycles satisfying the stated upper bound on their odd members. No statement about an unbounded orbit follows from that hypothesis.
