# Detecting the entire excess from a short suffix

**PROPOSED, SOURCE-QUALIFIED.** Use [Law](LAW.md), [Meander](MEANDER.md), [Grid](GRID.md) and the arithmetic inputs there. This gives a direct separation on words. No estimate on the size, sign of the drift, or regularity of **individual blocks** of an escaping orbit is necessary.

Take the Catalan experiment of Law with $t=2n+1$, $h=1$, $Z_t=P_t(1)\log 2$. Keep any sequence of window lengths $m\to\infty$, $m=o(\sqrt t)$, and any positive thresholds $\sqrt m=o(a)$, $a=o(m)$. For clarity, one can take $m=\lceil\log\log t\rceil$ for large t and $a=m^{3/4}$. Write $D=2\,\#\{\text{ones in the last m letters}\}-m$. Then
$$
 \boxed{
       \frac1{Z_t}\sum_{D>a}\frac1{x_\pm(w)}
                   \longrightarrow 2\mu d_\pm,\qquad
       \frac1{Z_t}\sum_{D\le a}\frac1{x_\pm(w)}
                   \longrightarrow 1-\mu.}                       \tag{1}
$$
Here $d_+=1-p$ and $d_-=1$. Thus a vanishing upper bound even on a subsequence for just the first sum on the positive side, after normalization, suffices for Collatz. The same assertion with the reflected representatives is false. A uniform word passes this high-count filter with probability tending to zero on **both** sides.

## 1. What the long launches give

Under the fair law conditioned on first hitting 1 at t, $D=D_{t-m}$ has probability at d proportional to
$$
                      P_{t-m}(1,d)\frac{d}{m}p_m(d),
$$
with normalizing sum $p_t(1)/t$ in Meander's notation. By Meander (6) it gives probability at most
$$
        C\sum_{d>a} \frac{d^2}{m}p_m(d)=O(m/a^2)
$$
to $D>a$, using the fourth moment. This proves the uniform-word assertion.

For the ordinary large octaves of Law §2, first suppose $m\le K=\lceil t^{.08}\rceil$. At the end of the fair part before the exact K letters, at distance b, Meander §§2–4 bound the surviving mass from above by $C(b+2g)t^{-3/2}$ after the prefix average, with rapid total error. Indeed use the upper grid shift and (6) with the averaged first distance from (8)–(10). Here $g=O(t^{.001})$. Multiply by the probabilities of fair K-step first passage at the last letter with the requested suffix. The term with $2g$ costs $O(g/\sqrt K)$ relative to $t^{-3/2}$ by summing $bp_K(b)/K$. For the b term use
$$
                   \sum_{b\ge1}bP_{K-m}(b,d)=d
$$
by symmetry and stopping the distance martingale at zero. This includes $K=m$ by the identity kernel. It gives exactly the preceding fourth-moment bound up to a constant.

If $K<m<2K$, run that proof with the last stretch length $2K$ instead of K. The ordinary part of Grid and Meander is unchanged with a constant multiple at this scale. If $m\ge2K$, insert date $t-m$ into the grid, possible since the two lengths on either side exceed the mesh by a growing factor. On the upper comparison shift **all** distances up by $2g$ from the end of the hidden gap through $t-K$. If the observed distance is above a then its shifted distance d is above a. At this date the surviving mass in the comparison is at most $C d\,t^{-3/2}$ by (6) and the prefix bound, uniformly in d. At $t-K$ the shifted distance is $b+2g$ with $1\le b\le K$. The contribution relative to $t^{-3/2}$ is bounded, up to constants and rapid errors, by
$$
  \sum_{b=1}^K\frac bK p_K(b)
            \sum_{d>a}dP_{m-K}(d,b+2g).
$$
For a positive walk started at z and killed at zero,
$\sum_d d^3P_v(z,d)=z^3+3vz$, by expanding the one-step cube and using the stopped first moment. Bound the inner sum by this expression at $z=b+2g$ divided by $a^2$. The outer sum is then $O(m/a^2)$ by the second and fourth moments and $g=o(\sqrt K)$. This proves negligibility in all cases. Apply partial summation as in Law §2. All its other negligible contributions remain so under a filter.

## 2. What a failed terminal gives

Fix a terminal y with $M(y)=\infty$. The first dates $s_k$ of Law §3 satisfy $k\le s_k\le 10k+2$. Put $s_0=0$. Keep the central levels $\epsilon\sqrt t\le k\le A\sqrt t$ there. For large t the entire window is in the terminal suffix. At every level that misses the filter, $D\le a$, so
$$
          b_{s_k-m}(y)\ge k-\lceil a\rceil,\qquad
           s_k-s_{k-\lceil a\rceil}\ge m .
