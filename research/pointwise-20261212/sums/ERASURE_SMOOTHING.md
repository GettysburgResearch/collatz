# Additive smoothing of the low residues at several dates

**PROPOSED written theorem.** Even for disconnected observations of the
low bits that drive the shortcut map, a fixed number of independent
samples gives nearly the full min-entropy exponent after addition. The
number of samples is logarithmic in the reciprocal exponent loss.
This combines [Fourier restriction](../rotation/RESTRICTION.md) and
[Erasure projections](ERASURE_PROJECTIONS.md). For observations in a
window of length at most the binary height, §4 gives a separate
argument allowing a growing number of cuts without the Subspace
Theorem. The [Lean file](ErasureSmoothing.lean) checks finite counting
and transfer lemmas.

## 1. Low binary residues

Write \(T(2z)=z,\ T(2z+1)=3z+2\). All logarithms in height exponents
are binary. Let \(X=2^L\to\infty\), fix \(\eta>0\), and take \(P\ge X^\eta\)
consecutive launches on a positive shortcut trajectory, including in
our height hypothesis the following N steps from each launch. Require
all these states to be \(X^{1+o(1)}\) uniformly. The states can repeat.
Use \(N=O(L)\).

Take a fixed number of disjoint intervals of shortcut dates
\([t_j,t_j+m_j)\subset[0,N)\) with integer endpoints. At a launch i
write \(Y_i(t)=T^t(Y_i(0))\). Use the vector
\[
       U_i=\big(Y_i(t_j)\bmod 2^{m_j}\big)_j,
       \qquad D=\sum_j m_j .
\]
Each coordinate for one launch is equivalent to the parity word on
its interval, by the parity bijection. Addition here is **in the
residue groups**, with binary carries.

For \(0<\epsilon<1/4\) use the least even integer r at least
\(C_\eta\log(2/\epsilon)\), with \(C_\eta\) sufficiently large. For
independent uniform launches \(I_1,\ldots,I_r\) and any odd integer
coefficients \(h_1,\ldots,h_r\),
\[
 \boxed{\displaystyle
   \max_z\Pr\!\left(\sum_{k=1}^r h_k U_{I_k}=z\right)
      \le X^{\epsilon+o(1)} 2^{-\min(D,L)}.}                       \tag{1}
\]
The bound remains valid with additional independent terms. In
particular for \(D\le L\) and any number of independent summands tending
to infinity with L, the min-entropy of the sum is \(D-o(L)\) if at
least a diverging number of coefficients are odd. Indeed use (1) at
each fixed \(\epsilon\) and condition on the other summands.

The samples may come from different such paths, using the same
intervals. For arbitrary independent laws \((p_{ki})_{0\le i<P_k}\)
on their launch indices, multiply the right side by
\[
                        \prod_{k=1}^r(P_k\sum_i p_{ki}^2)^{1/2}.   \tag{2}
\]
For example, take a subset A of launch indices on one path and let
\(B=\{U_i:i\in A\}\). Applying (1)–(2) to uniform draws on A yields
\[
        |A|/P\le\big(|rB|\,X^{\epsilon+o(1)}
                             2^{-\min(D,L)}\big)^{2/r}.             \tag{3}
\]
Here \(rB\) denotes repeated addition. This applies to a fiber of a
single value of U as well as to a collection of values with small
sumset. No arithmetic progression in an iterated sumset is needed.

## 2. Simultaneous binary, ternary and real observations

