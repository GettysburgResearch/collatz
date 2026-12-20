# Pure powers of three and a boundary in the slicing argument

**PROPOSED audit and repair.** The only displacement input for [Haar](HAAR.md) is (2) there, [PR 232, TOWERS (6)][T] at $g=1$. In this case the board is always the array of powers of three, and we can isolate one geometric assertion on horizontal sections. This note reconstructs the implication from that assertion and checks the main supporting arguments of [PR 230, SLICES][S]. It points out a boundary problem with the last conversion to digits in §6 of that source and supplies a replacement. The arithmetic thresholds from the Subspace Theorem are ineffective.

Write $T(2x)=x,\ T(2x+1)=3x+2$, $\gamma=\log_2 3$, $\mu=1-\gamma/2$, $\beta=1/32$. On a board of $100M$ rows, mark $(p,j)$ when bits $p$ and $p-1$ differ in $3^j$ with its leading zero padding. Use coordinates $u=p/\gamma,\ w=j-p/2$ up to bounded errors. In the continuous board write $v=w-\mu u$, so the row coordinate is $u+v=w+(1-\mu)u$. Work in the open triangle $u,v>0,\ u+v<100M$.

## 1. The slice used here and its boundary convention

For a fixed small $\theta>0$ put $H=\lfloor\theta M\rfloor$. Take a rectangle $I\times J$ of width $H$ and height $\beta H$ in $(u,w)$, lying in the board with $\inf I\ge 2H$. For fixed $\delta>0$ and all sufficiently large $M$, the assertion used below is as follows.

