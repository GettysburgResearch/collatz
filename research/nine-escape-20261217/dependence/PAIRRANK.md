# Nearly square matrices on exponential clocks

**D11, PROPOSED written elementary proof.** A putative positive
solution of the paired recurrence in [Reward §3](REWARD.md)
has a binary input $b_i$ with **full rational column rank**
on a sequence of nearly square matrices at prescribed dates.
This also gives a local linear recurrence test on the raw
Collatz offsets. A version with a fixed larger stride works on
every positive escape having a limiting exponential growth rate
strictly above zero. This is an additive test. It does not
show that the required rank is impossible.

Use binary logs, and the Hankel notation of [Hankel](HANKEL.md).
All statements below concern linear recurrence over $\mathbb Q$,
including recurrences with arbitrarily large coefficients.

## 1. Bounded inputs

Let $p>q\ge2$ be coprime integers, $\rho=p/q$,
$\kappa=\log q/\log\rho$. Suppose $q z_{i+1}=p z_i+b_i$ in
integers, with $|b_i|\le B$ and unbounded $|z_i|$. There is a
constant C depending only on the track and p,q such that for
all large m, $s\ge0$ and
$$
 L\ge\max\{(s+m)/\kappa,\ \kappa m-s\}
                       + C\sqrt{m\log(2m)},                       \tag{1}
$$
we have
$$
 \operatorname{rank}\mathcal H((b_{s+i})_i;L,m)=m.
$$
This also gives full column rank for the z matrix with one
more row, by the defining recurrence. For $\kappa\ge1$ choose
$s=\lfloor(\kappa-1)m\rfloor$ in (1) to take only
$m+O(\sqrt{m\log(2m)})$ rows.

**Proof.** Iterating the recurrence gives
$z_i=\beta\rho^i+O(1)$, with
$\beta=z_0+\sum_{j\ge0}b_j/(q\rho^{j+1})\ne0$ by unboundedness.
If rank fails let d be the degree of an annihilator of these L
rows, $d<m$. Set
$$
 h=\lceil\sqrt{m\log(2m)}\rceil,\qquad
 D=d+h,\quad T=2^{3h},\quad R=L-h.
$$
Then (2) of [Hankel §1](HANKEL.md) holds for large m. After
cancelling $T^d$, the left log is at least $3h(h+1)$, the right
at most $d\log(3(D+1)\max(1,B))$. Taking C sufficiently large
ensures $D<L$. The last sentence there gives a nonzero integer
polynomial P of degree at most D and height at most T with
$P(S)b_{s+i}=0$ for $0\le i<R$. Here S denotes the forward shift.

For a large enough C the first term of (1) gives
$$
  (D+1)T\max_{0\le j\le D}\{|b_{s+j}|,|z_{s+j}|\}
       \ll (D+1)T\rho^{s+D}<q^R ,
$$
with room to absorb the implied constant. By [Hankel §2](HANKEL.md)
we may arrange $P(\rho)\ne0$ and $P(S)z_s=0$.
This last zero propagates through $s+R$. Thus
$$
 |\beta|\rho^{s+R}q^{-D}
 \le |\beta|\rho^{s+R}|P(\rho)|\ll (D+1)T,
$$
contradicting the second term of (1) with C sufficiently large.

In particular, for the [paired question of El Jaouhari][Z] use
$p=9,q=8,b_i\in\{0,1\}$, $z_0\ge3$. Here $\kappa=17.65\ldots$.
Rank m is required both near the square at the indicated moving
dates and in the initial $\kappa m+O(\sqrt{m\log(2m)})$ rows.
For a Collatz orbit starting at a pair boundary,
$C_{2(i+1)}-9C_{2i}=8^i(5+2b_i)$.
First differences of the b row vectors lose at most one in rank,
but to get **full** rank directly apply (1) with bounded input
$5+2b_i$ and track $x_{2i}$ instead. Geometric row and column
scalings then give full rank for the even-index offsets with
one additional row. If pairing starts at a later date the
offsets from the original launch differ by a geometric term
plus a fixed rescaling, and the same difference calculation works.

## 2. A common stride on an exponential escape

Suppose on a positive odd trajectory
$$
   \lambda=\lim_{n\to\infty}\frac{\log x_n}{n}>0,\qquad
   \tau=\log3-\lambda,\qquad \kappa=\tau/\lambda .
$$
Then $A_n=\tau n+o(n)$ by the product formula in
[Hankel (6)](HANKEL.md), since the reciprocals are summable.
We have $\tau\ge1$, so $\kappa>1$.
Fix $a\ge0$ and
$$
                     b>\max\{(a+1)/\kappa,\ \kappa-a\}.
