# Three independent launches have an entropy deficit in their exact sum

**Proposed written theorem, with a finite integer calculation.**
Consider consecutive distinct positive odd Collatz states in
\([S,4S)\), where S tends to infinity. Use
\[
    2^{a_i} x_{i+1}=3x_i+1,\quad a_i\ge1,\qquad
    Y_i=c_i x_i\in[2S,4S),\quad c_i\in\{1,2\}.
\]
A primitive lap with these bounds can be read cyclically.
Set \(u_i=\log_2(Y_i/(2S))\), \(\gamma=\log_2 3\), and
\(N=\lceil\log_3(32S)\rceil\). All entropies and unspecified
logarithms are in bits. Take **any** distribution on launch
dates i with the next N transitions present, such that the
\(u_i\)'s lie in one interval of length at most \(10^{-6}\)
in \([0,1)\). Draw three independent launches from this law.
Then, writing \(Z_t=Y_{i_1+t}+Y_{i_2+t}+Y_{i_3+t}\),
\[
                   \boxed{ H(Z_0)\le 0.998\log_2 S }              \tag{1}
\]
for all sufficiently large S, uniformly. There is no independence
assumption on the successive tags from a single launch.

This uses the two- and three-symbol letters in
[PR 229, Prefix Spread](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/descent/PREFIX_SPREAD.md).
Compare [PR 235, Triple Energy](https://github.com/GettysburgResearch/collatz/blob/f870b07ee11b2d65cd30562262d32c2eb8cc1e31/research/orbit-arithmetic-20261212/curvature/TRIPLE_ENERGY.md).
The latter uses a sixth moment of the tag code. Here we bound
**Shannon entropy**, with a consequence for a positive fraction
of ordered triples and a longer observation time. The alphabet
count alone misses the desired entropy bound. The proof uses
collisions of the *integer carries of different strings of
occupancies*.

For every fixed positive integer J there is a fixed positive
integer m for which, if we narrow the interval to length
\(10^{-6}/J\) and keep JN future transitions, then there is
a common list of dates \(t_l\in\{lm,lm+1\}\), starting at 0,
for \(0\le lm<JN\), such that
\[
 H((Z_{t_l})_{0\le lm<JN})\le0.9985\log_2 S .                     \tag{2}
\]
For example on a segment of length at least \(S^{1/3-o(1)}\)
these facts force a positive fraction (depending on J) of
**all** ordered triples to have at least \(S^{0.001}\)
ordered representations of the very same list in (2).
Each representation uses a triple of actual launches, one for
the whole list. For a primitive cycle of odd period p and
minimum S the familiar application \(p\ge S^{1/3-o(1)}\) uses
the same external approximation input as PR 235, the assertion
\(\mu(\log_2 3)\le 3\) in
[Chudnovsky, Theorem 11.1](https://arxiv.org/abs/2610.28079).
The arguments under the length hypothesis are independent of
any such result.

## 1. Encoding a triple on a common calendar

First use a fixed word of windings
\[
 b_t=\lfloor u+(t+1)\gamma\rfloor-\lfloor u+t\gamma\rfloor,
 \quad B_t=\sum_{v<t} b_v,\qquad t=0,\ldots,n-1 .
\]
Work with binary strings \(w_t=c_t-1\) subject only to
\(w_t\le w_{t+1}\) when \(b_t=1\) and both dates are present.
Partition into the following letters, allowing an incomplete
letter at an endpoint.

* A pair of windings \(1,2\) gives a letter of type 3, with
  options \(00,01,11\). The possibilities for the integer
  carry after subtracting the constant part are \(0,2,5\),
  since this two-date carry is \(3w_t+2w_{t+1}\).
* A remaining winding 2 gives a letter of type 2, with
  options 0 and 1 and the same values of the carry.

For three independent strings drawn with the same distribution,
let C be the aggregate carry over these n dates,
\[
              C=\sum_{t=0}^{n-1}3^{n-1-t}2^{B_t}
                           (w_t^{(1)}+w_t^{(2)}+w_t^{(3)}).
\]
We claim that
\[
                         H(C)\le(\gamma-0.0036)n+O(1).            \tag{3}
\]
An interval inside the calendar has the same assertion using
its own local powers. If carries on disjoint consecutive blocks
are given, concatenation is deterministic. The carry on UV is
\(3^{|V|}C_U+2^{B(U)}C_V\), where \(B(U)\) is the total winding
on U.

## 2. Paying only once per distinct integer

For a block of letters, let R be the string of **occupancies**,
one per letter. These are the counts of the three draws on
each option. For an occupancy r at type a write
\(m(r)=3!/\prod r_i!\), and give it reference probability
\(p_0(r)=m(r)/a^3\), as for three uniform draws. Let \(P_0\)
be the product of these reference probabilities on the block.
The actual occupancies need not have this law.

At any one letter the cross entropy with its reference
distribution is at most the entropy of the reference:
\[
      \mathbb E[-\log_2 p_0(r)]\le h_a,\qquad
      h_2=3-\tfrac34\gamma,\quad
      h_3=\tfrac{19}9\gamma-\tfrac29.                              \tag{4}
\]
To check it let \(p_i\) be the probabilities of the options on
one launch. With \(e_2,e_3\) the elementary symmetric sums of
orders two and three, using zero for missing coordinates,
\[
         \mathbb E\log_2 m(r)=3\gamma e_2+(6-3\gamma)e_3.
\]
Indeed exactly two equal options have multiplicity three, and
three distinct options have multiplicity six. Both symmetric
sums on the right are maximal at the uniform distribution
of the a options, by the sum of squares inequality and
arithmetic-geometric mean. Evaluating there proves (4).
Thus \(\mathbb E[-\log_2 P_0(R)]\le\sum h_a\), even for
arbitrarily dependent letters.

Let F map the occupancy string to its integer block carry.
Define
\[
        v(z)=\max_{R:F(R)=z} P_0(R),\qquad M=\sum_z v(z),
\]
using every string, even if some have zero actual probability.
The cross entropy bound for the probability vector \(v/M\)
gives
\[
 \begin{split}
 H(F(R))&\le\mathbb E[-\log_2 v(F(R))]+\log_2 M\\
        &\le \sum h_a+\log_2 M .                                  \tag{5}
 \end{split}
\]
The maximum matters here. Sending the *sum* of the probabilities
on each fibre to the output would have given no automatic saving
in the second line.

Here is the whole finite computation. Start a table with key
0 of weight 1, and put \(P=1\). For the next letter use
\((p,q)=(4,3)\) for type 2 and \((8,9)\) for type 3. For every
previous key v of weight w and occupancy of local carry z and
multiplicity m, offer the key \(qv+Pz\) with weight wm in the
new table. At each key retain the maximum. Replace P by Pp.
Thus the sum of terminal weights divided by the product of
\(a^3\)'s gives M exactly.

| Types in chronological order | Dates | Distinct keys | Sum of weights | Denominator |
|---|---:|---:|---:|---:|
| \(A=332\) | 5 | 337 | 5480 | 5832 |
| \(D=3332332\) | 12 | 863239 | 754923495 | 918330048 |

The saving relative to \(\gamma\) per date, summed on the
whole block, is greater than \(-0.0444\) for A and greater than
\(0.0605\) for D by (5). The integer script
[check_triple_carry.py](check_triple_carry.py) generates the
options and checks the weights, log inequalities and final
margin using exact integers and rationals.

## 3. How the blocks tile the date line

Set \(t=2-\gamma\) and \(r=2\gamma-3\), so \(2r<t<5r/2\).
At the start of a letter let v be the fractional phase.
For \(v<t\) the two windings are 1,2 and the phase after
the letter is \(v+r\). For \(v\ge t\) the winding is 2
and the next phase is \(v-t\). After a bounded initial
piece the phases at letter starts are in \([0,t+r)\).
Just after a type 2 they are then in \([0,r)\).

So each run of type 3 has length two or three. Length three
requires \(v<t-2r<r/2\) at the start of the run. The next run
then starts at \(v+3r-t>r/2\), and has length two. Pair each
length-three run with its successor, including the type 2 at
the end of each run. This gives D, and each unpaired short run
gives A. Only bounded ends of the n dates are left out.

There are \(tn+O(1)\) type 3 letters, by counting the windings
of 1, and \(rn+O(1)\) type 2 letters by subtraction of dates.
With counts \(n_D,n_A\) we obtain
\[
 n_D=(t-2r)n+O(1)=(8-5\gamma)n+O(1),\qquad
 n_A=(5r-2t)n+O(1)=(12\gamma-19)n+O(1).
\]
The saving \(0.0605n_D-0.0444n_A\) exceeds \(0.0036n-O(1)\).
Subadditivity and the carry concatenation rule prove (3).

## 4. Getting ordinary sums back

Take \(w=10^{-6}/J\), using J equal to one for (1). Let u be
the left endpoint of the interval containing all initial phases.
Use a star on the calendar quantities of §1 with this u.
For each actual launch i and offset k,
\[
 \begin{split}
 b_{i,k}&=a_{i+k}+\log_2 c_{i+k}-\log_2 c_{i+k+1},\\
 2^{b_{i,k}}Y_{i+k+1}&=3Y_{i+k}+c_{i+k},\\
 B_{i,k}=\sum_{v<k}b_{i,v}
    &=\left\lfloor u_i+k\gamma+\sum_{v<k}
              \log_2(1+1/(3x_{i+v}))\right\rfloor .
 \end{split}
\]
The windings are 1 or 2 by the folded height interval and
\(c_{i+k}\le c_{i+k+1}\) when \(b_{i,k}=1\) by \(a_{i+k}\ge1\).

The accumulated log correction through JN is less than w for
large S. Mark positive offsets k for which
\(\{u+k\gamma\}\ge1-2w\). Then
\(\delta_{i,k}=B_{i,k}-B^*_k\) is zero away from marks and in
\(\{0,1\}\) everywhere. Through N there are \(2wN+o(N)\) marks
uniformly in u, by uniform interval discrepancy for the irrational
rotation. This also follows by sandwiching shifted intervals
between unions of cells from a fixed fine mesh and applying
equidistribution on each cell before refining. Marks cannot be
consecutive.

For each launch set \(P_{i,k}=2^{\delta_{i,k}}c_{i+k}\).
Construct a corrected tag sequence on the first N dates by
replacing both tags on every reference pair meeting a marked
date by 1. The corrected tags \(c^*_{i,k}\) obey the reference
constraint, because a pair whose dates are unmarked has the
correct first winding. The three corrected strings are still
independent with identical laws. Use (3) for the aggregate
carry of their digits \(c^*_{i,k}-1\). Also record
\((P_{i,k},c^*_{i,k})\) for each of the three draws at each
marked date and its partner if paired. There are at most six
possibilities per recorded pair, hence at most 18 bits per
mark. An incomplete pair at the right end requires no constraint.
Together with the known constant part this determines
\[
 C'=\sum_{k<N}3^{N-1-k}2^{B^*_k}\sum_{j=1}^3 P_{i_j,k}.
\]
The exact iteration gives
\[
             3^N Z_0+C'=\sum_{j=1}^3 2^{B_{i_j,N}}Y_{i_j+N}.
\]
Consequently \(Z_0\bmod 2^{B^*_N}\) is known. This determines
\(Z_0\) uniquely since the modulus is at least \(3^N/2\ge16S\)
and the diameter is at most \(6S\). Therefore
\[
 H(Z_0)\le (\gamma-0.0036+36w)N+o(N)
                  <0.998\log_2 S
\]
for large S. The argument up to the final lift works at any
length \(n\le JN\) tending to infinity, with N replaced by n.
It gives the same bound in bits per date for
\(Z_0\bmod 2^{B^*_n}\), and for \(Z_n\bmod 3^n\) when n
is unmarked, by reducing the equality the other way.

For (2) use the weighted sum
\(W_k=\sum_j 2^{\delta_{i_j,k}}Y_{i_j+k}\), which satisfies
\[
  2^{b^*_k}W_{k+1}=3W_k+\sum_j P_{i_j,k}.
\]
Set \(t_l=lm\) unless that date is marked, in which case take
\(lm+1\). At these common dates \(W_{t_l}=Z_{t_l}\).
From any given \(W_k\), the possibilities for \(W_{k+d}\)
lie in an interval of length at most \(8d\). Indeed each
inhomogeneous term contributes between zero and
\(12\cdot 3^{e-1}/2^{B^*_{v+e}-B^*_v}\le 8\) if introduced
at date v with e steps left, counting that step. Thus the
extra entropy cost beyond (1) is at most
\[
             (JN/m+1)\log_2(8(m+1)+1).
\]
Choose a fixed \(m\ge 2\) making this less than
\(0.0005\log_2 S\) for large S. This proves (2).

## 5. A positive fraction of triples

Partition the initial phases into a fixed number of intervals
of width at most w. Even after reserving the JN future dates,
one of these contains a fixed positive fraction of the segment.
Let M be its launch count and use the uniform law there.
Conditionally on the list of sums in (2), the ordered triple
is uniform on its fibre. Thus
\[
 \mathbb E\log_2 |\text{fibre}|
      =3\log_2 M-H((Z_{t_l})_l)
      \ge (0.0015-o(1))\log_2 S .
\]
Since \(M=O(S)\), the log is at most \(3\log_2 S+O(1)\).
This gives the claimed positive fraction with fibre size at
least \(S^{0.001}\) within the interval and hence among all
ordered triples. Distinct odd states have distinct folded
values. In particular the multiplicity cannot come from just
permuting three values.

This is a restriction on a hypothetical segment or lap.
Large fibres of exact sums are still compatible with the
bounds proved here. Excluding them, or deriving additional
incompatible structure from them, remains open.

[TripleCarry.lean](TripleCarry.lean) checks (4) given the
log parameter, the run inequalities, integer powers for the
log comparisons, the algebra of the weighted saving, and the
uniqueness of the lift by modular cancellation. For the power
comparisons its tighter rational bounds are
\(1054/665<\gamma<485/306\) and respective lower savings
from the maxima of \(52/579,253/895\) bits. The enumeration,
entropy arguments and passage to long segments are outside
these Lean declarations.
