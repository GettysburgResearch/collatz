# A sharp one-sided law for every additive offset

**PROPOSED, conditional on the two clock bounds in [Two groups §1](../dual/TWOGROUP.md).** Those bounds trace to [Weaver 124](https://rstation.ai/problems/collatz/papers/124/v1) and [Weaver 13](https://rstation.ai/problems/collatz/papers/13/v1). We use the uniform clock comparison of [Haar offset §3](HAAROFFSET.md). The upper bound on K and the lower bound on the distribution function do not need joint trit mixing. The typical case of equality in Haar offset uses that additional input.

## 1. The estimate

Keep $X,D,\Delta_t,\sigma_D,K(D)$ of Haar offset. Thus X is a binary Haar integer, $\Delta_t$ is the difference of the two cumulative odd counts from $X+D,X$, and $\sigma_D$ is their first simultaneous merger in count and value. For $H\to\infty$ put
$$
        \alpha=\log_2 3,\qquad d=2-\alpha,\qquad N=2\log_2 H/d,
        \qquad A(s)=\frac2\pi\arcsin\sqrt{(1-1/s)_+},\quad s>0.
$$
For each fixed C, uniformly over all integers $|D|\le CH$,
$$
     \boxed{\qquad K(D)\le(1+o(1))\sqrt{N/\pi},\qquad
                 \Pr(\sigma_D\le sN)\ge A(s)-o(1)
                         \quad\text{uniformly for }s>0.\qquad}                \tag{1}
$$
The constants are sharp in the sense of [Haar offset (1)](HAAROFFSET.md). In §4 we give a strict improvement for displacements near multiples of large powers of two.

Our main ingredient concerns every time t, with **no bound on D**. If Z is standard normal then
$$
    \boxed{\quad\limsup_{t\to\infty}\sup_{D\in\mathbb Z}\sup_{r\ge0}
       \left[\Pr\left(|\Delta_t|\ge r\sqrt{t/2}\right)-\Pr(|Z|\ge r)\right]
                    \le0.\quad}                                                \tag{2}
$$
A count tie can last for a long time at specially chosen displacements. Away from ties the mixed clock runs asymptotically at half speed on a macroscopic time interval. To obtain (2), it suffices to charge the mixed steps close to zero and to keep the sign of the effect of waiting there.

## 2. Counting mixed steps

Let $I_j$ indicate that the parities for the step from date j to date $j+1$ are unequal. It is known at date j because the two parities are predictable permutations of a single fresh bit. On such a step the difference makes a fair sign jump, and it otherwise stays fixed. The embedded jumps can be realized as a simple symmetric random walk $S_l$ starting at zero, extending the signs independently beyond the jumps that occur. For example, provide fresh independent signs from one stream at mixed steps and another at shared steps, reversing each sign if needed. Each mixed step uses the next unread sign from the first stream. Consequently
$$
 \mathbb E\sum_{j<t} I_j\mathbf1_{|\Delta_j|\le v\sqrt t}
       \le\sum_{l<t}\Pr(|S_l|\le v\sqrt t)\ll vt+\sqrt t .                    \tag{3}
$$
This bound follows from the maximum binomial mass. It counts visits in **mixed** time, without counting holds.

For a deterministic block $[b,b+L)$ in $[0,t)$ of length $L\asymp t$,
$$
    \mathbb E\left[\mathbf1_{\min_{b\le j\le b+L}|\Delta_j|>1}
        \left|\sum_{b\le j<b+L}I_j-L/2\right|\right]=o(t),                    \tag{4}
$$
uniformly in D. Indeed condition at b with initial gap between 2 and t. For every fixed $\eta>0$ test [Two groups (3)](../dual/TWOGROUP.md) at positive multiples of $w=\lfloor t/\log^2 t\rfloor$ up to L, with $K=t+2$. The union of errors is $o(1)$. Each such mixed index l completed by the first gap of size at most one has completion time $2l+O(\eta l)$, counted from b. Up to this stop the gaps through the block are at most t. By the shared-run estimate of [Haar offset §3](HAAROFFSET.md), a union over the possible starting dates of a shared run excludes runs longer than $C_1\log t$ with error $o(1)$ for sufficiently large fixed $C_1$. On the event of (4) the time remaining after the largest completed mesh index in the block, or after entry if there is none, is thus $O(w\log t)$. The mixed count differs from that mesh index by at most w. This bounds the left side of (4) by $O(\eta t)+o(t)$, proving the claim. All bounds are uniform over the entry intercept.

## 3. Backward heat comparison

Let f be a bounded even smooth function on the line, nondecreasing on the positive half-line, with bounded derivatives through order four. Set
$$
           h(u,y)=\mathbb E f(y+\sqrt{1-u}\,Z),\qquad
           0\le u\le1,\qquad Y_j=\sqrt{2/t}\,\Delta_j.
$$
Then $h_u=-h_{yy}/2$ and $h_{yy}(u,0)\ge0$. For the latter, each normal translate has minimal probability of lying outside a centered interval when its mean is zero. Thus $h(u,\cdot)$ is minimized at zero. The derivative bounds give $h_{yy}(u,y)\ge-C_f|y|$ uniformly. With the information at date j the expected change in h is
$$
     \mathbb E\left[h((j+1)/t,Y_{j+1})-h(j/t,Y_j)\mid\mathcal F_j\right]
              =t^{-1}(I_j-1/2)h_{yy}(j/t,Y_j)+O_f(t^{-2}).                  \tag{5}
$$
This uses the symmetric mixed sign and the backward heat equation, with the fourth derivative bounding the remainder.

Partition $[0,t]$ into m deterministic blocks of lengths $t/m+O(1)$ with m fixed for now. With probability at least $1-O(m e^{-c\epsilon^2m})$ for large t, every $Y_j$ is within $\epsilon$ of its block's initial value. This follows from the martingale maximal inequality with bounded increments on each block. The complementary event contributes $O_f(m e^{-c\epsilon^2m})$ to the sum of the main terms of (5) since their absolute sum is bounded.

On this good event, in a block starting with $|Y_b|>2\epsilon$, the gap stays above one for large t. Replace $h_{yy}(j/t,Y_j)$ by $h_{yy}(b/t,Y_b)$ with cost $O_f(\epsilon+1/m)$ in the normalized sum over all such blocks. The remaining terms on them have total expectation $o(1)$ in absolute block sums by (4). In each other block $|Y_j|\le3\epsilon$. The shared steps then contribute at most $O_f(\epsilon)$ in the normalized sum because $h_{yy}(j/t,Y_j)\ge-3C_f\epsilon$. The mixed steps contribute at most $O_f(\epsilon+t^{-1/2})$ in expectation by (3).

Sum (5), first take t large at fixed $m,\epsilon$, then let m grow and finally decrease $\epsilon$ to zero. This proves
$$
                  \limsup_{t\to\infty}\sup_D \mathbb E f(Y_t)
                                   \le \mathbb E f(Z).
$$
Approximate $\mathbf1_{|y|\ge r}$ for fixed $r>0$ from above by such smooth functions, and use continuity of the normal distribution. A finite grid with small tail and small changes of the normal probability between adjacent points gives (2), including $r=0$.

For (1), apply (2) at $t_+=\lceil N+N^{4/5}\rceil$. The second moment of $Y_{t_+}$ is at most two by the martingale bound, so uniform integrability and [Haar offset (6)](HAAROFFSET.md) give the asserted upper bound on K. For fixed $s>1$, the proof of Haar offset (5) and the merger comparison immediately following it give
$$
           \Pr(\sigma_D\le sN)=
             \mathbb E\operatorname{erfc}
                    \left(\frac{|\Delta_{t_+}|}{\sqrt{(s-1)N}}\right)+o_s(1)
                                                                                \tag{6}
$$
uniformly for $|D|\le CH$. Indeed the upper and lower comparisons use contact deadlines $sN$ and $(s-\epsilon)N$, and the resulting two functions of the gap differ by $O_s(\epsilon)$ uniformly as $\epsilon\to0$. No typicality estimate on $\Delta_{t_+}$ is needed in this step. The decreasing function of the absolute normalized gap in (6) now gives a lower bound $A(s)-o(1)$ by (2). For $s\le1$ the bound is immediate. Monotonicity and continuity of A give uniformity in s by a finite grid, proving (1).

## 4. Arithmetic exceptions

Let $D\to\infty$, take $H=D$ and suppose
$$
          D=2^m h+e,\qquad h\in\mathbb N,\quad
          \log_2(2+|e|)=o(\log_2 D),\qquad
          m/\log_2 D\to q\in[0,1].
$$
Here m is a nonnegative integer. Then
$$
  \limsup \frac{K(D)}{\sqrt{N/\pi}}\le\sqrt{1-dq/2},\qquad
  \liminf \Pr(\sigma_D\le sN)
                \ge A\left(\frac{s-dq/2}{1-dq/2}\right)
                    \qquad (s>1).                                             \tag{7}
$$
Indeed first replace D by $D'=2^m h$. The triangle inequality gives $|K(D)-K(D')|\le K(e)$ by translation invariance of binary Haar law. At any deadline t the merger probabilities differ by at most $\Pr(\sigma_e>t)$, since agreement in value and count at that date is an equivalence relation. These errors are negligible on the scales of (7) by Haar offset §2.

The first m steps at displacement $D'$ have identical parities and no merger in value. At their end the difference is $3^J h$ with $J\sim\operatorname{Bin}(m,1/2)$ and the lower input conditionally Haar. Thus $K(D')=\mathbb E K(3^J h)$ and $\sigma_{D'}$ has the law of $m+\sigma_{3^J h}$ with a fresh conditional experiment. By binomial concentration,
$$
                 \frac{\log_2(3^J h)}{\log_2 D}\ \longrightarrow\ 1-dq/2
                           \qquad\text{in probability}.
$$
Use (1) at the new displacement, with the uniform bound of Haar offset §2 on tails, to prove (7). In particular for $D=2^m$ and even $D=2^m\pm1$ both inequalities strictly improve the typical limits of Haar offset. The conclusion concerns the binary experiment. Transferring it beyond the range of available binary digits in an ordinary source interval requires further arguments.
