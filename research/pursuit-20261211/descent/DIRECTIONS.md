# Counting repeated differences in two-grade trajectories

**PROPOSED written theorem.** Let s be the minimum on a positive odd
Collatz cycle, and let p be its least odd period. Along any sequence
of distinct cycles in which the fraction of sites with \(x\ge4s\)
tends to zero,
\[
              \limsup \frac{\log p}{\log s}<0.397.                  \tag{1}
\]
The same holds if the fraction with \(x>(4+o(1))s\) tends to zero.
In particular (1) applies to ratios approaching four from either side.
Here s is the **actual cycle minimum**. No assumption on the basin
minimum, on the maximum state or on the largest valuation is made.

The method uses the [classical p-adic Subspace Theorem, Theorem
1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf#page=1).
The finite weighted calculations are [kernel checked](Direct63Directions.lean).
The rest is a written argument. In particular (1) still permits periods
above the cube-root scale.

The common-calendar reduction and marking are as in [the basin
calculation](BASIN.md) and [the earlier sparse-excursion
argument](https://github.com/GettysburgResearch/collatz/blob/40982e3712b42f081b0a94d6fc763b48c5deb10c/research/ordinary-20261202/coordinator/PHYSICAL_OUTLIER_OCCUPATION.md).
What follows allows pair differences of **arbitrary multiplicity**.
Agreement in a prefix makes each physical difference a multiple of a
large power of two. A Fourier estimate counts these multiples using
a remote part of their past. For any one fixed difference, all the
places where the two words disagree have become fixed in each
representation. Iteration then bounds the number of representations.

## Binary words and frozen letters

Use binary logarithms, put \(\gamma=\log_2 3\) and
\(N=\lfloor\log_3 s\rfloor\). A calendar has
\(b_i=\lfloor u+(i+1)\gamma\rfloor-\lfloor u+i\gamma\rfloor\)
with one real u. On consecutive departure dates, each trajectory has
a bit \(w_i\) and a state \(X_i\). At every date the states of the
trajectories are distinct integers in \([-8s,8s]\). Assume that for
any two trajectories X and Y,
\[
   2^{b_i}(X_{i+1}-Y_{i+1})
           =3(X_i-Y_i)+(w_i(X)-w_i(Y)).                             \tag{2}
\]
This includes a common translation in the original recurrence.

Partition the departure dates into letters. A singleton is one bit.
A triangle is a pair at a winding-one edge with possible bit patterns
\(00,01,11\). Letters do not overlap. A letter may be frozen, meaning
that its complete pattern is fixed throughout the family. When
restricting to a subinterval, split any cut triangle into singletons.
At most two cut letters need attention per interval.

Use the following numbers on an unfrozen letter of alphabet size a.
On a frozen letter use \(u=c=E=0\) and weight one throughout.
\[
 \begin{array}{c|cc}
 a &2&3\\ \hline
 v_a&346/100&639/100
 \end{array}
 \qquad
 u_a=\log_2 a,\quad c_a=\tfrac49\log_2 v_a .
\]
For the difference of two letters give the zero difference weight
\(v_a\), every nonzero difference weight one. A singleton has three
possible differences, with distinct residues modulo three. For a
triangle the signed differences of the two digits \((d_0,d_1)\)
have carry \(3d_0+2d_1\), giving
\(0,\pm2,\pm3,\pm5\), all distinct modulo nine. In each alphabet a
nonzero difference identifies **both** letters.

Let \(2^{E_a}\) be the greatest total product weight of four such
letter differences when their signed carry sum with signs
\((+,+,-,-)\) is required to equal one prescribed residue, modulo
three or nine respectively. We have
\[
          6u_a+E_a\le 8\log_2 v_a=18 c_a,
 \qquad
          c_2<0.7960,\quad c_3<1.1895 .                            \tag{3}
\]
The largest fourth moments at weight v are
\(v^4+12v^2+8v+6\) and \(v^4+36v^2+80v+154\), respectively.
Only the inequalities (3) are needed. The finite file computes the
two-copy sums and tests every residue of the four-copy difference.
It uses weights multiplied by 100 and clears the resulting powers
of 100. To replay with Lean 4.36.0 run
`lean Direct63Directions.lean` here. The reported axioms for
`adaptiveMoment` are `[propext, Quot.sound]`, and `rate` has none.

Place the cost of each letter on its first date, with zero on a
triangle's second date. We will show that for every \(\eta>0\)
and all sufficiently large **fixed** integers L, families with LN
departure dates satisfy
\[
     \limsup_{s\to\infty}\left(
        \frac{\log_2 M}{N}-\frac1{LN}\sum_i c_i\right)\le\eta,       \tag{4}
\]
where M denotes family size and the costs correspond to the given
partition and frozen letters. Limits can be taken along arbitrary
sequences of such families. The uniformity over masks and calendars
is important in applying (4) repeatedly.

## A remote window of a difference

Fix a date t. Put \(k=\lfloor 2N/3\rfloor\) and partition the M
trajectories by their bit prefixes on \([t,t+k)\). For each ordered
pair in one prefix class, (2) implies
\[
            H=X_t-Y_t=Qz,\quad Q=2^{\sum_{t\le i<t+k} b_i},
      \qquad Q\asymp 3^{2N/3},\quad |z|\ll 3^{N/3}.                \tag{5}
\]
Moreover H uniquely determines the **entire past** signed digit
sequence d of the pair. In (2) the last digit is determined by
reduction modulo three, and one then recovers the previous state
difference exactly. Let \(\mathcal H\) denote the distinct H,
including zero.

Take a past window J of length \(n=4l\),
\(l=\lfloor N/9\rfloor\), followed by a gap of T dates up to t,
with \(2N\le T\le C N\) for an arbitrary fixed constant C.
Define \(W_J(H)\) as the product of the preceding letter weights
on the differences of H within J. Omit any letter cut at a window
endpoint or one of the three internal segment boundaries. We claim
\[
        \log_2 \sum_{H\in\mathcal H} W_J(H)
               \le \tfrac14\sum_{i\in J} E_i+o(N).                 \tag{6}
\]
The gap may have completely unknown digits.

### Arithmetic separation in three coordinates

For any interval I let \(B_I\) be the sum of its windings and let
\[
 C_I=\sum_{i\in I}3^{\#\{h\in I:h>i\}}
                         2^{\sum_{h\in I:h<i}b_h} d_i .
\]
Thus \(|C_I|\le 2 |I|3^{|I|}\). Write G for the gap of length T.
Iterating (2) from J through G gives, modulo \(3^{T+n}\),
\[
       2^{B_G} Qz \equiv C_G+3^T 2^{-B_J} C_J .                    \tag{7}
\]
Division by a power of two in this group is exact. For a length-l
segment of J with j newer dates inside J, write B for the clock of
the segment and these newer dates together. Its contribution to the
last term is \(3^{T+j}2^{-B}C_{\rm seg}\).
Here \(j\in\{0,l,2l,3l\}\).

We need the following uniform list estimate. In the congruence
\[
           2^{B_G}Qz\equiv E+3^{T+j}2^{-B}D\pmod{3^{T+n}},        \tag{8}
\]
allow \(|E|\ll N 3^T\), \(|z|\ll3^{N/3}\),
\(|D|\ll l3^l\) with any fixed constants. There are at most
\(2^{o(N)}\) possible D values, and for each D at most one pair
\((z,E)\) for large N.

Take differences of two solutions, keeping the same notation. Put
\[
   U=3^{T+j}D,\qquad V=2^{B+B_G}Qz,\qquad W=3^{T+n}v,
   \qquad e=V-U-W=2^B E
\]
for the integer v provided by (8). If \(D=0\) and \(z\ne0\),
divide the equation by \(2^B\), which also divides W. The two
integers \(V/2^B,W/2^B\) differ by E. At infinity take the first
coordinate and the difference, at 2 and 3 the two coordinates.
The product in the Subspace Theorem is
\(O(N3^{N/3-n})\), exponentially small. The first coordinate is
much larger than E, and E cannot vanish since that would force
\(3^{T+n}\mid z\). The two integers cannot lie on any of the
resulting finitely many rational lines for arbitrarily large N.
If \(D=z=0\), necessarily \(E=0\) by size. This proves uniqueness.

Suppose now \(0<|D|<3^{l-\epsilon N}\) along a sequence, with
\(\epsilon>0\) fixed. When \(z=0\) and \(j\ge l\), divisibility
by \(3^{T+j}\) forces \(E=0\) and then \(3^{n-j}\mid D\),
impossible. For \(z=0,j=0\), both U and e are much smaller than
\(3^{T+n}\), giving \(W=0\) and \(2^B\mid D\), again impossible.
Thus \(z\ne0\). In particular V dominates U and e exponentially,
and e cannot vanish since \(3^{T+j}\nmid z\).

Apply the Subspace Theorem to \((U,V,W)\), using the forms
\(U,V,V-U-W\) at infinity and 2, and the coordinate forms at 3.
Write \(b=j+l\), so \(2^B\asymp3^b\). The product is at most
\[
 O\left(N 3^{3(T+b)+N-\epsilon N}
             3^{-(T+2b+2N/3)}3^{-(2T+j+n)}\right)
          = O\left(N3^{l+N/3-n-\epsilon N}\right).
\]
As above, primitive scaling cannot increase the product, and all
heights are at most \(2^{O_C(N)}\). A fixed nontrivial linear
relation on a subsequence must have opposite coefficients on V
and W because \(W/V\to1\), \(U/V\to0\). It would force e to be
a fixed rational multiple of U. This is impossible for a nonzero
multiple since \(2^B\mid e\) but \(v_2(U)=v_2(D)\le\log_2 |D|\)
falls short of B by a positive linear amount. This proves spacing
at least \(3^{l-o(N)}\) and the list estimate.

### Fourier count with two auxiliary intervals

For integers \(|z|\le R\), take a nonnegative weight
\((1-|z|/(2R+1))_+\), defined on all integers by the same formula
with positive part. This is the convolution of the indicator of
\([-R,R]\) with its reflection, divided by \(2R+1\). Its Fourier
transform is nonnegative after projection into any cyclic group,
also after multiplication of the argument by a fixed integer.
Use this weight on z, placing the mass at \(2^{B_G}Qz\) in the
group modulo \(3^{T+n}\). Use an analogous weight on E at its
own residue. Take the radii large enough to cover (5) and
\(|C_G|\le2T3^T\). All required weights are at least one half
and all weights are at most one. The supports still meet the
bounds of (8).

In each of the four segments put the unnormalized product weight
at the segment contribution in (7), counting every possible difference
string. Freeze the required zero letters, and allow at most two
unweighted boundary digits to range freely over \(\{-1,0,1\}\).
Ignoring cross-boundary restrictions only increases the count.
By (7) the weighted count of all solutions bounds the left-hand
sum in (6) before taking logs, up to a factor four.

Expand by Fourier inversion, using unnormalized transforms and
normalized counting on the dual. Take absolute values and apply
Hölder to the four segment factors **with the product of the two
nonnegative auxiliary transforms as the common measure**. Each
fourth moment now expands as four copies of one segment, with
signed carry sum D satisfying (8). The auxiliary weights give at
most one unit of mass per possible D by the list estimate. For each
fixed D, the weighted count is bounded by the count at zero, by
Cauchy applied to the weighted multiplicities of pair sums of carries.

At zero decode the signed carries from the newest date, one letter
at a time. Given all later letters, the required residue at the
next letter modulo three or nine is fixed. This uses invertibility
of powers of two and the formula for \(C_I\). The sum of weights
at each such node is at most \(2^{E_a}\), even with a different
residue required after each later history. The cut letters cost
a bounded factor. Multiplying these bounds, allowing the
\(2^{o(N)}\) values of D, and taking fourth roots proves (6).

## Iterating the multiplicity estimate

For a fixed H write \(m_H\) for its number of ordered representations
among the equal-prefix pairs. The first members X in these pairs are
distinct, since at t each first member fixes the second. On every
past unfrozen letter where d is nonzero, both words are fixed by d.
Thus the family of first members admits extra frozen letters at
exactly the places needed for (6).

Here are details of the iteration of (4). The estimate holds initially
with \(\eta=2\) for every L by counting the possible integer states.
Suppose it holds with \(\eta\) for all large fixed L. Choose one
such L greater than 10. Consider a much longer family, with
\(L'N\) dates for fixed \(L'>2L\), and use any t with
\(LN\le t\le L'N-k\). On the preceding \(LN\) dates, denoted I,
the induction hypothesis gives
\[
        \log_2 m_H \le (\eta+o(1))N+
                 L^{-1}\sum_{i\in I} c_i 1_{d(i)=0}+O(1).
\]
Here \(d(i)\) is the full letter difference at a first date.
A cut letter is harmless. The little-oh bound is uniform over
all choices for these fixed L and \(L'\), by the arbitrary-sequence
formulation.

Take a uniform average over all lengths-n windows J inside I whose
gap to t is at least \(2N\). With \(n/N\to4/9\), the expression
\(L^{-1}\sum c_i1_{d(i)=0}\) differs from the average
of \(\log_2 W_J(H)\) by at most \(O(N/L)+O(1)\).
Indeed each interior date belongs to n windows, and only \(O(N)\)
dates lie in the end margins. Every weight logarithm is
\(9c_i/4\) on a zero difference. The bounded number of split
letters per window costs \(O(1)\). Applying Hölder in H to the
geometric mean of these weights and then (6) yields
\[
       \log_2\sum_H m_H \le \eta N+
                    \frac1{9L}\sum_{i\in I} E_i+O(N/L)+o(N).
\]
On the other hand there are at most
\(2^{\sum_{t\le i<t+k}u_i+O(1)}\) prefixes. Cauchy gives at
least \(M^2\) divided by this bound many equal-prefix ordered
pairs, allowing equal members.

Average the resulting inequality on \(2\log_2 M\) over t. Write
bars for date averages on the long family. The cost of both
margins in the normalized averages is \(O(L/L')\). We obtain
\[
 \frac{2\log_2 M}{N}
   \le \eta+\tfrac23 \bar u+\tfrac19 \bar E+
                 O(1/L+L/L')+o(1)
   \le \eta+2\bar c+O(1/L+L/L')+o(1)
\]
by (3). The constants in the displayed boundary terms are absolute.
Thus for every \(\eta'>\eta/2\), choosing L and then \(L'\)
large enough proves (4) with \(\eta'\). Finite iteration proves
the claim. No growing-rank Subspace Theorem or growing-number
iteration inside a limit is used.

## Actual cycle application

Use the odd transitions \(2^{a_i}x_{i+1}=3x_i+1\). In a family of
distinct cycles, \(s\to\infty\) by disjointness. Fold to
\(Z_i=2^{g_i}x_i\in[4s,8s)\). Then
\(2^{b_i}Z_{i+1}=3Z_i+2^{g_i}\) with
\(a_i=b_i+g_{i+1}-g_i\). On a fixed \(LN\)-window the true
calendar agrees with one of at most \(LN+1\) ordinary rotation
calendars, by the small threshold error argument in
[the basin note](BASIN.md#counting-launches). This uses only the
cycle floor s. Also the true log phases become uniformly distributed
by the irrational rotation limit, so the extra sites from
\([4s,(4+o(1))s]\) have proportion \(o(1)\).

Mark the dates with \(x\ge4s\). By averaging, at least half the
p launches are unmarked at both endpoints and have \(o(N)\)
marked departures. For fixed L the calendars, marked positions and
grades there have \(2^{o(N)}\) choices, by the grade count in the
same note. In the largest class keep all trajectories. Write
\(2^{g_i}=2+2w_i\) at unmarked sites, and put \(w_i=0\) at
marked sites. Take one reference trajectory and let
\(X_i=(Z_i-Z_i^{\rm ref})/2\). These dyadic rationals satisfy
(2), since all exceptional tags are fixed. They are integers at
the right endpoint, and by (2) backwards, three times each preceding
difference is integral, hence so is the dyadic difference itself.
At each date all the states are distinct by primitivity and uniqueness
of the odd part of a dyadic ray.

Whenever \(b_i=1\) on two successive unmarked sites, the bits there
cannot be \(10\) since \(a_i\ge1\). Winding ones are isolated
because \(2\gamma>3\). Pair each such edge into a triangle when
available, leaving singletons elsewhere. Per date the limiting
numbers of triangles and singletons are respectively \(2-\gamma\)
and \(2\gamma-3\). The omitted or broken letters have density zero.
For every desired \(\eta>0\), use (4) at a sufficiently large
fixed L. Letting \(\eta\) tend to zero gives
\[
     \limsup\frac{\log p}{\log s}
       \le\frac{(2\gamma-3)c_2+(2-\gamma)c_3}{\gamma}
       <0.397
\]
by (3) and \(1.5849<\gamma<1.5850\). This proves (1).
The first unresolved issue for a fourfold occupation statement
from this approach is to get below \(1/3\), even assuming an
irrationality exponent at most three for \(\gamma\).