$$
Writing $l=\lceil a\rceil,\ B=\lfloor A\sqrt t\rfloor$, sum the second difference over all levels from l through B. It telescopes to at most $l s_B$. Hence the number of misses in the central range is at most
$$
                   \frac{l(10B+2)}{m}=o_A(\sqrt t).
$$
By Meander (3) each such level contributes $O(1/(ty))$ before normalization. The total normalized loss is $o_A(1/y)$. Law §3 controls all tails and the summation over y. For fixed successful terminals the central levels eventually do not exist. This proves the first limit of (1), and the second follows by subtraction.

The telescoping argument is essential. A global lower bound on the centered count need not give any positive lower bound on the centered count in each short terminal window. The averaging is over **first levels**, whose individual incoming weights are bounded on the proper scale.

## 3. A finite interpretation

Every retained word determines its launch by the modular formula in Law. One may compute the filter before any representative is evaluated. If the final m bits are required to form a particular string, they generally need not follow a fair law on a failed component. Only the threshold statement is proved. Nothing here forces the surviving positive representatives to be large enough to make their weighted sum vanish.
## 4. Even a fixed suffix suffices

A sharper count gives two **constant-size** tests. In this section m and the integer a are fixed with $1\le a<m$. Put
$$
 R_{m,a}=\frac{2}{m2^m}\sum_{\substack{a<d\le m\\d\equiv m\bmod2}}
                       d^2\binom{m}{(m+d)/2},\qquad
 L_{m,a}=1-\frac{18a}{(m-a)\sqrt e}.
$$
Let $A_t$ denote the filtered harmonic sum in (1) divided by $Z_t$ and $H_t$ the corresponding total divided by $Z_t$, for either sign. Then
$$
   2\mu d_\pm L_{m,a}\ \le\
   \liminf_t[A_t-(1-\mu)R_{m,a}]
   \ \le\ \limsup_t[A_t-(1-\mu)R_{m,a}]\ \le\ 2\mu d_\pm .     \tag{2}
$$

Indeed on large octaves the exact limiting fraction retained is $R_{m,a}$. To see this, apply the **two-sided** argument in Meander §4 inserting the fixed filter in its last K letters. The error is bounded by the unfiltered errors there, including the hidden hit. The leading sum of b times the filtered last-hit probability is $\sum_{d>a} d^2p_m(d)/m$ by the martingale identity in §1 here, against $1/2$ without filtering. This proves the large-launch assertion.

At a failed terminal let $E_k=s_k-k$, increasing weakly with $E_k\le9k+2$. For every miss with $k\ge m$,
$$
                     E_k-E_{k-a}\ge m-a .
$$
Summing gives at most $(9B+2)a/(m-a)$ misses between m and B. The limiting normalized weights on k within this terminal are the mesh samples of $f(u)=u e^{-u^2/2}$ at $u=k/\sqrt t$ with mesh $1/\sqrt t$, as in [Slopes §1](SLOPES.md). Here this applies also to t-dependent sets because the kernel estimate of Law is uniform on compact positive u intervals with summable tails. Majorize f by the decreasing function $\sup_{v\ge u} f(v)$, equal to $e^{-1/2}$ through 1 and f thereafter. By summation by parts and the prefix bound, the proportion missed has limsup at most
$$
      \frac{9a}{m-a}\int_0^\infty\sup_{v\ge u} f(v)\,du
                            =\frac{18a}{(m-a)\sqrt e}.
$$
The finitely many small k are negligible. Sum using Law §3 to obtain (2).

* With $m=13,a=1$ the test retains at least eight ones among the last thirteen. Here $L_{13,1}>0.09$. Equality of the liminf of $A_t$ to the computed baseline $(1-\mu)R_{13,1}$ is equivalent to Collatz on the positive side.
* With $m=1024,a=66$ the test retains at least 546 ones. Here $R_{1024,66}<.223$ by integer summation, and $L_{1024,66}>.247$ using $e>2.718$. Thus even the **probability** $A_t/H_t$ under reciprocal sampling has liminf exceeding the uniform-word limit by at least
$$
                  \frac{.024\cdot 2\mu d_\pm}{1-\mu+2\mu d_\pm}.
$$
For the positive rule any failure forces a strict gap. The reflected rule necessarily exhibits one. This version cancels the unknown total weight in the experiment. The baseline and the filter are fixed independently of n. The desired inequality in the other direction on positive representatives remains open.
