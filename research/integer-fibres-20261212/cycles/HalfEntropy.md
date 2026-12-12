# Halves of bounded temporal shifts gain entropy

**Proposed written theorem.** Under the fourfold cycle hypotheses
of [EntropyLags](EntropyLags.md), use \(p\) distinct odd states,
\(s=\min x_i\), all \(x_i<4s\), and \(c_i=2\) for \(x_i<2s\),
1 otherwise. Use binary entropy, a uniform date I, and
\[
    \|j\|_p=\min_{v\in\mathbb Z}|j-vp|,\qquad
    N=\lceil\log_3 p\rceil,\qquad U_j(n)=(c_{I+j+t})_{0\le t<n}.
\]
For any sequence with
\[
             p\to\infty,\qquad \|l\|_p\to\infty,\qquad
                               \|2l\|_p=O(1)
\]
we have
\[
       \boxed{\displaystyle
       \liminf\frac1N H(U_l(N)\mid U_0(N))>\frac1{250}.}            \tag{1}
\]
For a limiting law on fixed windows, the gain in temporal
entropy rate is greater than \(0.006\) bits per date.
The same assertions hold for native valuations.

**Together with EntropyLags**, this gives the following
classification on fixed windows, for tags or native valuations.
Consider any sequence of these cycles and any lags with
a limiting joint law. Its joint entropy rate equals the marginal
rate **if and only if** \(\|l\|_p=O(1)\). In fact bounded
temporal shifts add a bounded number of symbols to any word,
and the converse follows by first applying EntropyLags and
then (1) on a subsequence.

