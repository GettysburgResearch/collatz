# Binary digit changes along individual odd Collatz orbits

**Proposed written theorems.** Write \(L(n)=\lfloor\log_2 n\rfloor+1\)
for the binary length of a positive integer, and \(L(0)=0\). Count changes
between neighboring bits after padding by zeros at both ends. Denote the
count by \(C(n)\). Let \(X_0,X_1,\ldots\) be any positive odd orbit,
\[
                 2^{a_t}X_{t+1}=3X_t+1,\qquad a_t\ge1.
\]
All implied constants below are absolute. In particular they are
independent of the starting height.

* Every interval of \(H\) successive odd states, all of length at least
  \(H\), satisfies
  \[
                        \sum C(X_t)\gg H^{3/2}.                    \tag{1}
  \]
* On a complete period of \(q\) odd states,
  \[
           \sum_{t<q} C(X_t)\gg\sum_{t<q}\sqrt{L(X_t)}.           \tag{2}
  \]
  If the period is primitive and \(B=\max L(X_t)\), then
  \[
           \sum_{t<q}C(X_t)\gg
               q\frac{\log(2q)}{\log\log(4q)}+B^{3/2}.           \tag{3}
  \]
  There is no restriction on the valuations, or on the sizes or
  number of climbs.

The main input established here is a uniform extension of a recent
digit theorem. Let \(E_j(n)\) be 1 if bits \(j-1,j\) differ and 0
otherwise, with bit \(-1\) set to zero. Define
\(C_K(n)=\sum_{0\le j<K}E_j(n)\). For **every odd positive integer**
\(d\), and integers \(m,K\ge1\),
\[
                \boxed{\sum_{t<m}C_K(3^t d)
                     \gg m\sqrt{\min(m,K)}.}                     \tag{4}
\]
Thus the lower bound is uniform even when the input has arbitrarily
many digits above the observed window.

### Relation to prior work

