# Effective interval compression on a linear clock

**PROPOSED.** The following is an explicit power saving for one finite counting problem. It uses the effective estimate in [Collision §2](COLLISION.md) from [Bugeaud, Theorem 3](https://doi.org/10.1023/A:1015825809661). The arithmetic source has been consulted for its hypotheses and constants. No formal verification or independent proof of that external theorem is claimed.

As in [Collision](COLLISION.md), let $T$ be the shortcut map on nonnegative integers. Let $q_j$ count the odd steps among the first $j$, $L=\log_2 3$, $D_j=Lq_j-j$, $\theta=h_2(1/L)$. For nonnegative integers $h,k$, put
$$
G_h(k)=\sup_{a\in\mathbb Z_{\ge0}}
\#\{(T^h(x),q_h(x)):a\le x<a+2^k\}.
$$
This $k$ is a bit length. The order of objectives is to keep the actual start interval, allow all translations and use one clock with the odd count attached.

### Result

With $\gamma=2^{-39}$ and $\beta=\theta-\gamma$,
$$
\boxed{\qquad G_{29k}(k)\le 2^{26}\,2^{\beta k}\qquad(k\ge0).\qquad} \tag{1}
$$
For $k\ge2^{44}$ the factor $2^{26}$ can be removed. Separately, for $k\ge2^{43}$, an interval of $2^k$ consecutive nonnegative starts has at most
$$
2^{(\theta-2^{-36})k} \tag{2}
$$
whose every $D_j$ through $2k-\lfloor k/8193\rfloor$ is at least $-2^{-37}k$. Thus the power saving also applies before merging, for the indicated barrier.

[Lyapunov Weaver, paper 28 v3, Theorem A](https://rstation.ai/problems/collatz/papers/28) already gives an unspecified positive power saving at the clock $k^2$, with an ineffective threshold. Its Theorem 1 gives the effective logarithmic refinement using a two-sided barrier. [Critical](CRITICAL.md) records a shorter proof of that rate for synchronized-injective sets. The proof here combines the finite collision argument with a geometric sequence of elementary compression exponents. [Weaver, paper 93 v1, §8](https://rstation.ai/problems/collatz/papers/93) already gives a much larger **numerical** gain $1/351$ for labelled compression with an ineffective threshold, used also in [paper 102 §2](https://rstation.ai/problems/collatz/papers/102) and [PR 238, Stationary Trace §1](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/occupation/STATIONARY_TRACE.md). The focus here is an explicit bound and clock without the ineffective separation input. We do not claim the best exponent or certify those manuscripts.

## 1. An elementary approach to the entropy exponent

Write $\lambda=L^{-1}\log_2(\alpha/(1-\alpha))$ with $\alpha=1/L$, so $1/4<\lambda<1/2$ and $9/10<\theta<1$. Define $b_0=1$ and
$$
b_{r+1}=\theta+\frac{\lambda}{\lambda+b_r}(b_r-\theta).
$$
Then
$$
G_{rk}(k)\le64\,2^{b_r k}\qquad(r,k\ge0). \tag{3}
$$
The result is immediate for $r=0$. Given the estimate at $r$, run the first $k$ steps, grouping by weight $q$ and putting $D=Lq-k$. Each group has at most $2^{\theta k-\lambda D}$ original starts by the Bernoulli bound in Collision §1. Their $k$-step endpoints have diameter less than $2\cdot3^q$. When $D\le0$, they fit in at most four integer intervals of length $2^{\lfloor Lq\rfloor}$. Since $q$ is constant in the group, the sizes of later labelled images in each interval are at most $64\,2^{b_r(k+D)}$ by induction and $\lfloor Lq\rfloor\le k$. The labelled image count never increases with more steps, because a pair $(y,q)$ evolves deterministically.

Consequently each group contributes at most
$$
\min\{2^{\theta k-\lambda D},\,256\cdot 2^{b_r(k+D)}\}.
$$
For $D>0$ this simply uses the first term. At the real intersection point the common value is $256^{\lambda/(\lambda+b_r)}2^{b_{r+1}k}$. Sum the smaller term to either side on the arithmetic progression of step $L$. The geometric factors total at most
$$
(1-2^{-\lambda L})^{-1}+(1-2^{-b_r L})^{-1}<5.
$$
Since $\lambda/(\lambda+b_r)<3/8$, $5\cdot256^{3/8}=40<64$, proving (3). In particular $b_{27}-\theta<(3/8)^{27}/10<2^{-41}$. We will use
$$
G_{27k}(k)\le64\,2^{(\theta+2^{-41})k}. \tag{4}
$$

## 2. Two windows and the power saving on original starts

Let $k\ge2^{43}$ and set
$$
\ell=\lfloor k/8193\rfloor,\quad p=k-\ell,\quad
H=2^{-37}k,\quad f=2^{-18}.
$$
Then $8192\ell\le p\le8193\ell$, $p>0.99k$, and $k\le16385\ell$. Count starts with $D_j\ge-H$ through time $k+p$. These starts have $q_k>\ell$. Split their first $k$ bits as $uv$ of lengths $p,\ell$, with weights $a,c$ and total $q=a+c$.

There are at most $2^{\theta k-2^{-27}k}$ starts with $D_k>2^{-25}k$ by the Bernoulli bound and $\lambda>1/4$. Among all starts with $D_k\ge-H$ the number with $D_p-D_k>2^{-24}k$ is at most
$$
2^{\theta k+\lambda H}
\exp\left(-\frac{2\,(2^{-24}k/L)^2}{\ell}\right)
\le 2^{\theta k-3\cdot2^{-37}k}. \tag{5}
$$
Indeed the exponent in the probability bound is Hoeffding's bound for the lower binomial tail of the last $\ell$ independent Bernoulli-$\alpha$ bits. This use of independent bits counts words, each having probability at least $2^{-\theta k-\lambda H}$ in the retained range. For the last inequality use $L<8/5$, $\ln2<0.7$, $\ell\le k/8193$ and $2\cdot8193/((8/5)^2\cdot0.7)>8192$.

For all remaining weight pairs,
$$
(D_p)_+\le3\cdot2^{-25}k,\qquad
\lambda(D_p-D_k)\le 2^{-25}k .
$$
Apply [Collision (6)](COLLISION.md) to each weight pair. Its first exponent is at most $-2^{-25}k$ because
$$
h_2(f)\le f\log_2(e/f)<20\cdot2^{-18},\qquad
\theta\ell>0.9p/8193.
$$
In the second term $\rho^{fp}<2^{-fp/20}$ and $fp/20>6\cdot2^{-25}k$. After the positive exponents $(1+\lambda)H+(D_p)_++\lambda(D_p-D_k)$ the exponent is still at most $-2^{-25}k$. The count for one weight pair is therefore at most $\sqrt{11k}\,2^{\theta k-2^{-26}k}$. Summing at most $(k+1)^2$ choices gives at most $2^{\theta k-2^{-35}k}$ for the indicated $k$.

Combining the three estimates proves (2), since $H\ge64$. The same $k$-bit word and the same ordinary start were used throughout. There is no inference of a fresh independent distribution after the first $k$ steps.

## 3. Earlier crossings

Keep $k\ge2^{43}$. Starts outside (2) have a first date $1\le j\le k+p$ with $-H-1\le D_j<-H$, since each step loses at most one. For a fixed $j$ there is at most one weight $q_j$ because the spacing is $L>1$. Let $C=2^{D_j}$. The affine correction on the earlier prefixes gives
$$
T^j(x)=C\left(x+\sum_{i<j}\frac{u_i}{3}\,2^{-D_i}\right),
\qquad 0\le \sum_{i<j}\frac{u_i}{3}\,2^{-D_i}\le j2^H/3.
$$
All endpoints at this date therefore lie in a common interval of width at most $2^{k-H}+2k/3\le2^{k-H+1}$. They are covered by $2^{k'}$ consecutive integers with $k'=\lceil k-H+1\rceil\le k-H+2$. The original left endpoint is multiplied by the exact $C$ before taking the cover. The weight at the crossing is fixed, and $29k-j\ge27k'$. Thus (4) gives
$$
G_{29k}(k)\le
2^{(\theta-2^{-36})k}
+2k\cdot64\cdot 2^{(\theta+2^{-41})(k-H+2)}. \tag{6}
$$

Relative to $2^{\beta k}$ the second term has base-two log at most
$$
\log_2 k+9-(0.9-1/4-1/16)\,2^{-37}k .
$$
This is decreasing for $k\ge2^{43}$, less than 15 there and less than $-20$ for $k\ge2^{44}$. The first term has ratio at most $2^{-7\gamma k}$. For $k<2^{43}$ use (4), with
$$
64\cdot 2^{(\gamma+2^{-41})k}\le 2^{26}.
$$
This proves (1) and the sharper large-$k$ version.

## 4. Ordinary implications

* On any set for which each $T^j$ is injective, (1) bounds the count in every translated interval of $2^k$ consecutive integers. It also applies to any finite simple segment with an additive $29k$ allowance for its terminal part, since the remaining starts have distinct images at that time. In the layered setting of [Critical §2](CRITICAL.md) with at most $d$ deletions per step one can add **$29kd$** instead. Each retained partial composition is injective, so at most $d$ additional starts are lost per step.
* In an escaping orbit, the diameter of any $N\ge2$ distinct states is $\gg N^{1/\beta}$. The sum of $|x-a|^{-s}$ over all its states of distance at least $Y\ge1$ from any fixed real $a$ is $O_s(Y^{\beta-s})$ for $s>\beta$ by dyadic summation. At a future minimum $m$, the all-time supercritical restart in [Critical §3](CRITICAL.md) therefore lies in $[m,m+O(m^\beta)]$. For a positive cycle of minimum $m$ and shortcut length $n$ with $q$ odd steps, one gets $0<n\ln2-q\ln3=O(m^{\beta-1})$ by multiplying around one lap.
* If a start $x\ge k^2$ never goes below $x/2$ through time $k+p$, then each log correction from the odd additions is at most $2/(3x\ln2)$, in base two, so $D_j\ge -1-4k/(3x\ln2)\ge-2$ in this range for large $k$. Thus (2) bounds actual halving failures in the interval up to an additive $k^2$ for the small starts. This statement concerns individual starting heights as barriers.

**Open.** A path can remain sparse and retain one congruence-compatible ordinary launch. A bound for all of its distinct states does not bound the full predecessor population. The two-window argument does not force one given positive start to halve and gives no contradiction for a fixed positive cycle. No claim of mathematical priority is made.


## Finite checks

Run [check_window.py](check_window.py) with Python 3. The checks cover elementary constant inequalities, 87,380 word and shift pairs, 36,576 starts in short translated windows, 34,810 paired rows including diagonal pairs, and 237 sampled long-clock valuations. The short examples deliberately violate the suffix length ratio. Three of their 735 tested families fail the injectivity test, a control against extending it to arbitrary length ratios. No all-depth statement follows from these checks.
