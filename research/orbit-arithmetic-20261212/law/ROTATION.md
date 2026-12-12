# A prescribed lag for a ninefold ascent on every hypothetical escape

**PROPOSED written theorem with a Lean-checked crossing argument.**
Use an ordinary positive odd trajectory with distinct states
\[
        2^{g_i} y_{i+1}=3 y_i+1,\qquad g_i\ge1.
\]
This is exactly the odd part of an unbounded trajectory. Write
\(\beta=\log_2 3\). For every pair of positive integers p,q with
\(p/q>\beta\) set
\[
       \lambda=p\log2-q\log3,\qquad
       X=\frac1{2^{p/q}-3}=\frac1{3(e^{\lambda/q}-1)} .
\]
Unsubscripted logarithms are natural. There is no requirement that
p and q be coprime.

## 1. Threshold crossing

Take any date a. One of the following holds.

* The block from a through \(a+q-1\) has a value above X.
* There is an \(n\ge a\) and there are integers \(d\ge3\) and
  \(v>0\) odd with
  \[
     y_{n+q}=2^d y_n+v,\qquad 3v+1<2^d.                          \tag{1}
  \]
  Some value in the block from n through \(n+q-1\) lies strictly
  below X, and some value in the block from \(n+1\) through \(n+q\)
  lies strictly above X. Moreover,
  \[
               \max(y_{n+q},y_{n+q+2})\ge9y_n+2 .              \tag{2}
  \]

For comparison, the multiple-clock cycle arguments
[SHEETS](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/returns/SHEETS.md)
and [HIGH](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/returns/HIGH.md)
use a pair like (1) on a closed orbit at a multiple of the reduced
period. The new assertion on an injective path permits prescribing
the exact lag q through a rational approximation and locating the
pair at the last crossing of its threshold.

**Proof.** Put \(b_n=\sum_{i=n}^{n+q-1}g_i\) and
\[
    F_n=\prod_{i=n}^{n+q-1}(3+1/y_i)
          =2^{b_n} y_{n+q}/y_n .
\]
The equality \(F_n=2^p\) would imply \(y_n=y_{n+q}\) by oddness.
If the first alternative fails, \(F_a>2^p\). Since \(y_i\to\infty\),
there is a last \(n\ge a\) with \(F_n>2^p\), and \(F_{n+1}<2^p\).
The two blocks therefore have the stated visits on opposite sides
of X. Put \(x=y_n\), \(z=y_{n+q}\). The two strict comparisons are
\[
      2^{b_n}z>2^p x,\qquad 2^{b_n}(3z+1)<2^p(3x+1) .
\]
It follows that \(b_n<p\). Put \(d=p-b_n\) to get (1).
In particular \(d\ge3\) since v is positive and odd. For \(d\ge4\)
the upper member already gives (2). At \(d=3\) one has \(v=1\) and
the two subsequent odd values are \(6x+1\) and \(9x+2\).

## 2. A growth consequence

Subquadratic growth forces a ninefold ascent in a window of
vanishing relative length. In formulas,
\[
 \boxed{\quad
  y_i=o(i^2)\quad\Longrightarrow\quad
  \exists\ n_j<m_j,\ n_j\to\infty,\quad m_j/n_j\to1,\quad
  y_{m_j}\ge9y_{n_j}+2\quad\text{for every j}.
 \quad}                                                         \tag{3}
\]
Thus an escape bounded above and below by positive multiples of
\(i^\alpha\) with \(\alpha<2\) must have ratio at least 9
between its upper and lower limiting coefficients.

Here are details. Take any upper continued fraction convergents
\(p/q\to\beta\), with \(0<p/q-\beta<1/q^2\). They exist
infinitely often since \(2^p=3^q\) is impossible. For completeness,
in the usual continued fraction algorithm consecutive convergents
are separated by \(1/(q_j q_{j+1})\) by the determinant recurrence,
and the next complete quotient is positive, so the irrational lies
strictly between them. The determinant alternates in sign and the
denominators eventually strictly increase.
By convexity \(2^u-1\le u\) for \(0\le u\le1\), so \(X>q^2/3\).
If \(y_i=o(i^2)\), for every fixed K all states through \(Kq\)
are less than X once q is sufficiently large. In §1 take \(a=0\).
The visit above X implies \(n+q>Kq\). Thus \(n/q\to\infty\).
Choose \(m=n+q\) or \(m=n+q+2\) by (2), proving (3).
