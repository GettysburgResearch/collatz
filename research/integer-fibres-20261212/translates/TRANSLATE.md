# Equal offsets on a line of binary and ternary powers

**PROPOSED, unconditional finite theorems.** The map on positive ordinary integers is
\(T(2u)=u,\ T(2u+1)=3u+2\). Let \(q_k(x)\) count the odd departures in the first \(k\) steps. The conjecture remains open.

## Exact decoding

Fix positive integers \(t,x\). In the quadrant \(p\ge0,\ 2^k\ge x\), consider the actual outputs
\[
  A(k,p)=T^k(2^k3^p t+x),\qquad e(k,p)=q_k(x)+p.
\]
These are taken from different starting integers but use **one fixed ordinary offset** \(x\). Then

* If \(e(k,p)<e(l,r)\), the outputs have the same strict order.
* A collision occurs precisely when \(e(k,p)=e(l,r)\) and \(T^kx=T^lx\).

Indeed the affine lift and an elementary bound give
\[
    A(k,p)=3^{e(k,p)}t+T^kx,\qquad
    2^k T^kx\le3^{q_k(x)}(x+2^k-1).
\]
For the bound iterate \(2T(y)\le3^{y\bmod2}(y+1)\). Thus \(0<T^kx<2\cdot3^{q_k(x)}\), and \(A(k,p)\) lies in the half-open interval \([3^e t,3^{e+1}t)\). This also explains why there is no need to vary the high coefficient to rule out accidental equality. Off the diagonal, an equality at two different clocks detects an actual return of \(x\) and identifies the number of odd departures on that return.

## One line detects arrival at the standard pair

Let \(m\ge1\) and sample the whole line
\[
     A_i=A(k+2i,m-i),\qquad 0\le i\le m.
\]
For any \(i<j\) in this range there is an exact equivalence
\[
                   A_i=A_j \iff T^{k+2i}x\in\{1,2\}.                  \tag{1}
\]
Until the first sampled arrival at the pair the points are distinct. From that arrival onward the row is constant. In a tie between the exponents before arrival the later point is **smaller**, even though its original clock is larger.

To prove the tie rule put \(y=T^{k+2i}x\), \(d=j-i\). Equal exponents mean the next \(2d\) ticks contain exactly \(d\) odd departures. At an even departure the multiplier is \(1/2\), and at an odd departure it is at most \(4/2\), with equality only at 1. Thus \(T^{2d}y\le y\). If \(y>2\) and it has entered the pair then the inequality is strict. Otherwise all odd multipliers are strictly below 2, giving the same conclusion. If \(y\) belongs to the pair then every two ticks preserve \(y\) with one odd departure. This proves (1) using exact decoding. In particular, **a cycle of any other size**, as well as an escaping trajectory, would make each of these rows injective for every choice of \(t,k,m\) allowed above.

The statements [ordered, decode, reversed, row_collision and translate](Translate.lean) are formalized with no assumptions about behavior at infinity. The proofs in file use elementary integer arithmetic. An independent compilation with Lean 4.36.0, Mathlib at the project toolchain, and warnings as errors returned only the axioms propext, Classical.choice and Quot.sound for the three printed theorems.

## Consequences for invariant colors

Let \(f\) be constant on every ordinary edge. In the unshifted line of starting values \(B_i=2^{k+2i}3^{m-i}t\), the colors are exactly \(f(3^{m-i}t)\). For **each** positive \(x\le2^k\) with \(T^kx\in\{1,2\}\), the colors of \(B_i+x\) are identical for all \(i\), by (1). This holds simultaneously over the whole set of such offsets, with no loss depending on \(m\).

For example suppose \(f(t)\ne f(3t)\). For any interval of offsets \([1,H]\) all of which reach the pair, take \(k\) large enough to accommodate their last first arrival and \(2^k\ge H\). At **every** such \(k\) the two consecutive color strings on
\[
  [2^{k+2}t,2^{k+2}t+H]\quad\text{and}\quad
  [2^k3t,2^k3t+H]
\]
differ precisely in their first letter. For a least avoiding start \(M\) the same conclusion applies to \(H=M-1\). At offset \(M\) the prescribed outputs always differ, while their colors need not differ. No reverse implication from equality of colors to equality at the prescribed clocks is claimed.

An earlier related estimate, [PR 222, integer offsets](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/arithmetic/RATIONAL_ROOT_TANGENTS.md), compares the two centers \(2^k t,3\cdot2^k t\) and gives one common color for each fixed finite set of terminating offsets at almost every exponent. Here the change of one ternary power is balanced by **two** binary powers. This gives an exact comparison for each offset, at every eligible exponent. Different offsets may carry different common colors.

**Open step.** A collision on at least one such line for every positive offset would settle convergence. A count of distinct cells on any fixed finite set of lines cannot supply this statement. A possible additive approach is to force repeated outputs on lines by comparing many translated copies. It has to retain both prescribed clocks and the same low offset in the two members of a collision.
