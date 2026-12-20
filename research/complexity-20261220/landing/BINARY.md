# The Walsh degree of an ordinary Collatz orbit label

**PROPOSED, source-qualified.** The central arithmetic step is the [sparse bit change comparison](FLIPS.md) with the assumptions listed there. Its proof uses the prospective maps and angular comparisons in PR 230 and the displacement estimates in PR 232. This argument needs neither a rank-test construction from PR 250 nor a branching program. The ordinary result and the [ternary landing result](DEGREE.md) have separate proofs and different limiting laws.

Let $x$ be uniform on the **ordinary positive integers** in $[2^n,2^{n+1})$. Its n free binary digits are indexed $0,\ldots,n-1$ from the least significant end. Set
$$
 T(2v)=v,\quad T(2v+1)=3v+2,\quad
 \mu=1-\tfrac12\log_2 3.
$$
Consider a Boolean label f of natural mean p which is invariant, $f(Tx)=f(x)$, above some fixed cutoff. Put $V=p(1-p)$. This includes the indicator of visiting a particular target and the indicator of never reaching 1, with the density inputs in §5.

Write $f_n$ for the octave table of f, or for any Boolean table with $\Pr(f_n(x)\ne f(x))\to0$. Two applications use only **finite computations**. One tests a visit to 5 by time $5n$. The other tests a miss of 1 through time $5n$. The factor 5 can be replaced by any fixed number greater than $1/\mu=4.8188\ldots$ with integer rounding. See §5.

## 1. Law and sharp approximation threshold

Write $\widehat f_n(B)$ for the coefficient of the Walsh character $(-1)^{\sum_{i\in B} x_i}$ with probability normalization. Assume first $V>0$. For all sufficiently large n choose a nonempty B with probability $|\widehat f_n(B)|^2/\operatorname{Var}(f_n)$. Let $W$ be standard Brownian motion started at zero, and use ordinary Lebesgue measure in
$$
    \mathcal H=\{z\in(0,1):\ W \text{ has a zero in }(1-z,1-\mu z)\},
             \qquad Y=\tfrac12|\mathcal H|.
$$

**Theorem.** The number D of bits in the chosen Walsh term satisfies
$$
 \boxed{\displaystyle
       D/n\Longrightarrow Y,\qquad
       \mathbb E Y=\frac{\sqrt{1-\mu}}{2(1+\sqrt{1-\mu})}
             =0.2354797087\ldots .}                               \tag{1}
$$
The law of Y is absolutely continuous, has no mass outside $(0,1/2)$, and has essential supremum $1/2$. More generally the random measures $n^{-1}\sum_{i\in B}\delta_{i/n}$ converge in distribution to $\tfrac12\mathbf 1_{\mathcal H}(z)\,dz$. The limit is universal for every label in the stated class with positive variance.

Consequently for arbitrary real multilinear polynomials in the input bits and any $d/n\to\rho$,
$$
 \boxed{\displaystyle
  \min_{\deg P\le d}\mathbb E|f_n(x)-P(x)|^2
                        \longrightarrow V\Pr(Y>\rho).}             \tag{2}
$$
Indeed the Walsh expansion is an orthogonal change of basis respecting degree. If $V=0$, the same risk formula follows from a constant predictor. In particular there is vanishing squared error at degree $\lfloor n/2\rfloor$, while for $V>0$ every fixed fractional reduction below this threshold leaves positive error. No efficiency for constructing or evaluating the approximating polynomials is asserted.

When $V>0$, any fixed advantage over the more likely label requires **linear expected bit queries, even quantumly and even with all but the highest $\lfloor\delta n\rfloor$ free bits revealed**, for every fixed $0<\delta<1$. The hidden constant can depend on $\delta$ and the advantage. This includes the finite test for visiting 5, irrespective of the truth of Collatz, subject to the stated research inputs. It includes the finite miss test if Collatz fails.

## 2. Brownian equality as a zero-set event

Let $C(E)$ be the terminal equality probability in [FLIPS §1](FLIPS.md) for any finite union E of intervals strictly inside $(0,1)$. We claim
$$
         C(E)=\Pr(W\text{ has no zero in }1-E),
     \qquad 1-E=\{1-t:t\in E\}.                                   \tag{3}
$$
The gap between the two motions, divided by $\sqrt2$, runs as ordinary Brownian motion on E. On the complement it runs as Brownian motion absorbed at zero until the next interval. Work backwards with the probability of a zero terminal gap starting at gap x. This function h is even. On an initial reverse-time interval of length t in the complement of E, the reflection principle gives $h(x)=2\Pr(N(0,t)\ge x)$ for $x\ge0$. Thus $-h'(x)=2\phi_t(x)$ for $x>0$, the density of reflected Brownian motion started at zero. Here $\phi_t$ is the centered normal density of variance t.

