# Which ordinary binary digits should be read first?

**PROPOSED, source-qualified.** This extends the fixed-set question in [PR 250, Trits §1](https://github.com/GettysburgResearch/collatz/blob/77770c51aa0875f45481c2a350d3e76b53db8bbe/research/tate-20261220/TRITS.md) to ordinary binary digits. That note uses this branch's ternary estimates. Here we use only the ordinary binary comparison [Bands (4)](BANDS.md), its [arithmetic inputs](FLIPS.md) and the full-band squared-error formula. The proof uses a rearrangement of the Brownian zero avoidance problem. This argument has no dependence on distributed matrix tests.

**Overlap with [PR 250, Optimal](https://github.com/GettysburgResearch/collatz/blob/57056632aa4c177ae13cbbe661d563364d2bb947/research/tate-20261220/OPTIMAL.md).** That parallel draft also starts from Bands and gives the same fixed-mask result, gap compression argument and finite comparison. Count this as one argument. We keep the explicit penalty (1) and allow a sublinear additional adaptive probe budget, including quantum probes. The finite calculation here uses a different implementation with direct conditioning for every mask through nine bits.

Let $F_n$ be a Boolean table on the n free bits of a uniform positive launch in $[2^n,2^{n+1})$ as in [Binary](BINARY.md), with limiting mean p and $V=p(1-p)$. This covers the shortcut test for visiting 5 by $5n$ steps, and the [encoded descent bit](../oracle/SIGNAL.md) on the **source** bits for even n. Write $A(t)=2\arcsin(\sqrt t)/\pi$.

**Claim.** Choose $s$ positions before seeing the values, with $s/n\to\rho$. With unrestricted processing the minimum limiting mean squared error is
$$
                      V[1-A(\rho)] .
$$
Showing the **most significant** s free positions attains this. The lower bound still holds with $o(n)$ additional expected classical or quantum bit probes to the hidden digits. Thus a prefix of ordinary binary digits from the **high** end plays the role of a prefix of the landing trits from the **low** end.

Moreover suppose $0<\rho<1$ and the shown set omits $\eta n+o(n)$ positions in the top s. Then the limiting inferior risk is at least
$$
                 V[1-A(\rho-\eta^2/\rho)].                      \tag{1}
$$
For positive variance, asymptotically optimal fixed sets therefore differ from the top s in $o(n)$ positions. This is necessary. It need not be sufficient, as [sparse holes](BANDS.md) illustrate. We do not optimize over fully adaptive choices of s positions.

## 1. Compressing disjoint intervals

Let W be standard Brownian motion, and let E be an open subset of $(0,1)$. Write $L=\int_E du/u$, possibly infinite. Then
$$
       \Pr(W\text{ avoids zero throughout }E)\le A(e^{-L}).      \tag{2}
$$
To see this, change time to $v=-\log u$. The process $Z_v=e^{v/2}W(e^{-v})$ is centered Gaussian with covariance $e^{-|v-w|/2}$. It is stationary, reversible and Markov by Gaussian conditioning. The absolute value process has these properties as well, by sign symmetry. For a finite family of intervals the avoidance probability from a given initial absolute value is nondecreasing in that value. Across a gap use that $|a x+bN|$ is stochastically increasing in $x\ge0$ for $a,b>0$ and a standard normal N, by differentiating its distribution function. On a required interval use the signed process started nonnegative and killed at zero. Two initial values with the same driving noise stay ordered since their difference decays by the positive exponential factor. This proves the assertion by composition.

Split the required intervals at a gap with endpoints v and w. By the Markov property and reversal the probability is $\mathbb E f(|Z_v|)g(|Z_w|)$ for two nondecreasing functions with values in $[0,1]$. This cannot exceed $\mathbb E f(|Z_v|)g(|Z_v|)$. Indeed for every pair of upper level sets the intersection probability is bounded by the smaller marginal, attained when the two variables coincide. Integrate over both levels. The last expectation is the avoidance probability with the gap deleted. Removing each gap in turn leaves a single interval of length L, with probability $A(e^{-L})$ by Brownian scaling and the reflection principle. Endpoint events have probability zero. Exhaust an arbitrary open set by finite collections of intervals to get (2).

## 2. From a varying digit set to a deterministic length

Along any subsequence, pass to a further one on which the empirical measure of hidden positions divided by n converges to $w(z)\,dz$, $0\le w\le1$, $\int w=1-\rho$. Here position zero is the least significant bit. Let S be the support of that measure, restricted to $(0,1)$, and write $\mu=1-(\log_2 3)/2$. Under the normalized nonconstant squared Walsh weights let D count selected hidden positions. For $V>0$, [Bands (4)](BANDS.md) gives
$$
 D/n\Longrightarrow \tfrac12\int_0^1 w(z)
             \mathbf1\{W\text{ has a zero in }(1-z,1-\mu z)\}\,dz .
$$
The set of active z is open. Thus the mass at zero on the right is exactly the avoidance probability on
$$
                  E=\bigcup_{z\in S}(1-z,1-\mu z).
$$
For almost every z with $w(z)>0$, points of S approach z from the right, so $1-z\in E$. In fact points of S isolated on the right are at most countable. Hence
$$
          L\ \ge\ \int_0^1\frac{w(z)}{1-z}\,dz
                  \ \ge\ -\log\rho .
$$
The minimum is obtained by placing the hidden mass at the lowest positions, since the weight increases. If $\int_{1-\rho}^1 w=\eta$, fill first $[0,1-\rho-\eta]$ and $[1-\rho,1-\rho+\eta]$ to get the sharper lower bound
$$
          L\ge\log\frac{\rho}{(\rho+\eta)(\rho-\eta)}.
$$
Use the infinite limit at $\eta=\rho$. By (2) the limiting fraction of variance accessible at degree $o(n)$ in the hidden bits has upper limit at most $A(\rho-\eta^2/\rho)$, using the closed-set bound at each positive threshold and sending it down to zero.

The optimal unrestricted estimator from the shown bits is the orthogonal projection onto terms of hidden degree zero. Additional probes can be truncated at $o(n)$ worst case with $o(1)$ loss, clipping the output to $[0,1]$. Its conditional mean output given the entire input has hidden degree at most twice this budget by the bit query polynomial method, with arbitrary dependence on the shown bits. Jensen's inequality and the projection bound prove (1). The upper bound with the top s shown follows from [Bands (2)–(3)](BANDS.md) with $a=0,b=1-\rho$, squeezing moving endpoints by monotonicity. Use constant or full information at the endpoints, with the same squeezing. For $V=0$ a constant already has vanishing error.

## 3. Finite comparison

[check_masks.py](check_masks.py) uses the subset zeta transform of the Walsh energies to find the best fixed mask among all masks through 16 free bits for visiting 5 by $5n$. It cross-checks every projection against direct conditioning through 9 bits. Small samples are far from the limiting prediction. At $n=12$, showing six bits, the top mask explains $122631/4182855$ of the variance while the best mask explains $247687/4182855$. At $n=16$ the top eight are optimal but still explain only $57895516/1070392924$, versus a proposed limiting fraction of $1/2$. This computation tests the finite identities and shows the limitation of extrapolating from small n.
