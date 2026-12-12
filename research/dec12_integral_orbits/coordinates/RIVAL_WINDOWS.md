# How a single escaping grade would fill its real intervals

**Proposed written theorem.** This concerns an escaping component
of the positive odd map
\(Sx=(3x+1)/2^{v_2(3x+1)}\). All its members below are odd
positive integers coprime to three. Grades count odd steps.
Two members have the same grade if they meet after the same number
of odd steps. Each application of S increases grade by one.

For the construction and its elementary estimates we use
[PR 235, COMPONENT §§1,3](https://github.com/GettysburgResearch/collatz/blob/0d1e6079cc6b1f26e60fcf65512e3a5a75982846/research/orbit-arithmetic-20261212/law/COMPONENT.md).
Write
\[
 H(x)=\lim_{n\to\infty} 2^{T_n(x)}3^{-n}S^n x,\qquad
 T_n(x)=\sum_{k<n}v_2(3S^k x+1),\qquad
 M_i=\min_{\text{grade }i}H .
\]
Set \(\gamma=\log_2 3\) and
\[
 M_{i+1}=3\,2^{-d_i} M_i,\qquad
 G_n=\sum_{i<n}d_i,\qquad b=\limsup_{n\to\infty}G_n/n .
\]
Here \(i\ge0,\ 1\le d_i\le4,\ M_i\to\infty,\ 1\le b\le\gamma\).
The minima need not form an orbit. At fixed grade i the values
of H are of the form \(2^jM_i\) with integral \(j\ge0\). The
result is unchanged by a fixed shift of the grade origin.

[LADDER §4](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/noether/LADDER.md)
already gives the upper counting exponent at each fixed grade
and for the union of all nonnegative grades, with a barrier
argument and the optimized lower bound of PR 215. We give an
alternative derivation at one grade to study **where** the
states in each shell would lie. The additions here are the
real-interval spectrum (2), lower bounds at every large shell
and the corresponding result on formal references in §6.

## A counting law

Let \(N_d\) be the number of grade-zero members z with
\(H(z)=2^d M_0\). Then
\[
 \boxed{\quad
 \limsup_{d\to\infty}\frac{\log_2 N_d}{d}
    =\limsup_{X\to\infty}
        \frac{\log_2\#\{z\le X:\text{grade }0\}}{\log_2 X}
    =s_b,\qquad
                2^{b s_b}=3(2^{s_b}-1),\quad 0<s_b\le1 .
 \quad}                                                         \tag{1}
\]
If \(G_n/n\to b\), both are limits. In general both lower limits
are at least \(s_{\liminf G_n/n}\). Equivalently the abscissa
of convergence of \(\sum_{\text{grade }0} z^{-s}\) is determined
by \(\liminf_n n^{-1}\log_2 M_n=\gamma-b\).
In particular any subsequence with \(M_n=2^{o(n)}\) forces
upper counting exponent **one** at every fixed grade.

There is a local version. Put
\[
 \mathcal B(a)=a\log_2a-(a-1)\log_2(a-1),\qquad
 f(a)=\mathcal B(a)-\gamma .
\]
For \(b<\gamma,\ 2\le a<\infty\), put \(r=(a-\gamma)/(a-b)\).
Count only z whose distance below the right endpoint \(2^dM_0\)
lies in the specified range,
\[
 N_d(r,\eta)=
 \#\{z:\text{grade }0,\ H(z)=2^d M_0,\
       2^{(r-\eta)d}\le H(z)-z\le 2^{(r+\eta)d}\}.
\]
Then, interpreting the log of zero as minus infinity,
\[
 \boxed{\quad \lim_{\eta\downarrow0}\limsup_{d\to\infty}
       d^{-1}\log_2 N_d(r,\eta)=\frac{f(a)}{a-b} .\quad}          \tag{2}
\]
If \(G_n/n\to b\), the same result holds with the lower limit.
At \(a=2\) this exponent is exactly r. Thus a real interval of
length \(2^{rd+o(d)}\) at the end of the shell would contain
\(2^{rd-o(d)}\) distinct members. This says nothing about positive
density in such an interval. The maximum exponent in (2) occurs
at \(a=(1-2^{-s_b})^{-1}\). We make no claim of a matching
upper rate at \(a<2\).

The statements rely on the written entropy estimates in
[MOVING_PRESSURE](../ladder/MOVING_PRESSURE.md) and PR 231,
including [MULTIPLICITY](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/MULTIPLICITY.md)
and [MAXIMUM](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/MAXIMUM.md).
The cut below adapts the argument of
[COMPETITORS](../ladder/COMPETITORS.md) to an entire escaping
grade. Only an upper bound on the **initial** averages is needed.
Neither a fixed reference orbit nor control on every interval
is required.

## 1. Exact coordinates of one competing path

For such a z put \(z_i=S^iz,\ h_i=v_2(3z_i+1),\ T_i=T_i(z)\).
Define \(j_i\) by \(H(z_i)=2^{j_i} M_i\), and let
\(A_i=H(z_i)-z_i\). Then
\[
 \begin{split}
 j_i&=d+G_i-T_i\ \ge0,\\
 A_i&=\tfrac13(1+2^{h_i}A_{i+1})
       =\tfrac13\sum_{k\ge i}2^{T_k-T_i-\gamma(k-i)}\ \ge1,\\
 A_0&=\tfrac13\sum_{k<i}2^{T_k-\gamma k}
                         +2^{T_i-\gamma i}A_i .                 \tag{3}
 \end{split}
\]
The series follows by iterating the affine odd equations and
then taking the defining limit of H. Its lower bound uses
\(h_i\ge1\). The cited reciprocal estimate of COMPONENT gives
\(z<H(z)\le C z\) with an absolute C. Thus the dyadic shell
rates imply the corresponding ordinary counting rates by summing
and by including any one complete shell up to its right endpoint.

## 2. One cut, two bounds on its length

Assume \(b<\gamma\) and fix \(b<B<\gamma\).
Choose any i maximizing \(T_i-Bi\) over the infinite trajectory.
This maximum exists since \(T_i\le d+G_i\).
Uniformly over the shell,
\[
 \begin{gathered}
      i=O_B(d+1),\qquad j_i=O_B(d+1),\\
      P=T_i-Bi\ge0,\qquad P\le d-(B-b)i+o(d),\\
      T_i-T_{i-l}\ge B l\quad(1\le l\le i),\qquad
      T_{i+l}-T_i\le B l\quad(l\ge0).                            \tag{4}
 \end{gathered}
\]
The constants may depend on the component and grade. For example,
\(G_i\le (b+B)i/2+O_B(1)\) gives the first bound, and then
\(G_i\le bi+o(d)\) uniformly over the range. By (3),
\[
 \begin{gathered}
  1\le A_i\le C_B=\frac1{3(1-2^{B-\gamma})},\\
  2^{P-(\gamma-B)i}\le A_0\le C_B\,2^P .                         \tag{5}
 \end{gathered}
\]
For the upper bound on \(A_0\) use \(T_k\le P+B k\) at **all**
dates k. There are only polynomially many triples
\((i,j_i,z_i)\), since \(z_i\) is an integer in
\([2^{j_i}M_i-C_B,2^{j_i}M_i]\).
Fix any such triple. The total \(T_i=d+G_i-j_i\) is fixed
as well. The reversed initial h list is legal from \(z_i\).
Each list gives at most one z.

Here is the pressure estimate we will use. For any \(2\le a\le3\)
put
\[
 s=\mathcal B'(a)=\log_2(a/(a-1)),\qquad
 \beta=a-f(a)/s=(\gamma+\log_2(2^s-1))/s.
\]
As a increases from two to three, \(\beta\) decreases from
\(\gamma\) to one. Whenever \(\beta\le B\), the number of these
lists is at most
\[
                          2^{s(T_i-\beta i)+o(d)}.               \tag{6}
\]
Indeed use MOVING_PRESSURE with increments of
\(\lfloor\beta l\rfloor\), whose sum on every interval of length l
is at most \(\beta l+1\). By (4) the reversed prefixes have
nonnegative excess. The nonnegative version of that theorem
applies, and \(s=s_\beta\). The error is uniform over
\(i=O_B(d+1)\), including bounded i. For \(a>3\) the same
estimate (6) holds with the same formulas for s and \(\beta\),
even though \(\beta<1\). To see this use MAXIMUM (1).
Its concave exponent F for costs at most \(u i\) is supported
above by the tangent \(s(u-\beta)\) at \(u=a\). Uniformity
in a bounded range of u follows by monotonicity, a finite mesh
and continuity. Along \(i=o(d)\) use instead the elementary
bound \(\binom{T_i}{i}=2^{o(d)}\) since \(T_i=O_B(d+1)\).
These two cases suffice by subsequence extraction.

## 3. The upper exponents

Take \(\beta=b,\ a=(1-2^{-s_b})^{-1}\) in (6). Then
\(T_i-\beta i\le d+o(d)\), proving the upper bound in (1)
after summing over the triples. When \(b=\gamma\), the elementary
bound \(N_d\le2^d M_0\) gives the required exponent one.

For (2) take \(2<a<\infty\) and the associated s and \(\beta\)
in (6). If \(\beta>b\), fix \(\beta\le B<\gamma\).
By (4) and the lower bound for \(A_0\) in (5),
\[
 T_i-\beta i\le
 \min\{d-(\beta-b)i+o(d),\ (r+\eta)d+(\gamma-\beta)i\}.
\]
At \(i=(1-r)d/(\gamma-b)=d/(a-b)\) the two main terms
with \(\eta=0\) coincide. The first decreases and the second
increases, so the upper exponent from (6) is at most
\[
                s\frac{a-\beta}{a-b}+s\eta
                          =\frac{f(a)}{a-b}+s\eta .
\]
At \(a=2\) the trivial count of integers in an interval of
length \(2^{(r+\eta)d}\) works. At \(\beta=b\) use (1).

If \(\beta<b\), take any \(b<B<\gamma\). By the upper bound
for \(A_0\) in (5) we must have
\[
     (r-\eta)d-O_B(1)\le P\le d-(B-b)i+o(d).
\]
Thus
\[
      T_i-\beta i
          \le d+(b-\beta)i+o(d)
          \le \left(1+(b-\beta)\frac{1-r+\eta}{B-b}\right)d+o(d).
\]
Apply (6), first let d tend to infinity, then let \(B\) increase
to \(\gamma\) and \(\eta\) decrease to zero. The resulting
upper exponent is again \(s(a-\beta)/(a-b)\).

The root in (1) is unique since
\(2^{bs}/[3(2^s-1)]\) is strictly decreasing for \(0<s\le1\).
Equivalently it is the slope of the supporting line to f
through \((b,0)\) tangent at the indicated a, proving the
assertion about the maximum.

## 4. Many inverse lists with controlled clocks

Here is the needed consequence of PR 231. For each fixed
\(a\ge2,\ \epsilon>0,\ K<\infty\), for all sufficiently large n
and all integer totals \(T\) with \(|T-an|\le K\), **every**
positive odd trit unit y admits at least
\[
                         2^{(f(a)-\epsilon)n}                   \tag{7}
\]
legal n-gap inverse lists of total T with unit endpoints. Read in
physical order their partial sums satisfy
\[
                           |T_k-ak|\le C(a,\epsilon,K) .         \tag{8}
\]
One may forbid any one specified gap at the very first inverse
step. The sources are distinct, since their forward gap words
are deterministic. All states on these lists are positive odd
units. Positivity and oddness are automatic for an integral
inverse from such y.

For clarity, MULTIPLICITY §2 gives (7) without (8) or the
forbidden gap, with \(\epsilon/3\) in place of \(\epsilon\).
The bounded change in total is allowed by the linear slack
at the last two gaps of that proof. Equivalently, apply the
floor-cost result at \(a'<a\) sufficiently close on \(n-2\)
steps. For the remaining cost L, at a unit v there is a
\(g\in\{1,\ldots,6\}\) giving
\((2^g v-1)/3\equiv(-1)^{L-g}\pmod 3\).
Indeed the three choices of the required parity give all three
residues, since 4 has order three modulo nine. Use g followed
by \(L-g\), or \(g+6\) followed by \(L-g-6\). For large L
both are positive and integral steps, and the two final
values differ by \(7\cdot2^{L-g-6}\), a trit unit. Keep
an option ending at a unit.

Now take the first inverse step of size at most six to a
unit, avoiding the forbidden gap. Two distinct choices to
units exist among those six. Partition the remaining \(n-1\)
steps into blocks of lengths between R and \(2R\), with R
fixed sufficiently large. Give each a cost by differences
of the floors of a times the cumulative lengths, with
the final cost adjusted to make the total T. These costs
differ from a times the corresponding block lengths by
\(O_a(1+K)\). Apply the uniform lower bound successively
to each block. Their product gives (7). At each block boundary
the total differs from the intended linear clock by a bounded
amount, and between boundaries each block has bounded length
and cost. This also holds upon reversal, proving (8).

## 5. Realization at the grade minima

Take a minimizer y at grade n. Each list from (7) gives a
grade-zero z with \(H(z)=2^T3^{-n}M_n=2^{T-G_n}M_0\).
To obtain a lower bound in every sufficiently large shell d,
put \(b_-=\liminf G_n/n\), take
\(a=(1-2^{-s_{b_-}})^{-1}\), and choose the first n with
\(an-G_n\ge d\). Since \(d_i\ge1\), the overshoot is at
most \(a-1\). Thus \(T=d+G_n=an+O(1)\), and
\(d\le(a-b_-+o(1))n\). This proves the lower-limit assertion
using (7) and then \(\epsilon\downarrow0\).

Now take any \(a\ge2\), let \(G_n/n\to b\) along a subsequence
and use \(T=\lfloor an\rfloor\). If \(b<\gamma\),
the correction \(A_n=H(y)-y\) obeys
\[
        1\le A_n
            \le \tfrac13\sum_{k\ge0}2^{G_{n+k}-G_n-\gamma k}
            =2^{o(n)} .
\]
The inequality follows from \(j_n=0,\ j_{n+k}\ge0\).
For any \(\delta>0\) smaller than \(\gamma-b\), dominate the
sum by a constant times
\(2^{(b+\delta)n-G_n}\), then let \(\delta\downarrow0\).
When \(b=\gamma\) the same subexponential bound follows from
\(A_n\le M_n=M_0\,2^{\gamma n-G_n}\).
Together with (3) and (8) this gives, uniformly on the lists,
\[
      H(z)-z=2^{(a-\gamma)n+o(n)},\qquad
      d=T-G_n=(a-b)n+o(n).
\]
Using (7) proves the lower bound in (2) and the upper-limit
attainment in (1), including \(b=\gamma,\ a=2\).
If \(G_n/n\to b\) on the full sequence, use the first n with
\(an-G_n\ge d\) as before to get these lower bounds at every
large d. This proves both assertions.

## 6. Application to formal references

There is an unconditional version in the setting of
[INVERSE_MINIMUM](INVERSE_MINIMUM.md). Take an infinite reference
list \(g_i\in\{1,2\}\) satisfying its bound \(B_i\le7\) at
every finite truncation. Count competitors by **first** meeting
at q as in [COMPETITORS](../ladder/COMPETITORS.md), with total
excess d. Each finite set of proposed meetings can be tested
on any common positive odd realization of a sufficiently long
prefix. Such a realization exists by choosing an odd final
state in the required class modulo a power of three and
inverting. The counts are independent of the choice.

Use \(G_n=\sum_{i<n}g_i\) and
\[
    B_i=\tfrac13\sum_{k\ge i}2^{G_k-G_i-\gamma(k-i)} .
\]
These values are in \([1,7]\) by the interval bound in
COMPETITORS §1 and passage from the finite truncations.
Extend a competitor h by g after the first meeting. Then
\(j_i=d+G_i-T_i\) is nonnegative by INVERSE_MINIMUM and
zero after the meeting. The series for \(A_i\) in (3) applies
and on the common finite realization through the meeting
\[
                    z_i+A_i=2^{j_i}(x_i+B_i).
\]
Thus \(A_0\) is a real distance independent of the realization.
One can verify the last identity at the meeting and work
backwards.

Replace \(N_d\) by the number of first meetings of excess d,
and \(H(z)-z\) by \(A_0\). Then the shell assertions of
(1) and (2) hold as stated, with
\(b=\limsup G_n/n\le3/2\). To apply the upper proof to any
finite subcollection, take the realization through all the
meetings **and cuts**. For fixed i and \(j_i\), (5) confines
the integer \(z_i\) to an interval of bounded width. A fixed z
can have only one first meeting. If a competing source may be
divisible by three, (6) for \(a>3\) follows upon dropping the
last reverse gap, which has at most \(O_B(d+1)\) choices.
The remaining list ends at a unit, and the supporting line
used in (6) has positive slope. The case of an empty remaining
list costs only that polynomial factor. All bounds are uniform
in the finite subcollection. For the lower proof use \(y=x_n\)
and forbid the first reverse gap \(g_{n-1}\), ensuring a
first meeting exactly at n. Here \(A_n=B_n\le7\).

For example the alternating lists attain rate \(s_{3/2}\)
at every sufficiently large d in this asymptotic sense.
More directly, for **any** such reference, even a finite one
of length N, every large \(d\le 2N-G_N\) is \(2n-G_n\) for
some \(n\le N\), since these differences increase by zero or
one. Use (7)–(8) with \(a=2\) at that n. For each
\(\epsilon>0\) this yields at least
\(2^{(2-\gamma-\epsilon)n}\) distinct first meetings
of that excess in the interval
\[
   2^{(2-\gamma)n}\ \le\ 2^d(x_0+B_0)-z\
                 \le\ C_\epsilon\,2^{(2-\gamma)n}.
\]
For a finite reference append ones when computing B. The
constants and the threshold for d are uniform. The terminal
point of the interval depends on the reference. Hence this
local fullness is compatible with the strict global upper
exponent and by itself does not forbid an ordinary path.