For $x,y>0$ put $K_\pm(x,y)=\phi_t(x-y)\pm\phi_t(x+y)$ over a subsequent reverse-time interval of length t. On E the update of h on the half-line is $K_+ h$. On a complementary interval it is $h(0)+K_-(h-h(0))$, where the kernels act by integration over y. The first formula is heat evolution of an even function. The second fixes the value at zero and uses the killed transition density for paths not yet there. Integration by parts gives the derivative updates
$$
          -h'\mapsto K_-(-h')\quad\text{on E},\qquad
          -h'\mapsto K_+(-h')\quad\text{off E}.
$$
Indeed $\partial_x K_\pm=-\partial_y K_\mp$ and the boundary terms vanish from $K_-(x,0)=0$ or from subtracting $h(0)$. Each updated h vanishes at infinity. The derivative density therefore describes reflected Brownian motion killed at a visit to zero precisely on the reversed E intervals. Its final mass is $h(0)$, the required equality probability. Reflected Brownian motion has the law of $|W|$, proving (3). Deterministic cut times in the interior are zeros with probability zero.

## 3. Walsh moments

First use the exact f. Let I be a set of digit positions and let $x^I$ toggle them. With $p_n$ the octave mean, orthogonality gives
$$
 \mathbb E_B(-1)^{|I\cap B|}
    =\frac{\mathbb E_x[(f(x)-p_n)(f(x^I)-p_n)]}
           {\operatorname{Var}(f(x))}.
$$
For independent uniform positions $i_1,\ldots,i_r$ the product of the single-position signs has conditional expectation $(1-2D/n)^r$. Repetitions have probability $O_r(1/n)$. Hence the averaged absolute error bound [FLIPS (2)](FLIPS.md), (3) and Fubini give
$$
\begin{aligned}
 \lim_n\mathbb E(1-2D/n)^r
   &=\int_{[0,1]^r} C\left(\bigcup_{a=1}^r(\mu z_a,z_a)\right)\,dz\\
   &=\mathbb E\left[\left(\int_0^1\mathbf1_{z\notin\mathcal H}\,dz\right)^r\right]
     =\mathbb E(1-2Y)^r .
\end{aligned}
$$
The Riemann sums converge since the probability is continuous at interior choices away from coincident endpoints, using (3), continuity of W and the absence of atoms at deterministic zero times. All variables are bounded, so moments determine convergence. Including continuous weights on each position gives the mixed moments of the empirical signed measures $n^{-1}\sum_i(-1)^{\mathbf1_{i\in B}}\delta_{i/n}$. The same calculation identifies the limiting signed measure as $\mathbf1_{z\notin\mathcal H}\,dz$. Subtraction from the equally spaced probability measure and division by two gives the asserted spectral measure limit. Tightness is automatic for the original nonnegative measures of mass at most one on a compact interval.

For the varying tables use Parseval and Cauchy-Schwarz. The sum of absolute changes in the squared coefficients is bounded by twice the $L^2$ distance of the two functions, which tends to zero. The normalizing variances have the same positive limit.

By [FLIPS (1)](FLIPS.md), $\Pr(z\notin\mathcal H)=A((1-z)/(1-\mu z))$ for $A(t)=2\arcsin(\sqrt t)/\pi$. Integrating this probability gives $\mathbb E[(1-X)/(1-\mu X)]$ for X of distribution A. Substitution $X=\sin^2 u$ with u uniform on $[0,\pi/2]$ gives $\mathbb E(1-\mu X)^{-1}=1/\sqrt{1-\mu}$, proving the mean in (1).

## 4. The edge of the support and a density

Almost surely a path has zeros arbitrarily near time zero and is nonzero on a neighborhood of 1. The first assertion follows from the reflection principle on arbitrarily short intervals, the second from $W(1)\ne0$ and continuity. Thus $0<Y<1/2$ almost surely. For $\eta>0$, take a finite family of open intervals $J_k$ with closures in $(0,1)$ such that for every $z\in[\eta,1]$ some $J_k$ is contained in $(1-z,1-\mu z)$. Such a family exists by strict inclusion at each z and compactness. In each $J_k$ choose two times, all chosen times distinct. The nonsingular joint Gaussian distribution gives positive probability of a sign change on every pair simultaneously. This forces $Y\ge(1-\eta)/2$, proving the sharp upper edge.

Here is a way to exclude *all* atoms and also singular continuous mass. On one Brownian path up to time 2 let $Y_h$ be computed using the zero set rescaled from $[0,h]$ to $[0,1]$, $1\le h\le2$. Each has the law of Y by scaling. Almost surely the zero set has Lebesgue measure zero by integration over deterministic times. For h in any open gap of that set let a be the last zero before h. Almost surely $a>0$. For the remaining gaps $(c,d)$ with $d\le a$, counting the positions z whose interval lies wholly in a gap gives
$$
      2Y_h=\frac ah-\sum_{(c,d):\,d\le a}
               \left(\frac{d/\mu-c}{h}-(1/\mu-1)\right)_+.       \tag{4}
