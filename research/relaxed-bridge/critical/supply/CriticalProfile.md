# Rayleigh and Maxwell profiles at a fixed Haar address

**Explore · PROPOSED.** This extends [CriticalAverage](CriticalAverage.md)
to the distribution of terminal costs. The observation here
holds a **trit source** fixed and combines inverse words over
many lengths, using logarithmic weights. It differs from the
joint real and ternary observation of [Maxwell](../Maxwell.md).
All limits here are valid even if the derivative limit vanishes.

## 1. Two averaged measures

Use the walk $V_n$, gap law, trit admission, $\sigma$, $D$,
$F_n$, $D_n$, $c=\sqrt{2/\pi}/\sigma$ and harmonic sum $l_N$
of [CriticalAverage](CriticalAverage.md). With $\Delta_x$
denoting unit point mass, form at source $y$
$$
   \mathcal R_N=\frac1{l_N}\sum_{n=1}^N\frac1{\sqrt n}
             \sum_{|w|=n\ \mathrm{admitted}}
                    e^{-V_n}\Delta_{V_n/(\sigma\sqrt n)},
                   \qquad d\mathcal M_N(x)=\sigma x\,d\mathcal R_N(x).
$$
The second measure is signed at finite lengths. For almost
every source under Haar probability, weakly as finite measures
on the real line,
$$
 \boxed{\begin{aligned}
   d\mathcal R_N &\longrightarrow
              cD(y)\,x e^{-x^2/2}\mathbf1_{\{x>0\}}\,dx,\\
   d\mathcal M_N &\longrightarrow
              D(y)\sqrt{2/\pi}\,x^2 e^{-x^2/2}\mathbf1_{\{x>0\}}\,dx .
 \end{aligned}}                                                  \tag{1}
$$

## 2. A test function estimate

Use $X_k=x+V_k$ starting at $x\ge0$, $\tau$ the first passage
strictly below zero and $h(x)=x-\mathbb E_p X_\tau$.
Fix real $t$. For $j/2\le m\le j$,
$$
 \frac{\sqrt j}{h(x)}
   \mathbb E_p\left[\mathbf1_{\{\tau>m\}}
            \sin\frac{t X_m}{\sigma\sqrt j}\right]
    = \frac{t}{\sigma} e^{-t^2m/(2j)}
                   +O_t\left(\frac{1+x}{\sqrt j}\right).         \tag{2}
$$
Set $\theta=t/(\sigma\sqrt j)$, $\rho=t^2/(2j)$.
The functions $e^{-\rho(m-k)}\sin(\theta X_k)$ have one-step
conditional mean change $O_t(j^{-3/2})$ by
$\mathbb E_p e^{i\theta\delta_g}=e^{-\rho}+O_t(j^{-3/2})$.
Stop at $\tau\wedge m$. The total error in expectation is
$O_t(h(x)/j)$ by
$\mathbb E_p(\tau\wedge m)\ll h(x)\sqrt j$.
Therefore the unscaled expectation on the left of (2) is
$$
 e^{-\rho m}\sin(\theta x)
    -\mathbb E_p[\mathbf1_{\{\tau\le m\}}
                    e^{-\rho(m-\tau)}\sin(\theta X_\tau)]
    +O_t(h(x)/j).
$$
Since $|X_\tau|\le d_0$, the exit term before subtraction
equals $e^{-\rho m}\theta\mathbb E_p X_\tau+O_t(h(x)/j)$.
Indeed replacing the sine by its linear term costs $O_t(1/j)$,
changing the exponential costs
$O_t(j^{-3/2}\mathbb E_p(\tau\wedge m))$, and the omitted
exits after $m$ cost $O_t(j^{-1/2}\Pr_p(\tau>m))$.
Now $\sin(\theta x)=\theta x+O_t(x^2/j)$ and
$h(x)\asymp1+x$ prove (2).

## 3. Observing the address

Use the conditioned walk from fixed $a\ge0$ with expectation
$\mathbb E^+$ and address trits $Y_j$ as in
[CriticalAverage §3](CriticalAverage.md). Set
$$
   R_j(t)=\mathbb E^+\left[
          \frac{\sqrt j}{h(X_j)}\sin\frac{tX_j}{\sigma\sqrt j}
                            \ \bigg|\ Y_j\right],
       \qquad c_t=(t/\sigma)e^{-t^2/2}.
