# The optimum fixed digits are at opposite ends

**PROPOSED, SOURCE-QUALIFIED.** This uses [PR #248, Bands (2) and the weighted-moment proof of (4)][bands], including the binary inputs there. [TRITS](TRITS.md) supplies the ternary counterpart. The extra step here is a rearrangement argument on Brownian zero-free intervals permitting optimization over **all** deterministic binary masks. The squared-error value for each end interval already comes from the pinned sources.

Let x be uniform on the ordinary binary octave $[2^n,2^{n+1})$, numbering its n free bits from the low end. Take a Boolean orbit label of natural mean p invariant under the shortcut above a fixed cutoff, or a Boolean table $F_n$ differing from it on a vanishing fraction, under the hypotheses of [Bands][bands]. For $s/n\to\rho\in[0,1]$ we get
$$
       \boxed{\quad\min_{|S|\le s}
       \mathbb E|F_n-\mathbb E(F_n\mid x_S)|^2
          \ \longrightarrow\ p(1-p)\big[1-A(\rho)\big],\quad
               A(t)=\frac2\pi\arcsin\sqrt t .\quad}              \tag{1}
$$
The **highest** s free bits attain this. For $0<p,\rho<1$, any asymptotically optimal choice differs from that top set on $o(n)$ positions. This is a necessary condition only. [TRITS (1)](TRITS.md) has the same normalized risk for the **lowest** s trits of the unit landing address, with its own mean p. Both experiments allow all processing after a fixed set of queries. No claim of adaptive optimality or efficiency is intended.

## 1. Compressing gaps between intervals

Let W be standard Brownian motion and let $O\subset(0,1)$ be open. Write $L=\int_O dt/t$, allowing infinity. Then
$$
        \Pr\{W\text{ has no zero in }O\}\ \le\ A(e^{-L}).          \tag{2}
$$
For a single interval this is equality by the Brownian last-zero law, also used in Bands. Here is the argument for general O. In logarithmic time $U_v=e^{-v/2}W(e^v)$ is stationary Gaussian with standard normal marginal and covariance $\exp(-|v-w|/2)$. It is reversible and Markov, directly by Brownian independent increments and the covariance formula.

For a finite union of compact intervals in logarithmic time consider a gap of length g between two successive pieces. The conditional survival probability through the pieces to its left given the left endpoint value is an even, nondecreasing function of the absolute value. So is survival to the right given the right endpoint. To verify this, work from the farthest end inward, starting with the function one. The unrestricted transition at a gap takes an increasing function of the absolute value to another such function. Indeed $|a x+b Z|$ for standard normal Z and $a,b\ge0$ increases stochastically with $x\ge0$, by differentiating the normal interval probability. On a monitored interval the transition kills the path at zero. From two positive starting values couple the paths with identical future innovations. Their difference stays positive in the same order since it is the initial difference times a positive exponential. Whenever the smaller survives, both stay positive and the larger has greater final value. Reflection handles negative starts, and reversal handles the past.

The joint survival probability is therefore $\mathbb E[f(|U_0|)h(|U_g|)]$ for two increasing functions. Replacing g by zero can only increase it since
$$
          (f(x)-f(y))(h(x)-h(y))\ge0
$$
and the pair of absolute values is exchangeable. After all gaps close we have a single interval of the same total length. Zeros at any of the finitely many endpoints have probability zero. Approximate an arbitrary open set from within by increasing finite unions of compact intervals and use continuity, including $A(0)=0$. This proves (2).

## 2. Optimizing the mask

Assume $V=p(1-p)>0$ and take exactly s visible positions, since extra information cannot hurt. Along a subsequence let the measures $n^{-1}\sum_{i\in J_n}\delta_{i/n}$ of the hidden positions converge weakly to $\lambda$. This is always possible by compactness. The limit is dominated by Lebesgue measure, has mass $1-\rho$, and has closed support E. Let B be a random nonconstant Walsh support drawn with normalized squared coefficients. The weighted moment argument of [Bands §2][bands] gives
$$
  |B\cap J_n|/n\ \Rightarrow\
   \frac12\int\mathbf1_{\mathcal H}(z)\,d\lambda(z),\qquad
  \mathcal H=\{z: W\text{ has a zero in }(1-z,1-\mu z)\},
      \quad\mu=1-\tfrac12\log_2 3.
$$
This particular convergence needs no full-band support assumption. In each fixed moment insert the deterministic mask indicators in the averaged absolute errors as in the proof of (4) there. Product empirical measures converge to $\lambda^{\otimes j}$, which gives zero mass to the indicated exceptional diagonals and discontinuity sets. Full-band support in that note is used in subsequently evaluating the zero atom. Here we only need an upper bound for it.

Since $\mathcal H$ is open, its $\lambda$-mass vanishes exactly when it misses E, ignoring the endpoints of $[0,1]$ which have no mass. By the closed-set inequality for weak convergence,
$$
 \limsup\Pr(B\cap J_n=\varnothing)
   \le\Pr\{W\text{ has no zero in }
                     O=\bigcup_{z\in E\cap(0,1)}(1-z,1-\mu z)\}.
$$
The reflected set $1-E$ belongs to O up to a null set. At any interior point z of the ambient interval which is a right accumulation point of E, take $z'>z$ in E sufficiently close so $\mu z'<z$. Then $1-z\in(1-z',1-\mu z')$. Points of E isolated on the right are at most countable. Therefore
$$
           \int_O\frac{dt}t
           \ \ge\ \int\frac{d\lambda(z)}{1-z}
           \ \ge\ \int_0^{1-\rho}\frac{dz}{1-z}=-\ln\rho .
$$
The final step fills the cheapest locations first under the density bound one. For $0<\rho<1$ it is strict unless $\lambda$ is Lebesgue measure restricted to the bottom interval. By (2) the limiting explained fraction of the variance is at most $A(\rho)$, since this fraction at finite n is exactly $\Pr(B\cap J_n=\varnothing)$ by orthogonality.

The top-bit choice hides the initial interval with $a=0,b=1-\rho$ in [Bands (2)][bands], so attains equality. Use monotone bracketing by fixed fractions for varying s and for the endpoints. When $V=0$ a constant suffices. In the interior every optimal sequence must have the unique minimizing limit measure above along every convergent subsequence. Its mass outside the bottom interval tends to zero since the boundary has zero mass. This proves the claimed stability, also for sets of at most s bits by strict monotonicity of the optimum in the interior.

[bands]: https://github.com/GettysburgResearch/collatz/blob/ff59f446699f8b8036ef4574d1893789112a12a7/research/complexity-20261220/landing/BANDS.md

## 3. Finite control

[check_masks.py](check_masks.py) compares every mask of half the free bits for visiting 5 through $5n$ shortcut steps on the ordinary octave, using integer Walsh transforms and checking selected risks by direct conditional averaging. The top half need not win at finite n. At $n=12$ the optimum is $61487/262144$, against $63441/262144$ for the top half. At $n=16$ the top half achieves the best $988767/4194304$ among 12,870 masks. Neither fact verifies an asymptotic statement.

For the ternary stability assertion, if a mask with at most s visible digits omits a positive fraction of the lowest s along a subsequence, then for some fixed $0<\epsilon<\rho$ it omits a positive fraction below $(\rho-\epsilon)n$. Apply [TRITS (3)](TRITS.md) at that lower cutoff. This loses a fixed amount of explained variance whenever $V>0$. Thus in both experiments asymptotically optimal masks must agree with the indicated end on all but a vanishing fraction of positions.
