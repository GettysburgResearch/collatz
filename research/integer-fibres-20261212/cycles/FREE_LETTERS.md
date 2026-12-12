# A common difference freezes enough letters to leave fewer than square-root many words

**Proposed written theorem with finite checks.** In a primitive odd
cycle of p dates and minimum s assume
\[
  2^{a_i}x_{i+1}=3x_i+1,\quad a_i\ge1,\quad s\le x_i<4s,\qquad
              s^{1/3-o(1)}\le p\le s^{2/5},\qquad s\to\infty .
                                                                  \tag{1}
\]
We use the rank facts from [RANK_MASK §1](RANK_MASK.md). As in
[RANK_MOMENTS](RANK_MOMENTS.md), the length range can be supplied
by AXES and the reported external bound on the irrationality exponent
of \(\log_2 3\) cited there, whose formalization we have not replayed.
The proof under (1) uses neither of those inputs.

Put \(\gamma=\log_2 3\), and use binary logarithms. Write
\(Y_i=c_i x_i\in[2s,4s)\), \(c_i\in\{1,2\}\). Define
\[
 T=\lfloor s^{0.001}\rfloor,\quad k=\lfloor0.58\log_3 s\rfloor,
     \qquad N=\lceil\log_3(16s)\rceil .
\]
Use cyclic indexing. A positive proportion of all dates i have at
least \(s^{0.028}\) partners j for which all the following hold.

* On the first k departures \(c_{i+t}=c_{j+t}\), and
  \(H=Y_i-Y_j\ne0\) is divisible by a power of two
  \(\asymp s^{0.58}\).
* There are at least \(s^{0.001}\) pairs \((u,v)\), including
  \((i,j)\), with all their radius-T windows disjoint, with a
  common winding calendar, and with
  \[
      Y_{u+t}-Y_{v+t}=Y_{i+t}-Y_{j+t}\qquad(-T\le t\le T).
  \]
* On **every N consecutive departures** in this common calendar
  the following extra conclusion holds. Use the letters from
  [PAIR_FIBRES](PAIR_FIBRES.md). The common signed differences
  of the tags on each letter determine both symbols if the
  difference is nonzero. Call all other letters free. Then
  \[
               \boxed{\quad \prod_{\text{free letters}} a
                                     < s^{0.4985} .\quad}         \tag{2}
  \]
  Here a is the alphabet size, either 2 or 3. In particular,
  using only the letter restrictions and the common signed
  differences, the possible **ordered pairs of tag words** on
  this block number less than \(s^{0.4985}\). An ordered choice of
  *two* representations of that difference has fewer than
  \(s^{0.997}\) possibilities on this block, even including
  arbitrary words obeying just those same local restrictions.

Without any coincidence information the one-word alphabet size
is \(s^{0.52224\ldots+o(1)}\). The point of (2) is a uniform bound
on the full remaining alphabet after forcing, independent of how
few cycle dates might actually use it. The window and multiplicity
parameters here differ from PAIR_FIBRES.

## 1. A uniform bound for the multiplicity of a difference

For every nonzero integer h we have
\[
    \boxed{\ \#\{(i,j):Y_i-Y_j=h\}
                           \ll p^{2/3}+p^3/s .\ }                  \tag{3}
\]
We give an elementary second derivative argument. Write \(y_r\)
for the labels in increasing rank order. By the rank properties
we have \(y_r=2s\,2^{r/p}+O(p)\) for
\(0\le r<p\). It suffices to take \(h>0\). If
\(y_{r+g}-y_r=h\), then
\[
 G=ph/s,\quad g\asymp G,\qquad
 r=f(g)+O(p^2/h),\quad
 f(v)=p\log_2\!\left(\frac{h}{2s(2^{v/p}-1)}\right).
\]
Indeed the main term of the difference has size \(\asymp sg/p\)
and dominates the error by (1). For each fixed g this gives
\(O(1+p^2/h)\) possible values of r. Thus if \(G\le p^{2/3}\), or
\(h\le C p^2\) for any fixed C, the bound follows already by
\(G p^2/h=p^3/s\). In the remaining case there are \(O(1)\)
possible r per g. For g in the indicated range,
\[
 f''(v)=\frac{\ln2}{p}\frac{2^{v/p}}{(2^{v/p}-1)^2}
                     \asymp \frac p{G^2}\qquad(v\asymp G,\ v\le p).
\]

Choose an integer
\[
       J\asymp\min\{h/p^2,(G^2/p)^{1/3}\}
\]
with a small enough constant factor that all hits have
\(\|f(g)\|_{\mathbb R/\mathbb Z}\le1/(2J)\), taking C large
enough above. The Fejér kernel
\(J^{-1}|\sum_{u<J}e(u t)|^2,\ e(w)=\exp(2\pi\mathrm i w)\),
is \(\gg J\) on this interval about zero by the sine formula.
Its expansion shows that the hit count is
\[
       \ll \frac GJ +\frac1J \sum_{1\le u<J}
                    \left|\sum_g e(u f(g))\right|,               \tag{4}
\]
with g over an interval containing all candidates,
\(g\asymp G,\ g\le p\).

