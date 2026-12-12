# The source residue and the exact landing

**Proposed written consequence of the [observation estimate](Symbolic63Horizon.md).**
Let \(x\) be uniform on any interval
\(I=[X,X+2^m)\) with integer \(X\ge1\).
Write \(T(2a)=a,\ T(2a+1)=3a+2\) and \(Q_t\) for the number of
odd departures through the first \(t\) steps. Set
\[
      C_t=(Q_t,T^t x),\qquad R_d=x\bmod 3^d,\qquad
      \gamma=\log_2 3,\qquad \theta=1/\gamma-1/2 .
\]
The full terminal integer is retained. All distances below are
\(\ell^1\), with maximum two for probability laws.

* For fixed \(\delta>0\), \(1\le t\le m\), \(0\le d\le(\theta-\delta)t\),
  the joint law of \((C_t,R_d)\) differs from the product of the law
  of \(C_t\) and uniform residues by \(O_{\delta,A}(t^{-A})\) for
  every fixed \(A>0\). This controls the **average** conditional error
  over the residues. The threshold \(\theta\approx0.13093\) is sharp
  up to the margin. If \(d\ge(\theta+\delta)t\), the distance tends
  to two as \(t\to\infty\).
* In the same upper-bound range, if
  \(m-t\ge\gamma d+\delta t\), the law of \(C_t\) conditioned on
  **any specified** \(R_d=r\) differs from its unrestricted law by
  \(O_{\delta,A}(t^{-A})\), uniformly in \(r\).
  This statement extends from that time to any later time, by
  deterministic continuation of the exact pair. In particular for
  \(t\ge m\) it gives a uniform \(O_{\delta,A}(m^{-A})\) error if
  \[
          d\le \left(\frac{\theta}{1+\gamma\theta}-\delta\right)m.
                                                                     \tag{1}
  \]
  The constant before subtracting the margin is about \(0.1084\).
  We do not claim this second constant is optimal.

All estimates are uniform in \(X\), including \(X\) much larger than
the interval length. They can test any bounded function of the indicated
terminal pair, including functions using the entire subsequent orbit.
The proof imports the renewal and Diophantine inputs in the linked
note. The finite arithmetic verified in Lean is described at the end.

## Reversed gaps and the interval constraint

Each binary parity word of length \(t\) specifies one input residue
modulo \(2^t\). This follows inductively since adding \(2^t\)
preserves the first \(t\) choices and adds \(3^{Q_t}\) to the endpoint,
flipping the next parity. Each word thus has \(2^{m-t}\) realizations
in \(I\). For a word with \(q\) ones, read the gaps backwards from
the endpoint, counting each one and the zeros following it before the
next one. The initial zeros are omitted. With \(S_q,Z_q\) as in
[the observation estimate](Symbolic63Horizon.md), the exact affine
formula and the real bound are
\[
            y=T^t x=3^q2^{-t}x+Z_q,\qquad
                 0\le Z_q\le(3/2)^q-1.                            \tag{2}
\]
The bound follows from \(S_i\ge i\). To sample these reversed words
use independent geometric gaps with \(\Pr(G_i=g)=2^{-g}\). For a
given \(q\) use weight \(2^{S_q-t}\mathbf1_{S_q\le t}\) on their law.
Each resulting word has weight \(2^{-t}\), since the unused initial
zeros are fixed by \(S_q\). The empty word of gaps gives \(q=0\)
and has weight \(2^{-t}\). Thus after summation over \(q\) we have
a probability measure with \(q\) binomial \((t,1/2)\).

Put \(z=Z_q\bmod3^{q+d}\) and
\[
                    J_q=3^q2^{-t}I .
\]
The length of \(J_q\) is \(3^q 2^{m-t}\). The two integer labels
are related by
\[
          y\equiv z+3^q2^{-t}r\pmod{3^{q+d}},\qquad r=R_d.          \tag{3}
\]
For fixed \(q,z\), take the integers \(y\in J_q\) congruent to
\(z\bmod3^q\). There are exactly \(2^{m-t}\) of them. For each,
(3) fixes \(r\bmod3^d\) uniquely. Use the uniform law over these
pairs as an auxiliary experiment.

