# An independent route to the deadline and ordinary mean

**PROPOSED written proof for review.** This note supplies two inputs to [Single](SINGLE.md) by iterating the high-trit calculation of [Renew](../prediction/RENEW.md). The crucial restriction is that the input to the next block has a **specified arithmetic progression law**. We do not reuse a fresh-input theorem with arbitrary transported data. The argument uses the pairing estimate of [Phase](../prediction/PHASE.md), extended slightly below, and a standard fixed linear-form estimate in §5. It needs no angular decorrelation, subspace theorem, orbit density premise, or claim that a prescribed launch eventually falls.

Use $T(2x)=x,\ T(2x+1)=3x+2$, with $T(0)=0$ for counting. Put $\gamma=\log_2 3,\ \mu=1-\gamma/2$. On the uniform integer octave $2^n\le X<2^{n+1}$ the claims are the following.

1. For every fixed positive integer $b$, if $\tau_b$ is first visit time, with infinity on misses, then
$$
     \lim_{L\to\infty}\limsup_{n\to\infty}
            \Pr\{\ n/\mu+L\sqrt n <\tau_b(X)<\infty\ \}=0.        \tag{1}
$$
In particular the deadline $5n$ misses a vanishing fraction of **all inputs** that would otherwise contribute to the eventual visit table. There is no conditioning on success in (1).
2. Every bounded $f$ on the positive integers with $f(Tx)=f(x)$ for $x$ above a fixed cutoff has a natural mean $p_f$. In fact for some absolute $c>0$,
$$
             \frac1V\sum_{0\le u<V} f(3^a u+b)
                   =p_f+O_f((\log V)^{-c})                       \tag{2}
$$
uniformly for $0\le b<3^a$ and $0\le a\le(\log_2 V)^{1/6}$. The input zero may be assigned any bounded value. For $|f|\le1$ the constant can be taken uniform at a fixed cutoff.

The second statement alone gives no positive lower bound for $p_f$. Related stronger results with much larger smooth multipliers use different methods, for instance [PR 230, FLOW][F]. The aim here is a short alternative with a single comparison of probability measures giving both claims. Throughout, absolute constants behind powers need not be practical.

## 1. The phase estimate with a small ternary denominator

For iid fair chronological departures $w$ of length $l$ let $q(w)$ be their sum, $q_i$ the sum strictly before $i$, and
$$
             D(w)=\sum_{i<l} w_i 2^i3^{q(w)-q_{i+1}},\qquad
             R(w)=D(w)/3^{q(w)} .
$$
The residue for this word is $-3^{-q(w)}D(w)\bmod2^l$ and $2^l T^l X=3^{q(w)}X+D(w)$ on it. For $e(t)=\exp(2\pi i t)$ and each fixed $B>0$,
$$
       \left|\mathbb E[1_{\{q(w)=q\}}e(m3^{-j}R(w))]\right|
                           \ll_B l^{-B},                         \tag{3}
$$
uniformly in $q$, integers $m$ prime to three, and $0\le j\le l^{1/3}$.

For $j=0$ this is [Phase (2)](../prediction/PHASE.md) for integers. We spell out all changes to that proof. First take even $l=2h$. In its notation use $\alpha=m3^{-j}$. In the regularly spaced bands at dates $i\ge\sqrt h$ the regularity condition gives $d_i\ge i/5$, so $|z_i|\ge 3^{-j-1}2^{i/5}$ tends to infinity uniformly. On a black stretch containing $i$ and $13i$ the dyadic rational $u$ from Phase (4) has denominator dividing $2^{2i}$ and three-order at least one. It cannot equal $\alpha$ since the latter has three-order $-j$. Hence
$$
                     |\alpha-u|\ge3^{-j}2^{-2i}.
$$
But at date $13i$ Phase (4) gives an upper bound $(3/100)2^{-13i/5}$, a contradiction as $j=o(\sqrt h)$. This is exactly the large-date version of Fact 1 needed there. Facts 2 and 3 use integrality and regularity of the path rational, with no restriction on $\alpha$ beyond the distance inequalities. The comparisons of two completions in Phase §3 use the spacing of possible **dyadic rationals**, unchanged here. The binomial small-ball and successive-band estimates are consequently uniform. For odd $l$, fix the last bit and impose the count on the even part. Its last phase contribution is constant given the imposed count. The even proof still works with $j\le 2(l-1)^{1/3}$ since only $j=o(\sqrt h)$ is used. This proves (3).

