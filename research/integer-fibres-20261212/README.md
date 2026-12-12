# Integer fibres and ordinary trajectories

**OPEN.** The question is whether every positive integer reaches 1 under
$T(2n)=n$ and $T(2n+1)=3n+2$. There are two ways to fail. One would
be an additional cycle, the other a path tending to infinity. All
claims in this packet are exploratory.

## Starting evidence

[Recovery and replay](RECOVERY.md) identifies results saved from earlier
runs by content, with two independent Lean replays. The main distinction
in both arguments is between a restriction on each individual orbit
and a counting bound that still permits exceptional starts.

## Prescribed collisions

[Equal offsets on a line](translates/TRANSLATE.md) shows that, for one
fixed $0<x\le 2^k$, equality between the outputs from two designated
translates detects the date the orbit of $x$ reaches the standard pair.
The [Lean proof](translates/Translate.lean) uses no hypothesis on a
limiting distribution. Equality of component colors alone is weaker.

## Binary windows and cycles

* [Counting parity and high parts](bands/BAND_CODE.md) proposes a uniform
  positive frequency for every fixed binary word near the low end of
  distinct paths bounded by $N^B$ with $B<3.2705$. The [decoding
  lemmas](bands/BandCode.lean) are checked separately in Lean.
* [Curvature averages](cycles/CurvatureAverages.md) bounds the discrepancy
  of means on neighboring ranks in a cycle of spread less than four.
  This written argument assumes the rank curvature condition from PR 229.
