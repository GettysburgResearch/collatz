# Averaging the least-residue test over all odd denominators

**PROPOSED written results.** Use the finite sum \(W_N(q)\)
and the centered reciprocal \(Z_N(q)\) of
[BINARY_GRID](BINARY_GRID.md). Their definitions and the finite
word decoding work at every **odd** positive q, including
multiples of three. The denominator comparison in §2 is
unconditional. The uniform lower estimates in §3 use the strict
input (S) from [DENOMINATORS](DENOMINATORS.md).

Write \(q=3^d r\), \((r,6)=1\), and take \(Z_0=0\). We prove
\[
       \boxed{\quad Z_N(3^d r)= Z_{(N-d)_+}(r)+O(1)\quad}         \tag{1}
\]
with an absolute error, uniform in **all** three parameters.
For any odd q put \(X_q=\{m/q:m>0,\ m\text{ odd}\}\), and
use the odd map \(S(m/q)=(3m+q)/(2^g q)\),
\(g=v_2(3m+q)\). In particular an odd reduction of a fraction
does not change its next odd rational.

If there is **any escaping trajectory** on some \(X_{q_0}\),
there is a fixed \(c>0\) such that, for all sufficiently large N,
\[
 \boxed{\displaystyle
 \sum_{\substack{1\le q\le N\\q\ {\rm odd}}}
          \left(W_N(q)-\tfrac12 N\log3\right)
                            \ \ge\ c N(\log N)^2.}                \tag{2}
\]
Thus even proving zero lower limit for the left side divided by
\(N(\log N)^2\) would exclude all such escapes. We do not prove
this upper estimate. The additional logarithm compared with
copying an integer contribution at each denominator comes from
the powers of three.

## 1. Two expressions for the same sum of losses

Let \(c(x)=3x/(3x+1)\) and \(c_j(x)=\prod_{i<j}c(S^i x)\).
For all positive odd q put
\[
 L_j(q)=\frac1q\sum_{x\in X_q}\frac{c_j(x)-c_{j+1}(x)}x,
              \qquad H_N(q)=\sum_{0\le j<N}L_j(q).
\]
For \(3\nmid q\), \(L_j(q)=D_j(q)/q\) by the finite
transport of DENOMINATORS §2. At every odd q and \(N\ge1\),
\[
 \begin{split}
   Z_N(q)&=N\nu+\tfrac12\log q-H_N(q)+O(1),\\
   W_N(q)&=N\log2-H_N(q)+O(1)\qquad(q\le2^N),                    \tag{3}
 \end{split}
\]
with uniform errors. Here \(\nu=\log2-\tfrac12\log3\).
For the first formula, the independent comparison in BINARY_GRID
§2 applies without any restriction at three. The actual loss
telescopes to \(H_N(q)\). Finiteness also follows from the
calculation below, or directly from §2.