For a fixed partition \(0=t_0<\cdots<t_J=N\) write
\(Y_j=Y_i(t_j)\), \(\ell_j=t_j-t_{j-1}\) and
\[
  2^{\ell_j}Y_j=3^{q_j}Y_{j-1}+C_j,
\]
where \(q_j\) counts odd departures. For each j observe all of
\[
  Y_{j-1}\bmod 2^{a_j},\quad Y_j\bmod 3^{b_j},\quad
  \left\lfloor C_j/2^{\ell_j-c_j}\right\rfloor .
\]
Allow also \(Y_0\bmod 3^{b_*}\) and \(Y_J\bmod 2^{a_*}\).
The bit counts are nonnegative integers of size \(O(L)\), with
\(a_j,c_j\le\ell_j\) and \(\gamma b_j\le\ell_j\),
\(\gamma=\log_2 3\). Zero counts for the modular observations give
trivial groups. One may omit the integer observation when \(c_j=0\).
Use
\[
      D=a_*+\gamma b_*+
            \sum_{j=1}^J \min\{\ell_j,a_j+\gamma b_j+c_j\} .        \tag{4}
\]
For this U, (1)–(3) continue to hold, with nonzero coefficients
coprime to all the moduli. The integer coordinates are added in
\(\mathbb Z\). Refining a partition to include the starts and ends
of the desired intervals recovers §1.

## 3. Proof by a weighted moment

Let G be the product of the indicated groups, and use normalized
measure on its dual, a product of circles and finite groups. On one
path partition the launch indices as in Erasure projections with
coefficient budget \(2r\). There are \(2^{o(L)}\) classes. For one
class A and nonnegative weights \(w_i\) set
\[
             F_A(\chi)=\sum_{i\in A} w_i\chi(U_i).
\]
The integral of \(|F_A|^r\) is the total product weight of ordered
r-tuples in A with balanced sum of U equal to zero, using signs
\(+1\) on the first half and \(-1\) on the second. Denote the
corresponding signed sum of the initial heights by d.

For two such tuples take the difference of their signed sums, denoted
by \(\Delta\). This is a balanced combination of cost at most \(2r\).
For every block,
\[
  2^{a_j}3^{\min(b_j,q_j)}\mid\Delta C_j,\qquad
          |\Delta C_j|\le 2^{\ell_j-c_j+o(L)}.
\]
The divisibility follows from the block equation with common \(q_j\).
The size bound follows by subtracting the observed floors and using
the rounding errors. For omitted integer coordinates it is the basic
size bound from Erasure projections. We have
\(\gamma q_j=\ell_j+o(L)\). Also \(3^{b_*}\mid\Delta Y_0\) and
\(2^{a_*}\mid\Delta Y_J\). By inequality (1) there, distinct values
of d differ by at least \(2^{D-o(L)}\). All values lie in an interval
of length \(X^{1+o(1)}\). Consequently they take at most
\[
                        X^{1+o(1)}2^{-\min(D,L)}                    \tag{5}
\]
values. In applying the spacing bound one can translate the whole
interval to nonnegative integers and round the gap down, with a
minimum gap of one.

For any particular d the total product weight is at most the weight
of **all** tuples on A with signed initial sum d. Fourier inversion
and the floor version of Fourier restriction bound this by
\[
          X^{-1+\epsilon+o(1)}(P\sum_{i\in A}w_i^2)^{r/2} .          \tag{6}
\]
Use zero weights outside A and the common floor \(S=X^{1+o(1)}\)
provided by the segment, reducing the length exponent to \(\eta/2\)
if necessary. Multiplying (5) and (6) gives the desired moment bound
on A. Taking r-th roots and using the triangle inequality over the
classes proves
\[
  \int\left|\sum_i w_i\chi(U_i)\right|^r\,d\chi
    \le X^{\epsilon+o(1)}2^{-\min(D,L)}(P\sum_i w_i^2)^{r/2}.         \tag{7}
\]
Complex weights are allowed by bounding the expanded integral by
that with absolute weights. For (1)–(2) use Fourier inversion and
Hölder on the product of r transforms. The stated coefficient
condition preserves the dual measure in each factor. The independent
samples need no common class and need no common sequence of odd
counts.

## 4. A growing number of observed intervals

For \(N\le L\) the same conclusions hold for partitions with
\(J=o(L)\) when all heights lie in \([cX,CX]\) for fixed positive c,C
and the endpoint supplements \(a_*,b_*\) are zero. More generally
allow \(X^{1+o(1)}\) heights provided that uniformly on launches
\[
  \sum_{j=1}^J \max_{t_{j-1}\le t\le t_j}
     |\log_2(Y_j/Y_i(t))|=o(L).                                    \tag{8}
\]
There is no need to apply the Subspace Theorem in growing dimension.
Group launches just by their counts. The number of count vectors is
at most \(\prod_j(1+\ell_j)\le(1+N/J)^J=2^{o(L)}\).

