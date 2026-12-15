# A dichotomy for late stopping times and survival pressure

**Proposed written theorem.** A single power saving at *any* fixed logarithmic deadline forces the exact binomial exponent at **every** deadline just to the late side of the usual drift time. If there is no such saving, then at **every** logarithmic deadline the upper counting exponent is one. Both cases include the behavior of all ordinary exceptions. Which case holds is open. The exact-rate conclusion uses [SLOPE](SLOPE.md) with its inputs. The dichotomy is stronger than a test for Collatz because it also asks about long finite transients.

Compare the early exponents of [PR 231, RATES][R], the fixed-target late saturation test of [DELAY][D], and the arrival versus density-rate comparison of [REACH][H]. [PR 237, RADIUS](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/poles/RADIUS.md) gives a related pressure dichotomy at the odd clock with multiplicative survival weights, allowing finitely many extra cycles. Here a finite extra cycle already puts us in (2). We give the exact tilted survival law in the logarithmic case and a joint version in two independent variables. The proof keeps the record constraint on **all** incoming prefixes, whichever surviving suffix follows.

## 1. Statement

Use the shortcut map $T$ and first arrival time $\tau$ at 1, including date zero and allowing infinity. Use binary logs, $\gamma=\log_2 3$, $\mu=1-\gamma/2$ and put
$$
      N(X,c)=\#\{1\le x\le X:\tau(x)>c\log_2 X\},\qquad c>0 .
$$
Exactly one of the following alternatives holds.

* **Logarithmic.** All starts satisfy $\tau(x)\le K\log_2(2x)$ for a finite common $K$. For some $\epsilon>0$ and every fixed $1/\mu<c<1/\mu+\epsilon$,
$$
       N(X,c)=X^{E(c)+o(1)},\qquad
       E(c)=c[H_2(p)-\gamma p]<1,\qquad
       p=\frac{1-1/c}{\gamma}.                                  \tag{1}
$$
* **Unbounded ratio.** For every fixed $c>0$,
$$
         \limsup_{X\to\infty}\frac{\log_2(1+N(X,c))}{\log_2 X}=1. \tag{2}
$$
This case includes even one nonterminating positive start, and also includes universal termination with unbounded ratios of finite times to $\log_2(2x)$.

For the corresponding pressure put
$$
       G_n(b,z)=\sum_{x\ge1,\ \tau(x)>n} x^{-b}2^{z Q_n(x)},
          \qquad b>1,\quad z\in\mathbb R.
$$
In the logarithmic case, for some $\delta>0$ and all fixed $1<b<1+\delta,\ |z|<\delta$,
$$
 \boxed{\displaystyle
        \lim_{n\to\infty}G_n(b,z)^{1/n}
                 = C(b,z):=\frac{1+2^z3^{b-1}}{2^b}.}           \tag{3}
$$
In the unbounded ratio case $\limsup_n G_n(b,0)^{1/n}=1$ for every $b>1$. Thus just above $b=1$ the upper exponential rate on the untwisted line is either identically one or precisely the explicit strictly smaller curve. No intermediate function is possible.

## 2. The record cost

Let $D_j=22j-35Q_j$, and call $j$ admissible from $u$ if $D_i(u)\le0$ for all $1\le i\le j$. Define
$$
                   A_j(b,z)=\sum_{\substack{u:\tau(u)>j\\
                                      j\ {\rm admissible}}}
                                    u^{-b}2^{zQ_j(u)}.
$$
Suppose the logarithmic bound holds. Then for some $\eta>0$, uniformly in $b>1$ and $|z|\le\eta$ apart from a prefactor depending on $b$,
$$
                        A_j(b,z)\ll_b 2^{-\eta j}.               \tag{4}
$$
Indeed $u\ge2^{j/K-1}$. In the octave $[2^l,2^{l+1})$, test $m=\min(l,j)$ low bits. At least $22m/35$ parities must be odd among them. The binary parity dictionary selects a fraction at most $2^{-\kappa m}$ of this octave, with $\kappa=1-H_2(22/35)>0$. For $j$ sufficiently large, $m\ge j\min(1,1/(2K))$. Sum $2^{-(b-1)l}$ over all $l\ge0$ and choose $\eta$ small enough to absorb $2^{|z|j}$.

