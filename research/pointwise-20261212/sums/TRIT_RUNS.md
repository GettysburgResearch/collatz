# Active trits in powers of two

**PROPOSED written theorem.** Uniformly for all positive integers d
prime to 3, and each fixed \(\eta>0\),
\[
 \#\{0\le t<H:C_H(2^t d)<H^{1-\eta}\}=o(H),                     \tag{1}
\]
where \(C_K(x)\) counts the active columns \(0\le j<K\) in the
ordinary ternary expansion, padded at both ends by zeros. Column j
is active when the two trits at positions \(j,j-1\) are neither 00
nor 22. Thus 11 is active. The trit at position zero is the units
trit. This convention is important for propagation with signed
remainders. The application to individual words and to ordinary
Collatz states is in [TOP_WORDS](TOP_WORDS.md).

We follow the power-array arguments of PR 231,
[MACRO](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/noether/MACRO.md)
and [BRANCHING](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/noether/BRANCHING.md).
Here the useful multiplier is **4**. The inequality \(3<4<9\)
gives a loss of one or two trits per step. The time of origin of a
run is now detected by *pairs* of binary valuations. We include
the argument to verify the changes of base, the clipping and the
uniformity in d.

## 1. A bound independent of the time-to-width ratio

Take rows \(n_t=4^t d\), \(0\le t<H\), using only the first K
columns. For fixed \(B,\epsilon>0\), \(H\le BK\), the total number
of cells in maximal intervals of consecutive inactive columns
of length at least \(\epsilon K\) is at most \(512K^2\), for K
sufficiently large depending on \(B,\epsilon\).

In one row let such an interval, of any positive length l, start
at u and end just before v. At the right edge of the array take
\(v=K\) if column K is active, \(v=K+1\) otherwise. Thus always
\(l=\min(v,K)-u\). We have \(u\ge1\) since column zero is active,
and
\[
       n_t=k3^v+s,\qquad -3^{u-1}\le s<3^{u-1},\qquad s\ne0 .
\]
Indeed the trits from \(u-1\) through \(v-1\) are all zero or all
two, and in the latter case we subtract \(3^v\) from the unsigned
remainder. If \(v\le K\), activity at v gives \(3\nmid k\). For
\(v=K+1\) any \(k\ge0\) is allowed. The left boundary u is the
least integer at least one satisfying this bound on s, by activity
at \(u-1\).

Replace \(k,s\) by \(4k,4s\) until the least such u reaches
\(\min(v,K)\). It increases by one or two each step, and while the
run survives its other boundary v persists. At a positive date the
run has a predecessor of this kind exactly when \(4\mid k\).
Indeed then \(4\mid s\) and division by four gives the predecessor.
This deals also with \(k=0\) at the clipped edge. Thus the runs
split into disjoint chains. A chain starting with length l contains
at most \(l^2\) cells over its lifetime, and at least \(l^2/4\)
in the array extended to \(H+K\) dates if it starts before H.
All chains starting at time zero cost at most \(K^2\) in total.

Consider the remaining chains born with lengths
\(l_i\ge\epsilon K\) at \(0<t_i<H\), with data \(v_i,k_i,s_i\).
There are at most \(4(B+1)/\epsilon^2\). For
\(Z_i=4^{H-t_i}s_i\) we have
\[
 \begin{split}
       |Z_i|&\le 3^{v_i-l_i-1}\,4^{H-t_i},\\
       Z_i&\equiv 4^H d\pmod{3^{v_i}},\\
       v_2(Z_i)&\in\{2(H-t_i),2(H-t_i)+1\}.
 \end{split}                                                       \tag{2}
\]
The last assertion follows from \(4\nmid k_i\), hence \(4\nmid s_i\).
These numbers are distinct. Their valuations separate different
birth dates, and within a date the centers \(k_i3^{v_i}\) are
distinct by the condition at the smaller v.

