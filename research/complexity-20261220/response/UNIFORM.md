# A bound for every intervening word up to the critical date

**PROPOSED.** This strengthens [Concentration](CONCENTRATION.md) on short gaps. It identifies a much smaller set of digits on which to charge the entropy of longer gaps. It depends only on the one-block estimate of [Renewal §2](../flip_audit/RENEWAL.md) and the [pair estimate](../logspace_audit/PAIR.md). No assumption on convergence, angular mixing or ternary displacement geometry enters.

Write $T(2v)=v,\ T(2v+1)=3v+2$, including on all integers for convenience, $Q_t$ for the odd count, $\gamma=\log_2 3,\ \mu=1-\gamma/2,\ t_*=\lfloor n/\mu\rfloor$. The main preliminary bound is
$$
 \boxed{\displaystyle
   \sup_{b\in\mathbb Z}
   \left\|\max_{0\le t\le t_*}|Q_t(b+X)-t/2|\right\|_p
                          \ll_p\sqrt n,\qquad 1\le p<\infty ,}   \tag{1}
$$
where $X$ is uniform on $[0,2^n)$ in the integers, $n\ge1$. The offset can be arbitrarily large relative to the window. Translation by a multiple of $2^{t_*}$ leaves (1) unchanged, so allowing negative b adds no hypothesis on the dynamics.

## 1. Renewal on translated intervals

Use the law of $3^a U+b_0$ with $0\le b_0<3^a$ and U uniform in **any** interval $[A,A+V)$ of consecutive integers. Set $l=\lceil\log_2 V\rceil$, $a\le l^{1/5}$, $K=\lfloor l^{1/10}\rfloor$. At a central count $q\in[.45l,.55l]$, use the joint sampling rule of Renewal §2 for the count and $K$ low trits $b'$ of the final state. Conditional on them, approximate the state by
$$
                 3^K U'+b',\qquad
 U'\ \text{uniform on}\ [A',A'+V'),\quad
 A'=\lfloor A3^{a+q-K}/2^l\rfloor,\quad
 V'=\lfloor V3^{a+q-K}/2^l\rfloor .                               \tag{2}
$$
The total variation cost averaged over the pair is $O_B(l^{-B})$ for every fixed B, uniformly in A. This is a comparison of joint laws. It is not a relative bound on a rare count.

