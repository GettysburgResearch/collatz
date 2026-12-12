# At least a constant times the square of the logarithm in even steps

**PROPOSED elementary theorem and written proof.** Use the
shortcut \(T(2u)=u,\ T(2u+1)=3u+2\). For every fixed positive
integer x write \(E_n(x)\) for the number of even departures
through n shortcut steps. We obtain
\[
                  \boxed{E_n(x)\gg(\log n)^2.}                 \tag{1}
\]
This concerns every sufficiently long prefix of the actual
trajectory. It also gives the same bound for the **total**
number of extra halvings through n odd steps, since those
steps span at least n shortcut steps. Here many extra
halvings after a single odd departure are counted with their
multiplicity. For a bound on the number of odd departures
with at least one extra halving see [RUNS](../section/RUNS.md).

The result uses no Subspace Theorem, no assumption on real
correction constants and no hypothesis about drift. It still
permits zero limiting frequency of even steps.

All logs below are base two unless marked. Put \(C=2^{20}\).
Our estimate on a single interval is
\[
 \begin{gathered}
 N\ge2^{120},\quad \log(x+1)\le N/C,\quad s=\lfloor N/C\rfloor\\
       \Longrightarrow\qquad E_N(x)-E_s(x)>(\log N)/64 .
 \end{gathered}                                                  \tag{2}
\]
The idea is to sample at a large step L chosen **after** the
few exceptional dates are specified. They can all be put near
the beginning of their L-blocks. Every sampled state then has
a common large power of three, from the preceding uninterrupted
odd run. After division the sampling recurrence has very small
integer errors. A short integer relation between early samples
would have to propagate to all later samples, which is impossible.

## 1. A finite obstruction to small integer errors

Let \(A,B,R,M,d,m\) be positive integers with
\(B\le A,\ \gcd(A,B)=1\). Suppose integers \(y_i\) are given
for \(0\le i<m+d\) and
\[
     |B y_{i+1}-A y_i|\le M\qquad(0\le i<m+d-1).
\]
For \(Y\ge\max_{0\le i<d}|y_i|\) a nonnegative integer, assume
\[
                 d R M<B,\qquad R^d>2d R Y+1 .                  \tag{3}
\]
Then
\[
                           |y_m|\le d^2 R M A^d .               \tag{4}
\]

Indeed the \(R^d\) coefficient vectors with entries in
\(\{0,\ldots,R-1\}\) give integer linear combinations of the first
d samples in \([-d R Y,d R Y]\). By pigeonhole and subtraction,
there are integers \(c_i\), not all zero, with \(|c_i|<R\) and
\(\sum_{i<d}c_i y_i=0\). For \(v_j=\sum_{i<d}c_i y_{j+i}\),
\[
                       |Bv_{j+1}-Av_j|\le d R M<B
                                \qquad(0\le j<m).
\]
Thus \(v_j=0\) at every \(0\le j\le m\), by integrality.

The integer
\[
                      P=\sum_{i<d} c_i A^i B^{d-1-i}
\]
is nonzero. Remove the common final power of B up to the
last nonzero coefficient and reduce modulo B, using coprimality
and \(0<|c_i|<B\) there. For \(0\le i<d\),
\[
                     |B^i y_{m+i}-A^i y_m|\le i M A^i ,
\]
by induction from the recurrence and \(B\le A\).
Multiplying the relation at m by \(B^{d-1}\) now gives
\(|P y_m|\le d^2 R M A^d\), proving (4).

## 2. Long sampled sequences

In particular there do not exist positive integers
\(y_0,\ldots,y_l\) satisfying
\[
 \begin{gathered}
 L\ge1000,\qquad 1000\le l\le2^{L/100},
       \qquad y_0\le2^{lL/1000},\\
       |2^L y_{i+1}-3^L y_i|\le M\le2^{L/6}\qquad(0\le i<l)
 \end{gathered}                                                  \tag{5}
\]
for integers L and \(M\ge1\).

Take \(A=3^L,\ B=2^L,\ \beta=A/B,\ d=\lfloor l/8\rfloor\),
\(m=l-d,\ R=2^{\lfloor 3L/4\rfloor}\). We have \(d\ge125\),
\(m\ge7d,\ l<9d\), and \(d R M<B\).
Since \(M/(A-B)<1/2\), summing the geometric errors gives
\[
              \beta^i/2\le y_i\le(y_0+1)\beta^i .
\]
Use \(1/2<\log(3/2)<3/5\). With Y the largest of the first
d samples,
\[
 \begin{split}
   \log(2d R Y+1)
      &\le 3+L/100+3L/4+lL/1000+(3/5)dL\\
      &<0.63dL<\log(R^d).
 \end{split}
\]
The late sample has
\[
    \log y_m\ge m L/2-1
         > (1+1.6d)L\ \ge\ \log(d^2 R M A^d).
\]
This contradicts §1. The proof uses only samples through
\(m+d-1=l-1\).

## 3. Choosing the sampling period

Suppose (2) fails and let \(k\le(\log N)/64\) count the
exceptional dates in \([s,N)\), with offsets
\(t_1,\ldots,t_k\) from s. There is an integer L with
\[
              N^{29/32}/(2 C)\le L\le N/C,\qquad
              \|t_i/L\|\le1/32\quad(1\le i\le k),              \tag{6}
\]
where the norm is distance to the nearest integer.

