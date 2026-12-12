# The three-fifths section and the two uphill rules

**PROPOSED, with a Lean reduction.** Write
\(T(2z)=z,\ T(2z+1)=3z+2\) on positive integers. This graph
handles both kinds of counterexample. Every nondecreasing edge in the
section is one of
\[
 \boxed{\qquad u\longmapsto
 \begin{cases}
    3u/2 &u\equiv0\pmod 2,\\
    (9u+1)/8 &u\equiv7\pmod 8.
 \end{cases}\qquad}                                                \tag{1}
\]
The coordinate is \(u=(x+1)/4\) for a physical state \(x\equiv3\bmod4\).
Both rules increase strictly. Together they form a partial bijection.
Every other edge decreases. There are at most three candidates from
a vertex, and it suffices to keep **only the longest**. The candidates
can be found by following \(O(\log x)\) ordinary steps.

An infinite path in the graph would be a counterexample. Every
counterexample reaches such a path. Excluding an infinite sequence
of (1) would address just one case. Increasing and decreasing moves
can alternate. Neither case is excluded here.

## Construction

Write \(Q_i\) for the odd count on the first i departures from x,
\(S_i=5Q_i-3i\). At an odd departure the score increases by two,
at an even one it decreases by three. An edge of duration n has
\[
 n\ge1,\qquad S_n\ge0,\qquad
 S_i>S_n\quad(0<i<n),\qquad
 T^i x\ge320\quad(0\le i\le n).
 \tag{2}
\]
Its endpoint is \(y=T^n x\). Call the score part of (2) a word.
In reverse reading order the endpoint is the first weak
nonnegative return of the score after time zero. The inequality on
the intermediate dates is strict. For now use every integer
\(x\ge320\) as a vertex.

The first score forces \(S_n\in\{0,1,2\}\). Any second candidate
from the same source, of longer duration, has strictly smaller score.
So there are at most three. The following bound holds whenever the
intermediate inputs are at least 320,
\[
       (T^n x)^5 32^{5n}\ \le\ x^5 31^{5n}3^{S_n}.                  \tag{3}
\]
Indeed the one-step factors are at most \(1/2\) and \(961/640\).
Their fifth powers are bounded by
\((31/32)^5 3^{-3}\) and \((31/32)^5 3^2\) respectively.
This proves the logarithmic search bound. Stop once
\(9x^5 31^{5n}<320^5 32^{5n}\), or earlier if a state falls below 320.
The Lean file also supplies a coarse purely polynomial cutoff.

Call x a root if all states are at least 320 and all scores are
nonnegative. A root need not be the least state of its component.
Every orbit missing 1 stays above the cutoff, by the small check.
By (3) the score eventually stays above two, so its minimum is
attained. Any date of that minimum gives a root. From a root take
the **first** date n achieving the minimum on all strictly positive
dates. This gives (2) and the endpoint is another root. Any shorter
candidate has a negative score increment from its endpoint to this
one. A longer candidate would contradict the minimum. This proves
the deterministic rule on all roots.

Conversely a nonempty set closed under the longest edge, with no
terminal vertex, gives a trajectory remaining above the cutoff.
The durations are positive and the intervening states satisfy the
same cutoff. This proves the equivalence. In fact an infinite walk
using even the unrestricted edges has root vertices, since every
edge has nonnegative prefixes and total score. Therefore one can
work either with all edges or just the longest edge. The former
description gives simple inverse branches.

## The two increasing moves

At a root the first two parities must both be odd, so \(x=4u-1\)
with \(u\ge81\). We can restrict both ends of every edge to this
section. Keeping only the longest edge **after** the restriction
also works, since the original longest edge from a root survives.

For \(n>1\) the score is zero or one, hence \(n=5h\) or \(5h+3\)
respectively. The first case is a strict decrease by (3).
In the second case \(n\ge8\) is also a strict decrease since
\(3(31/32)^{40}<1\). In fact on any long edge \(n>3\) one has
\[
           y/x\le (97/100)(31/32)^{\max(0,n-8)} .
\]
For \(n=5\) use \((31/32)^5<97/100\). For \(n\ge8\) use
\(3\cdot(31/32)^{40}<(97/100)^5\).

The only short words are 1 and 110. Substituting \(x=4u-1\),
\(y=4v-1\) gives \(2v=3u\) and \(8v=9u+1\), with exactly the
domain conditions (1). In both cases the required tape and all
intermediate bounds follow from the domain. The inverse tests are
\(v\equiv0\bmod3\) and \(v\equiv8\bmod9\), with the input cutoff
also imposed. Hence each vertex has at most one incoming and one
outgoing uphill edge. This statement is for the graph before
discarding shorter candidates.

## Dependencies and verification

The design builds on the last-exit rule of
[PR 222](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/wild/CATALAN_LAST_EXITS.md)
and the biased record sets of
[PR 231](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md).
The choice \(3/5\) leaves exactly two uphill words and permits
a sparse positive endpoint measure. The +1 rule on residue 7 is
also present in the H system discussed in
[PR 231](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/pump/README.md).
Its other move divides by four after multiplying by three. Here
the other uphill move divides by two.

Run `lean -DwarningAsError=true Ladder.lean` with Lean 4.36.0
and Mathlib at fc4f59e577feb1a4956671bc04ac18aaaf8cd842.
[Ladder.lean](Ladder.lean) checks the finite test through 319 by
kernel reduction, (3) with powers cleared, existence of a root
and its longest successor, determinism, the equivalence with a
nonempty closed set for that rule, a finite enumeration bound,
the root residue, strict decrease for \(n>3\), the exact uphill
relation on the section and its two uniqueness properties. The
logarithmic cutoff and the displayed \(97/100\) refinement use the
written estimates. No other Collatz research result is needed
for the reduction.
