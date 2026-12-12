# A local fourth moment for the full calendar alphabet

**PROPOSED written theorem with kernel-checked local counts.**
In [SPREAD](../arithmetic/SPREAD.md) the launches supply a distribution
on a product alphabet. Here we study the **uniform** distribution on
that full alphabet. It remains useful even when the actual distribution
is arbitrarily far from uniform. An application with one actual
launch is given at the end.

Write \(\gamma=\log_2 3\) and take
\[
 q=\lfloor 2.481\log_3 P\rfloor,\qquad Q=3^q,\qquad
 T=\lfloor P^{0.519}\rfloor,\qquad K=\lfloor Q/(4096T)\rfloor.
\]
We let P tend to infinity. On q consecutive dates take a calendar
of windings \(b_i\in\{1,2\}\) as in SPREAD. We only need the
bound \(\left|\sum_{i\in J} b_i-\gamma |J|\right|\le 1+o(1)\)
for each interval J, uniformly. This follows there from the phase
equations for the positive odd map
\(x\mapsto(3x+1)/2^{v_2(3x+1)}\).

Mark \(o(q)\) arbitrary dates. On unmarked dates use bits \(w_i\).
Join adjacent unmarked dates \((i,i+1)\) whenever \(b_i=1\) into
a triangle letter with alphabet \(00,01,11\). These pairs are disjoint.
All other unmarked bits are independent singleton letters. Use
\(w_i=0\) on marked dates, since adding any fixed translation to
the resulting residue does not change Fourier magnitudes.

Sample all letters independently and uniformly and define Y modulo Q by
\[
  2^{B_q}Y\equiv \sum_{i=0}^{q-1} 3^{q-1-i}2^{B_i} w_i\pmod Q,
                 \qquad B_i=\sum_{l<i}b_l.
\]
Let \(U(k)=\mathbb E\exp(2\pi i kY/Q)\) and
\[
 D=\prod_{\text{letters }A}\frac{2|A|-1}{|A|^3}
   =Q^{-\rho+o(1)},\qquad
 \rho=\frac{(2\gamma-3)\log_2(8/3)+(2-\gamma)\log_2(27/5)}{\gamma}.
\]
The count of ordered equal differences on one alphabet gives each
factor. We prove
\[
 \boxed{\quad \sum_{k\in J}|U(k)|^4 \le K D P^{0.120}\quad}          \tag{1}
\]
eventually for any interval J of at most \(10K\) consecutive integers.
A fixed constant in place of ten makes no difference. The complete
period has sum \(QD\), which is larger by a factor of order
\(P^{0.399}\) than the upper bound in (1). The estimate makes no
claim about one exceptionally weighted subset of frequencies within J.

## Four independent words and reverse carries

Use signs \((+,+,-,-)\) on four independent copies of each variable.
Put
\[
   W(v)=D^{-1}\Pr(Y_1+Y_2-Y_3-Y_4\equiv v\bmod Q).
\]
We will bound this nonnegative function on **any** interval V of length
\(O(T)\) by
\[
                   \sum_{v\in V}W(v)\le P^{0.1199}                 \tag{2}
\]
for sufficiently large P. The slightly tighter exponent will absorb
fixed constants on passing to (1).

For one singleton let d be the signed sum of its four bits. Its
unnormalized counts, from \(-2\) to 2, are \(1,4,6,4,1\).
For a triangle the individual carries \(3w_i+2w_{i+1}\) are
\(0,2,5\). The signed sum d of four of those carries has counts
from \(-10\) to 10 given by
\[
 (1,0,2,2,1,8,1,8,8,2,15,2,8,8,1,8,1,2,2,0,1).
\]
Divide each table by its central count, 6 or 15. These are exactly
the weights used for W, since the original quadruple probabilities
have also been divided by the corresponding factor of D. Only
\(d=0\) has residue zero modulo three or nine, respectively.
A marked bit has only \(d=0\), of weight one. In particular
\(W(0)=1\), by successive decoding, which also proves the asserted
complete-period sum by Fourier inversion.

Read the dates from last to first. From an input integer n at the
right end of a letter of length l and winding sum b, the next integer
is
\[
                         n'=(2^b n-d)/3^l.                         \tag{3}
\]
Keep exactly the choices making this integral. Starting at \(n=v\)
the weighted sum over all choices through all q dates is W(v).
This follows by clearing the powers of two and reducing successively
modulo the indicated powers of three. No other condition is imposed
on the final integer.

## Two block lengths