$$
Indeed the terminal gap $(a,h)$ contributes $1-a/h$ to the uncovered fraction. An earlier gap contributes whenever $(1-d/h)/\mu<z<1-c/h$. A surviving term requires $d-c>(1-\mu)(h-c)\ge(1-\mu)(h-a)$. Thus on every compact subinterval of a gap only finitely many terms can occur. There (4) is piecewise affine in $1/h$. Its slope is a when the sum is empty, and cannot be zero on a piece with k positive summands. Otherwise $2Y_h=k(1/\mu-1)>1$ since $\mu<1/2$. Conditional on the path, uniform h on $[1,2]$ therefore gives an absolutely continuous distribution, using a countable exhaustion of the gaps and the nullity of the zero set. Averaging over the path proves the density claim.

## 5. Fixed visits, eventual failure and queries

We use the following inputs at the indicated scope.

* [PR 230, INDEPENDENCE §5][I] and its references supply ordinary densities for fixed visits and component marks. [PR 237, TAO (2)][T] gives positive lower logarithmic density for the basin of each fixed target $y\ge3$ coprime to three. Where the natural mean exists it equals the logarithmic one. Both 5 and 85 are such targets. The latter goes to 128, then halves to 1 without visiting 5. Thus visiting 5 is a mark with positive variance. The success component has positive density from 5. Any failure supplies some failing target coprime to three by taking an odd departure after stripping twos. Thus the failure mark has positive variance if and only if a counterexample exists.
* For a fixed hit, [COALESCENCE §3 (7)][C] gives tight odd count around $n/(2\mu)$ on scale $\sqrt n$ in the sense of probabilities of exceptional hits in the full octave. Its clock formula gives shortcut time $n/\mu+O_{\Pr}(\sqrt n)$ on those hits. Thus testing through time $\lfloor cn\rfloor$, $c>1/\mu$, misses only an $o(1)$ fraction of all starts which would later hit. The argument applies separately to targets 5 and 1. These finite predicates are decidable by simulation without knowing the eventual label.

For the test of missing 1, (2) therefore gives a criterion for positive Collatz. **Vanishing mean squared error along even one subsequence at any degree fraction strictly below one half suffices and is necessary.** At the one-half endpoint, vanishing error holds regardless. A proof at lower degrees would need a property specific to the mark or its dynamics. Degree bounds that apply equally to visiting 5 cannot work. The present analysis supplies no such upper bound.

For the query claim fix $0<\delta<1$. Let $D_\delta$ count selected bits in the most significant $\lfloor\delta n\rfloor$ free positions. The measure convergence gives
$$
 D_\delta/n\ \Longrightarrow\ Y_\delta=\tfrac12|\mathcal H\cap[1-\delta,1]| .
$$
The limiting measure has no boundary atoms. Almost surely $Y_\delta>0$ since the zero set has points arbitrarily near zero and each such point covers an open interval of z. Moreover $Y_\delta/\delta\to1/2$ in $L^1$ as $\delta\downarrow0$, by the single-position formula and boundedness. The order of these limits matters. No rate for shrinking bands with n is asserted.

Even allowing arbitrary dependence on the remaining bits, a predictor of degree $o(n)$ in the selected band has vanishing centered projection energy available, since $\Pr(D_\delta\le o(n))\to0$. The acceptance probability of an algorithm using t probes to that band has degree at most t classically or $2t$ quantumly, with the usual bit oracle. As in [DEGREE §3](DEGREE.md), its advantage over the majority label is at most the norm of the centered projection at that degree. An algorithm with $o(n)$ expected probes could be stopped after $o(n)$ probes with $o(1)$ loss by Markov's inequality, contradicting any fixed advantage. Applying this on subsequences gives the stated $\Omega(n)$ lower bound. The complexity here concerns reading the input. This argument does not bound the number of sequential shortcut steps needed in an arithmetic model.

## 6. Finite check

[check_binary_law.py](check_binary_law.py) computes exact Walsh spectra for both finite marks, checks Parseval and checks the flip covariance identity for every single and double toggle through 12 free bits. It also verifies the degree moment identities through order three by summing over bit tuples including repeats. Run with `--depth 17` to obtain the longer table. For the finite visit to 5 the observations include the following.

| Free bits n | Hit 5 by $5n$ | Spectral mean $D/n$ | Mean fraction selected in top $\lfloor n/4\rfloor$ bits |
|---|---:|---:|---:|
| 12 | 2155/4096 | 0.459751 | 0.498594 |
| 13 | 4401/8192 | 0.453669 | 0.495505 |
| 17 | 70060/131072 | 0.432540 | 0.473539 |

The finite means are still far from the proposed limit in (1). These checks verify normalizations and finite combinatorics. They do not certify the Brownian comparison or an all-time result.

[I]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/INDEPENDENCE.md
[T]: https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/harmonic/TAO.md
[C]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/COALESCENCE.md