Cut a survival path at the first maximum of $D$ through date $n$. The prefix of length $n-j$ ending at $u$ is a strict record. The remaining length $j$ is admissible and $\tau(u)>j$. No prefix on the original path meets 1. For $u=2$ this cut is possible only at $j=0$. Instead of using a record theorem at the standard cycle, we bound these paths separately. Indeed $T^n x=2$ with $\tau(x)>n$ and $n\ge1$ requires $T^{n-1}x=4$ and $\tau(x)>n-1$. The last step is even. Thus, writing $G_n^{\circ}$ for the part with $T^n x\ge3$, we have $G_n\le G_n^\circ+G_{n-1}^\circ$. Every prefix and suffix cut on a path counted by $G_n^\circ$ has $u\ge3$, because neither 1 nor 2 can lead to a larger state.

By [SLOPE (5)](SLOPE.md), for each $\epsilon>0$ and $(b,z)$ sufficiently near $(1,0)$ we obtain
$$
 G_n^\circ(b,z)\ll_{b,z,\epsilon}
      \sum_{j=0}^n (2^\epsilon C(b,z))^{n-j} A_j(b,z).           \tag{5}
$$
Take $C(b,z)>2^{-\eta}$ by shrinking the neighborhood once. With (4) and then $\epsilon\downarrow0$ this proves the upper rate in (3). For $z=0$ the unbounded ratio alternative gives the other stated upper limit immediately. Choose $n$ with a survivor of $\log_2 x=o(n)$, and bound the sum above by $\sum x^{-b}$.

## 3. The lower rates

For (3) use the fixed nonperiodic odd target 5. Take $q$ nearest $pn$ with $p=2^z3^{b-1}/(1+2^z3^{b-1})$. By the unit lower bound of [TILT §5](TILT.md) there are at least
$$
                       2^{n[H_2(p)-p\gamma]+o(n)}
$$
ordinary odd starts with exactly $q$ gaps, total $n$, ending at 5. The lower bound alone is applied here, at mean clock $1/p$ close to two. The starts all survive, and $x\le 5\cdot2^n3^{-q}$. After weighting, the lower exponent per step becomes
$$
 H_2(p)-p\gamma-b(1-\gamma p)+zp=\log_2 C(b,z).
$$
This proves (3). For (1) use $n=\lceil c\log_2 X\rceil$ and $q=\lceil(n-\log_2 X+\log_2 5)/\gamma\rceil$. All those starts lie below $X$, with $q/n\to p$ as in (1). The same lower count applies. Conversely take $b=1+\log_3(p/(1-p))$ in (3) and $n=\lfloor c\log_2 X\rfloor$. Then $N(X,c)\le X^b G_n(b,0)$, and $b+c\log_2 C(b,0)=E(c)$. Also $1-E(c)=c(1-H_2(p))>0$.

For completeness, the upper exponent one in (2) comes from a single delayed source. Choose $n\to\infty$ with $\tau(u)>n$ and $\log_2 u=o(n)$. We can ensure $u$ is an odd ternary unit and $u\ge3$. Strip initial halvings, take one odd departure if needed, and strip the new halvings. This removes $O(1+\log u)$ steps, and one can reduce $n$ accordingly. For $X=2^{n/c}$, take the odd gap count
$$
         q=\left\lfloor\frac{\log_2(X/u)}{2-\gamma}\right\rfloor
$$
and total $2q$ into $u$. The unit lower bound gives at least $2^{q(2-\gamma)+o(q)}=X^{1-o(1)}$ starts, all at most $u(4/3)^q\le X$. None visits 1 on the way to $u$, and all survive past the required deadline. This proves (2).

## 4. Consequence inside the tilted population

Under the logarithmic bound, normalize the summands of $G_n(b,z)$ to a probability on $x$. For $(b,z)$ in the open range of (3), let $p=2^z3^{b-1}/(1+2^z3^{b-1})$. Then
$$
         \frac{Q_n(x)}n\longrightarrow p,\qquad
         \frac{\log_2 x}{n}\longrightarrow 1-\gamma p
$$
in probability, with exponentially small probability of each fixed positive deviation. For the first coordinate perturb $z$ up and down in (3) and apply the exponential Markov bound. For the second perturb $b$ down and up. Differentiability of $\log_2 C$ gives the displayed values. No distributional assertion in this section is made on the unbounded ratio alternative.

[R]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/RATES.md
[D]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/DELAY.md
[H]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/REACH.md
