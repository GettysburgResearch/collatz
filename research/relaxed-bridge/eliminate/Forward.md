# Repair on the actual path except at a long initial odd run

**Explore · PROPOSED.** All facts below are elementary. The least
counterexample is hypothetical. This uses the notation of
[Tripling](Tripling.md), in particular $T$ for the shortcut and
$E(w)=9w+2$. A site $2T^t(n)$ for $t\ge1$ really occurs on the raw
ordinary trajectory of $n$, just before halving to $T^t(n)$.

**Claim.** If $n$ is the least positive counterexample, then at least
one of these three alternatives holds.

* $n\equiv7\bmod16$. Editing at $2T(n)$ gives a path to 1 with
  exactly one violation.
* $n\equiv27\bmod32$. Editing at $2T^2(n)$ does the same.
* $n\equiv15\bmod16$. An ordinary odd ancestor $4n+1$ has a
  one-violation path to 1, editing at $4T(n)$ after
  $4n+1\to 12n+4\to6n+2$. This last site need not occur on the
  forward path from $n$.

There is also a common sufficient restriction for the deletion
implication. Consider only sites $4w$ with $w$ in the five progressions

$$
 23\bmod24,\quad59\bmod96,\quad107\bmod384,\quad
 31\bmod72,\quad283\bmod288.
$$

All have $w\equiv3\bmod4$ and $3\nmid w$. It suffices that
$G(3w)\Rightarrow G(w)$ holds there. In terms of the relaxed move,
these are sites of exact 2-adic order 2 and prime to three.
Moreover a failure, if there is one, occurs at an odd starting
integer no larger than $4n+1$ with an edit at its first or second
raw even site.

## A table of ordinary equalities

Put $Z_0=n$ and $Z_t=3T^t(n)$ for $t=1,2$. Each row gives the
identity $T^j(Z_t)=T^i(m)$ for $n$ in the first column, $k\ge0$.

| $n$ | $t$ | $j$ | $i$ | $m$ |
| --- | ---: | ---: | ---: | --- |
| $4k+1$ | 0 | 2 | 0 | $3k+1$ |
| $16k+3$ | 0 | 4 | 0 | $9k+2$ |
| $16k+15$ | 1 | 3 | 2 | $12k+11$ |
| $32k+11$ | 0 | 5 | 0 | $27k+10$ |
| $32k+23$ | 0 | 5 | 0 | $27k+20$ |
| $64k+27$ | 2 | 4 | 1 | $54k+23$ |
| $64k+39$ | 1 | 5 | 1 | $54k+33$ |
| $128k+59$ | 0 | 7 | 0 | $81k+38$ |
| $128k+7$ | 0 | 7 | 0 | $81k+5$ |
| $256k+123$ | 0 | 8 | 0 | $243k+118$ |
| $256k+251$ | 2 | 6 | 0 | $243k+239$ |
| $256k+71$ | 1 | 7 | 0 | $243k+68$ |
| $256k+199$ | 0 | 8 | 0 | $243k+190$ |

For instance at $n=64k+39$, $3T(n)=288k+177$ and the five
successive shortcuts give $432k+266,216k+133,324k+200,162k+100,
81k+50=T(54k+33)$. In every row $t+j$ equals the binary logarithm
of the modulus. Consequently both sides have fixed parities at each
departure and substitution on affine functions suffices. The short
[checker](check_forward.py) performs the substitutions and verifies
that the rows partition all odd integers. In all rows $m<n$ for $n>1$.

The least counterexample is odd and cannot lie on a row with $t=0$.
On either $t=2$ row, $T^2(n)=2w$ with $w$ respectively $72k+31$ or
$288k+283$. Since $Z_2=6w\sim3w\sim E(2w)$, editing at $4w$
succeeds on the actual trajectory. The same site is the first raw
even site of the odd bad start $T(n)$.

On the $t=1$ rows, $w=T(n)$ belongs respectively to the first three
progressions in the statement, and $Z_1=3w$ reaches 1. All have the
site $4w$ on the path of $4n+1$. On the latter two rows we can
replace it by $2w$ on the path of $n$ itself. Indeed $w\equiv3\bmod8$
makes $v=(9w+1)/4$ odd. Then $T^2(3w)=v$, while
$E(w)=4v+1\sim v$ by $T^3(4v+1)=T(v)$. These are exactly the two
$t=1$ rows with $n\equiv7\bmod16$. This proves the claim.

The alternatives do not exclude any of the surviving classes.
In particular the $15\bmod16$ conclusion gives no deletion argument
on the original trajectory.
