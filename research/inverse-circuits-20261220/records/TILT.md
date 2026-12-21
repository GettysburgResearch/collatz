# Relative estimates on every fixed power below the linear scale

**PROPOSED, SOURCE-QUALIFIED.** The positive shortcut, score $ai-bQ_i$, cutoff L and strict records are as in [Flux](FLUX.md). Our input is the uniform additive recurrence in [Octaves (2)](OCTAVES.md), hence [PR 248, Renewal (14)][renew]. This note upgrades its accuracy in a range where the individual probabilities can be exponentially smaller than any polynomial error. The key step uses the first strict crossing operator twice, with two different ways of estimating the same error.

## 1. Claim

Write $K_t(j)=2^{-t}\binom tj$. For $y>L$ let $\nu_{t,j}^y$ put mass $y/z$ on $r=\log_2(z/(Ry))$ at each launch z ending at a strict record y of grade j and length t, with $R=2^t3^{-j}$. The empty path has one unit atom at 0. Use the distribution-function norm $\|m\|_*=\sup_u|m((-\infty,u])|$. Put $\nu_y=\lim_t\sum_j\nu_{t,j}^y$, of mass $yH(y)$. Then for every fixed $0<\eta<1/2$, uniformly in $y>L$ and $|j-t/2|\le t^{1-\eta}$,
$$
 \boxed{\displaystyle
       \left\|\frac{\nu_{t,j}^y}{K_t(j)}-\nu_y\right\|_*
                           \ll_\eta t^{-\eta}.}                   \tag{1}
$$
In particular on units, the total harmonic weight at the prescribed grade is
$$
         \sum_z\frac1z=(1+O_\eta(t^{-\eta}))H(y)\,K_t(j)
$$
since $yH(y)$ is bounded below there. One may equally use weight $1/R$ in place of $y/z$ for each atom in (1), with the corresponding limiting measure. Indeed this multiplies the measure by $2^r$ on a fixed compact interval. A relative error on an arbitrary interval of **vanishing limiting mass** is not asserted.

For instance $j=\lfloor t/2+t^{9/10}\rfloor$ is included even though $K_t(j)=\exp(-(2+o(1))t^{4/5})$. This is a statement about positive ordinary launches for each prescribed terminal, including y growing arbitrarily fast with t. A fixed noncentral ratio $j/t$ is outside (1).

## 2. The first crossing operator has an exponential tail

Let P denote the operation of convolving in (time, grade) by the fair one-step law, with weight $1/2$ at $(1,0)$ and $(1,1)$. All arrays are zero at negative time. Define $E=(I-P)\nu$, including $E_0=\nu_0$. By Octaves (2)
$$
    \sup_{y>L}\sum_j\|E_{t,j}^y\|_*\ll_B(1+t)^{-B}
                         \quad\text{for every fixed B}.          \tag{2}
$$
This estimate is absolute. Multiplying it by $\exp(t^{4/5})$ would be useless.

Define a second causal convolution F. In its coefficient $F_{l,k}$ with $l>0$ sum over $x>L$ with $\sigma(x)=l$, $S(x)=y$ and $Q_l(x)=k$. On a field of signed measures at the earlier launch x, multiply by $y/x$ and translate r by $\log_2(x/(2^l3^{-k}y))$. Here $\sigma$ is first **strictly positive** score. In the full convolution the earlier field is at time $t-l$ and grade $j-k$. The product of weights and the addition of the two real coordinates are exact. Cutting at the penultimate record gives
$$
                   \nu=\nu_0+F\nu,\qquad
                   E=(I-P)\nu_0+FE.                              \tag{3}
$$
The second identity holds because P is scalar convolution independent of y and r. The source on its right is supported only at dates 0 and 1.

