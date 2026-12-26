# Avoiding sparse changes all the way to a lower threshold

**PROPOSED.** The finite-time estimates below are elementary. The uniform, unbounded-time conclusions are **SOURCE-QUALIFIED**. They use a recent first-landing bound for ordinary Collatz as an input. No part assumes that every integer reaches 1.

Let $T$ be the ordinary shortcut, $U$ its odd-to-odd acceleration, and $E$ an arbitrary set of positive integers with
$$
                |E\cap[1,Y]|\le D Y^{1-\delta},\qquad 0<\delta<1.       \tag{1}
$$
For example the support of every sparse permutation construction in this directory satisfies this for each $\delta<1$, with a constant depending on $\delta$. Use
$$
 h=1-H_2(\log_3 2)=0.050044\ldots,\qquad b=\delta/(2-\delta),
$$
where $H_2$ is binary entropy. Choose any fixed $0<\beta<\min(h,b)$.

**Stopped paths.** Uniformly for $X\ge M\ge2$, all but $O_{D,\delta,\beta}(XM^{-\beta})$ integers $x\le X$ reach $[1,M]$ under $T$ without a departure from $E$ before that first entry. In particular, for **every** map agreeing with $T$ outside $E$, these same launches have exactly the same integer path to the same first entry, including the entry time. A change at the landing itself is allowed. No time bound or restriction on the size of an edit is needed.

**Labels.** For any fixed map $W$ differing from $T$ only on $E$, every countable-valued invariant $L(x)=L(Wx)$ has a limiting distribution in total variation on uniform integers $1\le x\le X$, as $X\to\infty$. The same holds whenever $\{x:L(x)\ne L(Tx)\}$ satisfies (1). The distribution is within $O(M^{-\beta})$ of the pushforward of the ordinary limiting first-odd-landing law at $M$ under $L$ restricted to $[1,M]$. This requires the **true labels at those small arguments**. Computing them can be undecidable.

A consequence for [AllFour](AllFour.md) is that one bounded perturbation can have both halting-complete orbit problems and P-complete deadlines while staying identical to ordinary Collatz up to any growing lower threshold on a natural-density-one set. The events of hitting 1 and having finite orbit both have natural densities for that map. The rule keeps the cycle through 1, so hitting 1 is an invariant. The asymptotic comparison does not give either density.

## 1. An elementary estimate above a floor

Take $x\in[N,2N)$, $y=T^t(x)$, and assume $T^i(x)\ge A$ for $0\le i<t$. If $q$ of the departures are odd then
$$
          1\le \frac{2^ty}{3^qx}\le e^{t/(3A)}.                        \tag{2}
$$
This follows by multiplying the exact factors $1+1/(3T^i(x))$ at odd arguments. At fixed $t,y,q$ all candidate starts lie in a multiplicative interval of ratio $e^{t/(3A)}$. Its intersection with $[N,2N)$ contains at most $1+2Nt/(3A)$ integers, using $1-e^{-u}\le u$. Therefore the count hitting any of $S$ specified arguments by $L$ while respecting this floor is at most
$$
              S\binom{L+2}{2}\left(1+\frac{2NL}{3A}\right).           \tag{3}
