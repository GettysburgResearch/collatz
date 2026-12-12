# Keeping four bits of the signed carry for the class 7 modulo 8

**PROPOSED written theorem with a finite exact certificate.** Let
\(T(x)=(3x+1)/2\) on odd positive integers, \(T(x)=x/2\) otherwise. Take
any finite trajectory \(x_0,\ldots,x_{n-1}\) of pairwise different
positive integers. Let \(J\) be its number of terms congruent to 7
modulo 8. For every interval \(I\) of \(X\) consecutive positive integers,
\[
                \#\{t:x_t\in I\}
            \le C X^{53/200}+34\,077\,120\,000 J.                 \tag{1}
\]
The absolute constant \(C\) is ineffective. In particular, an escape
with \(J=o(n)\) along any sequence of prefixes must, along these
prefixes, put a vanishing fraction of its states in every interval
of length \(o(n^{200/53})\), uniformly in its location. This allows
a sufficiently fast escape.

This sharpens the exponent \(3/10\) in [RARE](../arithmetic/RARE.md)
with a larger coefficient on \(J\). The counting method, the arithmetic
separation from the p-adic Subspace Theorem, the related work and the
passage to simple trajectories are from [SEVEN](../arithmetic/SEVEN.md)
and RARE. The new inputs are a signed residual test modulo 16 in place
of a freely prescribed next XOR, and a prefix test that lets the first
chunk participate in the moment bound from its first bit. Here are the
details to specify the differences and permit an independent check.

## 1. The signed four-word bound

Set \(\gamma=\log_2 3,\ \theta=1/\gamma\). For a length-\(d\) word \(w\)
write \(q_i\) for its ones before position \(i\), \(q=q_d\),
\(h\) for occurrences of 111 including overlaps, and
\[
 B(w)=15^{q}2^{-12h},\qquad
 C(w)=\sum_{i:w_i=1}2^i3^{q-q_{i+1}},\qquad
 R(w)=3^{-q} C(w).
\]
The congruences below may have odd denominators, which can always be
cleared. For any four fixed odd units \(u_j\) and any target \(r\)
modulo \(2^d\), the total product weight of ordered quadruples with
\[
                       r+\sum_j u_j R(w_j)=0\pmod {2^d}
\]
is at most \(46364\cdot1599^d\). Initial signs can be chosen independently.

Read all four words from their first bit. Just before a column, each
unit has absorbed the factor \(3^{-q_i}\) for its own prefix. The
residual \(r\) is the initial target plus all earlier contributions,
divided by the current power of two. Use representatives with enough
precision for all remaining steps. Upon choosing bits \(b_j\), put
\[
        u'_j=u_j3^{-b_j},\quad
        \Delta=\sum_j b_j u'_j,\quad r'=(r+\Delta)/2 .
\]
Only an even numerator is allowed. Update the trailing ones count of
each word, capped at two, and pay a factor \(2^{-12}\) for each one
chosen from count two. Pay a factor 15 for each chosen one.

