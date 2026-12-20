# Sliding the two blocks to remove the arithmetic threshold

**Proposed argument.** This is a moving-block version of [XOR](../growth/XOR.md). Its spacing lemma has a threshold in $n$ independent of the extension $s$. It avoids applying a qualitative Subspace Theorem with an exponent tending to zero when $s/n\to0$. Moving **one date at a time** is essential. We also locate the two blocks by exposing parity symbols backwards.

Write $T(x)=(3^e x+e)/2$ with $e=x\bmod 2$, $\lambda=\log_2 3$, $p=1/\lambda$, $H=h_2(p)$ and $M_n=2^{Hn}(1+n)^{-3/2}$.

## 1. A good date in every long interval

Take integers $s_0\le s\le n/100$ with $s_0$ a sufficiently large absolute constant. Put
$$
                   D=\lfloor .99s\rfloor,\qquad B=2^{.995s}.
$$
Let $q_t$ be integers with $n/4\le q_t\le n$ and $q_t-q_{t+1}\in\{0,1\}$ throughout a consecutive interval $[a,b]\subseteq[0,n]$ of integer dates, $b-a\ge n/10$. Call a date $t$ bad if there are nonzero integers $v_t,C_t$ satisfying
$$
 |v_t|\le2^{D+t+1},\qquad |C_t|\le B,\qquad
               2^{D+t+s}\mid 3^{q_t}v_t+C_t .                      \tag{1}
$$
For every sufficiently large $n$, some date is good, uniformly over all these choices.

Indeed suppose all dates are bad and choose witnesses. At adjacent dates,
$$
        2^{D+t+s}\mid 3^{q_t-q_{t+1}}v_t C_{t+1}-v_{t+1}C_t
$$
by canceling the powers of three in (1). The expression in absolute value is at most $10\cdot 2^{D+t} B<2^{D+t+s}$ by choice of $s_0$. Thus it vanishes. Consequently $3^{q_t}v_t/C_t$ is constant throughout the interval. Cross-multiplication and the final congruence show
$$
        2^{D+b+s}\mid C_b(3^{q_a}v_a+C_a),\qquad
        v_2(3^{q_a}v_a+C_a)\ge D+b+s-.995s.
$$