For clarity prove the second formula without trit coordinates.
The variables \(t,P,V,r_w(q)\) are those of BINARY_GRID §1 at
the given word w. We have \(V/P\le 2^{-N-1}\) since
\(l_{i-1}\le t-(N-i+1)\). Thus \(qV/P\le1/2\) in the stated
range. With \(r'=r_w(q)\),
\[
 \sum_{\substack{0<m\le X\\m\equiv r'\bmod P}}
                  \frac1{m+qV}
   =\frac1{r'+qV}+\frac1P\log(X/P)+O(1/P)
                                                \quad(X\ge P).
\]
Compare the terms after the first with the harmonic progression
of reciprocal positive integers divided by P. The sum of the
comparison errors is \(O(1/P)\), since
\(0<(r'+qV)/P\le3/2\). For \(1\le X<P\) the difference of
the left side from \((\log X)/P\) is bounded in absolute value
by \(1/(r'+qV)+(\log P)/P\). These bounds allow summation
over words and passage to the limit after centering. Indeed
\(W_N^*(q)\) is finite by (4) of BINARY_GRID, whose proof
only needs q odd, and
\[
       \sum_w 1/P=1/2,\qquad
       \sum_w(\log P)/P=(2N+1)(\log2)/2
\]
by independent geometric gaps. Sum the left sides using exact
binary decoding and compare with the odd harmonic sum through X.
The difference is \(-H_N(q)\) in the limit. Apply the uniform
truncation estimate there to obtain (3).

## 2. Stripping the powers of three

Use \(B_i\) for the marked real series stopped at its i-th one,
with \(B_0=0\), and \(G_i(v)=\Pr(B_i<v)\). In physical order
the mark has the same law because the independent gaps can be
reversed. For \(0\le i\le d\), after i steps at denominator
\(q=3^d r\) the unnormalized input reciprocal mass with survival
factors reaches the smaller lattice \(X_{q/3^i}\). Its exact mass
at \(y\in X_{q/3^i}\) is
\[
               \sum_{x\in X_q:S^i x=y}\frac{c_i(x)}x
                                  =3^i G_i(y)/y .                \tag{4}
\]
For each word of total length t, \(x=(y-\beta)2^t/3^i\).
The numerator \(qx\) is integral, since \(q/3^i\) clears y
and \(2^t\) clears the mark. It is odd by the final one in
reverse order, equivalently by the first odd departure in
physical order. The strict real test is \(\beta<y\). The
gaps are exact by the parity decoding. The contribution is
\(3^i2^{-t}/y\), which gives (4) after summation.
Every actual input reaches this smaller lattice because the
factor three cancels at each odd numerator step through i.

For \(0\le i<d\) let \(Q=q/3^i\). Thus
\[
                 L_i(q)=\frac1Q\sum_{y\in X_Q}
                              \frac{G_i(y)}{y(3y+1)}.
\]
At \(i=0\) this is \(\tfrac12\log q+O(1)\), by splitting
the odd harmonic sum at q. At \(i\ge1\),
\[
        L_i(q)=\tfrac12\,\mathbb E\log(1+1/(3B_i))
                           + O((1+\log Q)/Q).                     \tag{5}
\]
Indeed the real integral of the kernel with a cutoff
\(y>b>0\) is \(\log(1+1/(3b))\). On the grid with spacing
\(2/Q\), the error after normalization is \(O(1/(Q b))\)
for \(b\ge1/Q\), by monotonicity above b. If \(b<1/Q\),
compare instead to the cutoff \(1/Q\), paying
\(O(1+|\log(Q b)|)\). Now \(B_i\ge2^{-g_1}\), giving
\(\Pr(B_i\le u)\le2u\). Summing on dyadic intervals proves
(5).

The errors in (5) have a bounded total because the Q decrease
geometrically. Also
\[
  \tfrac12\,\mathbb E\log(1+1/(3B_i))
        = \nu+\tfrac12\big(\mathbb E\log B_{i+1}
                                      -\mathbb E\log B_i\big)
\]
by the independent first-gap recursion, and the log expectations
are bounded uniformly for \(i\ge1\) by BINARY_GRID §2. Hence
\[
          H_k(q)= k\nu+\tfrac12\log q+O(1)
                               \qquad(1\le k\le d).               \tag{6}
\]
This gives (1) when \(N\le d\).

If \(N=d+j,\ d,j\ge1\), then (4) and telescoping the remaining
losses give
\[
 \begin{split}
  H_N(q)&= H_d(q)+H_j(r)-C_{d,j}(r),\\
 C_{d,j}(r)&=\frac1r\sum_{x\in X_r}
                   \frac{(1-G_d(x))(1-c_j(x))}{x}
                =\tfrac12\log r+O(1).                            \tag{7}
 \end{split}
\]
On \(0<x\le1\) the two omitted factors \(G_d(x)\) and \(c_j(x)\)
are \(O(x)\), so the odd harmonic sum gives the main term.
For \(x>1\) use \(1-G_d(x)\ll x^{-1/2}\) by the bounded
square-root moment of the fair series. All errors are uniform.
Substituting (6), (7) in (3) proves (1). For \(d=0\) the
comparison is an equality.

## 3. A uniform lower bound on the coprime lattices

From here assume (S). For \(r\) prime to six, we claim
\[
                        Z_j(r)\ge -C                             \tag{8}
\]
with an absolute constant independent of \(j,r\). More precisely,
if \(X_{r_0}\) contains one escape for a fixed \(r_0\) prime to
six, then
\[
        Z_j(r)\ge c_1 j/r-C_1\qquad(r_0\mid r,\ (r,6)=1)         \tag{9}
\]
with \(c_1>0\) and \(C_1\) depending at most on the chosen escape.
These are finite-depth bounds.

We give the uniformity details. Recall \(M_j(y)=K_j(y,y)/y\)
and \(J_j(r)=\sum_{y\in X_r}(M_j(y)-1/y)\) cut off in
increasing order. In the octave \(2^l\le v<2^{l+1}\) for
sufficiently large l and j take
\(n=\min(\lfloor j/2\rfloor,\lfloor l/8\rfloor)\). There is
a nonnegative function \(g_{j,l}\) of at most n trits with
\[
 \begin{split}
   K_j(v,z)&\ge g_{j,l}(z)\quad\text{throughout the octave},\\
   \sup_z g_{j,l}(z)&\le3^n,\qquad
       1-O((1+n)^{-3})\le \int g_{j,l}\,dz\le1 .                \tag{10}
 \end{split}
\]
In the last-minimum decomposition (3) of DENOMINATORS keep
outer pieces of grade \(b\le n/2\). Their transformed strict
marks are bounded by \(C(3/2)^b\), which lies below the
octave. The remaining strict masses of grades \(j-b\) dominate
those of grades \(n-b\) times \(1-O((1+n)^{-3})\)
**relatively**. Indeed on units the limiting mass has a positive
uniform lower bound, and on nonunits both masses are zero.
This relative estimate follows from (S) and avoids paying for
the number of outer pieces. Use these shorter strict columns
with the common reduction factor to define \(g_{j,l}\).
They are bounded by the whole trit density of grade n, and the
discarded pieces cost \(O(e^{-cn})\) in mean by the binomial
tail in DENOMINATORS §1. This proves (10).

By periodicity on odd numerators and summation by parts, the
normalized lower estimate for
\(\sum_{y\in X_r,\ 2^l\le y<2^{l+1}}(M_j(y)-1/y)/r\)
is
\[
              -O\big((1+n)^{-3}+3^n/(r2^l)\big).
\]
The second term follows from the complete-period mass bound
in (10). Summing through \(l<2j\) costs \(O(1)\), since n
grows linearly up to a level comparable with j and
\(3^{1/8}<2\). The finitely many low octaves from 1 cost \(O(1)\)
by nonnegativity, and the range below 1 costs at most
\(\tfrac12\log r+O(1)\) by the odd harmonic sum. Above
\(2^{2j}\) the trit-period tail from DENOMINATORS §2 costs
\(O(3^j/(r2^{2j}))\) after normalization (sum the period in
the numerator variable). Thus
\[
                   J_j(r)/r\ge-\tfrac12\log r-O(1).
\]
For bounded j use the same inequality by nonnegativity up to
\(2^{2j}\) and the tail above it. Since \(H_j(r)=j\nu-J_j(r)/r\),
(3) gives (8).

For (9) start at a sufficiently large odd unit \(x\in X_{r_0}\)
on the escape. It and its iterates belong to every indicated
larger lattice, with the same dynamics. The bound from (S)
at x and the real cutoff above all strict marks give
\(M_a(x)\ge c_2>0\) for all sufficiently large a. The positive
transport of DENOMINATORS and the rational reciprocal packing
in [RATIONAL_FLUX §2](RATIONAL_FLUX.md) give
\(M_j(S^i x)\ge c_3>0\) for every \(0\le i\le j-C_2\).
The constant does not depend on r. These states are distinct
and below \(2^{2j}\) for all sufficiently large j since
\(S^i x+1\le(3/2)^i(x+1)\). At them the background term
\(g_{j,l}(S^i x)/S^i x\) tends to zero uniformly as their
height grows, by \(3^n\le3^{l/8}\). So each sufficiently late
such state adds at least \(c_3/2\) before normalization to the
lower estimate. This proves (9).

## 4. Adding the contributions

An escape at any odd denominator reaches some \(X_{r_0}\) with
\((r_0,6)=1\) by removing powers of three. For \(q\le N\)
with \(q=3^d r\), \(N-d\ge N/2\) for all large N. By (1),
(8), (9),
\[
 \sum_{\substack{q\le N\\q\ {\rm odd}}} Z_N(q)
    \ \ge\ c_4 N
       \sum_{0\le d\le(\log_3 N)/2}
             \ \sum_{\substack{r\le N/3^d\\(r,6)=1\\r_0\mid r}}
                              \frac1r-O(N).
\]
Each inner sum is \(\gg_{r_0}\log N\) by the harmonic sum
in the two classes prime to six. The number of d is also
of order \(\log N\). Finally the change from \(Z_N(q)\) to
\(W_N(q)-\tfrac12 N\log3\) in (3) costs \(O(N\log N)\) in
total. This proves (2).

Rational cycles are allowed in these statements. For a fixed
odd q the limit of \(Z_N(q)/N\) is \(\Delta(r)/r\) by (1)
and RATIONAL_FLUX. Passing from fixed q to an upper estimate
simultaneous in the \(N\) denominators of (2) remains open.
