# Keeping a multiplier at a prescribed native first passage

**PROPOSED, source-qualified written theorem.** Let \(T\) be the positive shortcut map, \(a_t(n)\) its odd count before time \(t\), and \(\mathcal C(n)\) the ordinary orbit component. Let \(q\) be uniform among ordinary integers in \((Q,2Q]\). Write \(L=\lfloor\log_2 Q\rfloor\), take \(1\le t_0\le L/4\), \(h=\lfloor L/4\rfloor\), and let \(p\ge1\) be an odd integer. Suppose a selector \(\sigma(q)\le t_0\) meets this condition: for each \(t\le t_0\) and class \(r\bmod 2^t\), the values \(q=2^t m+r\) selected at \(t\) form one integer interval in \(m\), possibly empty. Any parity stopping time meets it. So does the first native visit \(T^t(q)\le X\) with a default at time \(t_0\), for an arbitrary fixed \(X\), since all the inequalities on that word are linear monotone bounds on \(q\). At the default clock exclude the inequality involving \(T^{t_0}(q)\), so that the remaining constraints give one interval.

Except on a proportion
\[
 O\!\left(\sqrt{\frac{t_0+1+\log(2p)+\log(2L)}L}
           +L^{-2}+2^{t_0+h}/Q\right),                                \tag{1}
\]
there is \(j\le h\) such that
\[
              T^{\sigma+j}(pq)=T^j\!\big(p\,T^\sigma(q)\big).
\]
The bound is uniform in the odd multiplier and selector. In contrast with a balanced-grade selector, this allows the actual landing used in a one-arm first-passage comparison to be chosen in advance. The comparison with an arbitrary initial grade difference is the ingredient from PR146. B's deterministic-block observation led independently to the same general-level estimate. [PR146, growing-gap theorem (1), including an initial grade](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md) · [B's balanced product descent and finite arithmetic checks](../explorer_b/PRODUCT_ORBIT_DESCENT.md)

## Proof

On a fixed native parity prefix write \(T^t(n)=2^{-t}3^{a_t(n)}n+E_t(n)\) with \(E_t\ge0\). In a Haar binary lift, \(q,pq\) separately have unbiased independent parity bits in time. The difference \(D_t=a_t(pq)-a_t(q)\) is a martingale: conditioned on the low \(t\) bits of \(q\), the two next parities are each fair because the two free slopes are odd. The conditional variance of a difference increment is at most one, so Doob's inequality gives \(\mathbb E\max_{t\le t_0}|D_t|\le 2\sqrt{t_0}\). This maximal inequality also bounds a selector depending on leading digits. In the actual octave the bounded prefix statistic is a sum on full binary periods plus endpoints; equivalently, each binary class modulo \(2^{t_0}\) has mass at most \((1+2^{t_0}/Q)2^{-t_0}\).

The recurrence \(E_{t+1}=(3^v E_t+v)/2\) for the next parity \(v\) gives a bounded marginal \(\mathbb E\sqrt{E_t}\) since \((1+\sqrt3)/(2\sqrt2)<1\). A union bound makes either marginal exceed \(L^6\) before \(t_0\) on at most \(O(L^{-2})\) of starts. These discarded histories are also determined by \(t_0\) low bits.

Fix a surviving selected interval at time \(t\). The two positive arms \(x=pT^t(q)\), \(y=T^t(pq)\) have slopes \(p3^{a_t(q)}\) and \(p3^{a_t(pq)}\) as functions of \(m\). Thus, orienting them in increasing slope order, they are exactly \(u,3^d u+D\) with \(d=|D_t|\), an odd affine slope in the base \(u\), and
\[
 |D|/3^d\le(p+1)L^6 .
\]
The last estimate uses the offset formulas for both arms, with either orientation. The PR146 Haar-prefix estimate makes the failed proportion of residues of \(u\bmod2^h\) at most \(C(1+d+\sqrt{\log(2+(p+1)L^6)})/\sqrt h\). Since \(u\) is odd-affine in \(m\), actual consecutive \(m\)'s visit each residue once per complete period. Each selected interval has at most \(2^h\) terms beyond the integer number of full periods. The histories at a fixed time number at most \(2^t\); summing over \(t\le t_0\) costs at most \(2^{t_0+h+1}/Q\) in ordinary proportion. A bound on \(E_t\) at the selected time suffices in this step. Charge all times with large offsets by the full-prefix estimate above, without conditioning later free digits on their absence. Average \(d\) using the maximal martingale bound. This proves (1).

For \(t_0=\lfloor\epsilon L\rfloor\) with \(0<\epsilon<1/4\) fixed, take \(X=Q\exp(-\nu t_0/2)\) where \(\nu=\log2-\tfrac12\log3>0\). With probability \(1-O(e^{-c t_0})\) the first passage through \(X\) occurs by \(t_0\) for sufficiently large \(Q\). Indeed the binomial count \(a_{t_0}(q)\) is at most \((1/2+\nu/(4\log3))t_0\) except with exponentially small probability, and the departed states are at least \(Q2^{-t_0}\). Their cumulative logarithmic affine correction is \(O(t_0 2^{t_0}/Q)\), so the time-\(t_0\) state is below \(X\) by a factor absorbing the initial octave width. The native landing is in \((X/2,X]\). For \(\log p=o(L)\) this gives simultaneous physical transport of the entire ordered pair \((\mathcal C(pq),\mathcal C(q))\) at the *prespecified* macroscopic height, losing \(O(\sqrt\epsilon)+o(1)\). A vanishing \(\epsilon\) with \(t_0\to\infty\) is also allowed in (1).

## Limit of this estimate for a full factor erasure

A single landing preserves the partner law up to (1), and the one-arm landing distribution can be handled separately with ordinary first-passage inputs. Repeated absolute union bounds do not give vanishing total error all the way down. Reductions by fractions \(\epsilon_j\) of log height require \(\sum_j\epsilon_j=\infty\) to drive its ratio to zero when the individual reductions are bounded away from one. Their current per-stage error budgets are of order \(\sqrt{\epsilon_j}\). Nor does an absolute one-stage error transfer automatically to the inverse law conditioned on a particular rare root. The supplied-state problem at that terminal root remains.
