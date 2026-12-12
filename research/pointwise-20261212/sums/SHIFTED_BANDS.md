# Recovery from interior binary and ternary digits

**PROPOSED written theorem.** At several odd dates, record ordinary
digit bands while leaving *all* lower digits unread. The effective
number of bits can be the length of a union of shifted intervals.
This applies even to relations among the records of many starts. The
argument below allows arbitrary intervening heights by accounting for
the smallest state before each reading. There is a new issue compared
with [erasure of low residues](ERASURE_PROJECTIONS.md). The unknown
lower digits can cause rational dependencies that survive at the
length scale of the readings. We work inside those dependencies and
use three different bases of the same vector space.

For a simple example write \(\gamma=\log_2 3\). Take any family of
positive odd paths of \(O(L)\) steps with all values \(2^{L+o(L)}\).
At a fixed number of dates \(q_i\), read bits \([m,m+r_i)\) of the
corresponding states. The units bit has index zero. Write
\[
 D=\left|\bigcup_i[\gamma q_i+m,\gamma q_i+m+r_i)\right|.
\]
The number of distinct starts giving any one list of readings is at
most
\[
                  2^{\,L-\min(D,L-m)+o(L)} .                      \tag{1}
\]
Here \(0\le m\le L\). Thus for \(D>L-m+\epsilon L\) one has only
\(m+o(L)\) bits of uncertainty. The same bound holds for the number
of distinct integer sums of starts giving one list of modular sums
of the readings, within each of \(2^{o(L)}\) classes. The classes
are given explicitly below. The case of summands from different
classes is discussed in §3.

## 1. The general estimate

All logarithms are binary. For each \(L\to\infty\) consider odd paths
\[
        2^{e_j} X_{j+1}=3X_j+1,\qquad e_j\ge1,\quad 0\le j<Q,
        \qquad \log X_0=L+o(L),\qquad Q=O(L)
\]
uniformly in the family. Paths may repeat states. Choose a fixed
number of records indexed by i, with dates \(0\le q_i\le Q\), possibly
repeated. The readings are
\[
 W_i=\left\lfloor X_{q_i}/A_i\right\rfloor\bmod R_i,\qquad
 A_i=2^{a_i}3^{b_i},\qquad R_i=2^{c_i}3^{d_i}
\]
with nonnegative integer exponents of size \(O(L)\). Binary bands use
only the powers of 2. Ternary bands use only the powers of 3.

Partition the paths by the following \(O(\log L)\) bits per record,
writing \(B_q=\sum_{j<q}e_j\).
\[
         B_{q_i},\qquad F_i=\left\lfloor
                             \min_{0\le j\le q_i}\log X_j\right\rfloor .
\]
Indeed \(e_j\ge1\) gives \(\log X_j\le L+j+o(L)\), and each step
contributes at most one bit of logarithmic correction to the
multiplicative formula. Thus \(B_Q=O(L)\).

Within a class put
\[
 \begin{split}
 t_i&=\gamma(q_i-b_i-d_i),& u_i&=B_{q_i}+a_i+c_i,\\
 m_i&=\max(0,\ B_{q_i}-\gamma q_i+\log A_i,\ L-F_i).
 \end{split}                                                       \tag{2}
\]
Here \(m_i\) is a lower precision threshold measured at the start.
Ignore records with \(u_i-t_i\le m_i\) in the bounds below.
Choose *one* nondecreasing 1-Lipschitz real function f
with \(f(0)=0\), and set \(g(x)=x-f(x)\). For any subset J of the
remaining records put
\[
 I_i=[\,t_i+f(m_i),\ u_i-g(m_i)\,),\qquad
                  D_f(J)=\left|\bigcup_{i\in J} I_i\right| .       \tag{3}
\]
Both f and g are nondecreasing. On paths of height \(2^{L+o(L)}\)
throughout, \(B_q=\gamma q+o(L)\), \(m_i=\log A_i+o(L)\).
Up to \(o(L)\) in the endpoints, a binary band uses
\([\,\gamma q_i+f(m_i),\gamma q_i+f(m_i)+c_i\,)\)
and a ternary band uses
\([\,\gamma q_i-g(m_i)-\gamma d_i,\gamma q_i-g(m_i)\,)\).
The freedom to choose f includes counting overlap in the shifted
binary positions with \(f(x)=x\), or in the shifted ternary positions
with \(f(x)=0\).

