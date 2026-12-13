# Linear entropy at every growing block of digits

**PROPOSED written theorem.** Use the odd paths, harmonic bounds
and real linear form \(U_t\) of [NO_ATOMS](NO_ATOMS.md). Explicitly,
\[
 2^{a_{i,t}}x_{i,t+1}=3x_{i,t}+1,\qquad
 \frac1N\sum_{t<N}1/x_{i,t}\le1/S,\qquad N\ge S^a
\]
with positive odd \(x_{i,t}\), integers \(a_{i,t}\ge1\), fixed \(a>0\).
Take fixed \(d\ge1,C\ge1\) and \(U_t=\sum_{i=1}^d c_i z_{i,t}\)
with real \(|c_i|\le C\). For each i choose throughout either
\(z_{i,t}=x_{i,t}\) or the folded coordinate
\(z_{i,t}=S2^{\{\log_2(x_{i,t}/S)\}}\).

For each fixed \(\delta>0\) there is \(c=c(a,C,d,\delta)>0\)
with the following property. For sufficiently large S and sufficiently
small \(r>0\), **any union E of at most \(r^{-c}\) arcs of radius r**
on \(\mathbb R/\mathbb Z\), and any real \(M\ge1/r\), satisfy
\[
 \boxed{\quad
 \#\{t<N:\ \max_i z_{i,t}\le CS,\quad |U_t|\ge M/2,\quad
                             U_t/M\bmod1\in E\}\le\delta N.\quad}  \tag{1}
\]
The constants are uniform in the positions of all the arcs. This
strengthens the single-arc conclusion of NO_ATOMS. For a single
shrinking arc one can always enlarge its radius to at least \(1/M\).

## Applications

* For one path in \([S,CS]\), use \(M=2^k\le S,\ r=2^{-h}\)
  with **any** \(1\le h\le k\). A specified h-bit block immediately
  below position k sits inside one such arc, numbering the units
  position zero. Thus for each \(\delta>0\) and some \(c>0\), no
  list of \(2^{ch}\) words can account for more than \(\delta N\)
  dates for large h. For \(\delta=1/2\) this gives Shannon entropy
  at least \(ch/2\) bits at a uniform random date, since all words
  outside the top list have probability at most \(2^{-ch}\).
  This includes the low h bits by \(k=h\). The same conclusion
  holds for the folded coordinate without the upper height bound
  on the original path, taking \(C\ge2\). The precision can grow
  arbitrarily slowly.
* For two paths in \([S,CS]\), given \(\delta>0\) there is some
  \(\rho>0\) such that uniformly for all sufficiently large S and h,
  with \(h\le k,\ 2^k\le S\), at most \(\delta N\) dates satisfy
  **both** \(|x_t-y_t|\ge 2^{k-1}\) and Hamming distance below
  \(\rho h\) between their two h-bit blocks below position k.
* On a primitive odd cycle of length p in a fixed band, among the
  p shifts all but at most \(2^k/\delta\) have the following
  property. Their h-bit blocks below k differ from the original
  blocks in at least \(\rho h\) positions on at least
  \((1-2\delta)p\) dates. This is useful, for example, for
  \(2^k=o(p)\). Indeed at each date there are at most \(2^k\)
  shifts with \(|x_t-y_t|<2^{k-1}\) by distinctness of the states.
  Sum this count over dates, discard shifts having more than
  \(\delta p\) such dates, and apply the preceding assertion to
  each other shift. As in NO_ATOMS the period is at least a fixed
  power of the minimum for large cycles.

To verify the pair claim under the size restriction, two words
differing in at most \(\rho h\) places give a difference modulo one
in the union of arcs of radius \(2^{-h}\) centered at sums of at
most \(\rho h\) distinct signed powers \(2^{-j}\) with \(1\le j\le h\).
Lower digits perturb the difference by less than this radius.
There are at most
\(\sum_{j\le\rho h}\binom hj2^j\le 2^{(H_2(\rho)+\rho)h}\)
such centers, where \(H_2\) denotes binary entropy. Choose \(\rho\)
small enough for (1).

The size condition on the difference matters here. For example
two nearby integers may have almost all of a long bit block in
common. The divisibility argument for exact low-word equality in
NO_ATOMS requires agreement on every tested low digit.

## 1. Scalar statement and choice of multiplier

Take the scalar setting (2)–(3) in [NO_ATOMS](NO_ATOMS.md), with
\(L\to\infty\), fixed \(K,D>0\) and real F. Thus for a rotation
calendar \(B_t=\lfloor\phi+t\log_2 3\rfloor\),
\(b_t=B_{t+1}-B_t\), one has
\[
             2^{b_t}F_{t+1}=3F_t+e_t,\qquad
                            \sum_{t<L}|e_t|\le K L .
\]
We claim that for some \(c=c(K,D,\delta)>0\), the number of hits
\[
           M/2\le|F_t|\le L^D,\qquad F_t/M\bmod1\in E              \tag{2}
\]
is at most \(\delta L\) for sufficiently large L and sufficiently
small r, with \(E,M\) as in (1). It suffices to treat \(0<\delta<1\).

