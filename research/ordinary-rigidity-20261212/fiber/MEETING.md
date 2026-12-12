# Many grade levels merge beyond the diffusive range

**Proposed bound with a scalar synchronization input.** Let x be an odd Haar binary integer. Use shortcut dynamics T and odd counts \(Q_i\) as in [DENSITY](DENSITY.md), with an arm \(y=3^u x+c\) starting at effective grade u. At date m the arm is joined to x if
\[
                   T^m y=T^m x,\qquad u+Q_m(y)=Q_m(x).
\]
This event uses only the m low bits of x. At each level \(2\le u\le D\) test the \(3^{u-2}\) arms
\[
                y=3^u x+6b+2,\qquad 0\le b<3^{u-2}.
\]
They are odd units at ordinary odd positive lifts, with offsets at most \(3^u\). Call the score the sum over these levels of the fraction of arms joined at m. There are absolute positive \(c,C,c_0\) such that, for large m and
\(2\le D\le c_0\sqrt{m\log m}\),
\[
           \Pr(\text{score}\ge (D-1)/2)\ge c\exp(-CD^2/m).          \tag{1}
\]

The argument uses only a pair of extreme levels to pay for a rare event. It does not require quantitative convergence to a system of coalescing Brownian motions. The ingredients on holding times, resonance and delay are related to [PR212, coalescing grade paths](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md). The scalar translation bound used below is an external research input.

## Time to zero of the extreme gap

Compare x with \(3^D x\). Both start odd, so after the first date the grade difference is D and the common unread binary tail is still Haar. Stop at the first effective grade equality, called a resonance. At a date with current gap \(d>0\), given the bits already used, the lower state X is Haar and the other is \(3^dX+h\) for some fixed integer h. This follows by writing the states as affine functions of the unread tail, with ordinary intercepts and odd coefficients. Any r consecutive equal parities at the next r departures are equivalent to equality of these states modulo \(2^r\), by the parity word bijection. The conditional probability is at most
\[
                       \min(1,2^{v(d)-r}),\qquad
                       v(d)=v_2(3^d-1).
\]
Thus the wait W through the next mixed departure inclusive has conditional mean at most \(v(d)+2\) and second moment \(O((1+v(d))^2)\). Given the past just before a departure, whether it is mixed is determined, since the two odd coefficients give the same parity flip when the next bit changes. On a mixed departure the still fresh bit chooses the sign of the grade change fairly. Thus, in mixed time, the gap is a simple random walk killed at zero. Complete it after zero with fresh fair signs and give the completed steps zero physical waits. Extend \(v\) to absolute values, putting \(v(0)=0\).

For \(n=\lfloor c_1m\rfloor\) mixed steps, with \(c_1>0\) an absolute sufficiently small constant, the total of these waits exceeds \(m/3\) with probability \(O(m^{-1/2}\log^2 m)\). Here are details. The difference between their sum and the sum of conditional means has variance \(O(n\log^2 m)\), since throughout the completed walk \(|d|\le D+n\), and at nonzero d we have \(v(d)=1\) for odd d and \(v(d)=2+v_2(d)\) for even d. The variance bound uses the martingale differences at successive mixed times. Split the completed walk into blocks of length \(l=\lfloor\sqrt m\rfloor\), allowing a last incomplete block. From any starting position in range the expected sum of v on each such block is \(O(l+\sqrt l\log m)=O(l)\). Indeed
\[
 \Pr(d_t\equiv0\bmod 2^k)\ll 2^{-k}+(1+t)^{-1/2}
\]
uniformly in the initial position, by the maximal atom and unimodality of the step-two binomial mass function (on the accessible lattice the period is \(2^{k-1}\)). Sum this up to \(k=O(\log m)\) and through the block. Each block sum is \(O(l\log m)\) deterministically. Subtract the conditional expectation given the past at the beginning of each block. The resulting sum has variance \(O((1+n/l)l^2\log^2 m)\). Chebyshev at a fixed multiple of n, and then a sufficiently small choice of \(c_1\) in the mean bound, prove the assertion.

By the binomial lower estimate the completed walk started at D has probability at least \(c_2\exp(-C_2 D^2/m)\) of being at or below zero at step n. For instance sum the admissible endpoints between \(-\sqrt n\) and zero and use Stirling, since \(D=o(n)\) in the stated range. Such a path has hit zero. Except for the wait error it has a physical resonance by \(m/2\), including the first departure.

## A uniform delay estimate for each tested pair

For any two specified arms, allowing either extreme, the probability that they resonate by \(m/2\) but fail to join each other by m is
\[
              \ll \sqrt{(1+D+\log m)/m}+O(m^{-2}).                   \tag{2}
\]
If resonance occurs at zero in this odd sample, the first parities agree and we may restart the comparison at one. Otherwise every resonant prefix already includes the first parity. At that prefix a state is Haar in the unread tail and the other is its translate by an ordinary integer h. For one input \(y=3^u x+c\) write
\[
       T^j y=3^{Q_j(y)}2^{-j}y+E_j(y).
\]
The nonnegative real offset \(E_j\) is the sum of the rewards \(1/2\) at odd departures, multiplied in each case by the subsequent factors 1/2 or 3/2. The identity can be evaluated on any ordinary lift of the finite prefix. For each individual arm, the parities after the first are iid fair. Since
\(\rho=((1/2)^{1/2}+(3/2)^{1/2})/2<1\), the expected square roots of the slope and the offset are bounded uniformly in j. For the offset use subadditivity of the square root and the geometric series in \(\rho\). Thus except on an event of probability \(O(m^{-2})\) the two slopes and offsets through m are all at most \(m^8\). At resonance the common coefficient of x cancels, giving \(\log(2+|h|)\ll 1+D+\log m\). The resulting bound on h is measurable on the resonant prefix, so no future restriction is imposed when applying the next estimate.

For a Haar pair at displacement h the chance of failure of state and additional-count agreement within t steps is
\(O(\sqrt{\log(2+|h|)/(1+t)})\). This is the arbitrary-displacement counted estimate as used in [PR146](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md) and [PR212, equation (2)](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/ALL_SEMIPRIME_COMPONENTS.md). Use it on each retained prefix for the remaining time, proving (2).

## Ordering until the first resonance

On the event of extreme resonance by \(m/2\), every tested arm has by then resonated with at least one extreme. Otherwise its effective grade would remain strictly between them, since the pair differences change by at most one per date. Include equality of an initial level as an immediate resonance. For any particular arm, if it is still unjoined to x at m on this event, one of the three pairs among it and the two extremes has a delay counted in (2). The expected *fraction* of failed arms averaged equally over levels, multiplied by the extreme resonance indicator, is thus bounded by three times the right side of (2). Markov at \(1/2\) and the wait estimate give
\[
 \Pr(\text{score}\ge (D-1)/2)
 \ge c_2 e^{-C_2 D^2/m}
        -O\!\left(m^{-1/2}\log^2m+\sqrt{(1+D+\log m)/m}\right).
\]
Choose \(c_0\) so \(C_2c_0^2<1/8\). This gives (1). It is the weighted fraction that is controlled, without any union bound over the exponentially many tests.


[Score.lean](Score.lean) verifies the ordering argument and the three possible pair delays on the actual shortcut variables. It also proves the reciprocal weight lower bound for the joined subfamily when the score is at least half the number of levels. Its number of levels is D−1 in this note. The probability estimates are written arguments.
