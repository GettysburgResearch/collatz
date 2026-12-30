# Price of an unmerged pair at a prescribed trit offset

**Explore · PROPOSED, source-qualified.** This concerns the
deterministic sparse-pair question of [Offsets §5][off].
For every fixed bias in the interval left open there, we give
a lower bound on the description cost. At the critical bias
there is a stronger power bound. The inputs are the signed
congruence and exceptional scale count of [General §4][gen],
including its quantitative Subspace Theorem dependencies.
We use binary logs and price the description in bits.

## 1. Statements

Write $\gamma=\log_2 3$, $\alpha=1/\gamma$.
Take distinct chronological binary words $W,W'$ of the same
length $n$ and same grade $h$, the number of ones. For a word
$P$ of length $m$, grade $q$ and prefix counts $Q_i$, put
$$
       B(P)=\sum_{i:P_i=1} 2^i3^{q-Q_{i+1}}.
$$
A cut is aligned if the two suffix grades there are equal.
A date is matched if its bit is the same on both tapes and
the cut immediately after it is aligned. Both cuts bordering
such a date are aligned. Use all maximal runs of matched
dates, with lengths $r_j$ and grades $q_j$, and write
$$
   L=\mathcal C_p(W,W')
     =-\log\!\big(p^h(1-p)^{n-h}\big)
                     -\sum_j\log\binom{r_j}{q_j}.
$$
This is the cost from [Offsets (1)][off] divided by $\ln 2$.
Dates off the runs, including agreements in an excursion of
unequal grades, are called exceptional.

**Terminal disagreement.** Suppose
$$
           B(W')\equiv B(W)\pmod{3^h},\qquad
                        W_{n-1}\ne W'_{n-1}.                    \tag{1}
$$
For each fixed $0<p<\alpha$,
$$
                  \boxed{L\gg_p(\log n)^{2+1/9}.}                \tag{2}
$$
At $p=\alpha$,
$$
         \boxed{\displaystyle
           \frac{L}{n^{1/3}(\log n)^{2/3}}\to\infty.}            \tag{3}
$$
Also for each fixed $0<\epsilon<2/27$, at $p=\alpha$,
$$
     \boxed{L\ge n^{1/3}(\log n)^{2/3+2/27-\epsilon}}             \tag{4}
$$
for all sufficiently large $n$ outside a collection of
dyadic epochs of density zero. That means there is an
exceptional set of nonnegative integers $j$ of natural density
zero, with (4) holding throughout $2^j\le n<2^{j+1}$
for all other sufficiently large $j$.
No assertion on the size of the last exceptional epoch is made.

In particular (2) and (3) apply with $n$ replaced by the
trit depth $h$ as $h\to\infty$, since $n\ge h$. The logarithmic
scale in (3) is the one appearing in [Restart (4)][restart],
here with a diverging factor for the deterministic cost.
A tail bound for that cost would require controlling the
union of many choices of the exceptional dates and run grades.

**More generally**, fix $0<\eta<1/3$. For $p$ in a compact
subset of $(0,1)$ write $c=1-\gamma p$. When
$c\ge n^{-1/3+\eta}$ we have the uniform version
$$
                  L\gg_\eta c^{-1}(\log n)^{2+1/9},             \tag{5}
$$
with constants also allowed to depend on the compact set.
The critical limits (3)–(4) hold whenever $c\le n^{-1/3}$.
All these assertions include the moving offsets in §2.

## 2. A nonzero integer at every aligned cut

For the offset version take any rational $u/v$, with $v>0$,
$3\nmid v$ and $\log(2+|u|+v)\le n^{1/3}$. Require
$$
              v(B(W')-B(W))\equiv 2^n u\pmod{3^h}.
$$
At an aligned cut $i$ with suffixes $S,S'$ of length $t=n-i$
and grade $q$, write
$$
     D_i=\frac{2^t u-v(B(S')-B(S))}{3^q}.                         \tag{6}
$$
By concatenation this is integral. In place of final
disagreement require that $D_i$ be nonzero for every
aligned cut $i<n$. This excludes an exact representation
of the offset by such a suffix. In (1) take $u=0$, $v=1$.
Then $D_i=0$ is impossible for $i<n$, since at the first bit
difference in the equal-grade suffixes the numerator difference
has that exact binary valuation.

For an interval $[i,j)$ of length $M$ between aligned cuts
with words $P,P'$ of common grade $q_*$, (6) gives
$$
      3^{q_*}D_i +v(B(P')-B(P))=2^M D_j .                       \tag{7}
$$
We will only use intervals with $n-j\ge n^{1/3}$.
For such intervals one may divide $v$ and both $D$'s
in (7) by the full binary part of $v$, since (6) shows it
divides both $D$'s. Denote the resulting integers by
$\bar v,\bar D_i,\bar D_j$. In particular $\bar v$ is odd.

Here are bounds on (6) in terms of the cost. Throughout,
$C$ may depend on the fixed compact set of biases. Each
exceptional letter costs at least a fixed positive constant.
Each run of length $r$ and grade $q$ costs at least both
$$
                 C^{-1}(q-pr)^2/r,\qquad
                     \tfrac12\log r-C.
$$
Indeed its cost is the negative log binomial mass. Use the
binomial entropy bound and Pinsker's inequality, and the
uniform bound on the largest atom by Stirling's formula.
All these costs are nonnegative and sum to $L$.
Hence on any interval of length $t$ with endpoints at run
boundaries or outside the runs,
$$
           |\#1-pt|\le C(\sqrt{tL}+L).                           \tag{8}
$$
This follows by Cauchy–Schwarz on complete runs, adding at most
$CL$ for exceptional dates. The same bound holds on either tape.

For each suffix in (6), all matched terms in the numerator
difference cancel because their bits and later grades agree.
Every surviving contribution at relative position $j$ is,
after division by $3^q$, at most
$2^j3^{-Q_{j+1}}$ in absolute value. The suffix can begin
inside a matched run, whose total grade does not control its
partial grade. We will choose starting cuts so this causes
no large error. The following device applies simultaneously
to all needed cuts.

**Rearrangement.** In each matched run replace the two copies
by one common word of its grade whose prefix counts are the
floors of length times the run grade fraction. This preserves
the exceptional dates, their bits and the run totals, and
preserves the congruence and $L$. At the start and end of
every matched run $D_i$ is unchanged by (7), since all changed
terms cancel. In its interior $D_i$ remains nonzero, by
propagating from the run start using (7) with identical
subwords. The new tapes satisfy (8) on **every** interval,
including partial runs, by the same Cauchy bound, allowing
also a fixed additive constant. This gives, at all aligned cuts,
$$
 \log|D_i|\le \max(0,c)t+
           C(\sqrt{tL}+L+\log(n+1))+\log(2+|u|+v).               \tag{9}
$$
For the term $2^t u/3^q$ use (8) on the suffix as a whole.
For the remaining terms apply it to each prefix in the
preceding termwise bound and sum at most $2t$ terms.
We work with the rearranged pair from now on.

## 3. A test on one good dyadic scale

By [General §4][gen], for each sufficiently large integer $d$
there are only $O(d^9)$ exceptional powers of two $M$ for
the following assertion. If
$$
           2^M\mid\sum_{\ell=0}^{s-1}2^{a_\ell}3^{b_\ell} z_\ell,
 \qquad a_0=0,\quad 0\le a_\ell,b_\ell\le M,\quad s\le d,
$$
with nonzero integer $z_\ell$ and no vanishing subsum containing
the zeroth term, then $\sum_\ell\log|z_\ell|>3M/4$.
Call all other powers of two good, relative to $d$.

Consider (7) at a good $M$ with
$$
 \log|D_i|\le M/4,\qquad d\log(2+|u|+v)\le M/8.                  \tag{10}
$$
Fix a threshold $B\ge1$. In this interval mark all the
maximal matched runs of the full pair that are wholly contained
in the interval and have length at least $B$. Also mark the
portions of matched runs crossing either end of the interval,
regardless of their lengths. Let $m_*$ denote the total number
of unmarked dates. We claim
$$
 m_*\le M/16
    \quad\Longrightarrow\quad
 \#\{\text{wholly contained matched runs of length}\ge B\}
                        \ge d-4.                                \tag{11}
$$

In fact split the unmarked portions at the marked runs,
giving at most one more portion than the number marked.
Their boundaries are aligned. Any portion with nonidentical
tapes, of length $l$, contributes to the sum in (7) after
division by the binary part of $v$ a term
$$
   2^{a}3^b\,\bar v\, E ,
$$
where $a$ counts preceding dates of the interval, $b$ counts
following ones and $E$ is the difference of the two local
numerators. This follows again by concatenation. The integer
$E$ is nonzero by the first differing bit, and
$\log|E|\le4l$ by the numerator formula for $l\ge1$.
The binary valuations of these contributing terms are distinct
and all below $M$, since each is the position of the first
difference in its portion. There is no term on matched pieces.

Use $3^{q_*}\bar D_i$ as the zeroth term. The whole sum equals
$2^M\bar D_j\ne0$, and no proper subsum containing the zeroth
term vanishes. Otherwise the omitted terms would sum to a
multiple of $2^M$ despite having a unique least binary valuation
below $M$. With at most $d$ terms including the root, the
coefficient log cost is at most
$$
        M/4+d\log(2+|u|+v)+4m_*\le5M/8 ,
$$
a contradiction. More than $d$ terms require at least $d-4$
complete long runs even allowing the two boundary marks.
This proves (11).

Two bookkeeping facts will be useful. The number of unaligned
cuts is $O(L)$ since each internal one follows an exceptional
date. Within any reserved interval of $2M$ dates with
$M\gg L+1$ by a sufficiently large constant, one can therefore
place a length-$M$ test with both ends aligned. Also across
**disjoint** tests the unmarked total is at most
$$
                           C(L+1)(B+1).                         \tag{12}
$$
Indeed all exceptional dates together number $O(L)$ and there
are at most $O(L+1)$ incomplete or complete runs of the full
pair before imposing any marks.

## 4. Many suffix annuli below the critical bias

Assume $c\ge n^{-1/3+\eta}$ and that
$L\le c^{-1}(\log n)^{2+1/9}$, as otherwise there is nothing
to prove for (5). Choose
$$
      d=\lfloor \kappa(\log n)^{1/9}\rfloor,\qquad B=n^{1/8},
$$
using a small fixed $\kappa>0$. In the range
$$
                       n^{1-\eta}\le T\le n/4
$$
take $T$ running over powers of two, and reserve the dates
with suffix length between $T$ and $2T$ (use half-open intervals
to avoid overlap).

Choose a power of two $M$ with $32cT\le M<64cT$.
If $c$ is larger than $1/256$ this choice may exceed the
available length. For that case we give a separate choice
below. First assume $c\le1/256$. The reserved interval gives
$\gg 1/c$ disjoint tests of length $M$ with both ends aligned.
Indeed $M\gg n^{2/3}$, $L=o(M)$, and one can pack intervals
of length $2M$. Condition (10) follows from (9) since
$$
       \sqrt{TL}=o(cT),
            \qquad \log(2+|u|+v)\le n^{1/3}=o(cT/d).
$$
For the first comparison note $c^3T\ge n^{2\eta}$.
Also every test has $m_*=o(M)$ by (12).
The $M$'s double successively. Taking $\kappa$ small in terms
of $\eta$ leaves $\gg_\eta\log n$ good scales. By (11) each
test on them forces $\gg d$ complete long runs, each costing
$\gg\log n$. This proves (5) in this case.

For $c>1/256$ use the same scheme with longer test windows
and the full slack in the signed congruence. In detail, let
$c_{\max}<1$ be a fixed upper bound on these $c$'s.
Choose $0<\xi<1/10$ such that $(1+3\xi)c_{\max}<1-3\xi$,
and let $M$ run directly over powers of two in
$[n^{1-\eta},n/4]$. For each $M$ take one length-$M$ test
whose initial suffix length lies in
$[(1+\xi)M,(1+2\xi)M]$, with both endpoints aligned.
This is possible since $L=o(M)$. Take a fixed spacing in
the powers of two large enough that these reservations are
disjoint. The final suffix lengths are at least $\xi M$.
Now (9) gives $\log|D_i|\le(1-3\xi)M$ for large $n$.
Both $d\log(2+|u|+v)$ and $m_*$ are $o(M)$.
Use [General §4][gen] with threshold $(1-\xi)M$ in place of
$3M/4$ in §3. Exactly the same nonvanishing proof forces
(11) at all but $O_\xi(d^9)$ scales. Choose $\kappa$ sufficiently
small also in terms of $\xi$. Summing again gives (5), since
$1/c$ is bounded in this case.

## 5. Disjoint tests at the critical width

Suppose $c\le n^{-1/3}$ and write
$$
           L\le H n^{1/3}(\log n)^\lambda ,
                      \qquad \lambda\ge 2/3                     \tag{13}
$$
with fixed $H\ge1$. Choose $M$ to be the first power of two at
least
$$
                    C_H n^{2/3}(\log n)^{\lambda/2}
$$
for a sufficiently large fixed $C_H$. In (9) the height bound
in (10) now holds over the entire pair. Take $B=n^{1/8}$
and $d\le\log n$ in the range of §3. The second bound in (10)
holds for large $n$. There are $\gg n/M$ disjoint length-$M$
tests with aligned ends in the first half alone. By (12) each
has $m_*=o(M)$.

If $M$ is good for $d$, the disjoint tests, (11) and the
binomial atom bound therefore give
$$
 L\gg_H d\, n^{1/3}(\log n)^{1-\lambda/2},\qquad
 d\ll_H(\log n)^{3\lambda/2-1}.                                 \tag{14}
$$
For $\lambda=2/3$ choose $d$ fixed and larger than the constant
allowed on the right of (14), which is independent of $d$.
The scale is good eventually since only finitely many powers
are exceptional for that $d$. This proves (3) for arbitrary
$H$.

For (4) set $H=1$ and $\lambda=2/3+2/27-\epsilon$.
Group the epochs $j=\lfloor\log n\rfloor$ into ranges
$J\le j<2J$ for dyadic $J$. In such a range take
$$
                      d=\lfloor J^{1/9-\epsilon}\rfloor.
$$
For every large $J$, this contradicts (14) at each good scale.
There are at most $O(J^{1-9\epsilon})$ bad scales.
Each $M$ can occur in at most a bounded number of epochs since
the defining threshold grows by at least $2^{2/3}$ when $n$
doubles. Thus the exceptional epochs in the range number
$o(J)$, proving the claimed zero density.

**Boundary.** The powers of the logarithm in (2), (4) and (5)
use the $O(d^9)$ scale count. The baseline $O(d^{12})$ version
gives $1/12$ in place of $1/9$ and $1/18$ in place of $2/27$.
All of these estimates allow $L=o(n)$, leaving the sparse
pair obstruction in [Offsets][off] open. We give no new
exclusion of ordinary positive cycles here.

[gen]: ../cycle-count-dec29/General.md
[off]: ../fibers/Offsets.md
[restart]: ../fibers/Restart.md
