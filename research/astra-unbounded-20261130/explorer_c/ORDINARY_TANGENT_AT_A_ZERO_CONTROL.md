# Ordinary colors near a zero control and all recurrent rational controls

PR222 derived the progression-uniform cyclic tangent comparison for both integer and ternary rational offsets, and the exact ordinary-root value for a zero control. A separate earlier pass applied the nonzero-channel comparison to dyadic and denominator-three persistent boundaries themselves. The compatible-chart formulation combines those results; the explicit interlaced family below also gives its physical count of changes. [PR222 rational-root tangents](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/arithmetic/RATIONAL_ROOT_TANGENTS.md) · [Earlier complete period-36 census and rational-escape consequence](https://github.com/GettysburgResearch/collatz/blob/79051a1af320d1a81721fac334bc94061f13a171/research/astra-second-pursuit-20261129/a/RATIONAL_PERSISTENT_BOUNDARIES.md).

Let \(f\) be a binary invariant of the shortcut on positive ordinary integers. Suppose \(A>0\) is an integer, and at all sufficiently large dates \(m\) in some arithmetic progression, \(f(2^m A+c_*)=L\) for a fixed integral control \(c_*\) whose signed trajectory reaches a nonzero cycle. In particular this holds for either side of a persistent dyadic endpoint that does not coincide with the endpoint itself, with \(c_*=-1\) or \(+1\) and \(f(A)\ne L\). The same conclusion below applies at every denominator-three persistent cut. Write \(R=f(A)\).

For any fixed integers \(k,v\), consider
\[
                            x_n=2^{n+k}3^v A+b                          \tag{1}
\]
with \(b\in\mathbb Z[1/6]\), retaining the dates when it is an ordinary integer. If this occurs arbitrarily late, it occurs on a periodic set of late dates and \(b\) is binary integral. The numbers \(x_n\) on those dates are eventually positive.

* If \(b\) reaches any nonzero rational cycle, then \(f(x_n)=L\) outside a set of **relative upper Banach density zero** in the retained dates, meaning a vanishing maximal proportion in long intervals of those dates. Each fixed admissible residue progression has at most \(O(K/\sqrt{\log(2+K)})\) exceptional dates in every \(K\)-term interval, with constants depending on the fixed data. The target cycle may differ from the reference cycle in degree, duration, sign and phase.
* If \(b\) reaches zero and has reduced denominator \(3^r\), then at every sufficiently late retained date
\[
                              f(x_n)=f(3^{v+r}A).                       \tag{2}
\]
In particular the argument on the right is itself a positive ordinary integer. The statement includes \(b=0,r=0\).
* Fix any accumulation value \(z_3\) of \(2^n A\) in \(\mathbb Z_3\). One sequence \(n_i\to\infty\) with \(2^{n_i}A\to z_3\) realizes these labels simultaneously for **all** charts (1) of either type that are compatible with this particular \(z_3\), meaning \(2^k3^v z_3+b\in\mathbb Z_3\) and \(b\in\mathbb Z_2\). Under the additional hypothesis that all their rational controls are eventually periodic, this specifies the whole limit. No recurrence is required of any control outside the two stated types in the unconditional theorem.

In particular, for \(3\nmid A\) and \(R\ne L\), for all sufficiently large \(D\) there are arbitrarily large ordinary intervals of length \(D\) containing at least \(\log_2 D-O(1)\) transitions of \(f\). This is forced by a prescribed interlacing of explicit rationally controlled sites near \(2^n A/3\), with positive ordinary arguments on every side.

## Comparing a cyclic control with a separately timed reference

Finiteness of the possible denominator in (1) gives the periodic integrality assertion. At a retained date the first \(n+k\) branches of \(x_n\) agree with those of \(b\), for all large \(n\), since their binary difference has valuation \(n+k+v_2(A)\). Therefore the ordinary state at that clock equals
\[
                         3^{v+Q_{n+k}(b)}A+T^{n+k}(b).                 \tag{3}
\]
The corresponding state of the reference at date \(m\) has the same form with \(k=v=0\) and \(b=c_*\). For a cyclic \(b\), refine each retained progression so that its cyclic phase and the reference phase on a chosen reference progression are fixed. Let the odd increments per candidate and reference periods be \(B,B_*>0\). Subdivide the candidate progression into \(B_*\) residue subclasses. On each subclass, one candidate stride of \(B_*\) periods is balanced against a reference stride of \(B\) periods. Thus the odd exponents in (3) and the reindexed reference increase at the common rate \(E=BB_*\). Initial exponents can be taken nonnegative since both counts tend to infinity. Ordering by the initial exponent, the two positive terminals are \(X_j,3^dX_j+C\), \(d\ge0,C\in\mathbb Z\), where
\[
                             X_j=A3^{b_0+Ej}+u
\]
and \(u\) is the corresponding fixed recurrent phase. Here \(u\) is an integer: only a power of three occurs in the control's denominator, and the recurrent nonzero phase has taken sufficiently many odd steps to clear it. The reference color is \(L\) at every one of its independently reindexed dates. No assertion that two unmatched clocks have the same odd count is needed.

On each of the two parities of \(j\), \(X_j\) runs uniformly through its binary coset to every fixed depth. The depth of that coset is \(v_2(A)+v_2(3^{2E}-1)\), by the order-of-powers calculation in the rational cut proof. At clock \(t\) the finite counted-fusion event for the affine row is a condition modulo \(2^t\). The binary Haar probability of failure is \(O_{d,C}(1/\sqrt{t+1})\), by the scalar tail estimate. Its relative density on our fixed coset is at most its full Haar measure times the coset's index. Choose \(t=\lfloor\log_2 K\rfloor\); the period on the coset divides \(2^t\le K\), and counts on arbitrary exponent intervals of length \(K\) cost at most a factor two over the residue proportion. Every successful residue gives actual positive merger and the reference color. The finite prefix exceptions in \(n\) and the finitely many progression refinements preserve the bound. [Weaver 124/v1, Lemma 2 and cited scalar input](https://rstation.ai/problems/collatz/papers/124/v1) · [Balanced ordinary rows](RATIONAL_PERSISTENT_CUTS_FORCE_RATIONAL_ESCAPE.md).

The only reduced-denominator-\(3^r\) controls reaching zero have exactly \(r\) odd departures before first entry there. Each odd move cancels exactly one factor of three while the denominator exceeds one. Upon becoming integral the control must already be zero: both the strictly positive and strictly negative integers are forward invariant. On padding by all-even zero steps, (3) gives (2). For the simultaneous assertion, exhaust the admissible controls countably and prescribe the ternary congruence \(2^n A\equiv z_3\bmod3^i\). Each finite congruence is attained on a nonempty periodic progression. Finitely many exceptional sets of relative upper Banach density zero cannot cover that progression, since it has positive relative density in each compatible integrality progression. Choose successively larger dates realizing all the requirements to level \(i\). If desired take a further diagonal subsequence so the otherwise unspecified colors have limits too. [Earlier definition of ordinary solenoid charts](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/wild/ORDINARY_SOLENOID_INTERFACES.md).

## The denominator-three case and explicit interlacing

Write the persistent denominator-three bracket center, after a finite rescaling, as \(A/3\), \(3\nmid A\). The lower control is \(-1/3\) or \(-2/3\) and its positive bracket has color \(f(A)\) at all large dates. On the progression with upper control \(1/3\), the upper color \(L\) is opposite. If those dates are \(2j+1\), then (3) for this upper control gives the terminal \(3^j A+1\). It is exactly the state of \(2^{2j} A+1\) after \(2j\) steps. If the dates are \(2j\), the terminal is \(3^j A+2\), exactly the state of \(2^{2j-1} A+1\) after \(2j-1\) steps. Thus the required nonzero cyclic integral reference is \(c_*=1\) on one of the two parities. This argument retains which side of the actual cut has which color.

For the interlacing choose large \(n\) with \(2^n A\equiv1\bmod3\). In \((2^n A-w)/3\), choose the ordered \(w\)-values
\[
                   4^j,\qquad 10\cdot4^{j-1},\qquad 4^{j+1}
                   \qquad(1\le j\le s).
\]
Every one is \(1\bmod3\). The two flanking controls are dyadic multiples of \(-1/3\), hence reach zero with one odd departure and have output color \(R=f(A)\). The middle control is a dyadic multiple of \(-5/3\), whose first raw step is \(-2\), in the fixed-point basin of \(-1\). It has color \(L\) simultaneously at all \(s\) middle sites for arbitrarily large \(n\), by the already proved relative density statement. The \(2s+1\) ordered positions therefore alternate between \(R\) and \(L\), in an interval of span \((4^{s+1}-4)/3\). Enlarging to the requested length yields the asserted number of transitions. No estimate uniform over the middle-site list is needed for this limsup conclusion.

Both recurrent critical sides and the zero-control exception are compatible with a full **formal** signed coloring: assign a special color to the zero-reaching rational controls, the opposite color to every nonzero cyclic control, and preserve it along their exact signed component. For an actual positive cusp formula (2) keeps the additional ordinary source-dependent values at ternary scales, which such a binary reference by itself does not supply. The argument gives neither a cusp in the standard graph nor a contradiction to its occurrence. For example the single zero control at slopes \(v\ge0\) can keep its exceptional color while ordinary neighbors at every fixed offset in a recurrent signed basin take the background.
