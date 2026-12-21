# Where the signed Fourier contribution lives

**PROPOSED, SOURCE-QUALIFIED.** This is a consequence of [Ballot](BALLOT.md) and [Reflection](REFLECTION.md) with their inputs. All word sums here use $t=m^3$, $h=m^2$, $N=2^t$ and the first centered height h at t. Put $\mu=1-\tfrac12\log_2 3$ and
$$
       L=\left\lfloor 2^{(1-\mu)t+h/16}\right\rfloor,\qquad
       H=\left\lceil 2^{(1-\mu)t+4h}\right\rceil .
$$
Thus $2H<N$ for large m. Define $d(u)=2(1-u/2)_+-(1-u)_+$ for $u\ge0$. This equals one up to 1, then decreases linearly to zero at 2. With the ordinary positive success density p we have
$$
  \boxed{\displaystyle
    -\frac{2\pi}{N}
      \sum_{L<a<2H}\big[d(a/H)-d(a/L)\big]
            \sum_w \sin(2\pi a x(w)/N)
             \longrightarrow p\log(4/3).}                       \tag{1}
$$
In particular the band is exponentially far from both zero and the full modulus on the frequency scale. Its center on the log scale is $\tfrac12 t\log_2 3+O(h)$. The weighted **signed** sum has magnitude at least a positive constant times N for large m, even without Collatz, since the terminal 4 supplies positive successful density by Flux. The unresolved lower bound on the normalized expression is $\log(4/3)$. An estimate proving cancellation down to $o(N)$ here would be false.

## 1. Location in ordinary size

Let $r=\min(x,N-x)$ and use both maps as in Reflection. There are constants $C,c_1>0$ such that
$$
    \sum_{\substack{w:\ \log_2 r\notin
        [\mu t-3h,\ \mu t-h/8]}}\frac1r
                    \le C\exp(-c_1 m).                           \tag{2}
$$
For each word use the sign whose launch is r. In both proofs of the ballot formula, discarded paths with $J\ge t$ or $|h-k|>h/100$ cost $O(t\exp(-c_2h^2/t))$ by Concentration (1) with the smaller fixed threshold. Also discard $y>2^{h/100}$ by the terminal tail times $O(h)$, as in Ballot §3. For the rest,
$$
   \log_2 r=\mu(t-s_k)-\tfrac12\gamma(h-k)+\log_2 y+O(1),
            \qquad k\le s_k\le10k+2.
$$
With $0.99h\le k\le1.01h$ and $0\le\log_2 y\le h/100$, the claimed interval follows directly for large m. This proves (2) with no assumption on the relative speeds of the two maps.

## 2. An exact low frequency cancellation

For an integer $b\ge1$ put
$$
 F_b(x)=\frac{2\pi}{N}\sum_{a=1}^{b-1}(1-a/b)\sin(2\pi ax/N),
             \qquad D_b=2F_{2b}-F_b .
$$
Summing a finite geometric progression and its derivative gives
$$
 F_b(x)=\frac{\pi}{N}\cot(\pi x/N)
          -\frac{\pi\sin(2\pi b x/N)}{2Nb\sin^2(\pi x/N)}.
$$
By this formula and the trivial coefficient bound,
$$
 |D_b(x)|\ll\min(b/N,1/r),\qquad
 |D_b(x)-(\pi/N)\cot(\pi x/N)|\ll N/(br^2).
$$
For the first bound use $b/N$ when $br\le N$ and the explicit formula otherwise. On the interval in (2), $Lr/N\le 2^{-h/16}$ and $Hr/N\ge 2^h$. Thus $D_H-D_L$ differs from the cotangent kernel by $O(2^{-h/16}/r)$ there. The entire reciprocal sum of $1/r$ stays bounded by Ballot and Reflection. Outside this interval use (2) and $O(1/r)$. Consequently replacing the kernel in Reflection (1) costs $O(\exp(-c_3m))$. The Fourier coefficients of $D_H$ and $D_L$ coincide through L, so the difference is exactly the band used in (1). This proves the claim.

The exponent in the replacement error does not give a rate of convergence to the basin density. That rate can still depend on the as yet uncontrolled terminal maxima in Ballot (7).
