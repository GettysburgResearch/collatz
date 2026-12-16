# Charging an overlapping lag tensor to a longer time table

**Proposed finite theorem.** The extra dates of a Hankel table permit
one determinant estimate at **all** primes, with no exceptional residue
characteristics. This uses the row recovery idea of
[Hankel–Smith](HANKEL_SMITH.md), but replaces binary group irreducibility
by the shift operation on the actual path. The selected shifts may depend
on the place and the stage of the local recovery argument. Only the
[functional axioms][A] are used.

## 1. Statement

Take any integer sequence $x_0,\ldots,x_{N-1}$, positive odd trajectory
heights being one example. Let $r=a+b-1$ for positive lag counts a,b,
and form
$$
 C=\sum_{i<a,j<b}e_i\otimes e_j\otimes e_{i+j},\qquad
 T_{ijt}=x_{t+i+j}\quad(0\le t\le N-r)
$$
with indices starting at zero. Choose any $R\ge r$ such that the matrix
$$
 V_{t,s}=x_{t+s},\qquad 0\le s<R,\quad 0\le t\le N-R,
$$
has full column rank R over the rationals. In particular the original
r-column lag matrix also has full column rank and $H(T)=H(C)$ by
inclusion and extraction. Write $D(V)$ for the positive gcd of the
maximal minors and $c_p=v_p(D(V))$.

At any placement and every prime p, for any one local functional on
the algebraic closure at scale $\lambda$,
$$
 \boxed{0\le P_\lambda(C)-P_\lambda(T)
            \le\lambda\log p\,\frac{c_p}{R-r+1}.}             \tag{1}
$$
In particular
$$
  \sum_p\big(P_\lambda(C)-P_\lambda(T)\big)
       \le \frac{\lambda\log D(V)}{R-r+1}.                      \tag{2}
$$
One can also take expectations in (2). This bounds the **additional**
local loss above that of the bare convolution. It does not assume
the bare convolution itself has zero loss.

The possible choices of R are simultaneous. In (1) one may optimize
R separately at each prime. If the sequence is cyclic, use all N time
rows in both tensors, with indices taken modulo N, and take $R=N$
provided the full cyclic Hankel matrix is nonsingular. Then one can
replace the denominator by N. In fact the cyclic argument only needs
a set of N retained pivot labels with all N translations available.

## A shorter argument for the noncyclic estimate

Let $V_r$ denote the original $r$-column table, with all $N-r+1$ rows.
Let d be its greatest Smith order at p. Then
$$
               P_\lambda(C)-P_\lambda(T)\le\lambda d\log p
$$
by taking an integral left inverse after scaling by $p^d$. Choose a
primitive polynomial f of degree below r whose coefficient vector is
taken by $V_r$ into $p^d$ times the local integer lattice. Such a vector
is given by a Smith direction of largest order. Then
$z^h f(z)$ for $0\le h\le R-r$ all give vectors taken by V into
$p^d$ times the lattice, by truncating and shifting time. They are
linearly independent after reduction modulo p, since multiplication by
a nonzero polynomial is injective over a field. They extend to a local
integral basis. In that basis every maximal minor is divisible by
$p^{d(R-r+1)}$. Thus $c_p\ge d(R-r+1)$, proving (1) for ordinary
segments. Equivalently, the largest invariant factor of $V_r$ raised to the power $R-r+1$ divides $D(V)$.

The following tensor argument also treats the stronger cyclic
denominator N, where the full set of cyclic translates of f can be
linearly dependent modulo p.

## 2. Recovery from shifted Smith rows

Fix p and write $V$ in Smith form after output equivalence, removing
zero rows, as $\operatorname{diag}(p^{d_j})U_0$ with $U_0$ unimodular
locally and $\sum d_j=c_p$. Over the algebraic closure F of the
residue field, order the rows of $U_0$ by nondecreasing cost $d_j$
and make a triangular matrix by column pivot choices and elimination
using earlier rows. Assign the cost of each pivot row to its pivot
column k, calling it $c(k)$. These costs sum to $c_p$.

