# Signed step costs and the physical logarithm

**Written sufficient criteria for full Collatz termination.** They concern the
actual positive shortcut map. No function or matrix satisfying any of the
decisive sets of bounds is supplied here. The original unsigned string
certificate and the three-state residue interpretation are in the coordinator's
[canonical selector note](../termination/CANONICAL_SELECTOR.md). The finite
positive-string rewriting system is due to Yolcu, Aaronson and Heule.
[Primary paper](https://arxiv.org/abs/2105.14697v3)

## Compensation by the ordinary height

Write \(T(2u)=u\) and \(T(2u+1)=3u+2\). Let \(L>0\) and
\(0\le R<L\log_2(3/2)\). A real-valued function \(V\) suffices if, for
\(n\ge2\),
\[
 V(n)\ge L\lfloor\log_2 n\rfloor-C,\qquad
 V(n)-V(Tn)\ge
 \begin{cases} L&n\text{ even},\\-R&n\text{ odd}.\end{cases}       \tag{1}
\]
Indeed \(W(n)=V(n)-L\log_2 n\) is bounded below. On an even step its gap
is nonnegative. On an odd step its gap is at least
\(L\log_2(3/2)-R>0\), since \(Tn/n>3/2\). An infinite nonterminal
positive trajectory has infinitely many odd steps, because no positive
integer admits infinitely many consecutive halvings. Summing the gaps
contradicts the lower bound. This also excludes every additional cycle.
For \(L=2,R=1\) the strict inequality follows from \(9>8\).

In the coordinator's upper block-triangular matrix model, retain the six
carry and three left-boundary comparisons. Require each of
\(M_aD-D,M_bD-D\) to have every persistent-core coordinate at least \(L\)
and every remaining coordinate nonnegative. Require
\((M_b-M_g)D\) to have every core coordinate at least \(-R\) and every
other coordinate nonnegative. Along a canonical binary prefix precisely one
core coordinate is occupied with coefficient one. Thus appending either
binary digit raises \(V\) by at least \(L\), giving the first bound of (1).
Deleting the final zero drops \(V\) by at least \(L\). The odd rewrite can
increase it by at most \(R\), and the subsequent finite carry normalization
can only lower it. This verifies (1). Only binary append growth needs to be
checked for the logarithmic lower bound.

## Signed scores without a growth hypothesis

If \(V\) is bounded below, every odd step drops it by at least one, and each
even step increases it by at most one, then every positive trajectory also
reaches one. In a trajectory missing one all odd states are at least three.
Writing \(q\) for the number of odd departures in \(t\) steps, multiplication
of the actual branch factors gives
\[
  1\le T^t(n)\le n(10/3)^q2^{-t}.
\]
The coefficient \(\log2/\log(10/3)\) in the resulting lower bound for
\(q/t\) exceeds \(1/2\). Thus \(2q-t\) tends to infinity, whereas
\(V(n)-V(T^tn)\ge2q-t\) is bounded above. Costs on any fixed initial
prefix before the first odd departure are immaterial.

The three-state core can use a finer restriction. After the first odd
departure every state is prime to three. Let \(E_i,O_i\) count even and
odd departures in residue \(i\bmod3\) on this unit tail. An even state in
class two passes to one. An even or odd state in class one passes to two.
An odd state in class two stays in two. Hence
\[
 E_2-E_1-O_1=O(1),\qquad O_2\ge q-(t-q)-O(1).
\]
In particular class-two odd departures have positive lower frequency on
every nonterminal positive trajectory. Strict visibility in just core
coordinate two of the odd rule therefore suffices if all other rule
scores are nonnegative. Indeed an odd input \(2u+1\equiv2\bmod3\) has
\(u\equiv2\bmod3\). A separate direct proof observes that if all late odd
states were one modulo three, all successive odd gaps would be even
and at least two. The odd states would strictly descend.

A finite signed score table can combine these constraints. On the unit
tail take the four coordinatewise lower bounds \(g_{E_i},g_{O_i}\) for
the actual step gaps. Suppose \(V(n)\ge L\log_2 n-C\), with \(L\ge0\).
Consider every nonnegative normalized vector
\(p=(p_{E_1},p_{E_2},p_{O_1},p_{O_2})\) of total one with
\[
 p_{E_2}=p_{E_1}+p_{O_1},\qquad
 q_p=p_{O_1}+p_{O_2}\ge {\log2\over\log(10/3)}.
\]
If the minimum over this compact set of
\[
              g\cdot p+L\max(0,q_p\log_2 3-1)                      \tag{2}
\]
is positive, termination follows. Every subsequential frequency limit
obeys those two constraints. Also
\(\log_2 T^t(n)\ge\max(0,\log_2 n+q\log_2 3-t)\) by the exact
positive branch factors. The sum of guaranteed gaps plus the terminal
lower bound for \(V\), divided by \(t\), is therefore bounded away from
zero, contradicting \(V(n)/t\to0\). This argument uses a finite collection
of ordinary residue counts. The true orbit need not have limiting
frequencies. A larger verified floor can improve the numerical polytope
without changing the argument.

## Direct canonical-binary verification

A candidate need not compare ternary administrative words. Suppose a
finite-state transducer reads the ordinary binary expansion from the
most significant end, summing rational transition costs and a terminal
cost to give \(V(n)\). Give the initial state a zero-cost leading-zero
loop separate from genuine binary prefixes. The exact odd comparison is
a shortest-path problem in a finite graph.

Read equal-length, zero-padded encodings of \(x,y\). After prefixes \(u,v\)
keep \(d=3u-2v\). A pair of digits \(a,b\) sends it to
\(2d+3a-2b\). Start at zero and accept at \(-1\). All prefixes on an
accepting word have \(d\in\{-2,-1,0,1\}\). Indeed if \(h\) digit
pairs remain, the final discrepancy is
\(2^h d+3u'-2v'=-1\) with \(0\le u',v'<2^h\). This forces
\(-3<d<2\). Acceptance is exactly \(2y=3x+1\), which itself forces
\(x\) odd. An additional finite state excludes \(x=1\), and may enforce
any prescribed fixed ordinary floor or congruence. Take the product
with the two copies of the candidate transducer and assign each edge
the difference of its two costs. The weight of an accepted path plus its
terminal-cost difference is exactly \(V(x)-V(y)\).

Delete states on no accepting path. A lower bound \(B\) on all accepted
costs holds if and only if there exist vertex potentials \(p\) satisfying
\(p(\mathrm{start})=0\), \(p(v)\le p(u)+w(u,v)\) on edges, and
\(p(v)+w_{\rm terminal}(v)\ge B\) at accepting states. One implication
telescopes. For the converse a negative cycle in the trimmed graph
would destroy every finite lower bound, so finite shortest distances from
the initial state furnish the potentials. Binary append growth has the
same difference-constraint description on the one-source digit graph.
This permits optimizing a linear cost family without requiring
inequalities for mixed words. It is a criterion for finite-state
additive candidates, and its validity is independent of whether a
candidate exists.

### A prior obstruction rules out additive readers in (1)

The shortest-path test does not make finite-state additive readers viable
for (1). Wren reports Nashida's Theorem 3.6 excluding integer max-plus
automata, including additive readers in either binary reading direction,
as nonnegative ranks dropping by one at every nonterminal step. The
following reduction applies that prior theorem to the signed costs in (1).
It leaves the coordinator's general interacting nonnegative matrix model
outside this particular additive-reader conclusion. The later
[natural-automaton scalarization](RATIONAL_SELECTOR_SCALARIZATION.md)
also excludes the append-certified interacting matrix realization above;
the abstract sufficient criteria remain valid. The outside theorem is used as
reported, without a local reconstruction. [Wren 86, v3, scope and prior
work](https://rstation.ai/problems/collatz/papers/86)

Take \(L,R\) rational and a rational-weighted additive reader \(V\).
Choose rational \(L'<L\) close enough that \(L'\log_2(3/2)>R\).
Then \(V(n)-L'\log_2n\) is bounded below and drops uniformly on every
even and odd step from \(n\ge2\). Its minimum step gap is at least
\(\min(L-L',L'\log_2(3/2)-R)>0\). Binary length plus a rational
function of a fixed number of leading digits approximates \(\log_2 n\)
uniformly to any prescribed error. Indeed normalize \(n\) by its leading
power of two into \([1,2)\), truncate the mantissa at \(k\) bits, and
use uniform continuity of the logarithm followed by rational rounding
on this finite grid. Both binary length and the resulting lookup
function are additive readers, using a product of their finite states.
Choose the approximation error sufficiently small to preserve a strictly
positive step gap. The resulting rational additive reader remains bounded
below. Scaling to integer weights and adding a constant produces precisely
the globally strictly decreasing nonnegative rank excluded by Nashida's
theorem. The arithmetic reduction only uses the existence of a fixed margin.
