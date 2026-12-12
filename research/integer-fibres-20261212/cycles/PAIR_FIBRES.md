# Repeated signed differences on polynomial windows

**Proposed written theorem with finite Lean checks.** Consider M
successive distinct positive odd integers satisfying
\[
  2^{a_i} x_{i+1}=3x_i+1,\quad a_i\ge1,\quad
           S\le x_i<4S,\quad M\ge S^{1/3-o(1)},\quad S\to\infty.
                                                                    \tag{1}
\]
For each date put \(Y_i=c_i x_i\in[2S,4S)\) with \(c_i\in\{1,2\}\),
and set
\[
 T=\lfloor S^{0.001}\rfloor,\quad N=\lceil\log_3(16S)\rceil,\quad
 k=\lfloor0.61\log_3 S\rfloor .
\]
A positive proportion of dates i have at least \(S^{0.012}\)
different partners j with the following properties, for all
sufficiently large S. These are statements for each such ordered
pair, with all the indicated dates in the segment.

* For \(0\le t<k\) we have \(c_{i+t}=c_{j+t}\).
* The nonzero difference \(H=Y_i-Y_j\) is divisible by a power
  of two of size \(\asymp S^{0.61}\). The differences H for the
  different partners of the same i are distinct.
* For this pair there are at least \(S^{0.01}\) ordered pairs
  \((u,v)\), which can include \((i,j)\), such that **all** their
  windows of radius T are pairwise disjoint and
  \[
     Y_{u+t}-Y_{v+t}=Y_{i+t}-Y_{j+t}\qquad(-T\le t\le T).             \tag{2}
  \]
  All the translated windows use a common winding word. In particular
  \(d_t=c_{u+t}-c_{v+t}=c_{i+t}-c_{j+t}\) is common on
  \(-T\le t<T\).
* On **every** N consecutive departures in that word, at least
  \(N/1000\) of the \(d_t\) are nonzero. On all these dates,
  the two tags of every representing pair are individually forced
  by the sign of \(d_t\).

