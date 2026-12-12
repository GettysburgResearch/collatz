# A lower bound for visits to a word at fixed low positions

**PROPOSED written theorem.** Use the positive shortcut map
\(T(2j)=j, T(2j+1)=3j+2\). Fix a nonempty binary word \(W\). There is
an integer \(C_W\), independent of the orbit, with the following property.
For every integer \(A\ge0\), call an odd state a hit if it has \(W\)
entirely in positions
\[
                            [A,3A+C_W] .                          \tag{1}
\]
Number the bits from zero at the least significant end and read
the word from high to low. Count each hit date once. Along every
escape, the hit count \(J(N)\) at dates \(0\le t<N\) satisfies
\[
           \liminf_{N\to\infty}
             \frac{J(N)}{\log_2 N\,\log_2\log_2 N}\ \ge\ 1/3200 .   \tag{2}
\]
The same estimate holds for all sufficiently high positive cycles,
with repeated laps permitted. In fact there is a threshold depending
only on \(A,W\) such that every segment staying above the threshold
from \(x\) through date \(N\) has
\[
       J(N)\ \ge\ (1/3200-o(1))\log_2 R\,\log_2\log_2 R,
                 \qquad R=N/\log_2(x+1)\to\infty .               \tag{3}
\]

The [sliding-window theorem](Pointwise63Slide.md) gives infinite
recurrence with width independent of \(A\) but possibly depending on
the escape. The present proof trades the wider band (1) for a rate
and uniformity over trajectories. In particular \([0,C_W]\) works at
the low end. This does not prescribe the exact low residue or give a
positive lower proportion. For the special word 11 see the stronger
proportion statement in [Pointwise63Sparse.md](Pointwise63Sparse.md).
The [arithmetic interval bound](Pointwise63Intervals.md) handles a
long run near a signed cycle by charging only its endpoint data.
The order and interval method have a close precedent in
[Lyapunov Weaver, Paper 15, v2, Theorem 9](https://rstation.ai/problems/collatz/papers/15)
on periodic odd-exponent dictionaries. Here the quantity counted is
visits of binary words at low positions in the physical states.
No restriction on negative cycles is needed.

## 1. A finite avoidance interval has at most three pieces

Fix \(W\) of length \(l\). Use the finite circle test from
[Pointwise63Window.md, Section 1](Pointwise63Window.md), including
its attribution to [Furstenberg](https://doi.org/10.1007/BF01692494)
and the binary-window work of
[tame_orbits, Paper 170](https://rstation.ai/problems/collatz/papers/170).
For the open dyadic arc \(I\) of \(W\), take the test constants
\(D,c,M,\rho\) there, with \(D\) a positive odd integer.
If \(\|2^c D z\|\ge1/8\), then one of \(2^i3^j z\),
\(0\le i,j\le M\), has circle distance greater than \(\rho\)
from the complement of \(I\).

Choose the following parameters, using the notation of
[Pointwise63Slide.md, Sections 1–3](Pointwise63Slide.md).
\[
 \begin{split}
   n&=\max(M,l+1),\quad F=2\cdot3^n,\quad U=F+l+2(n+1)+1,\\
   Q&=A+F+l+8n,\qquad E=Q+nU=A+E_0,\\
   a&=A+E+C_1,\qquad b=a+E+C_2,\qquad B=b+c .
 \end{split}
\]
Take positive integers \(C_1,C_2\) large enough that
\[
 C_1\ge M+l,\quad 2^{M-C_1}3^M<\rho,\qquad
          2^{C_2}>D+4,\quad B+1\ge Q+(n+1)U .
\]
They can be fixed before choosing \(A\). Thus \(B=3A+C_W\).
Require every physical state in the segment to exceed \(2^B\).
In particular
\[
             D+(3+2^E)2^a<2^b .                                  \tag{4}
\]

Use half-open intervals of raw shortcut departures. Within a
hit-free interval, write the odd dates as \(d_0<\dots<d_{r-1}\)
and the corresponding states as \(y_j\). Let \(i\) be the **first**
index with
\[
               i+n<r,\qquad d_{i+n}-d_i\le8n .                 \tag{5}
\]
Call a piece sparse if every subinterval of length \(v\) inside
it has at most \(v/8+n+1\) odd departures. If (5) never occurs,
the whole interval is sparse. Otherwise its prefix before \(d_i\)
is sparse. In fact group the odd dates within any such subinterval
in runs of \(n\) successive gaps, each of total length greater
than \(8n\), leaving fewer than \(n\) gaps. This clock calculation
is [checked in Lean](Pointwise63Frequency.lean) as `sparse_clock`.
The suffix starting at \(d_{r-1-n}\) is sparse since it has at most
\(n+1\) odd departures.

When (5) holds, for every \(i\le j\le r-1-n\) we have
\[
                       d_{j+n}-d_j\le E .                        \tag{6}
\]
Indeed the initial sum of \(n\) halving counts is at most \(Q\).
Maintain the suffix bounds \(Q+kU\) for all suffixes of \(k\le n\)
counts, as in the sliding-window theorem. An added count below \(U\)
preserves them. An added count at least \(U\) forces the enlarged
sum below \(Q\) by the crossing theorem and avoidance, since
the preceding sum plus \(U\) is at most \(B+1\) and our \(Q\)
is at least the level required there. This proves (6) up to the
last complete window. See `finite_windows` in the Lean file.

### The central piece

At each odd date \(d_j\) in (6), there is a positive integer \(V_j\)
with
\[
                      |D y_j-2^b V_j|\le2^a .                    \tag{7}
\]
To see this, use the circle test at \(z=y_j/2^{k+c}\) for each
\(a\le k\le b\). For \(0\le v\le M\) the odd state
\(y_{j+v}\) is at distance \(s=d_{j+v}-d_j\le E\) in raw time.
For \(0\le u\le M\), its fraction with denominator
\(2^{k+c-u-s}\) differs on the circle from \(2^u3^v z\) by at
most \(2^{u+s-k-c}3^v<\rho\), by the affine carry bound.
The tested bits are wholly in \([A,B]\). Hence avoidance forces
\(\|D y_j/2^k\|<1/8\). Consecutive nearest integers double in
passing from \(k\) to \(k-1\), because the aligned discrepancy
is less than \(3/8\). The nearest integer at \(b\) satisfies (7)
and is positive by the size threshold.

Between successive such dates, \(2^{d_{j+1}-d_j}y_{j+1}=3y_j+1\).
Substitution of (7) and use of (4) give
\[
                     2^{d_{j+1}-d_j} V_{j+1}=3V_j .
\]
Thus for the entire central piece \([d_i,d_{r-1-n})\) we have
an exact homogeneous relation between the two high parts.
The theorem `central` in [Pointwise63Frequency.lean](Pointwise63Frequency.lean)
checks that relation given the finite rounding test. Empty pieces
may be discarded.

## 2. The arithmetic cost of an entire segment

Suppose a length-\(m\) segment from \(x_0\) has \(k\) hits.
Apply Section 1 between hits, treating every hit as a singleton
sparse piece. This yields \(s\le4k+3\) pieces in order.
Let \(G\) be the sum of lengths of all sparse pieces. Write
\(q(t)\) for the total odd count to date \(t\) and
\(z_t=2^t/3^{q(t)}\).

For a central piece \([u,v)\) put \(r=Dx_u-2^b V_{\rm start}\)
and \(r'=Dx_v-2^b V_{\rm end}\). Its relation is
\[
               z_v(Dx_v-r')=z_u(Dx_u-r)>0,
                   \qquad |r|,|r'|\le2^a .                       \tag{8}
\]
For a sparse piece of length \(L=v-u\), odd count \(f\) and
integer carry \(C\), put \(r=r'=0\). The relation is
\[
             z_v Dx_v=z_u Dx_u+z_u DC/3^f .
\]
By sparsity, \(f\le L/8+n+1\) and
\[
        0\le C\le 2^L 3^{n+1}\sum_{j\ge1}2^{-3j/4} .
\]
Indeed the contribution at offset \(L-j\), if odd, is at most
\(2^{L-j}3^{j/8+n+1}\). Thus the extra term \(z_u DC/3^f\)
has cost at most \(5L/4+O_{A,W}(1)\) in the interval bound,
including the ternary denominator.

Expand \(z_m D x_m\) using these relations in order. At the first
start include \(D x_0-r\), at each subsequent start \(u\) include
\(z_u(r'_{\rm previous}-r)\), and at the last endpoint include
\(z_m r'_{\rm last}\). In addition include each sparse contribution
at the start of its own piece, as a separate term. This is a list
of at most \(2s+1\) terms. At every time \(0\le t<m\) its sum
through time \(t\) is the positive right side of the relation for
the piece containing \(t\). Its total has 2-valuation at least
\(m\). All terms except the initial one and the sparse contributions
have bounded cost depending only on \(A,W\).

Let \(h=\lceil\log_2(x_0+1)\rceil\), and let \(Z\) denote the
total cost rounded up. There is an integer \(J_0=O_{A,W}(s+1)\)
with
\[
       Z\le h+5G/4+J_0,\qquad q(m)\le m-7G/8+J_0 .
\]
The latter follows by counting all departures outside sparse pieces
as possibly odd. Also \(m\le h+2q(m)\) since an odd step at most
doubles and an even step halves. Consequently
\[
          16h\le m,\quad64J_0\le m\quad\Longrightarrow\quad
                              Z\le 7m/8 .                        \tag{9}
\]
This last integer budget is checked as `sparse_cost` in
[Pointwise63Intervals.lean](Pointwise63Intervals.lean).

For every integer \(K\ge1\), among all high segments with
\(16h\le m\), \(m\ge C(A,W)(K+1)\) and at most \(K\) hits,
at most
\[
                         2^{100(8K+7)}                           \tag{10}
\]
dyadic length scales occur. Indeed choose \(C(A,W)\) sufficiently
large for (9) and use \(2s+1\le8K+7\) in the
[interval bound](Pointwise63Intervals.md).

## 3. Counting the visits

In the segment of (3) take disjoint blocks \([t,16t)\) with \(t\)
a power of 16. Their lengths \(m=15t\) are in distinct dyadic
intervals. Since
\[
      \lceil\log_2(x_t+1)\rceil
             \le 1+\log_2(x+1)+t\log_2(3/2),
\]
both size requirements in (10) hold once \(t\) exceeds a fixed
multiple, depending on \(A,W\), of \(K+1+\log_2(x+1)\).
With \(U=(\log_2 R)/4\), take
\[
                 K=\left\lfloor
               (\log_2 U-2\log_2\log_2 U)/800\right\rfloor .
\]
For sufficiently large \(R\) there are
\(U-O_{A,W}(1+\log K)\) eligible blocks. At most \(o(U)\)
of them have at most \(K\) hits, by (10). Summation proves (3).
An escaping positive orbit stays above the fixed threshold after a
finite time, which gives (2). A cycle above the threshold qualifies
for (3) through arbitrarily many laps.

## Verification boundary

[Pointwise63Frequency.lean](Pointwise63Frequency.lean) imports
[Pointwise63Slide.lean](Pointwise63Slide.lean). Compile the latter
to an olean and put its output directory on `LEAN_PATH` before
checking the former. Both were checked with Lean 4.36.0, Std and
warnings as errors. All three printed axiom lists for this file
use only standard Lean axioms. The finite circle test, representation
costs, arithmetic interval bound and limiting arguments are written.
