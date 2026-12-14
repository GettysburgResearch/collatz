# A linear trace for the weighted maximum

**Proposed written theorem.** Use the maximum of [ENVELOPE](../coordinator/ENVELOPE.md). Its *untransformed* positive increments have a finite limiting sum over one trit period, despite their infinite sum over all integers. The limit counts the full cost of every escaping component and every additional cycle. It has upper bounds decreasing to it, with an explicit exponential allowance. A proof that the limit vanishes remains open.

Write $T(2a)=a$, $T(2a+1)=3a+2$ and use natural logarithms. Let $\phi(x)=\log(1+1/(3x))$ on odd positive integers and $\phi(x)=0$ on evens. For $y\ge3$ set
$$
 L_0(y)=0,\qquad L_r(y)=\max_{T x=y}\{L_{r-1}(x)+\phi(x)\},
 \quad I_r(y)=L_r(y)-L_{r-1}(y)\quad(r\ge1).
$$
All predecessors here are above 2. Equivalently $L_r(y)=-\log(1-B_r(y)/y)$ with the periodic trit maximum $B_r$ of affine intercepts. Indeed on a length-$r$ path with $q$ odd steps from $x$ to $y$ the summed toll is $\log(y2^r/(3^q x))$, and the intercept is $y-3^q x/2^r$.

The sums and limits below use escaping components $C$ grouped by eventual meeting, allowing different dates, and cycles $P$ other than $\{1,2\}$. Set
$$
 W(x)=\sum_{j\ge0}\phi(T^j x)\quad(x\text{ escaping}),\qquad
 W_C=\sup_{x\in C}W(x),\qquad
 \Delta_P=\sum_{y\in P}\phi(y).
$$

## Statement

For $r\ge1$ define
$$
 D_r=\sum_{3\le y\le3^r}I_r(y),\qquad
 \lambda=\max\{3^{3/5}/2,\ 3/2^{8/5}\}<1 .
$$
Then
$$
 \boxed{\quad D_r\longrightarrow D
       =\sum_C W_C+\sum_P\Delta_P<\infty.\quad}                 \tag{1}
$$
In particular $D=0$ exactly under the positive Collatz conjecture. Each $D_r$ is the logarithm of a positive rational. The inequalities
$$
 D\le D_r+\frac{4\lambda^r}{3(1-\lambda)},\qquad
 \sum_{s\ge r}(D_{s+1}-D_s)_+\ll (r+1)\lambda^r                \tag{2}
$$
do not require a bound on the stopping times of convergent orbits. A related finite sum $A_r$ below satisfies $A_r+4\lambda^r/(3(1-\lambda))\downarrow D$.

There is a pointwise factorization $u_r(x)\downarrow u(x)$ for odd $x\ge3$ with
$$
 0\le u_r(x)\le\phi(x),\quad
 I_r(y)=\sum_{T^r x=y}u_r(x),\qquad D=\sum_x u(x).
                                                                    \tag{3}
$$
Each finite sum over predecessors in (3) has at most one nonzero term. In particular **one fixed odd input** with $\inf_r u_r(x)>0$ is necessary for any failure. A positive limit cannot be sustained by changing the starting input every few dates.

## Factorization and effective bounds

An arriving path can be extended backwards by one even step without changing its cost, so $I_r\ge0$. At $r=1$ a positive increment comes from the unique odd predecessor. When $r\ge2$ choose any maximizing parent $a$ in the definition of $L_r(y)$, resolving ties deterministically, for example by the smaller parent. Since $L_{r-1}(y)\ge L_{r-2}(a)+\phi(a)$,
$$
                          I_r(y)\le I_{r-1}(a).
$$
If $I_r(y)>0$, follow the chosen parents back to the odd origin $x$ at date zero. Assign $u_r(x)=I_r(y)$, putting zero at all other origins. Determinism of $T$ prevents double assignment. Any positive assignment continues one at the preceding depth and cannot increase it. This proves the finite part of (3). In particular $u_r(x)=0$ once $T^r x\le2$.

For $J_k=[2^k,2^{k+1})\cap\mathbb Z$ the elementary image estimate is
$$
                         |T^k J_k|\le4\cdot 2^k\lambda^k.          \tag{4}
