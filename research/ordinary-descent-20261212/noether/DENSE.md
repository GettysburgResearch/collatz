# Almost quadratic growth of binary digit changes of powers of 3

**Written proof with an independent Lean proof of (1) and (2).** For a positive integer \(n\), let
\(E_j(n)\) be 1 if its bits at positions \(j-1,j\) differ, and
0 otherwise. Bit 0 is the units bit. Pad with zeros at position
\(-1\) and above the highest bit. Write
\[
        C_K(n)=\sum_{0\le j<K} E_j(n),\qquad
        C(n)=\sum_{j\ge0} E_j(n).
\]
For each \(0<\eta<1\) there is a constant \(c_\eta>0\) such that for
all odd positive integers \(d\) and integers \(m,K\ge1\),
\[
      \boxed{\displaystyle
        \sum_{t=0}^{m-1} C_K(3^t d)
           \ge c_\eta m\min(m,K)^{1-\eta}.}                        \tag{1}
\]
There is no restriction on the size of \(d\), and a window may start
at any power by absorbing it into \(d\). In particular
\[
                   \sum_{t<m} C(3^t)\gg_\eta m^{2-\eta}.            \tag{2}
\]
This also holds for the total number of ones, since each block of
ones contributes two changes.

For the positive odd Collatz orbit
\(2^{a_t}X_{t+1}=3X_t+1\), with all \(X_t\) odd and \(a_t\ge1\),
put \(L(n)=\lfloor\log_2 n\rfloor+1\) for \(n>0\), \(L(0)=0\).
On any interval of \(H\) odd states all having length at least \(H\),
\[
                         \sum C(X_t)\gg_\eta H^{2-\eta}.            \tag{3}
\]
On a complete odd period,
\[
                       \sum_t C(X_t)\gg_\eta
                                 \sum_t L(X_t)^{1-\eta}.           \tag{4}
\]
The bounds permit arbitrarily long hypothetical cycles. They do not
settle the Collatz conjecture.

## Inputs and method

