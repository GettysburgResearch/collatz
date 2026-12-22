# Sparse frequencies and the cost of amplifying them

**PROPOSED.** We try to prove [Single (3)](SINGLE.md) by averaging over nearby binary classes. The unscaled average is exponentially small. After explicit normalization, even a **linearly sized** list of frequencies in the original word length still suffices, and a failure would force divergence to minus infinity for one fixed modulation. The pointwise lower estimate in (5) is **OPEN**. The finite calculation also rules out a nonnegative class mean as a proof strategy.

## 1. Project first, then rescale

Keep the notation of Single. For $5\le r\le 7s$ retain only frequencies divisible by $2^{7s-r}$, and put
$$
 \begin{split}
 B_s &= 2^{-7s}\binom{7s}{4s},\\
 D_{s,r}(v)&=\frac{1}{4B_s}
     \sum_{h=0}^{2^r-1} F(h/2^r)e(-(3v+1)h/2^r)
                             A_s(2^{7s-r}h).
 \end{split}                                                       \tag{1}
$$
The normalizing mass $B_s$ decays exponentially by the fair binomial tail bound. The original normalization $2^{-7s}$ inside A is untouched. Define
$$
    a=Q_r(3v+1),\qquad b=Q_r(3v),\qquad
    W_r(d)=(8/7)^d(6/7)^{r-d}.
$$
Uniformly in allowed v and $5\le r=o(\sqrt s)$,
$$
 \boxed{\quad D_{s,r}(v)=
           (W_r(a)-W_r(b))\big(1+O(r^2/s)\big).\quad}               \tag{2}
$$
This is a relative estimate even at near cancellation, with exact zero for $a=b$.