$$
Write $R_j$ without argument for the positive comparison in
that source, so $|R_j(t)|\le R_j$ and
$\mathbb E^+ R_j^2\ll_a1$.
For $i\le j/2$,
$$
 \left|\mathbb E^+[(R_i(t)-c_t)(R_j(t)-c_t)]\right|
                       \ll_{a,t}\sqrt{i/j}\quad(i\ge1).
$$
Indeed drop the conditioning of the second observable as the
first is known from $Y_j$. Next condition on the first $i$
gaps and use (2) with $x=X_i$, $m=j-i$. The conditional mean
of the unprojected observable differs from $c_t$ by
$O_t((1+X_i)/\sqrt j+i/j)$, so
$\mathbb E^+ X_i^2\ll_a i$ from [CriticalAverage (3)](CriticalAverage.md)
and Cauchy–Schwarz give the estimate. For $i>j/2$ use $O_a(1)$,
since $c_t$ is uniformly bounded.

The mean square error of $l_N^{-1}\sum_{j\le N}R_j(t)/j$ from
$c_t$ is therefore $O_{a,t}(1/l_N)$. Along
$N_k=\lceil e^{k^2}\rceil$ the errors are square summable in
expectation, giving convergence almost surely in the conditioned
address law. Interpolation to all $N$ uses
$\sum_{N_k<j\le N_{k+1}}R_j/j=o(l_{N_k})$ almost surely by
[CriticalAverage (4)](CriticalAverage.md) and
$l_{N_{k+1}}/l_{N_k}\to1$.

Thus on the set $D^a>0$ the same convergence holds Haar
almost surely, and also with each term multiplied by the
trit density factor $M_j^a$ and limit multiplied by $D^a$.
Indeed $M_j^a\to D^a$ and the absolute averages are bounded
there by the positive averages. On $D^a=0$ the corresponding
weighted averages vanish by absolute domination and
[CriticalAverage §4](CriticalAverage.md). The product is
$$
  M_j^a R_j(t)=
        \sqrt j\sum_{\substack{|w|=j\ \mathrm{admitted}\\\tau>j}}
                  e^{-V_j}\sin\frac{t(a+V_j)}{\sigma\sqrt j}.
$$
Take all nonnegative integer $a$ and rational $t$
simultaneously. Almost every Haar source admits some such
$a$ with no deletions and $D^a=D$. Removing the fixed shift
$a$ in the sine costs $o(1)$ in the normalized averages since
the positive averages converge and the change of the sine is
at most $|t|a/(\sigma\sqrt j)$. We conclude
$$
                \int\sin(tx)\,d\mathcal R_N(x)\to c_t D .
$$

## 4. Tightness and the derivative profile

On the same full set the total masses of $\mathcal R_N$ tend
to $cD$ by [CriticalAverage (1)](CriticalAverage.md).
Their first moments tend to $D/\sigma$ by $D_n\to D$ and
averaging with weights $1/n$. The negative parts of the
first moments vanish, since $V_n\ge-a$ on all admitted words
and $F_n\to0$. Thus absolute first moments are bounded,
giving tightness. Every weak limit is supported on $[0,\infty)$
because $-a/(\sigma\sqrt n)\to0$ and each fixed finite set
of lengths contributes vanishing mass.

Every such limit has the displayed sine transform on rational
$t$, hence on all real $t$ by continuity. It equals the
transform of the first measure in (1), by
$$
    \int_0^\infty x e^{-x^2/2}\sin(tx)\,dx
                              =\sqrt{\pi/2}\,t e^{-t^2/2}.
$$
Uniqueness of the Fourier transform applied to the difference
with its reflection identifies the measure away from zero.
Its total mass determines the possible atom at zero, which
vanishes here. This proves the first convergence in (1).
The limiting absolute first moment is $cD\sqrt{\pi/2}=D/\sigma$,
the same as the limit of the absolute first moments, so the
first moments are uniformly integrable by truncation.
Multiplication by $\sigma x$ gives the second convergence.

These statements give probability profiles after normalization
on the set $D>0$. Neither positivity nor a conclusion for a
given positive integer source follows from (1).
