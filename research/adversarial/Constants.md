# A constant term and fluctuations for ordinary Collatz maps

**Proposed, source-qualified.** Use the notation and elementary
exponential estimates of [Multiplicity](Multiplicity.md), with
$a=3$ and additive constant 1. For the sharper estimates here
we use the proposed [fixed-grade density expansion][B] and its
[strong integrability input][T] from another branch, including
the inputs there. These refinements are separate from the proof
of the composite-radix theorem and from the moment rates.

Choose one parity word uniformly from length $k$. Write $h$ for
its grade, $z$ for its map constant and $m=m_{k,h}(z)$ for the
multiplicity of its map. Denote ternary Haar probability by $\sigma$.
For Bernoulli parameter $p$ write $D_p$ for the density of the
infinite ternary address in [Composite §4](Composite.md) when
it exists. Logs are natural.

## 1. A uniform word

The entropy of the sampled map and the mean log multiplicity satisfy

$$
 H(h,z)=\frac k2\log3+\frac12\log(\pi e k/2)
     -\int D_{1/2}\log D_{1/2}\,d\sigma+o(1),\qquad
 \mathbb E\log m=k\log2-H(h,z). \tag{1}
$$

Moreover with $G$ standard normal and $Z$ of law
$D_{1/2}\,d\sigma$, independently,

$$
 \left(\frac{2h-k}{\sqrt k},
       \log m-\log\binom kh+h\log3\right)
 \ \Longrightarrow\ (G,\log D_{1/2}(Z)). \tag{2}
$$

The finite density on the ternary cylinders is
$R_{k,h}=3^h m_{k,h}/\binom kh$.
Precisely this row occurs in [BRIDGE (1)][B] since reversing
the word and taking the address gives $2^{-k}B_w\bmod3^h$.
Uniformly on a small fixed neighborhood of $p=h/k=1/2$ it gives
$\|R_{k,h}-D_p\|_v=O(1/k)$ for any one fixed $1<v<2$ after
choosing the neighborhood. The family is continuous in that norm.
Conditionally on $h$, the second coordinate of (2) is $\log R_{k,h}$
sampled against $R_{k,h}\,d\sigma$. For every sequence $h/k\to1/2$,
integrals against bounded continuous tests converge by uniform
integrability, extending $x f(\log x)$ by zero at zero.
The same applies to $x\log x$. This proves (2) by concentration
and the binomial central limit theorem. The conditional entropy is
$h\log3-\int R_{k,h}\log R_{k,h}\,d\sigma$. Outside the fixed
neighborhood use the exponential binomial tail and the bound
$k\log3$ on the integral. Add the binomial entropy
$\frac12\log(\pi e k/2)+o(1)$, obtained directly by Stirling on
$|h-k/2|\le\sqrt k\log k$ and the tail bound off it. This gives
(1), using the uniform law inside each fiber for the last identity.

## 2. Prefactor for an interval of moment orders

At $q_0<q\le2$, with $q_0$ as in [Multiplicity §2](Multiplicity.md)
and $p=x_q=(1+3^{1-1/q})^{-1}$,

$$
 \sum_{h,z:m_{k,h}(z)>0} m_{k,h}(z)^q
 \ \sim\ (1+3^{1/q-1})^{qk}
 \frac{(2\pi k p(1-p))^{(1-q)/2}}{\sqrt q}
 \int D_p^q\,d\sigma . \tag{3}
$$

This includes the squared collision count. Dividing by $4^k$
at $q=2$ gives the probability that two independent uniform words
give the same map.

Indeed the exact grade contribution is
$\binom kh^q3^{(1-q)h}\int R_{k,h}^q\,d\sigma$.
For $q>1$ the saddle satisfies
$(1-p)^q+3^{q-1}p^q=2(1-p)^q<1$ since $\phi(q)>\log2$.
Thus [BRIDGE][B] applies with $v=q$ on a fixed neighborhood.
For $q_0<q<1$ use $p<\alpha$ and take $v$ slightly above one,
which meets the strict condition by differentiation at one.

In either case the integral converges to $\int D_p^q\,d\sigma$
along every sequence $h/k\to p$. Order 1 is immediate.

There is exponential saving away from every sufficiently small
fixed neighborhood of $p$. For $q<1$ use Jensen to bound the
integral by one. For $q>1$ use Composite (6)–(7) at $p'$ slightly
above $p$ for $h/k\ge p+\epsilon$, and slightly below for
$h/k\le p-\epsilon$. The strict condition still holds so that
$\rho_3(q,p')=3^{1/q-1}$. The resulting exponent per step for
the grade norm at $x=h/k$ is bounded by

$$
 -(1-x)\log(1-p')-x\log p'+x(1/q-1)\log3+o(1).
$$

At $p'=p$ this is $\phi(q)/q+o(1)$ identically in $x$.
The derivative in $p'$ is $(p'-x)/(p'(1-p'))$, giving the stated
uniform saving on moving a sufficiently small fixed distance.

Finally the scalar factor in each grade is exactly
$e^{k\phi(q)}\Pr(\operatorname{Bin}(k,p)=h)^q$.
By Stirling the sum of the probability powers on
$|h-kp|\le\sqrt k\log k$ is asymptotic to
$(2\pi k p(1-p))^{(1-q)/2}/\sqrt q$, by the Gaussian integral.
The rest is negligible by the binomial tail within the fixed
neighborhood (the integrals are uniformly bounded there) and
the previous exponential saving outside it. This proves (3).

The argument does not supply the prefactor at $q_0$, the exact
order of the unweighted support count, or the constant in (3)
above order two. None is implied by the rate alone.

[B]: https://github.com/GettysburgResearch/collatz/blob/4b89cabfe36f72f89adcb228255ad74f4bf3a1e7/research/delayed-parity-20261212/trits/BRIDGE.md
[T]: https://github.com/GettysburgResearch/collatz/blob/4b89cabfe36f72f89adcb228255ad74f4bf3a1e7/research/delayed-parity-20261212/trits/TILTED.md
