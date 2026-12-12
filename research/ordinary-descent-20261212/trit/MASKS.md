# Inverse words joining prescribed residues at linear precision

**Proposed written theorem.** This note uses [LIFTS](LIFTS.md),
including its stated two-logarithm input. It strengthens the
elementary [STEERING](STEERING.md) when the modulus grows.
All gap words here use integral divisions and end in an odd
integer when begun at a positive odd integer. Intermediate
states are ternary units. The last state may be a multiple
of three.

There is an absolute \(\delta>0\) such that for every
sufficiently large n the following hold. Put
\[
             s=\lfloor n/2\rfloor,\quad
             H=230n+s+1,\quad q=3n+1 .
\]
For **every** positive odd y prime to three, every odd
\(d\le e^{\delta n}\), and every residue u modulo d, there
is a q-gap inverse word of cost H from y to an integer
\(x\equiv u\bmod d\). This includes arbitrary ternary
precision up to a small constant times n. Both the number
of gaps and their sum are fixed in advance. Every gap is at most
**210**, independently of n and d. See
[LOGARITHMIC](LOGARITHMIC.md) for the earlier logarithmic
routing result of PR215. The constants
are chosen for a proof of existence, without optimization.

We give an explicit finite family with asymptotically uniform
counts. The relative error is \(O_D(n^{-D})\) at any fixed
power D on possibly decreasing \(\delta=\delta(D)>0\).

## 1. Three positions per block

Write \(Q=27\). We choose n blocks (the first in time is
the outermost). Each block has clock l equal to 230 or 231,
and exactly s clocks equal 231. It has three ones, at
positions \(l-E_1,l-E_2,l-E_3\), where
\[
 E_3=2a,\qquad E_2=54+6b,\qquad
 E_1=211+h,\qquad 0\le a,b<Q,\quad h=0,1 .
\]
These are ordered since \(E_3\le52\) and \(E_2\le210\).
In the outermost block only, replace the last rule for
\(E_1\) by a single fixed choice in \([211,228]\), specified
below. After all the blocks append one final one of duration
one. The clock through this final odd arrival is exactly H,
including all earlier trailing zeros. The gaps within a block
are at most 174 and 210, respectively. Between blocks the
gap is at most 52+20, and the last gap is at most 53.

With the numerator convention of [INVERSE](INVERSE.md),
the intercept digit of a block is
\[
 \begin{aligned}
     D_i&=2^{E_1}+3\cdot 2^{E_2}+9\cdot 2^{E_3}\\
        &=2^{E_1}+3\cdot2^{54}+9+Q(A_a+B_b),\\
     A_a&=(4^a-1)/3,\qquad B_b=2^{54}(64^b-1)/9 .
 \end{aligned}
\]
Each of the two lists A and B separately is a complete
residue system modulo Q. Indeed
\(v_3(4^j-1)=1+v_3(j)\) and
\(v_3(64^j-1)=2+v_3(j)\) for \(j\ge1\).
This follows by cubing and the geometric sum for an
exponent prime to three.

Index the blocks **in reverse order**, \(1,\ldots,n\), so
block n is the outermost. Write
\(S_i=\sum_{j=1}^i l_j,\ S_0=0\) and
\[
                   Z=\sum_{i=1}^n Q^{n-i}2^{S_{i-1}}D_i.
\]
The entire word has numerator \(2Z+Q^n\). Its output is
\[
                        x=\frac{2^H y-2Z-Q^n}{3Q^n}.
\]
Thus, with \(p=3d\), we require
\[
       Z\equiv z=2^{-1}(2^H y-Q^n-3Q^n u)\pmod{p Q^n}.          \tag{1}
\]
As in STEERING, this final congruence ensures integrality
throughout. Modulo Q, Z has only the contribution
\(2^{S_{n-1}}D_n\). Fix the last clock \(l_n=230\) and
use the resulting deterministic value \(S_{n-1}=H-1-230\).
Choose \(E_1\) of block n so that
\[
       2^{E_1}\equiv 2^{-S_{n-1}}z-3\cdot2^{54}-9 \pmod Q.
\]
The right side is a unit, so the 18 available exponents
suffice. This fixes the low residue of Z modulo Q.
All choices in the other blocks are free, subject to the clock sum.

## 2. Fourier expansion conditional on the clocks

Choose all remaining clocks uniformly with exactly s of
them equal to 231. Independently, choose all the parameters
a, b and the available h independently uniformly. Then
\[
                 \Pr(Z=z\bmod pQ^n)
                  =\frac{1+O_D(n^{-D})}{pQ^{n-1}} .             \tag{2}
\]
The count with multiplicities is thus (2) times
\(\binom{n-1}{s}Q^{2n}2^{n-1}\). We use existence alone
and need no parsing assertion for this count.

