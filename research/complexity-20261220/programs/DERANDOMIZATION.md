# Deterministic construction of the switch constants

**PROPOSED.** For a list of polynomially many controlled adjacent exchanges on polynomially many labels, the advice in [PHYSICAL](PHYSICAL.md) can be found in deterministic polynomial time. This is a uniformity result for constructing the **circuit description** from a fixed list, without knowing the control values. Its evaluation can still use the original constant-depth threshold reduction. The construction has very large absolute exponents. No logarithmic-space or DLOGTIME bound on generating the circuit is asserted.

[Randomized synthesis](../logspace_audit/SYNTHESIS.md) gives a simpler starting point. Here two deterministic algorithms replace the two uses of random bits. The first uses short arithmetic progressions of signs and an occupation estimate for a walk with holding times. It supplies the weaker version of [STEERING](../logspace_audit/STEERING.md) needed in Section 2 of PHYSICAL without Fourier analysis. The second uses a computable potential for simultaneous absorption. The organization of the switch and its attribution are in PHYSICAL. For the estimates on pairs we use the coordinates and conclusions of [PAIR](../logspace_audit/PAIR.md), following Leen and the earlier work there. All logarithms in bounds on complexity can be taken in base two.

Write $T(x)=(3^e x+e)/2$ with $e=x\bmod 2$. Every bit choice concerns one shared continuation. At any prefix of the choices, each current record has the form $c+3^a H$, $c\in\mathbb Z[1/3]$, $a$ an integer and $H$ the unread stream. Thus every individual next parity is fair under a fair next bit. The bits of one record's parity sequence are independent. Across records they are usually dependent.

## 1. Short averages that isolate one coordinate

Let $w$ bound the number of records. Take $Q=w^{16}$, $t=\lceil K_0\log_2 w\rceil$ for a sufficiently large absolute integer $K_0$, $N=2^{t+1}$ and $G=2^{t-1}$. Take $K_0>20$. For $y$ modulo $N$ put $f(y)=(-1)^{T^t(y)}$. Then $f(y+N/2)=-f(y)$ by the odd multiplier for the last unread bit. Form the rational table
$$
 Z_d=\mathbb E_{y\bmod N}
      \left(\frac1Q\sum_{j=0}^{Q-1} f(y+3^d j)\right)^2,
       \qquad d\bmod G.
$$
The order of 3 modulo $N$ is $G$. Indeed $v_2(3^u-1)=2+v_2(u)$ for even $u>0$ by successive squaring, and the valuation is one for odd $u$. By (P) of PAIR, all translations of magnitude at most $Q$ have sign discrepancy probability $O(\sqrt{(1+\log Q)/t})$. Expanding the square gives $Z_0\ge0.99$ for $K_0$ large enough.

**Exact cancellation.** We have
$$
                      \mathbb E_{d\bmod G}Z_d=1/Q.                         \tag{1}
$$
Indeed, after averaging over $y$, each off-diagonal term for $j\ne j'$ is the correlation of $f(y)$ with $f(y+3^d(j-j'))$. Put $k=v_2(|j-j'|)$, so $t-k\ge3$. Translating $d$ by $2^{t-k-2}$ changes $3^d(j-j')$ by exactly $N/2$ modulo $N$, by the valuation formula. This reverses the sign of the correlation. Only diagonal terms survive.

Let $b(d)=1_{\{Z_d>w^{-6}\}}$. Its mean over a period is at most $w^{-10}$. The entire array can be computed in polynomial time by enumerating $N,G,Q$, with integer arithmetic only.