Fix \(K=2^{o(L)}\). Use any integer combination \(\Delta\) of paths
in a single class with sum of absolute coefficients at most K.
Balance of the coefficients is unnecessary. Suppose
\(\Delta W_i=0\bmod R_i\) for \(i\in J\), with J nonempty.
If \(\Delta X_0\ne0\), put \(h=\log|\Delta X_0|\). Then
\[
 \boxed{\quad h\le \max_{i\in J}m_i+o(L)\qquad\text{or}\qquad
  h\ge \min_{i\in J}m_i+D_f(J)-o(L).\quad}                          \tag{4}
\]
This holds uniformly in the specified variables, including f and J.
The first alternative matters. A record entirely above the size of
a difference may give no saving at that size.

One may replace the modular condition by the more flexible condition
\[
          \Delta X_{q_i}= A_i R_i v_i +O(A_i 2^{o(L)}),
                          \qquad v_i\in\mathbb Z .                 \tag{5}
\]
The original condition implies (5) by expanding the floors. For a
single path with \(\Delta X_q=D X_q\), fixed positive integer D,
this includes a binary band of all zeros or all ones in \(D X_{q_i}\).
In this case take \(A_i=2^{a_i}, R_i=2^{c_i}\) and round to the lower
or upper multiple respectively.

## 2. Proof

Suppose (4) fails with a fixed positive multiple of L lost on both
sides along an infinite sequence. Pass to a subsequence with fixed J.
Since \(h\le L+o(L)\), failure of the first alternative implies
\(F_i\ge\sqrt L\) for every \(i\in J\) eventually. Thus for
\(q=q_i\) the affine identity gives
\[
   2^{B_q}3^{-q}X_q =
       X_0+\frac13\sum_{j<q}2^{B_j}3^{-j}
       =X_0+O(2^{L-F_i+o(L)}).                                    \tag{6}
\]
Indeed \(2^{B_j}3^{-j}=(X_0/X_j)
\prod_{k<j}(1+1/(3X_k))\), with product \(2^{o(L)}\) because
there are \(O(L)\) terms and every \(X_k\ge 2^{F_i}\).

The integer vector with entries
\[
       V_i=2^{B_{q_i}+a_i+c_i}\,3^{Q-q_i+b_i+d_i}v_i,\qquad i\in J
\]
satisfies, by (5) and (6),
\[
    V_i=3^Q\Delta X_0+O(2^{\gamma Q+m_i+o(L)}),
    \quad |V_i|_2\le 2^{-u_i},\qquad
    |V_i|_3\le 2^{-\gamma Q+t_i}.                                 \tag{7}
\]
Here the p-adic norms use \(|p|_p=1/p\). Every coordinate is
nonzero eventually by failure of the first alternative. The vector
has height at most \(2^{O(L)}\).

