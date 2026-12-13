# Which binary positions can be exceptional together?

**Proposed written theorem.** Let \(T(2x)=x,\ T(2x+1)=3x+2\).
Take N consecutive **distinct** positive states \(x_i\le N^B\),
where \(B\ge1\) is any fixed real. Fix a nonempty binary word W.
Let \(F(A)\) be the fraction of all dates whose state is odd and
contains W in \([A,A+C]\), reading from high to low with positions
numbered from zero at the units. We require actual printed digits.

For every \(\epsilon>0\) there exist fixed \(C\in\mathbb N\),
\(c,\zeta>0\) depending only on \(B,W,\epsilon\) such that for
all large N there is **one** set \(U\subset\mathbb Z/N\) with
\[
 \frac{|U|}{N}\ge\frac1B-\epsilon,\qquad
 F(A)\ \ge\ c\left(
       \frac{|U\cap(U+A)|}{N}-\epsilon\right)
       \quad(0\le A\le\zeta\log_2 N).                             \tag{1}
\]
The set depends on the segment. One may replace the right-hand
intersection by the larger set of dates \(t\in U\) for which
there are sufficiently many odd dates in a fixed interval
ending a fixed number of places before \(t-A\). We include the precise time shifts below.

Here is a convenient consequence. With \(m=\lfloor B\rfloor\)
one can choose \(c_*,\zeta>0,\ C\) such that for **every**
\(m+1\) distinct integers in \([0,\zeta\log_2 N]\), at least one
of their positive differences A satisfies \(F(A)\ge c_*\).
In particular for each integer \(1\le q\le(\zeta/m)\log_2 N\),
there are at least \(c_*N\) hits in **one** of the m bands
\[
                         [jq,jq+C],\quad 1\le j\le m .             \tag{2}
\]
The same constants work simultaneously for all q. Among the
integers \(1,\dots,D\) at least \(((D+1)/m-1)/2\) give such a
fraction whenever \(D\le\zeta\log_2 N\). We prove this by an edge
count below.