$$
For every sufficiently large fixed positive integer k, set
$s=\lfloor akm\rfloor$, $L=\lceil bm\rceil$. Then for all
large m,
$$
             \boxed{\quad
             \operatorname{rank}\mathcal H((C_{s+ki})_i;L+1,m)=m .
             \quad}                                               \tag{2}
$$
When $\tau k$ is integral, no largeness assumption on k is needed.
At $a=\kappa-1$ one can take any fixed $b>1$.

**Proof.** Take small $\epsilon>0$ so that
$$
  \lambda(a+1+\epsilon)<\tau(b-\epsilon),\qquad
  \lambda(a+b-\epsilon)>\tau(1+\epsilon),\qquad
                       1+\epsilon<b .
$$
Use $p=3^k$, $q=2^r$, $r=\lfloor\tau k\rfloor$, $\rho=p/q$.
Write $j_i=s+ki$, $G_i=A_{j_i}-A_s-ri$.
Uniformly for $0\le i\le L+m$ we have
$G_i=(\tau k-r)i+o_k(m)$, where k is fixed.
Let E be the maximum of zero and $-G_i$ on this range,
so $E=o_k(m)$. Use the integer track
$$
 z_i=2^{E+G_i}x_{j_i},\quad
 F_i=2^{A_{j_{i+1}}-A_{j_i}}x_{j_{i+1}}-3^k x_{j_i},
 \quad b_i=2^{E+G_i}F_i,\quad
                      qz_{i+1}=pz_i+b_i .
$$
Here $F_i>0$ is the offset of the k-step word.
The affine formula gives
$F_i\le k3^k 2^{A_{j_{i+1}}-A_{j_i}}$.
Since the differences in this exponent are
$\tau k+o_k(m)$ uniformly, the input bound $B=\max_i b_i$
on the steps $0\le i<L+m$ satisfies
$$
                   \log B\le (b+1)m+o_k(m).
$$
Also $b_i=2^{E-A_s-ri}(C_{j_{i+1}}-3^k C_{j_i})$.
Thus rank failure in (2) implies rank failure for the first L
rows on $b_i$.

Let $d<m$ be the degree of the resulting annihilator. Use
$h=\lceil\epsilon m\rceil$, $D=d+h$, $R=L-h$ and
$T=2^{\lceil K m\rceil}$ for a fixed $K>(b+2)/\epsilon$.
The same counting inequality in Hankel §1 holds by
$(h+1)\log T>d\log(3(D+1)B)$ for large m.
We get a nonzero polynomial of degree at most D and height at
most T annihilating the input through $R-1$.
For Hankel (4) use
$$
 \max_{i\le D}\log z_i
      \le \big(k\lambda(a+1+\epsilon)+1+\epsilon\big)m+o_k(m),
 \qquad
 \log q^R\ge (k\tau-1)(b-\epsilon)m+O_k(1).
$$
The first strict inequality on $\epsilon$ absorbs the terms
$O((K+b+1)m)$ for sufficiently large k. Hence we may choose
P with $P(\rho)\ne0$ and $P(S)z_i=0$ for $0\le i\le R$.

Put $\beta=\rho^{-D}z_{R+D}\ge z_R>0$, by positivity of the inputs.
Iteration backwards gives
$|z_{R+i}-\beta\rho^i|\le B/(p-q)$ for $0\le i\le D$.
Using $P(S)z_R=0$,
$$
                      z_R q^{-D}\le(D+1)TB/(p-q).
$$
But $\log z_R\ge k\lambda(a+b-\epsilon)m+o_k(m)$
and $D\log q\le k\tau(1+\epsilon)m+O_k(1)$, contradicting
the second strict inequality for large k.

If $\tau k$ is integral, $G_i=o_k(m)$ and $\log B=o_k(m)$.
Take $\log T=o_k(m)$ large enough for the same count, for example
$\lceil 2\log(3(D+1)B)/\epsilon\rceil$.
The coefficient $1+\epsilon$ outside the term involving k in
the bound for $\max\log z_i$ can be dropped, and
$r=k\tau$ exactly. Both strict inequalities now suffice at
this fixed k.

Both results leave high-rank trajectories possible. No recurrence
of small order has been forced on such a trajectory.

Run `python3 -B check_hankel.py` for accompanying finite checks.

[Z]: https://rstation.ai/problems/collatz/papers/368/v2