Suppose the asserted cell bound fails for unbounded K. Pass to a
subsequence with the same number of labels, ordered by decreasing
length. By a diagonal selection every fixed rational linear relation
among their Z values holds eventually or fails eventually. Use rank
over the rationals in the space of sequences modulo eventual
equality. For every independent sublist A,
\[
                           \sum_{i\in A}l_i\le K+o(K).             \tag{3}
\]
For \(|A|\le1\) this is immediate. Otherwise choose a reference
\(j\in A\) with greatest \(v_j\), passing to a fixed j. At infinity
and 2 use the coordinate forms, at 3 use \(Z_j\) and the differences
\(Z_i-Z_j\) for the others. The product of absolute values is at most
\[
  \left(\prod_{i\in A}3^{v_i-l_i-1}\right)
  \left(\prod_{i\in A\setminus\{j\}}3^{-v_i}\right)
       \le 3^{K-\sum_{i\in A}l_i}.
\]
The integer vectors have size at most \(3^K4^H\).
A fixed fractional violation of (3) along a further subsequence
would give a fixed rational relation by the
[Subspace Theorem, Evertse–Ferretti §1.1 (1.1)](https://math.leidenuniv.nl/reports/files/2010-17.pdf#page=2).
As in [SHIFTED_BANDS §2](SHIFTED_BANDS.md), the three places
suffice for integer vectors. Our diagonal selection makes the relation
eventual, which contradicts independence.

For \(R=2^{-j}K\) at any fixed nonnegative j, write \(N_j,r_j\)
for the count and rank of labels with \(l_i\ge R\), passing to
fixed subsets. We claim
\[
                         N_j\le32(K/R)r_j.                       \tag{4}
\]
Select a band of \(\lfloor R/4\rfloor\) consecutive residues modulo
\(4K\) containing at least \(RN_j/(32K)\) birth dates counted
with multiplicity. This follows by averaging. Fix the selected
subset along a subsequence. Within one band of actual dates,
for distinct labels with \(v_i\le v_a\), (2) gives
\[
 |Z_i-Z_a|\ge 3^{v_i}4^{H-\max(t_i,t_a)},\qquad
             |Z_a|/|Z_i|\ge3^{R}4^{-R/4}-1\ge3^{R/2}-1 .
\]
Thus in a fixed nonempty integer combination within that band
the last nonzero term ordered by v dominates. If a relation
uses several bands, let p be the first participating date in the
latest band. Earlier terms are divisible by \(4^{H-p+2K}\),
whereas the latest band has total absolute cost at most
\(C3^K4^{H-p}\) for fixed coefficients. Its sum would have to
vanish, which is impossible. This proves (4).

Use all \(0\le j\le J\) with J fixed and \(2^{-J}\le\epsilon\).
One greedy basis A in decreasing order of length attains every
\(r_j\). The sums of squared lengths therefore satisfy
\[
 \sum_i l_i^2
 \le4\sum_{j=0}^J(2^{-j}K)^2N_j
 \le128K\sum_{j=0}^J(2^{-j}K)r_j
 \le256K\sum_{i\in A}l_i\le256K^2+o(K^2).
\]
The third inequality sums a geometric series for each selected
length. Including the initial chains still contradicts a cost
above \(512K^2\). Chains born shorter than the threshold can never
reach it. This proves the cell bound.

## 2. A local increase in the number of active blocks

Fix \(0<\alpha,\delta<1/2\), then choose a sufficiently large
integer A in terms of them. Write \(L=Am\) for large m. Call a
block active if it contains an active column. For any \(I=[b,b+L)\)
with \(b\ge0\), partition \(I^*=[b-L,b+2L)\) into \(3A\) blocks
of m columns, allowing negative columns which are inactive. On
any L successive dates at most \(\delta L\) have both
\[
  I\text{ active},\qquad
           \#\{\text{active m-blocks in }I^*\}<A^{1-\alpha}.       \tag{5}
\]
Otherwise mark all these dates. There is a marked t so that for
each \(1\le h\le\delta L/4\) at least \(\rho h\) dates in
\([t,t+h)\) are marked, with \(\rho=\delta/4\) and the interval
inside the sample. To see this, consider candidates outside the
last \(\lfloor\delta L/4\rfloor\) dates, repeatedly skipping a
witnessing interval at the first failing candidate. The skipped
intervals are disjoint and contain at most \(\rho L\) marks.

In row t scan the enlarged block through the first active m-block
of I. Collect the maximal consecutive stretches of empty m-blocks
immediately before active m-blocks. Use their lengths l in columns
and the first active column v in each following block. The l
columns just below v are inactive. Their total length is at least
\(L-m A^{1-\alpha}\). Stretches shorter than \(m A^{\alpha/2}\)
cost at most \(LA^{-\alpha/2}\), by (5). Thus some dyadic range
\([R,2R)\), \(mA^{\alpha/2}/2\le R\le2L\), supplies J stretches
with \(JR\gg L/\log A\) and tops v spaced at least R apart.

At each such v write \(n_t=k3^v+s\) with positive k prime to
3, \(|s|\le3^{v-l}\). If the stretch extends below zero the top
is zero and \(s=0\). Put
\[
              h=\lfloor\delta R/16\rfloor,\qquad
              K=\lfloor\rho h/4096\rfloor .
\]
For \(0\le u<h\), \(|4^u s|<3^v\). The trits strictly above v
in \(n_{t+u}\) equal those above the units trit in \(4^u k\),
translated by v. A negative remainder subtracts one from
\(4^u k\), which has nonzero units trit. Hence activity agrees
at offsets at least two. Use the disjoint strips \([v,v+K)\)
inside \(I^*\). At fixed \(\delta\), \(K\asymp_\delta R\);
for large A we have \(8m\le K\le R/2\) and \(m\ge K/(2A)\).

Apply §1 to the pure rows \(4^u k\) on the first K columns,
\(u<h\), with \(B=8192/\rho\), \(\epsilon=1/(2A)\).
An inactive m-block wholly in \([v+2,v+K)\) uses cells of runs
of length at least m. Their total cost in a strip is at most
\(512K^2\le\rho hK/8\). The unused edges of each strip cost
at most \(2m+2\) cells per marked date. On the at least
\(\rho h\) marked dates the active m-blocks wholly in each strip
must therefore cover at least \(\rho hK/2\) cells. Summing gives
\[
        h A^{1-\alpha}m\ge J\rho hK/2
                             \gg_\delta hL/\log A ,
\]
impossible for large A. This proves (5).

## 3. Transfer through the scales

Let \(K_0=A^r\) be the largest power of A at most H, and let
\(N_L(t)\) count active L-blocks partitioning \([0,K_0)\),
\(L=A^j\). Column zero is always active and refinement cannot
decrease the count. For \(0\le u\le L\), every active column i
at \(t+u\) has an active predecessor in \([i-2u,i]\) at date t.
Indeed for \(i\le2u\) use zero. Otherwise inactivity gives trits
from \(i-2u-1\) through i all zero or all two. Modulo \(3^{i+1}\)
the signed remainder lies in
\([-3^{i-2u-1},3^{i-2u-1})\). Multiplication by \(4^u\le3^{2u}\)
would keep column i inactive. Hence throughout those dates every
active block is among the active blocks at t and their next two
right neighbors.

For each \(\beta>0\), with \(\delta\) small enough and then A
large enough, all scales \(1\le j\le r-1\) with \(m=L/A\)
sufficiently large satisfy
\[
       \#\{t<H:N_m(t)<A^{1-2\alpha}N_L(t)\}\le\beta H.             \tag{6}
\]
To verify this, divide time into \(n=\lfloor H/L\rfloor\)
full L-blocks and a tail of length \(<H/A\). Let \(M_i,m_i\)
be the maximum and minimum of \(N_L\) in block i. The preceding
propagation twice gives \(M_{i+1}\le9m_i\). Since
\(M_1\le K_0/L\le n\) and \(m_n\ge1\), telescoping gives
\(\sum_i \log(M_i/m_i)\le(1+\log9)n\).
Discard blocks with ratio greater than D. In each remaining block
at most \(3M_i\) different L-blocks can be active at any time.
At a date violating the growth threshold in (6), omit the
rightmost L-block to allow for the enlarged interval. At least
\(N_L(t)/2\) active blocks remain, using the units column when the
count is one. If \(N_L(t)/4\) or more had at least \(A^{1-\alpha}\)
active m-blocks in their enlargements, then
\(N_m(t)\ge N_L(t)A^{1-\alpha}/12\) by overlap at most three.
This contradicts the violation for large A. Thus at least
\(m_i/4\) blocks satisfy (5) on each such date. Summing (5)
bounds the number of those dates by \(12D\delta L\) in the time
block. In total the exceptional fraction is at most
\[
             1/A+(1+\log9)/\log D+12D\delta .
\]
Choose D large, \(\delta\) small, then A large to obtain (6).

All but a bounded number of the r scales meet its hypotheses.
At most \(\sqrt\beta H\) dates can violate the growth threshold at
more than \(\sqrt\beta r\) scales. Elsewhere monotonicity gives
\[
      C_H(4^t d)\ge N_1(t)\ge
          A^{(1-2\alpha)((1-\sqrt\beta)r-O(1))}.
\]
Choose \(\alpha\) small, and \(\beta\) arbitrarily small, so
\((1-2\alpha)(1-\sqrt\beta)>1-\eta\). This proves (1) for
\(4^t d\). For \(2^t d\), split into even and odd t, using
multipliers d and \(2d\), width equal to the number of dates
in the relevant half, and loss \(\eta/2\). This proves (1).
