# An all-time count at ordinary endpoints

**PROPOSED.** Let $T$ halve even positives and send odd x to $(3x+1)/2$, and let S denote the return to the odds. For a positive odd y set
$$
  G(y)=\sum_{d\ge0}\ \sum_{S^d x=y}
                 \left(3^d 2^{-t_d(x)}\right)^2,
     \qquad t_d(x)=\sum_{i=0}^{d-1} v_2(3S^i x+1).
$$
Only positive odd x are summed, the empty path contributes 1, and repeated visits are counted. Put $m=\log9-\frac43\log4$. For every $u=u(Y)\to\infty$ with $u\le Y^{1/25}$,
$$
 \boxed{\displaystyle
       \#\{Y\le y<2Y:\ y\text{ odd},\ G(y)>u\}
                   \ \sim\ \frac{Y}{2mu}.}                       \tag{1}
$$
For instance, at threshold $Y^{1/25}$ this is an asymptotic of order $Y^{24/25}$. The same formula on $[aY,bY)$, for fixed $0<a<b$, has the extra factor $b-a$. The conditional law of y on any fixed number of trits tends to the tilted law of [Green](GREEN.md).

The fixed-point ball identity from [Weaver §8, Proposition 11](https://rstation.ai/problems/collatz/papers/9/v2) relates this to **all** normalized trit masses, including depths much larger than the bit length of y. The tail argument in [Green](GREEN.md) concerns ternary Haar measure. The main task here is to control depths beyond a complete ternary period on an ordinary interval. We use a union of complete forward orbits. Compare [Weaver on first crossings](https://rstation.ai/problems/collatz/papers/249) and [on orbit occupation](https://rstation.ai/problems/collatz/papers/176). Our quantity sums squared multipliers over all clocks, including all later excursions.

## 1. Two counting facts

Write $\rho=\log_3 2$, $h=h_2(\rho)<.950$ for binary entropy in bits at $\rho$. We use constants uniform in the choice of positive starts. If R is the union of the complete forward T-orbits of at most N roots then
$$
              |R\cap[1,B]|\ll B^h+N\log^2(2B).                    \tag{2}
$$
Indeed the indegree inside R is at most two. The number of states of indegree two is at most N. Add the orbits one by one, keeping only the path up to first contact with the previous union or with itself. This adds at most one new branch vertex. Under one application of T the size of any finite subset of R therefore decreases by at most N.

Take $B=2^l$, $l$ large. The parities of the first l shortcut inputs are in bijection with residues modulo $2^l$ by successive binary lifting. At most $O(2^{hl})$ starts through B have more than $\rho l-3$ ones, by a binomial tail bound. For every remaining start the linear term of $T^l$ is at most $B/27$ and the additive term at most $(3/2)^l$. Hence the image is at most $B/2$ for large l. This proves (2) by the recurrence with loss $O(2^{hl}+lN)$ and summation over octaves. This is the simple-path compression of [Gap §2](../signed/GAP.md) with a charge for vertices shared by different paths.

Now set $K=Y^{.9798}$. The number of points in $[Y,2Y)$ ever reached from **any** integer through K is
$$
                           O(Y^{.9596}).                            \tag{3}
$$
To prove the precise order without logarithms in (3) we detail the early visits. For each such visit choose the last value $z\le K$ before it. Take $l=\lfloor\log_2 K\rfloor$. If the visit is after at least l more steps, $T^l z>K$. The linear formula just used bounds the number of candidate z by $O(K^h)$ by covering with two binary periods. All their later visits cost $O(Y^h+K^h\log^2 Y)$ by (2).

For early visits we have $T^j z\ge Y$ for some $j\le l$, so $A_j=3^{Q_j}2^{-j}\ge Y/(2K)$ since $(3/2)^l=o(Y)$, where $Q_j$ counts the first j odd inputs. Under a complete parity period,
$$
       \sum_{j\ge0}\Pr(A_j\ge D)\ll 1/D,\qquad D\ge1 .            \tag{4}
$$
Here the unbounded sum denotes the corresponding infinite fair tape. Change to independent bits of probability $3/4$ of one, of likelihood ratio $A_j$ up to j. The new walk $\log A_j$ has positive drift. Its expected number of visits to any unit interval is bounded uniformly. Starting at its first visit, a return after i steps requires a new displacement at most 1, of exponentially small probability for large i by the elementary binomial tail estimate. Weighting the successive unit intervals above $\log D$ by $D^{-1}e^{-k}$ proves (4). Applying it to the two periods counts the early pairs $(z,j)$ by $O(K^2/Y)=O(Y^{.9596})$, proving (3).

## 2. Discard late paths without cutting off the clock

Put $U=Y(\log Y)^4$, $l=\lfloor\log_2 Y\rfloor$ and $b=\lfloor .99\log_3 Y\rfloor$. Include in the exceptional set the endpoints of (3). Also include in it **all** points in the interval lying on any trajectory from a start $x\le U$ with
$$
                       Q_l(x)\ge .9797\rho\, l .
$$
There are $O((\log Y)^4Y^{h_2(.9797\rho)})$ such starts by complete binary periods, with $h_2(.9797\rho)<.9595$. Applying (2) shows that this second exception costs $o(Y^{.96})$.

For every remaining y, any incoming path with $d\ge b$ must start at $x>U$. Indeed, if $t_d(x)\le l$ then $Q_l(x)\ge d\ge b$ meets the exceptional cutoff. Otherwise $T^l x>K$, since a smaller intermediate state would have put y in (3). Now $T^l x\le3^{Q_l(x)}U/2^l+(3/2)^l$ forces the same cutoff for large Y.

Moreover **one trajectory visits the remaining set at most l times**, including repetitions. At its first such visit y we have $Q_l(y)<.9797\rho\,l$, since $y\le U$. Hence $T^l y\le 4Y^{.9797}+(3/2)^l<K$ for large Y. Subsequent visits from there belong to (3). Thus even an arbitrarily late excursion costs at most l visits. From $3^d2^{-t_d(x)}\le y/x$ we conclude
$$
     \sum_{y\ {\rm remaining}}\sum_{d\ge b}h_d(y)
                         \ll Y^2 l\sum_{x>U}x^{-2}
                         \ll Y/(\log Y)^3.                       \tag{5}
$$
Here $h_d(y)$ is exactly the inner sum in G. To recall the ball identity, each gap g in an inverse history takes the current odd integer v to $(2^g v-1)/3$. The full congruence modulo $3^d$ is equivalent to integrality at every step by successive substitution. Each legal inverse is odd positive, and the resulting path has exactly the specified valuations. Multiplying its probability by $3^d$ gives the squared multiplier. The series is finite at every positive y since any nonperiodic target is visited at most once per source and on a cycle the squared lap multiplier is strictly below one.

## 3. Transfer

Let $G_{<b}=\sum_{d<b}h_d$. For any fixed $\epsilon>0$, (5) and the exception count give
$$
    \#\{y\ {\rm odd\ in\ interval}:G-G_{<b}>\epsilon u\}=o(Y/u).
$$
For Haar addresses the analogous probability is $o(1/u)$ from [Green (3)](GREEN.md) with $p=3/4$, since $u^{1-p} b_p^b=o(1)$ for $u\le Y^{1/25}$. The remaining event for $G_{<b}$ is periodic modulo $3^b$. Every residue among the odd integers of the interval occurs $\frac{Y}{2\cdot3^b}(1+O(Y^{-.01}))$ times, uniformly. This is a relative estimate even for events of very small probability. Apply [Green (1)](GREEN.md) at thresholds $(1\pm\epsilon)u$ and let $\epsilon$ tend to zero. This proves (1), also with a fixed cylinder restriction by the measure conclusion of Green. For $[aY,b'Y)$ adjust constant factors in the image and early-visit estimates, with the same powers.

The error in (5) is uniform in u. Choosing $U=Y(\log Y)^A$ for any fixed $A>1$ improves the logarithmic saving to $A-1$ without changing the powers. The argument expressly permits a thin set of moving endpoints that attract weight from bounded positive starts. Controlling such endpoints individually is the remaining obstacle.