For fixed $l,k$ the candidate x lie in an interval of length $O(2^l3^{-k})=O(R')$ and $y/x\ll1/R'$ by Flux §2. Also $R'\ge2^{\lambda l}$ for $\lambda=1-\gamma\theta>0$. For $m=\lfloor\lambda l/2\rfloor$ the first m letters have at least $\theta m$ odd departures, since the first crossing has not happened. Counting in binary periods as in Flux §3 gives
$$
          \sup_{y>L}\sum_{k,x:\ \sigma(x)=l,\ S(x)=y,\ Q_l(x)=k}
                             y/x\le C e^{-c_1 l}.                 \tag{4}
$$
The $O(l)$ grades are absorbed in the exponent. This is an operator bound on arbitrary measures in the norm above, since translations preserve that norm. No distribution theorem on long delayed **first arrivals at 1** is implicit here. The endpoint of each block in F is above L.

## 3. Bootstrap on a finite horizon

Use the multiplicative tilt $w(t,j)=(2p)^j(2(1-p))^{t-j}$ for $p$ close to $1/2$. A superscript p on an array or kernel means multiply each coefficient by this weight. It respects convolution exactly. The estimate (4) remains exponential with a fixed smaller exponent for p in a fixed neighborhood of $1/2$, because $w(l,k)\le\exp(2|p-1/2|l)$. The scalar step law $P^p$ has mass one.

For an array B write $|B_t|=\sup_y\sum_j\|B_{t,j}^y\|_*$. Let
$$
   b_t=|E^p_t|,\quad m_t=|\nu^p_t|,\quad M_T=\max_{0\le t\le T}m_t.
$$
First $m_t\le\sum_{i\le t} b_i$ by the scalar recursion. Second, the coefficient at time u of the positive operator
$$
                  G^p=I+F^p+(F^p)^2+\cdots
$$
has operator norm at most $m_u$ in this array norm, where we sum output grades and take the supremum in y. In fact, apply the triangle inequality through each product of translations and then take the sum over the input grades at its endpoint. The total coefficient weight at y is exactly the mass obtained on feeding the unit atom everywhere at time zero and grade zero, which is $\sum_j\nu^{p,y}_{u,j}(\mathbb R)$ by (3). Positivity makes that mass the distribution-function norm. Every coefficient of G uses a finite sum. No infinite-time inverse is assumed.

Fix T large and $|p-1/2|\le T^{-\eta}$. Set $d=\lfloor T^\eta\rfloor$. On $t\le d$, $w(t,j)\le e^2$, so $b_t\ll_B(1+t)^{-B}$. On later dates let
$$
          D=1_{t>d} F^p(1_{t\le d} E^p).
$$
Then
$$
          \sum_{t>d}|D_t|\ll_B d^{-B}.                            \tag{5}
$$
Indeed terms from $i\le d/2$ have a kernel length above $d/2$ and use (4), while for $d/2<i\le d$ we sum the small initial errors against the full summable operator bound. On $t>d$ the source in (3) has ended. Thus $1_{t>d}E^p=G^p D$ and
$$
       \max_{d<t\le T} b_t\ll_B M_T d^{-B},\qquad
       M_T\le C+C_B T d^{-B}M_T.                                 \tag{6}
$$
Choose B with $\eta B>1$ and absorb the second term for sufficiently large T. This proves a uniform bound on $M_T$. Return to (6) with an arbitrarily large B. Combining the early and late parts gives
$$
       \sup_{0\le t\le T}(1+t)^A |E^p_t|\ll_{A,\eta}1
                  \qquad\text{for every fixed A}.                \tag{7}
$$
This is the step that pays for a relative estimate. We have controlled the **tilted signed errors** at every time. It would not suffice to bound the unweighted absolute errors or the tilted positive rows alone.

## 4. Center at the chosen grade

Take $T=t$ and $p=j/t$ in the range of (1). The tilted scalar convolution uses the binomial probabilities $K_i^p(a)=w(i,a)K_i(a)$. Just as in Octaves (3), the binomial adjacent difference bound, uniform for p in a compact neighborhood of $1/2$, and (7) give
$$
 \left\|\nu^{p,y}_{t,j}-K_t^p(j)\sum_{i\le t}\sum_a E^{p,y}_{i,a}
                                           \right\|_*\ll_\eta 1/t.
$$
For $i\le d$, $|w(i,a)-1|\ll i|p-1/2|$. For larger i use (2), (7) and summability, increasing A at will. The sum of signed errors therefore differs from $\nu_y$ by $O_\eta(t^{-\eta})$ in norm, since at zero tilt the grade sums telescope. By Stirling $K_t^p(j)\gg1/\sqrt t$ at the chosen mean. Divide to obtain (1), using exact cancellation of $w(t,j)$.

## 5. Why a fixed tilt remains different

At a fixed positive distance from $1/2$, the initial d in the perturbation argument cannot grow indefinitely. The factor T in (6) then matters. The next note [Pressure](PRESSURE.md) shows that the resulting cost **per step** is smaller than every power of the bias as it tends to zero. This alone does not prove that cost vanishes for any particular fixed bias.

[renew]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/RENEWAL.md
