# A quantitative lower bound for parity discrepancies at every shift

**PROPOSED written theorem.** Use the positive shortcut map
\(T(2z)=z,\ T(2z+1)=3z+2\). Write \(x_t=T^t x\),
\(b_t=x_t\bmod 2\), and use base-two logarithms except where noted.
Suppose the states through time \(N\) are distinct. For any positive
integer shift \(p<N\), set
\[
       R=\frac{N}{p+\log_2(x+1)},\qquad
       D_p(N)=\#\{0\le t<N-p:b_t\ne b_{t+p}\}.
\]
Then uniformly in \(x,p,N\), as \(R\to\infty\),
\[
      D_p(N)\ \ge\ (1/100-o(1))\log_2 R\,\log_2\log_2 R.       \tag{1}
\]
This includes every escaping trajectory and all shifts \(p=o(N)\)
on such a trajectory. For example, at \(p=1\) it counts changes of
parity. The same lower bound, with \(p=1\) in \(R\), holds for the
number of **even** departures by time \(N\), without the distinctness
assumption.

The estimate comes from an exclusion at all but \(2^{100K}\)
dyadic scales for representations with \(K\) ordered terms.
The count is uniform over all positive starting integers satisfying
the size condition at the scale under test. The positions of the
exceptional scales are ineffective. This gives no positive lower
density and leaves escape and nontrivial cycles open.

### Prior work

