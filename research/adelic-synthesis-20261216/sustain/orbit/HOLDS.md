# How much of the clock can lie in a fixed number of holds?

**Proposed theorem.** We use the quantitative subspace theorem of
[Evertse–Ferretti, Theorem 3.1][EF] through the counting argument of
[Calendar §4](CALENDAR.md). A small number of long intervals of equal
parities at tied counts can account for at most $\log_2|D|+o(\log|D|)$
dates on the natural binary time scale. A bound of this strength on
the **total** of many shorter holds would be much stronger.

## 1. A deterministic assertion and its binary consequence

Use the shortcut and notation of [Branching](BRANCHING.md). First let
$X\in\mathbb Z_2$ be arbitrary and $D$ a nonzero ordinary integer.
Write $X_1=X,\ X_2=X+D$, with $p_t^a$ counting the odd steps before
$t$ on arm $a$. Put
$$
   \rho=\log_2 3,\qquad \lambda=1-\rho/2,\qquad L=\log_2 |D|,
   \qquad l_t^a=t-\rho p_t^a,\qquad
   b_s=\max_{a=1,2,\ 0\le t\le s} l_t^a .
$$
At a count tie write $l_s=l_s^1=l_s^2$. A marked interval $[s,e)$
is required to have tied counts at $s$, distinct states there, and
the same parities on the two arms throughout the interval.

For every $0<\eta<1$ and $k\ge1$, outside at most $\exp(C_\eta k)$
dyadic bins $[2^j,2^{j+1})$ of integers $n$, the following holds
simultaneously for all $X,D$ and every list of $1\le r\le k$ disjoint
marked intervals $[s_i,e_i)$ in $[0,n)$ in increasing order:
$$
 \boxed{\qquad
    \sum_i(e_i-s_i)
       \le (L-b_{s_1})_+
              +\sum_i(b_{s_i}-l_{s_i})+\eta n .
 \qquad}                                                        \tag{1}
$$
The exceptional bins can depend on $\eta,k$. The conclusion for fixed
$\eta,k$ therefore holds at every sufficiently large $n$.

For Haar $X$ and fixed $k$, as $|D|\to\infty$, put $N=L/\lambda$.
With an error $o_{\Pr}(N)$ simultaneous for all lists of at most $k$
such intervals through $\lfloor N\rfloor$,
$$
 \boxed{\qquad
            \sum_i(e_i-s_i)+\lambda s_1\le L+o_{\Pr}(N).
 \qquad}                                                        \tag{2}
$$
Indeed both parity sequences individually have fair independent
bits, so the maximum deviation of either $l_t^a$ from $\lambda t$
through $N$ is $o_{\Pr}(N)$ by binomial tails. Then use (1) with
arbitrarily small fixed $\eta$. The lists may also contain inactive
intervals **after** a counted merger if the same error is allowed.
For if the first merger is at $t\le N$, the difference of the two
intrinsic offsets divided by their common slope has magnitude $|D|$.
Each normalized offset is a sum of $u_j2^j/3^{p_{j+1}}$ over earlier
steps, with $u_j$ the parity. Hence $L\le b_t+\log_2(2+t)$, so
$t\ge N-o_{\Pr}(N)$. Only $o_{\Pr}(N)$ more dates are available, and a
list wholly after merger already satisfies (2) with this error.

The coefficient on the right of (2) is attained by $D=2^m$ with
the first $m$ steps marked. In particular, if $K(D)=o(\sqrt L)$
along some sequence, almost all dates through $N$ are inactive by
[Branching (2)](BRANCHING.md) and Markov's inequality. Nevertheless
any fixed number of the longest inactive intervals together can
supply at most $(\lambda+o_{\Pr}(1))N$ of those dates.

## 2. A rational vector from two actual parity words

Suppose there is a violation of (1), so $L\le2n$. Combine all
intervals belonging to the same uninterrupted hold, filling the
intervening dates. This increases the left side and can only
decrease the right side. Discard intervals of length at most
$\eta n/(2k)$. The first term on the right cannot increase since
$b_s$ is nondecreasing, and all terms in the sum are nonnegative.
There is still a violation with $\eta/2$ and a nonempty list.
Use $r$ for its new length.

