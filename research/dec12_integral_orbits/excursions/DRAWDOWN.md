# A missing band would require recurrent large drops

**PROPOSED written theorem.** Use \(T(2x)=x,\ T(2x+1)=3x+2\).
All logs are binary, \(\gamma=\log_2 3\). Consider N consecutive
distinct shortcut states \(x_0,\dots,x_{N-1}\le N^B\), for any
fixed \(B\ge1\). Write \(y_i=\log_2 x_i\). Define a truncated
downward variation by
\[
     D_a(y)=\max\sum_j(y_{s_j}-y_{t_j}-a)_+ ,                     \tag{1}
\]
over disjoint intervals of steps \(0\le s_j<t_j<N\) ordered with
\(t_j\le s_{j+1}\). Only the part of a fall **beyond** a units
of log height counts.

A hit means that an odd state contains a fixed nonempty binary
word W, read from high to low in the printed numeral, wholly
within positions \([A,A+C]\) from the units bit. Suppose along
a sequence of such segments and choices of A we have
\(A\to\infty,\ A=o(\log N)\), and only \(o(N)\) hits for widths
\(C\to\infty\). Then for each fixed \(0<\epsilon<1\)
\[
              \boxed{\quad
      D_{(1-\epsilon)A}(y)\ \ge\ (1/B-o(1))N .\quad}              \tag{2}
\]
More precisely this much information is needed in long stretches of
even steps. Fix any integer \(R_0\ge1\) and any constant \(K>1\).
At least
\[
                     (1/B-2/K-o(1))N                              \tag{3}
\]
dates i begin \(R_0\) consecutive even departures **and** have
some \(i<j\le\min(i+\lceil KA\rceil,N-1)\) with
\(x_j\le x_i\,2^{-(1-\epsilon)A}\).
The \(o(1)\) may depend on the fixed parameters. In particular
if a fixed margin of (2) or (3) fails, some **fixed width** and
positive hit fraction suffice along that family. This follows by
diagonal selection. The necessary conditions allow very large
oscillations, which remain an obstruction.