For a primitive odd cycle strictly within the fourfold range, (1)
with S its minimum follows from the reported source bound on
\(\log_2 3\) as explained in [RANK_MASK](RANK_MASK.md). Under
(1) itself we use no Diophantine input. The difference method is
related to [AXES, PR 233](https://github.com/GettysburgResearch/collatz/blob/ef5c4e28af626575140b173f7e19c2c90a67e10d/research/coordinates-20261212/returns/AXES.md).
The use of independent samples from each prefix class gives a
saving on the signed alphabet. We obtain disjoint long windows
of equal **two-term** differences. For related restrictions using
sums of three samples, see [TRIPLE_CARRY](TRIPLE_CARRY.md).

## 1. Common calendars

Use binary logarithms in entropies, and write
\(\gamma=\log_2 3\). The folded equation and logarithmic update
are
\[
  2^{b_i}Y_{i+1}=3Y_i+c_i,\qquad
  u_{i+1}=u_i+\gamma+e_i-b_i,
  \quad u_i=\log_2(Y_i/(2S)),\quad
  e_i=\log_2(1+1/(3x_i))\le1/S ,
\]
where \(b_i=a_i+\log_2 c_i-\log_2 c_{i+1}\in\{1,2\}\).
On a winding one, \(c_i\le c_{i+1}\).

Keep central dates whose radius-T windows lie in the segment.
Apart from \(O(T^2)\) windows the windings on the window beginning
at date h have partial sums exactly
\(\lfloor u_h+l\gamma\rfloor\) for all \(0\le l\le2T\).
In fact the true partial sums include a nonnegative perturbation
of at most \(2T/S\) inside the floor. A changed floor would give
\(u_{h+l}\le2T/S\), hence \(Y_{h+l}-2S=O(T)\). The lifts are
distinct integers because taking odd parts recovers the distinct
states. There are only \(O(T)\) such exceptional dates, each in
\(O(T)\) windows.

By the floor cuts there are \(O(T)\) calendars on the remaining
windows. Discard classes of size below \(S^{0.33225}\). This
discards \(O(S^{0.33325})=o(M)\) dates. Fix any remaining
class, of size L. Index its common winding by departures
\(-T\le t<T\) from the central date. Between any two cuts the
winding sum B over l dates satisfies
\[
                       3^l/2\le 2^B\le2\cdot3^l.                  \tag{3}
\]
Whenever counting inside an interval of l dates, pair each
winding one with its successor if available. Adjacent ones are
impossible since \(2\gamma>3\). There are
\((2\gamma-3)l+O(1)\) singles of alphabet size 2, and
\((2-\gamma)l+O(1)\) pairs of alphabet size 3. The latter allow
the tag words \(11,12,22\).

## 2. A conditional draw and a short description

Draw a central date i uniformly in this class. Let P be its tag
word at times \(0,\ldots,k-1\), called the prefix. Draw j
independently from the same prefix class, meaning that conditional
on P, i and j are independent and uniform there. If \(L_P\)
denotes its size then each ordered pair of that prefix has mass
\(1/(L L_P)\). Write \({\cal H}\) for entropy and
\[
 \begin{split}
 H_t&=Y_{i+t}-Y_{j+t},\qquad d_t=c_{i+t}-c_{j+t},\qquad
 H=H_0,\\
 2^{b_t}H_{t+1}&=3H_t+d_t,\qquad |d_t|\le1.
 \end{split}                                                       \tag{4}
\]
Here \(b_t\) is the common winding word. Then
\[
 \begin{split}
  {\cal H}(i,j)&=2\log_2 L-{\cal H}(P),\\
  {\cal H}(P)&\le\log_2\#\{P\}\le0.61\delta\log_2 S+O(1),\\
  \delta&=((2\gamma-3)+(2-\gamma)\gamma)/\gamma<0.5224 .
 \end{split}                                                       \tag{5}
\]
The first identity follows since the prefix distribution has
masses \(L_P/L\).

Let \(Q=2^{\sum_{t=0}^{k-1} b_t}\asymp S^{0.61}\). Since
\(d_t=0\) on the prefix, \(Q\mid H\). Thus \(H=Qh\) where
\(|h|\le2S/Q\). The last
\(m=\lceil\log_3(8S/Q)\rceil=0.39\log_3 S+O(1)\) signed digits
before the central date determine H. Indeed iteration of (4)
determines H modulo \(3^m\), and Q is a unit modulo that
modulus. This determines h by its size.

On any one letter of size a, the signed difference of the two
words has entropy at most \((2-1/a)\log_2 a\). To see this, first
use one symbol for equality and one for each ordered pair of
distinct words. Compare their probabilities with those obtained
from independent uniform words, giving mass \(1/a\) on equality
and \(1/a^2\) on each other symbol. Conditional on any prefix the
two draws have the same letter law and are independent, so the
equality probability is at least \(1/a\) by Cauchy. The same is
true unconditionally. Thus the cross entropy against the stated
reference probabilities is at most \((2-1/a)\log_2 a\), which
bounds entropy from above. The signed difference is a function
of the symbol. We have used no independence between different
letters.

Adding these bounds on the m dates gives
\[
     {\cal H}(H)\le0.39\eta\log_2 S+O(1),\qquad
     \eta=\frac{(2\gamma-3)(3/2)+(2-\gamma)(5\gamma/3)}
                  {\gamma}<0.8528.                               \tag{6}
\]
More generally, using a prefix fraction \(\lambda\) and a
family of size \(S^{a+o(1)}\) on a common calendar, the lower
bound for the conditional entropy of the pair given H in units
of \(\log_2 S\) is
\[
                 2a-\lambda\delta-(1-\lambda)\eta-o(1).
\]
Taking \(\lambda<a/\delta\) makes the pairs with \(i=j\)
negligible. For \(a\le\delta\), one can make this lower bound
positive as soon as \(a>\delta\eta/(\delta+\eta)\), a threshold
below 0.3241. The slack at \(1/3\) pays for polynomial windows.

## 3. Exact equality throughout a window

Knowing \(H_{t+1}\) in (4) uniquely determines \(d_t\) and
\(H_t\), since the possible \(d_t\) are distinct modulo 3.
Also for each t there is a common \(1/2\le r_t\le2\) such that
\[
                        |r_t H_t-H|\le |t|.                       \tag{7}
\]
In fact take \(r_0=1\) and
\(r_{t+1}=2^{b_t}r_t/3\) in both directions. By (3) these
multipliers have the indicated size, and consecutive corrected
differences differ by \(r_t d_t/3\).

Thus for a given H there are only \(O(T)\) possible values of
\(H_T\). Each label \(C=(H,H_T)\) determines the differences
and the signed digits on the entire window by backward uniqueness.
Let \(R_C\) be the number of ordered pairs with that label.
Conditional entropy is at most the expected log fibre size even
when the ordered pairs do not have equal probabilities. By
(5) and (6),
\[
 \begin{split}
 \mathbb E\log_2 R_C &\ge {\cal H}(i,j)-{\cal H}(C)\\
  &\ge (2\cdot0.33225-0.61\delta-0.39\eta-0.001)
                  \log_2 S-O(1)\\
  &> 0.0122\log_2 S
 \end{split}                                                       \tag{8}
\]
eventually. Since \(R_C\le L\le4S\) by uniqueness of a partner
for fixed i and H, a fixed positive probability is on labels
with \(R_C\ge S^{0.012}\).

We make two exclusions before passing from pairs to individual
dates.

1. For every specified H the probability is at most
   \(\#\{P\}/L\ll S^{-0.0135}\). Indeed at most \(L_P\)
   pairs in each prefix can give that H. In particular zero is
   negligible. The same bound applies to the probability at any
   fixed temporal difference \(i-j\). Hence all pairs within
   temporal distance \(2T\) have probability \(o(1)\).
2. At each fixed t, the value \(H_t\) determines H by (7),
   since H is a multiple of Q and \(Q>2T\). An N-letter list
   of signed **single-date** digits ending at t determines
   \(H_t\bmod 3^N\), hence \(H_t\) by its size. If this list
   has fewer than \(N/1000\) nonzeros, there are at most
   \[
        2^{N(h_2(1/1000)+1/1000)}<S^{0.008}
   \]
   such lists eventually, where \(h_2\) is binary entropy.
   This is the binomial bound with two nonzero signs. A union
   over at most \(2T+1\) endpoints and the first probability
   bound remove only \(o(1)\) from the pair probability.

## 4. From rich labels to disjoint copies

To handle the nonuniform pair weights rigorously, refine C by
one extra coordinate, the integer \(\lfloor\log_2 L_P\rfloor\).
This costs \(O(\log\log S)\) bits in (8), so the strict bound
there still holds for large S. Use \(R_C\) for the new fibre
size. Within each new fibre all pair probabilities differ by
a factor at most two. Thus the fibres with at least half their
pairs temporally close together have total probability at most
four times the probability of close pairs, hence \(o(1)\).
This refinement does not change the two exclusions.

Keep pairs with refined fibre size at least \(S^{0.012}\),
passing both exclusions and in fibres with at least half their
pairs at distance greater than \(2T\). They still have probability
bounded below by an absolute constant. Prefix sizes below
\(S^{0.013}\) cost at most \(S^{0.013}\#\{P\}/L=o(1)\).
Thus a positive fraction of the uniform central dates i have
at least a fixed positive proportion of the partners in their
prefix retained, with prefix size at least \(S^{0.013}\).
In particular these dates have at least \(S^{0.012}\) retained
partners. The constants are uniform in the calendar class,
so summing gives the positive fraction in (1).

Fix a retained pair and start the disjoint selection with this
pair. Among the at least \(S^{0.012}/2\) far pairs in its
refined fibre, each date occurs at most once as first member
and at most once as second. Choosing one pair therefore removes
at most \(4(4T+1)\) others whose windows could intersect the
chosen windows, counting the chosen pair in this bound. The
greedy selection gives at least \(S^{0.01}\) pairs eventually.
All have the same complete list of differences by §3, proving
the assertion.

[PairFibres.lean](PairFibres.lean) checks the independent-draw
charge, backward uniqueness, the elementary two-point estimates
under (7), and the power comparisons and margins used in
(5), (6), (8) and the first exclusion. Lean 4.36.0 with Mathlib
and warnings as errors prints only the standard logical axioms
for those theorems. The entropy and segment arguments are written.
The conclusion forces many exact coincidences of differences
among distinct trajectories, but does not show that such
coincidences are impossible or establish convergence.