Fix a rational coefficient vector $\lambda$ of infinity norm one. For records with exponents $p_j$ choose $i$ with $|\lambda_i|=1$. Call the current date good if $b(p_j-p_i)=0$ for all $j\ne i$. At a good date, write $y=c_i+3^{p_i}H$, which is uniform modulo $N$. Every other input is $c'_j+3^{p_j-p_i}y$. Let
$$
 S(y)=\sum_j\lambda_j f(c'_j+3^{p_j-p_i}y),\qquad c'_i=0.
$$
The operator averaging over the $Q$ translates $y\mapsto y+h$, $0\le h<Q$, is a contraction of the normalized $L^2$ norm by Jensen. Its application to the $j$th sign has norm $\sqrt{Z_{p_j-p_i}}$, since the dilation is odd. The triangle inequality gives
$$
 \|S\|_2\ge\sqrt{0.99}-(w-1)w^{-3}\ge0.9,\qquad |S|\le w.
$$
Thus $\mathbb E|S|\ge0.81/w$. Choose the first $t$ bits fairly and then choose the better last bit for the linear score $\lambda\cdot(u-\tfrac{k}2\mathbf 1)$ on $k=t+1$ steps. The first $t$ terms have zero expectation. The final term can be made $|S|/2$ since toggling that bit reverses all the signs. Some word of $t+1$ bits therefore gains at least $0.4/w$. Find it by exhaustive enumeration of these short words.

## 2. Reaching a good date or gaining along the way

Suppose the exponents initially have pairwise gaps exceeding $L$, where $L$ is a sufficiently high even polynomial in $w$. The exponents are bounded by any fixed power of $w$ as in PHYSICAL. We will choose at most $L/20$ steps before a balancing suffix. All gaps stay nonzero during this prefix.

For a pair let $d$ be its signed exponent difference. Under fair bits $d$ stays fixed or moves by one in a fair direction. Which of these happens is known before choosing the next bit. The conditional expected waiting time $h$ through the next change is computable. Let $\nu=v_2(3^{|d|}-1)$. The difference of the two states is $c+\alpha H$, with $v_2(\alpha)=\nu$. Equal parities for $l$ successive steps are equivalent to agreement modulo $2^l$ since each common branch has odd multiplier after clearing its denominator. Thus
$$
 h=1+\mathbb E v_2(c+\alpha H)=
 \begin{cases}1+v_2(c)&c\not\equiv0\pmod{2^\nu},\\
               2+\nu&c\equiv0\pmod{2^\nu}.
 \end{cases}                                                             \tag{2}
$$
In the second case, the valuation beyond $\nu$ is that of a uniform binary variable and has mean one. In particular $h=1$ if the change is immediate, and $h=1+\mathbb E h'$ at a hold. Use any common upper bound $H_*=O(\log w)$ for these waiting times over the polynomial range of the exponents.

Let $P$ be the simple walk operator on functions modulo $G$, so $(P b)(d)=(b(d-1)+b(d+1))/2$. For a horizon $n\ge1$ define the nonnegative potential
$$
          V_n=b(d)h+H_*\sum_{j=1}^{n-1}(P^j b)(d),\qquad V_0=0.
$$
At a hold use (2) and drop the last nonnegative term. At a change use $h=1$ and $h'\le H_*$. In either case,
$$
                 \mathbb E V_{n-1}'\le V_n-b(d).                         \tag{3}
$$
These potentials can be tabulated by rational additions and halvings. For every $d$,
$$
       V_n\le H_*\big(n w^{-10}+4G^2\big).                               \tag{4}
$$
To see this put $\bar b=\mathbb E b$. Solve $(I-P)q=b-\bar b$ on the cycle using $l_d=q(d)-q(d-1)$. The difference equation $l_{d+1}=l_d-2(b(d)-\bar b)$ has a periodic solution with mean zero, $|l_d|\le2G$. Integrate around the cycle to get $q$ of oscillation at most $2G^2$. Telescoping $\sum_{j=0}^{n-1}P^j(b-\bar b)=q-P^n q$ gives (4), including even periods.

Choose
$$
 M=\left\lfloor\frac{L}{4000w^2}\right\rfloor,\qquad L\ge w^{2K_0+20}.
$$
The sum $V_n^{\rm tot}$ over pairs $(i,j)$ with fixed $i$ as in Section 1 has $V_M^{\rm tot}=o(M)$ uniformly by (4). Start a phase with score zero and $n=M$. While the date is bad and $n>0$, choose a bit maximizing
$$
       \text{score after the bit} - \frac{V_{n-1}^{\rm tot\,\prime}}{8wM}.
$$
The score is the sum of the centered increments weighted by $\lambda$. Its conditional mean increment is zero. Equation (3) shows that the displayed adjusted score increases by at least $1/(8wM)$ at each bad date. If all $M$ dates were bad the gain is at least $(1-o(1))/(8w)$. Otherwise the score on reaching the first good date is at least $-o(1/w)$. Append the word from Section 1 to gain at least $0.4/w$ more. In either case gain at least $1/(10w)$ for all sufficiently large $w$.

Repeat for $100w^2$ phases, using the same direction and recomputing each phase's initial potentials. This costs at most $100w^2(M+t+1)\le L/20$ steps. It gives score at least $10w$. The use of only one reference index avoids needing any independence between pairs.

## 3. Completing the steering block

Fill the residual steps up to $L$ by conditional expectations. At each step evaluate the conditional expectation under fair unread bits of
$$
 \text{final score}- 2w L\sum_j
             1_{\{|u_j(L)-L/2|>L/10\}} .
$$
The expected final score is the current score. The individual tail probabilities are binomial sums using the already accumulated counts, irrespective of other labels. Initially each of these probabilities is exponentially small in $L$, as at most $L/20$ steps have been prescribed. Choose the bit giving the larger conditional expectation. The final value exceeds $w$ for large $w$, so no indicator fires and the score is at least $w\ge\|\lambda\|_2$. With $\lambda=-v/\|v\|_\infty$ this gives exactly the steering requirement of PHYSICAL. At $v=0$ any coordinate direction suffices.

The algorithm uses only rational arithmetic of polynomial bit length, including the $O(M)$ bits of precision for the exact simple walk probabilities. The target interpolation in PHYSICAL may use any polynomial upper bound on four times the Euclidean travel distance, for example the ceiling of four times the $\ell^1$ distance. The two moving targets in the approach cost $O(D)$ blocks and the restoration costs at most $O(wD)$ blocks with this rule, still $O(U^{12})$ bits.

## 4. A computable potential for absorption

Here two records satisfy $Y=3^g X+d$ with $g\ge0$, $d\in\mathbb Z$, and $X$ uniform in the fresh bits. At a tie orient to $d\ge0$. Absorption means $g=d=0$ and is permanent. Formula (2) gives $h$ at positive $g$ using $c=d$. Set $h=0$ at ties. We give a nonnegative, rational, polynomial-time computable function $J(g,d)$ with
$$
 \begin{split}
 J(g,d)&=O(1+\sqrt{|d|/3^g}),\\
 \mathbb E J'-J &\le 0\qquad(g>0),\\
 \mathbb E J'-J &\le-1/100\qquad(g=0,\ d>0).
 \end{split}                                                            \tag{5}
$$
The implicit constant is large but absolute. Write $\rho=98/100,\ \sigma=99/100$, and let $r(z)=\lceil100\sqrt{|z|}\rceil/100$. This rounding can use integer comparisons. Start with
$$
 J_0=\rho^g\big(r(d/3^g)+3h\big)+10^7(1-\sigma^g).
$$

At positive $g$, with $a,b$ the respective parities, $g'=g+b-a$ and
$$
 \frac{d'}{3^{g'}}=\frac{3^a d}{2\cdot3^g}+
                     \frac{b}{2\cdot3^{g'}}-\frac a2 .
$$
If the new gap vanishes one may take absolute values for orientation. The parity $a$ is fair. The contribution of the rounded square root to the next potential therefore has expectation at most
$$
 \frac{\chi}{\rho}\rho^g r(d/3^g)+1.01\rho^{g-1},
       \qquad \chi=(1+\sqrt3)/(2\sqrt2)<0.97.
$$
At a hold, $3\rho^g h$ decreases in expectation by $3\rho^g$, which covers the error. At a move, $h'\le g+5$ by (2) and the valuation formula. The concave term decreases in expectation by $500\sigma^{g-1}$, enough since
$$
 (1.01+3(g+5))(\rho/\sigma)^{g-1}\le17+3\cdot99<500.
$$
Here $g(98/99)^{g-1}\le99$ by the geometric sum. This proves the positive gap inequality for $J_0$.

At a positive even offset in a tie the next offsets are $d/2,3d/2$ with equal probability, so the drift is at most $-(1-\chi)\sqrt d+0.01<-1/100$. At odd $d>0$ the next gap is one, $|d'|/3\le d/2+1/6$, and $h'\le3$. Thus the drift is at most
$$
             -(1-\rho\sqrt{2/3})\sqrt d+100010 .
$$
It is below $-1/100$ if $d\ge 10^{14}$.

To compensate for the remaining finite range, prescribe one specific route to absorption. At a tie $d>0$ take the first parity even. Even $d$ halves. Odd $d$ gives gap one with offset $(3d+1)/2$. At gap one and positive offset halve while it is even, then choose the first parity odd to return to a tie with offset at most $(3d-1)/4$ measured against the preceding odd tie. These choices are precisely those of the elementary route in PAIR. Let $j(g,d)$ be the length of this route, including when starting at gap one with arbitrary positive offset. At absorption set $j=0$. Set $j=\infty$ for all other states. Finite $j$ is computable by following the route in $O((1+\log(2+|d|))^2)$ steps, since every new tie shrinks the preceding positive one by a factor at most $3/4$. For ties $d<10^{14}$ we can take $j\le 20000$, using at most 130 rounds of at most 52 steps.

Put $W=1-3^{-j}$ with $3^{-\infty}=0$. Its conditional drift is nonpositive, since at a finite positive $j$ at least one of the two next bits gives $j-1$. In this case the drift is at most $-3^{-j}/2$. Thus
$$
                   J=J_0+10^6\cdot 3^{20000} W
$$
satisfies (5). The bound on its size follows also from $\rho^g h=O(1)$.

### Charging elapsed time

Take an upper gap barrier $M_*=U^7$ and $H_*=5+\lceil\log_2 M_*\rceil$. For a pair with $0\le g\le M_*$ use
$$
    P(g,d)=400 M_* H_* J(g,d)+H_*g(2M_*-g)+h .
$$
Stop this pair's account at absorption or at $g=M_*$. Until then its expected decrease is at least one per step. At a hold this comes from $h$. At a positive-gap move the quadratic decreases by $H_*$ in expectation while $h$ changes from one to at most $H_*$. At a positive tie the first term pays at least $4M_*H_*$ for a possible increase of at most $2M_*H_*+H_*$. In particular
$$
 \text{elapsed steps on this account}+P(g,d)
$$
is a nonnegative supermartingale with its value frozen at either stop. Reaching the barrier costs at least $H_*M_*^2$. Remaining unabsorbed for $l$ active steps costs at least $l$.

## 5. Simultaneous absorption with no random bits

Use the scales and records of Sections 5–6 of PHYSICAL. We must choose a length $F=U^{14}$ block for all copies. Take $U$ an even power of $w$ divisible in its exponent by four so that the powers below are integral. Denote $B=U^{12}$.

### First $B$ steps

Force both of the following on all records, using both versions of each unaffected slot.

* The count of odd departures differs from $B/2$ by at most $U^{25/4}$.
* The additive term measured from the beginning of these $B$ steps is at most $U^{25/2}$.

Use the sum of the count-failure indicators plus the sum of the additive terms divided by $U^{25/2}$. Its initial expectation is $o(1)$ by the binomial tail bound and expectation $B/4$ per term. The conditional predictions are explicit binomial tails and the current additive term plus one fourth of remaining time. At every bit choose the smaller conditional expectation. The final value is below one, forcing both requirements.

We record a stronger estimate than (5) in PHYSICAL for the resulting cut. For each pair of copies, orient to total counts $q_1\ge q_0$ from the seven-step switch through this cut. With $g=q_1-q_0$, the displacement $d$ is integral as shown there, and
$$
            g=O(U^{25/4}),\qquad |d|/3^g=O(U^{25/2}).                  \tag{6}
$$
Indeed if $l_0=O(R+AL)=o(B)$ is the time before this block measured from the switch, the switch-start offset $\delta$ contributes $3^{q_0}\delta/2^{B+l_0}$ to $d/3^g$. This is exponentially small in $B$, since $q_0\le0.6B+o(B)$, $|\delta|\le3^{O(wD)}$ and $wD=o(B)$. All additive contributions before the block are at most $(3/2)^{l_0}$ measured from the switch. Both corresponding multipliers over the block are at most $3^{0.6B}2^{-B}$, and division by $3^g$ on the upper arm only reduces the contribution. The two new additive terms are bounded by construction. This proves (6). The same contraction bounds the additive contribution on each canonical history from time zero by $1+U^{25/2}$ at the cut.

### Remaining $N_*=F-B$ steps

Start the account of Section 4 for each pair of unaffected copies. Their combined initial value is
$$
 O\big(w M_*H_* (1+U^{25/4})\big)=o(F)
$$
by (5)–(6) and $w\le U^{1/10}$. Add two more terms to the sum of these accounts.

1. $F$ times the sum of conditional probabilities that any individual record's number of odd departures in the remaining block of length $N_*$ differs from $N_*/2$ by more than $U^{15/2}/2$.
2. $1/F$ times the sum of conditional terminal expectations of the canonical additive contributions from time zero.

As before, these conditional forecasts are computed separately using exact binomial sums and the additive recurrence. Their initial sum is $o(F)$ by Hoeffding, the cut bound and expectation increment $1/4$ per step. At each step select the bit with smaller total updated value. This cannot increase the total because the accounts are supermartingales and the forecasts are martingales. The initial sum is below $N_*$ for sufficiently large $w$. At the end there has been no barrier hit, each pair has absorbed, all count bounds hold and all canonical additive contributions are at most $F^2$. Together with the first $B$ steps the count deviations are at most $U^{15/2}$ as required. Stopped pair accounts do not stop the actual records, which continue to evolve.

All states and forecasts have polynomial bit size. The powers of rational constants and the route length used in $J$ are computed separately at each date. The number of iterations and the number of records are polynomial. Thus both formerly probabilistic steps of PHYSICAL admit deterministic polynomial-time construction. The absorbing pair estimate used to establish $Z_0$ in Section 1 is still an analytic ingredient.

## Scope

For a polynomial-time generated fixed switch list, the resulting advice has a deterministic polynomial-time generator. This leaves open the cost of generating it in much smaller space, or in uniform constant depth. It also leaves open what happens when the seed has already been fixed. The freedom to design the continuation is used explicitly at every steering phase.
