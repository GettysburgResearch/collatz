# A fixed dyadic trace of the harmonic differences detects every escape

**PROPOSED written theorem.** Use all positive integers and the shortcut
\(T(2u)=u,\ T(2u+1)=3u+2\). Define the following rational functions of
positive integer arguments by finite recursion.
\[
 \begin{split}
  U_0(y)&=1,\\
  U_{n+1}(y)&=\tfrac12 U_n(2y)
        +\tfrac32\mathbf1_{y\equiv2\bmod3}U_n((2y-1)/3),\\
  C_n(k,r)&=\sum_{\substack{1\le y\le 2^n\\ y\equiv r\bmod 2^k}}
                         \frac{U_{n+1}(y)-U_n(y)}y .
 \end{split}                                                        \tag{1}
\]
The second branch is evaluated only when the indicated condition holds.
The trace \(C_n\) involves no input trajectory or basin labels.

Then **every positive orbit eventually cycles** if and only if
\[
       C_{n+1}(k,r)-C_n(k,r)\longrightarrow0
                \qquad\text{for every fixed }k\ge1,\quad 0\le r<2^k. \tag{2}
\]
In fact if any orbit escapes, there are fixed \(k\ge1\) and
\(\epsilon>0\) for which
\[
   \#\left\{0\le n<N:
       \max_{r<2^k}|C_{n+1}(k,r)-C_n(k,r)|\ge\epsilon\right\}
                         \gg \log N\,\log\log N .                    \tag{3}
\]
This uses [the moving atom theorem](Pointwise63Atoms.md) and for
the rate [the parity discrepancy estimate](Pointwise63Intervals.md).
We leave (2) unproved. The test allows additional finite cycles.

## 1. An invariant signed measure on the space of parity words

Write \(\Sigma=\{0,1\}^{\mathbb Z}\), with the left shift \(\sigma\)
and product topology. For each escaping component \(B\) choose a
reference start of grade zero and extend its forward parity word
arbitrarily to a two-sided word \(b_B\). The set of components is
countable, so the product space \(X=\prod_B\Sigma\) is compact and
metrizable. For \(x=(x_B)_B\in X\), form the signed measure
\[
                  \nu_x=\sum_{B,j}\Delta_{B,j}\delta_{\sigma^j x_B}
                                                                       \tag{4}
\]
on \(\Sigma\), using the **shortcut** masses in
[the moving atom theorem, (2)–(3)](Pointwise63Atoms.md).
The series is absolutely summable with
\[
                     \sum_j\Delta_{B,j}>0
\]
on each component. The mass of any cylinder in (4) is continuous in
\(x\), by uniform convergence.

For each \(k\), the first \(k\) parity bits specify the input residue
modulo \(2^k\) bijectively. Indeed adding \(2^k\) preserves these
bits but changes the next state after \(k\) steps by the odd integer
\(3^{Q_k}\), where \(Q_k\) is the number of ones. Let \(I_{k,r}\) be
the cylinder prescribing the word of residue \(r\) in coordinates
\(0,\ldots,k-1\). With \(b=(b_B)_B\), the moving atom theorem gives
\[
                C_n(k,r)=\nu_{\sigma^n b}(I_{k,r})+o(1) .             \tag{5}
\]
Here the shift acts on all coordinates of \(X\) simultaneously.
To check (5), use cutoff exponent \(\ln 2>\ln(3/2)\).
For each fixed \(B,j\), the moving atom at \(T^n x_{B,j}\)
eventually sees the same forward bits as \(b_B\) from index
\(n+j\). Truncate (4) to finitely many terms, then let the truncation
grow. In particular the arbitrary extension to negative indices has
no effect on (5).

If (2) holds and \(\sigma^{n_i}b\to x\) with \(n_i\to\infty\),
then
\[
              \nu_{\sigma^{h+1}x}(I_{k,r})
                      =\nu_{\sigma^h x}(I_{k,r})                     \tag{6}
\]
for every \(k,r\) and every integer \(h\). This follows from (5)
at \(n_i+h\), including negative \(h\). As
\(\nu_{\sigma x}=\sigma_*\nu_x\), these tests include all finite
consecutive windows on the **two-sided** shift. They imply invariance
of \(\nu_x\).