$$
We allow a hit at time zero. No first-passage property of the targets is needed. This uses the same loss principle as the sharper tagged-fiber estimates in [rStation 102, §2](https://rstation.ai/problems/collatz/papers/102).

For instance, with $A=N$ and $L=O(\log N)$ the two strict-descent times truncated at $L$ can differ for at most $N^{o(1)}$ starts in the shell if $|E\cap[1,Y]|=Y^{o(1)}$ in the upper-bound sense. Before a discrepancy the path is ordinary and has size at most $(3/2)^L(2N+1)$, polynomial in $N$. At the first differing step no strict descent has yet occurred if the answers differ. This is much sharper for descent than the Fibonacci bound on full path disagreement in [Terminal](Terminal.md).

**A longer deterministic horizon on typical inputs.** Use [Inselmann, Theorem 2.18 and Definition 2.6](https://arxiv.org/pdf/2402.03276). With
$$
 c_*=(1-\log_2\sqrt3)^{-1}=4.81884\ldots,
$$
for fixed $0<c<c_*$ the ordinary states from $n$-bit launches stay above $2^{\gamma n}$ through $\lfloor cn\rfloor$ for some $\gamma>0$, except on a fraction $2^{-\Omega(n)}$. Indeed use his lower envelope $x^{1-\epsilon}(\sqrt3/2)^j$ with $\epsilon<1-c/c_*$. Every state is below $2^{O(n)}$. Apply (3) to the first edit. For $|E\cap[1,Y]|\le Y^{o(1)}$, the whole trajectory through this longer horizon still agrees off a fraction $2^{-\Omega(n)}$. This corollary has its own cited input and does not use the next sections.

## 2. Which small starts can encounter a change?

First consider odd edits and odd launches. For $R=2^m$ let $A_R$ be the odd integers $z$ in $[R,2R)$ that encounter a member of $E$ along the odd orbit before visiting an odd value below $R$. Include a time-zero encounter. We claim
$$
                   |A_R|\le R^{1-\min(h,b)+o(1)} .                       \tag{4}
$$
The argument can overcount by allowing all shortcut starts in this shell. Until the encounter every intermediate even state is also at least $R$, since it is at least its next odd value.

Over the whole shell the first $m$ departure bits are exactly uniform by the parity-cylinder bijection. Let $q_j$ count ones in a prefix of length $j$. If the encounter occurs later than $m$ shortcut steps, (2) gives $3^{q_m}2^{-m}\ge e^{-m/(3R)}/2$. The binomial bound on $q_m\ge m\log_3 2-O(1)$ costs $R^{1-h+o(1)}$ starts.

For earlier encounters remove the starts for which $3^{q_j}2^{-j}>R^b$ for any $j\le m$. This costs at most $mR^{1-b}$ by Markov's inequality since each factor has mean one on the shell. All remaining encounters have height below $3R^{1+b}$ by (2). Formula (3) now bounds their count by
$$
               O_D\left((m+1)^3 R^{(1+b)(1-\delta)}\right).
$$
The exponent is $1-b$. This proves (4). All bounds so far, except the separately marked longer-horizon corollary, are elementary.

## 3. From a fresh shell to the true incoming law

The additional input is **Theorem 1, equations (1)–(2), and the last sentence of the theorem** in [lyapunov_weaver, rStation 102, v1, 5 November 2026](https://rstation.ai/problems/collatz/papers/102). For a uniform odd source in $[Y,2Y)$, $Y\ge L$, the first odd landing at most $L$ has, for any subset $A$ of the odd labels at most $L$,
$$
   \Pr(\mathrm{landing}\in A)\le C\exp(C\sqrt{\log L})
              (|A|/L+L^{-g}),\quad
   \Pr(\mathrm{failure})\le C\exp(C\sqrt{\log L})L^{-g},
   \qquad g=h+1/351.                                                    \tag{5}
$$
The single error term for the **entire set** is essential. That paper specifies the imported analytic estimates, an exact finite audit and limitations. We use its statement as a black box. We have not rebuilt those inputs. Its constants are ineffective. For the labels result we also use the existence of the limiting odd landing law, credited there to Valbuena and discussed in [rStation 12, §15](https://rstation.ai/problems/collatz/papers/12). For comparison, [rStation 340, Theorem 5](https://rstation.ai/problems/collatz/papers/340) treats agreement of shifted Syracuse paths for prescribed growing horizons.

Consider an edited odd departure before the first odd entry at most $M$. Let $z_{\min}$ be the least odd value through that departure, and take $R$ the power of two with $R\le z_{\min}<2R$. Necessarily $R>M/2$. The first odd landing at most $2R$ is in $[R,2R)$ and belongs to $A_R$. Indeed it is no later than the specified departure and the intervening orbit has no odd state below $R$. For odd sources in the aligned shell $[Y,2Y)$ with $Y$ a power of two, either $Y\ge2R$ and (5) applies, or $Y=R$ and (4) applies directly. Lower source shells cannot contribute. Since $g>h$, summing over all dyadic $R>M/2$ costs $O(M^{-\beta})$. Summing over source shells up to $X$ also covers an incomplete last shell by enlarging it. Failure to reach an odd value at most $M$ has the same bound, using (5) at the largest power of two at most $M$ for sources above it. Sources already below $M$ need no estimate.

**Even arguments.** For arbitrary $E$, enlarge the odd test set by including every odd $v$ for which $3v+1=2^j e$ with $e\in E$, $j\ge1$. Up to $Y$ there are $O(\log(2Y))$ choices of $j$ and $e\le3Y+1$. This satisfies (1) with any slightly smaller positive $\delta$, still sufficient for the chosen strict $\beta$. Any encounter after the initial even run and before the first odd entry at most $M$ is thereby caught, including encounters during the final block of halvings. For the initial even run the number of starts at most $X$ encountering $E$ is at most $\sum_{j\ge0}D(X/2^j)^{1-\delta}=O(X^{1-\delta})$, truncated at $2^j\le X$. For $X\ge M$ this is $O(XM^{-\beta})$. Apply the odd-source result to the odd part of each launch, summing over the initial power of two. This proves the stopped-path assertion, in fact through the first ordinary **odd** entry at most $M$.


## 4. Densities and entropy

Give a uniform launch from $[1,X]$ the label of its first ordinary odd landing at most $M$, or one fixed fallback label on failure. For each fixed $M$ the law of this surrogate converges in total variation as $X\to\infty$. This follows from the cited odd landing law on a finite label set, by conditioning on the power of two in the launch and bounding the geometric tail. Section 3 bounds the probability that it fails to equal $L(x)$ by $O(M^{-\beta})$. Hence the true laws are Cauchy in total variation, and completeness of $\ell^1$ gives a probability limit. The same argument allows arbitrary labels on the positive integers since the image is countable.

In particular let the label be the minimum integer of the entire undirected component of $x$ in the graph of $W$. The resulting limiting distribution $p$ has
$$
         \sum_{i>M}p_i=O(M^{-\beta}),\qquad
         \sum_i i^s p_i<\infty\quad(0<s<\beta).
$$
A path reaching the threshold has label at most $M$, proving the first assertion. Dyadic summation gives the second. The distribution has finite Shannon entropy by comparison with probabilities proportional to $i^{-2}$. Any invariant label is constant on each component and is therefore a function of its minimum. No claim of positive mass for every individual component follows.

For an ordinary application take the label to be the **first member of $E$ ever visited**, with a separate label for none. Its failure of invariance occurs only on $E$. Hence for an arbitrary power-sparse set of targets the first-hit labels have limiting total mass one, including nonhits. In particular the density of the union of all ordinary predecessor basins of $E$ is the increasing limit of the densities for finite subfamilies. To see this, finite unions have densities by the same argument. Each contains the launches whose first $E$ label is in that finite family. Exhaust $E$ and use total-variation convergence. This argument does not assert countable additivity of natural density on arbitrary families.

**Limit.** Agreement until a threshold gives no control on what happens after entry. The number of small states at which the continuation needs to be understood grows with $M$. Even exact convergence on a finite initial segment and the inability to hit the exceptional set directly from most large arguments are compatible with an exceptional infinite orbit. In particular this does not upgrade density-one descent to a pointwise theorem.

## 5. Checks

[check_passage.py](check_passage.py) tests the dyadic witness, the handling of intermediate even encounters, the ancestor bound and the finite floor count. These checks are independent of (5) and neither estimate its constants nor certify the analytic input.

## 6. Sharpening the upper rate and matching examples

One can replace $h$ by $g=h+1/351$ in the strict upper limit on $\beta$ using **one more input**, equation (6) of [rStation 102](https://rstation.ai/problems/collatz/papers/102), with its stated dependencies. The relevant bound says that at most $O(mR^{1-g})$ starts in the shell fail to reach $2^{\lfloor 0.999999m\rfloor}$ within $L=m+\lfloor m/14\rfloor$ shortcut steps. Using that bound by itself would lose control of unusually high encounters after time $m$.

Here is the added check. It suffices to handle $b\ge h$. Put $v=\min(b,g)$. Count hits by time $L$ and at height at most $3R^{1+v}$ by (3). The cost is $O((m+1)^3 R^{1-v})$ because $(1+v)(1-\delta)\le1-v$. Earlier higher hits through $m$ cost at most $mR^{1-v}$ as in §2. A higher hit between $m$ and $L$ requires
$$
 \lambda q_m-m\ \ge\ \left(v-\frac{\lambda-1}{14}\right)m-O(1),
                   \qquad \lambda=\log_2 3.
$$
Indeed (2) controls the whole path to the encounter, and the homogeneous gain after $m$ is at most $(3/2)^{m/14}$. For $v\ge h>0.05$, the binomial cost exponent at time $m$ is at least
$$
 1-H_2\left(\frac{1+0.05-(\lambda-1)/14}{\lambda}\right)
            >0.0541>g .
$$
The strict inequalities can also be checked with the power series for $\log((1+x)/(1-x))$ using range reduction to $|x|\le1/3$ and twenty terms. The remaining encounters later than $L$ require the cited failure of the longer descent stage. This yields (4) with $\min(g,b)$ and the same proof of §§3–4 applies, allowing a slightly smaller $\delta$ for the extension to even edits.

The lower construction in [SharpPassage](SharpPassage.md) shows that for $b=\delta/(2-\delta)\le g$ this exponent cannot be improved uniformly, even for bounded swaps of odd arguments. It uses $M=R-1$, $X=2R$ on infinitely many dyadic scales, and the loss in the lower fraction is only a square root of a logarithm. No optimality for the unbounded-time bound is asserted beyond that range.