Within a class, let \(\bar C_j\) be the signed sum of the carries in a
balanced tuple counted by the moment. It has the divisibility and
size restrictions used on \(\Delta C_j\) in §3, now for the one
tuple. The errors still total \(o(L)\), as follows. On a block of a
single launch put \(h_j\) equal to the j-th maximum in (8).
Multiplying the updates gives
\[
  |\gamma q_j-\ell_j|\le h_j+O(\ell_j X^{-1+o(1)}),\qquad
             C_j\le \ell_j 2^{\ell_j+h_j}.
\]
The second inequality follows by bounding every suffix multiplicative
factor by the corresponding ratio of ending and starting states.
Thus the total cost of replacing \(b_j\) by \(\min(q_j,b_j)\) is
\(o(L)\). For observed integer coordinates use the rounding error
\(r 2^{\ell_j-c_j}\) on \(|\bar C_j|\). On the remaining coordinates
use the last display with the maximum of \(h_j\) over the r launches
of the tuple. The sum of these maxima is \(o(L)\). To count without
fixing the tuple, include the ceilings of those maxima in the record.
Their sum is bounded by a uniform \(o(L)\), giving at most \(2^{o(L)}\)
records by stars and bars. Also
\(\sum_j\log(1+r\ell_j)=o(L)\) by concavity.

Counting the allowable multiples in the resulting intervals gives at
most \(2^{N-D+o(L)}\) vectors \((\bar C_j)_j\), using (4) and counting
zero as an option in every coordinate. With one vector fixed, the
initial signed sums d lie in one class modulo \(2^N\). Indeed two
solutions have the same signed carries, so their difference propagates
by just the odd multipliers and binary divisions. This gives (5) and
finishes the proof by (6)–(7).

For low binary observations alone there is another useful finite
count. Suppose on a class each launch satisfies
\(Y_i(t_j)=A_j Y_i(0)/2^{t_j}+E_{ij}\) with fixed positive odd
\(A_j\) and \(|E_{ij}|\le R_j\). For signed tuples and a prescribed
sum of observations, \(\lfloor A_jd/2^{t_j}\rfloor\bmod 2^{m_j}\)
has at most \(2\lceil rR_j\rceil+2\) possibilities. If the initial
signed sums d lie in an interval of \(2^H\) consecutive integers,
\(H\ge N\), then their number is bounded by
\[
       2^{H-D}\prod_j \min(2^{m_j},2\lceil rR_j\rceil+2).
\]
Translate the interval to start at zero, retaining the shift as a
fixed offset in the observation before taking the floor. A translated
integer head x then has \(\lfloor A_j x/2^{t_j}\rfloor\) within a
fixed translated interval of length \(2rR_j+1\) modulo \(2^{m_j}\).
Lift the binary digits in increasing order, treating the unobserved
gaps as full alphabets. Given the lower \(t_j\) bits, multiplication
by \(A_j\) acts bijectively on the next \(m_j\) bits up to a fixed
addition. This argument applies to signed coefficients of total
absolute size r as well.

## Verification and limit

Run \(\texttt{lean -DwarningAsError=true ErasureSmoothing.lean}\) with
Lean 4.36.0 and Mathlib. The finite lemmas are `spaced` for (5),
`transfer` for multiplying a count by the weight per initial sum,
`common_carries` for the congruence in §4, and `lift_count` for the
last count with arbitrary radices and invertible slopes. Their axiom
lists are contained in `propext`, `Classical.choice`, `Quot.sound`.

For one sample the critical parity words themselves occupy a sparse
subset of the low residues. The theorem constrains their repeated
sums. Their one-sample sparsity is compatible with (1), so this does
not rule out a long critical segment or an isolated escape.