The run method and the \(m^{3/2}\) bound for complete rows starting
from 1 are due to [Jessica Liu, aiXiv 2612.03224v3,
§§4–9](https://aixiv.online/pdf/2612.03224v3).
See [RUNS.md](RUNS.md) for a uniform low-window version at exponent
\(3/2\), including the two boundary estimates used below.
The new step for (1) is to look back **many times the lifetime
cutoff** and still charge the bulk of each sufficiently wide strip
to short runs. A consequence of the Subspace Theorem limits the
total length of long blocks in those earlier rows.

Here is the version of the Subspace Theorem used, over the rationals.
For each place in \(\{\infty,2,3\}\), fix \(r\ge2\) linearly
independent linear forms in \(r\) variables with rational coefficients.
For any \(\delta>0\), the nonzero integer vectors \(Z\) satisfying
\[
            \prod_{v=\infty,2,3}\prod_{i=1}^r
                     |L_{i,v}(Z)|_v \le \|Z\|_\infty^{-\delta}
                                                                    \tag{5}
\]
lie in a finite union of proper rational linear subspaces.
Here \(|p|_p=1/p\). This follows, for example, from
[Evertse and Ferretti, §1.1, (1.1)](https://math.leidenuniv.nl/reports/files/2010-17.pdf#page=2).
For primitive integer vectors all finite maximum norms are 1.
Dividing a general integer vector by its common divisor only
decreases the left side, by the product formula and integrality
outside the displayed places. Thus the same conclusion holds
without primitivity. We use a qualitative theorem, so no effective
value of \(c_\eta\) is claimed.

All array and number-theoretic arguments below are included to make
the dependence on scales explicit. The use of (5) and the proof
of (1) are written mathematics.

## 1. A simultaneous small-residue estimate

Write \(\gamma=\log_2 3\). Fix positive integers \(A,D,R\).
For all sufficiently large integers \(J\), the following conclusion
holds simultaneously for \(1\le h\le AJ\) and \(1\le r\le R\).
Suppose
\[
  0=b_1<b_2<\cdots<b_r\le DJ,\qquad
  0<|Y_i|\le3^h 2^{-\ell_i},\qquad \ell_i\ge J/2,
\]
where \(b_i\) and \(Y_i\) are integers. Suppose also that the
\(Z_i=2^{b_i}Y_i\) are distinct and all congruent modulo \(3^h\).
Then
\[
                         \sum_i\ell_i\le\gamma h+J.                 \tag{6}
\]

Indeed for \(r=1\), \(|Y_1|\ge1\) suffices. Otherwise, if (6)
fails for unbounded \(J\), pass to a fixed dimension \(r\ge2\).
Take coordinate forms at infinity and 2, and take
\(Z_1,Z_2-Z_1,\ldots,Z_r-Z_1\) at 3. The product in (5) is at most
\[
     \left(\prod_i |Y_i|\right)3^{-h(r-1)}
        \le 3^h 2^{-\sum\ell_i}<2^{-J}.
\]
Here \(|2^{b_i}Y_i|_2\le 2^{-b_i}\) and the form \(Z_1\)
has 3-adic norm at most 1. Also
\(\|Z\|_\infty\le2^{(D+2A)J}\), so we may take
\(\delta=1/(D+2A)\). One fixed proper subspace would contain
such vectors for unbounded \(J\).

For each consecutive pair, \(Z_{i+1}-Z_i\) is a nonzero integer
divisible by \(2^{b_i}3^h\). Consequently
\[
        |Z_{i+1}|/|Z_i|\ge2^{\ell_i}-1\ge 2^{J/2}-1.
\]
A fixed nonzero rational linear relation on the coordinates is
impossible, since its last nonzero summand dominates all the earlier
ones in absolute value. This proves (6).

## 2. The low-bit window and its edges

We will first consider \(8\le K<m\). Put \(n_t=3^td\) for all
\(t\ge0\), and \(F=\sum_{t<m} C_K(n_t)\). In a row, a *run*
means a maximal nonempty interval of positions with \(E_j=0\).
Position zero is a change. A finite run \([u,v)\) has a change at
\(v\). It is described exactly by
\[
     n_t=k2^v+s,\qquad k>0\text{ odd},\qquad s\ne0,\qquad
     u=u(s)<v,\quad
     u(s)=\begin{cases}
                 1+L(s)&s>0,\\
                 1+L(-s-1)&s<0 .
             \end{cases}                                         \tag{7}
\]
For \(s>0\), bits from \(L(s)\) through \(v-1\) are zero.
For \(s<0\), bits from \(L(-s-1)\) through \(v-1\) are one,
by complementing the low bits of \(-s-1\). The bit immediately
below that block differs, and the bit at \(v\) also differs.
These give both directions. The center is unique since
\(-2^{v-2}\le s<2^{v-2}\). In particular
\[
        |s|\le2^{u-1},\qquad
        1+\log_2|s|\le u(s)\le2+\log_2|s|.
\]
For \(s'\) of the same sign with \(2|s|\le|s'|\le4|s|\),
\[
                        1\le u(s')-u(s)\le2,                      \tag{8}
\]
using \(L(b-1)=\lceil\log_2 b\rceil\) for \(b\ge1\).

Call a run interior if \(v\le K\). Follow it into the next row
with the same top \(v\), replacing \(k,s\) by \(3k,3s\), as long as
\(u(3s)<v\). For a positive time, a predecessor exists if and only
if \(3\mid k\), since then \(3\mid s\) too and (8) gives the
required earlier row. Count the chains of interior runs that start
at times \(0\le t<m\). Include those already present at time zero.
Let \(\tau\) denote the full lifetime of such a chain, including the
initial row and any continuation past the window of times. Each
initial length \(\ell=v-u\) satisfies
\[
                  \tau\le\ell\le2\tau,\qquad \tau\le K,           \tag{9}
\]
by (8). The same inequalities apply at a later row with the remaining
lifetime. A chain of length \(\tau\) in time accounts for at most
\(\tau(\tau+1)\) cells. The number of chains is at most \(F\), by
their different changes at \(u-1\) on their first rows.

The cells in \([0,K)\) outside the changes and the interior runs form
a suffix of length \(c_t\) belonging to a run across position \(K\),
possibly the infinite run. When \(c_t>0\), the low residue around
a multiple of \(2^{K+1}\) satisfies \(u(s)=K-c_t\) and
\(|s|\le2^{K-2}\), by the same bit calculation. Since
\(3|s|<2^K\), the next centered residue is \(3s\), and
\(c_{t+1}=\max(0,K-u(3s))\). Thus a positive stretch decreases by
1 or 2 to zero. The mean on any completed stretch of length \(r\)
is at most \(3K/4+1\). For \(r\le K/2\), count backward from
zero to get a mean at most \(r+1\). For \(r>K/2\), count down
from \(K-1\) to get a mean at most \(K-(r+1)/2\). An unfinished
last stretch costs at most \(K^2\) cells. Hence
\[
               m(K/4-1)-K^2 \le F+2\sum_{\rm chains}\tau^2.        \tag{10}
\]

## 3. Bands of depth \(AJ\) chargeable to lifetimes at most \(J\)

Fix a positive integer \(A\). It will be chosen depending only on
\(\eta\). We show that for all sufficiently large \(J\le K\),
with threshold depending only on \(A\), the following holds. Put
\[
      N_j=\#\{\text{chains with }\tau\ge j\},\qquad
      S_J=F+2\sum_{j=1}^J j N_j.
\]
Then
\[
        S_J+AJK\ \ge\ \frac{AJ}{2}
                            \sum_{\rm chains}(\tau-14AJ)_+.        \tag{11}
\]
If \(AJ\ge K\) the right side vanishes by (9), so we may assume
\(AJ<K\).

Consider a chain born at time \(t\ge AJ\), with run
\([u,v)\) and center \(k2^v\). Since \(3\nmid k\), every position
in \([u+1,v)\) was a change at time \(t-1\). In fact for any such
position \(j\), the fractional part of \(k2^{v-j-1}/3\) is
\(1/3\) or \(2/3\), and \(|s|/(3\cdot2^{j+1})<1/12\).
Thus the fractional part of \(n_{t-1}/2^{j+1}\) lies strictly
between \(1/4\) and \(3/4\), giving the change.

Use the rectangle
\[
             [t-AJ,t)\ \times\ [u+1,v-2AJ).                      \tag{12}
\]
Ignore empty rectangles. At a position \(j\) in its second interval
and a row \(t-h\) with \(1\le h\le AJ\), any run containing \(j\)
must die before time \(t-1\). If it survived, its lower endpoint
there would be at most \(j+2(h-1)<v\), and its top would be
greater than \(j\), giving an overlap with \([u+1,v)\). The
infinite run cannot occur, since its lower endpoint also advances
by at most 2 each time. Thus every occupying run has remaining
lifetime at most \(AJ\) and length at most \(2AJ\). Its top is
strictly less than \(v\), in particular it is interior.

All the rectangles (12) are disjoint for the fixed \(A,J\).
At a common birth time this follows by disjointness of runs.
If births at \(t<t'\) shared a cell of their rectangles with
position \(j\), we would have \(t'-t<AJ\). The run born at \(t\)
would survive to \(t'-1\), with lower endpoint at most
\(j+2AJ\), strictly below both birth tops. It would overlap the
changes immediately before the second birth, which is impossible.

### Long runs in one earlier row

Divide the horizontal interval in (12) into chunks of length
\(8AJ\) and discard the final remainder. In one such chunk at
time \(t-h\), consider the runs with remaining lifetime **greater**
than \(J\). Their lengths exceed \(J\) by (9). At most two have
intersection with the chunk shorter than \(J/2\), at its ends.

For the others, let \(\ell_i\ge J/2\) be their intersection lengths
and \(v_i\) their tops in increasing order. There are at most
\(16A\) of them, and \(v_i-v_1\le10AJ\) by the length bound above.
Write \(n_{t-h}=k_i2^{v_i}+s_i\) as in (7), with lower endpoint
\(u_i=u(s_i)\). Since \(v_i<v\), we have the nonzero integers
\[
            Y_i=k2^{v-v_i}-3^h k_i
                 =\frac{3^h s_i-s}{2^{v_i}} .
\]
They are nonzero since \(3\nmid k\). Moreover
\(\ell_i\le v_i-\max(u_i,u)\), so
\[
          |Y_i|\le(3^h2^{u_i-1}+2^{u-1})2^{-v_i}
                       \le 3^h 2^{-\ell_i}.
\]
The integers \(Z_i=2^{v_i-v_1}Y_i\) are congruent to
\(k2^{v-v_1}\) modulo \(3^h\). They are distinct, since
\(2^{v_i-v_1}k_i\) have different dyadic valuations by oddness
of \(k_i\). Apply (6) with \(D=10A, R=16A\), which is uniform
in the positions, the row, and the multiplier. The empty collection
costs nothing. Thus the part occupied by all the long runs has
length at most
\[
                    \gamma h+J+J\le 4AJ.
\]
At least half the chunk consists of changes and interior runs of
remaining lifetime at most \(J\). This is where the higher-dimensional
Subspace Theorem allows an arbitrarily large fixed depth factor \(A\).

### Completing the count

By (9), \(S_J\) bounds from above all the cells of those two kinds.
The full chunks cover at least
\((\ell-2AJ-1-8AJ)_+\ge(\tau-14AJ)_+\) positions per row.
This gives the right side of (11) for all births at times at least
\(AJ\), by the disjoint rectangles. For chains beginning earlier,
the sum of \((\tau-14AJ)_+\) is at most \(K\). Indeed each chain with
a positive term still has at least this length at time \(AJ\),
and these runs are disjoint in the window. This proves (11),
including the stated allowance for early rows.

## 4. Summation over lifetimes

Choose an integer \(A\) so large that
\[
                        (28A)^\eta/448\ge 8/\eta.
\]
Only now choose the threshold \(J_0\ge2\) of (11). Both depend
only on \(\eta\). Multiply (11) by \(J^{-1-\eta}\) and sum over
\(J_0\le J\le K\). With \(U=\sum\tau^{2-\eta}\), the sum of the
left sides is at most
\[
                  2F/\eta+4U/\eta+
                                 A K^{2-\eta}/(1-\eta).           \tag{13}
\]
In fact \(\sum_{J\ge j}J^{-1-\eta}\le(2/\eta)j^{-\eta}\),
\(\sum_{j\le\tau}j^{1-\eta}\le\tau^{2-\eta}\), and
\(\sum_{J\le K}J^{-\eta}\le K^{1-\eta}/(1-\eta)\).

Each chain with \(\tau\ge112AJ_0\) has at least
\(\tau/(112A)\) integer scales in
\[
                   \tau/(56A)\le J\le\tau/(28A).
\]
They are in the sum, and \(\tau-14AJ\ge\tau/2\).
The contribution of this chain to the sum of right sides is at least
\[
               \frac{\tau}{112A}\frac{A\tau}{4}
                        \left(\frac{28A}{\tau}\right)^\eta
               \ge \frac8\eta\tau^{2-\eta}.
\]
The remaining chains contribute at most
\((112AJ_0)^{2-\eta}F\) to \(U\), since there are at most \(F\)
chains. Absorbing the large lifetimes in (13) yields
\[
                            U\ll_\eta F+K^{2-\eta}.
\]
This also covers an empty sum of scales, when all lifetimes
are small. By (9) and (10),
\[
            m(K/4-1)\le F+2K^\eta U+K^2\ll_\eta F K^\eta+K^2.
\]
For \(8\le K\le c m\) with \(0<c<1\) sufficiently small depending
only on \(\eta\), the last term can be absorbed. For general \(m,K\)
restrict to the smaller window \(\lfloor c\min(m,K)\rfloor\).
If its length is below 8 use \(F\ge m\) from the bottom change.
This proves (1) and hence (2).

## 5. Transfer to Collatz orbits

Use the cumulative shifts \(A_0=0\), \(A_{t+1}=A_t+a_t\), so
\(Z_t=2^{A_t}X_t\) satisfies \(Z_{t+1}=3Z_t+2^{A_t}\).
Consider a bounded run \([u,v)\) in the active portion of this row,
above the bottom change at \(A_t\). Formula (7) applies with a
nonzero \(s\), divisible by \(2^{A_t}\). At the next time the
residue becomes \(3s+2^{A_t}\), of the same sign and between twice
and four times the magnitude. While the run persists, at every
later row the current signed residue is again a multiple of the
current bottom power of two, since it is nonzero of magnitude
less than \(2^v\). Thus by (8), for \(0\le i<(v-u)/2\),
\[
           Z_{t+i}=3^i k2^v+s_i,\qquad 0<|s_i|<2^v .
\]
Bits above position \(v\) agree with those of \(3^i k\) shifted
to position \(v\), since \(3^i k\) is odd and subtracting one
only affects the units bit. This exact transfer is also proved in
[RunTransfer.lean](RunTransfer.lean).

Take \(\epsilon=\eta/2\). For \(2M\le v-u\) and \(M\) sufficiently
large, (1) with exponent loss \(\epsilon\) gives
\(\gg_\eta M^{2-\epsilon}\) changes in
\([t,t+M)\times[v,v+M)\), by dropping at most two columns.
Here and below all counts in the unfolded array are actual changes
of the corresponding odd integers, translated by their bottom shifts.

In the first \(\lfloor H/2\rfloor\) rows of (3), mark the bottom
\(H\) active cells. Let \(F_*\) be the total changes of all \(H\)
rows. Group runs meeting the marked cells by dyadic
\(R\le\min(H,v-u)<2R\). Every run has a change at its lower
boundary, so all boundedly small scales cost \(O_\eta(F_*)\)
marked cells. At each larger scale take \(M=\lfloor R/2\rfloor\)
in the preceding rectangle estimate. For any fixed starting row,
the tops are spaced by at least \(R\), so each change in the
original segment is charged at most \(M\) times at this scale.
There are \(O_\eta(F_* R^{-1+\epsilon})\) runs at this scale,
accounting for \(O_\eta(F_* R^\epsilon)\) marked cells. Thus
\[
                  H\lfloor H/2\rfloor \ll_\eta F_* H^\epsilon
                                              \le F_* H^\eta
                                                   \cdot O_\eta(1).
\]
This yields (3), with the bottom changes handling bounded sizes.

For (4), each endpoint \(t\) has a backward interval of length
\(h_t=\lceil L(X_t)/2\rceil\) ending there with all lengths at
least \(h_t\), since \(L(X_{t+1})\le L(X_t)+1\).
For any integer number of laps choose a disjoint subcollection
of these intervals greedily in decreasing order of length, assigning
each discarded interval to a chosen one that meets it.
A chosen interval of length \(h\) receives endpoints within distance
\(h\) of it with bit lengths at most \(2h\), so their combined
contribution to the right side of (4) is \(O_\eta(h^{2-\eta})\).
The chosen interval pays this by (3). Divide by the number of
laps and let it grow, since at most a bounded number of rows in
the periodic extension precede the first lap. This proves (4).

### Verification boundary

The [alternative proof](powers/README.md) of (1) and (2) and the
[orbit argument](powers/ORBIT.md) for (3) and (4) use
a separate toolchain. The complete theorems
[PowerChanges.dense and PowerChanges.powers](powers/PowerArithmetic.lean)
and [PowerChanges.orbit](powers/PowerOrbit.lean)
were replayed locally, including the use of the pinned formalized
Subspace Theorem. The reported dependencies are propext,
Classical.choice and Quot.sound. The distinction below concerns
the original written approach.

[DenseResidue.lean](DenseResidue.lean) checks the finite arithmetic
for the clipped blocks. It proves the nonzero assertions, size and
product bounds, common congruence with the stated separation, and
exclusion of every integral relation whose coefficient norm is small
enough relative to the shortest participating block. For the last
statement, `Runs.Block.excludes`, take the support of the relation
and clear its denominators. The hypotheses \(2|s_i|2^{\ell_i}\le
2^{v_i}\) and \(2|s|2^{\ell_i}\le 2^{v_i}\) follow immediately from
the clipped endpoints. The external Subspace Theorem and the global
counting and summation arguments of this note are outside Lean.
[check_dense.py](check_dense.py) tests those local arithmetic properties
on manufactured long births. It makes no assumption about the
Subspace Theorem's threshold.
