# A finite rational array with an approximate multiplication law

**Proposed written theorem.** This is a simpler application of the rational-grid method of [FRACTIONAL](FRACTIONAL.md). It avoids the count-marked translation input of [CLOCK](CLOCK.md). The finite dynamical comparison uses only the elementary counted merger estimate [PR 231, PAIR][pair]. Identification of the distribution uses the stationary density of [PR 229, DENSITY][density]. We do not prove the required positivity of the limiting correlations.

## 1. A finite signal for the first odd hitting time

Let \(Sx=(3x+1)/2^{v_2(3x+1)}\) on positive odd rationals of trit-power denominator. Put \(Q=3^m\). Sample n uniformly among the Q odd integers in \((0,2Q)\). For any odd n, use \([n]\) for the representative modulo \(2Q\) in this interval. Define the finite array
\[
                     U_m(n)=S^m([n]/Q).
\]
Its values are positive odd integers. Equivalently start with \(a_m=[n]\) and successively put
\[
                a_{i-1}=\operatorname{oddpart}(a_i+3^{i-1})
                             \qquad(i=m,m-1,\ldots,1).
\]
Then \(U_m(n)=a_0\). This is immediate by representing the state as \(a_i/3^i\), without first cancelling common factors.

Write p for the real stationary density and \(P=\sum_{y>0\text{ odd}}p(y)\) as in [FRACTIONAL](FRACTIONAL.md). We have
\[
 \begin{aligned}
 \Pr\big(U_m(3^j n)\ne S^j U_m(n)\big)&\ll (1+j)/\sqrt m
                                      &&(j\ge0),                    \\
 \sum_{y>0\text{ odd}}
       |\Pr(U_m(n)=y)-p(y)/P|&\longrightarrow0.                    \tag{1}
 \end{aligned}
\]
Thus for any fixed odd y and any \(J_m\to\infty\) with \(J_m=o(\sqrt m)\),
\[
 \lim_m \Pr(U_m(n)=y,\ U_m(3^{J_m}n)=1)=
   \begin{cases}
         p(y)/P & y\text{ reaches }1,\\
         0      & \text{otherwise}.
   \end{cases}                                                    \tag{2}
\]
For example take \(J_m=\lfloor m^{1/4}\rfloor\). A weighted finite version gives the exact first odd hitting time \(J_y\), including \(J_1=0\) and \(J_y=\infty\) on failure. With \(2^{-\infty}=0\),
\[
 \boxed{\quad
   \sum_{j=0}^{m}2^{-j-1}
        \Pr(U_m(n)=y,\ U_m(3^j n)=1)
        = 2^{-J_y}\Pr(U_m(n)=y) + O(m^{-1/2}).
      \quad}                                                      \tag{3}
\]
The error is absolute and uniform in y. Indeed the first line of (1) allows testing whether the shifted target is 1. The resulting weights count the sum over \(j\ge J_y\), since \(S1=1\). Their omitted tail is at most \(2^{-m-1}\).

## 2. The multiplication laws

For the first line of (1), write \(x=n/Q\), \(x'=[3^j n]/Q=3^j x-2a\), where \(0\le a<3^j\). It suffices to consider \(j\le\sqrt m\) for large m. Partition into the intervals of constant a, each containing at least \(Q/3^j-1\) odd inputs. The first \(t=\lfloor m/2\rfloor\) binary digits of x on such an interval have probability at most twice the odd Haar probability for any event, by counting full periods and one remainder and using that Q is odd. Simultaneous equality of states and adjusted counts through t is a test of these digits alone. Indeed at equal adjusted counts the coefficients of x in the two affine formulas agree. Start the counts at 0 for x and j for \(x'\).

By [PAIR (1)][pair] the chance of no such merger by t is \(O((1+j)/\sqrt m)\) since \(2a/3^j\le2\). Conditioning Haar on its first parity being odd costs at most two. After merger the states move together. The count from x is j ahead of the one from \(x'\). Both have made fewer than m odd departures, so the next odd states after the m-th odd departure satisfy \(S^m x'=S^j(S^m x)\). This proves the first assertion.

We also need the map
\[
            R(t)=2t+1\pmod{2},\qquad 0\le t<2,
\]
using the representative in \([0,2)\). It permutes our grid of odd fractions because doubling permutes the residues modulo Q. Write \(V_m(t)=S^m t\) on this grid. Then
\[
                    \Pr(V_m(Rx)\ne V_m(x))\ll m^{-1/2}.            \tag{4}
\]
Indeed \(Rx=2x+b\) with \(b\in\{1,-1,-3\}\) on three intervals of fixed positive lengths. Its first step is odd and gives \(T(Rx)=3x+(3b+1)/2\). Use [PAIR (1)][pair] as before with adjusted counts 0 and 1. The common state is now reached at two possibly different shortcut dates with identical numbers of odd departures, both below m. This proves (4).

## 3. Removing the grid weight

The exact grid law [FRACTIONAL (5)](FRACTIONAL.md) says that for every test \(|f|\le1\) on the odd integers,
\[
   \frac{1}{PQ}\sum_{n>0\text{ odd}} p(n/Q)f(S^m(n/Q))
           =\frac1P \sum_{y>0\text{ odd}}p(y)f(y).
\]
Use the periodic array \(U_m(n)\) in place of \(S^m(n/Q)\). This costs \(O(m^{-1/2})\) uniformly in f. Indeed for the lift by \(2i\) on the rational axis the merger bound at initial gap zero costs \(O((1+i^{1/4})/\sqrt m)\), and the density envelope \(O((1+i)^{-2})\) is summable against this bound.

Thus the weighted grid mean of \(f(V_m(x))\) with weight
\[
                        a(x)=P^{-1}\sum_{i\ge0}p(x+2i)
\]
has the required limiting law. The function a is bounded and Riemann integrable on \([0,2]\) by uniform convergence and the stated density properties. Its integral with normalized Lebesgue measure is one, either from the grid identity at \(f=1\) or by direct integration with \(P=1/2\).

By grid permutation and (4), any fixed average \(a_b(x)=b^{-1}\sum_{j<b}a(R^jx)\) gives the same limiting law, with uniform extra error \(O(b/\sqrt m)\). These functions are Riemann integrable for fixed b. The map R is conjugate by translation to doubling on the length-two circle. Hence \(a_b\to1\) in \(L^1\) for normalized Lebesgue measure. For instance this follows first in \(L^2\) for each nonconstant Fourier character by orthogonality, then by trigonometric approximation for the bounded function a. Taking first the grid limit and then the limit in b removes the weight with vanishing error uniform over all f. This proves the second line of (1) by duality.

## 4. Scope

The finite array test is compatible with nonconstant labels of finite defect. Indeed the merger proof of the first line of (1) uses the actual odd count through the rational part of a trajectory. In (3) a failure would give an upper bound on the correlation that tends to zero, and the estimate supplies no positive lower bound. The first-line error in (1) becomes uninformative well before \(j=m\), where the argument \([3^j n]\) is always Q. Substituting that final index directly would therefore be invalid.

[density]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md
[pair]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/PAIR.md