Compare [PR 234, REVERSE](https://github.com/GettysburgResearch/collatz/blob/a49b571b481b96d8d6a916c0f7ea9d2685dc9b96/research/integer-fibres-20261212/bands/REVERSE.md).
That proof charges the maximum inverse multiplier on a separate
run. Here we maintain a whole interval of possible residues while
moving backwards across the runs. It can shrink again on a later
reverse step. The cost of branching is paid when it becomes wider
than the available residue interval during a halving string.

## 1. Which equations must be encoded

Use the mask of
[PR 234, BAND_CODE §2](https://github.com/GettysburgResearch/collatz/blob/a49b571b481b96d8d6a916c0f7ea9d2685dc9b96/research/integer-fibres-20261212/bands/BAND_CODE.md).
Its outside input is the topological circle theorem of Furstenberg.
Take the auxiliary R there tending to infinity sufficiently slowly
that it is also \(o(A)\). Cancel the fixed power of two from D
as in REVERSE. Thus for some fixed odd positive integer D,
\(b=A+o(A),\ M=2^b\), there are centered integers
\(r_t\equiv D x_t\bmod M\) in \([-M/2,M/2)\) and
\[
       2r_{t+1}=3^{e_t}r_t+D e_t+M k_t,\qquad e_t=x_t\bmod2.       \tag{4}
\]
The mask has \(o(N)\) changes. At an unmarked step \(k_t=0\).
There are \(o(N)\) marked odd steps, on which \(k_t=O_D(1)\).
In particular all but \(o(N)\) marked dates begin at least
\(R_0\) consecutive even steps. We will need **no bound** on
the fraction of marked even dates.

Set \(L=\lceil B\log N\rceil+1\). A uniform launch among the
\(N-L\) starts with L available transitions has entropy
\(\log N-o(1)\). Its L-bit parity word determines the launch,
since it determines the start modulo \(2^L\) and the states are
distinct and smaller than \(2^L\).

Divide a window into pieces of size at most
\(m=\lfloor\sqrt b\rfloor\), cutting at every change of mark
and isolating each marked odd step. This can be done by adding
cuts to a regular m-grid. Specify the types, boundaries, marked
odd errors \(k_t\), and each piece's total odd count. These data
cost \(o(L)\) in entropy averaged over launches. Indeed the
expected number p of pieces is \(o(L)\) by the mask bounds.
Encoding the positions and types of cuts costs
\(O(p\log(2L/p)+\log L)\) by the binomial bound and concavity,
and the counts cost at most this order by stars and bars.
No unmarked parity word is specified.

## 2. Reverse intervals and the price of a split

Index pieces in chronological order. Process them from the right
starting with the full interval of M terminal residues. Write
\(2^w\) for an upper bound on the number of consecutive integers
in the current enclosing interval. We will choose the same w on
every branch, in \([a,b]\), where \(a=4m+O_D(1)\). On a piece
of length l with q odd steps put \(\Delta=l-\gamma q\).
Use the update
\[
       w'=\min\{b,\ \max(a,w+\Delta)+2\}.                          \tag{5}
\]
The additive 2 here is per piece. It can be included as a small
perturbation of every increment in all variation estimates.

On an unmarked piece, given an endpoint residue z, each possible
initial residue differs from \(2^l 3^{-q}z\) by at most
\(D l 2^l\), by (4). The enclosing interval therefore has at
most
\(2^{w+\Delta}+2D m 2^m+1\) integers before clipping to the
centered range, within (5). This costs no branching data. The
same argument on an isolated marked odd step uses its supplied
\(k_t\) as a known translation.

On a marked even piece we have
\[
                   r_{\rm left}=2^l z-M k
\]
for a unique integer k given z. As z ranges over the current
interval, at most \(2+2^{w+l-b}\) such integers k are possible,
by the length of the scaled interval divided by M. For any one
k the possible initial residues lie in an interval of at most
\(\min(M,2^{w+l})\) integers. Thus we can record the choice
using at most
\[
                      (w+l-b)_++3                                \tag{6}
\]
bits, continuing on this one branch with (5). All lists and
enclosing intervals can be recomputed from previous choices and
the specified data. These bounds are uniform even though many
integers in an enclosing interval might be impossible.

At the end send the initial centered residue in b bits. This
suffices to read the entire word forwards. On an unmarked piece
the low bit of \(r_t\) is \(e_t\) and (4) gives the next residue.
On a marked odd step the error has been supplied. On a marked
even piece recover z from the initial residue and the recorded k.
All steps there are even. This proves the code bound.

## 3. Accounting for the variation

We give an elementary accounting rule for (5). Work **in reverse
order**, setting \(z=w-a,\ H=b-a\). It starts at H. Write
\(v=\Delta+2\). At a step allow a lower reflection to 2 in place
of zero, so
\(z'=\min(H,\max(2,z+v))\). Charge the positive part
\((z+v-H)_+\) even on pieces with no actual branching, to upper
bound (6) apart from its constant.

Group the steps into stretches ending just before a lower
reflection. From a reset to 2 until the last positive charge
of such a stretch, telescoping shows that the total charge is
the sum of v on that subinterval minus \(H-2\). This follows
because the level at the last charge is H. If there is no
charge, use zero. On the initial stretch use the same bound
with an extra \(H-2\) since its initial level was H. The
subintervals are disjoint. The total of the perturbations +2
is at most twice the number of pieces. Finally the sum of
\(\Delta\)'s on a chronological interval \([s,t)\) is
\[
       y_s-y_t+\sum_{s\le i<t,\ e_i=1}\log_2(1+1/(3x_i)).
\]
These latter corrections total \(O(\log N)\) over the full
segment by distinctness. We have \(H-2\ge(1-\epsilon)A\)
eventually. Thus the mean description cost is bounded by
\[
        2b+o(L)+\mathbb E\,D_{(1-\epsilon)A}
                          (y\text{ on the launch window}).        \tag{7}
\]
Here the average correction on windows is \(O(L\log N/N)\).

For a uniform window of L transitions the expected variation
is at most \(L D_{(1-\epsilon)A}(y)/(N-L)\). To see this,
partition starting positions by residue modulo L. The selected
intervals in windows of one residue class are disjoint. Compare
(7) with the required entropy \(\log N-o(1)\).
Since \(b=o(L)\), this proves (2).

## 4. Where the charges must occur

For (3) restart the code on disjoint packets of
\(\lceil KA\rceil\) steps inside each L-window, allowing a final
short packet. Include these cuts among the piece boundaries.
This adds \(o(L)\) to the expected overhead. Call a packet bad
if twice its piece count plus its total log correction exceeds
\(\epsilon A/4\). The expected number of steps in bad packets
is \(o(L)\) for fixed K, by the same estimates as before. Send
their parities literally and record flags for them.

In each other packet allow b bits for the starting residue and
up to b bits for the **initial** reverse stretch's first b units
of cumulative charge, including the fraction crossing that budget
only up to b. On all subsequent stretches start counting from
their lower reset. For any marked even piece which still incurs
positive charge, the sum of v from the beginning of its stretch
through this piece is at least \(H-2\), by the same telescoping
argument. Its chronological left endpoint thus has a future fall
within the packet of at least \(H-2-\epsilon A/4\).
Every date in the piece has such a fall with loss at most m,
since one step drops by at most one in binary log height.
For large A this gives the threshold in (3). The paid amount in
(6), ignoring its constant, is at most the piece length, so we
can charge one unit to each of these dates. Dates that do not
begin \(R_0\) consecutive even departures contribute \(o(L)\)
in expectation by the mask property.

Let E be the set in (3). The cost is therefore at most
\[
  o(L)+2b\big(1+L/\lceil KA\rceil\big)+L|E|/(N-L)
\]
in expectation. Comparison with the launch entropy proves (3).

For example these bounds apply to any fixed B, even in the range
where the height ceiling alone is too weak for the estimates of
REVERSE. They use a fixed word W but permit a different launch
and a different interval of descent for every counted site. They
do not imply that large decreases are impossible.

## 5. Finite verification

[Reflection.lean](Reflection.lean) gives another proof of the
variation accounting. Translate the lower reset level from 2 to 0
and shorten the capacity accordingly. Charge **all** upper overflow.
The maximum payoff of disjoint intervals, with their increment sums
less a fee equal to the capacity for each selected interval, equals
the overflow starting empty. Starting full adds at most one capacity.
The file proves this by dynamic programming and verifies the diameter
of the halving carries and the replay of a chosen carry. The payoff
definition groups consecutive selected steps into one interval.
Splitting adjacent selected intervals cannot improve the payoff.

The verification uses integer inputs, hence also rational inputs by
scaling. For real increments the finite recurrence and the maximum
over finitely many choices are continuous. Applying the finite
identity to them by continuity, the mask construction, the code
lengths and the limiting proof are written arguments.
