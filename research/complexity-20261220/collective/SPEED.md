# A throughput limit with arbitrary interactions

**PROPOSED.** Use the positive shortcut and the exact register interface of [Terminal §1](TERMINAL.md). In particular $X\equiv U(x)+V(y)\pmod{2^{B+R}}$, $x,y$ range over $w$ bits each, and $T^B X\equiv F(x\wedge y)\pmod{2^R}$ with $F$ injective. The parties' shares can be arbitrary nonlinear functions and the prefix trajectory is unrestricted.

For any sequence of such constructions,

$$
 \liminf_{w\to\infty} B/w\ \ge\ 2.54 .
$$

For injective subset-sum codes $F(z)=d_0+\sum_i d_i z_i$ modulo $2^R$, this increases to **2.634**. These lower bounds count only steps **before** the readout. Their hypotheses allow repeated raw input leakage at every prefix date and require no intermediate configuration model. The argument does require exact correctness at the output for all inputs, including two special masks used below. It gives no superlinear obstruction.

## 1. The shares need full entropy even below the cut

Both $U\bmod2^B$ and $V\bmod2^B$ are injective. Indeed suppose $U(x)-U(x')=2^B d$. On setting $y=0$ the two trajectories have identical first $B$ parities and terminal difference $3^{Q_B}d\pmod{2^R}$. Their outputs agree, so $2^R\mid d$. The two seeds then agree modulo $2^{B+R}$ for **every** $y$. Taking $y=1^w$ proves $x=x'$. Interchange the parties for $V$. In particular $B\ge w$.

Use independent Bernoulli bits of probability $p$ as in Terminal, with binary entropy $h(p)$. It suffices to treat $B=O(w)$ along any proposed violating sequence. Reveal the low $B$ bits of each share, one pair at a time from the bottom. Just before revealing pair $t$, let $a_t,b_t\in[0,1/2]$ be the smaller conditional bit probabilities on the respective sides, and let $J_t=h(a_t)+h(b_t)$. The conditional bits are independent since all previous observations are separate. Given these previous observations the parity $p_t=T^t(X)\bmod2$ is the XOR of the two new bits and a known constant. This follows from the carry for addition and the triangular parity bijection. Thus

$$
 \Pr(p_t=0\mid\text{past})
 \ge a_t+b_t-2a_tb_t
 \ge a_t(1-a_t)+b_t(1-b_t).                                 \tag{1}
$$

For $0<r<1/2$ define

$$
 a=\frac{1-2r}{\log_2((1-r)/r)},\qquad b=a h(r)-r(1-r).
$$

Then $u(1-u)\ge a h(u)-b$ on $[0,1/2]$. This is the supporting tangent in the entropy variable. The derivative $(1-2u)/\log_2((1-u)/u)$ increases because, writing $v=1-2u$, the function $\operatorname{arctanh}(v)/v$ has a power series in $v^2$ with nonnegative coefficients. Consequently (1) is bounded below by $a J_t-2b$.

## 2. Paying for all suffixes

With probability tending to one,

$$
 \sum_{t<B}J_t=2w h(p)+o(w),\qquad
 \sum_{s\le t<B}(1-p_t)\ \ge\ a(2w h(p)-2s)-2b(B-s)-o(w)
 \quad(0\le s\le B).                                        \tag{2}
$$

For the first assertion, let $I_t$ be the negative base-two logarithm of the conditional probability of the observed pair. Then $I_t-J_t$ has conditional mean zero and bounded conditional second moment, by boundedness of $u\log_2^2 u$ on $[0,1]$ with the continuous extension at zero. The variance of its sum is $O(B)$ since different increments are orthogonal. By injectivity, $\sum I_t$ equals the surprisal of $(x,y)$, a sum of $2w$ independent variables of mean $h(p)$ with bounded variance. Chebyshev gives the first assertion.

For the second assertion, the observed number of even departures minus its conditional compensator has all partial sums $o(w)$ simultaneously with high probability. For example stop the sum at its first absolute value at least $w^{2/3}$ or at $B$. Its second moment is at most $B$ by the same orthogonality applied to increments multiplied by the indicator of no previous stop. Hence the chance of a crossing is $O(B/w^{4/3})$. Use differences of partial sums, (1) and the tangent bound, then subtract at most $2s$ for the prefix of the $J_t$ sum. This proves (2), including for a suffix chosen after seeing the whole trajectory.

## 3. Optimizing a fixed tangent

Write $\lambda=\log_2 3$, $G=\lambda-1+2\lambda b$. For any chosen $r$ with $G\ge2\lambda a$, (2) implies, simultaneously in $s$,

$$
 \log_2\frac{3^{Q_B-Q_s}}{2^{B-s}}
 \ \le\ G(B-s)-2\lambda a(w h(p)-s)+o(w)
 \ \le\ GB-2\lambda a w h(p)+o(w).
$$

[Terminal (3)](TERMINAL.md) forces the left side for some $s$ to be at least $(c-\epsilon)w-O(\log w)$ with high probability, for every fixed positive $\epsilon$. Thus

$$
           \liminf B/w\ \ge\ \frac{c+2\lambda a h(p)}{G}.     \tag{3}
$$

For example $r=33988/10^6$ satisfies $G>2\lambda a$. Take $p=13/20$, $c=h(p^2)$ for the general bound and $p=1/2$, $c=1$ for the subset-sum bound. [The finite checks](check_collective.py) enclose these logarithms by rational intervals.

**What remains.** Concentrating both parties' information into early digits may still permit long subsequent ascents. This proof bounds how soon the nonlinear layer could be ready. It supplies neither an encoder nor a bound against polynomially long, densely interacting schedules.
