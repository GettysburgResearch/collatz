# P-complete first descent with almost all entire ordinary trajectories unchanged

**PROPOSED.** This strengthens the exceptional-set assertion of [One unit](ONE_UNIT.md) at the price of a larger constant correction. For every fixed $\epsilon>0$ there is an explicit autonomous logspace-uniform $\mathrm{TC}^0$ function W on positive integers such that

* even inputs halve and $W(x)-T(x)\in\{-2,0,1,4\}$ at every input, for $T(2u)=u$, $T(2u+1)=3u+2$,
* strict descent in at most the binary length of the launch under W is P-complete under logspace many-one reductions, and
* the number of m-bit starts for which **any** iterate differs from the corresponding ordinary iterate, over **all future time**, is $2^{O(m^\epsilon)}$ at most.

In particular the agreement holds on every integer coprime to three, without a finite deadline. The proof is a way of isolating what the P-hardness construction uses. It implies no hardness for T itself.

## 1. A small set with only one way in

Let $p\ge3$ be fixed with $2/p\le\epsilon$. Use the parameters and controller U in [One unit §§2–4](ONE_UNIT.md) with this p and **one modification**. In the normalized-power test extend the allowed count q from $[0,n]$ to $[0,n+2]$. Call the resulting guard A on odd inputs, including the length test as well as the normalized-power test. Let $U^+$ denote the controller with the extended guard. Define
$$
             W(x)=\begin{cases}
             3U^+(z)&x=3z,\ z\text{ odd},\ A(z),\\
             T(x)&\text{otherwise}.
             \end{cases}
$$
All tests are on the current integer. At an activated state $T(3z)=3T(z)-1$, so the difference is $1+3e(z)$ where $e(z)\in\{-1,0,1\}$. The guard is needed even when $e(z)=0$. Even inputs always halve. Uniform threshold computability follows from that of the original controller, with only division by a fixed constant and two extra power choices.

By the count in One unit §5 there are at most $2^{O(m^{2/p})}$ activated states of length m. Crucially, every such state is divisible by three. An odd departure of T is always 2 modulo three. Hence the entire ordinary backward tree of a positive multiple of three y consists of the single ray $y,2y,4y,\ldots$. Any first divergence between the two maps must be at an activated state, before which the path was ordinary. At each larger input length there is just **one** possible start per activated state. Summing over the m possible lengths proves the all-time estimate. In fact the exceptional starts are exactly the positive integers with activated odd part.

## 2. The reduction remains within the guard

Use the launch $3X$ with X from One unit §2. It has length $n+2$, since $X$ starts in the upper quarter of the n-bit range. Through the first drop or this extended budget the path is precisely three times the intended path of One unit. Even steps respect this relation. For the odd steps it suffices to check A on the unscaled intended states.

For clarity, the yes computation reaches a drop by $16L<n$, as before. On the no computation the same high policy keeps **all** states above X and below $20H$ for the extra two steps by the invariant of One unit §3. Thus the old length interval suffices, and the same estimate for the relative error from $B3^q2^{-i}$ holds replacing $8n$ by $8(n+2)$ in One unit (3), with $q\le i\le n+2$. The normalized error in the guard is at most
$$
             2^P(2^{2t+5}+8(n+2))/B < 1,
             \quad P=n-4L-\ell(n),\quad B=3\cdot2^{n-2}.
$$
The reference and actual lengths differ by at most one, so the guard passes. The write and yes-contraction intervals are unchanged, and the high policy needs no phase recognition. This proves the simulation by induction from $3X$. A strict comparison with $3X$ is equivalent to one with X on the simulated quotient. The encoder adds one multiplication by three to the logspace construction. Membership in P follows from the bounded step growth and the polynomial-time controller.

## 3. What this separates

The proof uses an arithmetic rule to select a correction on a thin exceptional set. It does not transfer hardness by density. A reduction can concentrate *all* of its launches on states whose only ordinary predecessors are successive doublings. Conversely, a method proving that an autonomous bounded odd correction of this form could always be parallelized in NC would imply P = NC under the standard closure assumptions. A route specific to ordinary T must account for the **absence** of this routing freedom. In particular a path from an odd multiple of three immediately leaves that set under T and can never return.

[three.py](three.py) follows the rescaled rule on the same small Rule 110 tests, checks the extra two dates on no instances, and tests the backward-ray description. The size bound and general P-completeness claim are written arguments.
[Rank.lean](Rank.lean) proves the exact all-time characterization in §1 as theorem **divergence** for any rule with the stated support constraint. The support size, gate simulation and complexity argument are separate written proofs.
