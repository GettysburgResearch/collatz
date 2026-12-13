# The additive obstruction for a set of carries

**Proposed written lemmas for [MIXTURES](MIXTURES.md).** We use
the notation of [CONTACTS](CONTACTS.md). For finite integer sets,
K S means the K-fold sumset, with repetitions allowed.

## 1. Many triples and small sumsets

The following is a version of the Balog–Szemerédi–Gowers
argument. We include the elementary details to specify the
size losses. The ambient finite abelian group can vary with
a parameter k. Suppose the two vertex sets and the set of
edge sums of a bipartite graph in that group each have size
at most \(N e^{o(k)}\), and the number of edges is at least
\(N^2 e^{-o(k)}\). There is a subset S of the first vertex
set satisfying
\[
              |S|\ge N e^{-o(k)},\qquad
               |K S|\le N e^{o(k)}\quad (K\text{ fixed}).        \tag{1}
\]

Indeed let all the indicated factors be bounded by \(D\)
in the unfavorable direction, with \(D=e^{o(k)}\) and
\(D\to\infty\). Call a pair of first vertices bad if they
have fewer than \(N/D^{12}\) common second neighbors.
Choose a uniform second vertex and take its neighborhood.
Its expected size is at least \(N/D^2\), so the probability
of size at least \(N/(2D^2)\) is at least \(1/(2D^3)\).
The expected number of ordered bad pairs there is at most
\(N^2/D^8\), since the second vertex set has size at least
\(N/D^2\). Thus some neighborhood W of the stated size has
at most \(|W|^2/16\) bad pairs. Remove from W vertices with
at least \(|W|/4\) bad partners in W, keeping a set S of
size at least \(3|W|/4\).