In the true experiment, for each word the endpoints form a progression
of the same length and stride \(3^q\), in the translated interval
\(J_q+Z_q\). It suffices to account for points outside \(J_q\).
If \(x+2^{t-q}\le X+2^m\), (2) gives \(y\in J_q\). In particular,
for \(q\ge t/3\) the bad input lies in the last \(2^{2t/3}\) units
of \(I\). Those inputs have exponentially small probability,
as does \(q<t/3\) by binomial concentration. On the overlap of
the progressions all pairs agree by (3), with the same probability.
This proves exponentially small \(\ell^1\) error in the auxiliary
experiment.

## Average over residues

If \(d\le(\theta-\delta)t\), take \(\epsilon>0\) sufficiently small
depending on \(\delta\). On \(q\ge(1/2-\epsilon)t\) we have
\(q/(q+d)\ge\gamma/2+\epsilon'\) for some \(\epsilon'>0\).
By (1) of [the observation estimate](Symbolic63Horizon.md), we may
replace \(z\) by a uniform lift from depth \(q\) at a cost
\(O_{\delta,A}(t^{-A})\). Indeed the geometric word weight is at
most one and uses only the retained sum, so the errors add over at
most \(t+1\) choices of \(q\). Take one more power in the estimate.
The omitted tail of \(q\) is exponentially small.

This replacement is made **before** the auxiliary sampling of
\((y,r)\), which is a probability kernel, so there is no loss from
selecting many residues. Given \(q\) and the lower \(q\) digits of
\(z\), the auxiliary \(y\) does not use the lifted digits. With \(y\)
fixed, the lifted digits give a uniform \(r\) by (3). Thus the resulting
law is a product. The marginal law of \(C_t\) differs from the true
one by at most the errors just proved. This gives the first upper bound.

### Why there is a threshold

On \(q\ge t/3\), first approximate the auxiliary law of \(C_t\) by
lifting \(Z_q\) from depth \(h=\lfloor t^{1/4}\rfloor\) to \(q\),
using ordinary joint smoothing as recalled in
[§5 of the observation estimate](Symbolic63Horizon.md).
The error is \(O_A(t^{-A})\) by choosing the smoothing power large
enough. Each \((q,y)\) now has probability at most
\[
                         3^{h-q}2^{t-m}.
\]
The factor \(2^{t-m}\) is the conditional probability of a single y
after the lower-\(q\) residue is drawn. In the product with a uniform
\(r\), each triple therefore costs at most
\(3^{h-q-d}2^{t-m}\). The true law has support on at most \(2^m\)
triples. If \(d\ge(\theta+\delta)t\), restrict to
\(q\ge(1/2-\epsilon)t\) for sufficiently small \(\epsilon>0\).
The approximated product gives the true support there total mass at
most \(2^t3^{h-(1/2-\epsilon)t-d}=o(1)\), while the true law gives it
mass tending to one. This proves the claimed distance of two.
At \(d=\theta t+O(1)\), restricting instead to \(q\ge t/2+\sqrt t\)
gives a positive lower bound by the central limit theorem.

## A single prescribed residue

Suppose now \(m-t\ge\gamma d+\delta t\). For any \(r\) every word
occurs on that input residue either \(\lfloor2^{m-t}/3^d\rfloor\)
or \(\lceil2^{m-t}/3^d\rceil\) times, by coprimality. The word
distribution differs from the fair one by \(O(3^d2^{t-m})\).
For fixed word and \(r\), \(y\) runs through the integer progression
specified by (3) in \(J_q+Z_q\), of stride \(3^{q+d}\). This follows
also by varying \(x\) in steps of \(2^t3^d\). Replace the interval
by \(J_q\) at cost \(O(3^d2^{t-m})\), since \(Z_q<3^q\) and
the number of terms is \(2^{m-t}/3^d+O(1)\).
All errors so far are exponentially small.

Again lift \(z\) uniformly from depth \(q\) **before** sampling the
endpoint progression. For fixed \(r\) the lifted law of the residue
in (3) no longer depends on \(r\). This yields the same law for all
input residues up to \(O_{\delta,A}(t^{-A})\). Taking their true
mixture proves the result for each one. For (1) use this result
first at \(t_0=\lfloor m/(1+\gamma\theta)\rfloor\), shrinking the
margin by a fixed factor to handle both conditions, then continue
deterministically. The clocks after \(t_0\) are obtained by adding
the odd count from its exact endpoint.

## Unweighted interval averages for invariant marks

