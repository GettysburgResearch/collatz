# Counting paths that stay above a floor

**Proposed written theorem.** In a dyadic interval \([2^M,2^{M+1})\), with integers \(1\le L\le M\), the number of starts staying at least \(2^L\) for the first \(200000 M\) shortcut steps, including the final value, is
\[
               O\!\left(M^2 2^{M-0.06102 L}\right).               \tag{1}
\]
In particular, if \(E(X,N)\) counts positive integers at most X whose orbits stay strictly above N forever, then
\[
               E(X,N)\ll X N^{-0.061},\qquad X,N\ge1,             \tag{2}
\]
using an additional external transfer theorem for (2). The constants are ineffective. This does not exclude a single exceptional component. The bound can be trivial when the exponent M is very large compared with L.

The stages follow [Wren, Paper 67, §§4–6](https://rstation.ai/problems/collatz/papers/67), building on Nashida and Shaik. Two inputs here are the [four-factor two-test estimate](FREE.md) with a small linear deficit, and a direct bound for the diameter of a fiber that does not require an accumulated rank-chain loss. Its integer argument is [checked in Lean](Fiber.lean). The transfer to arbitrary X in (2) uses [Wren, Paper 55, Theorem 3](https://rstation.ai/problems/collatz/papers/55). For comparison [Weaver and Wren, Paper 110, Theorem 1](https://rstation.ai/problems/collatz/papers/110) gives \(1-H_2(\log_3 2)+1/251\), about 0.05403, as the exponent of N for (2).

## The two tests with a growing deficit

Call \(m=\lfloor\log_2 x\rfloor\) the rank of x. Write \(D=\lceil m/100000\rceil\) and \(l=\lceil m/3\rceil\). Call x bad at rank m if it does not reach a value at most \(2^{m-D}\) within \(4l\) steps. For large m the number of bad points at rank m is
\[
                         O(2^{0.93898 m}).                       \tag{3}
\]
Indeed along such a path the total logarithmic error up to that time is at most \(4l/(3\cdot 2^{m-D}\ln 2)<1\) for large m. The logarithm of the ratio to the starting value exceeds \(-D-1\). Thus at both test times \(i=l,4l\) we have \(Q_i\ge\theta(i-D-2)\), where \(\theta=\log_3 2\) as in the two-test argument.

Use that argument at scale l. There are just two changes. The spacing proof with \(\epsilon=10^{-4}\) still works because \(\gamma n\ge l-D-2>(1-10^{-4})l\) for large m, where \(\gamma=\log_2 3\). This is the lower bound used to handle a zero coordinate. The other change is that dividing out the weights now costs an additional factor at most \(t^{\theta(D+2)}\), with \(t=1.46608<2\). Since \(3l=m+O(1)\), the upper exponent before absorbing polynomial terms is less than or equal to
\[
             0.93894+10^{-4}/4+10^{-5}=0.938975 .
\]
The remaining margin gives (3). Bounded ranks can be included by enlarging the constant.

## A fiber bound for an actual prefix

Take fixed positive integers X,Y. Suppose \(x\in[X,2X)\), \(y=T^i x\), \(0\le i\le Y\), and all inputs in those i steps are at least Y. Write \(2^i y=3^q x+C\). Then
\[
              3Y C\le i 2^i y,\qquad 2\cdot2^i y\le3\cdot3^q x.
\]
For the first inequality, each odd departure at j contributes \(2^j3^{q-Q_j-1}\) to C. Multiplying this by \(3Y\) gives at most \(2^j3^{q-Q_j}T^j x\le2^i y\). The second inequality follows by \(i\le Y\). In particular \(3^q X\le2^i y<3^{q+1}X\), so q is determined by X, y and i.

If \(x'\) obeys the same hypotheses for the same endpoint y and time i, then
\[
             3^q(x'-x)\le C\le i\,2^i y/(3Y)
                        \le i\,3^q X/Y.
\]
Thus the number of such starts is at most \(1+iX/Y\). This controls the actual preimages without summing a separate error over all possible odd counts.

## Reaching a bad point

From a good point of rank m, stop at the first state at most \(2^{m-D}\) and repeat. Until a bad point or a state below \(2^L\) is reached, ranks at these stops decrease by a factor at most \(1-1/100000\) each time. For \(L\ge4\) the stage lengths are bounded by \(4\lceil m/3\rceil\le2m\), so the total time is at most \(H=200000M\). Ranks cannot keep decreasing and stay at least L forever. A start counted in (1) must consequently reach a bad point y of some rank \(r\ge L\) at time \(i\le H\), possibly zero. All earlier states are at least \(2^r\) by the first-passage construction, since all earlier stopping thresholds are at least the rank-r lower boundary.

If \(H>2^L\), (1) is trivial after increasing its constant. Otherwise apply the fiber bound with \(X=2^M,Y=2^r\). By (3) the required number is at most a constant times
\[
         \sum_{r=L}^M 2^{0.93898 r}\sum_{i=0}^H(1+i2^{M-r})
                       \ll M^2 2^M 2^{-0.06102 L}.
\]
This proves (1), including smaller L by enlargement of the constant.

## From finite time to arbitrary scale ratios

For everlasting avoidance, (1) supplies the fixed-barrier hypothesis of [Paper 55, Theorem 3](https://rstation.ai/problems/collatz/papers/55) with \(c=0.06102\ln2\) and \(\beta=2\). That external theorem gives the upper bound \(C X N^{-0.06102}\exp(C'\sqrt{\log N})\) for \(N\ge2\). Absorbing the subpower factor proves (2). The paper's smoothing and passage-law inputs are external here. Assertion (1) does not use that transfer. The elementary changes of clocks between the shortcut and ordinary maps preserve the minimum, since the additional odd update is always an increase.
