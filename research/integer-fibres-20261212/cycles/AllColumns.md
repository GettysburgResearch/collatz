# Entropy of all translates at one lag

**Proposed written theorem.** Let
\(2^{a_i}x_{i+1}=3x_i+1\) be primitive positive odd cycles,
with minimum s and least odd period \(p\to\infty\), such that
\(x_i<4s\). Put \(c_i=2\) for \(x_i<2s\), 1 otherwise.
Choose any lag l on each cycle such that
\[
      \|D l\|_p\longrightarrow\infty
       \quad\text{for every fixed integer }D\ge1,\qquad
      \|j\|_p=\min_{b\in\mathbb Z}|j-pb| .
\]
For uniform I take any limit on finite windows of the arrays
\[
                 (c_{I+t+jl})_{t,j\in\mathbb Z}.
\]
Let \(h_m\) be the temporal entropy rate of m consecutive
columns of this limiting law, in bits per date. Set
\[
        h_\infty=\sup_m h_m,\qquad
        \omega=\inf_{D\ge1}
             \liminf_{p\to\infty}
                    \frac{\log\|Dl\|_p}{\log p} ,
\]
where p runs along the sequence giving the limit. Then
\[
        \boxed{\qquad h_\infty\ge \frac{\log_2 3}{\omega} .\qquad}    \tag{1}
\]
At \(\omega=0\) the right side means **infinity**. In
particular the following hold.

* At every such lag the joint temporal rate can be made
  at least \(\log_2 3-\epsilon\) using finitely many columns.
* At **every** unbounded lag of size \(p^{o(1)}\) it can
  be made larger than **any** fixed constant. This includes
  lags approaching any limiting rank angle.
* The same conclusions hold for the native valuations.

This concerns approaching a rate via fixed finite numbers
of columns. It does not assert positive entropy per site
after dividing by m. Nor does it assume that convergence on
fixed windows gives a lower bound on a moving word entropy.

