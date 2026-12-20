# A real and ternary density for ordinary first entrances

**PROPOSED, conditional on the same inputs as [Entrance](ENTRANCE.md).** We give a deterministic table that approximates the first-entrance probabilities in sum norm, including for arbitrary sets of landing sites. Averaging over sites separates a real coordinate and a ternary address. The resulting density has a stretched-exponential tail. For comparison [PR 237, Tail](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/TAIL.md) gives an inverse-square tail for the unrestricted inverse law. Here the first-entrance condition is crucial.

Use $M$, $J_M$, $t_M$, $Y_M$, $\nu$, $\eta$ and $b_*=2-\eta$ as in [Entrance](ENTRANCE.md). The last step into $J_M$ from above $M$ is a halving. At a chosen landing $y\in J_M$ the previous vertex is therefore $v=2y$. Use ternary integers $\mathbb Z_3$ with Haar probability $m$.

## 1. A finite table

A binary word $w$ in chronological order gives affine map $F_w(u)=a_w u+B_w$, with $a_w=3^{q(w)}2^{-|w|}$, by composing $u/2$ and $(3u+1)/2$. It is legal at $z\in\mathbb Z_3$ if $z\in F_w(\mathbb Z_3)$, one residue modulo $3^{q(w)}$. On that residue set $I_w z=F_w^{-1}(z)$. At positive integer endpoints a legal word yields a genuine positive predecessor. Each inverse step is doubling or $(2z-1)/3$, the latter allowed exactly at $z\equiv2\pmod3$.

For $1<s\le2$ put
$$
 K_d(s,z)=\sum_{|w|=d} a_w
   \mathbf1_{w\text{ legal at }z}
   \mathbf1_{a_u<s\text{ on every nonempty suffix }u\text{ of }w}.
                                                               \tag{1}
$$
In particular $K_0=1$. The table reads only $z\bmod 3^d$ and comparisons with powers of two and three. Using just the first $d$ inverse bits in this formula gives the following approximation to $e_M(y)$, the limiting probability of first entrance at $y$. For every $B>0$, any $0<\eta_0<1-H_2(22/35)$ and $1\le d\le M/2$,
$$
 \boxed{\displaystyle
    \sum_{y\in J_M}\left|\nu e_M(y)-\frac{K_d(2y/M,2y)}{2y}\right|
       \ll_B d^{-B}+M^{-\eta_0}+d^{5-\eta}/M .}                    \tag{2}
$$
Constants can also depend on $\eta_0$. One may take $d$ of order $\log M$, or a small positive power of $M$. This is a mathematical approximation, with no polynomial running time claimed for forming the table. An entry for the missing outcome can be handled by [Entrance (1)](ENTRANCE.md).

## 2. The limiting density and entropy

There is a nonnegative function $K(s,z)$ such that
$$
 \int\sup_{1<s\le2}|K_d(s,z)-K(s,z)|\,dm(z)\ll_B d^{-B}
                                                                \tag{3}
$$
for every $B>0$. Each $K_d$ and also $K$ satisfy
$$
       m\{z:\sup_{1<s\le2} K(s,z)>u\}\ll
                           \exp(-c u^{1/b_*})\quad(u\ge1) .      \tag{4}
$$
In (4) the constants are uniform for the finite tables. No pointwise bound on all infinite addresses is inferred.

Let $S$ be continuous uniform on $(1,2]$, and $Z$ independent with law $m$. Define
$$
                     W=\frac{K(S,Z)}{\nu S}.
$$
For $M\to\infty$ let $p_y$ be the first-entrance probabilities of the limiting shortcut law, or any finite law from [Entrance §1](ENTRANCE.md) with $X/M\to\infty$. In the odd-map case relabel its finite outcome by the unique power-of-two multiple in $J_M$. At a **uniformly selected site** $y\in J_M$,
$$
                 (2y/M,\ 2y,\ M p_y)\Longrightarrow(S,Z,W),       \tag{5}
$$
with the second coordinate in $\mathbb Z_3$. In particular $\mathbb E W=2$, with the factor two from using $M$ instead of $|J_M|$. For a **random entrance**, the limit law of the first two coordinates has density $W/2$ with respect to $ds\,dm$. This is a change of measure, with no assumption that a first landing is uniform within a residue class.

For natural logs and all outcomes including $\infty$ we have
$$
 \begin{split}
  \lim M^{p-1}\sum_y p_y^p &=\tfrac12\mathbb E W^p,
              &&1<p<1/(1-\eta),\\
  \lim\left(\log M+\sum_y p_y\log p_y\right)&=\tfrac12\mathbb E(W\log W),
              &&0\log0=0 .
 \end{split}                                                    \tag{6}
$$
These statements give the actual limiting entropy deficit as an integral. They do not give a certified numerical value for that constant.

## 3. Uniform bounds and convergence of the table