## 2. A one-block law uniform over the starting congruence

Let $V\ge 2^{l-1}$ be an integer. Choose
$$
           0\le a\le l^{1/5},\qquad 0\le b<3^a,\qquad
           l^{1/20}\le K\le l^{3/20}
$$
integral. Use the launch $X=3^a U+b$ with $U$ uniform on $[0,V)$ in the integers. Write $q=Q_l(X)$ and $Y=T^l X$.

Here is an approximate sampler for $(q,Y)$, in total variation $O_B(l^{-B})$ for **any** fixed $B>0$.

* Sample a fresh uniform $l$-bit word $w$ and use $q=q(w)$. If $q$ lies outside $[.45l,.55l]$ one may declare an error, of exponentially small probability.
* Compute the low trits $b'=[2^{-l}D(w)]_{3^K}$, with the inverse taken modulo $3^K$ and brackets denoting the least nonnegative residue. Set
$$
                     V'=\left\lfloor V3^{a+q-K}/2^l\right\rfloor .
$$
Draw $U'$ independently given $q,b'$ and uniformly on $[0,V')$. Output $(q,3^K U'+b')$.

Any arbitrary completion on declared errors is allowed. No assertion is made here about retaining the **entire** original departure string alongside $Y$. In particular the $w$ used by the sampler is auxiliary.

### 2.1. A full block

First let $V=2^l$. Since $3^a$ is odd, the departure word is iid fair on this sample. At a central count $q$ consider the output residue
$$
             2^{-l}(3^q b+D(w))\pmod {3^{a+q}}.                  \tag{4}
$$
With $K$ low trits kept, the higher trits can be replaced by independent uniform trits at the stated TV cost, after summation over counts. For levels up to $q$ this is the argument in [Renew §2](../prediction/RENEW.md) since the new $3^q b$ term vanishes and the word law is identical. We check all levels together, including those above $q$.

At level $K<r\le q+a$ use the subprobability measure of (4) reduced modulo $3^r$ on $q(w)=q$. For its difference from a uniform lift from level $r-1$ only frequencies prime to three survive. With Fourier coefficients in measure normalization, the Euclidean norm of these coefficients bounds the sum of absolute mass differences by Parseval and Cauchy–Schwarz. The term $3^q b$ gives only a constant phase. Split the word into prefix $w_0$ and suffix $w_1$ of lengths $l-s,s$ with $s=\lfloor1.75r\rfloor$. Indeed $s<l$ for large $l$. Then
$$
            D(w)=3^{q_1}D(w_0)+2^{l-s}D(w_1),
                     \quad q_1=q(w_1).
$$
Trim the cases $q_1>.95r$ and $D(w_1)/2^s>l^C$. The cost is $O(e^{-c_0 r}+l^{-C/2})$ by the binomial tail and uniform square-root moment of the correction in [Renew §1](../prediction/RENEW.md). These are suffix-only tests. At fixed remaining $q_1$ each coefficient factors into two expectations on independent words with separate count indicators.

For a primitive frequency the prefix phase is $e(mD(w_0)/3^{r-q_1})$ for some integer $m$ prime to three. If $r\le q$, stop the prefix just after its $(q-r)$th one, at length zero if $q=r$. Only stoppings leaving at least $r-q_1\ge .05r$ letters can contribute. The earlier part gives an integral phase by the imposed counts. On the remaining $l'$ letters use (3) with $j=0$ and numerator multiplied by two to the stopping length. Sum with the actual probabilities of the stopped words. If $r>q$, use (3) directly on the prefix with $j=r-q\le a$. Indeed $l'=l-s$ is at least a fixed positive multiple of $l$ for all large $l$, and the count indicator makes the phase exactly $e(m3^{-j}R(w_0))$. Thus in both cases the prefix factor is $O_F(r^{-F})$ for every fixed $F$.

The suffix factors have joint Euclidean norm over all frequencies $O(1+l^{C/2})$ at each fixed $q_1$. At that count the integers $D(w_1)$ are distinct modulo $2^s$ by the parity bijection. Each residue modulo $3^r$ can contain at most $1+2^s l^C/3^r$ of the retained integers, each of weight $2^{-s}$. Since $2^s\gg3^r$, the assertion follows by Parseval. Multiplication and summation over $q_1$ now give an error
$$
             O_F((l+1)(1+l^{C/2})r^{-F})
                       +O(e^{-c_0r}+l^{-C/2})
$$
at this level, restoring trimmed mass on both sides. Telescope the levels by uniform lifting, which preserves the sum norm. Sum over $q$, take $C$ sufficiently large in terms of $B$ and then $F$ sufficiently large using $r>K\ge l^{1/20}$. At the retained low level the law is precisely the one stated for $b'$, since $q\ge K$.

This proves the comparison for residues. The true integer satisfies
$$
          \frac{Y}{3^{a+q}}=\frac{U+b/3^a}{2^l}
                                  +\frac{D(w)/2^l}{3^{a+q}}.     \tag{5}
$$
Except with probability $O(l^{-C/2})$, the correction $D(w)/2^l$ is at most $l^C$. On central counts this gives $Y<3^{a+q}$ except for an exponentially thin strip at the top of the $U$ range, so the comparison holds for integer representatives.

### 2.2. An arbitrary initial segment

For a partial block of $U$ with length $\sigma2^l$, $0\le\sigma\le1$, compare the **subprobability** law relative to the full block. By (5) the selector $U<\sigma2^l$ can be replaced by $Y<\sigma3^{a+q}$ except at superpolynomially small cost, uniformly in $\sigma$. Indeed the disagreement lies in a strip of relative width $2^{-l}+l^C3^{-.45l}$ on the good event. In the full-block model this amounts to retaining the first $\lfloor\sigma3^{a+q-K}\rfloor$ high-trit indices, with at most one endpoint changed per class.

For general $V$ write $V=(m_0+\sigma)2^l$. In complete block $j$ the affine starting value differs from that in the first block by $j3^a2^l$, hence the departures are identical and $Y$ is shifted by $j3^{a+q}$. At fixed $q,b'$ the model high indices on all complete blocks and the final partial block consequently concatenate into one interval of length $V'$. The factor $2^l/V$ on the partial-block error is at most two. The joint mass of each class differs from its untrimmed count-and-residue probability by relative error $O(1/3^{a+q-K})$, since $m_0+\sigma\ge1/2$. Summation gives the claimed sampler uniformly in $V$.

## 3. Descending to a bounded floor

Begin with a uniform integer in $[0,2^{n+1})$, so $a=b=0$. For an input law as in §2 define the height
$$
                      w=\log_2 V+\gamma a.
$$
Use $l=\lceil\log_2 V\rceil$ steps while $l\ge M$, with $M$ a sufficiently large fixed integer. Take $K=\lfloor l^{1/10}\rfloor$. Replace the output using §2. Condition only on the sampled count and low trits, with $V'$ deterministic given the current parameters and that count. This gives exactly the next input law with exponent $K$, sampled low residue $b'$, and
$$
 \begin{aligned}
           w' &= w-l+\gamma q+O(2^{-c_1 l}),\\
        \tfrac23 l &\le \lceil\log_2 V'\rceil\le .90l
                 \quad\text{on the central counts}.               \tag{6}
 \end{aligned}
$$
Indeed $\log_2 V-l\in(-1,0]$, and $(a+q-K)\gamma$ lies between $(.45\gamma-o(1))l$ and $(.55\gamma+o(1))l$. Thus $K\le(\lceil\log_2 V'\rceil)^{1/5}$ and the hypotheses are preserved. Stop on leaving the central counts as an error. Their cumulative probability and the total TV costs are $O_B(M^{-B})$ for any fixed $B$, since the lengths shrink geometrically.

There is a useful caution about this iteration. The next block length and multiplier exponent need not be read from an actual trajectory's past. In comparing experiments, first run the original trajectory for the chosen length and keep only its endpoint and count. The new low trits can be read from that endpoint. Future steps depend on the endpoint and the retained parameters, so their joint law with total elapsed time can change by at most the one-step TV error upon making the substitution. Induct on the remaining maximum number of blocks, or telescope successive replacements of the initial blocks. For a statement about actual paths one may run the same parameter-update rule on the true trajectory, stopping on noncentral counts. Each conditional model input before substitution is the prescribed fresh **distribution**, not an assumption of fresh bits on the true path. No conditional equality after revealing the previous full word is asserted.

In the model couple each new count to the next $l$ bits of one iid fair sequence, as the block length is determined by earlier choices. The total number $S$ of steps is at most $10(n+1)$ by (6). Write $B_t$ for the sum of the first $t$ fair bits minus $t/2$. On successful termination the endpoint is below $2^{M+O(M^{1/5}+1)}$, since $3^a V=2^w$ then. Summing (6) gives
$$
                \mu S=n+1-w_{\rm final}+\gamma B_S+O(1).          \tag{7}
$$
The maximum of $|B_t|$ for $t\le10(n+1)$ is $O_{\Pr}(\sqrt n)$ by the simple maximal inequality. Thus, apart from the comparison error and a tail arbitrarily small by increasing $L$, the true launch reaches this fixed bounded set by $n/\mu+L\sqrt n$. Restricting to the top half of the original cube costs at most a factor two in any upper bound on an exceptional probability.

For fixed $M,b$ the finite set below this bound has a finite maximum first-hit time to $b$ among its members that hit, using zero if none hit. This need not be known effectively. If an original hit has not yet occurred by the observation time and ever occurs, the endpoint must be such a member. Add the fixed maximum to the time bound. Sending $n\to\infty$, $L\to\infty$ and then $M\to\infty$ proves (1). The same argument gives, for the octave, $\limsup_n\Pr(\min_{j\ge0}T^j X\ge2^{2M})\ll_B M^{-B}$ for large $M$. No assertion that a fixed floor is reached with probability tending to one was used.

### 3.1. Maximal counts and two-sided clock tightness

In fact for $t_*=\lfloor n/\mu\rfloor$ on the ordinary octave,
$$
             \boxed{\ \max_{0\le t\le t_*}|Q_t(X)-t/2|
                                  = O_{\Pr}(\sqrt n).\ }         \tag{7a}
$$
For each $\epsilon>0$ there is a fixed $M$ and a constant $C$ such that, for all sufficiently large $n$, with probability at least $1-\epsilon$ some $y\le2^{2M}$ is visited by $t_*+C\sqrt n$. Both constants here may depend on $\epsilon$. For each fixed $y$ the first visit date and odd count **on visits** differ from $t_*,t_*/2$ respectively by $O_{\Pr}(\sqrt n)$ in the unconditional exceptional-probability sense.

Here are details because the sampler of §2 does not preserve past words. Index the successive blocks by $j=0,1,\ldots$ with lengths $l_j$. At the beginning of one model block the prescribed input law has density at most two relative to the full low $l_j$-bit period on the variable $U$. The multiplier $3^a$ permutes those residues. The probability in this block that a centered count change at some prefix exceeds $L\sqrt{(j+1)l_j}$ in modulus is at most $C_3e^{-c_3 L^2(j+1)}$ by the maximal fair-walk bound. This tests the **actual departures of that block** on its input distribution.

To bound failure anywhere on the true trajectory from a model input, add the present block's probability of failure to the probability of later failure **ignoring** the present test. This latter event is a function of $(q,Y)$ and the retained parameters, so for that term alone use the TV replacement of §2. Add noncentral counts as errors and repeat on the next model inputs. Induction gives a total upper bound $O(e^{-c_4L^2})+O_B(M^{-B})$ for $L\ge1$ by (6). In particular no earlier failure-free prefix was imposed on any later model law.

On the complementary event, the maximal centered count change through the actual terminal date $S$ is at most
$$
             L\sqrt{n+1}\sum_{j\ge0}\sqrt{j+1}\,(.90)^{j/2}.
$$
The same parameter recursion (6) driven by the actual block counts implies $|S-t_*|\ll M+L\sqrt n$. If $S<t_*$ the additional centered count variation is bounded by $(t_*-S)/2$ deterministically. This proves (7a) by restricting to the octave, increasing $M,L$ for any desired tolerance, then taking $n$ large. The finite-set visit assertion follows from §3.

A hit at $t\le t_*$ requires
$$
               \log_2 y\ge n-\mu t+\gamma(Q_t(X)-t/2),
$$
by the nonnegative affine correction. This and (7a) exclude an earlier hit by more than $O_{\Pr}(\sqrt n)$, and (1) controls later hits. Since the count changes by at most one per date, its value on the hit differs from $t_*/2$ by $O_{\Pr}(\sqrt n)$ too. The same conclusions hold simultaneously for each fixed finite menu of targets by a union bound. This is enough for the population estimates needed in [Pad](../response/PAD.md).

## 4. Removing the low-trit dependence on the count

Let $\pi_K$ be the law modulo $3^K$ obtained by iterating the random maps
$$
                         y\longmapsto(3^e y+e)/2
$$
at independent fair bits $e$, with division by two modulo $3^K$, from a remote past. This is well defined and stationary. Once the last $r$ bits contain at least $K$ ones, the current value is the same for every input $r$ steps ago. The coupling failure at $r=4K$ is $O(e^{-cK})$. For the sampler of §2, $b'$ is the result of these updates starting at zero, since the numerator in the affine identity is $D(w)$.

The law of $(q,b')$ is within
$$
                 O\left(\sqrt{K/l}+e^{-cK}\right)                 \tag{8}
$$
of independent $\operatorname{Binomial}(l,1/2)$ and $\pi_K$. To see this, replace $b'$ by the value computed on just the last $4K$ bits starting at zero. On conditioning on those bits the count is a translate of $\operatorname{Binomial}(l-4K,1/2)$ by their number of ones. Compare to the same binomial translated by a fresh independent number of ones in $4K$ bits. The mean absolute translation difference is $O(\sqrt K)$. The TV cost per unit translation of a binomial law equals its largest atom by unimodality, hence is $O(l^{-1/2})$. The two coupling errors for the trits complete (8). Using (8) sacrifices the arbitrary inverse powers, so §3 deliberately retained the original joint law.

## 5. Aligning two height distributions

Normalize $|f|\le1$. Write
$$
   A(V,a,b)=\frac1V\sum_{0\le u<V}f(3^a u+b),\qquad
   P_K(t)=\mathbb E_{b'\sim\pi_K}
         A\big(\lfloor2^{t-\gamma K}\rfloor,K,b'\big).
$$
We use $P_K$ only when $t-\gamma K\gg1$. Uniformly in the offsets, comparing averages over initial segments gives
$$
       |P_K(t)-P_K(s)|\ll |t-s|+2^{-\min(t,s)+\gamma K}.           \tag{9}
$$
Use heights $w=\log_2 V+\gamma a$ and $a\le w^{1/6}$. For any block length $l$ between $.2w$ and $.8w$, and $l^{1/20}\le K\le l^{3/20}$, §§2 and 4 give
$$
               A(V,a,b)=\mathbb E_{q\sim\operatorname{Bin}(l,1/2)}
                               P_K(w-l+\gamma q)+O_f(w^{-2/5}).    \tag{10}
$$
Indeed $l^{1/5}\ge w^{1/6}$ for large $w$, $V\gg 2^l$, and $\sqrt{K/l}=O(l^{-17/40})$. Noncentral counts are negligible. Every input above $2^l$ times the fixed cutoff stays above it during this segment by $T(y)\ge y/2$. The remaining fraction is exponentially small. This use of invariance needs no hitting-time hypothesis.

**Local oscillation.** For two triples $(V,a,b),(V',a',b')$ as above with heights $w,w'$ satisfying $|w'-w|\le w^{2/3}$, we claim
$$
                    |A(V,a,b)-A(V',a',b')|\ll_f w^{-c_2}           \tag{11}
$$
for some absolute $c_2>0$. Use $K=\lfloor w^{1/10}\rfloor$ in both formulas (10). Put $\Delta=w'-w$, $l=\lfloor w/2\rfloor$, and start with $d_0$ the integer nearest $\Delta/\mu$ and $j_0$ nearest $d_0/2$. Then $\Delta-d_0+\gamma j_0=O(1)$. We need integers $d,j$ satisfying
$$
    |d-d_0|+|j-j_0|=O(w^{1/10}),\qquad
                 |\Delta-d+\gamma j|\ll w^{-c_3}.                \tag{12}
$$

For completeness, the classical fixed linear-form bound $\|h\gamma\|\gg |h|^{-C}$ for nonzero integers $h$ follows from [Matveev's theorem, stated here as Theorem 3.1](https://nyjm.albany.edu/j/2020/26-32v.pdf#page=4), applied to $h\log3-k\log2$ with $k$ the nearest integer to $h\gamma$. The two positive rationals are multiplicatively independent and all heights and degrees are fixed. Dirichlet approximation gives a reduced $p/q$ with $1\le q\le R=\lfloor w^{1/10}\rfloor$ and $|\gamma-p/q|\le1/(qR)$. The lower bound gives $q\gg R^{1/C}$. The first $q$ multiples of $\gamma$ are therefore a net on the unit circle of mesh $O(R^{-1/C}+R^{-1})$. Approximate $-(\Delta-d_0+\gamma j_0)$ modulo one by one such multiple, using its index to adjust $j$ and the nearest integer to adjust $d$. This proves (12).

Use $l'=l+d$ for the second triple, still in the allowable range. The TV distance between a $\operatorname{Binomial}(l',1/2)$ variable and a $\operatorname{Binomial}(l,1/2)$ variable shifted by $j$ is at most
$$
                   O\left(\frac{1+|j-d/2|+\sqrt{|d|}}{\sqrt w}\right)
                         =O(w^{-1/6}).
$$
Compare via the common shorter binomial and an independent sum of $|d|$ fair bits, with either sign of $d$, and use the unit-shift bound from §4. With the shift enforced the two arguments in (10) differ by $\Delta-d+\gamma j$, and both are at least a positive constant times $w$. Equations (9), (10), (12) prove (11).

## 6. From a local comparison to a limit

Fix a large real $W$ and take $W\le w\le1.05W$. Set $w_0=.92 W$, choose $l$ nearest $(w-w_0)/\mu$, and take $K=\lfloor W^{1/10}\rfloor$. Throughout this range $.2w\le l\le .8w$, so apply (10). Except with exponentially small probability in $W^{1/5}$, the argument $w-l+\gamma q$ is within $O(W^{3/5})$ of $w_0$. Each average in $P_K$ at such an argument has actual height within that same range up to an exponentially small rounding error and exponent $K$ within the bound of (11). Consequently (11) compares it to
$$
                             A(\lfloor2^{w_0}\rfloor,0,0)
$$
to accuracy $O_f(W^{-c_4})$, for some fixed $c_4>0$. Thus any two triples with heights in $[W,1.05W]$ differ in mean by that order. Chain, for example, through overlapping intervals with left endpoints $(1.02)^j W$ and use a triple of exponent zero in each overlap. The geometric error sum is $O_f(W^{-c_4})$ all the way to infinity. This is the Cauchy criterion for the common limit. Taking exponent zero gives the natural mean and proves (2).

## 7. Arbitrary translations and positive basin mass

We record how the one-block estimate supplies the input of [PR 237, TAO §4][T] **without** the separate geometric waiting-time Fourier estimate in that source. The inverse argument here is the positive-record construction there. It gives
$$
           p_y=\lim_{V\to\infty}\frac{\#\{1\le x\le V:\tau_y(x)<\infty\}}V
                             \gg 1/y \qquad(y\ge3,\ 3\nmid y).    \tag{13}
$$
Existence follows from §6 for the visit indicator. Positivity is an additional argument.

### The translated comparison

For any $H$ consecutive positive starting integers let $l=\lfloor(\log_2 H)/8\rfloor$. Sample $x$ uniformly there. For $0\le a\le l^{1/5}$, the conditional laws of $(Q_t(x),T^t x)$ in **each** class of $x\bmod 3^a$ are pairwise within $O_B(l^{-B})$ in total variation for any $B$, uniformly for $t\ge l$. Indeed partition the interval into full aligned blocks of length $3^a2^l$ and at most two end pieces. In a full block beginning at $m3^a2^l$, each class consists of $x=m3^a2^l+3^a U+b$ with $0\le U<2^l$. By §2 the pair after $l$ steps is modeled by the **same** law for all $b$, translated in the second variable by $m3^{a+q}$ at count $q$. The number of points per class in each full block is identical. End pieces cost $O(3^a2^l/H)$ even within each class. The later pair is a function of the earlier pair. In particular with $d(x)=3\,1_{\{x=2\bmod 3\}}-1$,
$$
    \sup_{|g|\le1}
       \left|\sum_{x\text{ in the interval}}
                        d(x)g(Q_t(x),T^t x)\right|
                      \ll_B H(1+\log H)^{-B}.                     \tag{14}
$$
The initial class frequency discrepancy contributes only $O(1)$. This is the fixed-clock input used next.

### Inverse rows

Use the integer score $D_i=11i-20Q_i(x)$ in this paragraph only. Keep a path of length $t$ ending at $y$ when $D_t>D_i$ for all $0\le i<t$. Each nonempty suffix then has odd fraction below $11/20$. Include the empty path at $t=0$. Weight a path of grade $j=Q_t(x)$ by $R^{-1}=3^j2^{-t}$. Let $A_t(y)$ be the total of these weights over positive integer launches. At fixed $t,j$,
$$
              R(y-C_0)\le x\le Ry,\qquad R\ge(2/3^{11/20})^t .
$$
The final additive correction is bounded by $C_0=\frac12\sum_{s\ge0}(3^{11/20}/2)^s$ by the suffix condition.

Prefixing an even predecessor multiplies weight by $1/2$ and always works. An odd predecessor contributes $3/2$ times the old weight when $x=2\bmod3$ and $m=11t-20j>9$. The latter inequality imposes positivity of the new whole suffix. Thus $A_{t+1}-A_t$ is half the weighted sum of $d(x)$ with a deletion at low scores. We verify uniform summability of these changes.

For $0<m\le t/1000$, take $r=\lfloor t/100\rfloor$. The record condition forces $Q_r>(11r-m)/20>.53r$ for large $t$. The complete binary periods of length $2^r$ and the binomial tail bound give $O(Re^{-c r}+2^r)$ candidates in the enclosing interval. Since $2^r/R$ is exponentially small, these grades including the deletion cost exponentially little after summation. For $m>t/1000$, take $r'=\lfloor t/22000\rfloor$. Every earlier score through $r'$ is less than $m$ automatically. At fixed $t,j,y$, membership in the record row is therefore a test of $(Q_{r'},T^{r'}x)$ alone. Split the enclosing interval restricted to positive integers into consecutive blocks of length $2^{r'}$ and a remainder. Apply (14) on each block and the trivial bound on the remainder. After weighting, the cost per grade is $O_B(t^{-B})$ for any $B$. The number of grades is $O(t)$, so
$$
                    \sup_y|A_{t+1}(y)-A_t(y)|\ll_B(1+t)^{-B}
$$
after raising the input exponent. The limit $A(y)$ is uniform in $y$.

A word of grade $j$ is valid precisely on one residue class of $y\bmod3^j$, since $2^t y\equiv D(w)\pmod {3^j}$ in the word notation of §1. Backward doubling is unrestricted and each odd inverse requires the correct trit, then preserves positivity. Averaging $A_t(y)$ over $y\bmod3^t$ thus gives the probability that a fair walk with increments $11,-9$ stays strictly positive at all nonzero dates through $t$ by reading the word backwards. This has an absolute positive lower bound. Prescribe a sufficiently long initial run of $11$'s and apply the exponential moment $\tfrac12(e^{-11u}+e^{9u})<1$ at a small $u>0$ to sum the ruin probabilities thereafter.

Hence by uniform convergence, $A$ has a positive absolute lower bound on some whole fixed class modulo $3^K$, since the finite rows are locally constant. The class consists of units, as $A(y)=0$ on multiples of three by the all-even inverse path. For any unit $y$ choose $e\ge2$ bounded by an absolute constant with $r=(2^e y-1)/3$ in this fixed class. This is possible since 2 generates the units modulo $3^{K+1}$, by repeated cubing of 4 and $v_3(4^{3^i}-1)=i+1$. From $r$ to $y$ take one odd step and $e-1$ halvings. Every nonempty suffix has positive score, so concatenation gives $A_{t+e}(y)\ge3\cdot2^{-e} A_t(r)$ and thus $A(y)\gg1$ uniformly on the units.

For $y\ge3$ the retained starts are distinct over all $t$. Otherwise a nonempty return from $y$ to itself has odd fraction below $11/20$. Such a return avoids $1,2$ and multiplies the state by at most $(10/3)^j2^{-t}$ over any segment of length $t$ and count $j$. The odd fraction on a return is therefore at least $1/\log_2(10/3)>11/20$, a contradiction. Every start in a row has $1/x\ge1/(Ry)$ and $x\le2^t y$. Summing the disjoint rows through $t\le\log_2(V/y)$ gives lower logarithmic density $\gg1/y$ at this fixed $y$. Natural density equals logarithmic density when the former exists, proving (13). All constants in this positivity argument can be impractically small. The proof does not give any particular cutoff for testing a proposed target.

## 8. What still needs review

[check_renewal.py](check_renewal.py) replays the affine identities and finite inverse rows. The arithmetic input particular to this route is the uniform rational-phase extension (3) and the layer comparison (4), especially the distinction between cutting a **prefix of the input interval** in (5) and conditioning on a departure word. The renewal estimate keeps no extra side information from earlier blocks other than the parameters specified there. The natural mean theorem does not supply the rotation-average estimate [Single (3)](SINGLE.md). It is possible for general bounded tables to have small ordinary disparity and large angular correlations.

[F]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md

[T]: https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/harmonic/TAO.md
