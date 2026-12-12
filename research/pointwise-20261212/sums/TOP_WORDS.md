# Every macroscopic leading band contains every fixed word many times

**PROPOSED written results.** Count overlapping occurrences in ordinary
digits, without padding. Fix \(\eta,\delta\in(0,1)\) and a nonempty
word w in the relevant base. Consider either of the following clocks.

* For binary digits use successive positive odd states
  \(2^{e_i}X_{i+1}=3X_i+1,\ e_i\ge1\).
* For ternary digits use successive positive shortcut states for
  \(T(2z)=z,\ T(2z+1)=3z+2\).

Let \(L_b(x)=1+\lfloor\log_b x\rfloor\) for \(b=2,3\).

1. Suppose H consecutive states all have at least N digits, with
   \(N\to\infty\) and \(H/N\to\infty\). On all but \(o(H)\) dates,
   **every interval of at least \(\delta N\) digits among the first
   N digits from the top** contains at least \(N^{1-\eta}\)
   occurrences of w. There is no upper bound on the lengths and
   no distinctness hypothesis.
2. On any H distinct consecutive shortcut states, all but \(o(H)\)
   dates have at least
   \[
               \min(H,L_3(X_i))^{1-\eta}
   \]
   occurrences of w in the entire ternary row. Consequently on any
   hypothetical positive escape, at a set of shortcut dates of
   density one and also a set of odd dates of density one,
   \(N_w(X_i)\ge L_3(X_i)^{1-\eta}\). The same inequality holds on
   all but a vanishing fraction of the odd dates on primitive cycles
   of growing period.
3. For \(b=2,\ p=3\) or \(b=3,\ p=2\), take \(H\le i<2H\).
   For any positive integer \(d=d_H\) and integers \(a_i\) with
   \(\log(d+\max_i|a_i|)=o(H)\), on all but \(o(H)\) dates every
   interval of at least a \(\delta\) fraction of the digits of
   \(d p^i+a_i\) contains at least \(L_b(d p^i+a_i)^{1-\eta}\)
   occurrences of w. This includes ternary bands of \(2^i-1\).

These are exponent bounds. They supply no limiting frequency or
effective threshold. The time assumption in the first statement can
be much weaker than the one for normality in
[SUPERLOG](../rotation/SUPERLOG.md). In the binary case the
whole-row result for distinct states is in
[PR 231, FULL_ROWS](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/noether/FULL_ROWS.md).
We use its run transfer with two changes. The ternary clock runs
backwards, and the localization uses a separate estimate for long
gaps inside the leading digits.

## 1. No long inactive interval in the interior

In either base call column j active when the digits at positions
\(j,j-1\), starting from units at zero, are neither \(00\) nor
\((b-1)(b-1)\). Use zero padding for this definition. In binary it
just means a change. Write \(n_i=\lfloor\log_b X_i\rfloor\) and
give column j depth \(n_i-j\). Use the same reference \(n_i\)
when testing the activity of \(D X_i\) for any fixed positive
integer D coprime to six.

Reverse the shortcut path when using \(b=3\). Thus in either case
\[
                  b^{e_i}X_{i+1}=p X_i+c_i .                      \tag{1}
\]
For \(b=2\) use \(p=3,\ c_i=1,\ e_i\ge1\); for \(b=3\) use
\(p=2,\ e_i\in\{0,1\},\ c_i=-e_i\). The pure powers \(X_i=d p^i\)
use \(e_i=c_i=0\). Set \(B_t=\sum_{i<t}e_i\), reindexing from the
start of any block.

Under the hypotheses of conclusion 1, for any fixed interior depth
interval
\[
   [A,B),\qquad \epsilon N\le A,\quad A+\epsilon N\le B
                                  \le(1-\epsilon)N,              \tag{2}
\]
all but \(o(H)\) rows have an active column of \(D X_i\) there.
Integer endpoints can vary with N, and a fixed finite grid gives
the same assertion simultaneously for all intervals as in (2),
by decreasing \(\epsilon\).