## 2. Why cancellation between components cannot hide an aperiodic orbit

For any \(x\) satisfying all of (6), every coordinate \(x_B\)
is periodic. Indeed an infinite orbit of \(\sigma\) carries zero
mass for any finite invariant signed measure, since the masses of
its individual points must be equal and absolutely summable.
But the mass in (4) on any orbit containing some \(x_B\) is
\[
                  \sum_{B':\ x_{B'}\text{ in this orbit}}
                                \sum_j\Delta_{B',j} >0 .
\]
The summation over **whole orbits** is important, since individual
\(\Delta_{B,j}\) can have signs.

For a fixed \(B\) the periods are bounded uniformly on the set of
solutions to (6). Put \(D_B=\sum_j\Delta_{B,j}>0\).
Choose \(L\ge1\) terms of (4), independent of \(x\), whose omitted
absolute mass is less than \(D_B/2\). If the period were \(p>2L\),
all \(p\) points of the orbit of \(x_B\) would have equal mass at
least \(D_B/p\). At least \(p-L\) of them lie outside the chosen
\(L\) atoms, contradicting the absolute tail bound. Thus
\(P=(2L)!\) is a common period for coordinate \(B\) on this solution set.

If an escaping \(B\) exists under (2), every limit of translates
\(\sigma^{n_i} b\) as above must have \(x_B(0)=x_B(P)\). Infinitely
many discrepancies at shift \(P\) on \(b_B\) would contradict this
by compactness. Hence \(b_B\) is eventually periodic. Its integer
states at sufficiently late times separated by \(P\) then have
identical parity words of every length. By the parity bijection their
difference is divisible by every power of two, forcing equality.
This rules out escape. In the other direction, with no escaping
component the absolute sum on the cutoff in the moving atom theorem
tends to zero, proving (2).

## 3. How many trace differences must be large?

Assume some component \(B\) escapes. Fix \(P\) as in §2, and consider
the compact set of all \(x\in X\) with \(x_B(0)\ne x_B(P)\).
No point in it satisfies all of (6). By compactness and continuity,
there are \(R\ge1\) and \(\eta>0\) such that for each such \(x\)
some test of (6) with \(|h|\le R,\ 1\le k\le R\) has absolute
difference at least \(2\eta\). Indeed the open sets where a given
test has absolute difference greater than \(1/l\), with \(l\ge1\)
integral, give a cover.

Apply this to \(x=\sigma^n b\) at discrepancy dates. By (5), for
every sufficiently late such date, some corresponding trace difference
at time \(n+h\) is of size at least \(\eta\). Each trace at level
\(k\le R\) is a sum of at most \(2^R\) traces at level \(R\), by
partitioning its residue class. Thus we may use level \(R\) and
threshold \(\epsilon=\eta/2^R\). Each detected date can cover at most
\(2R+1\) of the shift discrepancies. The
[estimate for fixed shift \(P\)](Pointwise63Intervals.md)
applied through \(N-R\) proves (3), after losing only a fixed initial
range. Even the two-sided limit argument alone proves infinitely many
large differences, with no use of the quantitative discrepancy bound.

## Verification boundary

[Pointwise63Trace.lean](Pointwise63Trace.lean) imports
[Pointwise63Atoms.lean](Pointwise63Atoms.lean). Compile the latter to an
olean and put its directory on `LEAN_PATH` first. Both were checked with
Lean 4.36.0 and warnings as errors. The four printed axiom lists for this
file use only standard Lean axioms. The file checks the parity divisibility
and periodicity implications, the integer period bound from a truncated
mass estimate, and the finite counting argument for a bounded window
of detected differences. The moving masses, measure argument, compactness,
and asymptotic trace implications are written mathematics.
