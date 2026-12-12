# A uniform separation theorem for many Collatz tracks at arbitrary fixed spread

**Proposed written proof.** Let \(L\ge1\) be an integer and put
\[
 N=\lfloor s^{333/1000}\rfloor,\qquad
 M=2^{1+6300(L+2)}.
\]
There is a \(c_L>0\) such that the following holds for all sufficiently
large \(s\). Take \(M\) tracks of positive odd integers
\[
 2^{a_{i,j}}x_{i+1,j}=3x_{i,j}+1,\qquad
 s\le x_{i,j}\le 2^L s,\qquad a_{i,j}\ge1
\]
on dates \(0\le i\le N\), with departures for \(i<N\). Suppose the
\(M\) odd states at each date are distinct. Then **some pair of tracks
has different native valuations on at least \(c_L N\) dates.**

In particular, in any primitive positive odd cycle of period \(p\),
minimum \(s\) and maximum \(\le 2^L s\), every shift \(h\) of order
\(p/\gcd(p,h)\ge M\) satisfies
\[
 \#\{i\bmod p:a_i\ne a_{i+h}\}\ge c_L p/M .
\]
Indeed use \(M\) consecutive multiples of the shift as the tracks
on each length-\(N\) interval. At least \(c_L N\) dates have some
adjacent pair of valuations different. Average over interval starts
and use the union bound.

