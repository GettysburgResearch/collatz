# A uniform Fourier inequality for finite pieces of trajectories

**PROPOSED written theorem.** Consider the ordinary positive shortcut map
$T(2n)=n,\ T(2n+1)=3n+2$. Let $x_j=T^jx$ for a positive integer $x$. Form the finite list
$$
          d_j=x_{j+2}-x_j\quad(0\le j<N),\qquad
          P_N(z)=\sum_{j=0}^{N-1} d_j z^j.
$$
Put $I=(1/4-1/2000,1/4+1/2000)$ in turns, $e(t)=\exp(2\pi i t)$. There exists an **absolute** $c>0$ such that for every $x$ and $N\ge1$,
$$
 \boxed{\displaystyle
       \int_I |P_N(e(t))|^2\,dt
           \ \ge\ c\sum_{0\le j<N,\ x_j>2} x_j^2 .}                 \tag{1}
$$
For every sufficiently large N, uniformly in x, one can also use
$$
              \frac1N\sum_{0\le k<N,\ k/N\in I}
                                  |P_N(e(k/N))|^2                   \tag{2}
$$
as the left side of (1). There is no need to oversample or smooth the two ends of the data. The size of c and the length threshold are unspecified. The reverse bounds with a different constant hold by Parseval. The two-step difference removes exactly the known cycle and tests its entire basin.

Unlike a statement for the germ of one infinite power series, this holds even for arbitrarily varying positive starts and observation lengths. On any family of simple pieces of length tending to infinity, **any fixed open interval** of frequencies works with its own constants. For this last statement absorption of an initial bounded range of lengths is unnecessary. The small interval I lets us cover repeated visits as well. We use [Radii §§2–3,6](../dynamics/RADII.md) and, for repetitions on the fixed interval, the strict interior pole test in [Angular §2](../dynamics/ANGULAR.md).

For either left side, denote its value by $E_N(x)$. At each fixed x these estimates give three mutually exclusive alternatives.
* A trajectory reaching one has $\sup_N E_N(x)<\infty$.
* A trajectory entering an additional cycle has $E_N(x)\asymp_x N$ as $N\to\infty$.
* Escape forces $E_N(x)\gg N^3$ eventually, just by summing the squares of distinct positive integers.

In particular a **sublinear** bound on even a subsequence for each x would suffice for Collatz. A bound $o(N^3)$ on a subsequence for each x would exclude escape. No such upper bounds have been proved here.

## 1. What a vanishing sector would produce

The only zeros of $T^2 u-u$ are at 1 and 2, and
$$
        |T^2u-u|\asymp u\qquad(u>2).                                \tag{3}
$$
Indeed the four slopes are $1/4,3/4,3/4,9/4$ on the four residues modulo four, with bounded intercepts. For any fixed finite N the integral on an open interval is a positive definite quadratic form in the coefficients. Thus failure of either estimate would give a sequence with $N\to\infty$ and left side $o(\sum_j |d_j|^2)$ with nonzero denominator.

Extend d by zeros to $\mathbb Z$ for (1), or periodically to $\mathbb Z$ for (2). In the latter case compute sum norms over one period. Let J denote the chosen frequency interval. Take a smooth periodic $\psi$ supported on the closure of J, positive throughout J and zero off J (one can first shorten the interval for the simple piece statement). Put
$$
   b_j=\sum_l \widehat\psi(l)d_{j-l},\qquad
   \widehat\psi(l)=\int_0^1\psi(t)e(-lt)\,dt .
$$
By Parseval, in either case $\|b\|_2^2=o(\|d\|_2^2)$. For any list a put
$$
                  W_a(j)=\sum_{h\in\mathbb Z}
                              \frac{|a_{j+h}|^2}{(1+|h|)^4}.
$$
Even in the periodic case the sum of $W_a$ over the norm domain is a fixed finite constant times $\|a\|_2^2$. Choose a center j at random with probability $|d_j|^2/\|d\|_2^2$. The expected $W_d(j)/|d_j|^2$ is bounded and the expected $W_b(j)/|d_j|^2$ tends to zero. Thus we can choose centers with the first ratio bounded and the second tending to zero.

