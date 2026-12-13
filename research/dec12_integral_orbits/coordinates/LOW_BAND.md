# Which binary words admit a finite proof of frequent visits?

**PROPOSED.** Use the shortcut map on positive integers,
\(T(2y)=y,\ T(2y+1)=3y+2\). Number binary digits from the units bit,
starting at zero. Fix an integer A at least zero. A hit at depth b is
an **odd** departure with a prescribed nonempty word W, read from high
to low, wholly inside positions \([A,b)\). Count the date only once.
The test is on the b low bits with zero padding. All actual states in
the conclusions about infinite paths eventually exceed \(2^b\).

Call a test successful if for some fixed b there are constants
\(c>0,\ K<\infty\) such that **on every finite ordinary path**,
\[
        Q_n\le(\log_3 2-c)n+K(1+J_n),                         \tag{1}
\]
where Q counts odd departures and J counts hits in n shortcut steps.
The following is the full list of successful tests.

| Word | Allowed A |
| --- | --- |
| 1 or 11 | Every A |
| 111 | Exactly \(0\le A\le9\) |

Every success proves positive lower frequency on each hypothetical
escape and on all sufficiently high positive cycles. Failure of (1)
leaves those frequency questions open. The witnesses for failure are
**varying** ordinary finite prefixes of negative rational cycles.

In particular the three consecutive ones at \(A=0\) can be seen in
just six bits. For \(x\le 2^h\) and states \(x,T x,\ldots,T^n x\)
all at least 128, let J count those dates with 111 in the lowest six
bits, and let L count visits to
\[
                  \{7,15,39,57,63\}\pmod {64}.
\]
Each of these five residues counts toward J. We prove
\[
            33n\le161h+384+512J,\qquad n\le161h+320+416L.       \tag{2}
\]
These full finite inequalities are [checked in Lean](LowBand.lean).
In particular the lower frequency of the six-bit event on an escape
is at least \(33/512\), and that of the five residues is at least
\(1/416\). The denominators count **all** shortcut dates.

The starting point is [PR 229, the five-bit calculation in §3](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/pointwise/Pointwise63Absolute.md)
and its [positive frequency result for 11](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/pointwise/Pointwise63Sparse.md).
Its [arbitrary-word lower bound](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/pointwise/Pointwise63Frequency.md)
has order \(\log n\log\log n\). The new calculation below treats 111
and determines the boundary for all words under criterion (1).

## 1. An exact sign test for the finite criterion

For a fixed depth b use vertices \(x\bmod m\), \(m=2^b\).
The two edges from each vertex are obtained by taking its two lifts
modulo \(2m\), applying T and reducing modulo m. Mark a vertex by
its odd bit and whether it is a hit. Then (1) holds exactly when
**every directed cycle with no hit has odd proportion below**
\(\theta=\log_3 2\).

For sufficiency, take \(\alpha<\theta\) at least the maximum odd
proportion on hit-free simple cycles. Remove cycles from each hit-free
part of a path. At most m departures remain in each part. Thus
\(Q_n\le\alpha n+(m+1)(1+J_n)\).
On a positive escape, for every \(S>1\), a fixed tail stays above S.
The height on a length n segment beginning there is at most
\(x(3+1/S)^{Q_n}2^{-n}\) and at least one.
Take S sufficiently large that \(\log_{3+1/S}2>\alpha\).
This gives the asserted positive lower proportion, also on any cycle
above the same S.

For necessity, take a hit-free cycle with odd count q and length p
with \(3^q>2^p\). Equality is impossible by unique factorization.
If its word of branch choices has affine offset C, its rational
fixed point is
\[
                    -C/(3^q-2^p)<0 .
\]
Here the word sends y to \((3^q y+C)/2^p\), and C is positive
because at least one step is odd. At every vertex the congruence
\(2x_{i+1}\equiv 3^{e_i} x_i+e_i\pmod {2m}\) holds, with
\(e_i=x_i\bmod2\). Composing modulo m gives the displayed
rational residue since the denominator is odd. Rotating gives it
at every date, so the branches agree with the rational orbit.
Conversely any such rational cycle gives a directed cycle.
For each n choose a positive ordinary source congruent to the
rational point modulo \(2^{b+n}\). Each step loses at most one
bit of agreement, so this copies the chosen vertices for n steps.
Arbitrarily many laps contradict (1). This argument characterizes
the uniform finite test even if one allows constants or a proof
method unrelated to this graph.

## 2. Three consecutive ones

A small integer potential P on residues gives the check
\[
        8 e(x)+P(Tx)\le5+P(x)+52\,1_{\rm hit}(x),
             \qquad 0\le P\le49 .                                \tag{3}
\]
It suffices to check the \(2^{b+1}\) lifts. [threes.cpp](threes.cpp)
starts at zero and updates each non-hit vertex to the nonnegative
part of the larger successor value plus \(8e(x)-5\). Hit vertices
stay at zero. After stabilization it evaluates every inequality
afresh with the word tested bit by bit. The results are as follows.