For a block of letters of total length L define \(W_B(n)\) to be
the total weight of all its paths starting at n with no further
restriction. It depends only on \(n\bmod 3^L\), by (3). Use S for
an unmarked singleton of winding two, and R for a triangle, which
has total winding three. We use blocks in reverse order
\[
                         SRR,\qquad SRRR.
\]
All but \(o(q)\) dates can be so partitioned. Indeed the calendar
contains none of \(11,222,22122,1212121\), by the interval bound
at lengths \(2,3,5,7\). Hence a singleton two between triangles is
followed by two or three triangles before the next singleton two.
The same holds in reverse letter order. Marked positions and end
cuts affect only boundedly many dates per cut. Use the remaining
letters individually, and count marked dates as their own blocks.
The numbers of the two indicated block types are
\[
             (7\gamma-11)q+o(q),\qquad (8-5\gamma)q+o(q)           \tag{4}
\]
respectively. This uses their lengths 5 and 7 and a total of
\((2\gamma-3)q+o(q)\) singleton twos.

Write \(S_j(B)=\sum_{r\bmod 3^L} W_B(r)^j\). The local estimates are
\[
 \big(S_4(B) S_5(B)^3\big)^{1/19}
        <\begin{cases}
             3^{254/1000} & B=SRR,\\
             3^{321/1000} & B=SRRR.
           \end{cases}                                             \tag{5}
\]
Here are the integer sums before division by \((6\cdot 15^k)^j\)
for a block with k triangles.

| k | Fourth | Fifth |
|---|---:|---:|
| 2 | 18905924662802 | 14646700625827386 |
| 3 | 1602750132868123262 | 14979719941659145285146 |

[Direct63Mask.lean](Direct63Mask.lean) checks the raw tables, the
integer sums and the cleared power comparisons using kernel reduction.
In the recurrence, the shifted index for the triangle table is
\(d+10\). Before subtracting that index the numerator used in the
file is \(8n+10+2\cdot2187\). The index has to equal this numerator
modulo nine. The match cases add precisely the table weights at those
indices with the next arguments obtained by division by nine. The
singleton table uses \(4n+2+2\cdot2187\) and division by three.
The extra multiple of \(3^7\) keeps the natural-number subtractions
nonnegative and changes no residue needed by the later letters.
To replay, run `lean -DwarningAsError=true Direct63Mask.lean` with
Lean 4.36.0. The printed axiom lists of `hist`, `moments` and
`rate` are empty. The interpretation as (3) and the rest of the
argument are written mathematics.

## Projections on a cyclic interval of dates

For each block choose, for **each** residue r of its input, one
path through that block randomly with probability proportional to its
weight. All these choices are independent between blocks. If a
residue admits no path, stop on that input and assign weight zero
to its entire run. For a specified residue and specified path the
successive choices in (3) are valid for every representative of that
residue. Thus, after the random tables have been fixed, each starting
v determines a run. Among completed runs,
\[
                  W(v)=\mathbb E\prod_B W_B(n_B),                   \tag{6}
\]
with the product set to zero on an incomplete run. Here \(n_B\)
is the value entering B. Indeed the path probabilities cancel
the factors in the product. The same random tables are used for
all inputs v.

Let \(l=\lceil 4q/19\rceil\). Select l consecutive dates cyclically
on the q dates, in reading order, and project a completed run to
the residues \(n_B\bmod3^{L_B}\) on all blocks whose first date is
selected. We claim that the number of inputs \(v\in V\) in one
projection fiber is \(O(q)\), uniformly in the random tables.
The projection records a consecutive interval of blocks or two
pieces at the two ends, of total length \(l+O(1)\). The two pieces
refer to the original linear run, with no joining equation imposed.

