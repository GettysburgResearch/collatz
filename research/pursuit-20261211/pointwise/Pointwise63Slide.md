# Every word recurs within bounded distance of every fixed bit position

**PROPOSED theorem for any escaping positive Collatz trajectory.**
Number binary digits from position zero at the least significant end.
For every nonempty binary word \(W\) there is a finite integer \(C\)
such that for **every** integer \(A\ge0\), infinitely many odd
states contain \(W\) with all its bits in \([A,A+C]\), read from
high to low.

The width is fixed before choosing the bit position. It may depend
on the trajectory. When the numbers of halvings between successive
odd states are unbounded, an explicit width depending only on
\(|W|\) suffices. For that case the complete statement from the
positive odd-state equations is checked in
[Pointwise63Slide.lean](Pointwise63Slide.lean). In the bounded case,
the arithmetic transfer is checked conditional on a finite rounding
test, and the test is proved in writing.

A finite list of words can be requested on the same odd state by
concatenating them. The theorem does not prescribe the exact position
inside the band, give positive limiting frequency for arbitrary words,
or prove convergence. For adjacent ones a separate argument gives
a positive lower proportion in 56 positions, see
[Pointwise63Sparse.md](Pointwise63Sparse.md). The present theorem
rules out the unbounded-width alternative studied in
[Pointwise63Limits.md](Pointwise63Limits.md), without assumptions
on negative cycles or entropy.

## 1. Parameters and the odd-state equations

Write \(x_i\) for successive positive odd states, with
\[
             2^{e_i}x_{i+1}=3x_i+1,\qquad e_i\ge1.
\]
Call \(e_i\) the number of halvings. Write \(H(i,n)\) for the
sum of the \(n\) successive \(e\)'s starting at \(i\), with
\(H(i,0)=0\). The integer represented by \(W\) is \(w\), including
any leading zeros via its length \(l\). For the explicit bound take
\[
 n=l+1,\quad F=2\cdot3^n,\quad U=F+l+2(n+1)+1,\quad
 Q=A+F+l+2n,\quad B=A+F+l+2n+(n+1)U .                         \tag{1}
\]
The same argument works with any \(n\) satisfying
\(3^{n+1}\ge4\cdot 2^l\). These choices prioritize a short
integer proof rather than minimizing the width.

## 2. Crossing a fixed level forces a word

Take \(n+1\) consecutive odd departures from \(x=x_i\) to
\(y=x_{i+n+1}\). Write
\[
                p=H(i,n),\qquad s=p+e_{i+n}.
\]
We claim that the three inequalities
\[
         p+U\le B+1,\qquad e_{i+n}\ge U,\qquad s\ge Q           \tag{2}
\]
force an occurrence of \(W\) in \([A,B]\) at the **initial**
odd state \(x_i\).

The affine equation gives
\[
      2^s y=3^{n+1} x+C_0,\qquad 0<C_0\le2^p3^{n+1}.
\]
Indeed the offset is
\(\sum_{j=0}^{n}2^{H(i,j)}3^{n-j}\), and all the exponents
\(H(i,j)\) are at most \(p\). Also \(3\nmid y\) by the last
odd departure. Put \(k=\min(s,B+1)\). Then \(k\ge Q\) and
\(k-p\ge U\), so
\[
         \frac{x}{2^k}=\frac{2^{s-k} y}{3^{n+1}}
                     -\frac{C_0}{2^k3^{n+1}}.                    \tag{3}
\]
The rational numerator on the right is prime to three.

Multiplication by two runs through all units modulo \(V=3^{n+1}\)
in \(F\) steps. To see this by induction, one has
\(2^{2\cdot3^j}=1+3^{j+1}u_j\), \(u_j\equiv1\pmod3\), by
successive cubing starting at \(4=1+3\). Given agreement at
precision \(3^{j+1}\), applying this multiplier zero, one, or
two more times adjusts the next ternary digit through all three
possibilities, since the current residue is a unit. The base
modulo three is immediate.

The open interval
\((Vw/2^l,V(w+1)/2^l)\) contains a unit integer \(z\), since its
length is at least four. Some \(j<F\) doublings of the main term
in (3) therefore give fractional part \(z/V\). This point has
distance at least \(1/(2^l V)\) from either endpoint of the binary
word interval. The error after doubling is smaller than this,
because
\[
                  2^{j+l} C_0 < 2^k
\]
by \(k-p\ge U\) and \(3^{n+1}\le 2^{2(n+1)}\).
Thus \(\{x/2^{k-j}\}\) lies in the word interval. The positions
from \(k-j-1\) down to \(k-j-l\) lie in \([A,B]\), proving the
claim. In particular this test locates the word on an actual
integer, without averaging over any orbit law.