To prove this, fix a large constant K, and consider a block of
at most KN dates. Put \(z_t=D X_t/b^{n_t}\), and
\(G_t=B_t+n_t-n_0\). On this block
\[
  G_t=t\log_b p+O(1),\qquad
  z_t=p^t b^{-G_t}z_0+O_D(KN b^{-N}).
\]
Indeed each step in (1) contributes relative error \(O(b^{-N})\).
In particular \(G_t\ge0\) for large N, since
\(G_t=\lfloor\{\log_b X_0\}+t\log_b p+O(KN b^{-N})\rfloor\)
and \(G_0=0\). This normalization removes any dependence on
how high the trajectories are.

At a date t with no activity in (2), the digits from \(n_t-B\)
through \(n_t-A\) are all the same extreme digit. Hence for some
positive integer \(k_t\ll_D b^A\),
\[
             b^{A-1}z_t=k_t+O(b^{A-B}).
\]
Suppose there are r such dates separated pairwise by at least
\(C N\), with \(p^C>b^2\), and take T the last one. Use the integers
\[
                  V_t=p^{T-t} b^{G_t} k_t .
\]
They differ from the common \(p^T b^{A-1}z_0\) by
\(O_D(p^T b^{A-B})\) for large N. As in
[SHIFTED_BANDS §2](SHIFTED_BANDS.md), take one coordinate and
differences from it at infinity, and coordinate forms at b and p.
The product of absolute values is at most
\[
                         O_{D,r}(b^{A-(r-1)(B-A)}).
\]
Indeed \(b^{-G_t}p^{-(T-t)}\ll p^{-T}\). For fixed
\(r>1+2/\epsilon\) this is exponentially small, and all heights
are \(b^{O_K(N)}\). The rational [Subspace Theorem,
Evertse–Ferretti §1.1 (1.1)](https://math.leidenuniv.nl/reports/files/2010-17.pdf#page=2)
would give a fixed integral relation on an infinite subsequence.
At the latest participating t, the coefficient times \(k_t\)
would be divisible by \(p^{\lceil CN\rceil}\), after removing
\(p^{T-t}\) and using coprimality. This contradicts its size.

Thus each block has \(O_\epsilon(N)\) such dates by greedy
selection, with the constant independent of K. Partition the H
dates into these blocks, allow one shorter block, and take K
arbitrarily large to prove the assertion.

For conclusion 3 the same exclusion holds at *every* date for the
unperturbed powers, in any interior interval of length at least
\(\epsilon H\) staying \(\epsilon H\) digits from the ends. Indeed
if \(Z=D d p^i=k b^v+s\), with \(v\gg H\) and
\(|s|\le b^{v-\epsilon H}\), take the coordinates
\(Z,k b^v\), with the same forms as above. The product is at most
\(D d b^{-\epsilon H}\), exponentially small. An eventual fixed
rational ratio along a subsequence has to equal one since
\(|s|/Z\to0\), yet \(b^v\nmid Dd\) eventually. This is impossible.
The powers have lengths bounded above and below by fixed positive
multiples of H. Since \(\max|a_i|=b^{o(H)}\), the perturbations
leave all digits above any fixed small positive fraction of H
unchanged, for large H. A carry or borrow crossing that fraction
would require a forbidden interior interval of extreme digits in
the unperturbed power with \(D=1\). This also preserves its length.
It suffices to treat unperturbed powers on interior intervals,
shrinking \(\delta\) and \(\eta\) if necessary.

## 2. Transfer of activity into a specified band

For every fixed D coprime to six, the following intermediate
versions hold.

* In conclusion 1, replace occurrences of w by active columns of
  \(D X_i\) in any given interior interval as in (2).
* For the pure powers of conclusion 3 the analogous statement holds
  with H as scale, using any fixed depth interval of length
  \(\gg H\) at distance \(\gg H\) from both ends on the dates
  under test.
* In the ternary case, on h successive reversed shortcut states
  all of length at least h, all but \(o(h)\) have at least
  \(h^{1-\eta}\) active columns of \(D X_i\) in the entire row.

Here and below the count on a specified interval concerns columns
whose depths lie there. Uniformity over a fixed finite grid suffices
for the desired moving intervals.

### Transfer from one inactive stretch

Reindex from a chosen date. Suppose a stretch of l inactive columns
is followed by an active column v of \(D X_0\). Then
\[
 D X_0=k b^v+s_0,\qquad b\nmid k,\quad k>0,\quad
                              |s_0|\le b^{v-l}.
\]
For \(0\le j\le c_D l\) within the sample we have
\[
 b^{B_j}D X_j=p^j k b^v+s_j,\qquad
   s_{j+1}=p s_j+D c_j b^{B_j},\qquad |s_j|< b^v,\quad B_j<v .    \tag{3}
\]
Here l may be taken sufficiently large, and \(c_D>0\) sufficiently
small. If \(s_0\ne0\), the error remains nonzero. An edge with
\(c_j=0\) multiplies it by p, and otherwise the new error is a
unit modulo p. A nonzero error of size \(<b^v\) forces \(B_j<v\)
by divisibility in (3), hence \(b^{B_j}\mid s_j\) and
\(|s_{j+1}|\le(p+D)|s_j|\). This proves (3). If \(s_0=0\),
then \(v\ge l>0\). In the binary odd case this is impossible.
In the reversed ternary case \(3\mid X_0\) forces each successive
edge to have \(e_j=0\) and \(3\mid X_{j+1}\), so \(s_j=0\)
persists. This is immediate for pure powers as well.
The [Lean file](TritPropagation.lean) verifies the nonzero-error
ternary induction and the higher-digit identity used next.

For each \(a\ge2\), activity at column a of \(p^j k\) is exactly
activity at column \(v+a-B_j\) of \(D X_j\). A negative error
can only subtract one from the units digit of the multiplier
since \(b\nmid p^j k\). Moreover for the depth of that column
we have
\[
 n_j-(v+a-B_j)= n_0-v+j\log_b p-a+O(1)                            \tag{4}
\]
when all the states have length at least N and \(j=O(N)\), by
(1). The possibly large accumulated divisions have disappeared.

### Obtaining the exponent

In each case write R for the tested size, respectively N, H or h.
Suppose a fixed positive fraction of dates have fewer than
\(R^{1-\eta}\) active columns in the required region and mark them.
For the first two cases discard the negligible fraction having
an inactive stretch of length at least one sixteenth the width
inside the tested interval, using §1. In the middle half of the
interval the inactive columns therefore supply \(\gg R\) columns
in stretches ending just before actual active tops v, with tops
a fixed positive fraction of R from the tested interval's edges.
One may discard the two stretches touching the ends of the middle
half. In the last case take the stretches meeting the first h
columns from the bottom, using their actual tops even above h,
and cap the lengths at h. There is always a top since the column
just beyond the leading digit is active. We again have total
retained length \(\gg R\).

Use a marked date with at least \(\rho m\) marks in each of its
next m dates including itself, for every m up to a fixed positive
fraction of the sample length. Such a date exists for some
\(\rho>0\) by the disjoint skipping argument in [TRIT_RUNS §2](TRIT_RUNS.md).
There are \(O(R^{1-\eta})\) stretches there. Those shorter than
\(R^{\eta/2}\) cost \(o(R)\). For some dyadic U the remaining ones
of length in \([U,2U)\) number J with
\[
             U\ge R^{\eta/2}/2,\qquad JU\gg R/\log R,
             \qquad \text{tops spaced at least U apart}.
\]
Use \(m=\lfloor c U\rfloor\) with c fixed sufficiently small
depending on the constants above. For the next m dates (3)
applies at each top. The strips of columns corresponding to
\(2\le a<m\) are disjoint at each date. They lie in the tested
region by (4) in the localized cases, and are unrestricted in
the last case.

For each top the powers \(p^j k,\ 0\le j<m\), have at least
\(m^{1-\eta/2}\) active columns among their first m columns
except on \(o(m)\) dates uniformly in k. This is
[PR 231, BRANCHING (1)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/noether/BRANCHING.md)
for binary and [TRIT_RUNS (1)](TRIT_RUNS.md) for ternary.
Thus on at least \(\rho m/2\) marked dates per top we gain
\(m^{1-\eta/2}-2\) active columns. Counting over all the strips
yields
\[
        m R^{1-\eta}\gg m J m^{1-\eta/2}
                  \gg m R^{1-\eta/2}/\log R ,
\]
a contradiction for large R. This proves the three activity bounds.

### Full ternary rows of varying length

In a sample of H distinct reversed shortcut states set
\(P_i=\min(H,L_3(X_i))\). We have \(|P_{i+1}-P_i|\le1\)
since the one-step ratio is between \(1/3\) and 2.
For dyadic K with \(K\le P_i<2K\) use blocks of length \(h=K/4\)
in a partition of time, adding a final overlapping block of
that length if needed. Each block touching this set has
\(K/2\le P_j\le3K\) throughout. Thus the total length of the
chosen blocks over all K is \(O(H)\) by bounded overlap.
For K sufficiently large the last activity bound above with loss
\(\eta/2\) applies on each, since
\((2K)^{1-\eta}\le h^{1-\eta/2}\). Dates below a fixed length
threshold are bounded in number by distinctness. Consequently
all but \(o(H)\) dates have at least \(P_i^{1-\eta}\) active
columns of \(D X_i\).

## 3. From activity to words

Here are details of the selection in
[PR 231, INDIVIDUAL §1 and §3](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/noether/INDIVIDUAL.md)
to make clear that it applies with the two bases exchanged.
Write \(T_a z=az\bmod1\) on the circle and let J be the interior
of the base-b interval for w. For every set A of nonnegative
integers of positive upper density,
\[
 K(A)=\{z:T_b^u T_p^j z\notin J\text{ for all }u\ge0,\ j\in A\}
\]
is finite and rational.

Indeed for any infinite closed forward \(T_b\)-invariant K,
\(K-K\) contains \(s b^{-l}\bmod1\) for every \(l\ge0\)
for some \(s\in[1,b]\). Take arbitrarily small positive
differences and magnify by powers of b until they lie in
\([1,b)\), passing to a limit there. Thus \(T_p^j(K-K)\) contains
the first \(\lfloor\log_b(p^j s)\rfloor+1\) multiples by powers
of b of the significand \(p^j s/b^{\lfloor\log_b(p^j s)\rfloor}\),
modulo one. The significands are equidistributed with density
\(1/(x\log b)\) on \([1,b]\) by irrational rotation. For almost
every significand, successive multiplications by b are dense
modulo one. At each fixed precision finitely many initial
multiplications suffice outside an arbitrarily small exceptional
measure, using finitely many open interval tests with null
boundaries. Therefore the difference sets approach the circle
in Hausdorff distance in density.

Every weak limit of the empirical laws of \(Y_j=T_p^j K\) in
the compact space of nonempty closed sets is invariant under
\(Y\mapsto T_p Y\), and supported on
\(T_bY\subset Y,\ Y-Y=\mathbb T\). Each such Y carries an
ergodic \(T_b\)-invariant probability of positive entropy.
Indeed it meets \(\gg b^{l/2}\) cells at depth l since the
differences cover the circle. In the closed subshift of all its
base-b expansions this gives topological entropy at least
\((\log b)/2\), hence a positive-entropy ergodic component by
the variational principle. The countable expansion ambiguities
carry zero mass for this component. By
[Host's theorem, Hochman Theorem 1.1](https://math.huji.ac.il/~mhochman/preprints/Host-alternate-proof.pdf#page=2)
some point of Y equidistributes under \(T_p\). The dates at
which \(T_p^jY\) misses J have density zero since at such dates
this point lies after multiplication in the closed Lebesgue-null
set of points avoiding J under every \(T_b\) iterate. Integrate
this assertion against the invariant limit. It gives mass zero
to the closed event of missing J. Thus the original \(T_p^j K\)
miss J on a density-zero set. Taking \(K=K(A)\) proves finiteness,
and forward invariance then gives rationality.

Suppose the word bound fails on a positive proportion. In either
localized case reduce by a finite grid to a fixed depth interval
of width \(\gg R\) and with both margins \(\gg R\) on the selected
dates. In the pure-power case lengths are \(O(H)\), so a finite grid
in units of H works as well. Mark those violating dates. Passing
to a stationary limit of the periodized marks seen from a uniform
origin, almost surely conditional on a mark at zero the future
marked set A has positive density by the ergodic theorem.
Choose an integer d annihilating \(K(A)\) and take a finite
subcover of
\[
      \{z:T_d z\in[1/(2b^2),1-1/(2b^2)]\}
\]
by the sets \((T_b^uT_p^j)^{-1}J\) with \(j\in A\).
There is a uniform positive margin inside J for this finite
cover by compactness. Some fixed d and finite list of pairs
occur with positive probability by countability. The cylinder
requiring marks at zero and those j has positive density along a
subsequence of finite samples. One may discard boundedly many
end dates to accommodate the list and any fixed shifts below.

Write \(d=b^a p^c D\), \(\gcd(D,6)=1\). At a selected origin
consider an active column \(r'-1\) of \(D X_c\), using the
inner half of the depth interval in the localized cases. Then
\(\{D X_c/b^{r'}\}\in[1/b^2,1-1/b^2]\). Set
\(r=r'+B_c+a\), \(z=X_0/b^r\bmod1\). Iteration of (1) gives
\[
     T_d z=D X_c/b^{r'}+O_d(b^{-r'})\pmod1,\qquad
     T_b^u T_p^j z=
        X_j/b^{r-u-B_j}+O_{u,j}(b^{-(r-u-B_j)})\pmod1 .
\]
Indeed the accumulated numerator correction up to any fixed j
is \(O_j(b^{B_j})\). Also \(n_j+B_j=n_0+O_j(1)\).
Hence \(r-u-B_j\) has the same depth in row j as \(r'\) in
row c up to a bounded error. In the full-row case omit boundedly
many columns near either end to ensure both denominators are
sufficiently large and the word fits. In the localized cases
the margins already ensure this. By the finite cover each
remaining active column gives an occurrence in a marked row
with the required depth, and for a fixed pair distinct columns
give distinct positions. The number of active columns would
thus be \(O(1+R^{1-\eta})\), or \(O(1+P_c^{1-\eta})\) in
the full-row case since \(P_j=P_c+O(1)\) for fixed shifts.
On the positive fraction of selected dates this contradicts §2
with loss \(\eta/2\). This proves the word assertions.

## 4. Odd dates on escapes and cycles

An escaping shortcut path from a fixed positive integer is simple.
Its length in trits at date i is at most \(L_3(X_0)+i\).
On its first H dates at least \(H/2-O(1)\) departures are odd,
since \(X_H\le X_0\,4^{q}/2^H\) for q odd departures.
The full-row estimate with a smaller loss gives the asserted
density-one conclusion also on odd dates.

For a primitive cycle let H be the shortcut period, q the odd
period. Then \(H\le2q\) by the same growth bound. For each
state x, expanding a full turn gives
\((2^H-3^q)x=A\) with integer \(0<A\le H\,2^H3^q\).
Hence \(L_3(x)=O(H)\), and the shortcut period is simple. Apply
the full-row statement with smaller loss and pass to the positive
proportion of odd dates. This completes the argument.