To see this, average the full sum $R_s(v')$ over $v'=v\bmod 2^r$ in a complete period modulo $2^{7s}$. All are allowed. Since 3 is odd, the surviving frequencies are precisely those in (1), with no extra factor. Apply Single (2) before averaging. For each of $3v'+1,3v'$ separately, the high bits are now uniform conditional on the low r bits. The remaining parity bits are therefore fair by parity lifting. Independence **between** the two arms is unnecessary. For $J\sim\mathrm{Bin}(7s-r,1/2)$ this gives the exact identity
$$
             4B_s D_{s,r}(v)=
                  \Pr(J\ge4s-a)-\Pr(J\ge4s-b).                    \tag{3}
$$
If $a>b$, sum point masses at $4s-d$ for $b<d\le a$. If $b>a$, interchange them and negate. With $(x)_i=x(x-1)\cdots(x-i+1)$, the individual ratios are
$$
   \frac{\Pr(J=4s-d)}{B_s}
         =2^r\frac{(4s)_d(3s)_{r-d}}{(7s)_r}
         = W_r(d)(1+O(r^2/s)).                                    \tag{4}
$$
For the estimate expand the logarithms of the factors after taking out their leading powers. Their absolute errors sum to $O(r^2/s)=o(1)$. All summands have one sign, and $W_r(d)-W_r(d-1)=W_r(d)/4$, proving (2).

## 2. A sparse, signed, unbounded obstruction

In fact there is a dichotomy **uniform over all** $5\le r\le7s$ as $r\to\infty$. Put
$$
 \rho=\sqrt{48}/7<1,\qquad
 \lambda=(6/7)(4/3)^{4/7}>1 .
$$
The second inequality follows by raising to the seventh power. Then
$$
 \begin{array}{ll}
  \text{every start hits} &\Longrightarrow
       D_{s,r}(v)=O_v(\rho^r)\quad\text{for every fixed allowed v},\\
  \text{any positive miss} &\Longrightarrow
       D_{s,r}(v)\le-c_v\lambda^r\quad\text{eventually for some fixed allowed v}
 \end{array}
$$
with $c_v>0$. In particular for **any** choice $r=r(s)\to\infty$ in that range,
$$
 \boxed{\quad \text{Collatz}
      \iff\forall\,v\text{ allowed},\quad
                    \limsup_{s\to\infty} D_{s,r(s)}(v)>-\infty .\quad} \tag{5}
$$
Taking $\max(5,\lfloor\log_2 s\rfloor)$ uses at most s frequencies for $s\ge32$. The choice may even depend on v. Under the second alternative one common v works for all choices once r is large enough.

For a proof write $N=7s-r$, $\beta=4/7$, and let $\pi_N$ denote the $\mathrm{Bin}(N,\beta)$ mass. The exact change of weights is
$$
 \Pr(J=j)=\pi_N(j)(6/7)^{-N}(4/3)^{-j},\qquad
 B_s=\pi_{7s}(4s)\lambda^{-7s}.
$$
The maximum of $\pi_N$ and its value at $\lceil\beta N\rceil$ are each comparable to $1/\sqrt{N+1}$ by Stirling's formula, including $N=0$ separately. If x hits, $d=Q_r(x)=r/2+O_x(1)$. Summing a geometric series above $4s-d$ gives
$$
 \frac{\Pr(J\ge4s-d)}{B_s}
     \ll \sqrt{\frac{7s+1}{N+1}}\ W_r(d)\ll_x\rho^r
$$
whenever the tail is nonempty. Indeed then $4s-d\le N$ forces $N\ge s-O_x(1)$, absorbing the square root. For an empty tail the same final bound is automatic.

On a miss $d\ge pr-O_x(1)$ for $p=\log2/\log(10/3)>4/7$ by [Window (11)](WINDOW.md) and $2^7 3^4>10^4$. For r sufficiently large in terms of x, we have $4s-d\le\beta N$ for **all** the indicated s. Keeping the mass at $\lceil\beta N\rceil$ alone gives
$$
 \frac{\Pr(J\ge4s-d)}{B_s}
       \gg \sqrt{\frac{7s+1}{N+1}}\lambda^r
       \ge \lambda^r .
$$
Here the final inequality compares the expression after the implied constant with $\lambda^r$. By the directed descent in Single §2 any miss forces an allowed v for which v hits and $3v$ misses. Then $3v+1$ hits since $T(3v+1)=T(v)$. Apply (3). No bound on the time before a fixed hit entered the argument.

The calculation has a cost. In the sparse regime $r=o(\sqrt s)$ the sum without the normalization is $O(B_s(8/7)^r)$ uniformly even in the failure case. With the normalization (3) can be evaluated by two r-bit counts and binomial sums. Reducing the number of frequencies does not reduce the precision burden of the normalized sum or supply control of ordinary high counts. The unnormalized deletion estimate in [Energy §3](ENERGY.md) concerns a different cut and no such amplification.
## 3. A sign check that goes against one possible proof

Over $v=21\bmod32$, the counts at date five on $3v+1,3v$ are $0,5$. Thus the mean of $R_s$ is **strictly negative for every s** by (3), since the integer interval $[4s-5,4s-1]$ meets $[0,7s-5]$. On $v=7\bmod8$ the corresponding counts at date three are $2,1$, giving a strictly positive mean. Here (3) still holds for $r=3$ because this entire class is allowed. Both means have magnitude of order $B_s$, with nonzero leading constants from (2).

Exact totals over the indicated classes in one period, checked by [check_diagonal.py](check_diagonal.py), are

| s | class | negative | zero | positive | signed sum |
|---|---|---:|---:|---:|---:|
| 1 | 7 mod 8 | 0 | 10 | 6 | 6 |
| 1 | 21 mod 32 | 4 | 0 | 0 | −4 |
| 2 | 7 mod 8 | 41 | 1504 | 503 | 462 |
| 2 | 21 mod 32 | 458 | 52 | 2 | −456 |

More generally, for a fixed r the limiting normalized signed mean on a class is $W_r(a)-W_r(b)$. On refinement each W separately is a nonnegative martingale in the low bits, because its two children have multipliers $6/7,8/7$ in some order. For uniform binary digits both martingales tend to zero almost surely by the law of large numbers on each marginal parity stream. All fixed positive integers together have measure zero under this law. The almost sure statement leaves exactly the pointwise problem in (5).