[Lyapunov Weaver, Paper 15, v2, Theorem 9](https://rstation.ai/problems/collatz/papers/15)
already establishes the order \(\log t\,\log\log t\) for counted
periodic pieces in odd-exponent words, even for positive rational
starts with an adaptive dictionary under a total division budget.
In particular the even-departure order has this precedent. The methods
share cancellation, ordered rounding and the Evertse–Ferretti interval
theorem. No novelty claim for that order or those ingredients is
intended here. Our formulation counts dyadic scales over **all** signed
representations satisfying (2), with a time-prefix nonvanishing test.
We give an explicit coefficient for discrepancies at varying shortcut
shifts and apply the signed bound to
[binary windows](Pointwise63Frequency.md).

## 1. An arithmetic interval bound

Let \(m\ge1\) be an integer. Let \(q(0)=0\) and let successive
increments of \(q\) on \(\{0,\ldots,m\}\) be either zero or one.
Take a list of at most \(K\) terms
\[
       X_i=2^{u_i}3^{-q(u_i)}\frac{a_i}{3^{d_i}},\qquad
       0\le u_1\le\cdots\le u_s\le m,\quad
       a_i\in\mathbb Z,\quad d_i\in\mathbb Z_{\ge0}.
\]
Write \(\gamma=\log_2 3\) and
\(h_i=\log_2\max(1,|a_i|)+\gamma d_i\). Require
\[
 \begin{split}
   & S=\sum_i X_i\ne0,\qquad v_2(S)\ge m,\qquad
        \sum_i h_i\le 7m/8,\\
   & \sum_{i:u_i\le t}X_i\ne0\qquad(0\le t<m).                 \tag{2}
 \end{split}
\]
**Claim.** For each \(K\ge1\), at most \(2^{100K}\) different
intervals \([2^j,2^{j+1})\), \(j\ge0\), contain any such \(m\).

The external input is
[Evertse and Ferretti, Annals of Mathematics 177 (2013), Theorem 1.2, equations (1.3), (1.5)–(1.7), Lemma 15.3](https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf).
The [general quantitative scale argument](../complexity/Symbolic63Scales.md)
uses a Laurent-space construction to handle repeated dictionary
coefficients charged only once. Here coefficients are charged at **every**
use, with numerator and ternary denominator both charged. The more
restricted forms let us use the interval theorem directly.

### An irreducible zero sum on a long span

Adjoin \(-S\) at time \(m\), last in the list, and give this one
entry cost zero. Split the resulting list into disjoint minimal nonempty
zero sums. For each such group let \(L\) be its last time minus its first
and \(H\) its cost. The spans cover \([0,m]\). Indeed for each integral
cut \(0\le t<m\), some group must have entries both at or before \(t\)
and strictly after it, by the last condition of (2). Thus \(\sum L\ge m\).

Some group satisfies
\[
                       m<30(K+1)L,\qquad H<15L/16.               \tag{3}
\]
For example sum \(30(K+1)L-32(K+1)H-mr\) over groups, where \(r\)
is group size. The sum is positive by (2) and \(\sum r\le K+1\).
Use a group giving a positive term.
[Lean](Pointwise63Intervals.lean) proves this selection by recursive
splitting, with mass measured by the number of cuts with nonzero partial
sum. Common integer units suffice after clearing denominators for the
signed entries. For the real costs the displayed argument applies
directly.

Delete the last entry of this group. Normalize the remaining entries
by dividing by \(2^{u}3^{-q(u)}\) at the first time \(u\) of the group.
They are now
\[
          Y_i=2^{b_i}3^{-c_i}a_i/3^{d_i},\qquad i=1,\ldots,n,
\]
with \(b_1=c_1=0\), and both integer sequences \(b_i,c_i\)
nondecreasing in \([0,L]\). The bound on the \(c_i\) uses the
increment restriction on \(q\). Also
\[
    \sum_i h_i <15L/16,\qquad
    v_2\left(\sum_i Y_i\right)\ge L,\qquad
    \sum_{i\in I}Y_i\ne0\quad(\varnothing\ne I\subseteq\{1,\ldots,n\}).
                                                                    \tag{4}
\]
The valuation follows from the deleted entry, including when that
entry is the compensating \(-S\). The last condition follows from
minimality. We have \(n\le K\), and \(n\ge2\) since a single entry
in (4) would require \(2^L\mid a_1\).

### Only exponentially many profiles

Use the rational field and places \(\infty,2,3\). At infinity and
at three use the coordinate forms. At two replace the first coordinate
by the sum of all coordinates. These bases satisfy (1.6) of the
cited paper. Define
\[
   A_i=\log_2|a_i|/L,\quad D_i=\gamma d_i/L,\quad
   B_i=b_i/L,\quad C_i=c_i/L .
\]
Upper bounds for the base-two logarithms of the local absolute values
of the forms divided by \(L\) are, respectively,
\[
       A_i+B_i-\gamma C_i,\qquad
       -B_i-\mathbf1_{i=1},\qquad D_i+\gamma C_i.                \tag{5}
\]
Their total is less than \(-1/16\) by (4).

Set \(M=256n\). Record the floors of \(M\) times these four arrays
\(A,D,B,C\). In each expression (5), replace a quantity having
positive coefficient by the corresponding floor plus one, divided by
\(M\). Use the floor divided by \(M\) for negative coefficients.
The resulting upper bounds \(t_{iv}\) have total at most \(-1/32\),
since the increase is at most \((4+2\gamma)n/M<1/32\).
For \(A,D\) the sum of the two arrays of floors is at most \(M\).
For \(B,C\) each array is nondecreasing between zero and \(M\).
The number of choices is therefore at most
\[
       \binom{M+2n}{2n}\binom{M+n}{n}^2\le 2^{40n}.
\]
Here \(\binom{r}{s}\le(er/s)^s\) and \(257e<1024\).

For a fixed record let \(\bar t_v\) be the mean of the \(t_{iv}\)
at the given place, and use weights and parameters
\[
    c_{iv}=(t_{iv}-\bar t_v)/16,\qquad
                Q=2^{16L},\qquad \delta=1/(512n).
\]
These weights sum to zero at each place. The sum of their maxima is at
most one, since the ranges of the rounded entries at the three places
are each at most five. This verifies (1.5). At every other place the
coordinates are integral. By the definition (1.3) of twisted height,
\[
       H_Q(Y)\le 2^{L\sum_v\bar t_v}
                      \le 2^{-L/(32n)}=Q^{-\delta}.             \tag{6}
\]

### Counting scales, without locating them

The exceptional subspace in Theorem 1.2 cannot contain \(Y\). It is
proper and is given by zero sums on nonempty sets of coordinates,
by (1.7) and Lemma 15.3 there. This is exactly where (4) is needed.
Thus (6) places \(Q\) in the initial interval \([1,n^{1/\delta})\)
or in one of at most
\[
  \left\lceil10^5\,4^n n^{10}\delta^{-2}
                   \ln(6n\delta^{-1})\right\rceil\le 2^{40n}
\]
intervals \([Q_i,Q_i^\omega)\), where \(\omega=\delta^{-1}\ln(6n)\).
The numerical inequality follows from
\(\ln(3072 n^2)\le3072 n^2\), \(n\le2^n\) and \(n\ge2\).

Each such noninitial interval gives an interval for \(L\) of endpoint
ratio \(\omega\). Since \(L\le m<30(K+1)L\), this involves at most
\(2+\log_2(30(K+1)\omega)\le 21+3K\) dyadic scales of \(m\).
For the initial interval, \(L<32n\log_2 n\), giving the same scale
count. Summing in \(2\le n\le K\) and over the records costs at most
\[
          K\,2^{40K}(1+2^{40K})(21+3K)\le2^{100K}.
\]
This proves the claim. No height bound for any returned subspace or
interval endpoint was used.

## 2. Even departures

Write \(q(t)=\sum_{j<t} b_j\) and \(z_t=2^t3^{-q(t)}\), restarting
time and count at the beginning of a segment. The physical identity
\[
          z_m(x_m+1)=x_0+1+\sum_{0\le t<m:\ b_t=0} z_t        \tag{7}
\]
follows by taking differences of the left side at consecutive dates.
The cleared identity is proved in
[Lean](Pointwise63Intervals.lean) as `even_expansion`.
All contributions are positive, and the cost is \(\log_2(x_0+1)\).
In particular at most \(2^{100K}\) dyadic length scales can have a
positive segment with \(\log_2(x_0+1)\le7m/8\) and fewer than \(K\)
even departures. This conclusion allows repeated states.

## 3. Periodic pieces with varying seeds

Consider a length-\(m\) parity segment which is a concatenation of
\(s\) nonempty pieces. Each piece is part of a periodic word, with
period \(p_i\) allowed to vary. Write \(0=u_0<\cdots<u_s=m\) for
the cuts and \(P=\sum_i p_i\). Suppose that for each piece, the
physical start of the piece is not fixed by \(T^{p_i}\). This condition
does not require the piece length to be at least \(p_i\).

For piece \(i\) starting at cut \(u_i\), use a complete period of its
template beginning there, with \(a\) odd letters. The affine formula
for these prescribed steps is \(2^{p_i} y=3^a x+C\), where
\(0\le C\le 3^{p_i}-2^{p_i}\) by induction. Its unique rational fixed
point is \(r_i=C/(2^{p_i}-3^a)\). Following the template to the end
of the piece takes \(r_i\) to the fixed point \(r'_i\) of the rotated
period. In particular the denominator used for the two fractions is
the same. If the physical start equaled \(r_i\), it would actually
realize the template through a whole period. Indeed the integer endpoint
equation forces the first bit modulo two and then the remaining equation
after one step, by induction. This would contradict the hypothesis
on \(T^{p_i}\).

Set \(D=\prod_i |2^{p_i}-3^{a_i}|\) with \(a_i\) the odd count of
the complete period. Put \(h_i=D r_i\), \(h'_i=D r'_i\). These are
integers with absolute values at most \(3^P\), and \(D\le 3^P\).
Subtracting the two affine formulas through each piece gives
\[
   z_{u_{i+1}}(D x_{u_{i+1}}-h'_i)=z_{u_i}(D x_{u_i}-h_i).
\]
The single subtraction after clearing the powers is
`signed_transfer` in the [Lean file](Pointwise63Intervals.lean).
Consequently
\[
      z_m D x_m=D x_0-h_0+
          \sum_{i=1}^{s-1}z_{u_i}(h'_{i-1}-h_i)+z_m h'_{s-1}.    \tag{8}
\]
Through an interior time \(u_i\le t<u_{i+1}\) the partial sum is
\(z_{u_i}(D x_{u_i}-h_i)\ne0\). There are \(s+1\) terms, with cost
at most
\[
                \log_2(x_0+1)+(s+1)(1+\gamma P).                \tag{9}
\]
If this is at most \(7m/8\), the interval bound applies. The
nonvanishing issue in (8) is real. Repeating an actual positive cycle
forever would otherwise be a counterexample.

## 4. Summing disjoint blocks

In the original prefix consider blocks \([m,2m)\) with \(m\) a power
of two. Suppose
\[
       m\ge 32 K^2(p+\log_2(x+1)),\qquad m\le N/4 .
\]
For \(K\ge2\), the start satisfies
\(\log_2(x_m+1)\le\log_2(x+1)+m\log_2(3/2)\le3m/4\).
If there are at most \(K-2\) discrepancies between bits at distance
\(p\) **both inside this block**, cut just before the later position
of each discrepancy. There are at most \(K-1\) pieces. Each piece
extends to a word with period \(p\), since all comparisons wholly in
it agree. The start of each piece can be followed by \(p\) more
steps in the simple prefix, ruling out a fixed point. Thus (9) is at
most
\[
             3m/4 + 3K^2 p \le 7m/8 .
\]
There are at most \(2^{100K}\) such blocks by (2) and (8).
Likewise, without simplicity and with \(p=1\), at most that many
blocks have fewer than \(K\) even departures by (7).

Put \(J=\log_2 R\) and take, for sufficiently large \(J\),
\[
       K=\left\lfloor (\log_2 J-2\log_2\log_2 J)/100\right\rfloor .
\]
There are \(J-O(1+\log K)\) eligible blocks and \(2^{100K}=o(J)\).
Their internally tested pairs are disjoint across blocks. Summing the
resulting lower bounds proves (1) and the statement about even
departures. In particular the proof can also test different shifts
block by block, subject to a common upper bound on \(p\) in the
choice of eligible blocks.

## Verification boundary

[Pointwise63Intervals.lean](Pointwise63Intervals.lean) uses Lean 4.36.0
and Std. It checks the zero-sum selection with weighted integer costs,
the even-departure expansion, the signed affine subtraction and an
integer cost estimate used in the companion fixed-band argument.
The four axiom reports use only standard Lean axioms. The application
of the interval theorem, the profile count, the periodic templates,
and all asymptotics are written arguments.