The cycle inputs are [RankPacking](RankPacking.md) and
[PolynomialPackets](PolynomialPackets.md), including the
external exponent bound in
[G. Chudnovsky, Theorem 11.1](https://arxiv.org/pdf/2610.28079)
without local replay of the reported formalization.
The 3-adic argument is different from
[MovingLags](MovingLags.md). No classification of possible
quadratic fields, or even a bound of two for the degrees,
is needed. We first remove a spatially periodic part from
the observations. In a half-line limit, the subtracted
part can be removed from the differences of actual paths
without destroying the forbidden triangle residues.
This uses stationarity of each individual launch.

## 1. Choosing the lag and observable

Use (2) of MovingLags, in particular
\[
 \begin{gathered}
  \gamma=\log_2 3,\quad N=\lceil\log_3 p\rceil,\quad
  \delta=\gamma-1,\quad e=\sum_i a_i-p,\quad e/p\to\delta,\\
  Y_{r_i}=c_i x_i,\quad C_{r_i}=c_i,\quad
  r_{i+1}=r_i+e\bmod p,\quad \gcd(e,p)=1,\\
  b_i=1+\lfloor(r_i+e)/p\rfloor,\quad
  2^{b_i}Y_{r_{i+1}+z}=3Y_{r_i+z}+C_{r_i+z},\\
  Y_{r+p}=2Y_r,\quad C_{r+p}=2C_r,\quad
                s\le p^{3+o(1)} .
 \end{gathered}                                                      \tag{2}
\]
The normalized rank is always taken in \([0,1)\) unless an
explicit displacement is used. Y is strictly increasing with
strictly increasing first differences on the extended array.

Suppose \(h_\infty<\infty\) and \(h_\infty\omega<\gamma\).
Choose a fixed D, a subsequence and constants
\[
      0<\rho<2,\qquad h_\infty\rho<\gamma,\qquad
         \|Dl\|_p\le p^\theta,\qquad 0\le\theta<\rho ,
\]
with \(\theta\le1\), possible by the definition of \(\omega\).
Take a limit \(\beta_0\) of the normalized rank displacement
of \(Dl\). We will use
\(k=D'Dl-u\bmod p\), with \(D'>0\) and u fixed integers.
Write H for a signed representative of \(ke\bmod p\),
\(|H|=O(p)\), and \(\beta=\lim H/p\).
There are just two cases.

1. If \(\beta_0\notin\mathbb Q+\mathbb Q\delta\), take
   \(D'=1,\ u=0\) and \(\beta=\beta_0\).
2. If \(\beta_0\in\mathbb Q+\mathbb Q\delta\), take \(D',u\)
   so that \(D'\beta_0-u\delta\) is integral and use a
   signed displacement \(H=o(p)\). Thus \(\beta=0\).

Any fixed number of k-columns has limiting temporal rate at
most \(h_\infty\), since they are selected l-columns with
fixed temporal translates. Pass to further subsequences when
necessary so all additional fixed-window laws converge.
The additional calendar data on a fixed number of columns
have zero temporal rate. Indeed on n dates the base windings
and all wrap integers \(\lfloor(r_{I+t}+jH)/p\rfloor\)
have \(O_m(n+1)\) possible words by the rank thresholds.

Choose \(d\ge1\) so large that
\[
                  3-\rho+d(\theta-\rho)<0                         \tag{3}
\]
and let q be a positive common multiple of the orders of
\(\mathrm{GL}_i(\mathbb F_3)\) for \(1\le i\le d\).
All these numbers stay fixed as p grows.

For \(0\le j<m\), observe at each date t
\[
   V_j(t)=
   \begin{cases}
       c_{I+t+j k}, &\beta\notin\mathbb Q+\mathbb Q\delta,\\
       c_{I+t+(j+q)k}-c_{I+t+j k},&\beta=0 .
   \end{cases}                                                       \tag{4}
\]
Let \(P_m(t)\) include these entries and the calendar of
all involved columns, always including the base winding.
When \(\beta=0\) also include all the involved tags at dates
where at least one column wraps. For fixed m the last event
has probability \(o(1)\) per date and contributes zero to
the limiting rate. This makes the unwrapped tags or unwrapped
differences available on the entire observed word.

## 2. Growth into the past

Let \(n=\lceil\rho N\rceil\), \(J=(3+o(1))N\), taking
\(J\ge3N\) with \(3^J/s\to\infty\). The J-word of \(P_m\)
identifies the launch. In the first case use the base column.
In the second the unwrapped observations and b identify
\[
                      Y_{r_I+qH}-Y_{r_I}
\]
by (2) and divisibility by \(2^{\sum_{t<J}b_{I+t}}\asymp3^J\),
after clearing any dyadic denominator by a fixed power of
two. This difference is strictly monotone in \(r_I\)
since \(qH\ne0\) eventually, by the assumption on multiples
of l. For either case, tiling the n-word by fixed-length
words and then letting the tile length grow gives
\(H(P_m[0,n))\le h_\infty n+o(N)\) for fixed m.
As in MovingLags §2 the nonincreasing increments of
block entropy give, for all fixed \(m,L\ge1\),
\[
 \liminf_{p\to\infty}
      H(P_m[-L,0)\mid P_m[0,n)) /L
           \ \ge\ \frac{\gamma-\rho h_\infty}{3-\rho}>0 .          \tag{5}
\]

We will recover the past observations from the future except
for **at most d columns on each end**, with error probability
tending to zero as first p and then m grow at fixed L.
This particular order of limits is important.

## 3. An integer rank bound

Draw two launches \(i,i'\) independently conditional on
their common observed future \(P_m[0,n)\). Both have uniform
marginal laws. Put
\[
    D_j=Y_{r_i+jH}-Y_{r_{i'}+jH},\qquad
    W_j=
      \begin{cases}
          D_j,&\beta\notin\mathbb Q+\mathbb Q\delta,\\
          D_{j+q}-D_j,&\beta=0
      \end{cases}
              \qquad (0\le j<m\text{ for W}).
\]
A power \(2^{C_m}\), fixed for each m, clears the denominators
at all dates including the end of the future block. Thus
\[
             U_j=2^{C_m}W_j/2^{\sum_{t<n} b_{i+t}}\in\mathbb Z
\]
by subtraction in (2) and equality of the unwrapped
observations. Here the windings on the two paths agree.

A short temporal lag improves the angular error term.
In fact let b be the signed representative of k of least
absolute value, so \(|b|\ll p^\theta\), and write \(H=be-wp\).
Then, uniformly in r over boundedly many octaves,
\[
       Y_{r+H}=\lambda Y_r+O_m(p^\theta),\qquad
                    \lambda=(3/2)^b2^{-w}\asymp 1 .
\]
This follows by iterating \(2Y_{r+e}=3Y_r+C_r\)
for \(|b|\) steps, forwards or backwards, and then adjusting
the octave. Each adjusted additive term is bounded, since
\(|e/p-\delta|\ll1/s\), \(p/s=o(1)\), and the octave of
the terminal label is bounded. Equivalently each single-step
relative correction is \(O(1/s)\), uniformly over all
octaves, and at most \(O(p^\theta)\) steps are used.
It follows that
\[
          |U_j|\le p^{3-\rho+o(1)},\qquad
             U_j=\lambda^j U_0+O_m(p^{\theta-\rho}) .             \tag{6}
\]
This works also for the signed observable, by subtracting
the two formulas for j and \(j+q\).

Every \((d+1)\)-rowed Hankel minor
\(\det(W_{a_i+b_j})_{0\le i,j\le d}\)
with all subscripts in the observed interval vanishes
for sufficiently large p, depending on m. Indeed replace
W by U. The main matrix in (6) has rank at most one, so
at least d columns in each surviving term of the multilinear
expansion use the error. The determinant is an integer of
size at most \(p^{3-\rho+d(\theta-\rho)+o(1)}=o(1)\) by
(3). This proof allows arbitrary integer row and column
offsets when all sums are in range. In particular it permits
recentering and reflection of the sequence.

## 4. Limits of the comparisons

Regard all the dyadic differences as elements of \(\mathbb Z_3\).
For fixed m pass to limits of the joint laws of the two
launches, their phases, all their ordinary tags at finite
integer shifts j and times t, and these 3-adic values.
One may include unobserved columns as well. This uses only
compactness, or a diagonal limit on all finite alphabets
including residues modulo \(3^a\) for every a.
The initial phases of the two launches coincide in the
limit. Indeed the growing common future winding determines
the phase to vanishing error, since the cuts for a sufficiently
long fixed word are a fine mesh by the irrational limiting
rotation. Each marginal phase is uniform on the circle.
Consequently all preceding calendars on fixed windows agree
almost surely, since the threshold endpoints have zero mass.
The same applies after any fixed recentering.

Write z for the common phase. Let
\(f_j(t)=c_{i+t+j k}-c_{i'+t+j k}\) in the limit,
a difference in \(\{-1,0,1\}\). The 3-adic recurrence (2)
survives on every fixed window, with winding and wrap
integers computed from \(z+t\delta+j\beta\).
In particular \(D_j\bmod3^a\) determines the last a
signed digits in column j by successive reduction modulo 3.
At \(\beta=0\) there is no wrap and all calendars agree
across j. Thus in either case
\[
       W_j\in3^L\mathbb Z_3
       \quad\Longrightarrow\quad
       V_j[-L,0)\text{ agrees for the two launches}.                \tag{7}
\]

We give two deterministic tests on the limiting arrays.
Each uses the pair of windings \(1,2\), for which the signed
two-tag numerator has only seven choices
\(0,\pm2,\pm3,\pm5\) modulo nine, by PolynomialPackets §1.

**Angle test.** For a column with \(a_j=v_3(D_j)<\infty\),
the a most recent signed tags vanish, with \(a=a_j\).
The folded difference at time \(-a\) equals
\[
        2^{\,a-\lfloor z-a\delta+j\beta\rfloor}D_j/3^a
\]
by (2) as in EntropyLags (12). If
\(\{z-a\delta+j\beta\}\in[2\delta-1,\delta)\) the two
preceding windings are \(1,2\), so multiplying this value by
8 cannot give \(1\bmod9\). It is therefore impossible to have
an infinite arithmetic progression of indices j on which
\(a_j=a_*+r(j-j_*)\) for a rational r, the normalized units
\(D_j/3^{a_j}\) are constant modulo 9, and
\(\beta-r\delta\) is irrational. In fact thin the progression
so a is constant modulo six. The phases modulo six then
visit all six integer translates of a short interval inside
\((2\delta-1,\delta)\), and 2 generates the units modulo 9.
One choice gives the forbidden residue. This test works as
well at \(\beta=0\) for any other column sequence with signed
digits vanishing successively at initial zero trits and with
the same seven-residue restriction.

**Interior test.** Suppose the arrays on the whole integer
line have vanishing Hankel minors of order \(d+1\) for W.
Then \(W_j=0\) for every j. To see this, the span of all
translates of W over \(\mathbb Q_3\) has dimension at most d.
Indeed a finite independent family of functions on a set is
detected by a finite list of evaluations. Thus W satisfies
a nonzero linear recurrence of order at most d. Normalize
its coefficients in \(\mathbb Z_3\) with at least one unit.

On the module of all bilateral 3-integral solutions of this
recurrence, the shift to power q is the identity modulo 3.
For the reduced recurrence discard any leading and trailing
zeros, allowed on a bilateral sequence. The resulting
recurrence is invertible of order at most d, or forces
the sequence to vanish modulo 3. This proves the assertion
by the choice of q. In fact for shift operator T we have
\(T^q=1+3B\) with B an endomorphism of the module, since
division of the difference by three still satisfies the
recurrence. In particular \(T^{3q}\) acts as identity
modulo nine.

If W is nonzero, take the minimum valuation a of its entries,
divide by \(3^a\), and choose a unit at index j. In the
nonresonant case \(D=W\), so this unit repeats at step
\(3q\) modulo nine. The angle test with \(r=0\) is impossible.

At zero angle we use the fact that **W is already a
difference at stride q**. For every \(b\ge0\),
\[
       \frac{D_{j+3^b q}-D_j}{3^{a+b}}
                     \equiv\frac{W_j}{3^a}\pmod3 .               \tag{8}
\]
In fact the numerator divided by \(3^a\) is the sum of the
first \(3^b\) q-translates of \(W/3^a\) at j. Passing
from b to \(b+1\) averages three translates at stride
\(3^b q\) after normalization. If the corresponding operator
is \(A=1+3B'\), the average
\((1+A+A^2)/3=1+3B'+3(B')^2\)
is an integral endomorphism congruent to the identity.
This proves (8) at all indices, with right side unchanged
under q-shifts.

Choose \(0\le b\le2\) so the preceding windings ending at
\(-(a+b)\) are \(1,2\), possible since there are no
consecutive ones and no three consecutive twos.
The eight columns \(j+t3^b q,\ 0\le t<8\) have D entries
agreeing modulo \(3^{a+b}\), distinct modulo \(3^{a+b+2}\).
Use (8) for gaps prime to three in t, and (8) at \(b+1\)
for gaps three or six. The common latest \(a+b\) signed
digits can be read and subtracted, leaving eight different
residues modulo nine. This contradicts the triangle test and
proves the interior assertion.


## 5. A decaying rational sequence

We use the following elementary 3-adic fact.

Let \((E_j)_{j\ge0}\) in \(\mathbb Z_3\) tend to zero and
have a rational generating series over \(\mathbb Q_3\).
Unless E is eventually zero, there is an infinite arithmetic
progression on which
\[
                  v_3(E_j)=a_*+r(j-j_*),\qquad r>0
                       \text{ rational},                          \tag{9}
\]
and the normalized units are constant modulo nine.

Here is a proof avoiding any choice of roots in an extension.
Write the series as \(F(X)/G(X)\) with coprime polynomials
and \(G(0)=1\). Since the sequence is not eventually zero,
G has positive degree. For a series \(\sum e_i X^i\) with
\(v_3(e_i)-t i\to+\infty\), use the **last** index minimizing
\(v_3(e_i)-ti\) for the nonzero series. This index adds under
multiplication of two such series. At the sum of the last
indices only one product term has the minimum combined
weight, and at each later index every term has larger weight.
The weighted decay is also preserved under multiplication
since for large index at least one factor index is large.

By Bézout, \(1/G\) is a polynomial combination of \(F/G\)
and 1. At \(t=0\) the coefficients of both G and \(1/G\)
therefore tend to zero. Their product has last index zero,
so \(v_3(g_i)>0\) for every nonconstant coefficient of G.
Let
\[
                         r=\min_{i\ge1} v_3(g_i)/i>0.
\]
The coefficients \(E_j\) cannot satisfy
\(v_3(E_j)-rj\to+\infty\). Otherwise at \(t=r\) the
same product argument would apply, though G has positive
last index there.

Put \(A_j=3^{-\lfloor rj\rfloor}E_j\). For all sufficiently
large j its recurrence is
\[
         A_j=-\sum_{i\ge1}g_i
            3^{\lfloor r(j-i)\rfloor-\lfloor rj\rfloor}A_{j-i}.
\]
These coefficients are 3-integral since
\(v_3(g_i)\ge\lceil ri\rceil\), and periodic in j with
period the denominator of r. Consequently the valuations
of \(A_j\) are bounded below and \(A_j\) does not tend to
zero. After multiplying by a fixed power of three to clear
denominators, this sequence is eventually periodic modulo
each fixed power of three by the finite state recursion,
including its coefficient phase. Take a precision at least
two higher than a valuation occurring infinitely often.
On one recurring class both that valuation and the
normalized unit modulo nine are constant. Use a step also
divisible by the denominator of r. Undoing the scaling
gives (9).

## 6. Killing the tails on a half-line

Take limits as \(m\to\infty\) starting at the left end of
the observed columns in §4. We may take a subsequence so
all arrays, phases, 3-adic values and joint laws converge
on finite windows. All Hankel minors of order \(d+1\)
vanish on the resulting half-line W. The marginal tag
array of **each** of the two launches is spatially stationary.
This follows from its uniform marginal on the cycles and
holds even though the joint comparison is made on a
one-sided packet.

First \(W_j\to0\) 3-adically almost surely as \(j\to\infty\).
Indeed if a fixed nonvanishing precision persisted along a
sequence of indices escaping the end, recenter there and
pass to a bilateral limit. When \(\beta=0\) nothing changes
in the calendar. For nonresonant \(\beta\), at center b
replace z by \(\{z+b\beta\}\) and divide all recentered D
values by \(2^{\lfloor z+b\beta\rfloor}\), a 3-adic unit.
The equations then have the original form. A calendar
threshold may occur at the limiting phase in this deterministic
recentering. One can pass to a side at such a threshold,
or keep all the limiting integer calendar and wrap data.
The angle test only uses the strict interiors of its
intervals, and all its winding and floor formulas hold
there. In the bilateral test the nonvanishing precision
at index zero is retained, a contradiction.

In the nonresonant case \(D=W\) has rational generating
series by the rank bound, since the first \(d+1\) forward
translates are linearly dependent. The decaying sequence
test of §5 and the angle test now force W eventually zero,
as \(\beta-r\delta\) is irrational for every rational r.

At zero angle, since \(W_j=D_{j+q}-D_j\to0\), the D values
converge on each residue class modulo q by the ultrametric
triangle inequality. Call the q-periodic list of their
limits \(B_j\). Put \(E_j=D_j-B_j\). Then \(E_j\to0\)
and E has a rational generating series, since W does and
\(W_j=E_{j+q}-E_j\). We claim that the **angle test still
applies to E**.

To verify this, fix a preceding date and residue class
modulo q. The signed tag differences there are eventually
constant along the class, since they are determined by
a fixed finite number of trits of D. Write their ultimate
value as b. If \(b\ne0\), each of the two launches has
an eventually constant sequence of its own tags along
the same class. By spatial stationarity of each marginal
such a sequence is almost surely constant on the entire
class, including its finite start. In detail, the event
of constancy from a fixed index on has the same probability
for all starting indices. The events increase to eventual
constancy, so the difference has probability zero. This
works simultaneously at all the countably many dates
and residue classes.

Subtracting the limiting digit b from the signed differences
thus either leaves all these digits unchanged or sets them
all to zero on the class. These are exactly the digits of
E in the backwards recurrence, by taking the 3-adic limit
on that class and subtracting. More explicitly each finite
number of backwards steps for D gives the corresponding
steps for B by continuity after the stabilized digits
are known. The new signed digits belong to \(\{-1,0,1\}\),
so a run of initial zero trits forces the digits to vanish
as usual. On a pair of windings \(1,2\) deleting either
or both entries still gives a signed numerator among
\(0,\pm2,\pm3,\pm5\). This proves the claim.

If E were not eventually zero, §5 would now give a
progression (9) with \(\beta-r\delta=-r\delta\)
irrational, contrary to the angle test. Thus W is eventually
zero in this case as well.

A finitely supported nonzero sequence with last nonzero
index b has a nonzero Hankel determinant of order \(b+1\),
by reversing the columns of the square matrix on
\(0,\ldots,b\). Since our Hankel rank is at most d, it
follows that
\[
                        W_j=0\qquad (j\ge d) .                     \tag{10}
\]
The right-end limit has the same conclusion, measured
from that end. Indeed in the nonresonant case reverse
the indices with the phase adjustment above and use
angle \(-\beta\). In the zero-angle case put
\(D'_j=D_{m-1+q-j}\); then \(D'_{j+q}-D'_j=-W_{m-1-j}\).
The marginal arrays are still stationary after reflection.
All the arguments therefore apply.

## 7. Recovering a whole middle strip

We detail the passage from these compactness statements
to entropy, to account for the growing width m.

At each fixed L there is a finite \(M_L\) such that in
every fixed-m limiting comparison the entries at distance
at least \(M_L\) from both ends are zero modulo \(3^L\)
almost surely. Otherwise take a sequence of such arrays
with a violating position arbitrarily far from the ends
and recenter at that position. The deterministic bilateral
limit contradicts the interior test exactly as in §6.
This argument uses only the calendars, triangle restrictions
and vanishing minors, with no need for stationarity in
the recentered limit. Increase \(M_L\) to at least d.

Thus to get agreement on the central \(m-2d\) columns in
(7), only the **bounded** strips of distances from d through
\(M_L-1\) remain to check. Their discrepancy probability
tends to zero as \(m\to\infty\), by the two half-line
limits and (10). Otherwise a subsequence with probability
bounded away from zero would persist in one such limit,
since the specified test is on finitely many residues.
The past calendar agrees almost surely in the fixed-m
limit and the supplementary tags on wrap dates in the
zero-angle case have vanishing probability there.

For precision, for a finite random variable X and conditioning
record Y, the error probability in predicting X by the most
probable value given Y is at most the disagreement probability
of two independent draws given Y. This follows from
\(\sum p_x^2\le\max p_x\) for each conditional law. The
conditional entropy is at most binary entropy of the error
probability plus the probability times log alphabet size.
Apply this separately to the inner region of distance at
least \(M_L\) and to the two bounded strips. In the inner
region, for each fixed m the discrepancy probability tends
to zero as p grows, and the alphabet size is fixed at that
step. In the strips the alphabet size is bounded solely
in terms of L and \(M_L\), allowing m to grow after the
cycle limit. These observations give
\[
    \lim_{m\to\infty}\limsup_{p\to\infty}
     H\big((V_j[-L,0))_{d\le j<m-d}\mid P_m[0,n)\big)=0 .          \tag{11}
\]
The law extractions in the proof may always be made on
subsequences realizing any contrary limsup.

To bound the cost of the outer d columns on each side,
drop conditioning except on their neighboring V columns
in the middle. For any fixed \(m_0\) and \(m\ge 2d+m_0\),
the total extra cost is at most
\[
          2\big(H_{m_0+d}(L)-H_{m_0}(L)\big)                       \tag{12}
\]
after the cycle limit, where \(H_b(L)\) is the entropy of
b consecutive V columns on L dates in the limiting law.
Indeed each side can use its nearest \(m_0\) interior
columns and the marginals are invariant under translation.
The limiting temporal rates of V are nondecreasing in the
width and bounded by \(h_\infty<\infty\).
Thus after division by L, (12) can be made arbitrarily
small by first letting L grow and then \(m_0\) grow.
Together with (11), and the vanishing past calendar
and wrap costs conditional on the future, this contradicts
(5). It proves (1).

Finally \(a_i=b_i+c_{i+1}-c_i\). On each fixed finite
number of columns, the winding words have zero temporal
rate and the endpoint tags cost a bounded amount. Therefore
all the limiting temporal entropy rates transfer to the
native valuations upon passing to a common subsequential
limit, giving the same conclusion there.

The result forces complexity of the translated tapes of a
hypothetical cycle. It does not exclude cycles or address
unbounded growth.


## Finite verification

[AllColumns.lean](AllColumns.lean) checks the normalized stride
argument (8) and its eight-index contradiction for integer
representatives in an abstract family closed under addition,
translation and normalized period differences. It checks
independence from the last nonzero support index, the
weighted last-index comparison, the periodic recurrence
exponent calculation and preservation of the triangle
restriction when ultimate digits are deleted. Lean 4.36.0
with Mathlib and warnings as errors reports only standard
logical axioms on the printed results. The use of 3-adic
compactness, rank, limiting stationary laws and entropy
is a written proof.

[test_all_columns.py](test_all_columns.py) checks 36 triangle
deletions, 20,480 weighted polynomial products, 720
antiderivative tests through recurrence order six and
258 decaying rational generating series. Run with the
current directory on LEAN_PATH.

~~~sh
lean -DwarningAsError=true -o PolynomialPackets.olean PolynomialPackets.lean
lean -DwarningAsError=true -o EntropyLags.olean EntropyLags.lean
lean -DwarningAsError=true AllColumns.lean
python -OB test_all_columns.py
~~~