The inspiration and the run method are due to
[Jessica Liu, aiXiv 2612.03224v3, §§4–9](https://aixiv.online/pdf/2612.03224v3).
That preprint proves the \(m^{3/2}\) lower bound over whole rows for
\(d=1\) and supplies a
[Lean repository](https://github.com/yjessliu/digit-changes-3n-lean).
The argument below gives a self-contained proof. The changes for (4)
are a fixed low-bit window, a bound for runs crossing its upper edge,
and an aggregate bound for missing earlier rows. An arbitrary initial
word can contain long runs at time zero. The Collatz step in (1)
uses the digits *above* a persistent run to reduce to (4) for a
variable multiplier. These results impose complexity requirements on
prospective cycles. They do not exclude every such cycle.

## 1. Intervals of unchanged bits

Call a maximal nonempty interval of positions with \(E_j(n)=0\)
a run. Write a bounded run as \([u,v)\), so \(E_v=1\). We will
use integers throughout, with half-open intervals. First suppose
\(n>0\) is odd. A run with top \(v\) is equivalent to
\[
         n=k2^v+s,\qquad k>0\text{ odd},\quad s\ne0,\quad
         u=u(s)<v,                                                  \tag{5}
\]
where
\[
          u(s)=
          \begin{cases}
                1+L(s) & s>0,\\
                1+L(-s-1)& s<0.
          \end{cases}
\]
For \(s>0\), the zeros immediately below bit \(v\) start at
bit \(L(s)\). For \(s<0\), the ones there start at bit
\(L(-s-1)\), by complementing the low \(v\) bits of \(-s-1\).
Conversely these are the only two possibilities. In particular
\(-2^{v-2}\le s<2^{v-2}\), so the center and the signed residue
are unique. Formula (5) applies as well to runs of a positive even
integer above its lowest set bit, as long as \(s\ne0\). It gives
\[
       1+\log_2|s|\le u(s)\le 2+\log_2|s|.                          \tag{6}
\]
For \(s,s'\) of the same sign with
\(2|s|\le |s'|\le4|s|\), one has
\[
                         1\le u(s')-u(s)\le2.                       \tag{7}
\]
For negative residues use \(L(b-1)=\lceil\log_2 b\rceil\)
for integers \(b\ge1\).

## 2. A uniform estimate for a low window of powers

Assume \(1\le K<m\) for now and take \(n_t=3^td\), with odd \(d>0\).
Let \(F=\sum_{t<m}C_K(n_t)\). A bounded run with top \(v\le K\)
is called an interior run. Its descendant at the next time is given
by (5) with center multiplier \(3k\) and residue \(3s\), whenever
\(u(3s)<v\). By (7) it strictly shortens. If \(t>0\) and \(3\mid k\),
then \(3\mid s\), and the run has a predecessor at the same top by
(5) and (7). The interior runs therefore split into chains, each
starting either at time zero or at a birth with \(3\nmid k\).

At a birth \([u,v)\) at time \(t>0\), all positions in
\([u+1,v)\) were changes at time \(t-1\). Indeed for any such
position \(j\), the fractional part of \(k2^{v-j-1}/3\) is
\(1/3\) or \(2/3\), while
\[
            \left|\frac{s}{3\cdot 2^{j+1}}\right|<1/12.
\]
Hence the fractional part of \(n_{t-1}/2^{j+1}\) is strictly between
\(1/4\) and \(3/4\), giving the claimed change.

Count all chains born in \(0\le t<m\), including the initial ones.
A chain's lifetime \(\tau\) counts its rows, including all descendants
past time \(m-1\) if necessary. Its initial length \(\ell=v-u\) satisfies
\[
               |\ell-\gamma\tau|\le2,\qquad \gamma=\log_2 3.        \tag{8}
\]
In fact \(u(3^\tau s)\) is either \(v\) or \(v+1\) by (7), and (6)
bounds the deviation of the change in \(u\) from \(\gamma\tau\)
by 1. The same bound holds for the length at any later row with
the remaining lifetime in place of \(\tau\). All lifetimes are at
most \(K\). Put
\[
       N_j=\#\{\text{chains with }\tau\ge j\},\quad
       H_J=\sum_{j>J}N_j,\quad
       S_J=F+\sum_{j=1}^J(\gamma j+2)N_j .
\]
Then \(S_J\) bounds the area covered by changes and interior runs of
remaining lifetime at most \(J\). We have \(N_1\le F\) by assigning
to each chain the change at \(u-1\) on its first row.

### The upper edge

At a fixed time the remaining cells in \([0,K)\) form an interval
\([K-c_t,K)\) of the run extending across position \(K\), possibly
the infinite run, or the empty set. If \(c_t>0\), write
\(n_t=k2^{K+1}+s\) with the signed low residue corresponding to
the last constant bits including bit \(K\). Then
\[
              u(s)=K-c_t,\qquad |s|\le2^{K-2}.
\]
This follows by the same zero or one calculation as (5), allowing
\(k=0\). Since \(3|s|<2^K\), the next centered residue is \(3s\).
Consequently \(c_{t+1}=\max(0,K-u(3s))\). Each positive stretch
of the \(c_t\)'s decreases by 1 or 2 until it reaches zero.

The mean of a completed stretch of length \(r\) is at most
\(3K/4+1\). If \(r\le K/2\), count backward from zero, giving
mean at most \(r+1\). Otherwise count down from \(K-1\),
giving mean at most \(K-(r+1)/2\). A possible unfinished stretch
costs at most \(K^2\) in total. We conclude
\[
                     m(K/4-1)-K^2\le S_K.                           \tag{9}
\]

### Bands of earlier rows

For \(1\le J\le K\), put \(D=\lceil\gamma J\rceil+2\).
To each birth at time \(t\ge J\) associate the rectangle
\[
                       [t-J,t)\times[u+1,v-D).                     \tag{10}
\]
Allow an empty rectangle. Every cell in (10) is counted in the
area bounded by \(S_J\). To see this, suppose a cell \((h,j)\) lies
in a run with lower endpoint \(u'\le j\) and top \(v'>j\).
If this run survives through time \(t-1\), its lower endpoint
there is at most \(u'+\gamma J+1\le j+D<v\). Thus at time \(t-1\)
it overlaps \([u+1,v)\), contrary to the birth property. A finite
top \(v'>K\) would ensure survival by (6) and the same inequalities
throughout the interval. The infinite run also survives, with lower
endpoint \(L(n_h)+1\) advancing by at most \(\gamma J+1\).
Only interior runs of remaining lifetime at most \(J\) are possible.

The rectangles for this fixed \(J\) are disjoint. Births at the same
time have disjoint runs. For different times \(t<t'\), an overlap at
position \(j\) would give \(t'-t<J\). The run born at \(t\) survives
through time \(t'-1\), with lower endpoint at most \(j+D\), strictly
below the top of both births. It therefore overlaps the changes
immediately before the second birth, a contradiction.

To account for the missing rectangles from times \(t<J\), let
\(W=(\ell-D-1)_+\) be the width that a chain would use. Among those
early chains the total of \(W\) is at most \(K\). Indeed each one
with \(W>0\) still has length at least \(W\) at time \(J\), and
those runs are disjoint in the window. This is the part of the count
that allows arbitrary starting words. Thus
\[
        S_J\ \ge\ J\left(\sum_{\rm chains}W-K\right)
                 \ \ge\ J(\gamma H_J-6N_J-K),                      \tag{11}
\]
using (8), \(H_J=\sum(\tau-J)_+\), and restricting the second
lower bound to \(\tau>J\).

### Summing the inequalities

Set \(T_J=S_J+\gamma JH_J\). By monotonicity,
\(N_J\le2S_J/J^2\), so (11) gives
\[
   \gamma J H_J\le (1+12/J)S_J+JK,\qquad
   2\gamma J H_J\le (1+12/J)T_J+JK.
\]
In particular \(T_1\le70F+K\). Since
\(T_{J+1}-T_J=\gamma H_J+2N_{J+1}\), we get
\[
                 T_{J+1}\le
                 \left(1+\frac1{2J}+\frac{10}{J^2}\right)T_J+K/2.
                                                                    \tag{12}
\]
The product of these factors from \(a\) through \(b-1\) is
\(O(\sqrt{b/a})\), by taking logs and bounding the reciprocal sums
by integrals. Iterating (12) gives
\[
                    S_K=T_K\ll F\sqrt K + K^2,
\]
since \(\sum_{a\le K}\sqrt{K/a}\ll K\). By (9) this proves
\(F\gg m\sqrt K\) for \(8\le K\le c_0m\) with an absolute
\(0<c_0<1\) small enough. For general \(m,K\), restrict the
window to \(\lfloor c_0\min(m,K)\rfloor\). If this is below 8, use
\(F\ge m\) from position zero. This proves (4).

## 3. Persistence in the Collatz orbit

Unfold the binary shifts on a finite segment by setting \(A_0=0\),
\(A_{t+1}=A_t+a_t\), and \(Z_t=2^{A_t}X_t\). Then
\[
                     Z_{t+1}=3Z_t+2^{A_t}.                         \tag{13}
\]
Changes of \(Z_t\) are the changes of \(X_t\) translated by \(A_t\).
Work with the cells \([A_t,A_t+L(X_t))\). Each unchanged cell there
belongs to a bounded run (5) with \(s\ne0\) a multiple of
\(2^{A_t}\), since the bottom and the top are changes.

Fix such a run of length \(\ell\) at time \(t\), with top \(v\).
As long as the corresponding lower endpoint stays below \(v\),
we have
\[
              Z_{t+i}=3^ik2^v+s_i,\quad s_0=s,\quad
                   s_{i+1}=3s_i+2^{A_{t+i}}.                        \tag{14}
\]
When \(s_i\ne0\) this formula implies \(A_{t+i}<v\) by the different
residues in (14). More explicitly, since \(0<|s_i|<2^v\), if
\(A_{t+i}\ge v\), the equation forces \(2^v\mid s_i\), impossible.
Thus \(2^{A_{t+i}}\mid s_i\), so \(s_{i+1}\) has the same sign and
magnitude between \(2|s_i|\) and \(4|s_i|\). By induction and (7),
(14) gives a run at least through \(0\le i<\ell/2\).

For \(M\ge1\) with \(2M\le\ell\), consider the rectangle
\[
                       [t,t+M)\times[v,v+M).                       \tag{15}
\]
Bits at and above \(v\) are the bits of \(3^ik\) if \(s_i>0\) and
of \(3^ik-1\) otherwise. Since \(k\) is odd, subtraction of one affects
only the units bit. Therefore the changes in columns
\(v+2,\ldots,v+M-1\) agree exactly with those for \(3^i k\) in
columns \(2,\ldots,M-1\). By (4), every (15) contains
\(\gg M^{3/2}\) changes once \(M\) exceeds an absolute constant.
This use of (4) requires its uniformity in \(k\).

## 4. Packing the rectangles

Take the first \(\lfloor H/2\rfloor\) rows of the segment in (1)
and mark the bottom \(H\) active positions in each.
Write \(F_*\) for the total number of changes in all \(H\) rows.
At most \(F_*\) marked cells are changes. For each bounded run meeting
the marked cells, group its **capped length** \(\min(\ell,H)\)
into dyadic ranges \([R,2R)\). A row can have at most \(C(X_t)\)
such runs, since each starts just after a different change. All
ranges up to any fixed constant therefore cost \(O(F_*)\) cells.

For larger \(R\), charge each run to (15) with
\(M=\lfloor R/2\rfloor\). Its rows are inside the original segment.
For a fixed starting row the tops at this scale are spaced by at least
\(R\), since the runs are disjoint and have length at least \(R\).
Hence any change is used at most \(M\) times at this scale, one per
possible starting row. The number of runs at this scale is at most
\(O(F_*/\sqrt R)\). Each covers fewer than \(2R\) marked positions,
so summing over the dyadic ranges gives
\[
                   H\lfloor H/2\rfloor\ll F_*\sqrt H.
\]
This proves (1), using the bottom change for bounded \(H\).

## 5. Periodic consequences

We always have \(L(X_{t+1})\le L(X_t)+1\) since
\(X_{t+1}\le2X_t\). For each time \(t\), the
\(h_t=\lceil L(X_t)/2\rceil\) rows ending at \(t\) all have length
at least \(h_t\). On those rows (1) costs \(\gg h_t^{3/2}\) changes.

Take an integer number of laps and include these backward intervals
for every endpoint in them. Choose disjoint intervals greedily in
nonincreasing order of length, discarding any that meet a chosen one.
For each chosen interval of length \(h\), all endpoints assigned to it
lie within distance \(h\) of the interval and have length at most \(2h\)
in bits. Their total contribution to the right side of (2) is therefore
\(O(h^{3/2})\). The disjoint intervals cost at most the changes on
the chosen laps plus at most \(B\) earlier rows in the periodic extension.
Divide by the number of laps and let it tend to infinity. This proves (2).

For a primitive period, the minimum has length \(O(1+\log q)\) by
the standard polynomial lower bound for
\(p\log 2-q\log 3>0\) with \(p=\sum a_t\), together with
\[
            p\log 2-q\log 3=\sum_{t<q}\log(1+1/(3X_t))
                           \le q/(3\min X_t).
\]
For example one can use
[Rhin's bound as quoted by Simons and de Weger, Lemma 12](https://www.impan.pl/shop/publication/transaction/download/product/82263?download.pdf).
Thus \(B=O(q)\). Applying (1) to the backward interval at the maximum,
which meets at most a bounded number of laps, costs \(\gg B^{3/2}\)
changes per period.

For the other term of (3), write \(D=\log q\) for large \(q\).
If at least half the states have length greater than \(D^2\),
(2) costs \(\gg qD\). Otherwise at least \(q/2\) distinct words
have length at most \(D^2\). Among all such words the number with
at most \(r=\lfloor D/(4\log D)\rfloor\) changes is at most
\((\lfloor D^2\rfloor+2)^r=o(q)\), by listing change positions
with a spare marker for padding. Consequently the total changes
are \(\gg qD/\log D\). Combining the two lower bounds gives (3).

### Verification and an explicit constant

[RunTransfer.lean](RunTransfer.lean) proves `Runs.orbit_transfer`
from the unfolded orbit equation and the actual flat bit block.
The theorem gives exact agreement of the indicated changed-bit tests
in each row. [RunSum.lean](RunSum.lean) proves the summation estimate
`Runs.Counts.area_bound` and its consequence `Runs.Counts.low_bound`
from the numerical count identities and the band inequality (11).
The finite array arguments producing those identities and the
packing and cycle conclusions are written mathematics.
[check_runs.py](check_runs.py) checks the window inequalities,
disjoint bands, and orbit transfer on concrete arrays.

In detail \(T_1\le16F+K\) directly by (11) and \(N_1\le F\).
Also \(T_{J+1}\le(1+1/J)T_J\) since \(2JN_{J+1}\le S_J\).
For \(J\ge30\), subtract \(3KJ\) from \(T_J\) in (12).
The new quantity grows by at most the same factor, without the
additive error. This factor is at most
\(\sqrt{(J-28)/(J-29)}\) by squaring. Induction from 30 gives
\(S_K\le480F\sqrt K+3K^2\) for all \(K\ge1\).
In particular \(m\sqrt K\le7680F\) for \(8\le K\le m/64\).
Restricting to \(\lfloor\min(m,K)/64\rfloor\) and using the
bottom change for \(\min(m,K)<512\), one can take \(10^{-5}\)
as the absolute constant in (4).