This works without an upper threshold on B, with fixed widths and
a positive proportion. It leaves open which individual position
can be used for large B. Compare [PR 234, DELAY](https://github.com/GettysburgResearch/collatz/blob/a49b571b481b96d8d6a916c0f7ea9d2685dc9b96/research/integer-fibres-20261212/bands/DELAY.md)
for a predictor at one delay, [REVERSE](https://github.com/GettysburgResearch/collatz/blob/a49b571b481b96d8d6a916c0f7ea9d2685dc9b96/research/integer-fibres-20261212/bands/REVERSE.md)
for a result at *every* small position in its range of B, and
[ONE_SEED](https://github.com/GettysburgResearch/collatz/blob/a49b571b481b96d8d6a916c0f7ea9d2685dc9b96/research/integer-fibres-20261212/intersection/ONE_SEED.md)
for a bound with a loss in the frequency at moving positions.

## 1. A single set of dates for all predictors

Read the parity sequence \(e_i=x_i\bmod2\) cyclically for **empirical
probabilities** only. Let I be uniform on the dates and let
\(p_k(i)\) be the empirical conditional probability of one at
i knowing the previous k parities. Put
\(h_k=\mathbb E H_2(p_k(I))\), with \(H_2\) binary entropy in
bits. For \(L=\lceil B\log_2 N\rceil+1\),
\[
                \sum_{j=0}^{L-1}h_j\ge\log_2 N-o(1).
\]
Indeed this is the entropy of the length-L parity word by
stationarity. On all \(N-L+1\) dates without wrap it determines
the initial residue modulo \(2^L\), hence the date, by the parity
bijection and the size assumption. Condition on the indicator
of no wrap. Since \(h_j\) is nonincreasing,
\[
                    h_k\ge \frac{\log_2 N-k-o(1)}{L-k} .
\]
We may assume \(0<\epsilon<1/B\). Take a small constant
\(0<\beta<1/4\) ensuring \(h_k\ge1/B-\epsilon/4\)
for \(k\le\beta L\). Choose \(0<\delta<1/2\) with
\(H_2(\delta)<\epsilon/4\). Use \(k=\lfloor\beta L\rfloor\).
This scale is common to all shifts below.

Put \(U_0=\{i:\delta\le p_k(i)\le1-\delta\}\).
Then \(|U_0|/N\ge1/B-\epsilon/2\). On any event E contained
in \(U_0\) and determined by the preceding \(k\) parities, every
binary prediction from that same information has
\[
        \Pr(E\text{ and prediction wrong})
             \ \ge\ \delta\Pr(E).                                \tag{3}
\]
Indeed the smaller conditional probability is at least
\(\delta\) there. There is no union bound over
delays in (3).

## 2. A deterministic failure of prediction gives a hit

Use the finite circle test in
[PR 234, BAND_CODE §2](https://github.com/GettysburgResearch/collatz/blob/a49b571b481b96d8d6a916c0f7ea9d2685dc9b96/research/integer-fibres-20261212/bands/BAND_CODE.md)
for the open dyadic arc of \(1W\), with constants \(D,m_0,\rho\).
The input is Furstenberg's topological theorem for multiplication
by two and three. Write \(D=2^vD_0\), \(D_0\) odd.

Fix an integer g large enough that
\[
       v+1+g\ge m_0+1+|W|,\qquad 2^{m_0-v-1-g}3^{m_0}<\rho .
\]
Choose a large fixed R. Put \(G=\{i:\sum_{j=0}^{R-1}e_{i+j}
\ge m_0+1\}\) and
\[
             U=\{s\in U_0:s-R-g\in G\}.
\]
Then
\[
                         |U_0\setminus U|\le \epsilon N/4 .       \tag{4}
\]
Indeed the condition \(s-R-g\notin G\) is in the k-past at s
for large N. On it the preceding \(R+g\) places have at most
\(m_0+g\) ones. A date satisfying it can itself be one at most
\(m_0+g+1\) times per disjoint interval of \(R+g\) dates, by
counting the preceding ones in the interval. Hence the joint
probability of this condition and a one at s is at most
\((m_0+g+1)/(R+g)+O((R+g)/N)\). The k-past conditional probability
of a one is at least \(\delta\) on \(U_0\). Divide the last
bound by \(\delta\) and take R sufficiently large.

Set \(J=R+g+v+1,\ b=A+J,\ d=b-v-1=A+R+g\). For every nonwrapping window starting at \(i\in G\),
the circle test gives
\[
       \|D x_i/2^b\|\ge1/8
        \quad\Longrightarrow\quad
          \text{a hit in }[i,i+R)\text{ in the band }[A,A+J].      \tag{5}
\]
Indeed for each \(0\le u,j\le m_0\), the odd step at offset
\(s'<R\) with j earlier odd steps has
\(x_{i+s'}/2^{b-u-s'}\) within \(2^{m_0+R-J}3^{m_0}\) of
\(2^u3^j x_i/2^b\), by the affine formula. The bits of \(1W\)
are then in the band and the initial one guarantees printed digits.
Take \(C=J\).

At \(t=i+d\) the preceding d parities give \(x_i\bmod2^d\).
Of the two lifts modulo \(2^{d+1}\), at most one gives
\(\|D_0 x_i/2^{d+1}\|<1/8\), since the two images are half
a turn apart. Predict the parity at t given by this lift if it
exists, and use an arbitrary bit otherwise. An incorrect prediction
implies the premise of (5), so long as the window does not wrap.
Up to here the lag is \(A+J-v-1\), whose **constant offset**
must be taken into account.

## 3. The same mask at every displacement

Choose \(\zeta>0\) so small
that \(d\le k\) for \(A\le\zeta\log_2 N\) eventually. At date t
the event
\[
               E=\{t\in U_0,\ t-A-R-g\in G\}
\]
is known from the preceding k parities. It contains
\(U\cap(U+A)\), **with shift A itself**. There is no requirement
of invariance of U under a nonzero bounded shift.
Apply (3) to the predictor of §2 with \(i=t-A-R-g\). At most
\(d=O(\log N)\) dates wrap at the left end, and a hit at a fixed
date accounts for at most R failures at this delay. It follows that
\[
            R F(A)\ge \delta\,\Pr(E)-O(d/N).
\]
This proves (1) with \(c=\delta/R\). The same proof directly gives
the stronger bound with \(\Pr(E)\). In particular the proof applies
at zero displacement.

For the consequence choose \(\epsilon\) sufficiently small in terms
of B that
\[
        (m+1)(1/B-\epsilon)-1 > 2\epsilon\binom{m+1}2 .
\]
Any \(m+1\) translates of U have total normalized size at least
\((m+1)(1/B-\epsilon)\). By counting overlaps, some pair has
intersection of normalized size at least \(2\epsilon\). Hence for
the difference of their shifts, \(F(A)\ge c\epsilon=c_*\).
Use \(0,q,\ldots,mq\) for (2). In the graph on \(0,\ldots,D\)
joining a pair precisely for a bad difference, no clique has
size \(m+1\). Turán's theorem gives at least
\((D+1)((D+1)/m-1)/2\) pairs of good difference. Each difference
occurs at most \(D+1\) times. This proves the asserted proportion.

## 4. Substantially fewer multiples suffice

In fact any fixed positive integer m works in the difference and
multiple statements when
\[
       (1-1/\gamma)B < m+1/c_0 .                                  \tag{6}
\]
Here take \(c_0=0.6612\) using the elementary inverse count
[REVERSE §3](https://github.com/GettysburgResearch/collatz/blob/a49b571b481b96d8d6a916c0f7ea9d2685dc9b96/research/integer-fibres-20261212/bands/REVERSE.md).
One may use \(c_0=\gamma-1\) assuming the additional written
inverse theorem in §5 there. For instance at \(B=20\), **six**
positive multiples suffice with the elementary count. At \(B=10\)
**three** suffice by that count, or two with the extra input.
At \(m=1\) this recovers the thresholds of REVERSE.

Here is a direct coding proof for the stronger conclusion. It uses
the same delayed predictions, without using the conditional-entropy bound.
If the result fails we can take a sequence with \(m+1\) positions
\(0=q_0<\dots<q_m=o(\log N)\) by translating the first to zero,
with only \(o(N)\) hits at **each** positive difference even at
widths tending to infinity. Indeed take successively larger widths,
thresholds tending to zero, and smaller fixed fractions of \(\log N\).
The number of differences stays bounded.

Take R tending to infinity so slowly that \(R=o(\log N)\),
\(R\) times the sum of the hit fractions tends to zero, and
\(J=R+g+v+1\) fits in the widths. Take G and g as in §2.
Use one cyclic mask M comprising

* every R-window with at most \(m_0\) ones, including all dates
  within \(g+2\) of the window,
* the \(R+g+2\) dates on either side of every hit at any of the
  selected differences, including the hit,
* the \(R+g+3\) dates on either side of the join of the cyclic
  list.

This mask has \(o(N)\) changes and contains \(o(N)\) ones. For
the first assertion about sparse windows, cut the circle,
cover their union on the line by an irredundant subfamily of at most
\(2N/R+O(1)\), and include the extensions. Each of these windows
contains at most \(m_0\) ones. The other two additions cost \(o(N)\)
sites. Pass to a subsequence with \(|M|/N\to p\).

Let \(\mathcal D=\{q_i-q_j:0\le j<i\le m\}\). Form
\[
       U_*=\{t\notin M:\ t-A\in M\ \text{for every }
                                                A\in\mathcal D\}.
\]
When reading a parity window forward, one can supply all marked
bits at negligible entropy and predict every unmarked bit outside
\(U_*\), apart from an initial \(o(\log N)\) places. Indeed choose
a difference A with \(s=t-A\notin M\). Then
\(i=s-R-g\) belongs to G, or the first mask rule would cover s.
No hit for A occurs in \([i,i+R)\), by the second rule. Use §2
with delay \(A+R+g\). All its required earlier bits are available
after the initial stretch. In particular the shifts in the
definition of \(U_*\) are the **actual differences**, with no
residual offset depending on R.

For clarity the overhead estimate is as follows. Use length L
as in §1. On a uniformly chosen L-window the binary mask costs
\(o(L)\) in entropy by sending its first bit and its changes,
using subadditivity and their vanishing marginal frequency.
The indicator of a marked one costs \(o(L)\) for the same reason.
Supply the first \(\max\mathcal D+R+g=o(L)\) bits literally,
then the requested bits on \(U_*\), whose locations are determined
by the mask at that point. Allow one extra flag and a literal word
on the \(O(L/N)\) fraction wrapping around the end. Hence
\[
  1/B\le\liminf |U_*|/N .
\]
The \(m+1\) translates \(U_*-q_j\) are disjoint: an intersection
would put two members of \(U_*\) at a forbidden difference.
All but the first lie in M. Consequently \(p\ge m/B\).

Finally fix any one of the positive differences A. On every
unmarked step the rounded quotient for this A evolves exactly as
in BAND_CODE. Indeed the step and its successor have the dense
R-window and the no-hit condition by the extra endpoints in the
mask. Apply the reverse description of REVERSE §§1–4 with this
enlarged mask. Only the sparse changes, negligible number of marked
ones, exact unmarked recurrence and \(A+J=o(L)\) are used.
In detail the last \(A+J-v\) parities supply the final needed
signed remainder. On marked steps the remainder is recovered
backwards modulo \(2^{A+J-v}\) using the known parity. On each
unmarked run use the cited price \(c_0\) times its even count plus
sublinear error. Run boundaries, odd counts and errors altogether
cost \(o(L)\) in expectation by sparsity, as in REVERSE. The total
odd fraction tends to \(1/\gamma\) by the product formula on a
polynomially bounded simple path. Thus
\[
           1/B\le c_0(1-1/\gamma-p) .
\]
Together with \(p\ge m/B\) this contradicts (6). The same edge
count as in §3 applies. This proves the simultaneous assertion.

[Disjoint.lean](Disjoint.lean) verifies the injection giving
\(m|U_*|\le |M|\) in an arbitrary additive commutative group,
with the positive shifts indexed from zero. The entropy estimates,
finite circle test and asymptotic theorems are on paper.