Take two inputs from the fiber. Write h for their input difference
and \(h'\) for their difference after the whole run. At any block
boundary, the difference of the two current values is the corresponding
cumulative multiplier \(2^b/3^u\) times h, up to \(O(q)\), by (3)
and the interval bound. Here u dates have elapsed with total winding b,
so this multiplier and its inverse are bounded. Within selected
blocks the signed digit choices coincide by the fixed tables.
Thus the difference at entry to a selected consecutive interval of
length m is divisible by \(3^m\), and at its exit by \(2^b\) for
that interval's winding b.

A single consecutive interval suffices unless the selection wraps.
Indeed \(3^{l+O(1)}/T\) grows by a fixed power of P, by
\(4\cdot2.481>19\cdot0.519\). Since the entry difference is
\(O(T+q)\), it must vanish, giving \(|h|=O(q)\).

In the wrapping case let the initial and final selected lengths
be \(l_1,l_2\). If the asserted diameter bound fails, take a
sequence with \(|h|/q\to\infty\). Set \(U_1=2^{B_q}h\) and
\(U_2=3^q h'\). Then
\[
 \begin{split}
 |U_1-U_2|&\ll q3^q,\qquad |U_1|\ll 2^{B_q}T,\qquad U_2/U_1\to1,\\
 3^{l_1}&\mid h,\qquad 2^{b_2}\mid h',\qquad 2^{b_2}\asymp 3^{l_2},
 \end{split}
\]
where \(b_2\) is the final selected winding. At infinity take the
first coordinate and the difference, at 2 and 3 both coordinates.
The product in the [p-adic Subspace Theorem, Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf#page=1)
is \(O(qT3^{-l_1-l_2})\), smaller than a fixed inverse power of P.
The heights are bounded by a fixed power of P. Primitive scaling
cannot increase the product. On a subsequence the pair must lie on a
fixed rational line, necessarily \(U_1=U_2\) by the ratio limit.
Then \(3^q\mid h\), impossible by size and nonvanishing. This proves
the projection claim in both cases.

## Averaging the projections

For the fixed tables restrict to completed runs in V. Take all q cyclic
intervals of length l. Each block is selected l times. Consequently
the product in (6) equals the geometric mean of the q products of
\(W_B(n_B)^{q/l}\) on the selected blocks. Sum over v, apply Hölder to
this geometric mean and use the projection claim for each interval.
The resulting upper bound is
\[
              O(q)\prod_B
             \left(\sum_{r\bmod3^{L_B}}W_B(r)^{q/l}\right)^{l/q}.
\]
Replacing \(q/l\) by \(19/4\) throughout costs only a bounded factor,
since the block tables are drawn from a fixed finite list and the
change is \(O(1/q)\). By Hölder each factor at \(19/4\) is at most
\((S_4 S_5^3)^{1/19}\). Thus taking the expectation in (6) and using
(4) and (5) gives an upper exponent in base P of at most
\[
     2.481\big((7\gamma-11)0.254+(8-5\gamma)0.321\big)+o(1)
         =2.481(173\gamma-226)/1000+o(1)<0.1199
\]
eventually, since \(\gamma<1.585\). This proves (2).

Finally, enlarge J by a fixed factor and use a translated Fejér
weight on the integers k which is at least a fixed positive
constant on J. Explicitly take
\((1-|k-k_0|/(20K))_+\) with \(k_0\) at a nearest integer to the
midpoint of J. Its Fourier transform at \(v/Q\) has magnitude
\(\ll K(1+K\|v/Q\|)^{-2}\), by the geometric sum. Expand
\(|U(k)|^4\) in the signed sum probabilities \(D W(v)\).
Partition the residues into intervals of length \(\lceil Q/K\rceil
=O(T)\) according to distance from zero. Sum (2) with the resulting
summable weights. This proves (1).

## Application and remaining obstruction

For each selected calendar class of [SPREAD](../arithmetic/SPREAD.md),
let \(V_j(k)\) be the characteristic function at \(k/Q\) of the
uniform full-alphabet endpoint multiplied by its common
\(2^{u_{ij}}\). With the marked tags fixed this is a translation of
\(2^{u_{ij}+1}Y\) modulo Q, since all unmarked tags have form
\(2+2w_i\). Fixed negative grade powers are interpreted by dyadic
inverses. Thus \(\sum_{k=1}^K |V_j(k)|^4\le K D P^{0.120}\) by (1).

If \(F\) is the **full** launch sum from SPREAD, the following
estimate is unconditional under its physical hypotheses:
\[
 \sum_{k=1}^K |F(k r_j/Q)|\,|V_j(k)|^3
                    \gg P^{1-o(1)}K D.                            \tag{7}
\]
Indeed compare one actual launch against three independent uniform
words. For any fixed launch in the chosen class the probability of
matching two ordered differences is exactly D by the regular slices
of the product alphabet. On a match the signed sum of the four
endpoint residues, with the common power of two, is zero modulo Q.
Replacing the actual endpoint by \(r_j Z_i\) costs at most \(64T\)
by (5) of SPREAD. Summing the nonnegative Fejér kernel of order K
over **all** launches, and averaging over the three words, gives
the lower bound using only those matches. The zero frequency costs
at most P, negligible by \(K D=P^{1.962-2.481\rho+o(1)}\)
and \(\rho<0.790\). Taking absolute values of the other Fourier
terms proves (7).

One might instead want three actual launches and one uniform word.
For three iid actual words x,y,z this asks for the probability that
\(z_i\in\{x_i,y_i\}\) at every letter. We have not used a lower
estimate on that probability. The all-frequency bound (1) also leaves
open how this uniform Fourier mass and the actual launch mass interact
with the exceptional sample clusters in [CROWDING](CROWDING.md).
Neither the five- and seven-date table tests nor the asymptotic
bounds prove descent or exclude all cycles.
