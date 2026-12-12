# Almost every power has almost full exponent of digit changes

**Proposed written theorem.** Use the change counts \(C_K\)
of [DENSE](DENSE.md) and [MACRO](MACRO.md). For every
\(0<\eta<1\), as \(H\to\infty\),
\[
   \boxed{\displaystyle
       \sup_{d\ge1,\ d\ {\rm odd}}
          \#\{0\le t<H:C_H(3^t d)<H^{1-\eta}\}=o(H).}             \tag{1}
\]
One can also take any starting time by absorbing the first
power of 3 into d. This gives the same density-one estimate
for the complete binary expansions. An extension to every
fixed binary word and to individual Collatz states is in
[FULL_ROWS](FULL_ROWS.md).

A lower bound on the *sum* of change counts, such as
DENSE (1), alone would not imply (1). We use the packing
theorem MACRO (1) twice removed from the desired conclusion.
First, it gives many active subintervals of a block having
a change, except on a small fraction of the dates at the
scale of that block. Then, a deterministic one-sided growth
bound turns this into a lower bound on the logarithmic growth
of the number of active blocks across scales.

## 1. Activity at two scales

Index the bits of each row \(n_t=3^t d\) by integers, padding
with zeros in all negative positions too. Call a column active
if \(E_j(n_t)=1\), and an interval active if it contains an
active column.

Fix \(0<\alpha,\delta<1\). Let \(A\) be a **sufficiently large
fixed integer** depending on them. Take \(L=Am\), with m a
sufficiently large integer depending also on A. Consider a
block of L columns \(I=[b,b+L)\) with \(b\ge0\), its
enlargement \(I^*=[b-L,b+2L)\), and the \(3A\) subblocks of
length m partitioning \(I^*\). On any interval of L successive
dates, at most \(\delta L\) dates satisfy both
\[
   I\text{ active},\qquad
   \#\{\text{active subblocks in }I^*\}< A^{1-\alpha}.           \tag{2}
\]
This estimate is uniform in the location of I, the starting
date and d.

### A date with many later occurrences

Suppose a set S of more than \(\delta L\) dates satisfies (2).
There is some \(t\in S\) such that for every integer
\(1\le h\le\delta L/4\), the dates \([t,t+h)\) lie in our
interval and
\[
                       |[t,t+h)\cap S|\ge \rho h,\qquad
                                 \rho=\delta/4 .                 \tag{3}
\]
Discard the final \(\lfloor\delta L/4\rfloor\) dates. Among
the remaining candidates take the earliest failing date, skip
a witnessing interval and repeat. These disjoint intervals
account for at most \(\rho L\) dates of S, proving the claim.

Up through the first active subblock meeting I at date t,
look at each maximal stretch of empty subblocks followed by
an active one. Since the entire preceding block of length L
is included, their lengths in columns sum to at least
\(L-A^{1-\alpha}m\). Use the first active column v in the
following active subblock as the top of a stretch of length l.
All positions in \([v-l,v)\) are inactive. The number of
stretches is at most \(A^{1-\alpha}\).
Those of length less than \(m A^{\alpha/2}\) cost at most
\(L A^{-\alpha/2}\) columns. Thus for some dyadic R, with
\[
         \tfrac12 m A^{\alpha/2}\le R\le 2L,
\]
the stretches of lengths \(R\le l<2R\) among the rest have
total length \(\gg L/\log A\). Indeed there are \(O(\log A)\)
possible dyadic scales in this range. Keep those stretches
and let N denote their number. Then
\[
              NR\gg L/\log A,\qquad
              \text{the tops v are spaced at least R apart}.    \tag{4}
\]
The spacing follows since each later stretch is preceded by
the earlier active column.

### Pure powers above each top

For every retained top,
\[
                     n_t=k2^v+s,\qquad k>0\text{ odd},
                                  \quad |s|\le 2^{v-l}.
\]
This follows from the constant bits below v and the change
at v, subtracting \(2^v\) from the low remainder when these
constant bits are ones. If the stretch reaches negative
columns, it is followed by the active units bit and we use
\(v=0,\ s=0\). For
\[
               h=\lfloor\delta R/16\rfloor,\qquad 0\le a<h
\]
we have \(|3^a s|<2^v\). In row \(t+a\), the bits strictly
above v are the corresponding bits of \(3^a k\) shifted
by v, since a negative remainder subtracts only one from
an odd multiplier. In particular changes agree at columns
\(v+j\) for \(j\ge2\).

Take
\[
                 K=\lfloor\rho h/4096\rfloor .
\]
Here \(K\asymp_\delta R\), and \(K/m\gg_\delta A^{\alpha/2}\).
Consequently \(K\ge 8m\) by our choice of A, and \(K\le R/2\).
For each top take the strip of columns \([v,v+K)\) in the
specified h dates. The strips are disjoint by (4), and lie
in \(I^*\) since \(b-L\le v<b+L\) and \(K\le L\).

Apply MACRO (1) with width K, time span h, and initial
multiplier k to each strip separately. We can take the
fixed parameters \(B=8192/\rho\) and \(\epsilon=1/(2A)\)
since \(h\le BK\) and \(m\ge\epsilon K\).
Thus the number of cells of the pure array lying in runs
of length at least m is at most \(512 K^2\le\rho h K/8\).
The threshold for MACRO applies uniformly as \(m\to\infty\)
at fixed A, regardless of the number of strips or their
multipliers.

At any one date in a strip, every inactive m-subblock
lying wholly in \([v+2,v+K)\) consists of m consecutive
columns with zero changes in the pure array. The excluded
edge pieces in the strip cost at most \(2m+2\) cells on
that date. Since \(K\ge8m\) and at least \(\rho h\) dates
are in S by (3), the active m-subblocks wholly in the strip
cover at least \(\rho h K/2\) cells on the dates in S, for
large m. Summing over disjoint strips and using (4), (2)
would force
\[
   h A^{1-\alpha}m\ \ge\ \tfrac12 N \rho h K
                                  \gg_\delta h L/\log A .
\]
This is impossible for large A since \(L=Am\). That proves
the local estimate (2).

## 2. From local activity to a bound on exceptional dates

Take \(K_0=A^r\) the largest power of A at most H.
For \(L=A^j,\ 0\le j\le r\), let \(N_L(t)\) be the number
of active blocks in the partition of \([0,K_0)\) into blocks
of length L. We always have
\[
     1\le N_L(t)\le K_0/L,\qquad
                 N_{L/A}(t)\ge N_L(t)\quad(j\ge1),              \tag{5}
\]
since the units bit gives an active position at zero.

For \(0\le u\le L\),
\[
                              N_L(t+u)\le 3N_L(t).               \tag{6}
\]
In fact an active column i at \(t+u\) has an active
predecessor in \([i-2u,i]\) at t. If \(i\le2u\), use zero.
Otherwise, absence of a predecessor would make all bits
from \(i-2u-1\) through i constant. The integer \(n_t\)
would agree modulo \(2^{i+1}\) with a signed remainder
of magnitude at most \(2^{i-2u-1}\), strictly less on the
positive side. Multiplication by \(3^u\) would leave bits
\(i-1,i\) equal. Thus every active block over the entire
interval from t through \(t+L\) belongs to the list of the
active blocks at t and their first two right neighbors.

Use (2) with \(0<\alpha<1/2\).
We show that for every fixed \(0<\beta<1\) we can take
\(\delta\) sufficiently small, then A sufficiently large,
then \(L/A\) sufficiently large, so that for every
\(1\le j\le r-1\) satisfying this last threshold,
\[
    \#\{t<H:N_{L/A}(t)<A^{1-2\alpha}N_L(t)\}\le\beta H.         \tag{7}
\]

Divide the dates into \(n=\lfloor H/L\rfloor\) full intervals
of length L and a remainder shorter than \(L\le H/A\).
In a full interval indexed by i let \(M_i,m_i\) be the
maximum and minimum of \(N_L\). By (6),
\(M_{i+1}\le9m_i\). Consequently
\[
     \sum_{i=1}^n \log(M_i/m_i)
                   \le(n-1)\log 9+\log(M_1/m_n)
                   \le(1+\log9)n,                              \tag{8}
\]
using \(M_1\le K_0/L\le n\). At most
\((1+\log9)n/\log D\) full intervals have
\(M_i/m_i>D\), for \(D>1\).

In any other full interval at most \(3M_i\) different
length-L blocks can be active at some date, by the last
observation in (6). At each date from the left side of (7)
at least \(N_L(t)/4\) blocks satisfy (2).
Indeed omit the rightmost length-L block so the enlargement
at the upper boundary stays inside the count. The omission
leaves at least \(N_L(t)/2\) active blocks. This holds even
when \(N_L(t)=1\), since the units bit is active and there
are at least two blocks. Negative columns in the leftmost
enlargement contribute no activity. If at least \(N_L(t)/4\)
of the remaining blocks each had at least \(A^{1-\alpha}\)
active subblocks in its enlargement, counting each subblock
at most three times gives
\[
              N_{L/A}(t)\ge A^{1-\alpha}N_L(t)/12
                             \ge A^{1-2\alpha}N_L(t)
\]
for large A. This proves the assertion. Summing (2) over
at most \(3M_i\) blocks, the number of such dates in the
full interval is at most
\[
                        12\delta L M_i/m_i\le12D\delta L .
\]
Thus the exceptional fraction in (7) is at most
\[
                    \frac1A+\frac{1+\log9}{\log D}+12D\delta .
\]
Choose D large, then \(\delta\) small, then A large, and
finally impose the threshold on m from §1. This proves (7).

## 3. Accumulating the growth

For fixed \(\eta>0\) take \(\alpha>0\) small and then
\(\beta>0\) arbitrarily small such that
\[
                   (1-2\alpha)(1-\sqrt\beta)>1-\eta .
\]
Make the choices in (7) and let H tend to infinity.
All but \(O_{\alpha,\beta,A}(1)\) of the r scales from
\(j=1\) through r satisfy (7). Summing over those scales,
at most \(\sqrt\beta H\) dates are exceptional at more than
\(\sqrt\beta r\) scales. At the other dates (5), (7) imply
\[
   C_H(n_t)\ge N_1(t)
         \ge A^{(1-2\alpha)((1-\sqrt\beta)r-O(1))}
         \ge H^{1-\eta}
\]
for large H since \(H<A^{r+1}\).
Every bound was uniform in d. Letting \(\beta\) tend to
zero proves (1).

Only fixed ratios of the scales are required at any one
use of MACRO. The statement gives no prescribed rate of
convergence of the exceptional fraction.

### Verification boundary

[Branching.lean](Branching.lean) checks (6) from the actual
binary bits, including the stronger assertion that the
same list of at most \(3N_L(t)\) blocks contains all active
blocks throughout those L steps. [check_macro.py](check_macro.py)
tests propagation on finite arrays. The local branching,
uniformity in the scales and logarithmic count are written
mathematics.