Take a pointwise subsequential limit $v_h$ of $d_{j+h}/|d_j|$. It has $|v_0|=1$ and the normalized lists are uniformly bounded by $C(1+|h|)^2$. The smooth convolution passes to the limit by rapid decay, so $\widehat\psi*v=0$. Equivalently the distribution $\sum_h v_h e(ht)$ has a gap on J. The series of the nonnegative indices therefore continues analytically through J by the cutoff Cauchy formula of Radii §3. This formula also proves that a sequence supported on a half-line with such a gap must vanish. Indeed after a shift or reflection one side is zero, and continuation identifies the two sides with opposite signs. All these assertions apply to polynomial growth by testing against smooth functions.

## 2. The positive half of the limit

A fixed shift of this two-sided limit has a positive half coming from a single uninterrupted piece. To see this, pass to a subsequence on which the distance from the center to the right end either tends to infinity or is a fixed integer. In the second case shift just beyond the end. The result is then either zero on the positive half, already impossible, or comes from the beginning of the periodic copy, with its next cut going to infinity. In every case a shifted v cannot vanish eventually to the right.

We can shift finitely many further places to make the new entry at zero nonzero. Retain the same normalization, denoting the original denominator by A, and write $X_k$ for the integer heights on this final piece. By (3), $X_0/A$ is bounded above and away from zero eventually. Pass to another subsequence.

* If $X_0$ is bounded then take it constant, with A also constant by (3) and integrality. The positive half is precisely the two-step differences of this one trajectory divided by A. Polynomial growth of the limit implies polynomial growth of that trajectory by (3). The power series of the heights continues through J away from $1,-1$, since the difference series is obtained by multiplying by $z^{-2}-1$ and removing two initial terms. Escape would contradict Radii §6 at radius one. Eventual entry to the known cycle would give a zero tail. For J equal to I an additional cycle is impossible by Angular §2, since it would give a pole strictly inside I. For the simple piece version a repetition at any fixed date is impossible by distinctness of the approximating segments of growing length.
* If $X_0\to\infty$, divide by A and fix the limiting initial ratio $L>0$ and all fixed subsequent parity bits along a subsequence. Then $X_k/A\to y_k=L\,3^{q_k}2^{-k}$, where $q_k$ is the number of ones in the first k limiting bits. The additive terms disappear at each fixed k. Hence
$$
                  v_k=y_{k+2}-y_k,\qquad |v_k|\asymp y_k
                             \quad(k\ge0),                        \tag{4}
$$
where v now denotes the shifted limit. We finish by excluding a gap for this possibility. There is no assumption that the limiting bits belong to an ordinary trajectory.

## 3. Excluding the large height limit at a cut

The negative half need not match (4). Apply the logarithmic integral argument of Radii §2 directly to the **whole** v. In detail, after rotating frequencies put its distribution in a compact interval strictly inside $(-\pi,\pi)$ in radians. Use a cutoff equal to one around the support. Pairing with this cutoff times $e^{-izt}$ in radians gives an entire f with $|f(k)|=|v_k|$ and
$$
            |f(z)|\le C(1+|z|)^4 e^{B|\operatorname{Im} z|},
                        \qquad B<\pi .
$$
Four integrations by parts suffice because $v_k=O((1+|k|)^2)$. The function $e^{iBz} f(z)/(z+i)^4$ is bounded and holomorphic in the upper half-plane, so the sub-mean argument gives
$\int_{\mathbb R} \log^-|f(t)|\,dt/(1+t^2)<\infty$.

If $y_n\le\exp(-\delta n)$ infinitely often for some $\delta>0$, bounded successive ratios in (4) imply exponentially small $|v_k|$ throughout $|k-n|\le\epsilon n$ for small enough fixed $\epsilon>0$. The sampling argument in Radii §2 gives exponential smallness on $|t-n|\le\epsilon n/2$. Indeed in its estimate of the far sum keep **four** inverse distance factors for summability against the quadratic growth of v. The resulting loss is polynomial in n and the remaining exponential factor is unchanged. Disjoint such intervals contradict the logarithmic integral. Consequently $\log y_n=o(n)$, using also the polynomial upper bound.

Now $Y(z)=\sum_{k\ge0}y_k z^k$ continues through some open arc by (4) and the gap. The determinant argument of Radii §3 from (6) to the eventual ratio recurrence applies to $Y/L$, with $b=1$ and $\alpha=\log_3 2$. It needs only this continuation, subexponential upper and lower bounds, and the displayed arithmetic form. A periodic tail of the ratios of $y_k$ would have unit product over one period by $\log y_n=o(n)$, forcing $3^q=2^p$ with $p>0$. This contradiction proves (1) and (2).
