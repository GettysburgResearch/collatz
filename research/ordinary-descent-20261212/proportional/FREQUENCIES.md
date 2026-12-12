# Summing over the frequencies in an exponential window

**Proposed written theorem.** Use the notation of
[RUN_COST](RUN_COST.md). Here n is large, \(n/2\le m\le 2n\),
\(d_t=m-2-4t\ge n/10\) on \([J,V]\), \(V-J\ge c_0n\)
for fixed positive \(c_0\), and \(0\le a\le n\).
Use the same initial count a across all the frequencies in the sum.
Write \(G_b\) for the number of good vertices in \([J,V]\) at odd
numerator b, under independent critical bits.

**Theorem.** For every fixed \(\xi>0\) and \(D>0\) there exists
\(\delta>0\) depending only on \(c_0,\xi,D\) such that
\[
      \sum_{\substack{1\le b\le 2^{\delta n}\\b\ {\rm odd}}}
                 {\mathbb E} e^{-\xi G_b}\ll n^{-D}.             \tag{1}
\]
The onset is ineffective. We use the classical p-adic Subspace
Theorem over the rationals in the form of
[Evertse and Ferretti §1.1 (1.1)](https://math.leidenuniv.nl/reports/files/2010-17.pdf#page=2),
also stated in [DENSE, (5)](../noether/DENSE.md).

The central point is to count possible numerators **over all paths
together**. A short part of a low-cost path can identify its numerator,
even when the unrecorded input letters vary. Thus the small-probability
estimate for a *fixed* b from RUN_COST survives the sum over b.

## 1. A description on a short interval determines b

Take a subinterval \([i,j]\) of block vertices with
\(j-i\gg n\) and suppose
\[
                        \lambda(A_j-A_i)\ge \gamma n             \tag{2}
\]
for fixed \(\gamma>0\). Divide its vertices into maximal black
runs and single good vertices. Specify the following data.

* Give \(A_i\), the types of the pieces, and the lengths of the
  black runs.
* For each black run give the count increase from first to last
  vertex. At every edge between pieces give the one-block count
  increase k and the signed carry z defined by
  \[
                   3^k r_{t+1}-r_t=z\,2^{d_{t+1}}.
  \]
  Here \(|z|\le49\) by centeredness. Within a black run this
  carry is zero.

The counts at the piece endpoints, in particular \(A_j\), are
known from this description. Each internal black run transports
the same label K, and the increment of the label
\(3^{A_t+3}r_t\) at every other edge is fixed by the given data.
Thus for two numerators \(b,b'\) on possibly different paths with
identical data, the difference of labels at i equals that at j.
We prove \(b=b'\) for
\[
                0<\delta<\min(1/20,\gamma/2),\qquad
                |b|,|b'|\le2^{\delta n}.                       \tag{3}
\]
This also allows the formal zero numerator with every centered
residue zero and every vertex black.

If not, write X for the label difference at i and
\(Y=X-(b-b')\). Then
\[
  3^{A_j+3}\mid X,\qquad 2^{d_i}\mid Y,\qquad
  |X|\le 3^{A_i+3}2^{d_i},\qquad 0<|X-Y|\le 2^{1+\delta n}.
\]
Neither coordinate can vanish by (2)–(3) and \(d_i\ge n/10\),
for large n. Apply the Subspace Theorem with real forms X and
\(X-Y\), and the coordinate forms at both 2 and 3. The product is
bounded above by
\[
               2^{1+\delta n}3^{A_i-A_j}
                       \le 2^{1-(\gamma-\delta)n}.
\]
The larger absolute coordinate is at most \(2^{12n}\) for large n
since \(A_i\le a+4i\le5n,\ m\le2n\). The dimension and linear
forms are fixed independent of all the parameters. Taking for
example exponent \((\gamma-\delta)/24>0\) in the theorem forces
all such pairs into finitely many lines. But \(Y/X\to1\)
uniformly by (2)–(3), and \(Y/X\ne1\), a contradiction.
As usual the integral version for nonprimitive vectors follows
by dividing out their common divisor. This proves identification,
uniformly over the interval and starting count.

## 2. The cost of describing possible numerators

Let \(g\) count good vertices in \([i,j]\), let the lengths of
its maximal black runs be l, and give the description cost
\[
                         E=g+\sum\log(1+l).
\]
There are at most
\[
                          C(n+1)e^{C E_0}                       \tag{4}
\]
different descriptions with \(E\le E_0\) for fixed i,j.
To see this, encode the initial count in
\(\lceil\log_2(5n+1)\rceil\) bits. Use a fixed symbol for the
beginning of each type of piece and a terminator. For each black
run one can record its length and count increase in
\(O(\log(1+l))\) bits, using unary length of the binary expansion
followed by that expansion, with a separate code for zero.
Every inter-piece edge uses a bounded number of bits, and
there are at most \(2g+1\) such edges. This proves (4) by
counting strings. It does not pay for any individual letters
hidden in a black run.

Partition the vertices of the first half I of \([J,V]\) into
R disjoint consecutive intervals of nearly equal size, R a
sufficiently large fixed integer chosen below. Take \(\gamma\)
a sufficiently small fixed multiple of \(c_0/R\). Except at
probability \(O_R(e^{-c_R n})\), the independent path satisfies
(2) on every interval by the binomial lower tail. Call such
a path regular. Choose \(\delta\) satisfying (3), also small
enough to absorb the irregular paths after summing over b.

For any nonzero b of interest, on a regular path **every**
interval contains a good vertex. Otherwise the zero numerator
on that same path has identical data there. Define
\[
                  W=G_b+\sum_{B\in{\cal B}}\log(1+|B|),
\]
with black runs in I as in RUN_COST. The sum of the local
description costs is at most \(2W\), since each black run of I
meets at most two intervals. The cost on any single interval
of length l in vertices is at least \(\log(1+l)\), by multiplying
the factors \(1+\text{piece length}\) and using
\(1\ge\log 2\) on good vertices. Consequently
\[
            W\ge (R/2)\log(c_0 n/(4R)),\quad
            \min E\le 2W/R .                                    \tag{5}
\]

## 3. Summation

For any b, apply RUN_COST (1) with discount \(\xi/2\).
For fixed \(\epsilon>0\) small enough and a fixed exponent C
independent of R, it gives
\[
     {\mathbb E}\,[e^{-\xi G_b}\,1_{\{W\ge w\}}]
                            \ll (n+1)^C e^{-\epsilon w}.          \tag{6}
\]
Indeed \(\epsilon\) can be chosen at most \(\xi/2\).
On regular paths with \(u\le W<u+1\) the set of possible b,
**even taking a union over all such paths**, has cardinality
at most \(C'R(n+1)\exp(2C'(u+1)/R)\) by identification and
(4)–(5), taking the union over the choice of one cheap interval.
For each of these b apply (6), ignoring the other restrictions.
Choose R so large that \(2C'/R<\epsilon/2\) and
\(\epsilon R/4>D+C+3\). Sum over integral u starting at the
lower bound from (5) rounded down. The result is \(O(n^{-D})\).
The irregular-path contribution is exponentially small by the
choice of \(\delta\). This proves (1).

The positive proportion \(\delta\) is allowed to decrease when
a higher power saving is requested. No exponential-in-n
saving is asserted for a single fixed numerator.

## 4. Discounting only the actual exchanges

Let \(M_b\) count good vertices whose **next block** is either
\(1101\) or \(1110\), including the outgoing
block of V when V is good. For every
fixed \(\zeta>0\), conclusion (1) holds with
\(e^{-\zeta M_b}\) in place of \(e^{-\xi G_b}\), after possibly
reducing \(\delta\). Indeed a good vertex is known before its
block. If \(\pi=2\alpha^3(1-\alpha)\) is the probability of one
of the two words and
\(a=-\log(1-\pi+\pi e^{-2\zeta})>0\), we have
\[
                   {\mathbb E}e^{aG_b-2\zeta M_b}=1.
\]
This follows by conditioning on successive blocks, regardless
of any future values of the good count. By Cauchy–Schwarz
\[
 {\mathbb E}e^{\epsilon W-\zeta M_b}
          \le ({\mathbb E}e^{2\epsilon W-aG_b})^{1/2}
          \ll (n+1)^C
\]
for a small fixed positive \(\epsilon\), by RUN_COST. This gives
(6) directly with the new discount. Repeating precisely the
count of possible b on regular paths and then the summation
proves the assertion. The square root is taken **before** the
sum and applied to the exponential moment, so it does not cost
the square root of the size of the frequency interval.

## 5. Odd progression steps

The conclusion of §4 is uniform if all the odd numerators b are
replaced by \(b p^{-1}\) at the binary moduli, with the same
positive odd \(p\le2^{\delta n}\) for all of them. Decrease
\(\delta\) if needed. Indeed RUN_COST applies unchanged with any
odd representative modulo \(2^m\). The label K now satisfies
\(pK\equiv b\pmod {2^{d_t}}\). In §1 take X to be **p times**
the label difference at i, still equal to p times the difference
at j. All divisibilities persist, and the size bound and hence
the product estimate gain at most a factor \(2^{\delta n}\).
Take \(\delta<\min(1/20,\gamma/4)\). The archimedean ratio
argument is unchanged. Identification and summation apply with
p fixed, with all constants uniform in p.

## Finite formal checks

[Transport.lean](Transport.lean) checks zero carry for adjacent
black vertices, compression of a chain, and transport of differences
between **two different** paths with the same condensed edge data.
It verifies both prime-power divisibilities and the archimedean
size bound, including an odd progression step. The final theorem
uses as hypothesis the exceptional-line conclusion with a bound
on the second coefficient of the line. A finite union gives just
such a bound after choosing integral equations for the lines.
The Subspace Theorem, passage to sufficiently large n, counting
of descriptions and the probabilistic argument are outside Lean.
