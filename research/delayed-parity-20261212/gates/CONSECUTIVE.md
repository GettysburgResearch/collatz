# The first counted merger in a consecutive block

Use the shortcut \(T(2z)=z,\ T(2z+1)=3z+2\).
Start all d arms \(X,X+1,\ldots,X+d-1\) at grade zero, adding
one per odd departure. Let \(\tau\) be the first equality of
both state and grade of any two arms.

**PROPOSED.** The following describes the fraction with \(\tau>n\)
for binary Haar X, equivalently for **ordinary X in any complete
interval of \(2^n\) positive integers**. The first row uses the
source-qualified results in [SEPARATE](SEPARATE.md). The other
rows are elementary.

| Block size d | Survival through date n |
|---|---|
| 2 through 5 | \(\sim c_d n^{-d(d-1)/4}\) with \(c_d>0\) |
| 6 | \(2^{1-n}\) for \(n\ge5\), precisely \(X\equiv-3\bmod 2^{n-1}\) |
| 7 or 8 | Zero for \(n\ge4\), with 4 attained as first meeting date |
| At least 9 | Zero for \(n\ge3\), with 3 always the first meeting date |

Indeed the first n parities on each arm are determined modulo
\(2^n\). When grades coincide at a date, the common unread
coefficient is equal too. A counted merger is therefore a test
of just the prefix and persists thereafter.

## Five survivors

Let \(L\ge4,\ t=4+2^{L-1}\), and take \(X=2^t Z-2\) with
\(3^{t/2}Z\equiv-1\bmod2^L\). The first t dates follow
\(-2,-1,0,1,2\) with no counted merger. In particular the
first two reach \(-1\) with grades one apart, while the last
two exchange positions. At t the ordinary arms are
\[
  3^{t-1}Z-1,\quad 3^t Z-1,\quad Z,\quad
  3^{t/2}Z+1,\quad 3^{t/2}Z+2
\]
with grades \(t-1,t,0,t/2,t/2\), respectively. The first pair,
singleton and last pair have disjoint possible grade intervals
for L more dates when L is large.

Since \(3^{t/2-1}\equiv3\bmod2^L\) by repeated squaring, the
first pair now follows \(-4,-10\) for L dates. These enter the
cycles of \(-1,-5\) respectively and have limiting odd frequencies
1 and \(2/3\). The last pair follows \(0,1\) of frequencies 0
and \(1/2\). In each pair this rules out a counted merger through
the L dates. The first comparison keeps the exact affine relation
\(Y,3Y+2\), the last keeps \(Y,Y+1\), so at equal grades a
merger would also occur on the two indicated pilots.

Thus by making L large we reach arbitrarily large **minimum**
grade gaps with no earlier merger, on a nonempty binary cylinder.
This works also for every subblock. [SEPARATE (1)](SEPARATE.md)
and nonnegative harmonicity give a positive coefficient in
[PR 233, VANDERMONDE (2)](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/VANDERMONDE.md).

## Six or more

For six arms the surviving residues through dates 1, 2, 3, 4,
modulo the corresponding powers of two, are respectively
\[
          \{0,1\},\quad\{0,1,2,3\},\quad\{5,6,7\},\quad\{13\}.
\]
For example, to check directly the pairs (grade, state) at date
four for inputs \(0,\ldots,15\) are
\[
\begin{array}{rrrrrrrr}
(0,0)&(2,1)&(2,2)&(2,2)&(1,1)&(1,1)&(2,4)&(3,13)\\
(1,2)&(3,17)&(1,2)&(3,20)&(2,8)&(2,8)&(3,26)&(4,80).
\end{array}
\]
Adding 16 to a start adds \(3^q\) to the state at grade q.
At date three the only possible distinct collisions are
\(8k+4,8k+5\). Indeed in the affine numerator \(3^q x+C\)
the one-odd constants are \(1,2,4\), the two-odd constants
\(5,7,10\), and the only nonzero difference divisible by \(3^q\)
within a grade is \(4-1\) up to sign. The same test through
two dates gives none. Overlapping six-blocks cannot both pass
date four. A block starting at 5 of length seven or eight passes
date three, and any nine consecutive starts include a colliding pair.

Write \(X=16Z-3\) on the remaining six-arm cylinder. At date
four the first three states are \(9Z-1,27Z-1,81Z-1\), at grades
\(2,3,4\). These are the second exceptional triple in
[TRIPLES](../probe/TRIPLES.md), giving a meeting at
\(4+\nu_2(Z)+2=\nu_2(X+3)+2\) for \(Z\ne0\).
This proves necessity of the stated residue for \(n\ge5\).

Conversely take \(X\equiv-3\bmod2^{n-1}\). Through \(t=n-1\)
the signed pilot at \(-3\) survives with three states \(-1\)
at distinct grades \(t-2,t-1,t\), state 0 at grade zero and
states 1 and 2 in some order at grades at least two. A new
merger at date n would require two grades one apart and states
\(Y,3Y+1\) in increasing grade order. This identity would
already hold on the pilot by cancellation of the unread slopes.
Only \(0,1\) could have that relation, and their grades are too
far apart. This proves sufficiency.

In particular every ordinary six-block has a finite first merger.
For \(X\equiv13\bmod16\) its exact date is \(\nu_2(X+3)+2\).

## A sharp all-time consequence

Five is the **largest number of consecutive ordinary starts
with no counted merger at any date**. For the lower bound take
30 through 34. Direct shortcut iteration gives these counts at
the first visit to 1.

| Start | Odd q | Raw t | \(2q-t\) |
|---:|---:|---:|---:|
| 30 | 5 | 13 | −3 |
| 31 | 39 | 67 | 11 |
| 32 | 0 | 5 | −5 |
| 33 | 8 | 18 | −2 |
| 34 | 3 | 10 | −4 |

Each further lap from 1 to 1 preserves the last column. A
counted merger would extend to a simultaneous visit to 1 with
equal counts, forcing two of these distinct values to agree.
All five starts belong to the standard component. The conclusion
separates counted orbits, with no inference of escape.

In fact the possible starting residues modulo 128 for such a
forever-separated ordinary five-block are exactly
\(30,62,110,126\). [The finite replay](check_blocks.py) gives
survivors \(30,61,62,110,125,126\) through seven dates. Both odd
residues are \(13\bmod16\) and their first three arms merge a
pair by the same triple argument as for six. The four remaining
classes are witnessed respectively at \(30,446,110,126\) using
the distinct phases at 1.
