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