Apply the [$p$-adic Subspace Theorem, Theorem 11.1.2](https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf#page=2) as in [Cut §1](../space/CUT.md). Put $(U,V)=(3^{q_a}v_a,C_a)$. Use the two forms $U,V$ at infinity and at three and $U+V,V$ at two. The product of the six normalized absolute values is at most
$$
 |v_aC_a|\,2^{-D-b-.005s}\le 2^{1+a-b+.990s}\le 2^{-.08n}
$$
for large $n$. Since the height is at most $2^{4n}$, all such integer pairs lie on finitely many fixed rational lines. But $V\ne0$ and $|U/V|\ge3^{n/4}/B\to\infty$, a contradiction. The argument gives a uniform but ineffective threshold.

## 2. A free block at a good date

Consider a length-$n$ parity word of a positive launch $x<2^n$, with fixed total count $q$. Use dates measured **backwards** from its end. At date $t$ the tail consists of the last $t$ letters and $q_t=q-\#\{\text{ones in the tail}\}$. The block of length $D$ immediately preceding this tail is denoted by $w$. Call a block typical when every suffix of length $j\le D$ has count within $.001s$ of $pj$. Under independent Bernoulli-$p$ symbols its failure probability is at most $2D\exp(-2(.001s)^2/D)$.

As in XOR let $C(w)=\sum_{\nu=1}^{u}2^{i_\nu}3^{u-\nu}$ for $u$ ones at positions $i_1<\dots<i_u$, indexed from zero. Typicality implies
$$
                         0\le C(w)\le D 2^{D+.001\lambda s}\le B
$$
for large $s_0$. Its contribution to $y=T^n(x)$ modulo $3^q$ is
$$
                    A(w)=[2^{-D-t}3^{q-q_t}C(w)]_{3^q},
$$
with least nonnegative representative. At a good date with $q_t\ge n/4$, this is injective **modulo $2^s$** on typical words of a given count. Indeed, two distinct such words have different intercepts by their first differing position. If their contributions agree modulo $2^s$, the difference of representatives is $2^s3^{q-q_t}d$ with $|2^sd|<3^{q_t}$. Thus
$$
           2^{D+t+s}d=3^{q_t}v+\Delta C.
$$
Here $v\ne0$ since $0<|\Delta C|\le B$ and $|v|\le2^{D+t+1}$ since $B<3^{q_t}$. This contradicts goodness.

## 3. A uniform growth bound

For absolute $c,C>0$ and $0\le s\le n$,
$$
 \#\{1\le x<2^n:\ T^i(x)\ge x/2\ (1\le i\le n+s)\}
                        \le C M_n e^{-cs}.                         \tag{2}
$$
It suffices to treat $s_0\le s\le n/100$. For larger extensions use monotonicity and decrease $c$. For bounded $s$ use the ballot bound below without an extra test. The $x<2^{0.9n}$ contribute negligibly since $H>0.9$, after reducing $c$. For each other launch satisfying the condition, every score $S_i=\lambda Q_i-i$ up to the deadline is at least $-2$, by the relative odd correction bound $\exp(O(n/x))$. In particular
$$
                        q=Q_n\ge pn-2 .
$$
Under the independent Bernoulli-$p$ law $\mu$, a word with this count has weight $2^{-Hn+\kappa(q-pn)}$, $\kappa=\log_2(p/(1-p))\in(0,1)$. Each word gives at most one launch in our range. By [the ballot bound (5)](CRITICAL.md#5-a-critical-remaining-bridge) with a bounded initial height, the probability of staying above score $-2$ through $n$ and ending at $q$ is
$$
                      \ll (1+|q-pn|)(1+n)^{-3/2}.
$$
Thus the part with $q>pn+.001s$ already satisfies (2), by summing with its counting weight. Fix any remaining $q$.

### Locate the two blocks

Use disjoint backwards search intervals
$$
 [\lceil n/8\rceil,\lfloor n/4\rfloor],
       \qquad [\lceil3n/8\rceil,\lfloor n/2\rfloor].
$$
At every date of these intervals on a successful path, $q_t=Q_{n-t}\ge p(n-t)-2\ge n/4$. Thus §1 ensures a good date in each. Search for the first such date from the left in each interval, using $q$ as a fixed parameter and exposing the parity word from right to left. The test uses only $q$ and the already exposed tail count. Abort any search with $q_t<n/4$ before completion, or without a good date in the given interval. No desired word is lost.

At the first good date reserve the next $D$ unexposed letters as a free block and expose only their count. Continue the search to the next interval and do the same there. The searches and free blocks fit disjointly and use only the last $n/2+D+O(1)$ letters. Under $\mu$, **before imposing any total-count condition**, each selected block when reached consists of fresh independent symbols. The searches are unchanged on varying the two free words while keeping their individual counts fixed. In particular there is no union bound over choices of date.

### The conditional estimate

Fix the outside words and both free counts on a branch of these searches. Suppose the two free blocks are typical, with counts $u_1,u_2$. For fixed outside words the final state is
$$
                 y=A_1(w_1)+A_2(w_2)+K
$$
for a bounded number of possible integers $K$. Indeed the remaining contribution modulo $3^q$ is fixed by the outside words and the counts, and $0\le y<2\cdot3^q$ by the affine formula. Fix one value of $K$ and consider the uniform distribution on pairs giving surviving launches in this class. Write $M$ for the binary logarithm of their count, ignoring an empty class. §2 gives injectivity of each summand modulo $2^s$. The total of the two marginal entropy upper bounds is
$$
 S=\sum_{i=1}^2 D h_2(u_i/D)\le2DH+2\kappa\cdot .001s
$$
by concavity. The last $s$ parities, those departing from $y$, have count at least $ps-.001s-2$. Thus [XOR (6)](../growth/XOR.md) with observation length $s$, multiplicity loss zero, $\theta=1/5$ and $u=\tanh\theta$ gives
$$
 M\le (1-u)S+2us+
   \frac{s\ln\cosh\theta-\theta((2p-1-.002)s-4)}{\ln2}.
$$
Only the conditional bit inequality is used here. It requires two summands modulo $2^s$ and a fixed additive constant. Using $H>.949$, $p>.630$, $u<.2$, $\ln\cosh\theta\le.02$ gives $M\le2DH-.018s+O(1)$. Indeed the excess over $2DH$ per $s$ is at most
$$
       .002+.4(1-.99\cdot.949)+(.02-.2\cdot.258)/.694+O(1/s)
                 <-.018+O(1/s).
$$
A specified typical pair has original $\mu$-weight at most $2^{-2DH+.002s}$. Hence the total mass of allowed typical pairs at fixed free counts, with their **unconditioned** weights, is $O(2^{-.016s})$, including all possible $K$.

### Pay for the bridge as well

For clarity we spell out the summation, including how it retains the factor $n^{-3/2}$. Fix $q$, the two free counts and the outside letters **in the searched suffix of length** $\lfloor n/2\rfloor+D$. When summing over those outside letters the total product weight is at most one. Indeed they can be sampled sequentially from the right under $\mu$ while inserting the two specified counts and skipping their letters at the predictably chosen dates. Their number on successful branches is fixed. This procedure retains the original product weight on all letters outside the skipped blocks.

There are three independent costs on those outside letters and the remaining prefix.

* The last $\lfloor n/8\rfloor$ letters must satisfy the reversed score constraint from height $S_n+2=O(1+s)$, so their probability is $O((1+s)/\sqrt n)$ by the survival bound in CRITICAL §5 applied to negated increments. These letters are read before any skipped words.
* The first $\lfloor n/4\rfloor$ letters must stay above score $-2$, of probability $O(1/\sqrt n)$ by the same bound.
* On the remaining interval between this initial segment and the searched suffix, of length $\gg n$, the total count is prescribed by $q$ and all other counts. The maximum binomial atom is $O(1/\sqrt n)$.

All three restrictions are independent of the internal arrangements of the skipped words. For any such outside realization the allowed typical pairs cost $O(2^{-.016s})$ by the conditional estimate. Atypical pairs cost $O(e^{-c_1s})$ by §2 even at prescribed counts, since we sum their unconditioned product weights. Summing over at most $(D+1)^2$ choices of free counts and $O(1+s)$ values of $q$ loses only polynomial factors in $s$. Convert back to counting by the factor $2^{Hn-\kappa(q-pn)}\le 2^{Hn+2}$. Absorbing the polynomial factors into the exponential saving proves (2).