To prove (2), put \(e(t)=\exp(2\pi i t)\) and
\[
     F(t)=Q^{-1}\sum_a e(A_a t),\qquad
     J(t)=Q^{-1}\sum_b e(B_b t).
\]
For a Fourier index \(v\bmod p Q^n\), define
\[
               t_i=2^{S_{i-1}}v/(p Q^{i-1})\pmod 1 .
\]
Each \(Q t_{i+1}=2^{l_i}t_i\) modulo one. Given the
clocks, the absolute characteristic function at v is
\[
       \prod_{i=1}^n |F(t_i)J(t_i)|
       \prod_{i=1}^{n-1}
               |\cos(\pi\, 2^{211} t_i/Q)| .                   \tag{3}
\]
In the cosines one uses the **unreduced** rational expression
for \(t_i\) before division by Q. In particular the factor
is bounded above by a fixed \(e^{-\xi}<1\) whenever
\(\|2^{211}t_i\|>c\), since
\(\|Qz\|\le Q\|z\|\). We may ignore the lack of a cosine
at i equal to n at cost at most \(e^\xi\).

If \(p\mid v\), the first phase \(t_1\) vanishes.
At the first nonzero phase one has a nonzero multiple
of \(1/Q\), annihilated by F. Thus only \(v\equiv0\)
modulo \(p Q^{n-1}\) contribute among these indices. The
Q such indices each contribute exactly one to the sum
for \(Z-z\), by its compatibility modulo Q.

## 3. The absolute sum over all remaining frequencies

For every t the Q lifts \(t'\) satisfying
\(Qt'=2^{l_i}t\bmod1\) obey
\[
           \sum_{t'} |F(t')|^2=\sum_{t'} |J(t')|^2=1 .
\]
This is orthogonality on the Q equally spaced points and
the separate complete residue systems. Hence the weights
\(|F(t')J(t')|\) of the lifts have sum at most one by
Cauchy–Schwarz.

For any fixed clocks and initial \(t_1=v/p\bmod1\), the
indices \(v\bmod pQ^{n-1}\) lifting that numerator modulo
p correspond bijectively to the choices of successive lifts
in (3). Indeed at the i-th lift one adds a multiple of
\(pQ^{i-1}\) to v, giving exactly all Q lifts because
\(2^{S_i}\) is a unit modulo Q. Passing to the full Fourier
modulus gives at most the extra factor Q in the absolute
bound, since we have already bounded the cosines using only
the reduced \(t_i\).

Use the centered phase \(x_i=2^{211} t_i\bmod1\). The
lifts are still in bijection by this multiplication since
Q is odd. For small \(x_i\), the lifts of \(t_i\) at
the next date are precisely
\[
           t'=(2^{l_i-211}x_i+j)/Q\bmod1,\quad 0\le j<Q.
\]
At \(j=0\) this gives the zero-carry lift for \(x_{i+1}\)
when \(|x_i|\le c\) as in LIFTS with \(L=230\). At every
other j, F and J both vanish at \(j/Q\). Being finite
trigonometric sums, each is \(O(|x_i|)\) at the indicated
point, with an absolute, possibly very large constant.
Thus the lift weights satisfy LIFTS (2). There is a
well-defined adapted rule since we keep \(t_i\) along
with \(x_i\) in the history. The initial \(x_1\) runs
over all nonzero fractions modulo p as \(v\bmod p\) runs
over the nonzero residues.

Remove the clock-sum condition when bounding the nonnegative
absolute sum over these indices. The iid fair clocks
\(l_1,\ldots,l_{n-1}\) have the required sum with
probability \(\gg n^{-1/2}\), so the cost is \(O(\sqrt n)\).
All bounds after taking absolute values use only these
clocks, with no dependence on \(l_n\) or the outermost
choice of \(E_1\). Drop the first weight, bounded by one,
and apply LIFTS (3) with D increased by two and denominator
p. Decreasing \(\delta\) absorbs its factor 3 relative to d.
This bounds the total contribution in absolute value by
\(O_D(Qn^{-D})\). Fourier inversion gives (2).

The argument used only that \(2^{211}\) is invertible on
the initial odd modulus and that both displacement lists
are complete modulo Q. It permits divisibility of d by
arbitrarily high powers of three in the asserted range.


## Formal scope

[Masks.lean](Masks.lean) verifies both complete residue lists by
kernel reduction. It also checks the order of positions, the
intercept decomposition, the outer unit choice and the passage
from the last congruence to the prescribed output.
[LiftGrid.lean](LiftGrid.lean) checks that adjacent small phases
force a zero carry, and that equal compressed edge data on a
sufficiently expanding interval identify the initial numerator.
The Fourier estimates, probabilistic bounds and time-scale
selection are written arguments.