Suppose instead that the fraction exceeds \(\delta\) with
\(r\to0,\ L\to\infty\). As in NO_ATOMS Section 1.1, keep at least
\(\delta L/2\) marks where every subsequent prefix of length j has
total absolute forcing at most \(K' j\) with \(K'>4K/\delta\).
Use
\[
           h=\lfloor(\log_3(1/r))/10\rfloor,\qquad q=3^{8h},
                     \qquad G_t=\lfloor q F_t/M\rfloor .           \tag{3}
\]
Then \(q/M\le3^{-2h}\) and \(qr\le3^{-2h}\). The integer sequence G
has total absolute forcing \(O_K(L)\), with prefix bounds
\(O_{K'}(j)\) at the marks. At every mark
\[
                         3^{7h}\le |G_t|\le L^{D+1}               \tag{4}
\]
for large h and L. In particular the multiplier raises the height
even when the tested normalized form has bounded size.

Assign each mark s a containing arc with a chosen center
\(\theta_s\) represented in \([0,1)\). Add one of a bounded number
of labels which determines a real number \(v_s\) such that
\[
                        |qF_s/M-G_s-v_s|\le qr.
\]
Indeed the fractional part of \(qF_s/M\) is within qr of
\(q\theta_s\) modulo one, so one of at most three integer translates
of \(q\theta_s\) suffices. Thus there are at most \(3r^{-c}\)
possible full labels, including the arc index.

For two marks \(s<t\le s+h\), put \(P=2^{B_t-B_s},\ j=t-s\).
Then the integer
\[
                              P G_t-3^j G_s                        \tag{5}
\]
is determined by the two labels and the calendar. Its difference
from \(3^j v_s-P v_t\) has absolute value at most
\[
                (3^j+P)qr+2P q K' j/M=o(1)
\]
by the prefix bound and NO_ATOMS (3). Thus one simply takes the
nearest integer. The labels can be different at the two ends.

## 2. Counting short marked stretches

Choose
\(0<\eta<\min(1/(2D+2),\delta/1000)\).
By the greedy block selection of NO_ATOMS Section 1.1, with
\(U=|G_s|\) at the first mark of each block, there is an interval I
of length \(H=\lfloor U^\eta\rfloor\) having at least \(\delta H/4\)
marks, with \(|G_t|\asymp U\) throughout and total absolute forcing
\(O_{K'}(H)\). The bounds (4) ensure \(H\to\infty\) and
\(H\le\sqrt L\). The sumset assertion NO_ATOMS (5) applies on I,
with some fixed m independent of c and r. In particular m can be
chosen **before** choosing c.

Put \(n=\lfloor(\log_3 U)/2\rfloor\), so \(n\ge3h\).
As in NO_ATOMS Section 1.3 take a positive fraction of windows
of length n with at least \(\delta n/8\) marks and total absolute
forcing \(O_{\delta,K'}(n)\). Subdivide each into consecutive cells
of h dates and a possible last shorter cell. In each cell keep
the stretch from the first to last mark if it contains at least
two marks. There are at most \(2n/h=o(n)\) cells. Thus the retained
stretches total at least \(\delta n/16\) departures, and each has
length at most h. Restart at the first retained endpoint and stop
at the last. There are only \(U^{o(1)}\) possibilities for all
relative endpoints, the calendar and the integers
\(1+\lceil\sum_{\text{gap}}|2^{b_j}G_{j+1}-3G_j|\rceil\)
on intervening gaps. This follows by the same subset and composition
counts as in NO_ATOMS. A common pattern has at least \(HU^{-o(1)}\)
different starts. We do **not** fix the arc labels in this selection.

For sums of m windows of that pattern, the gap count and final
congruence of NO_ATOMS Section 1.3 work unchanged. Each stretch
now has up to \((3r^{-c})^{2m}\) possibilities for its summed
integer defect by (5). This is the only additional factor.
All stretches together therefore cost at most
\[
      (3r^{-c})^{4mn/h}
           \le 3^{(40mc+o(1))n}
           \le U^{20mc+o(1)} .
\]
Thus the number of distinct initial sums is at most
\(U^{1-\delta/32+20mc+o(1)}\). Choosing, for example,
\(c=\delta/(2000m)\) contradicts the lower bound \(U^{1-\eta}\).
This proves the scalar statement.

Finally apply precisely the block and lift reduction of NO_ATOMS
Section 3. If the fraction in (1) exceeded \(\delta\), the reduction
would give some positive scalar hit fraction depending just on
\(a,C,d,\delta\), and fixed scalar parameters K and D. Choose c
by that scalar statement. This proves (1).

## Further implications and limits

For a bounded path in \([S,CS]\), any prescribed collection of
\(2^{ch}\) possible words of h **native valuations** at distinct
starting dates can occupy at most a \(\delta\) fraction of the
record, provided \(2^h\le S\) and h is sufficiently large.
This is because each word determines the low h bits of its initial
state. All h valuations must be available at tested starts.

For a folded path with \(C\ge2\), let \(M\to\infty,\ M\le S\).
Any weak limit of the laws of \(z_t/M\bmod1\) under a uniform date
gives zero mass to every Borel set of lower box dimension zero.
Indeed a set of positive mass would admit covers by open arcs of
radius r in counts \(r^{-o(1)}\) along a sequence \(r\to0\).
Use (1) with a smaller fixed \(\delta\) than that mass, first fixing
one sufficiently small r, then taking the weak limit on the open
union. This also rules out countable unions of such sets.

**First gap.** A positive entropy bound permits a strict deficit from
uniformity. In particular this argument does not eliminate the
possible entropy deficit of long valuation words in a bounded band,
or exclude cycles of general spread.

## Finite controls

Run `python3 -B check_arc_entropy.py` and
`lean -DwarningAsError=true ArcEntropy.lean` with Lean 4.36.0 and
Std. These check the label and integer defect steps and the signed
digit conversion. The uniform entropy estimate is a written proof.
