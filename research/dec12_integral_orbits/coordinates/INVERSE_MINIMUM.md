# A unique minimum in the unrestricted inverse tree

**PROPOSED, checked in Lean.** Write one Syracuse step between odd
positive integers as \(2^g x'=3x+1\), with gap \(g\ge1\). Let a
reference path \(x_0,\ldots,x_m\) have gaps \(g_i\in\{1,2\}\).
Compute rational values from the end
\[
          B_m=1,\qquad B_i=(1+2^{g_i} B_{i+1})/3.
\]
Suppose \(B_i\le7\) at every cut. In particular, **every path with
no consecutive 2s** in this alphabet qualifies. This covers all
strings of the two [uphill rules](GROWTH.md), which read 1 and 12.

Consider any other positive odd path \(z_0,\ldots,z_m=x_m\)
with the same number of odd steps. Its gaps \(h_i\) are **unrestricted**.
Write \(G_i=\sum_{j=i}^{m-1}g_j,\ H_i=\sum_{j=i}^{m-1}h_j\).
At each i, either the remaining gap words and states are identical
or
\[
 \begin{gathered}
    k_i=H_i-G_i\ge1,\qquad z_i=2^{k_i} x_i+D_i,\\
    D_i\text{ is positive odd},\qquad D_i+1<2^{k_i} B_i,
                 \qquad k_i=1\ \Longrightarrow\ D_i\ne3.       \tag{1}
 \end{gathered}
\]
Consequently the reference is the unique minimum of both the binary
cost and the starting value in the full depth-m inverse tree.
Every different starting value is at least \(2x_0+1\). These are
pointwise statements, even for a short path.

The condition includes arbitrarily many pairs of adjacent 2s. For
example any concatenation of 1, 21 and 22111 qualifies. Replacing
7 by 7.001 is already false for both minima, even if three consecutive
2s are forbidden.

## Proof

First, pulling the terminal value \(-1\) back along the specified
affine branches gives \(-B_i\). Thus
\[
       3^{m-i}(x_i+B_i)=2^{G_i}(x_m+1).
\]
Write \(B'_i\) for the same construction using the rival gaps.
We have \(B'_i\ge1\), with strict inequality if any of its
remaining gaps exceeds one. Whenever \(k_i\ge0\), this gives
\[
       z_i-2^{k_i}x_i=2^{k_i}B_i-B'_i.                           \tag{2}
\]

Induct back from the common endpoint. At a step let k,D denote the
next lag and difference, taking both zero for identical suffixes.
Put \(j=k+h-g\) with the two current gaps g and h. We must have
\(j\ge0\). Otherwise \(k=0, g=2, h=1\) and the two identical next
states would have to be both 1 and 2 modulo 3. With
\(d=z_i-2^j x_i\) the gap equations yield
\[
                     3d+1=2^h D+2^j.                              \tag{3}
\]
Hence \(d\ge0\), odd if \(j>0\). If \(j>0\), some remaining h
exceeds one and (2) gives the strict bound of (1).

There is one small exclusion which will matter in the next induction
step. If \(j=1, d=3\), then \(2^h D=8\). This forces k positive
and D odd, hence \(h=3\). But \(k+h=j+g\le3\), a contradiction.

It remains to check \(j=0\). If \(k=0\), the gaps agree and (3)
gives \(d=0\). Otherwise \(k=1, h=1, g=2\), so \(B'_i>1\)
because the rival's total equals the reference's and the latter
contains a two. Now \(d<6\) by (2). As \(3d=2D\), D is positive
odd, divisible by three, and below nine. This leaves precisely 3,
already excluded at lag one. This completes the induction.

Under the no-adjacent-2 condition a suffix beginning in 1 has
\(B_i\le5\) and one beginning in 2 has \(B_i\le7\), by induction.
For the concatenations stated above one can prepend any of the three
words to a suffix of value at most 7, checking all intermediate values
from right to left.

## Scope and sharpness

For fixed lag k there are fewer than \(7\cdot2^{k-1}\) possibilities
for the starting integer of a rival, by the odd offsets in (1).
The constant 7 improves to 5 if the first reference gap is 1.
Thus for \(s>1\) one gets at once
\[
       \sum_{z_0\ne x_0}(x_0/z_0)^s
               \le \frac{7}{2(2^{s-1}-1)}
\]
uniformly in the reference and depth, summing over distinct starts.
This elementary count does not give a bound at \(s=1\).

The 7.001 counterexample has 61 gaps and a common endpoint
218958700672862089089325265249. The reference starts at
33303149360112675116285945 and has binary cost 84. Its maximum B is
\(766039012142186970167/109418989131512359209\).
The rival starts at 16651574680056337558142975 and costs 83.
[InverseMinimum.lean](InverseMinimum.lean) includes both gap words
and checks the two exact trajectories, the loose bound and the
absence of three consecutive 2s in the reference. No optimality of
the real threshold 7 is asserted.

The restriction \(g_i\le2\) cannot be dropped from a criterion for
**all suffix minima**. If a reference gap g is at least three, use
\(g-2\) instead at the beginning of that suffix and keep every
later gap. For positive odd x and the same odd successor the
replacement start is \((x-1)/4\), a smaller positive odd integer.

From this directory with Lean and Mathlib 4.36.0 run

~~~sh
lean -DwarningAsError=true InverseMinimum.lean
~~~

`compare` proves (1) in integer arithmetic with `mass` equal to
\(3^{m-i}\) and `cost` equal to that mass times \(B_i\).
`distinct`, `minimum` and `separated_minimum` give the inequalities
and both minima. `addDouble` handles the five-letter extension.
The sum over rivals is a written corollary. Rigidity of an inverse
path does not bound the number of forward steps on it.