For completeness put \(F=u f,\ \lambda=up/G^2=o(1)\).
Then \(\lambda\ll F''\ll\lambda\) on the interval. The parts
where \(F'\) is within \(\sqrt\lambda\) of an integer use
\(O(G\lambda+1)\) intervals, each of length
\(O(\lambda^{-1/2})\). On each complementary interval the sum
of \(e(F(g))\) is \(O(\lambda^{-1/2})\). Indeed, after removing
one endpoint if needed, the first differences
\(w_g=F(g+1)-F(g)\) are increasing and belong to
\([m+\sqrt\lambda,m+1-\sqrt\lambda]\) for one integer m.
Sum the identity
\[
 e(F(g))=\frac{e(F(g+1))-e(F(g))}{e(w_g)-1}
\]
by parts. Both the maximum and the total variation of the reciprocal
denominator are \(O(\lambda^{-1/2})\), by its expression as a
constant plus a constant times \(\cot(\pi w_g)\).
The resulting bound \(O(G\sqrt\lambda+\lambda^{-1/2})\)
in (4) gives
\[
       \ll G/J+\sqrt{Jp}+G/\sqrt{Jp}
                   \ll p^{2/3}+p^3/s ,
\]
since \(G\ll p\) and \(G p^2/h=p^3/s\). This proves (3).


## 2. Counting signed words with too much freedom

On a fixed calendar, write \(2^{b_i}Y_{i+1}=3Y_i+c_i\).
The winding ones are isolated, and we pair each with the
following winding two when both are in the block. Use singletons
elsewhere. A pair allows just \(11,12,22\), since \(c_i\le c_{i+1}\)
at winding one. Each nonzero signed difference specifies both
symbols at a letter. There are \(a(a-1)\) such differences, and
only one zero difference. For a signed word d let \(A(d)\)
be the product in (2). Hence
\[
                 \sum_d A(d)^5=\prod_{\rm letters}
                                             (a^5+a(a-1)).
\]
This sums over all formally allowed signed words. Thus the number
with \(A(d)\ge s^{0.4985}\) is at most
\[
 s^{-5(0.4985)}
       \prod_{\rm letters} a^5(1+a(a-1)/a^5)
                     \ll s^{0.1382}.                             \tag{5}
\]
In detail, the counts of singles and pairs are
\(r N+O(1),t N+O(1)\), respectively, with
\(r=2\gamma-3,\ t=2-\gamma\). Indeed the total winding on
any such interval is \(\gamma N+O(1)\). Put
\[
  \delta=(r+t\gamma)/\gamma <0.5224,\qquad
  \xi=(3r/2+5t\gamma/3)/\gamma<0.8528.
\]
The exponent in (5) is bounded by
\[
 5(\delta-0.4985)+
       \frac{r\log(17/16)+t\log(83/81)}{\gamma}<0.1382 .
\]
We used
\(\log(17/16)<7/80,\ \log(83/81)<22/625\) and
\(1.5849<\gamma<1.585\).

For each such d and calendar, the endpoint difference is
determined modulo \(3^N\) by iterating the signed recurrence.
This determines it as an integer since it lies in
\([-2s,2s]\). For distinct dates the endpoint difference is
nonzero by primitivity and injectivity of folding. Thus, for a
fixed offset of the N-block, the number of distinct-date pairs
with common winding and failing (2) is at most
\[
               O\big((N+1)s^{0.1382}(p^{2/3}+p^3/s)\big).         \tag{6}
\]
Here there are at most \(N+1\) winding words by the rank rotation.
The two endpoints determine the two starts by cyclic translation.

## 3. Selecting rich fibres and excluding the bad blocks

We repeat the selection with changed constants to specify all
probability losses. Write \(p=s^\alpha\), so
\(1/3-o(1)\le\alpha\le2/5\). Take i uniform on the cycle.
Write B for the winding calendar on \([-T,T)\) around i,
P for its tag word on \([0,k)\), and draw j independently given
\((B,P)\), with the same conditional distribution. Each ordered
pair has probability \(1/(p L_{B,P})\), where \(L_{B,P}\)
is the size of the corresponding class.

There are \(O(T)\) calendars and at most \(O(s^{0.58\delta})\)
prefixes per calendar. This follows from the rank rotation and
letter counts, now on k dates. Discard pairs with
\[
                 L_{B,P}<s^{\alpha-0.0011-0.58(0.5224)}.
\]
Their probability is \(O(s^{-0.0001})\). On the rest the class
size exceeds \(s^{0.028}\) by a fixed power, so the probability
of temporal distance at most \(2T\), including equality, is
negligible. By (6), a union bound over the \(O(T)\) block
positions costs at most
\[
  O\big((N+1)s^{0.0021+0.58(0.5224)+0.1382-2\alpha}
                        (s^{2\alpha/3}+s^{3\alpha-1})\big)
                                =o(1).                            \tag{7}
\]
In fact both exponents after expansion are below \(-0.001\)
eventually. We have used the probability bound for a pair in
the retained classes. No uniformity within the set in (6) is
needed.

To see that enough differences are repeated, put
\[
       H_t=Y_{i+t}-Y_{j+t},\qquad d_t=c_{i+t}-c_{j+t}.
\]
The prefix equality means \(Q\mid H_0\) with Q the power of two
given by the prefix winding, \(Q\asymp s^{0.58}\). Conditional
on B, a signed word on the preceding
\(m=\lceil\log_3(8s/Q)\rceil=0.42\log_3 s+O(1)\)
dates determines \(H_0\) modulo \(3^m\). This identifies \(H_0\)
since Q is coprime to 3 and \(Q3^m\ge8s\).

Use \(\mathcal H\) for entropy. By the independent-draw
estimate of [PAIR_FIBRES §2](PAIR_FIBRES.md),
\[
          \mathcal H(H_0\mid B)
                        \le0.42\xi\log s+O(1).                   \tag{8}
\]
Indeed, conditional on \((B,P)\) each letter has probability
of equality at least \(1/a\) by Cauchy. The same holds conditional
on B. Compare to the distribution assigning probability \(1/a\)
to zero, \(1/a^2\) to each nonzero difference. Cross entropy
is at most \((2-1/a)\log a\) at that letter. Add and use the
counts on m dates.

For given \(B,H_0\) there are \(O(T)\) possibilities for \(H_T\)
by iterating \(2^{b_t}H_{t+1}=3H_t+d_t\), since
\(2^{\sum b}\asymp3^l\) on every interval of l dates in B and
\(|d_t|\le1\). The common integers \(H_T\) and B recover all
earlier differences and signed tags in the window by backwards
reduction modulo 3. Define a class by recording
\[
               C=(B,H_0,H_T,\lfloor\log L_{B,P}\rfloor)
\]
and put \(R_C\) equal to its size in ordered pairs. Then
\[
 \begin{split}
    \mathbb E\log R_C
       &\ge \mathcal H(i,j)-\mathcal H(C)\\
       &\ge (2\alpha-0.58\delta-0.42\xi-0.003)\log s
                                                  -O(\log\log s)\\
       &>0.0024\log s .
 \end{split}                                                     \tag{9}
\]
Here \(\mathcal H(i,j)=2\log p-\mathcal H(B,P)\) by the
conditional draw. Two calendar costs and the growth from
\(H_0\) to \(H_T\) cost \(3\log T+O(1)\). The last coordinate
of C costs \(O(\log\log s)\). All comparisons are for sufficiently
large s.

Since \(R_C\le p\) by the uniqueness of a partner at given
difference, the probability of classes with \(R_C\ge s^{0.0022}\)
is bounded below by a positive constant. The extra coordinate
ensures pair weights within one class differ by at most a factor
of two. Classes in which at least half the pairs have temporal
distance at most \(2T\) therefore have negligible probability
by the earlier exclusions. After all exclusions we retain a
positive probability of pairs with (2) and at least
\(s^{0.0022}/2\) far pairs in their class. Every pair in the
same class has precisely the same signed words.

A fixed positive proportion of first dates i must then have
a fixed positive proportion of their class \(L_{B,P}\) retained
as partners. The size bound above gives the required count of
partners. Starting with each retained pair, greedily keep far
pairs from its class whose windows are disjoint from those already
chosen. A selected pair removes at most \(4(4T+1)\) candidates,
since every date occurs at most once in each role for fixed
difference. This yields at least \(s^{0.001}\) pairs as claimed.

## Verification and scope

[FreeLetters.lean](FreeLetters.lean) verifies the full weighted
word count for any list of alphabet sizes, the resulting tail
bound, uniqueness for the nonzero triangle differences, and
the numerical inequalities. All five printed axiom reports
on Lean 4.36.0 with Mathlib and warnings as errors contain only
\(\texttt{propext}\), \(\texttt{Classical.choice}\) or
\(\texttt{Quot.sound}\). The derivative estimate, entropy
argument and asymptotic deductions are written proofs.

The free count in (2) pertains to words on one block after the
signed word has been specified. It imposes no such bound on
the number of signed words in general. A common large family
on many blocks has not been ruled out.