For a slope $\beta$ use the score $\beta i-Q_i$. Write $L_n^\beta(z)$ for the sum of legal weights $a_w$ at length $n$ with every nonempty suffix having odd fraction strictly less than $\beta$. This is the strict record row. It is uniformly bounded for either slope used below. For $\beta$ close to $\log_3 2$ this follows from the binomial row bound in [Floor §2](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/slopes/FLOOR.md). The row at $\beta_0=22/35$ is bounded by inclusion. Ordinary positive representatives suffice for each finite table.

Let $\mathcal R_j^\beta(s)$ consist of words of length $j$ with odd fraction at least $\beta$ in every nonempty **prefix** and with $a_u<s$ on every nonempty **suffix**. Include the empty word. Cutting at the first maximum of the score gives
$$
 K_d(s,z)=\sum_{j=0}^d\ 
     \sum_{w\in\mathcal R_j^\beta(s)\text{ legal at }z}
                     a_w L_{d-j}^\beta(I_w z).                    \tag{7}
$$
Indeed any suffix extending farther back than $w$ has its multiplier reduced by the strict inequality on the additional piece. The empty $w$ is allowed since $s>1$.

For $\beta$ sufficiently close to $\log_3 2$ as in Entrance, the weight at a single $j$ in (7) is at most $C(j+1)^{1-\eta}$, **uniformly at every ternary address**. Represent the address by a positive endpoint $v>2j+2$ in its class modulo $3^j$. At fixed grade $q$, $R=2^j3^{-q}$, every word is now a different start in $[R(v-j),Rv]$ as the suffixes bound the additive term by $j$. The translated interval argument of [Entrance §3](ENTRANCE.md#3-multiplicity-at-a-short-distance-from-the-cutoff) gives $O(((1+j)R)^{1-\eta})$ starts. Multiplying by $1/R$ and summing the geometric bound over $q$ proves the assertion. In particular
$$
                     K_d(s,z)\ll (1+d)^{b_*}.                     \tag{8}
$$
On the other hand the integral over $m$ of the part with $j\ge l$, taking the supremum over $s$, is at most $C e^{-cl}$. It suffices to put $s=2$. Legality has measure $3^{-q}$, so each word has mean weight $2^{-j}$ before the bounded factor $L_{d-j}^\beta$. The prefix restriction requires at least $\beta j$ ones, and $\beta>1/2$. Truncating at a small constant times $u^{1/b_*}$, using the uniform bound for the early part and Markov's inequality on the rest, gives (4) for the finite tables.

For convergence, use (7) with $\beta_0$. By [PR 231, Record cones §4](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md) there is a continuous $\Lambda$ on $\mathbb Z_3$ with
$$
       \|L_n^{\beta_0}-\Lambda\|_\infty\ll_B (1+n)^{-B}
$$
for all $B>0$. Define $K$ by extending the $j$ sum in (7) to infinity and replacing the final row by $\Lambda$. Use the convergent series simultaneously for all $s$ on the full measure set where it is finite at $s=2$, and put zero elsewhere. For $j\le d/2$ the row error is $O_B(d^{-B})$ against a bounded sum of mean weights. Both tails have exponentially small integral by the same argument at $\beta_0$. This gives (3) and hence (4), for example along an almost surely uniformly convergent subsequence.

## 4. From a ternary word to an actual first landing

Use (7) at $v=2y$, $s=v/M$, $\beta=\beta_0$. An admissible remaining word in the genuine cut of [Entrance (7)](ENTRANCE.md) satisfies, for every suffix $u$,
$$
                  v>Ma_u+B_u .                                  \tag{9}
$$
The table only requires $v>Ma_u$. These tests can differ only if $v$ lies within $d$ above one of the $O(d^2)$ numbers $M3^q2^{-l}$, $1\le l\le d$, $0\le q\le l$, because $B_u\le d$ on a word passing the relaxed tests. In particular the **sum over all sites** of the extraneous terms of the table divided by $v$ is $O(d^{5-\eta}/M)$ by (8). There are $O(d^3)$ possible exceptional integers and the exact test is stronger.

Keep only the true terms. Each corresponds to a summand at $z=I_w v$ in Entrance (7), with $j=t_M(z)-1$. The reciprocal weights in these sums have bounded total uniformly in $M$, by Entrance (4) for $j=0$ and (5) for $j\ge1$ at $\beta_0$. In both the table and the true sum the part with $j>d/2$ costs $O(e^{-cd}+M^{-\eta_0})$ by (5), since $a_w/v\le1/z$. On the other terms replace $L_{d-j}^{\beta_0}(z)$ by $\Lambda(z)$ at total cost $O_B(d^{-B})$.

It remains to compare $a_w\Lambda(z)/v$ with $\nu u(z)=\lambda_z/z$. First, $a_w/v=(1-B_w/v)/z$, with $B_w\le d$. Second,
$$
                          |\Lambda(z)-\lambda_z|\ll1/z.
$$
Indeed Record cones §§1,3–4 identify the two limits as the first moment and the mass of the same measure, respectively. Its variable is $x/(zR)$ for a strict precursor $x$ with inverse multiplier $R$, and lies in $[1-C_{\beta_0}/z,1]$ by the additive bound in [Entrance §2](ENTRANCE.md#2-inputs-and-the-cut-before-the-final-halving). The measure has uniformly bounded mass. Since $z>M$, the combined replacement costs $O((d+1)/M)$, proving (2).

## 5. Taking the two limits

For finite sources in $[1,X]$ with $X/M\to\infty$, the difference between their probability vector on $J_M$ and $e_M$ goes to zero in sum norm. Indeed, truncate the genuine cut at any fixed $j\le L$. All resulting $z$ are $O_L(M)$ and the density estimate of Record cones (3) then has uniform error $o(1/z)$, with bounded sum of reciprocal weights. The discarded tail on both laws is bounded by Entrance (5) at $\beta_0$, using also the uniform cone counting bound. First let $M$ tend to infinity and then $L$ tend to infinity. Starts at most $M$ have negligible mass. Subtraction at $X/4$ and then at half-scales gives the other laws as in Entrance §5. Every missing outcome has vanishing probability by Entrance (1).

At fixed $d$, a uniform site in $J_M$ makes $(2y/M,2y\bmod 3^d)$ converge to a uniform continuous variable and an independent uniform residue. The finitely many real thresholds in $K_d$ have limiting probability zero, and more fixed trits may be retained for the joint law. Equation (2) bounds the mean absolute error in $Mp_y$ up to a constant factor. Letting $M$ grow first and then $d$ grow, (3) proves (5). Equation (6) of Entrance supplies a uniform bound on a strictly higher moment for every exponent in (6) here. This gives uniform integrability, including for $w\log w$ and for the mass of the negligible outcomes outside $J_M$, with zero values added there when comparing site samples. It proves (6) and the asserted change of measure.

[check_entrance.py](check_entrance.py) checks the cuts and finite table by exhaustive word calculations and by direct ordinary iteration. The limiting claims rely on the analytic inputs above.

## 6. Large atoms at every sufficiently large threshold

Balanced inverse words, the mechanism of [Weaver 12, Theorem 15](https://rstation.ai/problems/collatz/papers/12), yield lower bounds also for the **distribution** in (4) and (5). There are absolute positive constants such that
$$
 \begin{split}
 m\{z:K(s,z)\ge u\}&\gg e^{-C u} && (1<s\le2,\ u\ge1),\\
 \#\{y\in J_M:M p_y\ge c d\}&\gg M2^{-d}
                &&(d_0\le d\le\log_2 M-5).
 \end{split}                                                     \tag{10}
$$
The second line holds for every sufficiently large $M$, in the limiting laws and in the stated finite laws provided $X\ge C_1 M$. In particular one can take $d$ proportional to $\log M$ at **every** large threshold and get a power of $M$ many such atoms. Unlike the cited infinitely many thresholds with the odd landing exactly at the threshold, our landing site is allowed to vary.

In reverse order choose bits with count $q_j=\lfloor j\log_3 2\rfloor$ through each length $j$, through a final length $d$. A word of length $j$ means these first $j$ bits read back in forward order. Its multiplier is in $(1/3,1]$. The addresses legal for the length-$d$ word form one cylinder modulo $3^{q_d}$, of measure at least $2^{-d}$. All shorter words are legal there too. For each new strict high of $q_j-\beta_0j$ the length-$j$ word belongs to $\mathcal R_j^{\beta_0}(s)$ for every $s>1$. Indeed differences from all earlier dates give the forward prefix tests. The number of such highs with $j\le d-2$ is $\gg d$ for large $d$ since the score grows with a fixed positive drift and each jump is at most one. Each corresponding $I_w z$ is a ternary unit, since the remaining inverse continuation has an odd step within its next two bits. Record cones §4 gives $\Lambda\gg1$ on units. Summing those terms in the series for $K$ proves the first line, after adjusting $d$ to $u$.

For the second line choose even $v=2y$ in $[3M/2,2M]$ on the same cylinder. There are $\gg M2^{-d}$ choices by the odd modulus and the range of $d$. Every suffix of these words has multiplier at most one, and $B_u\le d$, so (9) holds. The corresponding roots $z=I_w v$ are units in $(M,6M]$. They are distinct since $t_M(z)-1=j$. Their full strict cones give disjoint real entrances by [Entrance §2](ENTRANCE.md#2-inputs-and-the-cut-before-the-final-halving). Each contributes $\gg1/M$ to the limiting probability by (7) there.

For the finite laws the uniform asymptotic of Record cones (3) gives $\gg X/z$ starts in the cone in $(X/4,X]$ as soon as $X/z$ is sufficiently large. To keep only odd starts, membership of an even $x$ in this cone agrees with membership of $x/2$ on this interval if $X/4>z$. Removing the initial halving preserves every strict suffix condition. Prepending one preserves them too. Thus the even count is obtained by subtracting the counts through $X/8$ and $X/2$ in the appropriate order. The odd count has main term $3X u(z)/8$, with uniform $o(X/z)$ error as $X/z$ grows. This proves (10), including the odd-map version by the relabeling in Entrance. The exponential lower bound and stretched-exponential upper bound do not determine the exact tail order.
