# Sparse zero insertions between ordinary inverse rays at two fixed roots

For any two positive roots prime to 3, there exist infinite ordinary inverse paths with infinitely many odd steps for which the second raw inverse word is obtained from the first by inserting zeros. The number of insertions can grow more slowly than **any** prescribed function tending to infinity of the number of **odd** steps taken. At each stage all but one common odd gap can be freely specified, subject to ordinary ternary-unit legality. Bounded edit cost for rays with infinitely many odd steps is possible precisely when the two roots are comparable under forward iteration.

The roots are supplied in advance. The two inverse paths are constructed together. The theorem does not bound \(D_x(N)\) of an arbitrary prescribed ordinary forward source \(x\).

## One insertion restores arbitrary prescribed precision

A raw inverse zero doubles its input. A raw inverse one sends \(z\) to \((2z-1)/3\) when \(z\equiv2\pmod3\). For a positive ternary unit define
\[
 I_e(z)=(2^e z-1)/3\qquad(e\ge1,\quad 2^e z\equiv1\pmod3).
\]
This is \(e-1\) zeros followed by a one in inverse order, and its result is a positive odd integer. It is a *unit* precisely when \(2^ez\not\equiv1\pmod9\). For every unit there are two exponents in \(1,\ldots,6\) giving units, since the three exponents of the correct parity exhaust the permitted three lifts modulo 9. At least one such exponent is at most four. We also use \({\rm ord}_{3^k}(2)=2\cdot3^{k-1}\). Indeed \(v_3(4^{3^j}-1)=j+1\), by induction from cubing \(1+3^{j+1}a\) with \(3\nmid a\); hence 4 generates the principal units and 2 generates all units.

**Lemma.** Suppose \(u<v\) are positive ternary units and \(v_3(v-u)=m\ge1\). For every \(K\ge1\) there is a common list of \(m\) odd inverse gaps, followed by one extra raw zero on the \(v\)-path, after which the new pair \(u'<v'\) consists of positive ternary units with \(v_3(v'-u')=K\). The first \(m-1\) gaps can be chosen freely provided each intermediate \(u\)-state is a ternary unit. The last gap can be taken at most \(2\cdot3^{K+1}\).

*Proof.* Carry the positive third coordinate \(r=2v-u\). For a common odd gap the affine identity \(I_e(2v-u)=2I_e(v)-I_e(u)\) holds whenever the maps are integral. Every common odd gap multiplies the difference \(v-u\) by \(2^e/3\). Before each of the first \(m-1\) gaps the three arguments agree modulo 9, so any unit-preserving gap of \(u\) works on all three. Write \(u_*,v_*,r_*\) for the resulting states. Their common residue modulo 3 is a unit, and \(v_3(v_*-u_*)=1\). Choose
\[
  2^e r_*\equiv 1+3^{K+1}\pmod {3^{K+2}}.
\]
The order formula gives the stated bound. The final common gap is integral on all three arguments, and \(r_m=I_e(r_*)\equiv3^K\pmod{3^{K+1}}\). With \(u_m=I_e(u_*)\), \(v_m=I_e(v_*)\), the difference \(\Delta=v_m-u_m\) is positive and prime to 3. Now \(r_m=v_m+\Delta=u_m+2\Delta\) is divisible by 3. Thus \(u_m\) and \(v_m\) are both units. Double only the second state, giving \(u'=u_m,\ v'=2v_m\). Their positive difference equals \(r_m\), with the required precise valuation. \(\square\)

## Infinite ordinary paths and edit schedules

Let \(b,c\) be any positive ternary units, and let \(f(q)>0\) tend to infinity. Fix \(m_0\ge1\). Set \(u=b\) and insert \(h\) inverse zeros on the second path so \(v=2^h c>b\) and
\[
 2^h c\equiv b+3^{m_0}\pmod{3^{m_0+1}}.
\]
Such an \(h\) exists by the order formula and can be increased by the order. Set \(q_0=0\). In stage \(j\) apply the lemma with current precision \(m_j\), choose its target \(m_{j+1}\), and put \(q_{j+1}=q_j+m_j\). One extra zero gives the next positive unit pair. Every finite prefix belongs to a single recursively constructed pair of actual ordinary paths. Their raw inverse words agree after deleting \(h\) initial zeros and one zero per completed stage from the second word. Equivalently, reversing any aligned pair of finite words gives actual forward words from their corresponding sources into the originally supplied roots, at the same edit cost.