Use the rational [Subspace Theorem, Evertse and Ferretti,
§1.1 (1.1)](https://math.leidenuniv.nl/reports/files/2010-17.pdf#page=2).
For a fixed basis of rational forms in n variables at each of the
places \(\infty,2,3\), nonzero integer vectors of sup norm at most
\(2^{O(L)}\) with product of the \(3n\) absolute values below
\(2^{-\epsilon L}\) lie in finitely many proper subspaces, for
fixed \(\epsilon>0\). Indeed the vector norms at omitted places
are at most one. In dimension one the corresponding exclusion
follows directly by the product formula up to a fixed constant.

Choose a rational linear space W of least dimension containing
infinitely many of these vectors and restrict to them. The coordinate
forms restricted to W span its dual and none is zero. Call a subset
of indices a basis if its coordinate forms give a basis of the dual.
Write n for the dimension. For a list of weights w write
\(b_-(w)\) and \(b_+(w)\) for the minimum and maximum sums over
the bases. At each of the three places use the following forms.

* At 2 use the coordinates of a basis maximizing u.
* At 3 use the coordinates of a basis minimizing t.
* At infinity use a basis minimizing m. Keep one coordinate with
  smallest \(m_i\) in this basis and subtract it from each of the
  other \(n-1\) coordinates.

There are finitely many choices, so pass to fixed ones. Express
all the forms in one fixed coordinate basis of W, whose values
on V are integers. The logarithm of the product of these absolute
values is at most
\[
       h-\min_{i\in J}m_i+b_-(m)+b_-(t)-b_+(u)+o(L) .              \tag{8}
\]
At infinity this uses (7) on the retained coordinate and cancellation
of the common \(3^Q\Delta X_0\) in the other forms.

It remains to bound the saving on *any* such space W. A greedy
basis in order of increasing m minimizes all of m, \(f(m)\) and
\(g(m)\) at once. Indeed its prefix at any weight threshold spans
all elements up through that threshold, so no other basis can have
more elements there. Thus
\[
 \begin{split}
 b_+(u)-b_-(t)-b_-(m)
   &\ge b_+\big(u-g(m)\big)- b_-\big(t+f(m)\big)\\
   &\ge D_f(J).                                                    \tag{9}
 \end{split}
\]
For the first inequality use
\(b_+(u)\ge b_+(u-g(m))+b_-(g(m))\) and
\(b_-(t+f(m))\ge b_-(t)+b_-(f(m))\).
For the second let \(l_i,r_i\) be the left and right endpoints
in (3). For every real z, the sets
\(A=\{i:r_i>z\}\), \(B=\{i:l_i\le z\}\) cover J. Their ranks
are the numbers of those elements in greedy bases for decreasing
r and increasing l respectively. The dimension formula gives
\[
       \operatorname{rank}(A)+\operatorname{rank}(B)-n
          \ \ge\ \mathbf1_{\cup I_i}(z)
\]
since a covered point gives a common nonzero form. Integration
gives the second inequality. The [Lean file](ShiftedBands.lean)
checks the finite version for integer endpoints from rank
submodularity and the prefix property. One can translate and round
endpoints at \(O(1)\) cost here.

By (8) and (9), failure of the second alternative in (4) now
saves a fixed multiple of L. The Subspace Theorem gives a smaller
rational space containing infinitely many vectors, a contradiction.

## 3. Counting fibers at several scales

Consider arbitrary integer sums of starts from one class, each of
coefficient cost at most \(K/2\), whose corresponding sums of the
readings have prescribed residues. This includes individual paths
when \(K\ge2\). Any nonzero difference of two such sums satisfies
(4) for every nonempty subset J. Define the open intervals
\[
  \mathcal F_J =
       \left(\max_{i\in J}m_i,\
                  \min_{i\in J}m_i+\sup_f D_f(J)\right)
\]
with reversed endpoints interpreted as empty. Write
\(\mathcal F=[0,L]\cap\bigcup_J\mathcal F_J\).
The number of distinct sums is at most
\[
                           2^{L-|\mathcal F|+o(L)} .                \tag{10}
\]
Indeed the sums are in an integer interval of length
\(2^{L+o(L)}\), and (4) forbids all but \(o(L)\) of the integer
orders of magnitude in \(\mathcal F\) for their positive differences.
One trims both ends of each of the boundedly many intervals by
\(o(L)\), allowing for an extra bit of rounding. An integer set of
diameter \(<2^n\) avoiding k prescribed values of
\(\lfloor\log |x-y|\rfloor\) in \([0,n)\) has size at most
\(2^{n-k}\). Induct on n. For a forbidden top value the diameter
is already \(<2^{n-1}\), and otherwise one can split into two
intervals of that length. The Lean theorem `forbidden_scales`
verifies the induction after translating the set to nonnegative
integers.

In the example (1), choosing every index and \(f(x)=x\) gives
a forbidden interval from m to \(m+D\) up to \(o(L)\). Thus (10)
gives (1), after summing over the \(2^{o(L)}\) classes for individual
paths. For sums from one class the same calculation applies. If
several input classes are mixed in the same sum, the coefficients
\(B_{q_i}\) of (6) need not be common, so this argument alone
does not justify (10) for such sums.

For example take at least \(2^{\eta L}\) distinct launches with
near-height paths as in (1), and \(m\le(\eta-\delta)L\) for
a fixed \(\delta>0\). At d dates separated by at least
\(r/\gamma\), read bands of width r with \(dr\ge L-m\).
The product of the numbers of distinct readings at those dates
is at least \(2^{\eta L-m-o(L)}\). In particular a common
dictionary of size \(2^{o(L)}\) cannot supply them all.

More generally, suppose each launch supplies at least
\(\epsilon Q\) such readings from a fixed dictionary on its own
set of dates in \([0,Q]\), with
\(Q\ge 4d(1+r/\gamma)/\epsilon\) and \(Q=O(L)\). Each launch
has d of these dates separated as required, by choosing from left
to right and skipping fewer than \(1+r/\gamma\) integer dates at
each choice. Some common d dates work for at least
\(2^{\eta L-o(L)}\) launches since there are \((Q+1)^d\)
choices. For fixed d the dictionary therefore has size at least
\[
                         2^{(\eta L-m)/d-o(L)}.
\]
This does not exclude an unrestricted Collatz trajectory. The
obstruction concerns readings with low complexity.