$$
Indeed $k$ parity bits determine a unique residue modulo $2^k$ since at each step the numerator multiplier is odd. The number with more than $3k/5$ odd steps is at most $3^k/2^{3k/5}$ by weighting by $2^q$. All others end at most at $2\cdot 3^{3k/5}+(3/2)^k$, by the affine formula. This proves (4). It also gives a uniform bound on total toll along *any* simple path, finite or infinite. Except for its last $k$ points, distinct sites of the path in $J_k$ have distinct $k$-step images. The toll from this octave is at most $4\lambda^k/3+k/(3\cdot2^k)$. The same packing argument underlies [PR 240, §§4–7](https://github.com/GettysburgResearch/collatz/blob/9bceead4b1ef147b1fcccdf761a2df8bf38d20fe/research/lichtman-sieve/SHORT_WORDS.md).

For $r\ge k$ the positive origins in $J_k$ have distinct $r$-step images, hence distinct $k$-step images. Therefore
$$
               \sum_{x\in J_k}u_r(x)\le\tfrac43\lambda^k.        \tag{5}
$$
This gives $\sum_x u(x)<\infty$ and, for $A_r=\sum_{x<2^r}u_r(x)$,
$$
 A_{r+1}\le A_r+\tfrac43\lambda^r,\qquad
 A_r\longrightarrow\sum_x u(x)
$$
by truncating the octaves. The asserted monotone upper bound follows.

All origins $x<2^r$ have $T^r x<3^r$, by $Tz+1\le3(z+1)/2$. Origins in $J_r$ cost at most (5). It remains to estimate origins $x\ge 2^{r+1}$ with $T^r x=y\le3^r$. If their parity word has $q$ ones and $a=3^q/2^r$, then
$$
                 2\cdot3^q\le ax\le y\le ax+(3/2)^q\le3ax/2 .
$$
The intercept bound follows by deleting halving branches when starting from zero. Thus $u_r(x)\le a/(2y)$. For a given $q$ the possible $y$ lie in at most $\min\{3^q,\binom rq\}$ classes modulo $3^q$ by the affine formula. Each class above $3^q$ and through $3^r$ has reciprocal sum at most $(1+r\log 3)/3^q$. Charge the bound just once at each $y$ by (3). The resulting bound for these large origins is
$$
 \frac{1+r\log3}{2^{r+1}}\sum_{q=0}^r\min\{3^q,\tbinom rq\}
            \le \tfrac54(1+r\log3)\lambda^r
$$
by summing $3^q$ through $3r/5$ and using the former binomial bound above it. Thus
$$
 0\le D_r-A_r\le\big(\tfrac43+\tfrac54(1+r\log3)\big)\lambda^r .
$$
This proves (2) and (3), pending identification of the sum in (1).

## Where the persistent weight goes

**Cycles.** Fix a cycle $P$. Its pure periodic path makes $L_r(y)\to\infty$ at every $y\in P$. Every nonperiodic predecessor has uniformly bounded incoming cost because all paths to it are simple. Thus for all large $r$, at every $y\in P$ the sole maximizing parent is its predecessor on $P$. Summing $L_r-L_{r-1}$ around $P$ gives exactly $\Delta_P$. From then on the positive assignments on the cycle just rotate, with at most $|P|$ persistent origins. Every origin eventually entering $P$ either joins this rotation or loses its assignment. In particular the contribution of its whole basin is $\Delta_P$, including possible origins outside $P$.

**Escape.** Fix an escaping component $C$ and an orbit $z_i=T^i z$ in it. All its members are nonperiodic. Since $L(y)=\lim_r L_r(y)$ is the supremum of the costs of finite paths into $y$, we have $L(z_i)\to W_C$. Indeed $L(z_i)\le W_C$ and the cost from each fixed $x\in C$ up to $z_i$ tends to $W(x)$ once the tails meet.

For each $x\in C$ there is at most one positive date $t_i(x)$ with $T^{t_i(x)}x=z_i$. It exists for all sufficiently large $i$ and tends to infinity. By telescoping (3),
$$
          L(z_i)=\sum_{x\in C:\ t_i(x)\ \mathrm{exists}}u_{t_i(x)}(x).
$$
For $x\in J_k$ with positive summand, dates below $k$ give at most $k$ choices by uniqueness at each date. Dates at least $k$ give at most $|T^k J_k|$ choices. Two equal $k$-step images would force the same remaining time to the nonperiodic $z_i$, and then uniqueness again applies. The bound $k/(3\cdot 2^k)+4\lambda^k/3$ is summable uniformly in $i$. Passing to the limit gives $W_C=\sum_{x\in C}u(x)$.

The basin of $\{1,2\}$ contributes zero. Every unbounded orbit escapes because a repeated site would force periodicity. This completes (1).

## Exact profile by date on an escape

On $C$ define the integer $d(x)=i-t_i(x)$, independent of sufficiently large $i$. Thus $d(Tx)=d(x)+1$. For $j\in\mathbb Z$ let
$$
                  M_j=\max_{x\in C:\ d(x)\ge j} W(x).
$$
These maxima are attained. Given $\epsilon>0$, any $x$ with $W(x)\ge\epsilon$ must hit a bounded site by the simple-path tail in (4). For $d(x)\ge j$ the time to each such site $b$ is at most $d(b)-j$, leaving finitely many starts. It follows too that $M_j\to0$ as $j\to+\infty$.

At $z_i$ the largest cost of a path of length $i-j$ is
$$
 L_{i-j}(z_i)=\max_{x:T^{i-j}x=z_i} W(x)-W(z_i).
$$
For large $i$ the maximum on the right is $M_j$. An origin achieving $M_j$ reaches $z_i$ in at most $i-j$ steps and may be extended backwards by the needed even steps without changing $W$. Conversely every candidate has date $j$. Hence $I_{i-j}(z_i)=M_j-M_{j+1}$ eventually. The finite-level predecessor assignment then gives
$$
                  \sum_{x:d(x)=j}u(x)=M_j-M_{j+1}.              \tag{6}
$$
Indeed for fixed $j$ all candidates with $W(x)\ge M_j$ and $d(x)=j$ form a finite set. Every positive limiting assignment in the layer eventually arrives at these same endpoints. Two different origins of the same date cannot both persist. Thus every positive drop has exactly one persistent origin, with $W(x)=M_j$. This describes a countably infinite set of strict records in each escaping component since $M_j>0$ for every $j$ and tends to zero.

[Exact checks](check_linear.py) compare the trit recursion to integer predecessor maximization and verify the assignments over all the displayed endpoints through depth 9. The counts of positive increments at depths 1 through 9 are $0,3,6,18,39,96,243,669,1887$. This checks finite identities only.