The \(m_j\) are freely prescribable. Write \(F(Q)=\inf_{q\ge Q}f(q)\). Choose them so \(F(q_j)\ge j^2\) for all \(j\ge1\), starting by making \(m_0\) large. On every aligned cut with \(q_j\le q<q_{j+1}\), the number of inserted zeros so far is at most \(h+j+1\), hence is \(o(f(q))\) as \(q\to\infty\). The inequality applies inside a gap as well. Both paths have exactly \(q\) odd steps at the cut. Thus the sparseness is expressed in true odd steps and does not rely on counting a long zero run as a large odd depth.

In particular, choosing \(m_j=m\) for all \(j\), every common gap can be kept at most \(2\cdot3^{m+1}\) by the lemma and the unit-preserving choices above. Except for the finite initialization, the second path adds at most one zero between consecutive odd steps. This gives bounded-gap paths with \(\limsup d/q\le1/m\) for any fixed \(m\). There are at least two choices for each free gap already within the cap 6. The huge controlled gap used for arbitrary \(m_{j+1}\) is the reason the first theorem gives no common bounded cap for its full slowly unbounded schedule.

## When bounded edit cost is possible

Say two roots are *forward-comparable* if one occurs in the forward orbit of the other. For any pair of positive ternary units the following are equivalent.

1. The roots are forward-comparable.
2. There is an infinite ordinary inverse path of the first root, with infinitely many odd steps, such that an unbounded sequence of its inverse-word prefixes has edit distance bounded by a single integer \(s\) to actual inverse words from the second root.
3. There are two such rays whose prefix words have a bounded-cost alignment persisting to infinity.

If, for example, \(T^k b=c\), start the second path at \(c\), follow the \(k\)-step ordinary backward segment to \(b\), then use any unit-preserving odd-gap ray from \(b\) on both paths. Treat the reversed comparison in the same way when \(T^k c=b\). This proves 1 implies 3; truncating an infinite alignment proves 3 implies 2.

For 2 implies 1 consider the finite alignments of cost \(\le s\) furnished along the specified unbounded source prefixes. Take their prefix closure as paths labelled by match, substitution, insertion or deletion, recording the necessary letters as well. The finitely branching tree has vertices at arbitrarily large depth and therefore an infinite branch. Each comparator prefix on that branch is legal on the supplied second ordinary root, since a fixed inverse word at a given root determines its states uniquely. Every branch advances both words indefinitely because at most \(s\) columns are edits. After the final edit the remaining infinite common inverse word contains infinitely many ones. If the ordinary states at the start of this tail are \(z_1,z_2\), integrality along each common prefix with \(j\) ones forces \(3^j\mid z_1-z_2\): their terminal difference is \(2^t(z_1-z_2)/3^j\) after \(t\) raw symbols. Consequently \(z_1=z_2\). The forward orbit of this ordinary state reaches both supplied roots, which are therefore comparable. This argument also covers comparator witnesses that vary independently at the different prefix lengths.

## How a bounded-gap improvement would work

Write \(R_E(m,K)\) for the following entire-residue assertion: every positive ternary unit \(r\) admits exactly \(m\) odd inverse steps with \(1\le e_i\le E\), ending in a positive multiple of \(3^K\). Intermediate steps must be integral. For \(j<m\), a next odd step automatically forces the intermediate state to be a unit. The assertion depends only on \(r\bmod3^{m+K}\).