Except for a set of $w\in J$ of length $\le\delta|J|$, there is a probability distribution on marked bits with
$$
         p/\gamma\in I+[-C,C],\qquad |j-p/2-w|\le C,\qquad
         \Pr(p\in I')\le C_\delta (|I'|/H)^{3/4}
                                  \quad(|I'|\ge1).               \tag{1}
$$
Here $C$ is absolute and $C_\delta$ independent of $\theta$ and the location. A measurable choice suffices and is available. This is the conditional form used in TOWERS §2, stronger than merely bounding the density of the vertical marginal from above. The geometric dependencies are discussed in §§4–6.

**Boundary repair.** For a continuous point outside the open tiles of [QUADRATIC §1][Q], [SLICES §6][S] takes row $\lfloor u+v\rfloor$. At the birth of a tile the strict inequality $u+v>b$ for its birth date $b$ is not met. A point precisely on that line need not have any nearby changed bit on the indicated row. The proof selects uncovered points on individual sections and need not avoid such lines.

Here is an example for the literal pointwise implication. Take an even integer $P$ large, $j=2^{P-2}$ and $u=P/(2\gamma),\ v=j-u$. By repeated squaring, $v_2(3^j-1)=P$. Thus the bits in positions $1,\ldots,P-1$ of $3^j$ are all zero, with changes at 1 and $P$, both far from $\gamma u$. On row $j-1$ the low $P$ bits equal $1/3\bmod2^P$, alternating away from the lowest few digits. For example $(1+2^{P+1})/3$ is the representative for even $P$. No open tile carried from that row includes the point on the next row, since an alternating neighborhood cannot carry a nonempty interval there. The new long run at row $j$ has only just been born. On a board extending past $j$ the point is uncovered by the **open** tiles.

Use instead
$$
                             j=\lceil u+v\rceil-1 .               \tag{2}
$$
This alters a row by at most one. Now the point is strictly later than that row and at most one time unit later. If its bit coordinate were farther than, say, eight bits from all changes on row $j$, it would lie strictly inside the interval of a run at row $j$ with more than one unit of lower margin in $u$. Indeed [TRIANGLES §2][R] removes at most $1/\gamma$ at each end for powers of three, and the top of the binary word is a change. The bottom cannot intervene since $u\ge2H$ with $H$ large. The lower endpoint advances by at most one through the next time unit, the upper endpoint stays fixed and the strict birth inequality holds. This contradicts being uncovered. Equation (2) therefore gives a changed bit within the same absolute coordinate allowances required by (1).

## 2. A fresh-shift calculation

We recall the probability calculation behind [TOWERS (2)–(3)][T] and [CAPACITY §§2–3][C]. Use fresh Haar $y$ and any positive integer shift $d$. Write $D_l=Q_l(y+d)-Q_l(y)$, $M_l$ for indicator of different departures, and
$$
            a(s,r)=\Pr(D_s=0,\ M_s=1,\ Q_s(y)=r).
$$
Then $\mathbb E|D_L|=\sum_{s<L,r}a(s,r)$ by conditional drift. Suppose there is a probability on integer pairs $(l,q)$ supported on
$$
    H<l<5H,\quad |q-l/2|\le C\sqrt H,\quad
       \operatorname{dist}(3^q d/2^l,2\mathbb Z)\ge1/4 ,
$$
such that for intervals $I',J'$ of lengths at least one
$$
  \Pr(l\in I',\ q-l/2\in J')\le
    C'\min(1,|I'|/H)^{3/4}\min(1,|J'|/\sqrt H).                   \tag{3}
$$
Then
$$
                         \mathbb E|D_{6H}|\gg_{C,C'}\sqrt H.      \tag{4}
$$
No dependence on the size of $d$ is allowed.

For detail, a mixed departure from zero starts a gap excursion. From the next date its absolute gap starts at one, and the conditional probability of still avoiding zero at lag $j$ is $O((1+j)^{-1/2})$ by the positive-gap argument of [Pair](../logspace_audit/PAIR.md). This bound is uniform over the observed displacement. For a lag $m=l-s$, survival and the specified final first grade together cost
$$
       O\left(\frac{1}{1+m}
             \exp\left[-c\frac{(q-r-m/2)^2}{1+m}\right]\right).   \tag{5}
$$
To verify the factor, for $m\ge2$ require survival to halfway and then use the maximal binomial atom of the suffix. For a deviation $u\sqrt m$ with $u\ge1$, some interval with endpoints $\lfloor m/2^{j+1}\rfloor,\lfloor m/2^j\rfloor$ after $s$ has centered displacement at least $c_1u\sqrt m\,2^{-j/4}$ in absolute value. This follows by summing the thresholds with small $c_1$. Survival to its beginning costs $O(2^{j/2}/\sqrt m)$. For $j=0$ use the pointwise Gaussian binomial bound on that interval. Otherwise use Hoeffding on the interval and the maximal atom on the remaining suffix of length at least $m/2$. Costs sum to $O(m^{-1}e^{-c_2u^2})$. All these tests use fair future increments only after conditioning on the preceding prefix. Small lags are immediate. Thus the probability of grade $q$ and either $D_l\ne0$ or $M_l=1$ is at most the sum of (5) against $a(s,r)$ for $s\le l$, allowing an excursion starting at the very last date.

At each pair in the support of (3) one has
$$
 \frac{1}{\sqrt H}\ll_C
         \sum_{s\le l,r}\frac{a(s,r)}{1+l-s}
            \exp\left[-c_3\frac{(q-l/2-r+s/2)^2}{1+l-s}\right].  \tag{6}
$$
Indeed $Q_l(y)=q$ has probability $\gg_C H^{-1/2}$. On this count class the square-root moment of the part of the affine correction from dates before $l-J_0$, propagated to $l$, is $O(\rho^{J_0})$ for some $\rho<1$. Each contribution at lag $h\ge J_0$ has square-root mean bounded by a constant times $((1-p+p\sqrt3)/\sqrt2)^h$, $p=q/l$, by sampling the last $h$ letters without replacement. Expand the product of $1+(\sqrt3-1)1_{\rm odd}$ and use that any $k$ specified letters are all odd with probability at most $p^k$. Here $p=1/2+O_C(H^{-1/2})$. Use the same bound for the second arm **on its own count class**, which has the same probability. If the counts agree at $q$, the last $J_0$ steps all match and the next departure matches too, the state difference is even and the recent correction terms cancel. Except for an arbitrarily small fraction of the grade mass by choosing a large fixed $J_0$, this would put $3^q d/2^l$ strictly within $1/4$ of an even integer. Thus (5) applied either at $l$ or at one of the preceding $J_0$ dates with a correspondingly adjusted grade proves (6), adjusting constants for the bounded changes.

Average (6) using (3). For fixed $(s,r)$ and $1+l-s\asymp R$, divide the vertical direction into strips of width $\sqrt R$ and sum the Gaussian tail. The integrated kernel costs $O_{C'}(R^{-1}(R/H)^{3/4}\sqrt{R/H})$. Summation over dyadic $1\le R\ll H$ costs $O_{C'}(H^{-1})$. All the $s$ used are below $6H$. The conditional drift identity now gives (4).

## 3. Restart at every retained tie

Use one Haar $x$ for all $M/4\le k\le2M$ and pair it with $x+3^k$. Put $N_k=\lceil\gamma k/\mu\rceil$, and let $D_r(k)$ be the count difference. We need
$$
                 \sum_k\sum_{r<N_k}\Pr(D_r(k)=0)=o(M^2).          \tag{7}
$$
Omit $r<\eta M$ and $r>N_k-\eta M$ first, with fixed small $\eta>0$. Choose $\theta$ sufficiently small in comparison with $\eta$. At the other dates keep $q_0=Q_r(x)$ within $M^{2/3}$ of $r/2$ and both intercepts below $M^4$, losing $o(1)$ probability uniformly by the binomial tails and square-root moment. All are prefix tests. At a retained tie the displacement is the positive integer
$$
                  d=3^{k+q_0}2^{-r}+O(M^4)
$$
since $\gamma(k+q_0)-r\ge\mu\eta M-O(M^{2/3}+1)$. Conditional on the prefix the first new state is Haar.

Use the same horizontal interval $I=((r+2H)/\gamma,(r+2H)/\gamma+H)$ for all $k$ at this date. Center a band of length $\sqrt H$ at
$$
                              w_k=k+q_0-r/2.
$$
These bands have $u>2H$, $v=w-\mu u\gg_\eta M$ and $u+v<100M$, with room for a spare rectangle on each side, by the displayed margin and small $\theta$. Fit a stack of $O(M/H)$ consecutive rectangles of height $\beta H$ and width $H$ around their union. For each fixed $q_0$, the centers have spacing one even before any conditioning on a tie. The number whose bands cross cuts in the stack is $O((M/H)\sqrt H)=o(M)$. At most $O(\delta M)$ further bands have more than half their length outside the good lines from (1), since the total bad length is $O(\delta M)$ and each point belongs to $O(\sqrt H)$ bands. This count of discarded $k$ can be averaged over $x$ directly.

On a remaining band sample a uniform good line and then a bit $(p,j)$ from (1). Take $l=p-r,\ q=j-k-q_0$. Then $H<l<5H$, $q-l/2=j-p/2-w_k=O(\sqrt H)$, and (3) holds by conditioning on the line and enlarging the vertical test interval by a bounded amount. A change between bits $p,p-1$ gives
$$
             \operatorname{dist}(3^j 2^{-p},2\mathbb Z)\ge1/2 .
$$
The difference between $3^q d/2^l$ and $3^j 2^{-p}$ is $O(M^4 2^{-\mu l+O(\sqrt H)})=o(1)$. Thus (4) gives conditional expected increase $\gg_\delta\sqrt H$ in the absolute count gap during the next $6H$ dates. Other prefixes have nonnegative conditional drift. This comparison is made only on available prefix tests. It does not require conditioning the future on typical behavior.

For each $k$, summing the unconditional increases over $r$ counts each one-step drift at most $6H$ times. The final expected absolute gap is $O(\sqrt M)$ by the fair marginal counts. Hence the left side of (7) divided by $M^2$ is at most
$$
                    O(\eta+\delta)+O_\delta(\sqrt\theta)+o(1).
$$
Take $M\to\infty$, then $\theta\downarrow0$, and finally $\delta,\eta\downarrow0$. This proves (7) from (1). No claim is needed for each individual $k$.