For each ordered pair \(u,u'\) in S there are at least
\((|W|/2)(N/D^{12})^2\) walks of four edges from u to \(u'\).
Use a middle vertex in W good for both, and choose the two
intervening vertices. For each different \(u-u'\) fix one
representing pair. The four successive edge sums determine
the difference by alternating signs, hence the chosen pair,
then all the intermediate vertices. Counting quadruples
gives \(|S-S|\le N e^{o(k)}\).

For completeness choose nonempty \(X\subset S\) minimizing
\(D'=|X-S|/|X|\le e^{o(k)}\). For any nonempty finite C,
\(|X-S+C|\le D' |X+C|\). To prove this, add translates
of X in order. If \(X_0\subset X\) is the part of the
next translate already covered, then in the corresponding
translate of \(X-S\) at least \(X_0-S\) is covered, up
to the same translation. Thus the increase on the left
is at most \(D'(|X|-|X_0|)\) by minimality, also when
\(X_0\) is empty. Iterate with the successive sums of
\(-S\). This yields \(|K S|\le |X-K S|\le(D')^K |X|\),
proving (1).

For residues modulo M, lift the selected S to integers in
any common interval of length \(M e^{o(k)}\), choosing one
representative per residue from the original data. Conclusion
(1) still holds in the integers, since each sum residue has
at most \(e^{o(k)}\) lifts for fixed K. The result is unchanged
under translating the integer set.

## 2. Real growth statement

Suppose a family of physical words V of length L has the
following properties, as \(L\to\infty\).

* The words are legal at one common terminal trit and have
  one fixed grade \(j_V=\theta L+o(L)\). Lift the terminal
  to a sufficiently large positive integer Y in that residue
  class. Write S for the corresponding integer sources.
* The empirical processes of all individual words converge
  to the same mixture with weights \(w,1-w\) of independent
  Bernoulli bits of biases x and y from CONTACTS. Either
  reading direction works because these two processes are
  each reversible.
* For each physical prefix of length j there are at least
  \(\theta j-o(L)\) ones, uniformly over words and j.
* \(\log |S|\ge s L-o(L)\), with
  \(s=w e(x)+(1-w)e(y)=\kappa A\).

Then for every \(\delta>0\) there is a fixed positive integer
K such that, for all sufficiently large L in the family,
\[
                \log |K S|\ge (c(\theta)-\delta)L .             \tag{2}
\]
This conclusion is incompatible with (1) at
\(N=\exp(sL)\), \(k\asymp L\). No small-doubling hypothesis
is used in proving (2).

## 3. Branching on the real line

Choose a small tolerance \(\xi>0\). By the local form of
[MIXTURES (3)](MIXTURES.md), take disjoint small neighborhoods
of the Bernoulli laws at x and y, called the two good types.
For every sufficiently long word in one type of bias r,
the one fraction \(r'\) differs from r by at most \(\xi\).
At any fixed terminal trit the number of length-m words
of this type is at most \(\exp(m(e(r)+\xi))\) for all large m.
We can also require
\[
               e(r)+\xi\ \ge \beta c(r')                         \tag{3}
\]
with \(\beta>0\) fixed independently of the small tolerance.
Indeed \(e(x)>0,\ c(x)>0\), and \(c(y)<0\).
For the bad type use the trivial exponent a, which also
satisfies (3) on taking \(\beta\le1\).

Fix a sufficiently large block length m. For each V some
offset gives a partition into m-bit blocks with at most
a \(2\xi\) fraction bad, apart from two incomplete end blocks.
To justify this, a uniform m-bit subword converges in law
to the corresponding marginal of the stipulated mixture as
\(L\to\infty\) at fixed m, uniformly for the words. Under
that mixture the probability of being outside the two
empirical neighborhoods is below \(\xi\) for all sufficiently
large m by the ergodic theorem. Average over the m offsets.
Count incomplete end blocks as bad from now on. The proportion
of letters in the x type differs from w by \(O(\xi)+o(1)\)
by the total grade and \(x<y\).

Pigeonhole one common offset, the three type labels and the
one count of each block. This loses in the log at most
\[
           (L/m+2)\log(3(m+1))+\log m .
\]
Take m so large that the retained log size is at least
\(s L-2\xi L-o(L)\). For each block i let \(p_i\) be its
length times its assigned rate \(e(r)+\xi\) or a.
Products of the fixed-target bounds give, on every segment
of consecutive blocks and at every common terminal state,
at most \(\exp(\sum p_i)\) choices. Indeed read backwards,
updating the required endpoint at each cut. Also
\[
       \sum_i p_i\le s L+O(\xi)L+o(L),\qquad
       p_i\ge\beta\,(\text{length of block i})\,c(r'_i).         \tag{4}
\]
All implicit constants here can depend on the fixed
frequencies, independently of \(\xi\).

Put \(W_j=a j-b Q_j\). This is common at block boundaries,
including 0 and L. Use a separate real scale parameter
\(B_0=2^{m'}\) with an integer
\(m'\) taken sufficiently large **after m**. Write
\(d=\log B_0=m'a\), and take \(d>2am\). By the affine
identity (6) in MIXTURES all S are in an integer interval
of length \(\exp(c(\theta)L+o(L))\). Translate into a grid
interval of length \(B_0^D\) with
\[
           Dd=c(\theta)L+o(L),\qquad
           D\ge D'=\lfloor W_L/d\rfloor .
\]
The translation merely chooses the grid origin.

For \(0\le t\le D'\) let \(k_t\) be the first **block
boundary** where \(W_j\ge td\), starting at \(k_0=0\).
Then
\[
 td\le W_{k_t}\le td+am,\qquad
 p(t):=\sum_{i\subset[k_t,k_{t+1})}p_i
                          \ge\beta(d-am)                         \tag{5}
\]
when the next boundary exists, by (4).
All dates on the left here are common to the retained words.
For the affine errors put
\[
       F_t=2+e^{am}\sum_{i\subset[0,k_t)}
                  |i|\,e^{W_{\mathrm{start}(i)}-td},
\]
where \(|i|\) is block length. This gives the uniform bound
\[
                  \sum_{j<k_t}e^{W_j}\le e^{td} F_t .
\]
Moreover
\(\sum_{t=0}^{D'}F_t\le 2(D'+1)+e^{am}L/(1-e^{-d})\):
a block contributes only at t with
\(td>W_{\mathrm{start}(i)}\), and its weights form part
of a geometric sum. Consequently
\[
                \sum_{t\le D'}\log F_t
                   \ll (D'+1)(1+m+\log d).                      \tag{6}
\]
Use concavity of log and \(D'\sim c(\theta)L/d\).
This estimate permits arbitrarily long returns to a
previous real width.

Partition the grid into \(B_0\)-ary levels. In any occupied
cell of length \(B_0^{t+1}\), the number of occupied child
cells of length \(B_0^t\) is at most
\[
                  C F_{t+1} F_t \exp p(t),\qquad t<D'.           \tag{7}
\]
In fact the integer state \(T^{k_{t+1}}z\) has \(O(F_{t+1})\)
possibilities in the parent cell by (6) of MIXTURES through
that date. Reading the intervening blocks backwards gives
at most \(\exp p(t)\) possibilities for \(T^{k_t}z\) per
such state. For fixed \(T^{k_t}z\), the possible z lie in
an interval of length \(O(B_0^t F_t)\), meeting \(O(F_t)\)
child cells. This proves (7).

Prune the retained set further to a nonempty set P whose
occupied cells on each level have the same number of occupied
children, a power of two. This costs at most
\(D\log(2(m'+1))\) in log size. Work upwards from leaves.
At each step the already pruned child subtrees have equal
leaf counts. Group the occupied parents by the dyadic range
of their child count, keep the group with most leaves, and
prune each surviving parent to the lower power of two.
Each step loses a factor at most \(2(m'+1)\).

Let \(b_t\) be the log number of children at the step from
length \(B_0^{t+1}\) to \(B_0^t\). We have
\[
 \begin{split}
       \sum_{t<D} b_t &\ge sL-2\xi L-o(L)-D\log(2(m'+1)),\\
       b_t&\le p(t)+\log(CF_t F_{t+1})\qquad(0\le t<D').
 \end{split}
\]
The \(D-D'=o(L)\) top levels cost \(o(L)\) in the sum at
fixed scales, since \(b_t\le d\). Each level with fewer than
three children has \(b_t\le\log2\), so by (5) it loses at least
\(\beta(d-am)-\log2\) against the second upper bound
(increase C to at least one). Using (4) and (6) gives
\[
   \frac{\#\{t<D:\ b_t<\log3\}}D
        \ll \xi+\frac{1+m+\log d}{d}+o(1) .                      \tag{8}
\]
This holds for sufficiently large d relative to m and \(\beta\).
The order of choices is first \(\xi\), then m, then d,
then the limiting word length. In particular the fraction
in (8) can be made arbitrarily small.

## 4. Adding a fixed number of copies

Call a level of cells of length \(B_0^i\), \(1\le i\le D\),
good if every occupied cell there has at least three occupied
children. Take \(K=B_0^2\). For each K-tuple of occupied cells
at level i, form the sum of the K sets of points of P in those
cells. Its hull is the integer interval from its minimum to
its maximum. Write \(r_i\) for the minimum fraction of the
hull occupied by such a sum, over all K-tuples from that level.
On a good level i each such hull contains at least
\(K B_0^{i-1}\) integer positions, since each summand has two
points at distance at least \(B_0^{i-1}\).

If \(i-1\) is good, then \(r_i\ge r_{i-1}/3\).
Indeed for a fixed parent tuple, the hulls of sums for child
tuples cover the parent hull. Start with the children
containing each minimum, and change one child at a time to
the one containing that summand's maximum. The left endpoints
of the successive hulls move by at most \(B_0^i\), while
their lengths are at least \(K B_0^{i-2}=B_0^i\).
The last hull reaches the right endpoint of the parent.
A disjoint subfamily covers at least a third of the parent
length. Choose a longest remaining interval and delete all
that meet it, whose union is contained in its triple. Now
use the defining fraction of \(r_{i-1}\) on that disjoint
subfamily.

If \(j<i\) is good and there is a gap to the next good
level i, the simpler inequality
\(r_i\ge r_j B_0^{-(i-j+1)}\) follows by taking just one
occupied descendant tuple at level j in each parent tuple
of level i. Its hull has at least \(K B_0^{j-1}\) positions
and the parent hull at most \(K B_0^i\).

Let b' count the bad levels. If there is a good level, start
at the bottom good level \(j_0\), using
\(r_{j_0}\ge 1/(K B_0^{j_0})\).
Proceed through consecutive good levels, paying a factor
three for adjacent ones and at most \(B_0^{3(i-j-1)}\)
for a gap from j to i. At the highest good level i take
one occupied tuple and count at least \(r_i K B_0^{i-1}\)
sums. This gives
\[
             \log|K P|\ \ge (D-3b'-2)d-D\log3 .
\]
Indeed \(j_0-1\) and \(D-i\) also count bad levels. By (8)
we can ensure there is a good level and make the right side
at least \((c(\theta)-\delta)L\) for any fixed
\(\delta>0\), for sufficiently large L. Since P is contained
in a translate of S, this proves (2).
