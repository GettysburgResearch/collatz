# A logarithmic slope margin suffices for the uniform cover

**Proposed written theorem.** The fixed linear margin of [COVER](COVER.md) can be weakened to a logarithm. The proof uses the positive linear margin cover there with its cited source chain. Only the optional harmonic measure statements use the normalization of [BLOCKLAW](BLOCKLAW.md).

Let $\alpha=\log_2 3$, $H_2$ be binary entropy in bits, and
$$
                 \Delta=1-H_2(1/\alpha)=0.05004447\ldots .
$$
Fix $P>1/\Delta$ and $B\ge1$. For any positive integer root $y$, take the closure $\mathcal K_y$ of the absolute intercepts of legal inverse words satisfying, at every positive prefix,
$$
           S_t=t-\alpha q_t\ge P\log_2(1+t)-\log_2 B,
              \qquad\text{equivalently}\qquad
           A_t\le B(1+t)^{-P}.                                    \tag{1}
$$
Then uniformly in $y$ and $N\ge2$,
$$
                |V_{2^{-N}}(\mathcal K_y)|\ll_{P,B} N^{-1/2}.       \tag{2}
$$
The root may vary with $N$, and there is no first-visit restriction. If $B$ is taken large enough depending on $P$, the reverse order holds at every unit root because the original strict cone is included. Even $P=20$ works for the upper bound. At $P=1,\ B=1$ the [steering construction](CRITICAL.md) rules it out in every positive unit precursor tree. The intervening range is open here.

## Weak minima carry summable slope

Choose $0<a<\rho=1-22\alpha/35$ small enough that
$$
 c=1-H_2((1-a)/\alpha)>1/P.
$$
Write $D'_t=S_t-a t$. Call a word a cut if it ends at a weak minimum of $D'$ among all its prefixes, including the empty prefix. Let $\mathcal C_y$ contain just the legal cuts satisfying (1), including the empty word. For $0<\eta<c-1/P$ we have
$$
                 \sum_{v\in\mathcal C_y} A_v^{1-\eta}
                          \ll_{P,B,\eta,a} 1 .                     \tag{3}
$$
Indeed every prefix intercept is in $[0,C]$ with $C=C_{P,B}$ by the summable slope envelope. Fix length $t$, grade $j$, and put $s=t-\alpha j$. The integer source of each word in this sum lies in the interval
$$
                      2^s [y-C,y]
$$
and determines the word. When $s\ge1$ expose $l=\lfloor s\rfloor$ low binary digits of the source. The first $l$ forward bits have at least $l(1-a)/\alpha$ ones by the weak minimum. In a complete period of $2^l$ integers there are at most $2^{(1-c)l}$ such starts by the binomial upper tail. The interval costs $O_{P,B}(1)$ periods. Multiplying by $2^{-(1-\eta)s}$ yields $O(2^{-(c-\eta)s})$. Bounded $s<1$ require only bounded lengths by (1). Now at fixed $t$ sum a geometric series over the grades using $s\ge P\log_2(1+t)-\log_2 B$. The result sums over $t$ because $P(c-\eta)>1$. This proves (3).

## Attaching the small pieces

Every finite word splits as a cut $v$ followed by a strict suffix for $D'$. Thus all its marks are included in the union of the pieces
$$
                   E_v=\beta_v+A_v K_{y_v}(a),\qquad
                          v\in\mathcal C_y ,
$$
with the notation of COVER. They have diameter $O_a(A_v)$ and contain $\beta_v$. Call a piece large if $A_v\ge 2^{-N/2}$. By (3) there are finitely many large pieces, including that at the empty word. Their $2^{-N}$-neighborhoods together have length $O_{P,B}(N^{-1/2})$ by COVER at the rescaled radius, since the sum of their slopes is bounded.

The small pieces might be infinite in number. For each nonempty cut $v$ its parent $u$ is its longest proper prefix that is a cut. The intermediate prefixes after $u$ have strictly positive relative $D'$, and the final bit of $v$ is one. Consequently
$$
                       \beta_v-A_v/3\in E_u .
$$
This uses the strict suffix from $u$ through the penultimate bit. For every small $v$ adjoin the whole interval
$$
       [\beta_v-A_v/3,\ \beta_v+C_a A_v]
$$
with $C_a$ large enough to contain $E_v$ to the right of its left endpoint $\beta_v$. These intervals have total length $O(2^{-\eta N/2})$ by (3). They can be adjoined in order of increasing word length, and every one touches the set already present. Adjoining a closed interval touching a set increases its open neighborhood length by at most the length of the interval itself, by comparing the interval neighborhood with that of a common point. Pass to the increasing union and then the closure, which does not change the open neighborhood. This proves (2). Summing an extra neighborhood diameter for every tiny piece would not justify this step.

## Two measure consequences

First, the portion of the unrestricted harmonic law obeying (1) at every date has **unnormalized** mass
$$
            H(y)P_y\{A_t\le B(1+t)^{-P}\text{ for all }t\}
                        \ll_{P,B}1
$$
at every positive unit. To see this, make the cut sum (3) using the original score $D_t=22t-35q_t$ if $P(1-H_2(22/35))>1$. More generally use the $D'$ of (3). Under the harmonic law the last minimum of the original $D$ exists almost surely by BLOCKLAW §3, and after it $S_t\ge \rho t-O_{\rm path}(1)$, so the last $D'$ minimum exists as well. The unnormalized mass with a given cut followed by a $D'$-strict tail is $O_a(A_v)$ by (3) of ENTROPY with $a$ in place of $\rho/2$. Sum by (3) here. This rules out the large mass of CRITICAL §4 in the stated range.

Second, one may conclude absolute nullity for the unrestricted class of words at almost every trit root without a fixed envelope by averaging the small-radius cover of each compact intercept window, as in COVER (2). Explicitly use each finite depth and representatives of a complete trit period in a large octave, then the increasing union of finite words, then closure for open neighborhoods. Apply monotone convergence and let $N\to\infty$. This separate almost-everywhere assertion is compatible with exact interval filling on the residual set of CRITICAL. It gives no criterion for the exceptional ordinary roots.
