# Two sparse lifts at separated totals

**PROPOSED arithmetic lemma for [ALL.md](ALL.md).** Two proposed
values of the total clock, differing by h, require many jumps in
a window of dates comparable to h. The clocks on the two paths
can differ. This is a use of the signed-sum method of
[SPANS](../section/SPANS.md), with two interleaved exponent lists.
Only qualitative separation is needed.

## 1. A scale lemma

Let d and b be the distinct primes 2 and 3 in either order.
Fix \(C\ge1,\ \delta>0\) and a bound K on the number of terms.
There cannot be arbitrarily large integers N with a signed sum
\[
       X_i=z_i d^{a_i} b^{-c_i},\qquad
       0=a_1\le\cdots\le a_k\le N,\qquad |c_i|\le CN,\quad k\le K,
\]
having integer exponents, nonzero integer \(z_i\), and
\[
 v_d\left(\sum_i X_i\right)\ge N,\qquad
     \sum_i\log_d |z_i|\le(1-\delta)N,                           \tag{1}
\]
if every prefix ending at a **complete exponent tie** has
nonzero sum. This includes the whole list. No order restriction
is imposed on the \(c_i\).

For completeness we spell out the deduction from
[Evertse–Ferretti, Theorem 2.3 and Lemma 15.3](https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf).
As in SPANS §2, remove minimal nonempty vanishing subsums until
the remaining list has no such subsum. The remaining list is
nonempty. Give each removed list its interval between smallest
and largest a, and the remaining list the interval from its
smallest a to N. These intervals cover \([0,N]\), since
otherwise cutting in an uncovered open interval away from
the exponents gives a vanishing complete prefix. Delete one
term of maximal a from each removed list. Its residual sum
has d-order at least that maximal a, and no nonempty subset
vanishes. By the covering and (1), one residual list, including
the possibility of the final remaining list, has interval
length minus its log coefficient cost at least \(\delta N/K\).

Subtract the left endpoint from its a values. For this list
of m coordinates \(Y_i\), with new powers \(e_i\), we have
\(e_1=0\) after ordering and
\[
   v_d\left(\sum_i Y_i\right)\ge L,\qquad
               \sum_i\log_d|z_i|\le L-\delta N/K
\]
with L the interval length. Its size m is at least two since
an integer's d-order cannot exceed its base-d log magnitude.

Suppose these examples persist. Take a subsequence with m
fixed and all of \(e_i/N,c_i/N,(\log_d|z_i|)/N,L/N\)
converging. Use coordinate forms except at d, replacing the
first there by the sum. Bounds for base-d log absolute form
values divided by N are
\[
 \frac{e_i-c_i\log_d b+\log_d|z_i|}{N}\quad(\infty),\qquad
 \frac{c_i\log_d b}{N}\quad(b),\qquad
 \begin{cases}-L/N&i=1,\\-e_i/N&i>1\end{cases}\quad(d).
\]
Use zero at other places. The limits \(w_{iv}\) have sum at
most \(-\delta/K\). Subtract the mean in each place and
divide by a large fixed A, so the resulting exponents have
zero sum at each place and the sum of their maxima is at most
one. In the notation of the cited theorem use height parameter
\(d^{AN}\). These exponents and forms satisfy (2.4)–(2.10)
there, with at most \(2m\) forms, and determinant and form
heights one. The twisted height in (2.13) is at most
\(d^{N(-\delta/(Km)+o(1))}\). Thus the saving exponent
\(\delta/(2AKm)>0\) suffices after increasing A if necessary.

With **fixed** data on this subsequence, Theorem 2.3 puts
all sufficiently late examples in the exceptional subspace,
since the finite list of remaining intervals has bounded
upper ends. Lemma 15.3 for the coordinate and sum forms
requires a vanishing nonempty coordinate subsum there.
This contradicts the selected list. This proves the scale
lemma. In particular its conclusion is uniform even though
no numerical threshold is supplied.

## 2. Applying the lemma to two totals

Use \(Q=d^2,\ b=b_*\) from [ALL §1](ALL.md).
Take a common integer k with \(Q\nmid k\), and two proposed
totals T and \(T'\), with \(H\le T-T'<2H\). The calculation
uses only clocks through an initial window and their proposed
totals. They need not be extended to complete strings.
Write \(T_i,T'_i\) for their prefix sums and use (2) of ALL.

Fix a sufficiently small constant \(\gamma>0\), chosen so
\(\gamma\log Q<(\log b)/2\). Let
\(m=\lfloor\gamma H\rfloor\), \(l=\lfloor m/10\rfloor\).
Assume for both paths
\[
   T_m\le H/4,\qquad \max_{i<m}t_i\le\sqrt H,                   \tag{2}
\]
and the same primed. Then the **sum** of the jump counts on
\([l,m)\) tends to infinity uniformly as H tends to infinity.

Indeed put \(h=T-T'\). At each \(l\le j\le m\) the rational
\[
         b^{h-T_j}Y_j-b^{-T'_j}Y'_j                              \tag{3}
\]
is divisible by \(Q^j\) over d-integral rationals because
the two terms reduce to the same \(k b^{-T'}\).
It is nonzero. The first term has magnitude at least
\(b^{3H/4}\) since \(Y_j\ne0\), and the second has magnitude
at most \(Q^m\). Expand (3) from l to m by adding the terms
\[
           Q^i\big(b^{h-T_{i+1}}a_i-b^{-T'_{i+1}}a'_i\big)
                              \qquad(l\le i<m)
\]
to its value at l. Use each nonzero summand separately,
including the two initial terms. All complete prefixes
are nonzero by (3). The initial coefficients cost at most
\(4l\) in base-d logs, and if the total number of jumps
were bounded the others would cost \(O(\sqrt H)\) by (2).
The exponents of b are \(O_\gamma(m)\). Apply §1 with
\(N=2m\) and, for example, \(\delta=1/2\).
This proves the asserted separation.

## 3. A packing consequence

Fix any constant C. For a given large n and fixed k,
consider possible totals T in \([0,Cn]\) with a path of
length n as in ALL (2), at most \(C\log n\) jumps, and
(2) above holding at all integer scales
\[
       (\log n)^4\le H\le Cn .
\]
Take \(\gamma\) still smaller so \(\gamma C<1\).
Then the number of such totals is \(n^{o(1)}\), uniformly
in k and without specifying any clocks. The hypothesis
on regularity can instead be imposed at just the scales
used in the following proof.

Fix an integer \(A\ge4\) and take H among the powers of A.
For pairs of totals whose difference lies in \([H,AH]\),
the proof of §2 works on the **same** window \([l,m)\)
with the upper bound on b exponents adjusted by a fixed
factor depending on A. Thus the summed count there is at
least some \(g_n\to\infty\) simultaneously on the scales
in the indicated range. For each total choose just one
witness path. Mark a scale for that total when at least
\(g_n/2\) jumps occur in its window. Each date occurs in
only a bounded number of these windows, so there are
\(o(\log n)\) marks per total.

There are \(\exp(o(\log n))\) possibilities for the set of
marks by the binomial bound. For a fixed set of marks use
nested aligned intervals of lengths \(AH,H\), from the
largest scale down. A parent interval of length \(AH\)
has A children of length H. On an unmarked scale, all
candidate totals inside the parent have diameter less
than H by separation, so at most **two** children occur.
On a marked scale allow all A. The end losses are a constant
number of initial intervals and a factor \(O_A((\log n)^4)\)
at the bottom. The resulting bound is
\[
                  n^{\log 2/\log A+o(1)} .
\]
Take A arbitrarily large after the limit. This proves the
claim.
