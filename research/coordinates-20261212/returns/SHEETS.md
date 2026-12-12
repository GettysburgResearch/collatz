# A strict reciprocal sum at each cut of a multiple clock

**PROPOSED, elementary.** Let a positive ordinary odd cycle have least
period \(p\), distinct states \(x_i\), and
\(2^{a_i}x_{i+1}=3x_i+1\), \(a_i\ge1\). Write
\[
 A=\sum_{i<p}a_i,\quad g=\gcd(A,p),\quad
 B=A/g,\quad P=p/g,\quad
 \lambda=B\log 2-P\log3,\quad
 e(x)=\log(1+1/(3x)).
\]
Logarithms without subscripts are natural. Thus \(\sum_{i<p}e(x_i)=g\lambda\).
We give necessary inequalities when \(g>1\). They hold whether or not
the reduced clock is an upper continued fraction record.

## The cuts

Put \(E_i=\sum_{t<i}a_t\) for \(i\ge0\), extending the cycle
periodically. At each \(0\le r<P\) sort the following g labels in
increasing order, retaining the original odd states attached to them.
\[
   y_{r,k}=2^{E_{r+kP}-kB} x_{r+kP},\qquad 0\le k<g .
\]
Denote the sorted labels by \(z_{r,1}<\cdots<z_{r,g}\) and their
attached states by \(u_{r,1},\ldots,u_{r,g}\). There are no ties
since the odd parts are distinct. Use the same prescription at
\(r=P\), so the final sorted list is \(2^B\) times the
initial one.

For **every** \(1\le j<g\),
\[
 \boxed{\quad
  \sum_{r<P}\sum_{h\le j} e(u_{r,h})
       \ \ge\ j\lambda+\log(1+1/X),\qquad X=\max_i x_i .
       \quad}                                                       \tag{1}
\]
Here h begins at one. In particular the average reciprocal correction
on the j lowest labels of each row, pooled over rows, strictly exceeds
the whole-cycle average. The labels used for sorting can be dyadic and
must not be replaced by the native odd values.

**Proof.** Let \(N(z)=3z+z/u\) for a label with attached odd state u.
At each r the list \(N(z_{r,h})\) is a permutation of row \(r+1\).
The closing shift \(k\mapsto k+1\bmod g\) in the unsorted lists
makes the permutation over one P-step circuit a g-cycle. In particular,
for each j some row sends at least one of the bottom j entries outside
the bottom j of the next row. In each row the product of the first
j images is at least the product of the j smallest images. When the
subsets differ, each replacement increases the product by a factor
at least \(1+1/X\). Indeed for any two distinct dyadic multiples
\(a<b\) of odd states, rescale by their smaller power of two. If b
has that smaller power, the rescaled lower integer is below the
rescaled upper integer, at most X. Otherwise the rescaled lower
integer itself is at most X. The rescaled gap is at least one.

Take logarithms of the product quotients and sum over r. The sorted
products telescope against the input products, using the last row
\(2^B z_{0,h}\), and \(\log(N(z)/z)=\log3+e(u)\). The sum is exactly
the left side of (1) minus \(j\lambda\), proving the assertion.

In the row crossing a given j there are ranks \(h\le j<l\) with
\(N(z_{r,h})>N(z_{r,l})\). After dividing out the dyadic power on
the larger input, this gives actual odd states x and y with
\[
            y=2^d x+v,\qquad v>0\text{ odd},\qquad 3v+1<2^d .
\]
Indeed the lower input correction must be larger, giving \(d>0\).
This forces \(d\ge3\). The lag of the two states is a multiple of P.
Different cuts may use the same pair.

## Relation to earlier work and scope

The inversion count in [the earlier residue-fiber argument](https://github.com/GettysburgResearch/collatz/blob/504d29d399efa941a62006d1ea4635385ce6bb5f/research/astra-critical-rigidity-20261128/cycles/RESIDUE_FIBER_INVERSIONS.md)
uses the full dyadic order. Here sorting is only within each time
class modulo the reduced period. The ordered product inequalities
use no estimates of irrationality or of a maximum excursion.
They would still allow the lower labels to receive larger corrections.
They are vacuous at a coprime clock and give no exclusion of all
positive cycles or of nonperiodic orbits.