The proof uses the bound \(s\le p^{3+o(1)}\) from
[G. Chudnovsky, Theorem 11.1](https://arxiv.org/pdf/2610.28079)
as in [RankPacking](RankPacking.md), without local replay of
its reported formalization. A second external input is the
Subspace Theorem. In this argument, the two lifts nearly satisfy
a linear equation with a **fixed quadratic irrational slope**.
This saves a whole dimension when counting two signed
differences over separated blocks of dates.

## 1. The two columns

Use (2)–(4) of EntropyLags. Put \(\gamma=\log_2 3\),
\(e=\sum_i a_i-p\), \(h=le\bmod p\) in \([0,p)\). We may
pass to subsequences throughout, taking
\[
               2l=u\bmod p,\qquad 2h=ue+wp
\]
for fixed integers u and w by the boundedness assumptions.
Since \(e/p=\gamma-1+O(1/s)\),
\[
      2^{h/p}=\alpha+O(1/s),\qquad
                  \alpha=\sqrt{(3/2)^u 2^w} .                     \tag{2}
\]
If \(\alpha\) were rational, u and w would be even by the
valuations at 3 and 2. Then \((u/2)e=h\bmod p\), which forces
\(l=u/2\bmod p\) by coprimality. Thus \(\alpha\) is irrational.

At date t from launch i put
\[
           Y_{i,t}^0=Y_{r_{i+t}},\qquad
           Y_{i,t}^1=Y_{r_{i+t}+h}
\]
using the unwrapped rank array. The second is the actual
folded lift at \(i+t+l\) multiplied by
\(g_{i,t}=2^{\lfloor(r_{i+t}+h)/p\rfloor}\in\{1,2\}\).
These are integers of size \(O(s)\) satisfying
\[
 \begin{split}
       Y_{i,t}^1&=\alpha Y_{i,t}^0+O(p),\\
       2^{b_{i+t}}Y_{i,t+1}^j&=3Y_{i,t}^j+c_{i,t}^j,\qquad
       (c_{i,t}^0,c_{i,t}^1)=(c_{i+t},g_{i,t} c_{i+t+l}).
 \end{split}                                                       \tag{3}
\]
This follows from the rank estimate
\(Y_r=2s\,2^{r/p}+O(p)\) on fundamental ranks and (2).
By a calendar on any interval we mean both folded winding
words and the \(g_{i,t}\)'s there. There are \(O(n+1)\) choices
on n dates, by cutting the initial phase at the corresponding
thresholds.

Use lengths
\[
 k=\lceil(7/4)N\rceil,\qquad L=\lceil(251/1000)N\rceil,\qquad
 R=8L .
\]
The two folded tag words on \([-R,0)\) and their calendar
identify i. Indeed identical data at two launches give
differences \(H_0,H_1\) at t equal to zero **modulo** \(3^R\)
in both columns, at \(t=0\), by (3). Then
\[
             \left|\frac{H_1^2-\alpha^2 H_0^2}{3^{2R}}\right|
                     \ll ps/3^{2R}=o(1).
\]
Since the expression without absolute values has bounded
denominator by (2), it vanishes. Hence \(H_0=H_1=0\),
identifying i.

## 2. Reading a pair of differences from any one of eight blocks

Keep only comparisons of launches with a common calendar
on \([-R,k)\) and identical folded tags **in both columns**
on \([0,k)\). At time 0 record their two signed differences
\(H=(H_0,H_1)\) in (3).

Fix one of the eight intervals of length L partitioning
\([-R,0)\). We claim that the calendar and the signed
differences of the ordinary folded tags in both columns on
**that one interval** determine H, for all sufficiently large
p. Conversely H and the calendar determine all the preceding
signed tag differences. The latter follows immediately from
(3) by successive reduction modulo 3. The signed tags in
each column after dividing by its known multiplier belong
to \(\{-1,0,1\}\) with distinct residues.

For the main direction subtract the two comparisons, taking
the same calendar for all four launches. Reindex the chosen
interval as \([0,L)\) and the future interval as \([T,T+k)\)
with \(T\ge L\). Write \(n=T+k\), \(Q=3^n\), and let
\(B_t\) count the first t base windings. Then
\(2^{B_t}\asymp3^t\) for all these t. Write the subtracted
integer states as \(D_{j,t}\), \(j=0,1\). They satisfy
\[
 \begin{gathered}
  |D_{j,t}|\ll s,\quad |D_{1,t}-\alpha D_{0,t}|\ll p,\quad
   2^{b_t}D_{j,t+1}=3D_{j,t}+f_{j,t},\quad |f_{j,t}|\le4,\\
                f_{j,t}=0\qquad(t\in[0,L)\cup[T,T+k)).
 \end{gathered}                                                     \tag{4}
\]
We need \(D_{0,T}=D_{1,T}=0\). Otherwise along a violating
sequence at least one coordinate at T has magnitude
\(\gg3^k\), since both are divisible by \(2^{B_n-B_T}\)
from the last k homogeneous steps. As \(3^k\gg p^{7/4}\),
both magnitudes are \(\gg3^k\) by (4).

Form the four integer coordinates
\[
             Z_{j,t}=2^{B_t}3^{n-t}D_{j,t},\qquad
                             j=0,1,\quad t=0,T .
\]
They have size \(O(Qs)\). In each column
\(|Z_{j,T}-Z_{j,0}|\ll nQ\) by summing (4). At both t the
coordinate ratio \(Z_{1,t}/Z_{0,t}\) tends to \(\alpha\),
since the ratio does so at T and both magnitudes there
are \(\gg Q3^k\). Also
\[
     2^{B_L}\mid Z_{j,0},\quad 2^{B_n}\mid Z_{j,T},\quad
     3^n\mid Z_{j,0},\quad 3^{n-T}\mid Z_{j,T}.                    \tag{5}
\]

Choose a rational subspace of least dimension d containing
the vectors along an infinite subsequence. At both t the two
coordinate forms are independent on this subspace, since
\(\alpha\) is irrational. Thus \(2\le d\le4\). Take as
input coordinates the pair at 0 and any \(d-2\) coordinates
at T completing it to a basis of forms. All other coordinates
are fixed rational linear forms of these.

At infinity keep \(Z_{0,0}\), replace \(Z_{1,0}\) by
\(Z_{1,0}-\alpha Z_{0,0}\), and subtract the corresponding
coordinate at 0 from each remaining input. This is an
independent system with product bounded by
\[
                 O\big(Q^d s p\, n^{d-2}\big)
                                 \le Q^d p^{4+o(1)} .
\]
At 3 use the input coordinates. At 2 use the full pair at T
and any \(d-2\) coordinates at 0 completing that pair.
The product of the finite absolute values is bounded using
(5) by a constant times \(3^{-E}\), where
\[
 \begin{split}
 E&=2n+(d-2)(n-T)+2n+(d-2)L\\
  &=dn+2(L+k)+(4-d)(T-L)\ \ge\ dn+2(L+k).
 \end{split}
\]
This choice of bases is the two-column version of
[SHORT_BLOCKS §1](SHORT_BLOCKS.md). The total product is
at most
\[
                       p^{4+o(1)}3^{-2(L+k)}
                               \le p^{-0.002+o(1)} .
\]
The input heights are polynomial in p, so the
[Subspace Theorem, Evertse–Ferretti §1.1](https://math.leidenuniv.nl/reports/files/2010-17.pdf#page=2)
puts these vectors in finitely many proper subspaces, a
contradiction. Explicitly, take the field \(\mathbb Q(\alpha)\)
and the places over infinity, 2 and 3. At the second real place
take conjugate coefficients so that the evaluated form again
uses the same real \(\alpha\). As the inputs are rational the
normalized products are exactly the ones bounded here. For
integer inputs the product of their local maximum norms
at these places is at least the projective height, giving
the normalized inequality of that theorem. Proper subspaces
in the input coordinates restrict to proper rational subspaces
on rational points, by expanding the coefficients in a rational
basis of the field. This proves the claim.

## 3. An entropy charge for nonzero differences

Write \(\mathcal H\) for entropy. Pair each winding one with its
successor, using singletons elsewhere. Do this separately for
both folded columns inside each block. Each letter has size
\(a=2\) for a singleton or \(a=3\) for the allowed pairs
\(11,12,22\). Since the column windings are known, these
partitions are fixed conditional on the calendar. Set
\[
 \begin{split}
   \delta&=\big((2\gamma-3)+(2-\gamma)\gamma\big)/\gamma,\\
   \mu&=\big((2\gamma-3)\log_2(1+2/2^4)
              +(2-\gamma)\log_2(1+6/3^4)\big)/\gamma .
 \end{split}                                                       \tag{6}
\]
On any of the blocks the counts of singleton and paired letters
are \((2\gamma-3)L+O(1)\) and \((2-\gamma)L+O(1)\) by (2)
and the rotation law. The same holds with k in place of L.

Draw i uniformly, and draw \(i'\) independently conditional
on the same calendar and entire pair of future words.
Thus both i and \(i'\) have uniform marginals. Let
\(\mathcal C\) denote the calendar and put
\[
                   d_z=\mathcal H(U_l(z)\mid U_0(z)).
\]
Then
\[
       \mathcal H(i,i')\ \ge\
         2\log_2 p-\gamma\delta k-d_k-O(\log(N+1)).               \tag{7}
\]
Indeed the joint entropy is twice the entropy of one launch
minus that of the common conditioning record, and the first
future word given the calendar has at most the letter costs
in (6).

For a past letter write D for the signed coordinatewise
difference of the two folded tag symbols at that letter.
It takes at most \(a(a-1)\) nonzero values, each determining
both symbols. For the triangle this follows by listing
the six ordered differences among \(11,12,22\). Given
\(\mathcal C\), put \(\pi=\Pr(D\ne0\mid\mathcal C)\).
The probabilities here can depend on the letter and calendar,
and we sum the resulting conditional estimates over the calendar.

By §2 the vector H is known from any one block of the D's.
Thus
\[
        \mathcal H(H\mid\mathcal C)
               \le \frac18\sum_{\rm letters}\mathcal H(D\mid\mathcal C),
                                                                    \tag{8}
\]
with both columns included. More precisely the sum denotes
the expectation over \(\mathcal C\) of the sum of the corresponding
conditional-law entropies. Given H and i, the partner is known
by the first integer difference. Given H and \(\mathcal C\),
all the past D's are known. Consequently
\[
       \mathcal H(i,i'\mid H,\mathcal C)
             \le d_R+\frac12\mathbb E_{\mathcal C}
                          \sum_{\rm letters}(1-\pi)\log_2 a .      \tag{9}
\]
To see this, use §1 to read i from its two past words.
For the first of them charge at most \(\log_2 a\) for each
letter at which D vanishes and zero otherwise. The other
word costs at most \(d_R\) by dropping other conditioning.
Interchange the roles of the two columns and average.
Their conditional entropies given each other coincide,
since their marginal laws are identical.

At each letter, write \(\mathcal H_{\mathcal C}(D)\) for the
entropy under its conditional law. Comparison to the probability
law having weights 1 at zero and \(1/a^4\) at each nonzero
difference, before normalization, yields
\[
 \frac18\mathcal H_{\mathcal C}(D)+\frac12(1-\pi)\log_2 a
   \le \frac12\log_2 a+\frac18\log_2(1+a(a-1)/a^4).                \tag{10}
\]
This uses the elementary upper bound by cross entropy. In
particular it does not require independent symbols or a
uniform conditional law.

Summing and using (8) and (9) to bound the joint entropy
in (7), with cost \(O(\log(N+1))\) for \(\mathcal C\), gives
\[
 \liminf\frac{d_k+d_R}{N}
     \ge\gamma\left(2-(7/4+2.008)\delta
                                -\frac{2.008}4\mu\right)>0.023.    \tag{11}
\]
Here \(k\le2N,\ R\le3N\) eventually. Covering a longer word
by overlapping N-words and using the chain rule gives
\(d_k+d_R\le5d_N\), proving (1).
On fixed-window limiting laws the conditional entropy rate
is the difference between joint and marginal rates. Tiling
both lengths by any fixed word size, taking the cycle limit
and then letting the tile size grow shows that this rate
is at least \(0.023/(7/4+2.008)>0.006\).
Transfer to native valuations costs \(O(\log(N+1))\) on an
N-word by the winding and endpoint argument in EntropyLags.

The argument is ineffective. It gives no upper bound on
the joint entropy of a partner at an arbitrary lag, or
exclusion of cycles or escape.


## Finite verification

[HalfEntropy.lean](HalfEntropy.lean) proves the signed triangle
and reverse-step uniqueness, integer quadratic norm test, the
identity and inequality for E, the full information estimate
(10) for an arbitrary probability vector including zero entries,
and the numerical margins. The information estimate is in
natural logs, equivalent by dividing by \(\ln 2\).
The arithmetic uses
\[
   1054/665<\gamma<485/306,\qquad
   \log_2(9/8)<17/100,\quad
   \log_2(29/27)<1031/10000 .
\]
The printed theorems on Lean 4.36.0 with Mathlib use only the
standard logical axioms. The asymptotic arguments, use of the
Subspace Theorem and entropy chain rule are written.

[test_half_entropy.py](test_half_entropy.py) also verifies
the margin as a rational lower bound, the two alphabets,
255,960 exponent identities, 121,862 rank and winding cases
and 966 backward recovery cases. Run

~~~sh
lean -DwarningAsError=true HalfEntropy.lean
python -OB test_half_entropy.py
~~~