## 3. A missed band bounds all later halving counts

Suppose the band has no occurrence from some odd index \(N\)
onwards. There exists \(i\ge N\) with \(H(i,n)\le2n\):
otherwise \(2^{H(i,n)}x_{i+n}\le 4^n x_i\) would give an infinite
strict descent in the positive integers. Begin with such an index.
Whenever
\[
                       H(i,n)\le Q+nU,
\]
the first inequality in (2) holds by (1). Consequently
\[
             e_{i+n}\ge U\quad\Longrightarrow\quad
                              H(i,n+1)<Q.                       \tag{4}
\]
In this case even the enlarged window is small. In the other
case the added count costs less than \(U\).

For a precise induction maintain that **every suffix** of length
\(r\le n\) of the current \(n\)-term window has sum at most
\(Q+rU\). This holds initially because the whole sum is at most
\(2n\le Q\). Under (4) all new suffixes have sum less than \(Q\).
Otherwise the new suffix of length \(r+1\) consists of the previous
suffix of length \(r\) and one added count below \(U\). This
proves the invariant for all later windows. It follows that every
sufficiently late \(e_i\) is smaller than \(Q+U\).
Unbounded counts contradict that conclusion, proving recurrence
with the explicit width (1).

## 4. The bounded case

Suppose now \(e_i\le E\) for a fixed finite \(E\).
We give the uniform-in-position argument separately since it has
a different dependence on the trajectory.

Use the finite circle test of Section 1 of
[Pointwise63Window.md](Pointwise63Window.md), including the proof
there of the needed topological theorem of
[Furstenberg](https://doi.org/10.1007/BF01692494).
The window identity and prior work, in particular
[tame_orbits, Paper 170](https://rstation.ai/problems/collatz/papers/170),
are credited there. Let \(D,c,M,\rho\) denote the test constants.
For each sufficiently large \(A\) set
\[
          a=A+ME+M+l,\qquad b=a+d,\qquad B=b+c,
\]
where \(d\) is a fixed integer so large that
\[
                  D+(3+2^E)2^a<2^b .                           \tag{5}
\]
For example it suffices to take \(2^d>D+3+2^E\).

If all odd dates from an index onward miss \([A,B]\), then at
each such date with sufficiently large \(x\) there is a positive
integer \(V\) with
\[
                         |D x-2^b V|\le2^a .                   \tag{6}
\]
For clarity, apply the circle test at \(x/2^{k+c}\) for each
\(a\le k\le b\). For every \(j\le M\) the next odd input
after exactly \(j\) odd departures is at an offset
\(s\le ME\). Its fraction at cut \(k+c-i-s\) differs from
\(2^i3^j x/2^{k+c}\) on the circle by at most
\(2^{i+s-k-c}3^j\), for each \(i\le M\), by the affine formula.
This is less than \(\rho\) for all sufficiently large \(A\).
The tested positions are in \([A,B]\). In the absence of any
hit the finite test forces \(\|D x/2^k\|<1/8\) at every such
cut. The nearest integers double from one cut to the next lower
one, yielding (6) as in the window note. Positivity of \(V\)
holds for all sufficiently large \(x\).

On an escape all sufficiently late states are this large. For
successive odd dates with count \(e\le E\) and high multiples
\(V,V'\), substitution into the odd-state equation gives
\[
       2^b|2^e V'-3V|\le D+(3+2^E)2^a<2^b .
\]
Consequently \(2^e V'=3V\). Iterating would make the first
positive high multiple divisible by every power of two. This
contradiction proves recurrence for every sufficiently large \(A\)
with fixed \(B-A\). If the argument starts working at \(A_0\),
increase the width by \(A_0\) to cover all smaller positions as
well, by including the band starting at \(A_0\).

## Verification boundary

[Pointwise63Slide.lean](Pointwise63Slide.lean) uses Std only.
The declarations `unit_grid`, `crossing`, `trapped` and
`unbounded_recurrence` check Sections 1–3. In particular the only
trajectory premises in the unbounded branch are the positive odd
equations and unboundedness of the counts on each tail.
The bounded branch is covered by `bounded_recurrence_of_rounding`
from the explicit premise (6) under avoidance, with the separation
(5). Establishing (6) from the finite circle test remains a written
step. The file was checked in Lean 4.36.0 with warnings as errors,
and the five axiom reports use only standard Lean axioms.
