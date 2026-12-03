# A same-component descent for odd multiples with a nonsingleton exit

Let \(N=3^h A\) be a positive odd multiple of three, \(3\nmid A\). Suppose its first maximal odd run is followed by at least two even inputs. For \(h\ge2\), an explicit odd multiple of three in the same ordinary component satisfies
\[
 W\in\{2^{h-1}A-1,\ 2^h A-1,\ 2^{h+1}A-1\},\qquad
 W\le2^{h+1}A-1<2(2/3)^hN .
\]
This is a physical reduction in the size of the multiple. At a least smooth core \(A\) in this component it also gives
\[
 1\le v_3(W)\le\lfloor(h+1)\log_3 2\rfloor<h .
\]
The new odd cofactor need not equal \(A\).

The [ordinary neighbor merger](../coordinator/LEAST_CORE_CROSSING.md) sends the nonsingleton \(N\) into the component of \((N-1)/2\), hence of \(N-1\). The odd positive \(x=2^h A-1\) reaches \(N-1\) in exactly \(h\) raw odd steps. Its ternary residue is zero or one. In the first case take \(W=x\). In the second case its physically selected neighbor is \((x-1)/2\) when \(N\equiv1\bmod4\), and \(2x+1\) when \(N\equiv3\bmod4\); both neighbors are divisible by three. For \(h\ge2\) both are odd. The bound follows directly. If \(A\) is the component's least smooth core, then \(3^{v_3(W)} A\le W\), yielding the asserted valuation drop. The [earlier global least-triple floor](https://github.com/GettysburgResearch/collatz/blob/ec633e97/research/astra-unconventional-20261126/cycle/GOOD_NEIGHBORS.md) gives the size inequality once the smaller source \(x\) is known; the displayed choice supplies the multiple itself and its physical merger.

Until the first singleton or valuation-one triple, the combined cost of verifying **all the actual positive common futures is \(O(\log N)\) raw shortcut evaluations**, including the initial long run. In one replacement, writing \(m_N=v_2(N+1)\), the comparison with the half-neighbor costs at most \(2m_N+O(1)\) evaluations on its two paths. The source \(x\) costs \(h\) odd steps to reach \(N-1\), and the final neighbor comparison takes at most \(2h+O(1)\) evaluations. Every output in the displayed three forms has \(v_2(W+1)\le h+1\). Moreover
\[
       \log(N/W)>h\log(3/2)-\log 2\ge h\log(3/\sqrt8)>0
\]
for \(h\ge2\). Along the decreasing chain the logarithms telescope, bounding the sum of its input valuations by \(\log N/\log(3/\sqrt8)\). All successor first-run lengths are therefore charged to these valuations, and the initial run costs at most \(\log_2(N+1)\). The bound counts physical path evaluations, without treating an entire long odd run as one step.

On any nonstandard component the procedure extends to \(h=1\) unless \(A\equiv1\bmod12\). For \(A\equiv2\bmod3\) one gets \(W=2A-1<2N/3\). In the other residue, \(A\equiv3\bmod4\) gives the lower neighbor \(A-1\); its positive odd part is still a multiple of three and below \(N/3\). The remaining nonsingleton case has \(A\equiv1\bmod12\). The trajectories for the exceptional small positive bases may alternatively be checked directly.

One additional move treats a first singleton whose length \(m\le3\) is followed by a nonsingleton. Write \(N+1=2^m a\). The next odd entry is \(y=(3^m a-1)/2\), so its lower neighbor
\[
                  L=(y-1)/2=(3^m a-3)/4
\]
is an actual positive multiple of three in the component. It has exact ternary valuation one: for \(m\ge2\), \(3^{m-1}a-1\) is a unit; for \(m=1\), \(2(a-1)=N-1\) is a unit. Regardless of its dyadic valuation, its odd part is at most \(L\le(27N+3)/32<8N/9\) when \(m\le3\). Positivity is automatic in a nonstandard component.

For a starting valuation \(h\ge4\), this gives a further dichotomy covering **both** first-exit types. Iterate the high-valuation nonsingleton moves while the current valuation is at least four. If the procedure reaches valuation at most three, that is an actual triple no larger than the initial \(N\). Otherwise it reaches a singleton at some current \(n\le N\). A length \(m\ge4\) gives a true new odd-run entry
\[
                  y=\big((3/2)^m(n+1)-1\big)/2>2n .
\]
For \(m\le3\), a nonsingleton successor gives the smaller valuation-one triple just described; a singleton successor places \(2y+1=3^m a\) in the component, with **exact** valuation \(m\le3\) since \(a=(n+1)/2^m\) is a ternary unit. Its size is at most \(27(N+1)/8\). The high-valuation prefix still costs only logarithmically many raw evaluations and the final two runs cost \(O(\log N)\) more. Thus every high-valuation launch yields either a specific lower-valuation triple of controlled size or a physical twofold crossing from one of its same-component comparison sources. When the first source is a least-core representative, its very first nonsingleton move already lowers the original valuation.

Consequently all applicable moves can be iterated from any odd bad triple, in its **original component**. Every replacement is at most \(8/9\) times the preceding multiple, so after \(O(\log N)\) replacements one reaches either the nonsingleton valuation-one class \(3A\), \(A\equiv1\bmod12\), or a singleton whose length is at least four or whose successor is also singleton. The procedure leaves those terminal configurations open. The high-valuation nonsingleton step reduces the ternary exponent at the least-core source, while its numerical factor remains valid at every step. The [bounded-neighborhood obstruction](../cycles/NINTH_MULTIPLE_LOCAL_BARRIER.md) explains why long singleton ascents can survive finite searches. [Positive replay](check_nonsingleton_triples.py)