Indeed apply the simultaneous Dirichlet pigeonhole argument
to \(C t_i/N\). Look at the fractional parts of their common
multiples numbered \(0,\ldots,64^k\), using 64 equal intervals
in each coordinate. Subtract two points in the same box to
obtain \(1\le a\le64^k\le N^{3/32}\) with
\(\|a C t_i/N\|\le1/64\). For \(k=0\) take \(a=1\).
Put \(L=\lfloor N/(a C)\rfloor\). The rounding changes each
tested value by at most
\(N/L^2\le4 C^2 N^{-13/16}<1/64\). This gives (6).

Let \(h=\lceil L/32\rceil,\ w=2h+1\), and use boundaries
\[
      b_j=L-h+jL,\qquad
      l=\left\lfloor\frac{N-s-b_0}{L}\right\rfloor .
\]
Every exceptional date in an L-block beginning at \(b_j\)
has offset in \([0,w)\) within its block. In particular
each \(b_j\), including \(b_0\), is preceded by \(L-w\)
ordinary dates without exceptions. For \(b_0\) these are
the offsets \([h+1,L-h)\). Also
\[
 lL\ge N-s-2L\ge(1-3/C)N,\quad l\ge C-3,\quad
       \log l\le\log N\le L/100,\quad k+w+1<L/10.              \tag{7}
\]
These inequalities follow immediately from (6) and
\(N\ge2^{120}\).

## 4. Applying the obstruction to physical integers

On the segment beginning at s set
\[
 Z_t=3^{D_t}(1+T^{s+t}(x)),\qquad
                D_t=E_{s+t}(x)-E_s(x).
\]
The exact update is
\[
         2 Z_{t+1}=3 Z_t+3^{D_t+1}1_{\{t\ \mathrm{exceptional}\}} .
\]
On an odd run of length \(L-w\) the factor \(3^{L-w}\)
therefore divides the last Z. Define the positive integers
\(y_j=Z_{b_j}/3^{L-w}\) for \(0\le j\le l\).
Unrolling the update across one block gives
\[
  2^L y_{j+1}-3^L y_j
      =\sum_{\substack{0\le i<w\\b_j+i\ \mathrm{exceptional}}}
                         2^i3^{w-1-i}3^{D_{b_j+i}+1}.
\]
This is at most \(3^{k+w+1}\le 2^{L/6}\) by (7). Finally
\(1+T^u(x)\le(3/2)^u(x+1)\), so
\[
            \log y_0\le \log(x+1)+k\log3+s+b_0
                                  \le 4N/C\le lL/1000 .
\]
We have obtained (5), a contradiction. This proves (2).

For (1) take the disjoint intervals in (2) with
\(N=2^{20j}\le n\). Every sufficiently large j qualifies
for fixed x, and the sum of \(20j/64\) over these indices
is \(\gg(\log n)^2\). The same argument works uniformly
when \(\log(x+1)\le n^\theta\) for fixed \(\theta<1\),
with the implied constant depending on \(\theta\).

Through n odd steps this also gives the height upper bound
\((3/2)^n 2^{-\Omega((\log n)^2)}\) on any fixed simple orbit.
Indeed the exact product includes the extra factor
\(\prod_{j<n}(1+1/(3x_j))\) with \(x_j\) distinct positive
odd states. Its log is \(O(\log n)\) by the harmonic sum
even without an interval packing estimate.

## 5. Verified Lean statement

[EvenSquare.lean](EvenSquare.lean) proves the following precise
version of (1) for the ordinary shortcut map. For integers
\(m\ge10,\ x\ge0,\ n\ge2^{40m}\),
\[
      x+1\le 2^{2^{20m}}\qquad\Longrightarrow\qquad
                         E_n(x)\ge m^2 .
\]
It also proves that more than j new even departures occur
between \(2^{20j}\) and \(2^{20(j+1)}\) for \(j\ge10\)
and \(x+1\le 2^{2^{20j}}\). These are
Horizon.EvenSquare.square and Horizon.EvenSquare.annulus.
The Lean proof uses a slightly different selection of periods
and constants from (2). It verifies the square lower bound
through to ordinary parities. The growth corollary and (2) at
arbitrary N above are written arguments.

With Lean and Mathlib 4.36.0 on the paths, compile from this
directory in the following order, writing the indicated local
module files for import by the next steps.

```sh
lean -DwarningAsError=true -o Samples.olean Samples.lean
lean -DwarningAsError=true -o Scale.olean Scale.lean
lean -DwarningAsError=true -o Lattice.olean Lattice.lean
lean -DwarningAsError=true -o Compression.olean Compression.lean
lean -DwarningAsError=true -o EvenSquare.olean EvenSquare.lean
```

- [Samples.lean](Samples.lean) proves §1 with signed integer
  samples and errors, using \(B^d\) as the common denominator.
- [Scale.lean](Scale.lean) specializes to a period \(64h\),
  \(8d+1\) positive samples and errors at most \(2^{10h}\).
- [Lattice.lean](Lattice.lean) finds the simultaneous
  approximation and rounds to a multiple of 64.
- [Compression.lean](Compression.lean) proves that the avoidance
  of the middle \(59h\) positions in each period gives the
  prohibited sampled recurrence.
- [EvenSquare.lean](EvenSquare.lean) supplies the physical
  scaled recurrence from the count of even departures, and
  sums over the disjoint intervals.

Both named final theorems report only propext,
Classical.choice and Quot.sound as axioms.