For every $0\le h\le R-r$, discard all but time rows
$h,\ldots,h+N-R$ of T. The resulting tensor is exactly
$(1,1,V E_h)C$, where $E_h e_s=e_{s+h}$.
For cyclic data with $R=N$, take all cyclic row shifts and interpret
$E_h$ modulo N. Let $q=R-r+1$ or $q=N$ in the cyclic case and put
$B=c_p/q$. For each fixed label s of C a uniform admissible h satisfies
$$
                       \mathbf E c(s+h)\le B.
$$
Indeed its q possible shifted labels are distinct.

Take the l-th tensor power and fix $\epsilon>0$. As in Hankel–Smith,
for a chosen tuple of shifts $\mathbf h$ we can obtain, up to
a single scalar $p^{\lceil l(B+\epsilon)\rceil}$, the convolution
power with last leg read by the retained rows
$$
          L E_{\mathbf h},\qquad
 L=(U_0^{\otimes l})_{\text{rows of cost }\le l(B+\epsilon)},
 \qquad E_{\mathbf h}=\bigotimes E_{h_i}.
$$
This is integral after including the scalar, by inverting just the
retained Smith diagonal. Modulo p the retained echelon rows are also
in the span of L, since clearing each row uses only rows no more costly.

## 3. Recovering all columns with few choices of shifts

Take any coordinate subset J of the $r^l$ monomial strings. Under
independent uniform shifts the expected total pivot cost of a shifted
string in J is at most $lB$. Averaging and Markov give a single tuple of
shifts for which at least the fraction $\epsilon/(B+\epsilon)$ of
these labels have cost at most $l(B+\epsilon)$. The corresponding
echelon rows on the shifted labels form a triangular submatrix with
nonzero diagonal. Therefore $L E_{\mathbf h}$ has at least this fraction
of full rank on the coordinate space spanned by J.

Now let W be **any** subspace on these labels. Separate diagonal scalings
of the two input monomial bases by $z^i,z^j$ implement $z^{i+j}$ on
the output before the readout. In the l-th power assign successive
powers of r as the exponents of these scalings, obtaining distinct
integer weights on all strings for $r>1$. For $r=1$ no scaling is
necessary. In echelon basis for W in the order of these weights, after
scaling, divide each basis vector by its leading power. The limit at
$z=0$ is the coordinate space of its pivots. The divisions here just
describe a limit of spaces over F. On that coordinate space choose
shifts by the preceding paragraph. The same restricted pairing rank
or higher then holds for some $z\in F^\times$ on the scaled original W,
since a nonzero minor at the limit is not the zero polynomial. The
actual scalings in the local recovery are lifts of these **nonzero**
field elements and are units.

Iterate this construction on the common annihilator of all rows so far.
It shrinks by the indicated fixed fraction per step. Thus
$O_{B,\epsilon}(1+l\log r)$ choices of shifts and scalings give stacked
rows with full column rank modulo p and hence an integral left inverse.
Sum the corresponding copies by direct sum, folding the inputs and
stacking the output, then apply this left inverse. This recovers
$p^{\lceil l(B+\epsilon)\rceil} C^{\otimes l}$ from copies of
$T^{\otimes l}$. The price overhead of this many copies is $o(l)$
at fixed width. Dividing by l and sending $\epsilon$ to zero proves
(1). The lower bound is by the integral original lag matrix.

## 4. Scale and limitations

In particular Hadamard's inequality gives
$$
         \frac{\log D(V)}{R-r+1}\le
         \frac{R}{R-r+1}\big(\log\max_t|x_t|+\tfrac12\log R\big).
$$
For $r=o(R)$ this has leading coefficient $1+o(1)$, at every residue
characteristic together. For a cyclic sequence with the required rank
the cyclic coefficient is exactly one. A unimodular maximal minor forces
zero additional loss even if the original narrow table has substantial
height.

A proof using this estimate must still address which long Hankel matrices
actually have full rank and the size of their common minor divisor.
No assumption of distinct or random entries was used.

[A]: https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L158-L240