Indeed the U interval intersects at most two aligned blocks of length $2^l$. Within each use the difference of two **subprobability** prefix comparisons in Renewal §2.2 with baseline equal to the aligned lower endpoint. Shifting by an integer number m of full blocks shifts the output by $m3^{a+q}$ at count q. This preserves the retained K trits. The relative normalizing factor $2^l/V$ is at most two. The high index intervals concatenate across a block edge. Rounding the last endpoint to $A'+V'$ and renormalizing the mass at each central $(q,b')$ costs $O(3^{K-a-q})$ after averaging, since the real length is at least $3^{a+q-K}/2$. Noncentral counts cost exponentially little by domination by twice the full-period law.

## 2. Maximal moments

The width update in (2) is the one in Renewal (6), independent of the translation. Iterate it, starting with $V=2^n,a=0,A=b$. Use a terminal block cutoff $M=\lceil\sqrt n\rceil$ for large n. While $l\ge M$, the widths in bits shrink by factors in $[2/3,.90]$ on central counts. The accumulated comparison errors are $O_B(M^{-B})$ for every B.

More explicitly, on the actual input require on every block j, counting from zero, a central count and the following prefix bound, for $u\ge1$,
$$
             \max_{0\le t\le l_j}|Q^{(j)}_t-t/2|
                                      \le u\sqrt{(j+1)l_j}.
$$
Use the width recursion driven by the actual counts. At a model block input the prefix failure costs $O(e^{-c u^2(j+1)})$ by maximal Hoeffding and domination by twice the full period. Bound future failures ignoring this prefix test and use (2) **only on that second term**. The future test uses just the endpoint, current count and retained parameters. Inducting this way bounds the probability of any failure by
$O(e^{-c u^2})+O_B(M^{-B})$, without asserting that the sampler preserved interior departures.

On the complementary event the total centered variation in the sense of the sum of these block maxima is at most $C u\sqrt n$. At terminal date S the remaining logarithmic width $\log_2 V+\gamma a=O(M)$ equals $n-\mu S+\gamma(Q_S-S/2)+O(1)$ by telescoping (2). Thus $|S-t_*|\ll u\sqrt n$. Extending or truncating the observed path to $t_*$ gives exactly the same order of bound for its centered maximum. Integrate this tail for $u$ up to $O(\sqrt n)$ using the deterministic $O(n)$ cap and $B>p+2$. This proves (1).

## 3. Only the last digits need be fresh

Take the rows and output experiment $d(r)$ of Concentration. For $n\le k\le t_*$, (1) applies to **every row** since the flip preserves the uniform low word. The lifted intercepts have logarithmic size $O(k)$. Thus by Pair (P)
$$
                 \sup_r d(r)\ll\sqrt{n/h}.                       \tag{3}
$$
No row randomness is needed. For $k=t_*+l$, $l\ge1$, allow **any fixed bits in positions n through $t_*-1$**. Write $r=r_0+2^{t_*-n}Z$, with $0\le r_0<2^{t_*-n}$ and $0\le Z<2^l$. Allow Z an arbitrary distribution with entropy deficit D in nats relative to the uniform l bits, independent of X and i. Then
$$
 \boxed{\displaystyle
              \mathbb E d(r)\ll\sqrt{(k+lD)/h}.}                  \tag{4}
$$
Indeed the gap at $t_*$ has expected absolute value $O(\sqrt n)$ by (1), irrespective of Z. On any fixed pair of lower words the two states at $t_*$ are affine with odd slopes in Z. The subsequent gap *increment* obeys (3) of Concentration with L replaced by l under the reference uniform law. The entropy change argument gives expected absolute increment at most $\sqrt{2l(D+\log 2)}$. Apply Pair as before.

When $k=o(h)$, the sharper bound from Kernel and Jensen reads
$$
       \mathbb E d(r)\le\tfrac12\operatorname{erf}
        \left(\sqrt{2l(D+\log 2)/h}\right)+o(1).                  \tag{5}
$$
For fixed $0<\delta<1/2$, the l-bit words giving $d(r)\ge\delta$ therefore occupy a fraction at most
$$
                2\exp\left(-\frac{h}{2l}
                  [\operatorname{erf}^{-1}(2\delta)+o(1)]^2\right) \tag{6}
$$
for **each** $r_0$. At $l\sim\lambda\sqrt h$ with $n=o(h)$ this is exponentially small in **l**, even when $l=o(n)$. For $h=\lfloor n^{3/2}\rfloor$, $l\sim\lambda n^{3/4}$ this improves the previous exponent scale from $n^{1/2}$ to $n^{3/4}$.

The same proof works with a law of the last l digits depending on the lower pair and an average conditional entropy deficit. Here $d(r)$ averaged over independent X must be replaced by the actual probability of disagreement. First draw the lower pair with the specified marginal law, then charge the conditional deficit and apply concavity.

## 4. How far can one push (4)?

If $l\sim\lambda\sqrt h$, the condition $D=o(l)$ makes disagreement vanish for **every** earlier word. The [all-ones example](ONES.md) gives positive disagreement with $D=l\log2$, under its stated inputs. The experiment on the positive source octave in Pad has the very same maximal deficit. The cost gap in (4) at this scale is therefore genuine for the class allowing arbitrary earlier words. The sharp remaining question concerns the earlier word selecting the ordinary octave and the suffix $Z=0$.

[Checks](check_translate.py) compare exact translated blocks, rounding at negative endpoints, maximal counts and conditional increment moments.
