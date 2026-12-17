# A single set of dates with simultaneous power separation

**Proposed written corollaries.** Use the inputs of the indicated
counting results. All log weights omit primes dividing \(6X\).
For \(2^{a_i}x_{i+1}=3x_i+1\) on the positive odd orbit from X put
\(C_n=2^{A_n}x_n-3^nX\). For a nonempty set I of distinct positive
dates, with maximum N, call its weight
\[
  \sum_{\substack{q\ {\rm prime},\ q\nmid6X\\
              k\nmid\sum_{n\in I} b_n v_q(C_n)}}\log_2 q
\]
in the test at modulus \(k\ge2\) and integer coefficients
\(k\nmid b_N\). In a square test take \(k=2\) and every \(b_n=1\).
A set of dates separates lists of length at most s with constant c
if every such test on any nonempty subset of at most s of these
dates has weight at least \(cN\).

We obtain two settings.

* **Arbitrary coefficients, \(m=3\).** Use [Sparse](SPARSE.md) and
  [Count](COUNT.md). This applies outside their finite exceptional
  set of launches and simultaneously for all moduli and coefficients.
  For square tests alone the square versions suffice.
* **Arbitrary coefficients at every fixed launch, \(m=2\).** Use
  [Four Power](FOURPOWER.md) and [Count §3](COUNT.md). Again
  the result is simultaneous for all moduli and coefficients.
  For square tests alone use [Lacunary](LACUNARY.md) and
  [Triples](../offsets/TRIPLES.md). Lacunary gives a bounded number
  of exceptions per doubling interval because each of its finitely
  many lists has successive terminal ratios greater than \(7/5\).
  Omitting primes of \(6X\) costs bounded weight at a fixed X.

In either setting, for each allowed X the following hold.

1. One can remove \(O_X(1+\log T)\) dates through T, using a
   single deletion set independent of T, and separate all lists of
   length at most \(2m\) on the remaining dates with a positive
   constant.
2. For any fixed \(s>2m\) there is one set D of dates separating
   all lists of length at most s with a positive constant, with
   \[
                |D\cap[1,T]|\gg T^{m/(s-1)}
   \]
   for every sufficiently large T.
3. Given **any** nondecreasing \(g\ge1\) with \(\log g(T)=o(\log T)\)
   there is a single set D with \(|D\cap[1,T]|\ge g(T)\) for all
   sufficiently large T. For every fixed t all tests of length
   at most t from D with sufficiently late maximum N have weight
   at least \(c_t N\) for some \(c_t>0\). Both the threshold and
   the constant can depend on t.

In the first setting the positive constants in 1–3 and the implied
lower bound in 2 can be chosen independently of X. The starting
thresholds may depend on X in both settings. No claim is made for
tests of unbounded length at a single common starting threshold.

## 1. Terminal deletions

Take a common positive weight constant for all lengths up to \(2m\)
from the five- and six-date results, or the three- and four-date
results respectively. Remove all dates before the starting threshold,
then the terminal date of every exceptional list of length \(2m\).
The bounded number per doubling interval gives the claimed count.
Every surviving list satisfies the desired bound.

## 2. Selection in one block

Fix \(s>2m\). For each \(h\ge1\) let \(a_h>0\) be the counting
constant at that length, decreasing the constants if necessary so
that \(1\ge a_1\ge a_2\ge\cdots\). An exceptional list of length h
admits a test of weight below \(a_hN\). At sufficiently large R,
the block \([R,2R)\) of integer dates contains no exceptional
lists of length less than \(2m\), and for \(2m\le h\le s\) at most
\(B_hR^{h-m}\) exceptional lists of length h. We used the weaker
bound \(B_{2m}R^m\) for length \(2m\) for convenience. The constants
for \(m=2\) are allowed to depend on X.

For integer R put \(\beta_s=m/(s-1)\) and choose each of the R
dates independently with probability \(\epsilon R^{\beta_s-1}\).
Take \(0<\epsilon\le1\) so small that
\(\sum_{h=2m}^s B_h\epsilon^h\le\epsilon/2\).
The expected size is \(\epsilon R^{\beta_s}\). The expected number
of exceptional lists entirely chosen is at most
\[
        \sum_{h=2m}^s B_h\epsilon^h R^{h\beta_s-m}
                   \le (\epsilon/2) R^{\beta_s},
\]
since \((s-1)\beta_s=m\). There is thus a choice from which deleting
one date per exceptional list leaves at least
\(u_s R^{\beta_s}\) dates, \(u_s=\epsilon/2\), and no exceptional
list of any length through s. The constants \(a_h\) for shorter
lists have been preserved.

## 3. Joining blocks

Choose nondecreasing integers \(B'_s\ge 20s/a_s\). Use integer
block starts \(R_j\) and length limits \(s_j>2m\), with \(s_j\)
nondecreasing and
\[
                       R_j=B'_{s_j} R_{j-1}\qquad(j\ge2).
\]
Take each \(R_j\) large enough for §2 with its length limit and
\(s_j\log_2 X\le a_{s_j}R_j/4\). In each block take one of the
sets produced in §2. Let D be the union.

For any list of length \(t\le s_j\) ending in block j, retain its
entries in that block. These include the terminal date N, so the
test on them has weight at least \(a_tN\). Every earlier block
ends before \(2R_{j-1}\) if \(j\ge2\). The earlier entries can
remove weight at most
\[
        t(4R_{j-1}+\log_2 X)\le a_t N/2
\]
by the elementary size bound on offsets and the choice of spacing.
In the first block there is no such loss. The weight remaining
is at least \(a_tN/2\).

For assertion 2 take \(s_j=s\) throughout, choosing \(R_1\) large
enough. If \(2R_j\le T<2R_{j+1}\), the completed block j alone
gives at least \(u_s(T/(2B'_s))^{\beta_s}\) dates.

For assertion 3 allow \(s_j\) to increase by one at a time, as
slowly as needed. In addition to the previous thresholds require
\[
                 u_s R^{\beta_s}\ge g(2B'_{s+1}R)
                        \quad(s=s_j,\ R=R_j).
\]
For each fixed s all sufficiently large R meet all requirements,
so we may use increasing sufficient thresholds. Start at \(2m+1\),
keep the same s until the next start with \(s+1\) meets its
threshold, and then increase. Each s lasts finitely many blocks
since the starts grow geometrically. The new condition on the last
completed block implies the size bound through every sufficiently
large T, and \(s_j\to\infty\) gives the separation for each fixed t.