This extends the *many-track* conclusion of
[DENSITY](https://github.com/GettysburgResearch/collatz/blob/ef5c4e28af626575140b173f7e19c2c90a67e10d/research/coordinates-20261212/returns/DENSITY.md)
to every fixed spread. That proof gives much better constants at small
spreads. See also [EightShifts](EightShifts.md) for all nontrivial shift
orders below eightfold spread. The arithmetic input here is the same
external preprint bound \(\mu(\log_2 3)\le3\), as stated in
[G. Chudnovsky, Theorem 11.1](https://arxiv.org/pdf/2610.28079)
and implied by [this Corollary 1.2](https://arxiv.org/pdf/2611.30820#page=2).
The reported formalizations of this input have not been replayed here.
The separation bound is ineffective.

## Outline

Small integer projections can carry the information needed to recover
a much larger integer difference. At a local time scale \(T\), a pigeonhole
argument produces projections whose values stay below \(O(T^{41/40})\)
throughout the block. Their *joint* state has fewer than \(T\) possible
values by a count of common valuation words. Reading a projected state
at 2 can then recover the common grade of the original tracks. When
this cannot be done, a large selected subset has identical grades.
These failures must occur on a positive fraction of dates with different
grades among the original tracks. Repeating on the selected subset
charges disjoint sets of dates. Adapting the block lengths to the
diameters lets this work even for very uneven gaps between columns.

## 1. Common calendar and large gaps in density

Suppose otherwise along a sequence \(s\to\infty\), with \(o(N)\)
disagreements for each pair. Constants may depend on \(L,M\). Use binary
logarithms, \(\gamma=\log_2 3\), and put
\[
 B_i=\lfloor i\gamma\rfloor,\quad b_i=B_{i+1}-B_i,\qquad
 k_j=\lceil\log(2^L s/x_{0,j})\rceil,\qquad
 g_{i,j}=k_j+\sum_{t<i}a_{t,j}-B_i,\quad Z_{i,j}=2^{g_{i,j}}x_{i,j}.
\]
Then \(0\le g_{i,j}\le G=L+2\) eventually. In fact
\[
 \log Z_{i,j}=\log(2^L s)+u_j+\{i\gamma\}
                   +\sum_{t<i}\log(1+1/(3x_{t,j})),\qquad 0\le u_j<1 ,
\]
and the last sum is \(O(N/s)=o(1)\). We have
\[
 2^{b_i}Z_{i+1,j}=3Z_{i,j}+2^{g_{i,j}},\qquad
 g_{i+1,j}-g_{i,j}=a_{i,j}-b_i .                                  \tag{1}
\]
The vector of all relative grades \(R_i=(g_{i,j}-g_{i,1})_j\)
changes only \(o(N)\) times. A length-\(n\) calendar word occurs in at
most \(n+1\) versions since the initial phase is cut by \(n\) translated
thresholds. Every interval of length \(k\) has multiplier
\(3^k 2^{-\sum b}\) between \(1/2\) and \(2\).

For every fixed \(C\), only \(o(N)\) dates have some
\(|Z_{i,j}-Z_{i,k}|\le C\), \(j\ne k\). Each difference is a
nonzero integer by oddness and distinctness. Split at changes of
\(R_i\). On any piece the forcing of the difference in (1) has fixed
strict sign or is zero. In the first case divide the trajectory by
the cumulative multiplier from the left endpoint. Its increments have
constant sign and absolute size bounded below. Thus only \(O_C(1)\)
dates are small. In the zero case a nonzero state at the start of
\(l\) homogeneous steps has magnitude at least \(2^l\) by divisibility.
This again allows only \(O_C(1)\) small dates per piece. Sum over the
fixed number of pairs.

## 2. A local block and a small family of measurements

Use any fixed subset \(S\) of columns, and reset the date at the left
endpoint of a block to zero in the next calculations. Write
\[
 H=\max_{j,k\in S}|Z_{0,j}-Z_{0,k}|,\qquad
 T=\lfloor H^\alpha\rfloor,\qquad .331\le\alpha\le .332 .
\]
Take blocks of \(T\) dates with \(H\to\infty\) and \(o(T)\) changes of
relative grades. All estimates below hold along any such sequence.
By (1) the diameter on this block is at most \(C H\). A pair realizing
\(H\) at the start will be called the anchor. Its signed differences
at the \(T\) dates are comparable in absolute size to \(H\), since
the accumulated forcing costs \(O(T)\). They are all distinct. A repeat
at distance \(1\le k<T\) would give
\[
 |1-3^k2^{-\sum b}|\ll k/H,\qquad \|k\gamma\|\ll k/H.
\]
This contradicts \(\|k\gamma\|\gg k^{-2-.005}\) from the cited input,
since \(.332(3+.005)<1\).

For any \(U\subseteq S\), measure all integer forms \(D_i=\ell\cdot Z_i\)
supported on \(U\) with
\[
 \sum_j\ell_j=0,\qquad \|\ell\|_1\le164 B,\qquad
 |D_0|\le T,\qquad B=\lfloor T^{1/40}\rfloor.
\]
Each measured state is \(O(T^{41/40})\) throughout the block, since
each step has forcing \(\ell\cdot (2^{g_{i,j}})_j=O(B)\) and all
interval multipliers are bounded.

A mask \(u\in\{0,1\}^U\) is called invisible on \(U\) if
\(\ell\cdot u\) is even for all those forms. Partition \(U\) by
equality of evaluations on all invisible masks. There are **at most
\(2^{81}\) classes** once \(H\) is sufficiently large.

Indeed otherwise choose 82 masks \(u_t\) and pairs \((j_t,k_t)\)
in order. At step \(t\) choose a pair agreeing on all earlier masks
and differing on some invisible mask \(u_t\). This is possible since
the preceding masks define at most \(2^{81}\) classes. Write
\(d_t=Z_{0,j_t}-Z_{0,k_t}\). The \(B^{82}\) choices \(0\le v_t<B\)
give sums \(\sum v_t d_t\) in an interval of length \(O(BH)\).
Since \(H\le T^{1/.331+o(1)}\) and \(1/.331<1+81/40\), there are
two distinct choices with sums within \(T\). Divide the coefficient
differences by the largest common power of two to get integers
\(w_t\), at least one odd. The form
\[
                  \ell=\sum_{t=1}^{82} w_t(e_{j_t}-e_{k_t})
\]
meets all three bounds. Let \(t\) be the first odd coefficient.
The terms before it are even and all later pairs agree on \(u_t\).
Thus \(\ell\cdot u_t\) is odd, a contradiction.

Starting with \(U_0=S\), choose \(U_{r+1}\) to be a largest class
of this partition on \(U_r\) for \(0\le r<G\). Write \(S'=U_G\).
We have
\[
                         |S'|\ge 2^{-81G}|S| .                    \tag{2}
\]
Use all the forms from these nested sets as a single joint measurement.

## 3. Reading the measurements

Suppose \(R_i\) is supplied. It determines every minimum-grade mask
\(u_j=1_{g_{i,j}=m}\) on any \(U_r\), where \(m=\min_{j\in U_r} g_{i,j}\).
If the mask is visible, some measured form has \(\ell\cdot u\) odd.
Since the \(x_{i,j}\) are odd,
\[
                        v_2(D_i)=m .
\]
Hence all grades are recovered from the joint state and \(R_i\).
If all the masks are invisible then **every grade on \(S'\) is the
same**. At each step either the selected class is entirely at the
current minimum, or that minimum increases by at least one. There are
only the levels \(0,\ldots,G\).

Charge the dates
\[
   E=\{i:\text{grades on } S \text{ are not all equal but those
                         on } S'\text{ are all equal}\}.          \tag{3}
\]
This set is read from the relative grades. Given the current joint
state, calendar, relative grades and an extra common grade on charged
dates, one can compute every measured forcing and the anchor forcing.
Indeed on uncharged dates either the grades on \(S'\) differ and the
preceding readout works, or all grades on \(S\) agree and the balanced
forcings vanish. Thus (1) advances the joint state exactly.

## 4. Information cost of the charged dates

We show
\[
                              |E|\ge(.013-o(1))T .                 \tag{4}
\]
First, on any contiguous run of length \(l\), the number of possible
grade words in one column given the calendar is at most
\[
                              C_L\,3^{.951l}.                     \tag{5}
\]
Specify the first grade and the positive native letters, whose sum is
\(\le l\gamma+O_L(1)\) by (1). Weight each native word by
\((3/8)^{\sum a}\). The total weight over all length-\(l\) positive
words is \((3/5)^l\). The rate bound follows from
\[
  \log(3/5)+\gamma\log(8/3)=4\gamma-\gamma^2-\log 5<.951\gamma.
\]
For example \(\gamma>19/12\), \(\log 5>65/28\), and
\((3.049-x)x\) decreases for \(x\ge19/12\).

Choose
\[
  n_0=\lceil(41/40)\log_3 T\rceil+C_0,\qquad
  n=\lceil\log_3 H\rceil+C_0
\]
with a sufficiently large fixed integer \(C_0\). Then
\(0<n-n_0\le2\log_3 T+O(1)\). In a length-\(n\) window,
the calendar and relative grades, with the base grade on the first
\(n_0\) dates, determine the initial joint state. Indeed all initial
differences between candidates for any one measurement are divisible
by \(2^{\sum b}\ge 3^{n_0}/2\) by (1), beyond their size. The same
argument with \(n\) dates of known anchor forcing determines the initial
anchor difference. All comparisons here are between windows in the
same block, so the sets, forms and anchor are fixed.

Now specify a window by the following data.

* Its calendar and relative grades.
* The base grade word on the first \(n_0\) dates.
* The base grade word on charged dates in the remaining \(n-n_0\) dates.

These data determine the anchor difference at its start. Use the
first part of the window to determine and advance the joint state.
Then use the readout of §3 to get the rest of the anchor forcing.
Distinct windows have distinct anchor differences, so this is an
injective description of the starts.

If (4) fails by a fixed margin along a subsequence, a positive
proportion of length-\(n\) windows have at most \(.013(n-n_0)\)
charges in the last part. This follows by averaging over starts,
since \(n=o(T)\). All but \(o(T)\) windows have \(o(n)\) relative-grade
changes, again by averaging with a slowly vanishing cutoff. For those
windows the first item costs \(2^{o(n)}\) choices, by the calendar
bound and the binomial count for a fixed alphabet with \(o(n)\)
changes. The last item consists of \(o(n)+1\) contiguous runs since
the charge is determined by the relative grades. By (5) the total
number of descriptions needed for this positive proportion is at most
\[
  2^{o(n)}3^{.951(n_0+.013(n-n_0))}
       \le T^{.951(41/40+2\cdot.013)+o(1)}
       = T^{.999501+o(1)}=o(T).
\]
This contradiction proves (4).

## 5. Adaptive subdivision

Take 77 strictly decreasing exponents \(\alpha_1,\ldots,\alpha_{77}\)
in \([.331,.332]\). At the first level use all columns. Partition
the dates greedily into blocks of the preceding type with exponent
\(\alpha_1\). At each successive level partition each retained parent
block using its selected subset \(S'\) as the columns and the next
exponent. The following details justify applying (4) throughout.

* By §1 choose a threshold \(C_s\to\infty\) so slowly that dates with
  any pair gap below \(C_s\) number \(o(N)\). At such starting dates
  discard a singleton. Otherwise start a block of the specified length,
  discarding a final remainder if the block would not fit.
* The first-level final remainder is \(O_L(s^{.332})=o(N)\). Within
  a parent with initial diameter \(H\), every child has starting
  diameter \(O(H)\). Hence the final remainder is \(o(1)\) times the
  parent's length uniformly, by the strict decrease of the exponents
  and \(H\ge C_s\).
* Discard blocks with relative-grade change fraction above a slowly
  vanishing threshold whose product with \(N\) dominates the total
  number of changes. These losses are \(o(N)\) per level by disjointness.
  On every retained block the error in (4) tends to zero uniformly,
  as otherwise a sequence of violating blocks would contradict §4.
* By (2) and \(77\cdot81<6300\), at least two columns remain throughout.

Each level covers \(N-o(N)\) dates and charges at least
\((.013-o(1))N\). The charges are disjoint across levels. Once a date
is charged, every surviving column at that date has the same grade
in the selected subset and therefore in every further subset.
But \(77\cdot.013>1\), giving the required contradiction.

## Scope

The conclusion concerns fixed spread and sufficiently many distinct
aligned tracks. It does not rule out a low-order shift with few
disagreements at large spread. Nor does it exclude cycles with no
near repetitions. None of the diameter comparisons require a
common ordering of the columns.

## Replay

Run `lean -DwarningAsError=true ManyTracks.lean` in a Lean and Mathlib
4.36 environment, and `python3 -B test_many_tracks.py`. The Lean file
checks the numerical margins and proves the general mask-class bound
including its pigeonhole and parity arguments, the minimum-grade
readout, and recovery of the anchor from the two homogeneous difference
tests and the readout condition. The Python check tests nested masks
in three small examples. The asymptotic estimates, calendar, coding
and subdivision are written proofs.
