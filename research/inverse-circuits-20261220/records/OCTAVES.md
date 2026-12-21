# The last record on one ordinary input octave

**PROPOSED, SOURCE-QUALIFIED.** We use [Flux](FLUX.md), in particular its incoming recurrence based on [PR 248, Renewal (14)][renew]. Take X uniform on $[2^n,2^{n+1})$ and $J,Y$ as in [Concentration](CONCENTRATION.md). Set $N=n-\log_2 y$, $s_*=\gamma/(2\mu^{3/2})$ and let $\Phi$ be the standard normal distribution function.

For each terminal $y\in\mathcal U\cup\mathcal B$, uniformly in n, y and real u,
$$
 \Pr(Y=y)\ll 1/y,\qquad
 \Pr\left(Y=y,\ J\le N/\mu+u\sqrt N\right)
      =\frac{H(y)}c\,\Phi(u/s_*)+o(1/y)\quad(N\to\infty).         \tag{1}
$$
The first bound includes $N\le0$. This proves convergence on integer octaves in total variation by Flux (3). On the units the error in the marginal is **relative** $o(1)$ even for growing y, provided $2^n/y\to\infty$. The proof uses no rate for irrational rotation. An observation about finite n below will remove any need for one in exponential estimates.

## 1. Carry the real correction with the grade

With $R=2^t3^{-j}$ give each strict incoming path from z through time t and grade j ending at y mass $y/z$ at
$$
                    r=\log_2(z/(Ry))\in[-M,0].
$$
Here M is a fixed constant by Flux (6). Call this measure $\nu_{t,j}$, suppressing y. The bound (7) of Flux holds in the norm $\|m\|_*=\sup_u|m((-\infty,u])|$ on signed measures,
$$
 E_{t+1,j}=\nu_{t+1,j}-(\nu_{t,j}+\nu_{t,j-1})/2,\qquad
 \sum_j\|E_{t+1,j}\|_*\ll_B(1+t)^{-B}.                            \tag{2}
$$
For an even predecessor r is unchanged. In the odd branch the new z and R are $(2z-1)/3$ and $2R/3$, so that on the old integer scale a threshold changes by just $1/2$. This costs at most one old integer of weight $O(1/R)$ per grade. The translated comparison proof works on every subinterval of the old range with the same estimates. These observations prove (2) including its uniformity.

Put $E_{0,0}=\nu_{0,0}$. The positive measures $\sum_j\nu_{t,j}$ converge in distribution-function norm to a measure $\nu_y$ of total mass $yH(y)$ by summing (2). Indeed a uniform limit of the nondecreasing right continuous distribution functions has those properties and the support stays compact. Write $K_t(j)=2^{-t}\binom tj$ extended by zero. Then
$$
 \begin{split}
 \|\nu_{t,j}-K_t(j)\nu_y\|_*&\ll (1+t)^{-1},\\
 \|\nu_{t,j}\|_*&\ll_B (1+t)^{-1/2}
              (1+|j-t/2|/\sqrt{1+t})^{-B}.                     \tag{3}
 \end{split}
$$
For detail, unroll by convolving $E_{i,a}$ in the grade variable with $K_{t-i}$. For $i\le t/2$ the kernels $K_{t-i}(j-a)$ and $K_t(j)$ differ by $O(i/(1+t))$. Step one date at a time and use the adjacent difference bound $O(1/(1+t))$ at comparable times. This bound follows from the binomial ratio and $K_m(b)\ll(1+m)^{-1/2}\exp(-c_1(b-m/2)^2/(1+m))$ by Stirling, treating the outer quarters by an exponential tail. For the second estimate use that same Gaussian bound, losing a factor $O_B((1+i)^B)$ for the shift a. All error norms with these polynomial weights sum by (2). The remaining terms at $i>t/2$ are smaller than any inverse power. This proves both estimates. The first also holds against a function of uniformly bounded size and variation by partial summation. It does not assert total variation convergence of the atomic measures in r.

## 2. Recover ordinary integers, with the exact octave edges

For a terminal y, being a strict record above L at y forces it to be the last such record. Hence the joint probability at $J=t,Q_J=j,Y=y$ equals
$$
 \frac1y\int g(t-\gamma j-N+r)\,d\nu_{t,j}(r),
 \qquad g(z)=2^z1_{[0,1)}(z).                                   \tag{4}
$$
This is the exact count, since $2^{t-\gamma j-N+r}=z/2^n$ for the original integer z defining r. The integration function has bounded variation including both endpoints.

For fixed j only a bounded number of t contribute. For $N\to\infty$ these have $t\asymp N$ since $j\le\theta t$ and $t-\gamma j=N+O(1)$. If $N\le1$, the same constraints allow only bounded t and j. The second part of (3), with $j-t/2=\mu j-N/2+O(1)$, proves the first bound in (1) by summation. It also allows us to keep just $|j-N/(2\mu)|\le A\sqrt N$ with cost $o_A(1)/y$ tending to zero as A increases.

On this central range use the first part of (3) at total cost $O_A(N^{-1/2})/y$. For $v=(j-N/(2\mu))/\sqrt N$ replace each binomial weight there by
$$
                     \sqrt{2\mu/(\pi N)}\exp(-2\mu^3v^2)
                         +o_A(N^{-1/2}).
$$
This follows by Stirling, uniformly over the bounded offsets in t. The time cutoff becomes $\gamma v\le u$, up to a bounded number of j costing $O_A(N^{-1/2})/y$. Now at fixed j and r there is exactly one t with nonzero g, and its contribution is $2^{\{r-N-\gamma j\}}$ where braces mean fractional part. All such t are interior grades for sufficiently large N at fixed A.

The average of this last factor in a long consecutive j interval tends to $1/\log 2$ uniformly in the translate. Indeed $\gamma$ is irrational and geometric summation gives equidistribution for each fixed nonzero integer frequency uniformly in the starting phase. Approximate the bounded periodic function from above and below by continuous functions of arbitrarily small integral gap and use trigonometric polynomials. Partition the bounded v interval into small pieces to include the continuous Gaussian weight. A possible partial piece at the time cutoff is harmless uniformly in u. Thus after multiplying by y, (4) summed under the cutoff differs by $o(1)$ from
$$
          \frac{yH(y)}{\log 2}\int_{-\infty}^{u/\gamma}
                     \sqrt{2\mu/\pi}\exp(-2\mu^3v^2)\,dv .
$$
This is (1). The factor $1/\log 2$ would be missed by using constant harmonic weight on a whole octave.

## 3. Multiples of three

If $3\mid y$, only $z=2^t y$ is possible at time t, because an odd departure lands in class 2 and halving preserves units. There is at most one such launch in the octave over all t. Thus the total probability of a nonunit terminal is exponentially small in n by the count in Flux §4, including all y up to $2^{n+1}$. This supplies a rate even though the zero limit for these y in (1) is absolute.

[renew]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/RENEWAL.md
