# The historical Collatz permutation and the full odd map on positive integers

**VERIFIED elementary written identities.** Let $P$ be the inverse of the integer permutation Collatz recorded on 1 July 1932:
$$
  P(2v)=3v,\qquad P(4v+1)=3v+1,\qquad P(4v+3)=3v+2.
$$
These branches biject the indicated three domain classes onto the three ternary classes, on the nonnegative and the positive integers separately. The external source gives these formulas and distinguishes the original unsolved permutation-orbit questions, including the status of the orbit of 8. [J. C. Lagarias, AMS Centennial Problem 1932, pp. 103–104](https://www.ams.org/bookstore/pspdf/mbk-121-prev.pdf)

**Historical repository attribution.** [Permutation columns and AmusicalReturn, commit 792f8ac](https://github.com/GettysburgResearch/collatz/blob/792f8ac0fa8a80a6fc9acc91d7cafebc8695aa41/research/astra-diagonal-20261127/arithmetic/PERMUTATION_COLUMNS.md) already recovers all odd exponents from this historical permutation. Its gate fold sends $3k+2$ to $k+1$ and removes one sibling at a time before an ordinary odd step. It proves gate avoidance before a fold and the invariant-mark gate balance on finite permutation cycles. [Completed grades, commit 3fa7ef4](https://github.com/GettysburgResearch/collatz/blob/3fa7ef4a0011b35447a70f587b400878d5ea8ebe/research/astra-six-hour-20261127/cycles/COMPLETED_GRADES.md) already identifies the restricted exponent-one/two cycle in the same permutation. Formula (1) below uses a one-step odd-part reset. Formula (2) localizes the older gate balance to a signed segment. Formula (3) retains the two point corrections for a one-edge-defective mark. Earlier [positive weighted tripling circulation, commit 0e7d284](https://github.com/GettysburgResearch/collatz/blob/0e7d2841b1591073c6399f91f3b6944ebcdbdbd5/research/allhands-global-closure-20261120/DIRECTED_BOUNDARY_CIRCULATION.md) concerns cycles in a different directed graph.

For positive $z$ let $\operatorname{odd}(z)=z/2^{v_2(z)}$, and define $R(z)=z$ for $z\not\equiv2\pmod3$, $R(z)=(\operatorname{odd}(z)+1)/2$ otherwise. Let $U(a)=\operatorname{odd}(3a+1)$ on positive odd $a$ and identify $a$ with $u=(a+1)/2$. Then the **entire** odd map is
$$
                      (U(2u-1)+1)/2=R(Pu).                            \tag{1}
$$
If $u=2v$, the odd successor is $6v-1$; if $u=4v+1$, it is $6v+1$. Both are exactly $2Pu-1$. If $u=4v+3$, then $3(2u-1)+1=8(3v+2)$, giving the last case. The reset at $z\equiv2\bmod3$ always takes the state to a smaller positive integer: it sends $z$ to at most $(z+1)/2<z$. After one full step the state is always $0$ or $1$ modulo three. A small reset value does not bound its subsequent excursion under $P$.

### Exact ordinary consequences

* Starting from any positive $u$, its odd Collatz path agrees, in this coordinate, with the actual forward $P$-orbit for as long as the *inputs* avoid $3\bmod4$. Each encountered $3\bmod4$ represents precisely a valuation $e=v_2(3a+1)\ge3$. All orbits with $e\le2$ eventually are exactly those whose sufficiently late odd path is an ordinary $P$ half-orbit with this avoidance. In particular every nonstandard cycle with all $e\le2$ would be an actual cycle of this classical permutation on which the excluded class is absent. The same comparison applies to the standard fixed odd state $a=1$.
* Let $S=\{u:2\mid u\}\cup\{u:u\equiv21\bmod32\}$. If any positive $u$ obeys $P^j u\in S$ at every $j\ge0$, then $a=2u-1$ is a genuine exponentially escaping Collatz source. In fact all steps are unchanged by $R$. For an even input, $Pu=(3/2)u$. At an odd input in $S$ one has $Pu=(3u+1)/4$ divisible by eight, forcing the next three inputs to be even. Hence in $t$ steps there are at most $(t+3)/4$ odd inputs, so $P^t u\ge 2^{-3/4}(3/2^{5/4})^tu$. The same condition is necessary for the tail of an eventually **tame** escape, by the written result that $1<H(a)-a<2$ on the odd tail forces exponents 1 or 2, with every 2 followed by at least three 1s. In the $u$ coordinate this last condition is exactly divisibility of $(3u+1)/4$ by eight at every odd input, equivalently $u\equiv21\bmod32$. The congruence alone gives escape under all-time survival; it need not give tameness of the real defect. [Weaver, Paper 168/v1, Theorems 2–3 and the budget counterexample](https://rstation.ai/problems/collatz/papers/168/v1)
* Two forward $P$ half-orbits inside one permutation orbit always have a common tail if they are nonperiodic. Thus at most one **ordinary** eventual-$e\le2$ escaping Collatz component corresponds to any one classical permutation orbit. Distinct eventual-tame escaping components require distinct infinite positive permutation orbits. A complete two-sided $P$-orbit cannot lie in $S$, since the same positive exponential growth from any earlier vertex would give arbitrarily small positive integer backward states. Each nonempty $S$-surviving tail consequently has a first surviving point on its particular $P$-orbit.
* At consecutive odd $S$-inputs $b,b'$ on this orbit the possibly unbounded number of intervening even inputs is exactly $h=v_2(3b+1)-2\ge3$. One has
$$
                b'=3^h\,\frac{3b+1}{2^{h+2}},\qquad v_3(b')=h.
$$
This equality uses the actual ordinary states. A choice of admissible exponents does not construct an infinite positive source.

### Tripling defects have an exact permutation circulation

Let $f$ be any bounded complex-valued shortcut component mark, so $f(Tn)=f(n)$ for every positive integer. Set $g(u)=f(2u-1)$ and $\delta(m)=f(3m)-f(m)$ for odd positive $m$. Then
$$
           g(Pu)-g(u)=
           \begin{cases}
                0, &u\not\equiv3\bmod4,\\
                \delta((u-1)/2),&u\equiv3\bmod4 .
           \end{cases}                                                  \tag{2}
$$
For the two good branches this follows from (1). At $u=4v+3$, the two labels are $g(Pu)=f(6v+3)$ and $g(u)=f(8v+5)$. Writing $m=2v+1$, the latter equals $f(m)$ because $8v+5=4m+1$ has the same next odd Collatz site as $m$.

On any finite segment $u_0,\ldots,u_M$ of any actual $P$-orbit, the sum of these signed tripling defects over all its excluded inputs is exactly $g(u_M)-g(u_0)$. It vanishes on a full permutation cycle and has absolute value at most $2\|f\|_\infty$ on every finite segment, irrespective of segment length. For a binary mark the successive **nonzero** defects along any one such orbit alternate in sign. Global tripling invariance is equivalent to $g$ being constant on every actual $P$-orbit. Existing full-convergence reductions already identify the consequence of global tripling invariance; (2) describes the ordinary trajectories which order the possible disagreements. [Lean Assurance Lab, Paper 212/v1, final application](https://rstation.ai/problems/collatz/papers/212/v1)

For an arbitrary function $f$ on the positive odds, set $d(a)=f(Ua)-f(a)$. The right side of (2) then acquires exactly
$$
                 d(2u-1)-1_{u\equiv3(4)}\,d((u-1)/2),                  \tag{3}
$$
where the last term is evaluated only on its indicated class. On the last branch this follows from $U(4m+1)=U(m)$, and the other branches take one real odd step. For the indicator of ever visiting a specified nonperiodic positive odd $a$, the only nonzero defect is $d(a)=-1$. The two exceptions in (3) are thus a negative point mass at $u=(a+1)/2$ and a positive one at $u=2a+1$. This explicitly locates the effect of the finite low edge which separates the common visit-to-five example from an everywhere invariant basin mark.

[PermutationReset.lean](PermutationReset.lean) compiled locally with Lean 4.36.0 and Std, warning-as-error. Its four printed roots give both inverse identities for the historical permutation, the full factorization into the actual odd map using a recursive odd part, the three forced even sites from $21\bmod32$, and the branch label relation for arbitrary exactly invariant marks. Their only printed axioms are propext and Quot.sound. [check_crossing_and_reset.py](check_crossing_and_reset.py) additionally checks 20,000 physical input identities, all 625 indicated safe odd inputs there, and (3) on 3,600 marked permutation edges using the actual visit-to-five mark.

**OPEN.** Both factors of (1) are explicit on ordinary integers. The permutation can expand for arbitrarily long finite intervals between resets: $2^k$ makes $k$ consecutive multiplications by $3/2$. These starting values occur as genuine reset targets whenever $2^k$ is $0$ or $1$ modulo three (in particular every even $k$): choose $z=(2^{k+1}-1)2^j\equiv2\bmod3$ with $j=0$ or $1$. Thus the strict contraction at a reset does not force a uniform bound on the size of its ensuing excursion. The excluded-input visit theorem needed to rule out the $S$ sector, and a stronger result to control paths with infinitely many actual resets, remain open. The primary source does not claim them. Paper 168 had already identified the two safe branches within its real survivor map. The earlier permutation-column theorem supplies the classical interpretation and gate-cycle balance. The one-edge reset, localized signed finite-edge correction and exponential implication for the explicit $21\bmod32$ survivor give the particular deductions here.
