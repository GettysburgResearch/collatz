# The discrepancy from a rational cycle clock cannot concentrate

**PROPOSED, written theorem conditional on a stated irrationality
exponent input.** Take any sequence of distinct positive odd cycles
\[
          2^{a_j}x_{j+1}=3x_j+1,\qquad a_j\ge1,
\]
of least odd periods p and minima \(s=\min_j x_j\). Define the
centered reciprocal sums on one lap by
\[
 D_j=\sum_{i<j}\left(\frac{s}{x_i}-\frac1p\sum_{h<p}\frac{s}{x_h}\right),
                  \qquad 0\le j<p.
\]
Here and throughout, a sum from the beginning of the lap starts at
zero. Write \(A=\sum_{j<p}a_j\), \(u_j=\{j A/p\}\), and
\(P=s^{1/3}\). Use the external input
\[
    \|n\log_2 3\|\ge n^{-2-o(1)}\qquad(n\to+\infty),              \tag{1}
\]
as in [the progression estimate](PROGRESSIONS.md), from the
irrationality exponent bound stated in
[Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11).
The norm in (1) denotes distance to the nearest integer.

* If all but \(o(p)\) sites satisfy \(x_j\le(4+o(1))s\), then
  \[
      \sup_{c\in\mathbb R}
       \frac{\#\{j:|D_j-c|\le P^{0.14}\}}p\longrightarrow0 .        \tag{2}
  \]
* If all but \(o(p)\) sites satisfy \(x_j\le s^{1+o(1)}\),
  the same holds at radius \(P^{0.006}=s^{1/500}\).
* Without an occupation hypothesis, for any \(G,R\ge1\) satisfying
  \(G,R=s^{o(1)}\), we have
  \[
      \sup_{c\in\mathbb R}
      \frac{\#\{j:x_j\le Gs,\ |D_j-c|\le R\}}p\longrightarrow0 .    \tag{3}
  \]

All conclusions hold even replacing c by \(c+V(u_j)\), where V
can vary with the cycle and is any real function on \([0,1]\)
with four continuous derivatives satisfying
\(\max_{0\le i\le4}\|V^{(i)}\|_\infty=o(s)\).
For instance, one may subtract any polynomial of bounded degree and
coefficients \(o(s)\) in the rational angular coordinate.
The estimates allow the clock \(A/p\) to be unreduced, even when
its reduced denominator is much smaller than p.

In particular the root mean square discrepancy about the best
constant, divided by the radius in the first or second conclusion,
must tend to infinity. Indeed the estimates hold for every constant
multiple of the indicated radius by a finite covering. These results
exclude a bounded discrepancy model of such cycles. They do not
yet rule out the required large fluctuations.

## 1. Sorting the rational phases

Set \(\gamma=\log_2 3\) and
\(d_i=\log_2(1+1/(3x_i))\). Multiplication over the lap gives
\[
      0< A/p-\gamma=\bar d=\frac1p\sum_{i<p}d_i\ll 1/s.
\]
The minima go to infinity by disjointness. The reduced denominator
\(m=p/\gcd(A,p)\) then goes to infinity by irrationality and
satisfies \(m\ge P^{1-o(1)}\) by (1). Each grid point
\(r/m\), \(0\le r<m\), occurs exactly \(p/m\) times among the
\(u_j\). In the circle \(\mathbb R/\mathbb Z\),
\[
   \log_2(x_j/s)=\log_2(x_0/s)+u_j+
                        \sum_{i<j}(d_i-\bar d).
\]
Since the \(x_i\) are distinct integers at least s, Taylor's
estimate and \(s\sum_{x\ge s}x^{-2}=O(1)\) give
\[
        s\sum_{i<j}(d_i-\bar d)=D_j/(3\ln2)+O(1)                   \tag{4}
\]
uniformly in j and p.

Fix any test center \(c+V(u_j)\), with radius R at least one.
Put
\[
 \theta=\left\{\log_2(x_0/s)+c/(3s\ln2)\right\},\qquad
 Y(u)=s\,2^{\theta+u+V(u)/(3s\ln2)}.
\]
If \(|D_j-c-V(u_j)|\le R\), then by (4) there is an integer k with
\[
           |x_j-2^k Y(u_j)|\ll 2^k R.                              \tag{5}
\]
We only use \(R=o(s)\). For \(x_j\le Gs\) the available scales
satisfy \(1\ll 2^k\ll G\). The same holds with a bounded change of
scale for the folded endpoints in §4.
Uniformly in the choice of center, \(Y^{(4)}(u)\asymp P^3\)
on the entire interval, by differentiating and using the bounds
on V. The only property of Y needed below is this fourth derivative
bound, with positive sign.

## 2. Distribution at an intermediate modulus

Let \(Q=3^q\) and \(\mathcal A\subset\mathbb Z/Q\).
For a scale B with \(1\ll B\le P^{o(1)}\) count grid points r
satisfying
\[
      \operatorname{dist}(B Y(r/m),\ \mathcal A+Q\mathbb Z)
                      \le C B R                                    \tag{6}
\]
with any fixed constant C. Use one of the following rows. In the
second row \(0<\epsilon<0.14\) is fixed.
All exponents in the table are to base P.
\[
\begin{array}{c|c|c|c|c}
 &\log_P Q&\log_P R\text{ at most}&|\mathcal A|\text{ at most}
                  &\sigma\\\hline
 1 & 0.30+o(1)&0.14+o(1)&Q^{0.523+o(1)}&0.08\\
 2 & [\epsilon,0.14]&o(1)&Q^{0.95+o(1)}&0.07\\
 3 & 0.14+o(1)&0.006+o(1)&Q^{0.95+o(1)}&0.07
\end{array}
\]
In each row the fraction of grid points satisfying (6) is
\(O(P^{-\kappa})\) for some \(\kappa>0\), uniform in the
sets, scales and functions above, once the indicated little-oh
errors are sufficiently small. In row 2 the saving may depend on
\(\epsilon\).

Here are details. Put \(K=\lfloor Q/(B R)\rfloor\). For
\(1\le h\le K\) we first show
\[
    \left|\frac1m\sum_{r<m}e(h B Y(r/m)/Q)\right|
                 \le P^{-\sigma+o(1)},\qquad e(t)=\exp(2\pi i t).   \tag{7}
\]
Split the grid into residue classes modulo
\(d=\max(1,\lfloor m/P\rfloor)\). Within each progression the
length is \(N=P^{1+o(1)}\) and \(d/m=P^{-1+o(1)}\).
In the progression parameter n the phase f has positive fourth
derivative comparable to \(F(d/m)^4\), where
\(F=h B P^3/Q\). In row 1,
\(P^{2.70-o(1)}\le F\le P^{2.86+o(1)}\) **when the radius
is taken at its maximum exponent**. In rows 2 and 3,
\(P^{2.86-o(1)}\le F\le P^{3+o(1)}\).
For row 1 it suffices by inclusion to take
\(R\ge P^{0.14}\), which we do henceforth in that row.

Apply the difference inequality twice, with lengths
\(H=\lfloor P^{2\sigma}\rfloor\) and
\(J=\lfloor P^{4\sigma}\rfloor\).
For clarity the inequality for any sequence \(|z_n|\le1\)
supported on an interval of length N, with \(H\le N\), is
\[
 \left|\frac1N\sum z_n\right|^2\ll
   \frac1H+\frac1H\sum_{a=1}^H
                \left|\frac1N\sum z_{n+a}\overline{z_n}\right|.
\]
It follows by averaging H translates, applying Cauchy over their
union, and expanding. After the second difference of shifts a and b,
the phase has second derivative comparable to
\(\lambda=F(d/m)^4 a b\) by two integrations.
The normalized sum on the remaining interval costs
\[
                  O(\sqrt\lambda+1/(N\sqrt\lambda)).
\]
Indeed for a phase g with \(g''\asymp\lambda>0\), the successive
increments \(g(n+1)-g(n)\) increase with step comparable to
\(\lambda\). They pass through \(O(1+N\lambda)\) unit intervals.
When \(\lambda\) is small, those within \(\sqrt\lambda\)
of either endpoint cost \(O(1/\sqrt\lambda)\) per interval.
On each remaining stretch the same bound follows by writing
\(e(g(n))\) as its forward difference divided by
\(e(g(n+1)-g(n))-1\) and summing by parts. The reciprocal
multiplier has supremum and total variation
\(O(1/\sqrt\lambda)\) there, by integrating its derivative.
Larger \(\lambda\) uses the trivial bound.

The average in \(a,b\) of the second difference bounds is at most
\[
      P^{o(1)}\left(\frac{\sqrt{F H J}}{P^2}
                  +\frac{P}{\sqrt{F H J}}\right)
                   \le P^{-4\sigma+o(1)} .
\]
In row 1 the two exponents on the left are at most
\(-0.33,-0.59\), and in rows 2 and 3 at most
\(-0.29,-0.64\). Cauchy on the first average when squaring,
then the second difference inequality, gives (7) after fourth
roots.

To count (6), divide distances by Q and let I be the union of the
corresponding circle intervals enlarged by \(1/K\) on both sides.
Its measure is \(\ll |\mathcal A|/K\). Convolve its indicator
with the Fejér kernel
\(K^{-1}|\sum_{h<K}e(ht)|^2\), using indices from 0.
On the original union the convolution is bounded below by a
positive constant, by integrating over \(|t|\le 1/(4K)\).
Its Fourier coefficients have squared sum at most the measure of
I by Parseval, and vanish at frequencies of magnitude at least K.
Thus (7) and Cauchy bound the desired fraction by
\[
               O(|\mathcal A|/K)
            +  P^{-\sigma+o(1)}\sqrt{|\mathcal A|}.                \tag{8}
\]
In row 1, \(0.30\cdot0.523<0.16=2\sigma\) and
\(0.30(1-0.523)>0.14\). In rows 2 and 3,
\(0.14\cdot0.95<0.14=2\sigma\) and
\(0.14(1-0.95)>0.006\).
The lower bound on q in row 2 is sufficient since there
\(R=P^{o(1)}\). This proves the asserted power savings.

## 3. Both ends near the minimum

Suppose \(G=P^{o(1)}\) and both \(x_{j-q},x_j\le Gs\),
using cyclic indices. Put \(Q=3^q\) with q as in row 2 or 3.
Then
\[
        \sum_{i=j-q}^{j-1} a_i=\gamma q+O(1+\log G).
\]
This uses just the floor s on the intermediate sites. Since the
\(a_i\) are positive integers, the number of possible words is
at most
\[
          2^{\gamma q H_2(1/\gamma)+o(q)}\le Q^{0.95+o(1)},        \tag{9}
\]
where \(H_2(t)=-t\log_2 t-(1-t)\log_2(1-t)\). Indeed one
chooses \(q-1\) cuts in the total minus one. The usual binomial
upper bound follows from retaining one term in the expansion of
\((t+(1-t))^n\). For a direct check one may take
\(t=63/100\), \(\gamma<317/200\) and use
\(100^{317}<3^{190}63^{200}37^{117}\). This bounds the
binomial coefficient by \(3^{0.95q+o(q)}\), and taking the
optimal t can only improve the exponential rate.
Each word gives exactly one endpoint residue \(x_j\bmod Q\)
by the recurrence and invertibility of 2. Thus (5), (6) and the
power saving imply that sites satisfying the discrepancy test
and both endpoint bounds number \(O(p P^{-\kappa+o(1)})\).
We take the union over only \(O(1+\log G)\) dyadic scales, and
each grid point is counted with multiplicity at most \(p/m\).

If all but \(o(p)\) sites satisfy the size bound, take
\(q=\lfloor0.14\log_3 P\rfloor\) and use row 3. This proves
the second conclusion.

For (3), use row 2 simultaneously for every integer
\[
        L=\lceil\epsilon\log_3 P\rceil\le q\le
                U=\lfloor0.14\log_3 P\rfloor .
\]
Omit all exceptional later sites just counted at cost \(o(p)\).
Among remaining sites with \(x_j\le Gs\) and passing the test,
no two indices differ by an integer in \([L,U]\).
Consequently every interval of \(U+1\) consecutive indices has at
most L of these sites, since its first and last must differ by
less than L. Average cyclically and let \(\epsilon\downarrow0\)
to get (3).

## 4. Two grades

For (2), take \(q=\lfloor0.30\log_3 P\rfloor\).
Fold \(Z_i=2^{g_i}x_i\in[4s,8s)\) as in
[the repeated difference calculation](DIRECTIONS.md#actual-cycle-application).
The transitions are
\[
          2^{b_i} Z_{i+1}=3Z_i+2^{g_i},\qquad
          a_i=b_i+g_{i+1}-g_i .
\]
Their windings \(b_i\) equal 1 or 2. In q steps the calendar has
at most \(q+1\) choices for large s. Indeed the partial phase
increments differ from the irrational rotation by \(O(q/s)\).
The \(q+1\) threshold points from times zero through q on the
circle have spacing at least \(q^{-2-o(1)}\) by (1). At most one
threshold can be crossed by the perturbation. Moving the initial
phase slightly to give the same crossing realizes the ordinary
rotation calendar, including its endpoint conventions. The
windings sum to \(\gamma q+O(1)\), and two ones are never adjacent.

The fraction of marked sites \(x_i\ge4s\) is \(o(1)\).
To see this with an \(o(1)\) relative enlargement, the phases
\(\{\log_2(x_i/s)\}\) become uniformly distributed. For each
fixed nonzero integer frequency their mean exponential is unchanged
after shifting by one date, and also multiplied by
\(e(h\gamma)\) up to \(O_h(1/s)\), hence tends to zero.
Approximation by trigonometric polynomials gives uniform
distribution. Thus any shrinking arc at the seam has vanishing
proportion.

All but \(o(p)\) sites j are unmarked at both ends of the q-step
past and have \(o(q)\) marked departures by averaging. The
marked positions and their grades have \(2^{o(q)}\) choices.
In fact on unmarked sites \(g_i\) is 1 or 2, while across one
step it can decrease by at most one. In a run of h marked sites
after an unmarked site the h successive increments, each increased
by one, are nonnegative integers of sum at most h. This costs
at most \(\binom{2h}h\le4^h\) choices. The positions themselves
cost \(2^{o(q)}\) by the binomial bound.

On two successive unmarked departures with \(b_i=1\), the
pair of grades cannot be \((2,1)\), as \(a_i\ge1\).
These pairs are disjoint. There are \((2-\gamma)q+o(q)\) such
pairs and \((2\gamma-3)q+o(q)\) unpaired unmarked dates.
Hence the number of folded endpoint residues \(Z_j\bmod Q\)
is at most
\[
       2^{[(2-\gamma)\gamma+2\gamma-3]q+o(q)}
                       \le Q^{0.523+o(1)} .                         \tag{10}
\]
Here dyadic rationals at the marked dates reduce modulo Q using
the inverse of 2, and the endpoint is integral. Each calendar and
grade string determines its endpoint residue by the folded
recurrence. Apply (5) to the folded endpoint with the corresponding
bounded scale factor, then use row 1 of (6) with (10). This proves
(2).

## Finite checks

[Direct63Discrepancy.lean](Direct63Discrepancy.lean) proves the
endpoint residue assertion for any word of exponents and integral
translations, allowing a common final scaling by a power of two.
For a folded word in (10), clear all dyadic denominators throughout
the two realizations by the same power of two. The scaled
translations coincide. The file also checks the integer inequalities
behind (9), (10) and the margins in (8). Run
`lean -DwarningAsError=true Direct63Discrepancy.lean` with
Lean 4.36.0. The printed dependencies of `endpoint` are
`propext` and `Quot.sound`. The theorem `costs` uses no axioms.
The analytic and asymptotic arguments and the use of (1) are
written mathematics.

## Boundary

No bound on the period from above, maximal height, or discrepancy
was used. The missing step for an exclusion by this method is an
upper estimate forcing a positive proportion of the same cycle
into one of the forbidden discrepancy windows. The elementary bound
\(|D_{j+1}-D_j|\le1\) does not yield such an estimate at the
radii above.
