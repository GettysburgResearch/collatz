# Adding the observations from several missing bands

**Proposed theorem using a Fourier estimate.** Keep the word W,
the count of odd hits, \(c=\log_2(3)-1,\ \delta=1-1/\log_2 3\)
and \(z_j\) of [SHIFT_PRICE](SHIFT_PRICE.md). Set \(z_0=1\).
Consider sequences of N consecutive distinct shortcut states.
It suffices that all but \(o(N)\) of them are at most \(N^B\).

For a constant h suppose that for every \(0<s<h\) there is
\(\sigma_s>0\) with
\[
        \#\{i:x_i<N^s\}\le N^{1-\sigma_s}                         \tag{1}
\]
eventually. For a fixed integer \(m\ge1\), assume
\[
                 \boxed{\quad \delta B<h+z_{m-1}/c.\quad}        \tag{2}
\]
There are a fixed width C and positive constants \(\eta,\epsilon\)
such that, eventually, among the positive differences of any
\(m+1\) distinct integers in \([0,\eta\log_2 N]\), some A gives
at least \(\epsilon N\) odd states containing W inside \([A,A+C]\).

For the constant h one can always use \(1/H_2(1/\log_2 3)\)
directly by the distinct case of
[PR 232, RESTRICTION](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/rotation/RESTRICTION.md)
in the proof of §1, without (1). With the additional proposed
ordinary interval count in
[PR 237, FLOOR](https://github.com/GettysburgResearch/collatz/blob/d9b487bf25dd975afe0392a36cfac3581cc0cad1/research/delayed-parity-20261212/slopes/FLOOR.md)
one can use \(h=1/0.935\), by applying the interval count to
\([1,N^s]\). The count in FLOOR §3 is uniform on simple
finite segments. The Fourier and ordinary interval
theorems are external written arguments.

For these two choices the constants are uniform across paths
with the cap on **all** N dates. Here are conservative sufficient
upper bounds for B. The middle column uses the better bound
from SHIFT_PRICE if available.

| m | RESTRICTION or SHIFT_PRICE | With FLOOR |
|---|---:|---:|
| 1 | 7.4886 | 7.5298 |
| 2 | 10.3408 | 10.3865 |
| 3 | 13.1163 | 13.1620 |
| 4 | 15.8637 | 15.9093 |
| 5 | 18.5979 | 18.6435 |
| 6 | 21.3247 | 21.3704 |

The h dependence also covers exponents B beyond this table.
For example on a segment entirely in \([N^{10},N^{30}]\),
(2) holds for \(m=1\). In general the result does not cover
arbitrarily large B at fixed h and m.

## 1. Additive size at the lower scale

All logs are binary. For every fixed \(0<s<h\) and any selection
of \(N^{1-o(1)}\) dates, some fixed number K of copies of the
selected states E satisfies
\[
                            |K E|\ge N^s .                         \tag{3}
\]
Here K E consists of all ordinary sums with repetition. To
see this choose \(s<t<h\) and use (1) at t. Partition the
segment into intervals of length \(\lfloor N^v\rfloor\), with
\(0<v<\min(\sigma_t,1)/2\), discarding the remainder and
intervals containing any state below \(N^t\). This loses only
\(O(N^{1-\sigma_t+v}+N^v)\) dates. In one retained interval
the selected fraction is \(N^{-o(1)}\). The floor case of
RESTRICTION with \(S=N^t\) and length at least \(S^{v/(2t)}\)
gives (3) for a sufficiently high fixed moment. For the indicated
universal choice of h use the distinct case on the whole segment.

## 2. An intersection constraint on the binary digits of every sum

Suppose the conclusion fails and take a diagonal sequence as
in SHIFT_PRICE §1. Write the shifts as
\(0=q_0<q_1<\cdots<q_m=o(\log N)\) after translation. Let
\(\mathcal D\) be all positive differences and M the common
mask. There are two different sets on the cyclic list of dates:
\[
        I=\bigcap_{A\in\mathcal D}(M+A),\qquad U=I\setminus M .
\]
U allows the forward description of a **single parity word**.
Using I instead gives an upper bound for **K-fold integer sums**
for every fixed K. We claim that
\[
                         |I|/N\ge h/B-o(1).                       \tag{4}
\]
In particular the same I works for any given K. We do not
assume that a sum itself has the parity word of one summand.

Assume (4) false, with a fixed positive margin. For
\(L=\lfloor B\log N\rfloor+1\), a positive fraction of length-L
windows then have strictly fewer than \(s\log N\) dates in I,
for some \(s<h\), by averaging. Discard windows crossing the
join and launches with \(x_i>N^B\). Since M has \(o(N)\)
changes and contains \(o(N)\) odd dates, the windows can also
be required to have \(o(L)\) changes and marked ones, including
a padding of length \(o(L)\) on both sides. This follows by
averaging and Markov's inequality with a slowly growing factor.

For each A write
\[
        D x_t=2^{b_A}V_{A,t}+r_{A,t},\qquad
                    -2^{b_A-1}\le r_{A,t}<2^{b_A-1}
\]
in local dates from a launch, with odd D as in SHIFT_PRICE and
\(b_A=A+R+g+1=o(L)\) after removing the power of two from D.
Here R is the increasing auxiliary width and g the fixed margin
of [DIFFERENCES §§2,4](DIFFERENCES.md). Say a step t is clear
for A if the quotient relation
\(2V_{A,t+1}=3^{e_t} V_{A,t}\) is guaranteed by the mask.
We can declare it clear if **either** t or \(t+R+g+1\)
is outside M. In the first case this is the usual unmarked
relation. In the second, the R-windows starting at t and
\(t+1\) have enough ones and no hit by the mask padding,
so both remainders have absolute value less than \(2^{b_A}/8\).
This gives the relation as in [LOCAL §2](LOCAL.md).

Freeze the padded mask, the positions of marked odd steps,
and each initial remainder. For each A split into clear runs,
remaining even runs and isolated remaining odd steps. Freeze
also the count of odd steps on each clear run. The mask fixes
the declared clear status, so there are \(o(L)\) pieces and
all these records together cost \(o(L)\) bits. A common record
still occurs on \(N^{1-o(1)}\) launches. Let E be their starts.

Add the equations for K such starts separately for each A.
On any piece of length l and grade q, the quotient sums obey
\[
             2^l V_{\rm out}=3^q V_{\rm in}+C .                  \tag{5}
\]
The integer C is zero on clear pieces. On pure even pieces it
is bounded in absolute value by \(O_K(2^l)\) by telescoping
the remainders. On the single odd steps it is \(O_{D,K}(1)\).
For each nonclear piece send only \(\lfloor C/2^l\rfloor\).
These bins cost \(o(L)\) bits, even over all A.

For the sum Z of the starting integers send its first
\(\max_A b_A\) low bits and its bits at the local positions j
whose global dates belong to I. Ignore positions outside
\([0,L)\). The quotient above those L bits costs \(O_K(1)\)
bits. We verify injectivity. If two records are identical,
let j be the first differing bit. Choose A with \(j-A\)
outside M, using local indices. The date \(t=j-b_A\ge0\)
is clear by the **second** rule above. The two initial quotient
sums at A differ by \(2^t\) times an odd integer since D is
odd and the initial remainders agree. On a whole preceding
piece (5) forces the two C values to agree modulo \(2^l\),
and hence exactly by the common bin. Thus the power of two
dividing the quotient difference drops by exactly l. A partial
clear piece prior to t obeys the same rule with zero carry.
It follows that the quotient difference at t is odd. But the
clear step requires each quotient to be even, a contradiction.
[MergedMask.lean](MergedMask.lean) checks this argument from
the common-bin differences and the final evenness.

We have proved \(|K E|\le 2^{s\log N+o(\log N)}\) for every
fixed K. Applying (3) with a slightly larger s proves (4).

## 3. Counting the remaining shifts

The following disjoint subsets all lie in M:
\[
                   I-q_m,\quad U-q_j\quad(1\le j<m).
\]
For the first versus any of the others, equality of two
translates would put a member of U in M, by subtracting
\(q_m-q_j\) from a member of I. The other pairs use the
same argument. Thus \(|M|\ge |I|+(m-1)|U|\).

Apply SHIFT_PRICE §§2–4 with \(m-1\) in the price inequality,
keeping the **original** U and prediction. For \(m=1\) use
just the reverse bound \(P(r)\le c(1-r)\), which corresponds
to \(z_0=1\). Both estimates now give
\[
     \frac{z_{m-1}}{B}\le
           c\left(\delta-\frac{|M|}N+(m-1)\frac{|U|}N\right)+o(1).
\]
The \(o(N)\) possible high exceptions do not affect the entropy
lower bound. Indeed the parity word still determines the
launch among nonwrapping windows starting below the cap,
and those windows have probability \(1-o(1)\). The odd
fraction bound still holds. The initial log height is \(o(N)\)
because the first state under the cap occurs at time \(o(N)\)
and each step loses at most one bit in height. The cumulative
log correction is \(O(\log N)\) by distinctness. Substitute
(4) and the disjoint count to contradict (2).