If there are fixed \(E,\theta>0\) for which \(R_E(m,\lceil(1+\theta)m\rceil)\) holds for all sufficiently large \(m\), the same third coordinate gives bounded-gap pairs costing \(O_\theta(\log q)\) raw insertions. Indeed, at exact precision \(m\) route \(r=2v-u\) by the asserted \(m\)-word. The common maps are integral on \(u,v\): they remain congruent to \(r\) modulo 3 before the last step. The terminal \(\Delta=v_m-u_m\) is a unit and \(r_m\equiv0\bmod3\), so the two arms are units. Doubling \(v_m\) now produces exact precision \(v_3(r_m)\ge\lceil(1+\theta)m\rceil\). The positive integer \(r_m\) is nonzero, so the next stage has finite length. Thus the precision grows geometrically and the number of stages through odd depth \(q\) is \(O_\theta(\log(q+2))\). The initial root-dependent zeros add a finite constant to both edit and gap bounds.

For a fixed exponent word, the roots reaching zero modulo \(3^K\) give just one unit class modulo \(3^{m+K}\), obtained by the forward recurrence \(z\mapsto(3z+1)2^{-e}\). Hence \(R_E(m,K)\) requires \(E^m\ge2\cdot3^{m+K-1}\). If one also prescribed total raw clock \(2m\), the \(\binom{2m-1}{m-1}\) available positive exponent compositions would already be too few for \(K=m\) at large \(m\). [P48/v2](https://rstation.ai/problems/collatz/papers/48/v2) gives a balanced endpoint router in a different clock/precision range. [P118/v1](https://rstation.ai/problems/collatz/papers/118/v1) gives qualitative fixed-cap ternary access with variable depth. Neither cited statement supplies \(R_E(m,\lceil(1+\theta)m\rceil)\).

## Boundary at a prescribed forward source

For an ordinary source \(x\), its length-\(N\) inverse word based at \(T^N x\) is fixed, including the last common odd gap in every proposed stage. The congruence in the lemma chooses this gap on *both* trajectories. Nothing here makes the prescribed value of that gap solve the displayed discrete-logarithm condition at the infinitely many required stages. The number of freely selectable earlier odd gaps, or existence of coherent ordinary rays through every terminal root, does not answer this fixed-path question. Even the conditional bounded-gap theorem controls two adjustable rays. A mechanism on an actual fixed native orbit is the missing step.

## Finite and formal checks

The companion program enumerates exact covered unit classes by iterating \(z\mapsto(3z+1)2^{-e}\pmod{3^j}\) from the given terminal residue, increasing the modulus by one ternary digit per layer. In discrete logarithms each input contributes one cyclic interval of exponents. The union has no counting multiplicities. Minimum complete caps for \(m=1,\ldots,6\) are as follows.

| Last state condition | \(m=1\) | \(2\) | \(3\) | \(4\) | \(5\) | \(6\) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| \(0\pmod{3^m}\) | 6 | 12 | 12 | 14 | 14 | 13 |
| \(3^m\pmod{3^{m+1}}\) | 18 | 24 | 22 | 20 | 18 | 16 |
| \(0\pmod{3^{m+1}}\) | 18 | 28 | 21 | 18 | 17 | 16 |

The search checked all unit classes, up to 1,062,882 in the last row at depth six, and verified that the preceding cap had holes. It independently crosschecked 135 small instances by enumerating exponent words and replayed 20 physical pairs for each of 18 rows. No extrapolation is claimed. Reproduce from repository root with:

~~~sh
python research/edit-cover-20261130/explorer_b/check_third_root_refresh.py --max-precision 6
~~~

[ThirdRootRefresh.lean](ThirdRootRefresh.lean) checks conservation of the physical third coordinate along an entire list of ordinary gap equations, the terminal unit implication, and exact factorization after the controlled congruence. The choice of a primitive-root exponent, the schedules and the compactness equivalence are written arguments. The module was compiled locally with Lean 4.36.0 and Std. [Finite receipt](../../../reports/edit-cover-20261130/explorer_b/third-root-refresh.json) and [Lean axiom receipt](../../../reports/edit-cover-20261130/explorer_b/third-root-refresh-lean.txt).
