# Relative estimates for actual first hits of 1

**PROPOSED, SOURCE-QUALIFIED.** Use the usual shortcut and the incoming local estimates of [Tilt](TILT.md) under its written inputs. Take $11/20,L=2$. Write $p$ for the density of integers reaching 1, $c=\log(2/\sqrt3)$, $K_t(j)=2^{-t}\binom tj$ and
$$
          u_{t,j}=\sum_{x:\ \tau(x)=t,\ Q_t(x)=j}1/x .
$$
For every fixed $0<\eta<1/2$,
$$
  \boxed{\displaystyle
     \frac{u_{t,j}}{K_t(j)}=cp+o(1)
                  \quad(-t^{1-\eta}\le j-t/2\le0).}             \tag{1}
$$
On the opposite side $0\le j-t/2\le t^{1-\eta}$ the same argument gives the lower bound $cp-o(1)$. This extends the balanced residue limit of [PR 248, Bridge][bridge] to a range of early arrivals whose normalizing probabilities are much smaller than the additive errors of the heat recurrence.

## 1. The sign of the shift matters

For $t\ge2$ there is an exact factorization
$$
          u_{t,j}=\sum_{y\in\mathcal B}H_{t-s,j-k}(y),
          \qquad s=\tau(y),\quad k=Q_s(y),                       \tag{2}
$$
with zero for negative indices. Indeed a successful start above 2 has one last record at y above 2, all states until then exceed 2, and the remaining path is deterministic. Conversely any incoming record to this y realizes that last record. Crucially,
$$
                       k-s/2\ge s/20-O(1).
$$
The first record from y lands at 1 or 2 and hence $\sigma(y)\ge s-1$. Through date $\max(0,s-2)$ the odd fraction is at least $11/20$ whenever that date is positive. This proves the claim even if the score recovers many laps after first arrival.

For fixed y the ratio $K_{t-s}(j-k)/K_t(j)$ tends to one uniformly throughout $|j-t/2|\le t^{1-\eta}$ by the binomial ratios. Apply Tilt with a slightly smaller exponent and take finite lower sums in (2). Flux (2) proves the lower bound on both sides.

## 2. Dominating the early side

Put $d=t/2-j\ge0$. Choose $0<\zeta<\eta$ and split (2) at $s=t^{1-\zeta}$. For smaller s, Tilt gives an upper bound $C K_{t-s}(j-k)/y$ per y, with any fixed exponent less than $\zeta$. The ratio of this binomial weight to $K_t(j)$ is uniformly bounded. Indeed the new deviation to the left is $d+k-s/2\ge d$ except for bounded s. At fixed nonnegative deviation D the exponent $l I(1/2-D/l)$ decreases as l increases by convexity of I and $I(1/2)=0$, and increases in D. The Stirling prefactors are comparable, since the grades are in the interior and $t-s\sim t$. Bounded s use the preceding binomial ratios. Thus Flux (3) gives a summable majorant.

For larger s the incoming record has deviation at least $t^{1-\zeta}/40$. Every launch counted has $x\le2^t$ by the affine identity of the first arrival. On each octave through t apply [Concentration (1)](CONCENTRATION.md). The harmonic weight on that octave is bounded by the corresponding ordinary probability. The total contribution is $O(t\exp(-c_1 t^{1-2\zeta}))$, negligible relative to $K_t(j)\ge t^{-1/2}\exp(-C t^{1-2\eta})$ by Stirling, adjusting C. This proves (1).

In purely arithmetic terms one may replace $u_{t,j}/K_t(j)$ in (1) by
$$
       \frac{3^j}{\binom tj}
            \sum_{\substack{|w|=t,\ |w|_1=j,\ w_{t-2}=w_{t-1}=0\\
                  D(w)=2^t\bmod 3^j}}
                   \frac1{1-D(w)/2^t},\qquad
       D(w)=\sum_{r=1}^j2^{i_r}3^{j-r}.
$$
Here the ones occur at $0\le i_1<\cdots<i_j<t$. This is the affine first-hit identity as in Bridge §2. The unknown density remains in (1). [A different sum](FIVE.md) drops the endpoint constraint, fixes a linear bias and uses a zero lower-limit test.

[bridge]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/signed/BRIDGE.md