At each selected start set $q_i=p_{s_i}^1=p_{s_i}^2$ and
$$
          w_i=2^{s_i}3^{-q_i}(T^{s_i}X_2-T^{s_i}X_1).
$$
The state difference is a nonzero integer, by cancellation of the
equal slopes. Each $w_i$ is a nonzero rational in $\mathbb Z[1/3]$.
Its binary order is the actual end date of its hold, which is at
least $e_i$ and may exceed $n$. These orders increase with successive
gaps greater than $\eta n/(2k)$.

The real value of $w_i$ is $D$ plus the difference of the two
normalized offsets through $s_i$. Each of those offsets has magnitude
at most $n\,2^{b_{s_i}}$ by the sum in §1. Thus the following are upper
bounds on the base-two log sizes of the indicated linear forms on
$w=(w_1,\ldots,w_r)$, using $c_n=\log_2(4n+4)$.
$$
\begin{array}{c|c|c|c}
  &2&3&\infty\\ \hline
  \text{form}&w_i&w_i&w_i-w_{i-1}\quad (w_0=0)\\
  \text{bound } B_{iv}&-e_i&\rho q_i&
             b_{s_i}+c_n+\mathbf1_{i=1}(L-b_{s_1})_+
\end{array}
$$
Summing and using $s_i-\rho q_i=l_{s_i}$ gives
$$
      \sum_{i,v} B_{iv}
         \le -(\eta/2)n+r c_n\le-(\eta/4)n                     \tag{3}
$$
when $n\ge C_\eta' k^3$. The omitted initial bins number
$O_\eta(1+\log k)$. All three lists have initial magnitudes
and total variations $O(n)$ by monotonicity of $e_i,q_i,b_{s_i}$
and the bound on $L$.

## 3. The quantitative comparison

Write $H=\prod_v\|w\|_v$ for projective height in maximum norms.
All entries have denominators dividing $3^n$ and real size at most
$2^{O(n)}$, so $\log_2 H\le C n$, the local norms at $2,3,\infty$
have logarithms of magnitude $O(n)$ and all actual binary orders
are $O(n)$. A single coordinate is impossible by (3) and the product
formula. When $r\ge2$, the height of a ratio gives
$\log_2 H\ge\eta n/(2k)$.

At infinity replace any difference form whose upper bound is at least
$\log_2\|w\|_\infty$ by the corresponding coordinate form. The systems
remain triangular with unit determinant. Then
$$
   z_{iv}=\min(0,B_{iv}-\log_2\|w\|_v)
$$
bound the normalized log sizes at the three places. They have total
variation and initial magnitudes $O(n)$ at each place and satisfy
$$
               \sum z_{iv}\le-r\log_2 H-(\eta/4)n .              \tag{4}
$$
Here other local norms are at most one.

For clarity, the rounding in [Calendar §4](CALENDAR.md) uses
$m_{iv}=\lfloor24r(-z_{iv})/(\eta n)\rfloor$ and $M=\sum m_{iv}$.
The lists of integers have initial sizes and total variations
$O_\eta(r)$, hence allow $\exp(O_\eta(r))$ choices by counting signs
and compositions of the increments. By (4),
$\eta n M/(24r)\ge r\log_2 H+\eta n/8$. With fixed sufficiently small
$\delta=\delta(\eta)>0$, normalized sizes are thus bounded by
$H^{-(r+\delta)m_{iv}/M}$. The form heights and field degrees are
one, and at most $2r$ distinct forms occur. The height lower bound
ensures $H>r^{r/\delta}$ for $n\ge C'_\eta k^3$ with the constant
increased. [Evertse–Ferretti, Theorem 3.1][EF] as stated in Calendar
gives $\exp(O_\eta(r))$ proper subspaces per array. The choices of
forms contribute at most another $2^r$.

To finish, take one violating row per bin. As in Calendar, one
subspace cannot contain $r$ rows with successive lengths increasing
by factors greater than $C''_\eta k$. Indeed in their determinant
the unique term of minimum binary order assigns the first column to
the largest row, since the gap in that row exceeds the sum of the
order ranges in all earlier rows. Repeat backward on the remaining
columns to get a nonzero determinant. Splitting bins into
$O_\eta(1+\log k)$ classes with these spacing ratios bounds the
number of bins per subspace. Summation over $r\le k$ proves (1).

[EF]: https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf#page=12