For any \(B:\mathbb N_{>0}\to\mathbb C\) with \(|B|\le1\) and
\(B(Tx)=B(x)\), write \(\langle B\rangle_J\) for its average
over the integers in \(J\). In this paragraph \(J\) may have any
real endpoints, with lower endpoint positive and length \(L\).
Averages over a specified residue below are only used for sufficiently
large \(L\). By the single-residue estimate,
\[
 \langle B\rangle_{J,\ x\equiv r\bmod3^d}
     =\langle B\rangle_J+O_A((\log L)^{-A})
             \qquad(0\le d\le (\log_2 L)/20).                      \tag{4}
\]
For general \(L\), partition the integers into blocks of
\(2^{\lfloor(3/4)\log_2 L\rfloor}\) consecutive integers, with a
short final remainder. The full blocks satisfy (1) with a fixed
margin. Their counts in each residue differ from the divided total
by less than one per block, and the relative cost of the remainder
is \(O(L^{-1/4})\) in either average. This proves (4).
The estimate also applies to any probability mixture of these
conditional laws, including the distribution with density proportional
to \(3^d\Pr(Z_d=x\bmod3^d)\) relative to the uniform input.

There is a useful recursion **without a ternary weight**. If
\(1\le t\le\tfrac12\log_2 L\) and \(Q\) is binomial \((t,1/2)\),
\[
 \langle B\rangle_J
   =\mathbb E\langle B\rangle_{3^Q2^{-t}J}+O_A(t^{-A}).               \tag{5}
\]
Indeed for each word and \(q\) the endpoint sequence is uniform
on one residue modulo \(3^q\) in \(3^q2^{-t}J+Z_q\).
There are \(2^{-t}L+O(1)\) terms, so both the fairness error for
the words and the shift error for the progressions are
\(O(2^t/L)\). Use ordinary joint smoothing for \(q\ge t/3\) from
depth \(h=\lfloor t/100\rfloor\) up to \(q\) as before.
After that lift, \(y\) is uniform up to \(O(2^t/L)\) on a specified
residue modulo \(3^h\) in \(3^q2^{-t}J\), because the counts at
depth \(q\) differ by at most one. Remove this last restriction by
(4). The length of the output interval is at least \(L2^{-t}\),
so the constants are uniform.

For example, set
\[
     F_a(u)=\langle B\rangle_{[2^u a,\,2^u(a+1))},\qquad
     \Delta_z F(u)=F(u+z)-F(u).
\]
Then for every pair of fixed nonnegative integers \(j,k\),
\[
            \Delta_1^j\Delta_\gamma^k F_a(u)
                       =O_{j,k}(u^{-(j+k)/2})                     \tag{6}
\]
as \(u\to\infty\), uniformly over all \(a>0\).
For \(j=0,\ k>0\), take \(t=\lfloor u/3\rfloor\) in (5) and take
the \(k\) differences on the binomial kernel. Split the binomial
into \(k\) convolution factors of lengths differing by at most one.
The first difference of each has \(\ell^1\)-norm twice its largest
atom by unimodality, hence \(O_k(t^{-1/2})\). The product bound gives
(6) in this case. Comparing (5) at \(u+1\) with \(t+1\) steps to
(5) at \(u,u+\gamma\) with \(t\) steps gives
\(\Delta_1 F_a(u)=\tfrac12\Delta_\gamma F_a(u)+O_A(u^{-A})\).
Fixed further differences preserve the error bound, proving (6).

These estimates concern averaged data. In particular they do not
show that a binary invariant mark on the positive integers is constant.

## Verification boundary

[Symbolic63Horizon.lean](Symbolic63Horizon.lean) imports
[Decode.lean](../arithmetic/Decode.lean) and, through it,
[Fiber.lean](../arithmetic/Fiber.lean).

* `middle` and `num_injective` verify the integer numerator calculation
  for omitting one block and injectivity at fixed length and sum.
* `reduce_lattice` verifies the signed reduction to the planar
  congruence lattice.
* `separated` checks the obstruction to a relation at its lowest
  binary exponent, with the higher terms bundled into one remainder.
* `window` and `lift_test` check the one-sided bound for remaining in the
  homogeneous interval and the full ternary source-residue criterion
  with the offset's denominator cleared.

The six printed axiom lists use only standard Lean axioms. The counting,
probability, Diophantine and asymptotic arguments remain written.