A cell stores the four pairs (unit modulo 16, trailing count) and
the residue \(r\bmod 8\). A common multiplication of all units **and
the residual** by an odd unit preserves the test. Permutations of the
four pairs also preserve it. Canonicalize by trying each of the four
unit inverses as multiplier, sorting the pairs for each trial, taking
the least row, and breaking ties by the multiplier. The stored initial
row then starts with unit 1. For each possible lift of the residual
to modulus 16, there are eight allowed bit tuples. The new units
modulo 16 and the lifted residual determine \(r'\bmod 8\). Canonicalize
again, including the common multiplication of \(r'\).

[Pointwise63Carry.cpp](Pointwise63Carry.cpp) generates 2226 rows, 17808
cells and a positive integer potential \(V\). For either lift of every
cell \(s\), its eight edges satisfy
\[
             \sum_e 15^{q_e}2^{-12h_e}V(s_e)\le1599 V(s).       \tag{2}
\]
Here \(q_e\) counts the four chosen ones and \(h_e\) the new hits.
All denominators are cleared by \(2^{48}\). The program starts with
ones and raises each label as needed to satisfy both inequalities
using the preceding vector on the left. Only an unchanged vector
passes. All vector entries are checked to be at most \(2^{20}\), so
the sums with eight terms fit in the indicated unsigned 128-bit
arithmetic. The exact check returns

```text
Verified 17808 cells at round 531, largest label 46364
```

Induct on the remaining word length with upper bound
\(V(s)1599^d\). At zero remaining length use \(V\ge1\). For each
particular prefix its lifted residual is fixed before the next
four bits are chosen, so the induction uses just one of the two
inequalities at the cell. This proves the claimed bound.

## 2. A three-chunk test without discarding the initial bits

For integer \(M\to\infty\) set
\[
         L=10000M,\quad K=3L,\quad P=10568M,\quad D=K+P.
\]
In any interval of \(2^K\) consecutive positive integers, count the
starts whose first \(D\) shortcut bits have at most \(M/5\) hits of 111
and whose prefix odd counts satisfy
\[
                  Q_t\ge\theta t-M\qquad (1\le t\le D).        \tag{3}
\]
We claim this count is \(O(2^{7949M})\).

Split the first \(K\) bits into three length-\(L\) chunks. Fix the total
ones in each chunk, and put \(Q=Q_K\). For a chunk beginning at \(j\),
write \(m=K-j,\ n'=Q_{j+L}\), and use the least nonnegative residues
\[
     W=[2^{-m} C(w)]_{3^{n'}},\qquad Z=(2^mW-C(w))/3^{n'}.
\]
Use residue zero for modulus one. The endpoint \(y=T^K x\) satisfies
\[
                      y=\sum_w 3^{Q-n'} W+a3^Q .
\]
This follows from \(2^K y=3^Q x+C(\text{prefix})\). There are only a
bounded number of possible integers \(a\) after the counts have been
fixed, uniformly in the location of the starting interval. Indeed,
writing \(x=B+z\), \(1\le z\le2^K\), subtract
\(\lfloor B/2^K\rfloor 3^Q\) from \(y\). Its new value is between
zero and \(3\cdot3^Q\) since \(C(\text{prefix})<2^K3^Q\).
Each summand is in \([0,3^Q)\). For the continuation word \(v\) of
length \(P\), we also require \(y=-R(v)\bmod 2^P\). A fixed first
\(K\)-bit prefix already determines \(x\bmod 2^K\) and hence at most
one initial integer under consideration.

Use four measures modulo \(2^P\), putting mass \(B(w)\) at the
indicated chunk output \(3^{Q-n'}W\) for each allowed chunk and mass
\(B(v)\) at the continuation residue. Retain for each chunk its
prescribed total ones, its own hit bound \(h\le M/5\), and the
prefix tests in (3) using the known count at its start. One can
drop every restriction on the continuation. For each of the bounded
translation choices the weighted count is at most the product of
the four Fourier fourth norms, by inversion and Hölder with normalized
counting measure on the dual. Each fourth power is the weighted count
of quadruples whose first two outputs sum to the same residue as the
last two. For the continuation apply Section 1 directly, giving
\(O(1599^P)\).

## 3. Where the arithmetic separation is needed

For a chunk fourth moment write \(E\) for the signed sum of its four
carries \(C(w)\), using signs \(+,+,-,-\). The signed sum of the four
\(W\)'s is divisible by \(2^P\). Thus
\[
             E=U-V,\quad 2^{m+P}\mid U,\quad 3^{n'}\mid V,
             \quad |U|,|V|\ll 2^m3^{n'} .
\]
Indeed \(U\) is \(2^m\) times the signed sum of \(W\)'s, and \(V\)
is \(3^{n'}\) times the signed sum of \(Z\)'s. Use
\(C(w)<2^L3^{q(w)}\). Any suffix of length \(d\) has at most
\(2d/3+1+M/5\) ones by disjoint triples. Hence
\[
    C(w)\le 3L\,2^{\gamma(2L/3+M/5)}
        \le 2^{P-\epsilon M}
\]
for all large \(M\), with some fixed \(\epsilon>0\) since
\(\gamma<317/200\) and \((317/200)(20000/3+1/5)<10568\).

As in SEVEN, if \(E\ne0\) and \(U,V\ne0\), the product of absolute
values of the two forms \(U,U-V\) at infinity and of the coordinate
forms at 2 and 3 is
\[
        \ll 2^m3^{n'} 2^{P-\epsilon M} 2^{-m-P}3^{-n'}
                   = 2^{-\epsilon M}.
\]
Passing to a primitive pair cannot increase the product. The height
is at most \(2^{O(M)}\). By the
[p-adic Subspace Theorem, Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf#page=1)
the pairs lie on finitely many rational lines. On each line under
consideration \(|E/U|\) is a fixed positive number, impossible as
\(|U|\ge 2^{m+P}\). The case \(V=0, E\ne0\) is immediately impossible
by the same size bound. This leaves \(E=0\) or \(U=0\), so always
\(3^{n'}\mid E\) for large \(M\).

Here the first chunk needs extra care. For any of the three initial chunks,
(3) gives
\[
        \frac{C(w)}{3^{n'}}
           =\sum_{i:w_i=1}\frac{2^i}{3^{Q_{j+i+1}}}
           \le L 2^{\gamma M-j}.
\]
Thus \(E/3^{n'}\) has \(O(L 2^{\gamma M})\) possible integer values
at \(j=0\) and is zero at \(j=L,2L\) for large \(M\).
For each fixed value of this quotient, the signed sum of the four
\(R(w)\)'s is fixed modulo \(2^L\) since the four local counts agree.
Apply Section 1, paying the quotient count only for the first chunk.

Consequently the weighted count is
\[
              O\left((L+1)^4 2^{\gamma M/4}1599^{D/4}\right).
\]
The polynomial covers the three counts and the quotient prefactor.
Ignoring hits across boundaries can only increase the weight. Every
actual successful tuple has weight at least
\(15^{\theta D-M}2^{-12M/5}\). After removing weights the binary
exponent per \(M\) before the polynomial is bounded above by
\[
  40568\left(\frac{7631}{4\cdot717}
             -\frac{306}{485}\frac{2098}{537}\right)
      +\frac{3231}{827}+\frac{12}{5}+\frac{317}{800}<7949.
\]
This proves the claim.

## 4. Return to arbitrary simple trajectories

Take \(N=\lceil (\log_2 X)/30000\rceil\), enlarge the interval to
\(2^{30000N}\) consecutive integers, and assume \(N\) sufficiently
large. Set \(H=42000\cdot40568N\). Discard the last \(H\) dates at
cost \(O(N)\). Consider the dates in the interval with fewer than
\(N/20\) hits of 7 modulo 8 in the following \(H\) dates, including
the start. The triple 111 starts exactly at a state congruent to
7 modulo 8 by the shortcut formula.

At a node of scale \(M\), the selected original dates have one fixed
time offset and their current states lie in an interval of length
\(2^{30000M}\). Begin with \(M=N\) and offset zero. If
\(M\le N/4\), end the node by simplicity with at most \(2^{7500N}\)
dates. Otherwise test (3). The number of hits in this test is at most
\(N/20\le M/5\). End the passing dates at cost \(O(2^{7949M})\) by
Section 2 and simplicity at that fixed offset.

Split the other dates by first failed time \(t\) and its exact count.
Advance each resulting group by \(t\). Its image lies in an interval
of diameter at most
\[
             2^{30000M-\gamma M}+(3/2)^{40568M}.
\]
The first term bounds the scaled original diameter. For the second
use \(C(\text{word})\le3^t\), obtained by replacing all bits by ones.
Thus this group fits into \(2^{30000M'}\) consecutive integers at
\(M'=\lfloor(1-1/30000) M\rfloor\), for large \(M\).
The linear margins follow from \(\gamma>3/2\) and
\((\gamma-1)40568<30000\). The tree has at most 42000 tests along
a branch since \((1-1/30000)^{42000}\le e^{-1.4}<1/4\), so the
time horizon suffices. The number of nodes is polynomial in \(N\)
since the depth is absolutely bounded and each node has polynomial
branching. The total is \(O(2^{7950N})=O(X^{53/200})\).

Every other original date under consideration charges at least
\(N/20\) hits. Each hit is charged at most \(H\) times. This gives
\(20HJ/N\) and proves (1), with bounded \(N\) handled by simplicity.

For a primitive positive cycle avoiding the class entirely, summing
(1) against the reciprocal on dyadic shells above the minimum \(m\)
gives \(0<A-p\gamma\ll m^{-147/200}\), where \(A\) is the shortcut
period and \(p\) the odd period. Indeed the defect equals the sum
of \(\log_2(1+1/(3x))\) over the odd states. If one uses the additional
external irrationality-exponent bound of three stated in
[Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11),
then \(A-p\gamma\gg_\eta p^{-2-\eta}\) for each \(\eta>0\).
Together with \(\max x\gg p^{200/53}\) this gives
\(\liminf\log(\max x)/\log m\ge147/106\) in any unbounded
family of such cycles. No cycle period is bounded above by this
argument.

## Verification boundary

[Pointwise63Carry.lean](Pointwise63Carry.lean) checks the integer
column gate, residual reduction, abstract iteration and numerical
inequalities. The C++ enumeration is a separate exact computation.
The association of the cells to the word test, arithmetic separation,
Fourier and trajectory arguments are written proofs. Neither an
unconditional occurrence of 7 modulo 8 on an escape nor an effective
waiting-time bound follows.
