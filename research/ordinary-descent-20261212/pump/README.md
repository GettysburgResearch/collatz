# Testing descent ranks against long strings of odd departures

Use the shortcut map on ordinary positive integers. A rank could take
arbitrary integer values. We test ranks V with the following property.
For one binary family \(y_t\) starting on a ternary unit and satisfying
\(y_{t+1}-y_t=d(2^l)^t\) with fixed positive d, we have
\[
 V(x)\le V(y_t)+C\qquad (x\le y_t,\ 3\nmid x).
\]
This comparison is required at every t, with one fixed C.

[PumpBarrier.lean](PumpBarrier.lean) proves that such a rank cannot
simultaneously satisfy, for all sufficiently large u,
\[
 V(u)\le V(2u)+L,\qquad V(Bu-D)+1\le V(Au-D)
\]
when \(0<A<B\), B is a positive power of three, and \(3\nmid D\).
Here L can be any fixed natural number. See theorem
`OrdinaryDescent.Pump.unshift`. [PumpLift.lean](PumpLift.lean) and
[PumpCover.lean](PumpCover.lean) supply an elementary trit lift. It
provides one fixed e such that \(2^e y_t+D\) is divisible by arbitrarily
large powers of three as t varies. This finds ordinary growing segments
with a costly rank change and both endpoints suitably ordered.

For \((A,B,D)=(2,3,1)\) the second inequality charges an odd departure.
For \((4,9,1)\) it charges two consecutive odd departures from
\(4u-1\). For \((8,9,5)\) the segment is
\[
            8u-5\to12u-7\to18u-10\to9u-5.
\]
None of the three departures is from 7 modulo 8. The examples
explain why the same test applies even to an accelerated system
for paths that avoid that class.

This concerns a proposed *method* to prove termination. It does not
supply any infinite trajectory. For related dimension-free
obstructions to the original rewriting systems see
[Nashida](https://doi.org/10.5281/zenodo.23147025) and
[the author's Lean statements](https://github.com/harappa/collatz-arctic-interpretation-barriers/tree/de961be6671b2084ae0189a3572b674c60788456).
The formal arithmetic here is independent of those files.

[Avoiding 1 modulo 8](ONE.md) addresses the remaining completion condition in Wren’s arctic interpretation argument. The proposed proof selects its expanding block after identifying the first strict rule. It covers rule removal and both reading directions.

## Which ranks have the envelope property?

**Lean theorem.** Every nonnegative rank on ternary units represented
up to bounded absolute error by a finite signed max-plus binary
automaton satisfies the comparison in the introduction. In particular
the inequalities there are incompatible in *any* dimension. See
`Machine.envelope`, `Machine.obstruction`, and `Machine.seven` in
[PumpRanks.lean](PumpRanks.lean).

The exact object formalized is [Machine](PumpMachine.lean). Here is how
to read its hypotheses. An automaton reads the bits from the most
significant end after the leading 1. It can be nondeterministic and
have missing transitions. Accepting runs have an integer score given
by summing edge weights, with bounded initial and final weights.
Take the maximum over accepting runs. One can intersect with the
three-state residue automaton, retaining exactly the inputs prime
to 3, and discard states outside successful runs. Use these remaining
states as Q. The relation `tag i x v` means that the initial 1 and
the remaining bits of x can end in state i with internal edge sum v.
For `arc i j w` record an edge without its digit. The `edge` property
asks for one digit on that edge which extends every such prefix.
Accessibility and coaccessibility give `start` and `finish`. The
`lower` field requires all accepted paths to give ternary units and
their score to be at most V plus a constant. The `upper` field asks
for one walk of the input length attaining at least V minus a
constant for each unit. Only the length and weight of this last walk
are needed. M can absorb all boundary weights and a fixed uniform
error. A lower bound independent of the input can be brought to zero
by translating V.

The formal proof in [PumpWalk](PumpWalk.lean) and
[PumpMean](PumpMean.lean) removes a short cycle from any long walk.
Multiplying by the factorial of the number of states makes the mean
of every short cycle integral. The highest such mean bounds all walks
up to a fixed additive error. It is nonnegative because arbitrarily
long unit words have nonnegative rank. [PumpMachine](PumpMachine.lean)
takes a walk to an optimal cycle, repeats it t times, and exits to a
final state. Its score lies within a fixed constant of the length
upper bound. Its numbers have successive differences in geometric
progression with ratio a power of two. The proof then uses the
ordinary integers furnished by the trit lift.

For the seven-avoidance system this rules out more than a strict
comparison of matrices under a chosen representation. It rules out
even a bounded perturbation of the resulting *numerical* binary rank
with just the two displayed inequalities and no requirement on any
other rule. For a maximum of finitely many such machines one may take
their disjoint union. A lower bound on V remains essential. No claim
about arbitrary well-founded orderings is implicit.

## Scope of this search

I tried max-plus matrix certificates for the original rules and for
accelerated steps, including the separate restrictions to paths
avoiding 5 or 7 modulo 8. No positive certificate emerged. The
seven-avoidance searches charged one unit per \(8u-5\to9u-5\)
step, allowing a fixed loss on a halving. The formal result above
excludes those ranks, so there is no reason to extend their dimension
search. The five-avoidance case uses a different argument in
[FIVE.md](FIVE.md). The written extension to a stack of pending binary
words is in [GRAMMAR.md](GRAMMAR.md).

Nashida's results for the original rewriting problem and for the
auxiliary H system are substantial prior work. H includes a
\(3n/4\) move on multiples of 4 and a \((9n+1)/8\) move on
\(7\bmod 8\), which differ from the two inequalities here. We have
read the author's account and formal statements. We did not rerun that
external development. The antecedent for the rewriting approach is
[Yolcu, Aaronson and Heule](https://doi.org/10.1007/s10817-022-09658-8).