| A | b | Update rounds including final check | Maximum P |
| --- | --- | --- | --- |
| 0 | 6 | 5 | 6 |
| 1 | 8 | 8 | 10 |
| 2 | 9 | 21 | 17 |
| 3 | 13 | 24 | 20 |
| 4 | 13 | 38 | 23 |
| 5 | 16 | 63 | 35 |
| 6 | 19 | 91 | 49 |
| 7 | 20 | 77 | 47 |
| 8 | 21 | 77 | 47 |
| 9 | 22 | 87 | 49 |

Sum (3) and use \(5/8<\theta\).
For a finite version, on a segment above 128 every odd-step
multiplier is at most \((385/128)/2\).
Since \(385^{161}<2^{1383}\), positivity of the terminal state
and \(x\le2^h\) give
\[
                     161 n\le256 Q_n+161 h .
\]
Thus \(n\le161h+1568+1664J_n\) for each displayed band.

At \(A=0\) the Lean file uses two separate potentials of sizes
3 and 10. Their inequalities, after summation, are
\(2Q_n\le n+3+4J\) and \(8Q_n\le5n+10+13L\).
The same lower bound on \(Q_n\) proves (2).

## 3. Why the list ends

Any W containing a zero is missed at the negative fixed point
\(-1\). For at least four consecutive ones use the cycle of
\(-29/11\), whose successive numerator magnitudes over 11
are \(29,38,19,23\). Its odd rate is \(3/4\).
For 111 when \(A\ge10\) use the cycle of \(-2743/23\).
The successive numerator magnitudes over 23 are
\[
\begin{split}
 &2743,4103,6143,9203,13793,20678,10339,15497,23234,\
 &11617,17414,8707,13049,19562,9781,14660,7330,3665,5486 .
\end{split}
\]
There are twelve odd steps in nineteen, and \(3^{12}>2^{19}\).
The signed update of a positive magnitude r over a fixed odd d
is \((3r-d)/2\) at odd r, and \(r/2\) otherwise.

For clarity, the infinitely many bit locations in these two
examples have a finite verification. To test a run of l ones
ending just below k, use the fraction
\(((-r/d)\bmod 2^k)/2^k\). A run requires a value at least
\(1-2^{-l}\). Once \(2^k>r\) the fraction is
\[
             \frac{u-r/2^k}{d},\qquad u=r 2^{-k}\bmod d,
                  \quad 1\le u<d .
\]
At d equal to 11 one has \(u\le10\). At d equal to 23,
on the indicated cycle, \(u\le18\) since the odd magnitudes
are in the subgroup generated by two. Both ratios are too small.
[obstruction.py](obstruction.py) checks the complete residue orbit
and checks the earlier k directly, starting at \(A+l\) with
\(A=0,10\) respectively. This proves the required misses for all
larger A. At \(A=0\), depth six for 111 is minimal. The cycle
\(-5,-7,-10\) misses this word at depth five.

## 4. The two shorter words

Here is an argument for (1) allowing b to depend on A, using the
PR 229 calculation above. Take \(a=A+11\), \(b=3a+10\), and
test for 11 up through position \(b+8\).
Suppose an avoiding rational cycle had odd proportion above
\(\theta\). Call an odd date regular if its previous and next
odd dates are both within eight steps on the periodic path.
There is a regular date, since otherwise each odd date is incident
to a gap longer than eight, giving odd proportion at most \(2/9\).

At a regular date let r be the residue modulo \(2^b\). Then
\(1\le r<2^a\). In fact at any \(a\le j<b\), take the
five-bit windows beginning at low positions \(j-3+s,j-3,j-3-t\)
on the previous, current and next odd states with gaps s,t.
They lie in the tested band. Their integer values X,Y,Z satisfy
\(Y=3X+u, Z=3Y+v\) modulo 32, where \(0\le u,v\le2\).
For this carry identity, use sufficiently many low bits of the
rational states as ordinary representatives and divide the odd
equations at the specified cuts. With no adjacent ones the
possible Y are \(0,1,2,5,16,17,21\), by the finite calculation
in [obstruction.py](obstruction.py). Bit three is always zero.

For the interval between consecutive regular dates, let s be its
length and q its odd count, counting the first date only.
Every intermediate odd date touches a gap longer than eight,
so \(q\le1+s/4\). Write \(r,r'\) for the two regular residues.
We claim \(2^s r'>3^q r\). This follows at once when
\(s\ge a+2q\). Otherwise \(s<2a+4\), \(q<a/2+2\).
The affine carry satisfies \(0<C<2^s3^q\), whence
\[
  0<3^q r+C<3^q(2^a+2^s)<2^{3a+10}=2^b .
\]
The congruence \(2^s r'\equiv3^q r+C\pmod {2^b}\) gives the
strict inequality. Multiplying round the cycle contradicts the
postulated odd proportion. This proves success for 11 and hence
for 1.

## Replay and boundary

From this directory with Lean and Mathlib 4.36.0 run

~~~sh
lean -DwarningAsError=true LowBand.lean
c++ -std=c++17 -O3 -Wall -Wextra -Werror threes.cpp -o /tmp/threes
/tmp/threes
python -B obstruction.py
~~~

The Lean file proves the generic (3) transfer in the more general
form with arbitrary toll and potential, and proves (2) including
all arithmetic tests for those two masks. The ten graph computations
are a separate C++ check. The sign equivalence, arbitrary positions
and limiting claims are written mathematics. A bound on the frequency
of these physical words leaves both failure modes of Collatz open.
